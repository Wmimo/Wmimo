import Foundation
import NetworkExtension
import os.log

public final class VpnServiceHandler: @unchecked Sendable {
    public static let shared = VpnServiceHandler()

    public static let appGroupId = "group.com.wmimo.app"
    public static let defaultBundleId = "com.wmimo.app.wmimoService"

    private let lock = NSLock()
    private var _controlKind: String = "com.wmimo.app.wmimoWidget.ControlCenterToggle"
    private var _bundleIdentifier: String = VpnServiceHandler.defaultBundleId
    private var _configFilePath: String = ""
    private var _uiServerAddress: String = "Wmimo"
    private var _uiLocalizedDescription: String = "Wmimo"
    private var _vpnManager: NETunnelProviderManager?
    private let log = OSLog(subsystem: "com.wmimo.app.wmimoWidget", category: "VpnServiceHandler")

    public var controlKind: String {
        get { lock.lock(); defer { lock.unlock() }; return _controlKind }
        set { lock.lock(); defer { lock.unlock() }; _controlKind = newValue }
    }
    public var bundleIdentifier: String {
        get { lock.lock(); defer { lock.unlock() }; return _bundleIdentifier }
        set { lock.lock(); defer { lock.unlock() }; _bundleIdentifier = newValue }
    }
    public var configFilePath: String {
        get { lock.lock(); defer { lock.unlock() }; return _configFilePath }
        set { lock.lock(); defer { lock.unlock() }; _configFilePath = newValue }
    }
    public var uiServerAddress: String {
        get { lock.lock(); defer { lock.unlock() }; return _uiServerAddress }
        set { lock.lock(); defer { lock.unlock() }; _uiServerAddress = newValue }
    }
    public var uiLocalizedDescription: String {
        get { lock.lock(); defer { lock.unlock() }; return _uiLocalizedDescription }
        set { lock.lock(); defer { lock.unlock() }; _uiLocalizedDescription = newValue }
    }
    private var vpnManager: NETunnelProviderManager? {
        get { lock.lock(); defer { lock.unlock() }; return _vpnManager }
        set { lock.lock(); defer { lock.unlock() }; _vpnManager = newValue }
    }

    private init() {
        resolveDefaultConfigPathIfNeeded()
    }

    public func resolveDefaultConfigPathIfNeeded() {
        if !configFilePath.isEmpty && FileManager.default.fileExists(atPath: configFilePath) {
            return
        }
        guard let groupDir = FileManager.default.containerURL(
            forSecurityApplicationGroupIdentifier: Self.appGroupId
        ) else {
            return
        }
        let candidates = ["config.json", "service.json"]
        for name in candidates {
            let candidateUrl = groupDir.appendingPathComponent(name, isDirectory: false)
            if FileManager.default.fileExists(atPath: candidateUrl.path) {
                configFilePath = candidateUrl.path
                return
            }
        }
        configFilePath = groupDir.appendingPathComponent("service.json", isDirectory: false).path
    }

    public func hasValidConfigFile() -> Bool {
        resolveDefaultConfigPathIfNeeded()
        return !configFilePath.isEmpty && FileManager.default.fileExists(atPath: configFilePath)
    }

    public func getState(result: @escaping (NEVPNStatus) -> Void) {
        loadVpnManagerWithError { manager, error in
            if error != nil {
                result(.invalid)
                return
            }
            result(manager?.connection.status ?? .disconnected)
        }
    }

    public func getCurrentState() async -> NEVPNStatus {
        await withCheckedContinuation { continuation in
            getState { status in
                continuation.resume(returning: status)
            }
        }
    }

