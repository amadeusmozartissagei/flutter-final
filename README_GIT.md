# 📦 Git Setup & Usage Guide

## 🔧 Initial Git Setup

### 1. Initialize Git Repository

```bash
cd /home/pratama/SelfProject/Dicoding/flutter-final

# Initialize git
git init

# Check status
git status
```

### 2. Configure Git (First Time)

```bash
# Set your name and email
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Or for this project only (without --global)
git config user.name "Your Name"
git config user.email "your.email@example.com"
```

### 3. Add Files to Git

```bash
# Add all files (respecting .gitignore)
git add .

# Check what will be committed
git status
```

### 4. First Commit

```bash
# Commit with message
git commit -m "Initial commit: Book Library Flutter app for Dicoding submission"
```

## 📋 What Gets Committed

### ✅ Files Included in Git

```
✓ lib/                     # All source code
✓ assets/                  # Images and resources
✓ pubspec.yaml            # Dependencies
✓ analysis_options.yaml   # Linter config
✓ README.md               # Documentation
✓ *.md files              # All documentation
✓ linux/                  # Linux platform (structure only)
✓ web/                    # Web platform (structure only)
```

### ❌ Files Excluded (.gitignore)

```
✗ build/                  # Build artifacts
✗ .dart_tool/            # Dart tools cache
✗ .idea/                 # IDE settings
✗ .vscode/               # VS Code settings
✗ .flutter-plugins       # Plugin cache
✗ .packages              # Package cache
✗ pubspec.lock           # Lock file (optional)
✗ *.log                  # Log files
✗ android/app/debug      # Android builds
✗ linux/flutter/ephemeral/ # Linux builds
✗ web/flutter_bootstrap.js # Web builds
```

## 🌿 Git Workflow

### Standard Workflow

```bash
# 1. Check current status
git status

# 2. See what changed
git diff

# 3. Add changes
git add .                 # Add all
git add lib/              # Add specific folder
git add lib/main.dart     # Add specific file

# 4. Commit changes
git commit -m "Add search functionality"

# 5. View commit history
git log --oneline
```

### Common Commands

```bash
# View status
git status

# View changes
git diff                  # Unstaged changes
git diff --staged         # Staged changes

# Add files
git add <file>            # Specific file
git add .                 # All files

# Commit
git commit -m "message"   # Commit with message
git commit -am "message"  # Add and commit

# View history
git log                   # Full history
git log --oneline         # Compact history
git log --graph           # With graph

# Undo changes
git checkout -- <file>    # Discard changes in file
git reset HEAD <file>     # Unstage file
git reset --soft HEAD~1   # Undo last commit (keep changes)
git reset --hard HEAD~1   # Undo last commit (discard changes)
```

## 🚀 Push to Remote (GitHub/GitLab)

### Create GitHub Repository

1. Go to GitHub → New Repository
2. Name: `flutter-book-library` (or your choice)
3. Don't initialize with README (we have one)
4. Copy repository URL

### Connect and Push

```bash
# Add remote
git remote add origin https://github.com/YOUR_USERNAME/flutter-book-library.git

# Or if using SSH
git remote add origin git@github.com:YOUR_USERNAME/flutter-book-library.git

# Verify remote
git remote -v

# Push to GitHub
git branch -M main
git push -u origin main
```

### Subsequent Pushes

```bash
# After making commits
git push
```

## 📝 Commit Message Best Practices

### Good Commit Messages

```bash
git commit -m "Add favorite functionality to HomePage"
git commit -m "Fix overflow issue in BookCard widget"
git commit -m "Update README with setup instructions"
git commit -m "Refactor search logic for better performance"
```

### Commit Message Format

```
<type>: <subject>

Types:
- feat: New feature
- fix: Bug fix
- docs: Documentation changes
- style: Code style changes (formatting)
- refactor: Code refactoring
- test: Adding tests
- chore: Maintenance tasks
```

