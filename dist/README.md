# DERP Server Linux Binaries

This directory contains compiled DERP server binaries for Linux.

## Files

### Binaries
- `derper-linux-386` - x86 32-bit binary
- `derper-linux-amd64` - x86_64/AMD64 binary (most common)
- `derper-linux-arm64` - ARM 64-bit binary (Raspberry Pi 4+, ARM servers)
- `derper-linux-armv7` - ARM 32-bit v7 binary (older Raspberry Pi)

### Checksums
- `SHA256SUMS` - SHA256 checksums for all binaries
- `MD5SUMS` - MD5 checksums for all binaries (legacy)

## Quick Start

### 1. Identify Your System Architecture

```bash
uname -m
```

Output reference:
- `x86_64` → Use `derper-linux-amd64`
- `aarch64` → Use `derper-linux-arm64`
- `armv7l` → Use `derper-linux-armv7`
- `i686` → Use `derper-linux-386`

### 2. Verify Binary Integrity (Recommended)

```bash
# Verify SHA256 checksum
sha256sum -c SHA256SUMS

# Or check specific binary
sha256sum derper-linux-amd64
```

### 3. Make Binary Executable

```bash
chmod +x derper-linux-amd64
```

### 4. Run the DERP Server

**Development mode (HTTP on port 8080):**
```bash
./derper-linux-amd64 -dev -a :8080
```

**Production mode (requires TLS certificate):**
```bash
./derper-linux-amd64 -a :443 -certmode letsencrypt
```

**With configuration file:**
```bash
./derper-linux-amd64 -a :443 -c /path/to/config.yaml
```

## Configuration

Create a configuration file (e.g., `config.yaml`):

```yaml
listen_address: ":443"
certmode: "letsencrypt"
certdir: "/var/cache/derper-certs"
region_id: 1
region_name: "My Region"
```

## Installation

### System-wide Installation

```bash
# Copy binary to system path
sudo cp derper-linux-amd64 /usr/local/bin/derper
sudo chmod +x /usr/local/bin/derper

# Verify installation
derper --version
```

### Run as System Service

Create `/etc/systemd/system/derper.service`:

```ini
[Unit]
Description=Tailscale DERP Server
After=network.target

[Service]
Type=simple
User=derp
Group=derp
ExecStart=/usr/local/bin/derper -a :443 -c /etc/derp/config.yaml
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

Enable and start:

```bash
sudo systemctl daemon-reload
sudo systemctl enable derper
sudo systemctl start derper
sudo systemctl status derper
```

## Command-Line Options

```bash
./derper-linux-amd64 -h
```

Key options:
- `-a` - Listen address (default: ":443")
- `-c` - Configuration file path
- `-certmode` - Certificate mode: manual, letsencrypt (default: "letsencrypt")
- `-certdir` - Directory for storing certificates
- `-dev` - Development mode (HTTP only, no TLS)
- `-derp` - Enable DERP server (default: true)
- `-h` - Show help
- `--version` - Show version

## Troubleshooting

### Binary Not Found
```bash
# Check if file exists and is executable
ls -la derper-linux-amd64

# Make it executable if needed
chmod +x derper-linux-amd64
```

### Port Already in Use
```bash
# Find what's using port 443
sudo lsof -i :443

# Kill the process if needed
sudo kill -9 <PID>
```

### Permission Denied
```bash
# Make binary executable
chmod +x derper-linux-amd64

# Or run with sudo
sudo ./derper-linux-amd64 -a :443
```

### Connection Issues
```bash
# Test in development mode first (no TLS required)
./derper-linux-amd64 -dev -a :8080

# Check if listening
netstat -tlnp | grep derper
# or
lsof -i :8080
```

## Verification

### Check Version
```bash
./derper-linux-amd64 --version
```

### Test Connectivity
```bash
# In development mode
./derper-linux-amd64 -dev -a :8080 &

# In another terminal
curl http://localhost:8080/hello
```

## System Requirements

- **OS**: Linux (any distribution)
- **Architecture**: Matching binary (amd64, arm64, armv7, or 386)
- **Memory**: Minimum 256MB, recommended 512MB+
- **Disk**: ~30MB for binary and logs
- **Network**: Outbound HTTPS access for certificate validation
- **Ports**: Port 443 (or configured port) must be accessible

## Security

1. **Use HTTPS in production**: Always use `-certmode letsencrypt` or manage certificates manually
2. **Run as non-root**: Create a dedicated user for the derper service
3. **Firewall rules**: Only expose necessary ports (443 by default)
4. **Regular updates**: Rebuild binaries regularly from latest sources
5. **Monitor logs**: Check system logs for errors or security issues

## Supported Distributions

### x86_64 (amd64)
- Ubuntu 18.04+ (all versions)
- Debian 9+ (all versions)
- CentOS 7+, RHEL 7+
- Fedora 32+
- Alpine Linux 3.10+
- Any Linux with glibc or musl

### ARM64
- Ubuntu Server 20.04+ (ARM64)
- Debian 10+ (ARM64)
- Raspberry Pi OS 64-bit
- Alpine Linux ARM64

### ARMv7
- Raspberry Pi OS 32-bit
- Debian armhf
- Ubuntu armhf

### i386
- Debian i386
- Alpine Linux i386
- 32-bit Linux systems

## Version Information

Current version: `1.91.0-dev20251031-tdb7dcd516`

For more information, see:
- `../DERP_BUILD.md` - Build information
- `../DERP_LINUX_PACKAGES.md` - Package details
- `../RELEASES.md` - Release notes and checksums

## Getting Help

- **Documentation**: https://tailscale.com/docs/
- **Issues**: https://github.com/tailscale/tailscale/issues
- **Source**: https://github.com/tailscale/tailscale
