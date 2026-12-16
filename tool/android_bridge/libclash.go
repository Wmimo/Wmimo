package libclash

import (
	"os"
	"sync"
	"sync/atomic"
	"syscall"

	"github.com/metacubex/mihomo/component/dialer"
	"github.com/metacubex/mihomo/constant"
	"github.com/metacubex/mihomo/hub"
	"github.com/metacubex/mihomo/hub/executor"
	"github.com/metacubex/mihomo/tunnel/statistic"
)

// ProtectCallback is implemented on Android by VpnService.protect(int)
// so every outbound socket opened by Mihomo bypasses the local TUN interface.
type ProtectCallback interface {
	Protect(fd int32) bool
}

var (
	running atomic.Bool
	mu      sync.Mutex
)

// Start initializes and starts the Mihomo core in-process (including the
// external-controller HTTP API via hub.Parse) with socket protection wired to
// Android VpnService.protect(fd). The config file should contain the `tun:`
// block with `file-descriptor` pointing to the Android VPN TUN fd.
func Start(homeDir, configPath string, protect ProtectCallback) string {
	mu.Lock()
	defer mu.Unlock()

	if running.Load() {
		executor.Shutdown()
		running.Store(false)
	}

	if err := os.MkdirAll(homeDir, 0755); err != nil {
		return err.Error()
	}

	if protect != nil {
		dialer.DefaultSocketHook = func(network, address string, conn syscall.RawConn) error {
			if conn == nil {
				return nil
			}
			return conn.Control(func(fd uintptr) {
				protect.Protect(int32(fd))
			})
		}
	} else {
		dialer.DefaultSocketHook = nil
	}

	constant.SetHomeDir(homeDir)
	constant.SetConfig(configPath)

	buf, err := os.ReadFile(configPath)
	if err != nil {
		dialer.DefaultSocketHook = nil
		return "failed to read config: " + err.Error()
	}

	if err := hub.Parse(buf); err != nil {
		dialer.DefaultSocketHook = nil
		return "failed to start core: " + err.Error()
	}

	running.Store(true)
	return ""
}

// Stop gracefully shuts down the in-process Mihomo core.
func Stop() {
	mu.Lock()
	defer mu.Unlock()

	if !running.Load() {
		dialer.DefaultSocketHook = nil
		return
	}

	executor.Shutdown()
	dialer.DefaultSocketHook = nil
	running.Store(false)
}

// IsRunning returns true if the in-process Mihomo core is active.
func IsRunning() bool {
	return running.Load()
}

// GetTrafficUp returns current upload speed in bytes/sec.
func GetTrafficUp() int64 {
	if !running.Load() {
		return 0
	}
	up, _ := statistic.DefaultManager.Now()
	return up
}

// GetTrafficDown returns current download speed in bytes/sec.
func GetTrafficDown() int64 {
	if !running.Load() {
		return 0
	}
	_, down := statistic.DefaultManager.Now()
	return down
}
