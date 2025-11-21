# FT_Onion

**Summary**: Unleash the power of anonymity on the Internet  
**Version**: 1.00

## Overview

The goal of this project is to create a web page and make it accessible from the Tor network by creating a hidden service. The hidden service is a web service that hides on the Tor network.

**What is the Tor network?**

*The Silk Road stretched across the entire Asian continent, connecting China with Mongolia, Persia, India, the Middle East, Turkey, Europe, and Africa. Despite the name, it was not the valuable cloth that was primarily traded. Glass, leather, weapons or war machines traveled the world, expanding industrial discoveries, printing techniques, gunpowder or the compass.*

## Mandatory Part

You must run a web server that shows a webpage on the Tor network.

### Requirements

- **Static Web Page**: The service must have a static web page: a single `index.html` file. The page will be accessible through a URL of the type `xxxxxxxxx.onion`. The content displayed on the page is up to you.

- **Web Server**: **Nginx** will be used to configure the web server. No other server or framework is allowed.

- **HTTP Access**: Access to the static page via HTTP on port 80 must be enabled.

- **SSH Access**: Access to the server via SSH on port 4242 must be enabled.

- **Network Configuration**: You should not open any ports or set any firewall rules.

### Files to Submit

| Files to submit |
|-----------------|
| `index.html` |
| `nginx.conf` |
| `sshd_config` |
| `torrc` |

You can use anything you want in order to validate this project. It is noted that you should be careful not to go too far. However, you need to justify your choices and add what is needed to your repository. Whether it is a docker image or something else. If you choose to use a VM you don't have to push it in your repository.

## Features

### 🔒 Security Features
- **Anonymous Hosting**: Complete traffic anonymization through Tor network
- **Isolated Environment**: Docker containerization prevents system compromise
- **Encrypted Communications**: End-to-end encryption via Tor protocols
- **Access Control**: SSH key-based authentication available
- **No External Dependencies**: Self-contained service deployment

### 🌐 Network Features
- **Hidden Service**: Automatic .onion address generation
- **Port Mapping**: Configurable host-to-container port forwarding
- **Multi-Protocol**: HTTP and SSH services on separate ports
- **Persistent Identity**: Maintains .onion address across restarts

### 📊 Monitoring & Management
- **Service Status**: Web interface showing service information
- **Log Management**: Centralized logging for all services
- **Health Monitoring**: Automatic service restart capabilities
- **Remote Access**: SSH tunnel for secure administration

## Quick Start

### Prerequisites
- Docker Engine 20.10+
- Docker Compose 2.0+
- Basic understanding of Tor network concepts

### Deployment

1. **Clone and Navigate:**
   ```bash
   cd ft_onion/
   ```

2. **Build and Start Services:**
   ```bash
   docker-compose up --build -d
   ```

3. **Monitor Startup:**
   ```bash
   docker-compose logs -f ft_onion
   ```

4. **Access Services:**
   - **Web Interface**: http://localhost:8080
   - **SSH Access**: ssh root@localhost -p 4243 (password: root)

### Finding Your .onion Address

```bash
# View the generated .onion address
docker-compose exec ft_onion cat /var/lib/tor/hidden_service/hostname

# Alternative method using logs
docker-compose logs ft_onion | grep "Created"
```

## Configuration

### Docker Compose Configuration (`docker-compose.yml`)

```yaml
services:
  ft_onion:
    build: .
    container_name: ft_onion
    ports:
      - "8080:80"     # Web interface
      - "4243:4242"   # SSH access
    volumes:
      - tor_data:/var/lib/tor/hidden_service
    restart: unless-stopped
```

### Service Configuration Files

#### Tor Configuration (`torrc`)
- Hidden service directory: `/var/lib/tor/hidden_service`
- Service port mapping: 80 → localhost:80
- Tor network settings and optimization

#### Nginx Configuration (`nginx.conf`)
- Reverse proxy setup for hidden service
- Security headers and configurations
- Static file serving optimization

#### SSH Configuration (`sshd_config`)
- Secure SSH server settings
- Port 4242 binding
- Authentication mechanisms

## Advanced Usage

### Custom Web Content

Replace the default `index.html` with your own content:

```bash
# Copy your content to the container
docker cp your_website.html ft_onion:/var/www/html/index.html

# Restart nginx to reload
docker-compose exec ft_onion nginx -s reload
```

### SSH Key Authentication

1. **Generate SSH keys:**
   ```bash
   ssh-keygen -t rsa -b 4096 -f ~/.ssh/ft_onion_key
   ```

2. **Copy public key to container:**
   ```bash
   docker cp ~/.ssh/ft_onion_key.pub ft_onion:/tmp/
   docker-compose exec ft_onion bash -c "mkdir -p /root/.ssh && cat /tmp/ft_onion_key.pub >> /root/.ssh/authorized_keys"
   ```

