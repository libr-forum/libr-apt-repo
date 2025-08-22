# Libr APT Repository

Official APT repository for [Libr](https://github.com/libr-forum/Libr) - A Moderated, Censorship-Resilient Social Network Framework.

## Quick Setup

### Option 1: Automated Setup (Recommended)
```bash
curl -fsSL https://libr-forum.github.io/libr-apt-repo/setup-repo.sh | bash
sudo apt install libr
```

### Option 2: Manual Setup
1. **Add GPG Key:**
   ```bash
   sudo curl -fsSL https://libr-forum.github.io/libr-apt-repo/pubkey.gpg -o /usr/share/keyrings/libr-repo.gpg
   ```

2. **Add Repository:**
   ```bash
   echo "deb [signed-by=/usr/share/keyrings/libr-repo.gpg] https://libr-forum.github.io/libr-apt-repo stable main" | sudo tee /etc/apt/sources.list.d/libr.list
   ```

3. **Update and Install:**
   ```bash
   sudo apt update
   sudo apt install libr
   ```

## Package Information

- **Package Name**: libr
- **Current Version**: 1.0.0~beta
- **Architecture**: amd64
- **Dependencies**: ca-certificates, libc6
- **Size**: ~34 MB

## Usage

After installation, run:
```bash
libr
```

The application will appear in your applications menu under "Network" category.

## Troubleshooting

### Repository not found
- Ensure you have an internet connection
- Verify the GPG key is properly added
- Run `sudo apt update` again

### GPG verification failed
- Re-add the GPG key using the manual setup steps
- Ensure the key file is readable: `sudo chmod 644 /usr/share/keyrings/libr-repo.gpg`

### Package conflicts
- Remove any manually installed libr packages first
- Clear APT cache: `sudo apt clean && sudo apt update`

## Removal

To completely remove the repository:
```bash
sudo rm /etc/apt/sources.list.d/libr.list
sudo rm /usr/share/keyrings/libr-repo.gpg
sudo apt update
```

## Support

- 🐛 **Issues**: [GitHub Issues](https://github.com/libr-forum/Libr/issues)
- 📧 **Contact**: lakshyajainrj19@gmail.com
- 🌐 **Website**: [Libr Project](https://github.com/libr-forum/Libr)

---

*This repository is maintained by the Libr development team and hosted on GitHub Pages.*