Examples:
```bash
git commit -m "feat: Add category filter functionality"
git commit -m "fix: Resolve text overflow in book description"
git commit -m "docs: Update README with Flutter setup guide"
git commit -m "refactor: Extract BookCard to separate widget"
```

## 🌿 Branching (Optional)

### Create and Use Branches

```bash
# Create new branch
git branch feature/search

# Switch to branch
git checkout feature/search

# Create and switch (shortcut)
git checkout -b feature/favorites

# List branches
git branch

# Merge branch to main
git checkout main
git merge feature/favorites

# Delete branch
git branch -d feature/favorites
```

## 🔍 Useful Commands for Submission

### Before Submission

```bash
# Clean untracked files (preview)
git clean -n

# Clean untracked files (execute)
git clean -f

# Check what will be included
git ls-files

# Check ignored files
git status --ignored

# Create archive for submission
git archive -o book-library.zip HEAD
```

## 📦 Create Submission Package

```bash
# Option 1: Git Archive (only tracked files)
git archive -o ../book-library-submission.zip HEAD

# Option 2: Zip source code
cd ..
zip -r book-library-submission.zip flutter-final -x "flutter-final/build/*" "flutter-final/.dart_tool/*" "flutter-final/.idea/*"

# Option 3: Clone to new folder (clean)
git clone /home/pratama/SelfProject/Dicoding/flutter-final ../flutter-final-clean
cd ../flutter-final-clean
rm -rf .git
cd ..
zip -r book-library-submission.zip flutter-final-clean
```

## 🎯 Submission Checklist

Before submitting, ensure:

```bash
# 1. All changes committed
git status  # Should show "nothing to commit, working tree clean"

# 2. No large files
git ls-files | xargs du -h | sort -h | tail -20

# 3. Check .gitignore working
git status --ignored

# 4. Verify commit history
git log --oneline

# 5. Count lines of code
git ls-files | grep '\.dart$' | xargs wc -l
```

## 🔧 .gitignore Explained

```bash
# What's ignored and why:

build/                    # Compiled output (regenerated)
.dart_tool/              # Dart analyzer cache (regenerated)
.idea/                   # IntelliJ/Android Studio settings (personal)
.vscode/                 # VS Code settings (personal)
pubspec.lock             # Lock file (can cause conflicts)
*.log                    # Log files (not needed)
linux/flutter/ephemeral/ # Build artifacts (regenerated)
web/flutter_bootstrap.js # Build artifacts (regenerated)
```

## 📊 Git Statistics

```bash
# Count commits
git rev-list --count HEAD

# Count files tracked
git ls-files | wc -l

# Count Dart files
git ls-files | grep '\.dart$' | wc -l

# See who contributed
git shortlog -sn

# Repository size
du -sh .git
```

## 🆘 Common Issues

### Issue: Too many files staged

```bash
# Unstage all
git reset

# Check .gitignore
cat .gitignore
```

### Issue: Committed wrong files

```bash
# Remove from git but keep file
git rm --cached <file>

# Amend last commit
git commit --amend
```

### Issue: Need to reset

```bash
# Soft reset (keep changes)
git reset --soft HEAD~1

# Hard reset (discard changes)
git reset --hard HEAD~1
```

## 📖 Resources

- Git Documentation: https://git-scm.com/doc
- GitHub Guide: https://guides.github.com/
- Git Cheat Sheet: https://education.github.com/git-cheat-sheet-education.pdf

## 🎓 For Dicoding Submission

Recommended files to include:
```
✓ lib/               # Source code
✓ assets/            # Assets
✓ pubspec.yaml       # Dependencies
✓ README.md          # Documentation
✓ SUBMISSION_CHECKLIST.md  # Verification
✓ .gitignore         # Git ignore rules
```

Do NOT include:
```
✗ build/            # Build artifacts
✗ .dart_tool/       # Cache
✗ .idea/            # IDE settings
✗ .git/             # Git folder (if submitting zip)
```

---

**Happy Coding with Git! 🚀**

