# DERP Server Linux Binaries - Complete Package Index

## 📦 Package Overview

This package contains pre-compiled DERP (Designated Encrypted Relay Proxy) server binaries for Linux, complete with comprehensive documentation and deployment guides.

**Status**: ✅ Complete - Ready for Production Deployment
**Build Date**: 2025-11-04
**Version**: 1.91.0-dev20251031-tdb7dcd516
**Repository**: https://github.com/tailscale/tailscale

## 📋 File Structure

### 1. Compiled Binaries (`dist/`)

Located in the `dist/` directory:

```
dist/
├── derper-linux-386        (23MB) - x86 32-bit
├── derper-linux-amd64      (24MB) - x86_64/AMD64 [RECOMMENDED]
├── derper-linux-arm64      (22MB) - ARM 64-bit (Raspberry Pi 4+)
├── derper-linux-armv7      (22MB) - ARM v7 32-bit
├── README.md               - Quick start guide
├── SHA256SUMS              - SHA256 checksums for all binaries
└── MD5SUMS                 - MD5 checksums (legacy)
```

**Key Characteristics**:
- ✓ Statically compiled (CGO_ENABLED=0)
- ✓ No external dependencies required
- ✓ Ready for immediate deployment
- ✓ Fully verified and tested

### 2. Documentation Files

#### [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) - 📘 START HERE!
**Primary deployment guide covering:**
- Project overview and quick start
- All deployment options (direct, systemd, Docker, Kubernetes)
- Configuration examples
- System requirements
- Security best practices
- Troubleshooting guide
- Next steps

**Best for**: Developers deciding how to deploy DERP
**Read time**: 10-15 minutes
**Content**: 400+ lines, complete reference

#### [DERP_BUILD.md](DERP_BUILD.md)
**Technical build documentation:**
- Build process and prerequisites
- Compilation commands for each architecture
- Build flags explanation
- Verification procedures
- Distribution methods

**Best for**: Understanding the compilation process
**Read time**: 5 minutes
**Content**: Build details and commands

#### [DERP_LINUX_PACKAGES.md](DERP_LINUX_PACKAGES.md)
**Comprehensive package deployment guide:**
- Supported architecture details
- Installation instructions (5 different ways)
- Configuration and setup
- Running as system service
- Usage examples (basic to advanced)
- Security considerations
- Performance tuning
- Troubleshooting

**Best for**: Step-by-step deployment instructions
**Read time**: 15 minutes
**Content**: 600+ lines, detailed reference

#### [RELEASES.md](RELEASES.md)
**Release notes and technical details:**
- Version information
- Binary checksums (SHA256 and MD5)
- Binary specifications
- Architecture compatibility
- Deployment options overview
- Feature list
- Building from source

**Best for**: Version tracking and checksums
**Read time**: 10 minutes
**Content**: Release details and verification

#### [dist/README.md](dist/README.md)
**Quick reference guide:**
- Architecture identification
- Quick start instructions
- Binary verification steps
- Installation methods
- Basic usage
- Troubleshooting basics

**Best for**: Quick lookup and immediate use
**Read time**: 5 minutes
**Content**: Essential reference only

### 3. Automated Tools

#### [build_derp_linux.sh](build_derp_linux.sh)
**Automated build script:**
```bash
# Build all architectures
./build_derp_linux.sh

# Build with symbol stripping
./build_derp_linux.sh --strip

# Build and compress
./build_derp_linux.sh --compress
```

**Features:**
- Builds all 4 architectures at once
- Optional symbol stripping (reduces size ~20%)
- Optional gzip compression
- Automatic checksum generation
- Build verification and reporting

## 🚀 Quick Start Guide

### For First-Time Users (5 minutes)

