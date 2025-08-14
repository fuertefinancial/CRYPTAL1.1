# GitHub Repository Setup

## Quick Setup Commands

### Step 1: Create Repository on GitHub
Go to: https://github.com/new

**Repository Settings:**
- Name: `cryptal-wallet`
- Description: "Advanced omnichain blockchain wallet with DeFi features"
- Public/Private: Your choice
- **DO NOT** check any initialization options

### Step 2: Connect Your Local Repo

After creating the repository on GitHub, run ONE of these options:

#### Option A: HTTPS (Easier - Use your GitHub password/token)
```bash
git remote add origin https://github.com/YOUR_USERNAME/cryptal-wallet.git
git branch -M main
git push -u origin main
```

#### Option B: SSH (If you have SSH keys set up)
```bash
git remote add origin git@github.com:YOUR_USERNAME/cryptal-wallet.git
git branch -M main
git push -u origin main
```

### Example for user "johndoe":
```bash
git remote add origin https://github.com/johndoe/cryptal-wallet.git
git branch -M main
git push -u origin main
```

## If you get authentication errors:

### For HTTPS:
1. Use a Personal Access Token instead of password
2. Create token at: https://github.com/settings/tokens/new
3. Give it 'repo' permissions
4. Use the token as your password when prompted

### For SSH:
1. Check if you have SSH keys: `ls ~/.ssh`
2. If not, generate: `ssh-keygen -t ed25519 -C "your_email@example.com"`
3. Add to GitHub: https://github.com/settings/ssh/new

## Common GitHub URLs for popular users:
- For personal account: `https://github.com/YOUR_USERNAME/cryptal-wallet.git`
- For organization: `https://github.com/YOUR_ORG/cryptal-wallet.git`
