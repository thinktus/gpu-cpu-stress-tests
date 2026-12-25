# gpu-cpu-stress-tests — GPU/CPU 压力测试套件

NVIDIA GPU 压测（4 种模式）+ Intel/AMD CPU 压测，附自包含 Debian 包。

## 开箱即用（推荐：下载 Release 自包含 deb）

从 [Releases](https://github.com/thinktus/gpu-cpu-stress-tests/releases) 下载 `gpucpustress_1.0.0_amd64.deb`（130.5 MB，内置独立 Python 3.13 运行时 + cupy-cuda13x + numpy + psutil + pynvml 等全部依赖 + 压测脚本与启动器），然后：

```bash
sudo apt install ./gpucpustress_1.0.0_amd64.deb
gpucpustress-gpu -m matrix -d 60 -t 80 -g 0   # GPU 压测
gpucpustress-cpu -d 60 -t 80                  # Intel CPU 压测
```

无需 pip / apt 安装任何 Python 依赖，只依赖系统基础库（libc6/libstdc++6/libgcc-s1）与 NVIDIA 驱动。

## 仓库内容（源码）

- `src/`：原始压测脚本与文档
  - `nvidia_gpu_stress_test.py` / `intel_cpu_stress_test.py` / `amd_cpu_stress_test.py` / `gpu.sh` / `README.md` / `LICENSE`
  - 注意：`.venv/` 与 deb 体积过大未纳入 git；若要从源码运行，需自行 `pip install cupy-cuda13x numpy psutil nvidia-ml-py3 PyOpenGL` 并具备 CUDA 环境。
- `使用说明.md` — 详细命令与参数
- `验证结果.md` — 本机实测数据（RTX 4060 Laptop，GPU 89.8% / 54.1°C / 33W，CPU 32 核 ~80%）

## 环境要求

NVIDIA 驱动支持 CUDA 13.x（GPU 压测）；x86_64 Linux（CPU 压测）。
