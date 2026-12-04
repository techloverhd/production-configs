# Jellyfin 12.4 Docker Compose (Intel QSV, AMD VA-API & NVIDIA NVENC)

Production-hardened Docker Compose templates for **Jellyfin 12.4** (`jellyfin/jellyfin:12.4`), running as non-root UID `1000:1000` with read-only media mounts and loopback-only HTTP binding (`127.0.0.1:8096`) for TLS reverse-proxy or WireGuard mesh termination.

**Full Step-by-Step Guide:** [Jellyfin vs Plex: Self-Host Jellyfin in Docker (No Paywalls)](https://techloverhd.com/2026/12/jellyfin-vs-plex-docker-hardware-transcoding/)

## Files

- `compose.yaml`: Default Intel Quick Sync (QSV) and AMD VA-API configuration using `/dev/dri:/dev/dri` and host `render` GID passthrough.
- `compose.nvidia.yaml`: NVIDIA NVENC configuration using `nvidia-container-toolkit` (`runtime: nvidia` + `capabilities: [gpu]`).

## Host Verification Commands

### 1. Intel QSV / AMD VA-API Render Node & GID
```bash
stat -c "%g" /dev/dri/renderD128
vainfo --display drm --device /dev/dri/renderD128
```
Update `group_add` in `compose.yaml` with the numeric GID returned by `stat -c "%g" /dev/dri/renderD128`.

### 2. Verify Hardware Transcoding Inside the Running Container
```bash
# Intel / AMD
docker exec -it jellyfin /usr/lib/jellyfin-ffmpeg/vainfo --display drm --device /dev/dri/renderD128

# NVIDIA
docker exec -it jellyfin nvidia-smi
```

### 3. Monitor Live GPU Transcoding Load
```bash
# Intel GPU engines (Video / VideoEnhance)
sudo intel_gpu_top

# NVIDIA NVDEC / NVENC utilization
nvidia-smi dmon -s u
```
