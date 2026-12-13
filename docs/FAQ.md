# 常见问题与 Windows 报错排查手册（FAQ）

> 本文覆盖 `OpenPack-CN MinerU-OneClick` 在 Windows 10/11 下最常遇到的 7 类真实报错与解决方案。

### Q1：安装或下载模型时报错 `OSError: [WinError 1313] 指定的特权不存在` 怎么办？
Windows 默认禁止普通账户创建符号链接（Symlink），而模型下载库默认会创建软链接。  
**解决步骤**：打开 `Windows 设置` → `隐私和安全性` → `开发者选项` → 打开 **开发人员模式（Developer Mode）** → **重启电脑**，再运行 `scripts/check_env.bat` 确认显示 `[PASS]`。

### Q2：用 Python 3.13 安装时提示 `Building wheel for simsimd / rapidocr failed`？
Python 3.13 太新，部分底层 C++ 科学计算扩展尚未发布全平台预编译轮子。  
**解决步骤**：直接使用本一键整合包内置的 `python_embed`（Python 3.11），或自行使用 Conda/uv 创建 `python=3.11` 虚拟环境后再用阿里云 PyPI 镜像安装。

### Q3：国内运行一直卡在 `Downloading model` 或 `ConnectionError` 超时？
默认源指向海外 HuggingFace。运行 `scripts/start_cn_mirror.bat` 会自动写入 `MINERU_MODEL_SOURCE=modelscope` 与 `HF_ENDPOINT=https://hf-mirror.com`，从魔搭社区高速下载。

### Q4：为什么装完后转换 PDF 全靠 CPU 跑、速度很慢？
PyPI 默认安装的 `torch` 通常是 CPU 版本。请先运行 `nvidia-smi` 确认显卡与驱动版本，再检查 `configs/mineru.sample.json` 中 `"device-mode"` 是否已设置为 `"cuda"`；如果自己重建环境，务必安装对应 CUDA 版本的 GPU PyTorch。

### Q5：6G 显存笔记本或纯 CPU 电脑能不能跑？
可以。纯 CPU（16GB 内存）可稳定转换普通文档；6GB 显存建议关闭高显存占用的浏览器/游戏进程，并在遇到长文档时拆分页数批量跑，防止 OOM。

### Q6：解压后启动立刻闪退或找不到 DLL？
90% 是因为解压路径包含中文（例如 `桌面`、`下载`、`新文件夹`）或空格。请直接解压到 `D:\mineru-pack` 这类纯英文短路径。

### Q7：如何确认压缩包安全无木马、未被二次篡改？
本仓库 `scripts/` 下所有脚本全部明文公开。下载完整压缩包后，右键使用 PowerShell 运行 `scripts/verify_sha256.ps1`，比对输出结果与 `README.md` 公布的 `SHA-256` 一致即可。
