# DERP Server Binary Build Guide

This document describes the compilation of DERP (Designated Encrypted Relay Proxy) server binaries for Linux platforms.

## Build Information

- **Project**: Tailscale DERP Server
- **Repository**: https://github.com/tailscale/tailscale
- **Branch**: build-derp-linux-package
- **Go Version**: 1.25.3
- **Build Date**: 2025-11-04

## Compiled Binaries

The following Linux architecture binaries have been compiled:

| Architecture | Binary Name | Size | Status |
|---|---|---|---|
| x86_64 (amd64) | derper-linux-amd64 | ~24MB | ✓ Working |
| ARM 64-bit | derper-linux-arm64 | ~22MB | ✓ Working |
| ARM 32-bit (v7) | derper-linux-armv7 | ~22MB | ✓ Working |
| x86 32-bit | derper-linux-386 | ~23MB | ✓ Working |

## Build Process

### Prerequisites
- Go 1.25+ (provided via `./tool/go`)
- Linux development environment

### Build Commands

To build DERP binaries for all Linux architectures:

```bash
cd /home/engine/project

# Linux x86_64 (amd64)
GOOS=linux GOARCH=amd64 CGO_ENABLED=0 ./tool/go build -o dist/derper-linux-amd64 ./cmd/derper

# Linux ARM 64-bit
GOOS=linux GOARCH=arm64 CGO_ENABLED=0 ./tool/go build -o dist/derper-linux-arm64 ./cmd/derper

# Linux ARM 32-bit (v7)
GOOS=linux GOARCH=arm GOARM=7 CGO_ENABLED=0 ./tool/go build -o dist/derper-linux-armv7 ./cmd/derper

# Linux x86 32-bit
GOOS=linux GOARCH=386 CGO_ENABLED=0 ./tool/go build -o dist/derper-linux-386 ./cmd/derper
```

### Build Flags Explanation

- `GOOS=linux`: Target operating system
- `GOARCH`: Target CPU architecture (amd64, arm64, arm, 386)
- `GOARM=7`: ARM version (7 for ARMv7)
- `CGO_ENABLED=0`: Disable C bindings for static compilation
- `-o dist/derper-linux-*`: Output binary path

## Verification

To verify the compiled binaries:

```bash
# Check if binary is executable
./dist/derper-linux-amd64 --version

# Display help information
./dist/derper-linux-amd64 -h
```

## Version Information

Current compiled version: `1.91.0-dev20251031-tdb7dcd516`

## Usage

The DERP server binary can be run directly on Linux systems with the target architecture:

```bash
./derper-linux-amd64 -a :443 -c /path/to/config.yaml
```

### Common Flags

- `-a`: Server HTTP/HTTPS listen address (default ":443")
- `-c`: Config file path
- `-certmode`: Certificate mode (manual or letsencrypt)
- `-certdir`: Directory for storing certificates
- `-derp`: Enable/disable DERP server functionality
- `-h`: Display help information

## Distribution

These binaries can be distributed to Linux systems matching their architecture:

- `derper-linux-amd64`: For x86_64/amd64 systems (most common desktops/servers)
- `derper-linux-arm64`: For ARM 64-bit systems (Raspberry Pi 4+, modern ARM servers)
- `derper-linux-armv7`: For ARM 32-bit v7 systems (older ARM devices)
- `derper-linux-386`: For x86 32-bit systems (legacy systems)

## Notes

- All binaries are statically linked (CGO_ENABLED=0)
- No external dependencies required for runtime execution
- Binary sizes are approximately 22-24MB each (uncompressed)
- Built in the `build-derp-linux-package` branch