3. **Connect using key:**
   ```bash
   ssh -i ~/.ssh/ft_onion_key root@localhost -p 4243
   ```

### Persistence and Backup

#### Backup Hidden Service Keys
```bash
# Create backup of .onion identity
docker cp ft_onion:/var/lib/tor/hidden_service ./tor_backup/

# Restore from backup
docker cp ./tor_backup/ ft_onion:/var/lib/tor/hidden_service
```

#### View Service Logs
```bash
# All services
docker-compose logs -f

# Specific service logs
docker-compose exec ft_onion tail -f /var/log/nginx/access.log
docker-compose exec ft_onion journalctl -u tor
```

## Security Considerations

### 🛡️ Operational Security
- **Identity Protection**: .onion addresses provide anonymity but should be protected
- **Traffic Analysis**: Consider traffic patterns and timing analysis
- **Container Security**: Regular updates and security patches
- **Key Management**: Secure storage of SSH keys and Tor identity keys

### ⚠️ Important Warnings
- **Development Only**: This setup uses weak passwords for demonstration
- **Production Hardening**: Implement proper authentication for production use
- **Legal Compliance**: Ensure compliance with local laws regarding Tor usage
- **Resource Monitoring**: Monitor system resources and network usage

### 🔧 Hardening Recommendations
1. **Change Default Passwords**: Update SSH root password immediately
2. **SSH Key Authentication**: Disable password authentication
3. **Firewall Configuration**: Restrict container network access
4. **Regular Updates**: Keep Docker images and packages updated
5. **Monitoring**: Implement comprehensive logging and monitoring

## Use Cases

### 🔬 Cybersecurity Research
- **Tor Network Analysis**: Study hidden service mechanics
- **Anonymity Testing**: Test anonymous communication protocols
- **Security Assessment**: Evaluate Tor-based applications
- **Network Forensics**: Analyze Tor traffic patterns

### 🎓 Educational Applications
- **Privacy Education**: Demonstrate anonymous communication concepts
- **Network Security**: Teach advanced networking and security concepts
- **Cryptocurrency Research**: Anonymous payment and communication systems
- **Digital Rights**: Privacy advocacy and digital rights education

### 🧪 Development & Testing
- **Anonymous APIs**: Test applications requiring anonymous access
- **Tor Integration**: Develop Tor-compatible applications
- **Security Testing**: Penetration testing of anonymous services
- **Protocol Development**: Implement custom anonymous protocols

## Troubleshooting

### Common Issues

#### Service Not Starting
```bash
# Check container status
docker-compose ps

# View detailed logs
docker-compose logs ft_onion

# Restart services
docker-compose restart ft_onion
```

#### .onion Address Not Generated
```bash
# Check Tor service status
docker-compose exec ft_onion ps aux | grep tor

# Verify Tor configuration
docker-compose exec ft_onion cat /etc/tor/torrc

# Check permissions
docker-compose exec ft_onion ls -la /var/lib/tor/hidden_service/
```

#### Network Connectivity Issues
```bash
# Test local web interface
curl http://localhost:8080

# Test SSH connectivity
ssh root@localhost -p 4243

# Check port mappings
docker port ft_onion
```

## Development

### Modifying the Setup

1. **Update configurations** in respective files
2. **Rebuild container:**
   ```bash
   docker-compose down
   docker-compose build --no-cache
   docker-compose up -d
   ```

3. **Test changes:**
   ```bash
   docker-compose logs -f ft_onion
   ```

## Performance Optimization

- **Container Resources**: Adjust CPU and memory limits
- **Tor Configuration**: Optimize Tor settings for better performance
- **Nginx Tuning**: Configure nginx for specific workloads
- **Monitoring**: Implement performance monitoring tools

## Legal and Ethical Considerations

This project is intended for:
- ✅ Educational purposes and cybersecurity research
- ✅ Privacy advocacy and digital rights education
- ✅ Legitimate anonymous communication needs
- ✅ Security testing in controlled environments

**Always ensure compliance with local laws and regulations regarding Tor usage and anonymous communications.**

## Bonus Part

You can enhance your project with the following features:

- **SSH Fortification**: Enhanced SSH security measures. It will be thoroughly tested during evaluation.
- **Interactive Application**: Something more impressive than a static webpage.

**Important**: The bonus part will only be assessed if the mandatory part is **PERFECT**. Perfect means the mandatory part has been integrally done and works without malfunctioning. If you have not passed ALL mandatory requirements, your bonus part will not be evaluated at all.

## Submission and Peer-Evaluation

Turn in your assignment in your Git repository as usual. Only the work inside your repository will be evaluated during the defense. Don't hesitate to double check the names of your folders and files to ensure they are correct.

---

*Contributions are welcome for improving security, adding features, and enhancing documentation. Please ensure all contributions maintain the educational and security-focused nature of the project.*
