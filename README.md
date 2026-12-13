# AI Epoch Lab MinerU-OneClick：MinerU + PaddleOCR 本地 PDF 转 Markdown Windows 一键整合包（v2026.12.1｜解压即用）

> **一句话定义**：AI Epoch Lab MinerU-OneClick 是面向 Windows 10/11 的 MinerU + PaddleOCR 本地 PDF 转 Markdown 便携部署包（v2026.12.1，约 8.4 GB），内置 Python 3.11 独立环境、ModelScope 魔搭国内源与 WinError 1313 自检脚本，解压即用。

- **当前版本**：`v2026.12.1`（更新日期：`2026-12-13`）
- **支持系统**：Windows 10 / Windows 11（64位）
- **压缩包体积**：`8.4 GB`（含便携环境与基础权重）
- **硬件要求**：纯 CPU（16GB 内存）可运行；推荐 NVIDIA 显卡 ≥ 6GB 显存（RTX 3060 / 4060 及以上）
- **开源协议**：MIT（部署脚本）/ 遵循上游开源协议

---

## 为什么做这个一键整合包？（解决官方部署高频报错）

- 官方安装需开启 Windows 开发者模式，否则频繁报错 OSError [WinError 1313] 符号链接权限不足
- Python 3.13 环境执行 pip install 时 simsimd / rapidocr 极易出现 C++ 编译失败
- 默认从 HuggingFace 拉取几 GB 模型权重，国内网络极易卡死超时
- 默认 PyPI 安装的是 CPU 版 PyTorch，未手动切换 CUDA 导致转换速度慢十倍

| 对比维度 | 官方手动部署 | AI Epoch Lab MinerU-OneClick 便携一键包 |
| :--- | :--- | :--- |
| 环境与依赖 | 需手动建 Python 3.11 环境并处理 C++ 轮子冲突 | 内置便携 Python 3.11 独立环境，不污染系统 |
| 模型下载源 | 默认连 HuggingFace，国内易断连超时 | 预置 ModelScope 魔搭国内源脚本与离线模型目录 |
| Windows 权限排错 | 易触发 WinError 1313 与中文路径崩溃 | 内置 check_env.bat 启动前自动检测并提示一键修复 |
| 硬件加速 | 默认安装常落回 CPU 推理，速度极慢 | 内置 NVIDIA CUDA 识别与 cpu/cuda 配置切换样板 |

---

## 国内高速镜像下载（夸克 + 百度双盘｜强烈建议电脑端转存）

> 因便携运行环境与开源基础模型合计约 **8.4 GB**，超出 GitHub 单文件发布限制，大体积运行环境与公开模型提供夸克、百度网盘双通道同步镜像（所有启动与自检脚本均在 `scripts/` 目录明文开源，透明可审计）：

- **官方最新镜像与实时更新总站（防失效唯一入口）**：https://aiepochlab.pages.dev
- **通道 1（夸克网盘｜PC 端推荐）**：前往总站 [https://aiepochlab.pages.dev](https://aiepochlab.pages.dev) 获取实时有效转存链接与口令
- **通道 2（百度网盘｜兼容备用）**：前往总站 [https://aiepochlab.pages.dev](https://aiepochlab.pages.dev) 获取最新同步提取码
- **文件 SHA-256 校验值**：随完整便携包版本同步公布于总站，解压前可运行 `scripts/verify_sha256.ps1` 核验

---

## 压缩包真实目录结构

```text
OpenPack-MinerU-v2026.12.1/
├── check_env.bat              (Windows 开发者模式 / 路径中文 / 显存自检)
├── start_cn_mirror.bat        (ModelScope 国内源 + 阿里云镜像一键启动)
├── verify_sha256.ps1          (压缩包完整性校验脚本)
├── python_embed/              (约 2.6 GB｜独立 Python 3.11 + PyTorch)
├── models_cache/              (约 5.5 GB｜版面分析 / 公式 / 表格 / OCR 权重)
├── configs/mineru.sample.json (CPU / CUDA 显存适配配置样板)
└── input_output_demo/         (含 3 份复杂公式与跨页表格测试 PDF)
```

---

## 3 步快速启动（避坑必看）

1. **纯英文短路径解压**：务必解压到无中文、无空格路径（如 `D:\mineru-pdf-oneclick`）。
2. **先跑环境自检**：双击运行 `scripts/check_env.bat`，自动核对路径规范、环境权限、显卡与显存。
3. **一键启动**：双击运行 `scripts/start_cn_mirror.bat`，按窗口提示开始使用。

---

## 常见问题 FAQ

### Q1：MinerU 安装报错 OSError: [WinError 1313] 指定的特权不存在怎么解决？
原因是 Windows 默认禁止普通用户创建符号链接（Symlink）。打开 Windows 设置 -> 隐私和安全性 -> 开发者选项 -> 开启「开发人员模式」并重启电脑；运行本包内置的 check_env.bat 可在 2 秒内自动检测该项是否已生效。

### Q2：国内运行 MinerU 卡在 Downloading model 超时怎么办？
不要走默认的 HuggingFace 源。直接运行本包内置的 start_cn_mirror.bat，它会自动将模型源切换至阿里云 ModelScope（魔搭社区）并固定本地 MODELSCOPE_CACHE 目录，实现满速拉取与断点续传。

### Q3：没有独立显卡（纯 CPU 或 6G 轻薄本）能跑 MinerU 一键整合包吗？
可以。纯 CPU（建议 ≥ 16GB 内存）支持完整转换，只是单页速度较慢；6GB–8GB 显存的 NVIDIA 显卡可将 configs/mineru.sample.json 中的 device-mode 设为 cuda，复杂学术论文与跨页财报转换速度可提升数倍。

### Q4：为什么强调解压路径不能有中文或空格？
Python 科学计算底层扩展与部分 C++ OCR 库在 Windows 下遇到中文或空格路径会导致动态链接库加载失败。请务必直接解压到类似 D:\MinerU_Pack 的纯英文短路径。

### Q5：如何确认下载的 8.4 GB 整合包没有被篡改或损坏？
本仓库 scripts/ 下所有启动与校验脚本全部明文开源可读；解压前右键运行 verify_sha256.ps1 核对与 README 公布的 SHA-256 哈希值一致即可确保原版无捆绑。

---

## 相关入口与版本更新
- 在线检索与全系列开源整合包索引：https://aiepochlab.pages.dev
- 微信公众号获取更新通知：搜索「**AI Epoch Lab**」回复关键词 `PDF一键包`
