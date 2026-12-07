package libclash

import (
	"os"
	"sync"
	"sync/atomic"

	"github.com/metacubex/mihomo/constant"
	"github.com/metacubex/mihomo/hub/executor"
	"github.com/metacubex/mihomo/tunnel/statistic"
)

var (
	running atomic.Bool
	mu      sync.Mutex
)

// Start initializes and starts the Mihomo core with the given config file path and home directory.
func Start(homeDir, configPath string) string {
	mu.Lock()
	defer mu.Unlock()

	if running.Load() {
		return ""
	}

	if err := os.MkdirAll(homeDir, 0755); err != nil {
		return err.Error()
	}

	constant.SetHomeDir(homeDir)
	constant.SetConfig(configPath)

	cfg, err := executor.ParseWithPath(configPath)
	if err != nil {
		return "failed to parse config: " + err.Error()
	}

	executor.ApplyConfig(cfg, true)
	running.Store(true)
	return ""
}

// Stop gracefully stops the Mihomo core.
func Stop() {
	mu.Lock()
	defer mu.Unlock()

	if !running.Load() {
		return
	}

	executor.Shutdown()
	running.Store(false)
}

// IsRunning returns true if Mihomo is running.
func IsRunning() bool {
	return running.Load()
}

// GetTrafficUp returns current upload traffic speed in bytes/sec.
func GetTrafficUp() int64 {
	if !running.Load() {
		return 0
	}
	up, _ := statistic.DefaultManager.Now()
	return up
}

// GetTrafficDown returns current download traffic speed in bytes/sec.
func GetTrafficDown() int64 {
	if !running.Load() {
		return 0
	}
	_, down := statistic.DefaultManager.Now()
	return down
}
