# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
make build   # build all images locally
make push    # build and push all images to Docker Hub
```

To build a single target:
```bash
docker buildx bake <target>   # e.g. base, netshoot, base-ai, ai-cuda, ai-rocm
```

To override the tag (default: `latest`):
```bash
TAG=v1.2.3 make build
```

## Architecture

All images use `docker buildx bake` via `docker-bake.hcl`. The build graph:

```
archlinux:base
  └─ bcap/base          # Arch Linux + zsh/oh-my-zsh, user UID 1000, paru (AUR helper)
       ├─ bcap/netshoot  # network/observability toolbox (nmap, tcpdump, bpftrace, fortio, grpcurl…)
       └─ bcap/base-ai   # bcap/base + jupyterlab + uv + torch/transformers/datasets
            ├─ bcap/ai:cuda-*   # + CUDA + nvidia-utils
            └─ bcap/ai:rocm-*   # + ROCm HIP/OpenCL; HSA_OVERRIDE_GFX_VERSION=11.0.0 for Ryzen AI MAX+ 395
```

All images target `linux/amd64` only. Images are published to Docker Hub under the `bcap/` namespace.

`bcap/base` uses a two-stage build: stage 1 compiles `paru` (AUR helper) from source on Arch; stage 2 copies the binary into the published image. Subsequent images install AUR packages via `paru` as the non-root `user` (UID 1000).

The AI images expose port `8888` for JupyterLab (no token auth, `--allow-root`).
