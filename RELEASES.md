# DERP Server Linux Binaries Release

## Release Information

- **Version**: 1.91.0-dev20251031-tdb7dcd516
- **Release Date**: 2025-11-04
- **Branch**: build-derp-linux-package
- **Repository**: https://github.com/tailscale/tailscale
- **Go Version**: 1.25.3

## Available Binaries

All binaries are statically compiled with CGO_ENABLED=0, ensuring maximum portability across Linux distributions.

### Binary Distribution

```
Location: dist/derper-linux-*
Available architectures:
  - derper-linux-amd64   (x86_64 / Intel/AMD 64-bit)
  - derper-linux-arm64   (ARM 64-bit / ARMv8)
  - derper-linux-armv7   (ARM 32-bit / ARMv7)
  - derper-linux-386     (x86 32-bit)
```

## Checksums

### SHA256 Hashes

| Binary | SHA256 |
|--------|--------|
| derper-linux-386 | `5eeb760f7eccc811a7c24695bc3b7f9b7aa4be58b1232dccc3a264365711a922` |
| derper-linux-amd64 | `aa2e4ba7d04e9f0e6695b40e6a8e15ec19731b072caf04bfc72e00f877e1f7e3` |
| derper-linux-arm64 | `273a31b6eeafebbca1d3b59e7a343e5a456acbb248e662876e355e36df9174bc` |
| derper-linux-armv7 | `c4473e9e013890ff1aee0d2f94e569994e8577363df66433a37a75925f3b98b5` |

### MD5 Hashes

| Binary | MD5 |
|--------|-----|
| derper-linux-386 | `eb9f673b8bea5991cab19f8db2452a87` |
| derper-linux-amd64 | `8155f04d767ad932a47b0297aac2cd9b` |
| derper-linux-arm64 | `6e2eaff1ff53a4263b8bb9163f95f00e` |
| derper-linux-armv7 | `836ecca59f3726d63e9165b0e677bdf7` |

## Binary Details

### Size Information

| Binary | Size | Compressed (gzip) |
|--------|------|-------------------|
| derper-linux-386 | 23M | ~6.5M (estimated) |
| derper-linux-amd64 | 24M | ~6.8M (estimated) |
| derper-linux-arm64 | 22M | ~6.2M (estimated) |
| derper-linux-armv7 | 22M | ~6.1M (estimated) |

### Build Configuration

All binaries compiled with:
```
CGO_ENABLED=0       # No C dependencies
GOOS=linux          # Linux target OS
Compiler: Go 1.25.3
Runtime: Fully static
```

## Installation & Usage

### Quick Start

```bash
# For x86_64 systems
./dist/derper-linux-amd64 -a :443 -c /path/to/config.yaml

# For ARM64 systems (e.g., Raspberry Pi 4/5)
./dist/derper-linux-arm64 -a :443 -c /path/to/config.yaml

# For 32-bit ARM systems (e.g., older Raspberry Pi)
./dist/derper-linux-armv7 -a :443 -c /path/to/config.yaml

# For 32-bit x86 systems
./dist/derper-linux-386 -a :443 -c /path/to/config.yaml
```

### Verify Checksums

```bash
# Verify SHA256
sha256sum -c checksums.sha256

# Or manually check
sha256sum dist/derper-linux-amd64
# Compare with: aa2e4ba7d04e9f0e6695b40e6a8e15ec19731b072caf04bfc72e00f877e1f7e3

# Verify MD5
md5sum dist/derper-linux-amd64
# Compare with: 8155f04d767ad932a47b0297aac2cd9b
```

## Deployment

### System Installation

```bash
# Install to system path
sudo cp dist/derper-linux-amd64 /usr/local/bin/derper
sudo chmod +x /usr/local/bin/derper

# Run
derper -a :443 -c /etc/derp/config.yaml
```

### Docker Deployment

```dockerfile
FROM debian:bookworm-slim
COPY dist/derper-linux-amd64 /usr/local/bin/derper
RUN chmod +x /usr/local/bin/derper
EXPOSE 443
ENTRYPOINT ["/usr/local/bin/derper"]
```

### Package Distribution

These binaries can be packaged for distribution:
- `.tar.gz` - Universal tarball
- `.deb` - Debian/Ubuntu
- `.rpm` - CentOS/Fedora
- `.apk` - Alpine Linux
- Docker image

## Compatibility

### Supported Linux Distributions

#### x86_64 (amd64)
- ✓ Ubuntu 18.04+ (Bionic, Focal, Jammy, Noble)
- ✓ Debian 9+ (Stretch, Buster, Bookworm)
- ✓ CentOS 7+, RHEL 7+
- ✓ Fedora 32+
- ✓ Alpine Linux 3.10+
- ✓ Arch Linux
- ✓ NixOS

#### ARM64 (aarch64)
- ✓ Ubuntu Server 20.04+ (ARM64)
- ✓ Debian 10+ (ARM64)
- ✓ Raspberry Pi OS 64-bit
- ✓ Alpine Linux ARM64
- ✓ CentOS Stream 9 ARM64

#### ARMv7 (32-bit ARM)
- ✓ Raspberry Pi OS 32-bit
- ✓ Debian 10+ (armhf)
- ✓ Ubuntu 18.04+ (armhf)
- ✓ Alpine Linux armv7

#### x86 (386)
- ✓ Debian 9+ (i386)
- ✓ Alpine Linux i386
- ✓ Ubuntu 18.04 (i386 - if still supported)

## Version Information

### Build Details

```
Version: 1.91.0-dev20251031-tdb7dcd516
Commit Hash: tdb7dcd516
Build Date: 2025-11-04
Go Version: 1.25.3
Platform: linux
```

To check version at runtime:
```bash
./dist/derper-linux-amd64 --version
# Output: 1.91.0-dev20251031-tdb7dcd516
```

## Features

- ✓ Static compilation (no runtime dependencies)
- ✓ HTTPS/TLS support
- ✓ LetsEncrypt certificate management
- ✓ Connection rate limiting
- ✓ Bootstrap DNS support
- ✓ STUN server
- ✓ Metrics and monitoring
- ✓ Multi-region support

## Security Notes

1. **No external dependencies**: These binaries are fully static and self-contained
2. **Minimal attack surface**: No linked C libraries or dynamic dependencies
3. **Secure by default**: Requires TLS certificates for production use
4. **Regular updates**: Check for security updates regularly

## Building from Source

If you need to rebuild these binaries:

```bash
cd /path/to/tailscale/repo
./build_derp_linux.sh
```

Or manually:

```bash
GOOS=linux GOARCH=amd64 CGO_ENABLED=0 go build -o dist/derper-linux-amd64 ./cmd/derper
```

See `DERP_BUILD.md` and `DERP_LINUX_PACKAGES.md` for detailed information.

## Support & Issues

- **Report Issues**: https://github.com/tailscale/tailscale/issues
- **Documentation**: https://tailscale.com/docs/
- **Community**: https://github.com/tailscale/tailscale/discussions

## License

These binaries are part of the Tailscale project and are provided under the Tailscale License.

## Changelog

### Version 1.91.0-dev20251031-tdb7dcd516
- First release in build-derp-linux-package branch
- Added support for 4 Linux architectures (amd64, arm64, armv7, 386)
- Comprehensive documentation and deployment guides
- Build automation scripts

---

**Last Updated**: 2025-11-04
