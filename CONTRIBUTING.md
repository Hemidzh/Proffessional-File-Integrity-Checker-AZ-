# Contributing to File Integrity Checker

Thank you for your interest in contributing to File Integrity Checker! 🎉

## How to Contribute

### Reporting Bugs 🐛

If you find a bug, please create an issue with:
- Clear description of the problem
- Steps to reproduce
- Expected vs actual behavior
- PowerShell version and Windows version
- Error messages (if any)

### Suggesting Features 💡

Feature requests are welcome! Please include:
- Clear description of the feature
- Use case and benefits
- Example of how it would work

### Code Contributions 👨‍💻

1. **Fork the repository**
   ```bash
   # Click "Fork" button on GitHub
   ```

2. **Clone your fork**
   ```bash
   git clone https://github.com/YOUR_USERNAME/Proffessional-File-Integrity-Checker-AZ-.git
   cd Proffessional-File-Integrity-Checker-AZ-
   ```

3. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

4. **Make your changes**
   - Follow existing code style
   - Keep it simple and lightweight
   - Add comments for complex logic
   - Test thoroughly

5. **Commit your changes**
   ```bash
   git add .
   git commit -m "Add: brief description of changes"
   ```

6. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

7. **Create Pull Request**
   - Go to original repository
   - Click "New Pull Request"
   - Describe your changes
   - Reference related issues

## Code Style Guidelines

### PowerShell Best Practices

- ✅ Use clear variable names (`$filePath` not `$fp`)
- ✅ Add comments for complex operations
- ✅ Use proper error handling (`try-catch`)
- ✅ Keep functions focused and simple
- ✅ Use Write-Host with colors for user feedback
- ✅ Validate user input

### Formatting

```powershell
# Good
if ($condition) {
    Do-Something
}

# Bad
if($condition){Do-Something}
```

## Testing

Before submitting:

1. ✅ Test Mode 1 (Hash calculation)
2. ✅ Test Mode 2 (Hash comparison)
3. ✅ Test with various file types
4. ✅ Test error scenarios (invalid paths, etc.)
5. ✅ Test on different Windows versions if possible

## Pull Request Checklist

- [ ] Code follows existing style
- [ ] Tested on Windows PowerShell
- [ ] No breaking changes to existing functionality
- [ ] Updated README.md if needed
- [ ] Added comments for new code
- [ ] Script remains lightweight

## Questions?

Feel free to open an issue for any questions!

---

**Thank you for making File Integrity Checker better!** ⭐
