# 灵犀 OCR：生成 Windows EXE 安装程序

本项目需要 Windows x64 构建环境才能生成真正可运行的 Windows EXE。仓库已附带 GitHub Actions 工作流，构建结果包括：

- `LingxiOCR-Setup-Windows-x64.exe`：Windows 安装程序，双击即可安装。
- `LingxiOCR-Portable-Windows-x64.zip`：免安装便携版目录压缩包。

## 使用 GitHub Actions 构建

1. 在 GitHub 新建一个空仓库，例如 `lingxi-ocr`。
2. 解压本压缩包，将解压后的**全部文件和隐藏目录**上传到仓库根目录。请确认 `.github/workflows/build-windows.yml` 位于仓库根目录下的 `.github/workflows/` 中，而不是再嵌套一层 `lingxi_ocr` 目录。
3. 打开仓库的 **Actions** 页面，选择 **Build Lingxi OCR Windows Installer**。
4. 点击 **Run workflow**。Windows Runner 会安装 Python 依赖、下载离线 OCR 模型、构建桌面应用并生成安装程序。
5. 构建成功后，进入本次运行页面底部的 **Artifacts**，下载 `LingxiOCR-Windows-x64`。压缩包中包含 `.exe` 安装程序和便携版 ZIP。

## 在本机 Windows 构建

安装 Python 3.11 x64 和 Inno Setup 6，然后在 PowerShell 中运行：

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\build_windows.ps1
```

安装程序输出在：

```text
installer\LingxiOCR-Setup-Windows-x64.exe
```

## 说明

当前开发容器不是 Windows 环境，没有 Windows PE 工具链或 Wine，不能在该容器中可靠地编译或验证 Windows EXE。因此这里交付的是可直接上传到仓库并触发 Windows 云构建的完整工程，不把 Linux 可执行文件或脚本改名冒充 Windows EXE。
