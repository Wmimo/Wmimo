#include "flutter_window.h"

#include <optional>
#include <string>

#include "flutter/generated_plugin_registrant.h"

namespace {

void ClearLoopbackSystemProxyOnSessionEnd() {
  HKEY key = nullptr;
  if (::RegOpenKeyExW(
          HKEY_CURRENT_USER,
          L"Software\\Microsoft\\Windows\\CurrentVersion\\Internet Settings",
          0, KEY_QUERY_VALUE | KEY_SET_VALUE, &key) != ERROR_SUCCESS) {
    return;
  }

  DWORD proxy_enable = 0;
  DWORD proxy_enable_size = sizeof(proxy_enable);
  DWORD type = 0;
  LSTATUS status = ::RegQueryValueExW(
      key, L"ProxyEnable", nullptr, &type,
      reinterpret_cast<LPBYTE>(&proxy_enable), &proxy_enable_size);
  if (status != ERROR_SUCCESS || type != REG_DWORD || proxy_enable != 1) {
    ::RegCloseKey(key);
    return;
  }

  wchar_t proxy_server[512] = {0};
  DWORD proxy_server_size = sizeof(proxy_server);
  type = 0;
  status = ::RegQueryValueExW(
      key, L"ProxyServer", nullptr, &type,
      reinterpret_cast<LPBYTE>(proxy_server), &proxy_server_size);
  bool is_loopback = false;
  if (status == ERROR_SUCCESS &&
      (type == REG_SZ || type == REG_EXPAND_SZ)) {
    std::wstring server_str(proxy_server);
    if (server_str.find(L"127.0.0.1") != std::wstring::npos ||
        server_str.find(L"localhost") != std::wstring::npos) {
      is_loopback = true;
    }
  }

  if (is_loopback) {
    DWORD disabled = 0;
    ::RegSetValueExW(key, L"ProxyEnable", 0, REG_DWORD,
                     reinterpret_cast<const BYTE*>(&disabled),
                     sizeof(disabled));
    HMODULE wininet = ::LoadLibraryExW(L"wininet.dll", nullptr,
                                       LOAD_LIBRARY_SEARCH_SYSTEM32);
    if (wininet) {
      using FnInternetSetOptionW =
          BOOL(WINAPI*)(void*, DWORD, void*, DWORD);
      auto internet_set_option = reinterpret_cast<FnInternetSetOptionW>(
          ::GetProcAddress(wininet, "InternetSetOptionW"));
      if (internet_set_option != nullptr) {
        constexpr DWORD kInternetOptionSettingsChanged = 39;
        constexpr DWORD kInternetOptionRefresh = 37;
        internet_set_option(nullptr, kInternetOptionSettingsChanged, nullptr, 0);
        internet_set_option(nullptr, kInternetOptionRefresh, nullptr, 0);
      }
      ::FreeLibrary(wininet);
    }
  }
  ::RegCloseKey(key);
}

}  // namespace

FlutterWindow::FlutterWindow(const flutter::DartProject& project)
    : project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

  RECT frame = GetClientArea();

  // The size here must match the window dimensions to avoid unnecessary surface
  // creation / destruction in the startup path.
  flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
      frame.right - frame.left, frame.bottom - frame.top, project_);
  // Ensure that basic setup of the controller was successful.
  if (!flutter_controller_->engine() || !flutter_controller_->view()) {
    return false;
  }
  RegisterPlugins(flutter_controller_->engine());
  SetChildContent(flutter_controller_->view()->GetNativeWindow());

  // Setup theme channel to dynamically synchronize theme changes from Flutter
  theme_channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      flutter_controller_->engine()->messenger(), "wmimo/native_theme",
      &flutter::StandardMethodCodec::GetInstance());

  theme_channel_->SetMethodCallHandler(
      [this](const flutter::MethodCall<flutter::EncodableValue>& call,
             std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
        if (call.method_name() == "setAppTheme") {
          const auto* args = std::get_if<flutter::EncodableMap>(call.arguments());
          if (args) {
            auto it = args->find(flutter::EncodableValue("theme"));
            if (it != args->end() && std::holds_alternative<std::string>(it->second)) {
              std::string theme = std::get<std::string>(it->second);
              this->SetAppTheme(theme);
              result->Success(flutter::EncodableValue(true));
              return;
            }
          }
          result->Error("INVALID_ARGUMENTS", "Expected 'theme' string argument");
        } else {
          result->NotImplemented();
        }
      });

  return true;
}

void FlutterWindow::OnDestroy() {
  theme_channel_ = nullptr;
  if (flutter_controller_) {
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
  // Give Flutter, including plugins, an opportunity to handle window messages.
  if (flutter_controller_) {
    std::optional<LRESULT> result =
        flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
                                                      lparam);
    if (result) {
      return *result;
    }
  }

  switch (message) {
    case WM_FONTCHANGE:
      if (flutter_controller_ && flutter_controller_->engine()) {
        flutter_controller_->engine()->ReloadSystemFonts();
      }
      break;
    case WM_QUERYENDSESSION:
      if (theme_channel_) {
        theme_channel_->InvokeMethod("deviceShutdown", nullptr);
      }
      break;
    case WM_ENDSESSION:
      if (wparam != FALSE) {
        ClearLoopbackSystemProxyOnSessionEnd();
      }
      break;
  }

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}
