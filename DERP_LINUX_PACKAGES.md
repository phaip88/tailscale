# DERP Server Linux Packages

This document provides information about the compiled DERP server binaries for Linux.

## Overview

The DERP (Designated Encrypted Relay Proxy) server is a critical component of the Tailscale mesh networking infrastructure. This package contains pre-compiled binaries ready for deployment on Linux systems.

## Available Packages

### Supported Linux Architectures

All binaries are statically linked and can run on any Linux system with matching architecture, without additional dependencies.

#### 1. x86_64/AMD64 (`derper-linux-amd64`)
- **Target Systems**: Intel/AMD x86_64 processors
- **Typical Use**: Desktop computers, servers, cloud VMs (EC2, GCP, Azure, DigitalOcean, etc.)
- **Size**: ~24MB
- **Compatibility**: Ubuntu, Debian, CentOS, Fedora, Alpine, etc. (all modern Linux distributions)

#### 2. ARM 64-bit (`derper-linux-arm64`)
- **Target Systems**: ARM 64-bit processors
- **Typical Use**: Raspberry Pi 4/5, AWS Graviton, Modern ARM servers, Apple Silicon (via Docker/VM)
- **Size**: ~22MB
- **Compatibility**: Ubuntu, Debian, Raspberry Pi OS (64-bit), etc.

#### 3. ARM 32-bit v7 (`derper-linux-armv7`)
- **Target Systems**: ARM v7 32-bit processors
- **Typical Use**: Raspberry Pi 2/3, older ARM devices
- **Size**: ~22MB
- **Compatibility**: Raspberry Pi OS (32-bit), Debian ARM, etc.

#### 4. x86 32-bit (`derper-linux-386`)
- **Target Systems**: Intel x86 32-bit processors
- **Typical Use**: Legacy systems
- **Size**: ~23MB
- **Compatibility**: Older Linux distributions

## Installation

### Quick Start

1. **Identify your system architecture**:
   ```bash
   uname -m
   # Output: x86_64 -> use amd64
   #         aarch64 -> use arm64
   #         armv7l  -> use armv7
   #         i686    -> use 386
   ```

2. **Download the appropriate binary**:
   ```bash
   # For x86_64 systems
   wget https://github.com/tailscale/tailscale/releases/download/v1.91.0/derper-linux-amd64
   # or
   curl -O https://github.com/tailscale/tailscale/releases/download/v1.91.0/derper-linux-amd64
   ```

3. **Make it executable**:
   ```bash
   chmod +x derper-linux-amd64
   ```

4. **Run the DERP server**:
   ```bash
   ./derper-linux-amd64 -a :443 -c /etc/derp/config.yaml
   ```

## Configuration

### Basic Setup

Create a configuration file `/etc/derp/config.yaml`:

```yaml
# Listen address
listen_address: ":443"

# Certificate configuration
certmode: "letsencrypt"
certdir: "/var/cache/derp-certs"

# Server settings
region_id: 1
region_name: "Region Name"
```

### Running as System Service

Create `/etc/systemd/system/derper.service`:

```ini
[Unit]
Description=Tailscale DERP Server
After=network.target

[Service]
Type=simple
User=derp
Group=derp
ExecStart=/usr/local/bin/derper-linux-amd64 -a :443 -c /etc/derp/config.yaml
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

Then:

```bash
sudo systemctl daemon-reload
sudo systemctl enable derper
sudo systemctl start derper
```

## Usage Examples

### Basic Server (HTTP on port 8080)
```bash
./derper-linux-amd64 -a :8080 -dev
```

### Production Server (HTTPS on port 443)
```bash
./derper-linux-amd64 -a :443 -c /etc/derp/config.yaml
```

### Manual Certificate Management
```bash
./derper-linux-amd64 -a :443 -certmode manual -certdir /etc/derp/certs
```

### Advanced Options
```bash
./derper-linux-amd64 \
  -a :443 \
  -c /etc/derp/config.yaml \
  -accept-connection-limit 1000 \
  -accept-connection-burst 100 \
  -derp=true
```

## Command-Line Options

```
Usage: derper [flags]

  -a                    Server listen address (default ":443")
  -c                    Config file path
  -certdir              Directory for storing certificates
  -certmode             Certificate mode: manual, letsencrypt (default "letsencrypt")
  -derp                 Enable DERP server (default true)
  -dev                  Development mode (disables HTTPS)
  -region-id           DERP region ID
  -region-name         DERP region name
  -map-variant         Map variant name
  -stun-port           STUN listener port (default 3478)
  -verify-clients      Verify client credentials
  -bootstrap-dns       Enable bootstrap DNS
  -h, -help            Show help message
  --version            Show version information
```

## Verification

### Check Binary Information
```bash
# Get version
./derper-linux-amd64 --version

# Get detailed help
./derper-linux-amd64 -h

# Test in development mode
./derper-linux-amd64 -dev -a :8080
```

### Check if Running
```bash
curl http://localhost:8080/hello
```

## Security Considerations

1. **Run as non-root user**: Create a dedicated `derp` user and run the service with least privileges
2. **Firewall configuration**: Allow traffic on port 443 (or your configured port)
3. **Certificate management**: Use LetsEncrypt or manually manage certificates
4. **Resource limits**: Set appropriate connection limits using `-accept-connection-limit`
5. **Monitoring**: Monitor CPU, memory, and network usage
6. **Updates**: Regularly check for and apply security updates

## Performance Tuning

### For High-Traffic Deployments

```bash
./derper-linux-amd64 \
  -a :443 \
  -accept-connection-limit 50000 \
  -accept-connection-burst 1000 \
  -c /etc/derp/config.yaml
```

### System Optimization (Linux)

```bash
# Increase file descriptor limits
ulimit -n 100000

# Tune network stack
sysctl -w net.core.somaxconn=32768
sysctl -w net.ipv4.tcp_max_syn_backlog=32768
```

## Troubleshooting

### Binary Not Executing
```bash
# Check file permissions
ls -l derper-linux-amd64

# Make executable if needed
chmod +x derper-linux-amd64
```

### Port Already in Use
```bash
# Find process using the port
lsof -i :443

# Kill the process
sudo kill -9 <PID>
```

### Certificate Issues
```bash
# Check certificate directory permissions
ls -la /var/cache/derp-certs

# Ensure proper ownership
sudo chown -R derp:derp /var/cache/derp-certs
```

## Distribution & Deployment

### Docker
```dockerfile
FROM alpine:latest
RUN apk add --no-cache ca-certificates
COPY derper-linux-amd64 /usr/local/bin/
EXPOSE 443
ENTRYPOINT ["/usr/local/bin/derper-linux-amd64"]
```

### Kubernetes
```yaml
apiVersion: v1
kind: Pod
metadata:
  name: derper
spec:
  containers:
  - name: derper
    image: tailscale/derper:latest
    ports:
    - containerPort: 443
```

### Package Managers
The binaries can be packaged for various distributions:
- `.deb` for Debian/Ubuntu
- `.rpm` for CentOS/Fedora
- `.apk` for Alpine

## Source Code

The source code for DERP server is available at: https://github.com/tailscale/tailscale/tree/main/cmd/derper

## Related Resources

- [Tailscale Documentation](https://tailscale.com/docs/)
- [DERP Server Guide](https://tailscale.com/docs/guides/derper)
- [GitHub Repository](https://github.com/tailscale/tailscale)

## Support

For issues, feature requests, or contributions, visit: https://github.com/tailscale/tailscale/issues
