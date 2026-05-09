# docker-images

Personal Docker images built on Arch Linux. All images are published to Docker Hub under `bcap/` and target `linux/amd64`.

## Image hierarchy

```
archlinux:base
  └─ bcap/base          # base Arch Linux environment
       ├─ bcap/netshoot  # network/observability toolbox
       └─ bcap/base-ai   # JupyterLab + ML libraries
            ├─ bcap/ai:cuda-latest   # + NVIDIA CUDA
            └─ bcap/ai:rocm-latest   # + AMD ROCm
```

## Images

### `bcap/base`

Arch Linux with a curated set of everyday tools. Ships with:
- zsh + oh-my-zsh as the default shell
- `paru` AUR helper
- `uv` Python package manager
- Common utilities: curl, wget, git, vim, jq, rsync, htop, ssh, compression tools
- Non-root user `user` (UID 1000) with passwordless sudo

```bash
docker run --rm -it bcap/base
```

### `bcap/netshoot`

Extends `bcap/base` with network, observability, and performance tools:

| Category | Tools |
|----------|-------|
| Packet capture | tcpdump, wireshark-cli, ngrep |
| Network scanning | nmap, mtr, traceroute |
| Connectivity | netcat, socat, iperf, iperf3 |
| DNS | bind (dig) |
| eBPF/tracing | bpftrace, bcc, strace, ltrace |
| HTTP | httpie, curl |
| gRPC/load | grpcurl, fortio |
| AWS | aws-cli |
| Misc | iproute2, iputils, iptables, nftables, conntrack-tools, lsof, pv, parallel, scapy |

```bash
docker run --rm -it bcap/netshoot
```

### `bcap/base-ai`

Extends `bcap/base` with a JupyterLab environment for ML work:
- JupyterLab (via `uv tool`)
- Python project with: `torch`, `transformers`, `datasets`, `evaluate`
- A base `notebook.ipynb` ready to use

```bash
# port mapping required to access JupyterLab
docker run --rm -it -p 8888:8888 bcap/base-ai

# mount a local directory to persist notebooks
docker run --rm -it -p 8888:8888 -v $(pwd)/notebooks:/home/user/notebook bcap/base-ai
```

Open http://localhost:8888 in your browser (no token required).

### `bcap/ai:cuda-latest`

Extends `bcap/base-ai` with NVIDIA CUDA support (`cuda`, `nvidia-utils`, `opencl-nvidia`). Requires the NVIDIA container runtime.

```bash
docker run --rm -it -p 8888:8888 --gpus all bcap/ai:cuda-latest

# with persistent notebooks
docker run --rm -it -p 8888:8888 --gpus all -v $(pwd)/notebooks:/home/user/notebook bcap/ai:cuda-latest
```

### `bcap/ai:rocm-latest`

Extends `bcap/base-ai` with AMD ROCm support (`rocm-hip-sdk`, `rocm-opencl-sdk`).

```bash
docker run --rm -it -p 8888:8888 --device /dev/kfd --device /dev/dri bcap/ai:rocm-latest

# with persistent notebooks
docker run --rm -it -p 8888:8888 --device /dev/kfd --device /dev/dri -v $(pwd)/notebooks:/home/user/notebook bcap/ai:rocm-latest
```

For integrated AMD GPUs you may need to set `HSA_OVERRIDE_GFX_VERSION` to match your hardware:

```bash
docker run --rm -it -p 8888:8888 --device /dev/kfd --device /dev/dri \
  -e HSA_OVERRIDE_GFX_VERSION=11.0.0 \
  bcap/ai:rocm-latest
```

## Building

Requires Docker with `buildx`.

```bash
make build   # build all images
make push    # build and push to Docker Hub

# single target
docker buildx bake base
docker buildx bake netshoot
docker buildx bake base-ai
docker buildx bake ai-cuda
docker buildx bake ai-rocm

# custom tag
TAG=v1.2.3 make build
```