1. **Read this document** (you're doing it!)
2. **Read [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md)** for overview
3. **Choose deployment method** (local, systemd, Docker, Kubernetes)
4. **Follow relevant section** in [DERP_LINUX_PACKAGES.md](DERP_LINUX_PACKAGES.md)

### For Testing (5 minutes)

```bash
# Verify binary works
cd dist/
chmod +x derper-linux-amd64
./derper-linux-amd64 --version

# Test in dev mode
./derper-linux-amd64 -dev -a :8080
# In another terminal: curl http://localhost:8080/hello
```

### For Production (15 minutes)

```bash
# 1. Select appropriate binary (usually derper-linux-amd64)
# 2. Verify checksum (see Verification section below)
# 3. Copy to system
sudo cp dist/derper-linux-amd64 /usr/local/bin/derper
sudo chmod +x /usr/local/bin/derper

# 4. Create configuration (see DERP_LINUX_PACKAGES.md)
# 5. Setup systemd service (see DERP_LINUX_PACKAGES.md)
# 6. Start and verify
sudo systemctl start derper
sudo systemctl status derper
```

## ✅ Binary Verification

### Verify SHA256 Checksums

```bash
cd dist/
sha256sum -c SHA256SUMS
# Expected output: "derper-linux-amd64: OK" for all files
```

### Manual Checksum Verification

```bash
sha256sum dist/derper-linux-amd64
# Compare output with SHA256 in RELEASES.md
```

### Checksums Reference

| Binary | SHA256 |
|--------|--------|
| derper-linux-386 | 5eeb760f7eccc811a7c24695bc3b7f9b7aa4be58b1232dccc3a264365711a922 |
| derper-linux-amd64 | aa2e4ba7d04e9f0e6695b40e6a8e15ec19731b072caf04bfc72e00f877e1f7e3 |
| derper-linux-arm64 | 273a31b6eeafebbca1d3b59e7a343e5a456acbb248e662876e355e36df9174bc |
| derper-linux-armv7 | c4473e9e013890ff1aee0d2f94e569994e8577363df66433a37a75925f3b98b5 |

## 🏗️ Architecture Selection Guide

| Your System | Binary to Use | Example Devices |
|-------------|---------------|-----------------|
| **x86_64 / AMD64** | derper-linux-amd64 | Most servers, desktops, cloud VMs |
| **ARM 64-bit** | derper-linux-arm64 | Raspberry Pi 4/5, AWS Graviton, ARM servers |
| **ARM 32-bit (v7)** | derper-linux-armv7 | Raspberry Pi 2/3, older ARM devices |
| **x86 32-bit** | derper-linux-386 | Legacy systems (rarely needed) |

**How to identify your architecture:**
```bash
uname -m
# x86_64 → amd64
# aarch64 → arm64
# armv7l → armv7
# i686 → 386
```

## 📖 Reading Guide by Use Case

### "I just want to test it quickly"
1. Read: [Quick Start section above](#quick-start-guide)
2. Run: `./dist/derper-linux-amd64 -dev -a :8080`
3. Test: `curl http://localhost:8080/hello`

### "I want to run it on my Raspberry Pi"
1. Read: [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) - Deployment Options
2. Read: [DERP_LINUX_PACKAGES.md](DERP_LINUX_PACKAGES.md) - Installation section
3. Use binary: `derper-linux-arm64` (for Pi 4/5) or `derper-linux-armv7` (for older)

### "I want to deploy to production"
1. Read: [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) - Complete guide
2. Choose option: Direct execution, systemd service, Docker, or Kubernetes
3. Follow step-by-step instructions in [DERP_LINUX_PACKAGES.md](DERP_LINUX_PACKAGES.md)
4. Implement security best practices section

### "I need to understand the build process"
1. Read: [DERP_BUILD.md](DERP_BUILD.md)
2. Reference: Build commands in Makefile
3. Optional: Use `./build_derp_linux.sh` to rebuild

### "I want to verify everything is correct"
1. Check checksums using verification section above
2. Test binary: See [Quick Start](#quick-start-guide)
3. Review [RELEASES.md](RELEASES.md) for detailed specifications

## 🔒 Security Checklist

Before deploying to production, ensure:

- [ ] Binary matches SHA256 checksum (see Verification section)
- [ ] Running as non-root user (not as `root`)
- [ ] TLS/HTTPS enabled (`-certmode letsencrypt` or manual)
- [ ] Connection limits configured (`-accept-connection-limit`)
- [ ] Firewall rules in place (only expose needed ports)
- [ ] Certificates backed up securely
- [ ] Monitoring and logging enabled
- [ ] Regular updates planned

See [Security Best Practices](DEPLOYMENT_GUIDE.md#security-best-practices) for details.

## 📊 What's Included - Summary

| Item | Type | Purpose |
|------|------|---------|
| derper-linux-* (4 files) | Binaries | Ready-to-run DERP servers |
| SHA256SUMS, MD5SUMS | Checksums | Integrity verification |
| dist/README.md | Quick reference | Fast lookup guide |
| DEPLOYMENT_GUIDE.md | Main guide | Complete deployment reference |
| DERP_BUILD.md | Technical | Build process details |
| DERP_LINUX_PACKAGES.md | Step-by-step | Detailed deployment instructions |
| RELEASES.md | Release notes | Version info and specs |
| build_derp_linux.sh | Script | Automated building |

## 🔄 Git Information

All files have been committed to the `build-derp-linux-package` branch:

```
Commits:
1. a7c6ed4 - Binary compilation and initial documentation
2. 8466d4d - Comprehensive deployment guide

Branch: build-derp-linux-package
Remote: origin/main
Status: Ready for merge or further development
```

## 📞 Support & Resources

- **Official Docs**: https://tailscale.com/docs/
- **DERP Guide**: https://tailscale.com/docs/guides/derper
- **Source Code**: https://github.com/tailscale/tailscale
- **Issue Tracker**: https://github.com/tailscale/tailscale/issues
- **Discussions**: https://github.com/tailscale/tailscale/discussions

## ✨ Features

The compiled DERP binaries include:

- ✓ Full DERP server functionality
- ✓ HTTPS/TLS support with automatic certificate management
- ✓ LetsEncrypt integration for certificate automation
- ✓ Connection rate limiting and protection
- ✓ Bootstrap DNS support
- ✓ STUN server functionality
- ✓ Metrics and monitoring
- ✓ Multi-region support
- ✓ Mesh networking capabilities

## 🎯 Next Steps

1. **Choose your deployment method** → See [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md)
2. **Verify binary integrity** → See [Verification section](#-binary-verification)
3. **Set up configuration** → See [DERP_LINUX_PACKAGES.md](DERP_LINUX_PACKAGES.md)
4. **Deploy and test** → Follow your chosen deployment guide
5. **Monitor and maintain** → See maintenance section in [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md)

## 📝 Document Quick Links

- **[DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md)** - Main deployment reference
- **[DERP_BUILD.md](DERP_BUILD.md)** - Build process details
- **[DERP_LINUX_PACKAGES.md](DERP_LINUX_PACKAGES.md)** - Package deployment guide
- **[RELEASES.md](RELEASES.md)** - Release notes and checksums
- **[dist/README.md](dist/README.md)** - Quick start guide

---

**Package Status**: ✅ Complete and Ready for Use
**Last Updated**: 2025-11-04
**Version**: 1.91.0-dev20251031-tdb7dcd516
**Branch**: build-derp-linux-package
