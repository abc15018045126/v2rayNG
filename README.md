# v2rayNG (Pure-Rust `xray-rs` Core)

本仓库包含原封未改动的上游 `v2rayNG-2.3.15/` 源码文件夹（保留版本号目录名，避免上游主线更新导致兼容问题），配合纯 Rust Xray 内核 `libv2ray.aar` 直接构建与运行，**零本地路径依赖**。

## 核心组件（全部远端引用）

1. **`xray-rs`** (`v3.5.0`): 纯 Rust Xray 核心（`unsafe_code = "forbid"`，含纯 Rust Android TUN + vendored `ipstack`，零 C 依赖）
   - GitHub: <https://github.com/abc15018045126/xray-rs>
   - crates.io: `xray-rs`
2. **`xray-rs-andriod`** (`v3.5.0`): 纯 Rust `libv2ray.aar` 适配层（Drop-in 替换 Go `AndroidLibXrayLite`）
   - GitHub: <https://github.com/abc15018045126/xray-rs-andriod>
   - 预编译 AAR: <https://github.com/abc15018045126/xray-rs-andriod/releases/download/v3.5.0/libv2ray.aar>
3. **`v2rayNG-2.3.15/`**: 原版 v2rayNG 2.3.15 前端（**0 行代码修改**）
   - Release APK 下载: 见本仓库 [Releases](https://github.com/abc15018045126/v2rayNG/releases/tag/v3.5.0)

## 从源码构建 APK

1. 下载远端预编译的纯 Rust `libv2ray.aar` 到 `v2rayNG-2.3.15/V2rayNG/app/libs/libv2ray.aar`：

   **Windows (PowerShell):**
   ```powershell
   .\download-libv2ray.ps1
   ```

   **Linux / macOS:**
   ```bash
   ./download-libv2ray.sh
   ```

2. 构建 APK（ARM64 F-Droid Release / Debug）：
   ```powershell
   cd v2rayNG-2.3.15/V2rayNG
   .\gradlew.bat assembleFdroidRelease
   ```

## 使用说明

- 安装后在 v2rayNG 设置中关闭 `Use hev-socks5-tunnel`（默认开启时走 C 版 hev-socks5-tunnel，关闭后走 `xray-rs` 内置纯 Rust TUN）。