    public func start(timeoutInSeconds: Int = 30, completion: @escaping (Error?) -> Void) {
        resolveDefaultConfigPathIfNeeded()
        loadOrCreateVpnManager { [weak self] manager, error in
            guard let self = self, let manager = manager else {
                completion(
                    error ?? NSError(
                        domain: "VpnServiceHandler",
                        code: -1,
                        userInfo: [NSLocalizedDescriptionKey: "VPN Manager unavailable"]
                    )
                )
                return
            }

            manager.isEnabled = true
            let proto = (manager.protocolConfiguration as? NETunnelProviderProtocol) ?? NETunnelProviderProtocol()
            proto.providerBundleIdentifier = self.bundleIdentifier
            proto.serverAddress = self.uiServerAddress

            var providerConfig = proto.providerConfiguration ?? [:]
            let mixedPort = (providerConfig["mixedPort"] as? Int)
                ?? (providerConfig["mixedPort"] as? NSNumber)?.intValue
                ?? 7890
            providerConfig["mixedPort"] = mixedPort
            if !self.configFilePath.isEmpty {
                providerConfig["sharedConfigPath"] = self.configFilePath
            }
            proto.providerConfiguration = providerConfig
            manager.protocolConfiguration = proto
            manager.localizedDescription = self.uiLocalizedDescription

            manager.saveToPreferences { saveErr in
                if let saveErr = saveErr {
                    completion(saveErr)
                    return
                }
                manager.loadFromPreferences { loadErr in
                    if let loadErr = loadErr {
                        completion(loadErr)
                        return
                    }
                    do {
                        var startOptions: [String: NSObject] = [
                            "mixedPort": "\(mixedPort)" as NSString
                        ]
                        if !self.configFilePath.isEmpty {
                            startOptions["sharedConfigPath"] = self.configFilePath as NSString
                        }
                        try manager.connection.startVPNTunnel(options: startOptions)
                        let maxWaitSeconds = min(max(timeoutInSeconds, 3), 12)
                        Task {
                            let deadline = Date().addingTimeInterval(TimeInterval(maxWaitSeconds))
                            var sawConnecting = false
                            while Date() < deadline {
                                let status = manager.connection.status
                                if status == .connected {
                                    completion(nil)
                                    return
                                }
                                if status == .connecting || status == .reasserting {
                                    sawConnecting = true
                                } else if sawConnecting && (status == .disconnected || status == .invalid) {
                                    completion(
                                        NSError(
                                            domain: "VpnServiceHandler",
                                            code: -2,
                                            userInfo: [NSLocalizedDescriptionKey: "VPN tunnel disconnected during startup"]
                                        )
                                    )
                                    return
                                }
                                try? await Task.sleep(nanoseconds: 200_000_000)
                            }
                            let finalStatus = manager.connection.status
                            if finalStatus == .connected || finalStatus == .connecting || finalStatus == .reasserting {
                                completion(nil)
                            } else {
                                completion(
                                    NSError(
                                        domain: "VpnServiceHandler",
                                        code: -3,
                                        userInfo: [NSLocalizedDescriptionKey: "VPN tunnel failed to start"]
                                    )
                                )
                            }
                        }
                    } catch {
                        completion(error)
                    }
                }
            }
        }
    }

    public func stop(completion: @escaping (Error?) -> Void) {
        loadVpnManager { manager in
            guard let manager = manager else {
                completion(nil)
                return
            }
            manager.connection.stopVPNTunnel()
            completion(nil)
        }
    }

    private func loadVpnManagerWithError(completion: @escaping (NETunnelProviderManager?, Error?) -> Void) {
        let targetBundleId = self.bundleIdentifier
        NETunnelProviderManager.loadAllFromPreferences { [weak self] managers, error in
            if let error = error {
                completion(nil, error)
                return
            }
            let manager = managers?.first {
                ($0.protocolConfiguration as? NETunnelProviderProtocol)?.providerBundleIdentifier == targetBundleId
            }
            self?.vpnManager = manager
            completion(manager, nil)
        }
    }

    private func loadVpnManager(completion: @escaping (NETunnelProviderManager?) -> Void) {
        loadVpnManagerWithError { manager, _ in
            completion(manager)
        }
    }

    private func loadOrCreateVpnManager(completion: @escaping (NETunnelProviderManager?, Error?) -> Void) {
        let targetBundleId = self.bundleIdentifier
        NETunnelProviderManager.loadAllFromPreferences { [weak self] managers, error in
            if let error = error {
                completion(nil, error)
                return
            }
            guard let self = self else {
                completion(nil, nil)
                return
            }
            let manager = managers?.first {
                ($0.protocolConfiguration as? NETunnelProviderProtocol)?.providerBundleIdentifier == targetBundleId
            } ?? NETunnelProviderManager()
            self.vpnManager = manager
            completion(manager, nil)
        }
    }
}
