# 更新日志（CHANGELOG）

## [v2026.12.1] - 2026-12-13
### 新增
- 初始化 `OpenPack-CN MinerU-OneClick` Windows 便携部署脚本与文档骨架。
- 新增 `scripts/check_env.bat`：自动检测纯英文路径、Windows 开发者模式（防 `WinError 1313`）、NVIDIA 显卡显存、Python 3.11 环境与剩余磁盘空间。
- 新增 `scripts/start_cn_mirror.bat`：默认绑定 ModelScope 魔搭国内源与阿里云 PyPI 镜像，支持拖拽 PDF 一键转 Markdown。
- 新增 `scripts/verify_sha256.ps1`：提供压缩包 SHA-256 完整性本地核验。
- 新增 `docs/FAQ.md` 与 `docs/HARDWARE_GUIDE.md`，完整覆盖 Windows 高频报错与硬件显存档位建议。
