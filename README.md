# 🔒 File Integrity Checker

![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-blue?logo=powershell)
![License](https://img.shields.io/badge/License-MIT-green)
![Platform](https://img.shields.io/badge/Platform-Windows-lightgrey?logo=windows)

A lightweight PowerShell script for verifying file integrity using cryptographic hash algorithms. Detect unauthorized file modifications, tampering, or corruption with ease.

---

## ✨ Features

- 🎯 **Dual Mode Operation**
  - **Mode 1:** Calculate and save file hash
  - **Mode 2:** Compare file integrity with saved hash

- 🔐 **5 Hash Algorithms**
  - SHA256 (Recommended - Strong & Fast)
  - SHA512 (Maximum Security)
  - SHA1 (Legacy Standard)
  - MD5 (Fast but Weak)
  - SHA384 (Balanced)

- ✅ **Smart Error Handling**
  - Retry mechanism for invalid paths
  - Clear error messages
  - User-friendly prompts

- 📄 **Detailed Hash Reports**
  - Automatic report generation
  - File metadata included
  - Human-readable format

- 🎨 **Clean Interface**
  - Color-coded output
  - Professional banner
  - Progress indicators

---

## 📋 Requirements

- Windows OS
- PowerShell 5.1 or higher
- No additional dependencies

---

## 🚀 Installation

### Option 1: Direct Download
```powershell
# Download the script
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/Hemidzh/Proffessional-File-Integrity-Checker-AZ-/main/File-Integrity-Checker.ps1" -OutFile "File-Integrity-Checker.ps1"
```

### Option 2: Clone Repository
```bash
git clone https://github.com/Hemidzh/Proffessional-File-Integrity-Checker-AZ-.git
cd Proffessional-File-Integrity-Checker-AZ-
```

---

## 💻 Usage

### Quick Start

1. **Open PowerShell** (Run as Administrator recommended)

2. **Enable Script Execution** (if needed)
   ```powershell
   powershell -ExecutionPolicy Bypass
   ```

3. **Run the Script**
   ```powershell
   .\File-Integrity-Checker.ps1
   ```

---

### Mode 1: Calculate Hash

**Use Case:** Create a hash fingerprint of an important file

```powershell
# Run script
.\File-Integrity-Checker.ps1

# Select Mode 1
> 1

# Enter file path
> C:\Important\Document.pdf

# Choose hash algorithm
> 1 (SHA256)

# ✅ Hash saved to: Document_SHA256_hash.txt
```

**Output Example:**
```
===============================================================
                  HASH NETICESI
===============================================================

  Fayl adi    : Document.pdf
  Hash metodu : SHA256

  Hash deyeri:
  3A5F8D2B9C1E4F7A6B3D8E2C5A9F1B4D7E0C3A6B9D2E5F8A1C4B7D0E3F6A9C2B5
```

---

### Mode 2: Verify Integrity

**Use Case:** Check if a file has been modified since last hash

```powershell
# Run script
.\File-Integrity-Checker.ps1

# Select Mode 2
> 2

# Enter file to check
> C:\Important\Document.pdf

# Enter hash file
> C:\Scripts\Document_SHA256_hash.txt

# Result shown:
# ✅ FAYL DEYISMEYIB (File Unchanged)
# OR
# ⚠️ FAYL DEYISDIRILIR! (File Modified!)
```

---

## 📖 Use Cases

### 1️⃣ **Software Verification**
Verify downloaded software hasn't been tampered with:
```powershell
# After downloading installer
Mode 1 → Calculate hash → Save hash.txt
# Before installation (weeks/months later)
Mode 2 → Verify installer integrity
```

### 2️⃣ **Document Protection**
Monitor critical documents for unauthorized changes:
```powershell
# For contracts, certificates, legal documents
Mode 1 → Create hash baseline
Mode 2 → Regular integrity checks
```

### 3️⃣ **Backup Verification**
Ensure backups haven't corrupted:
```powershell
# After creating backup
Mode 1 → Hash backup file
# Before restore
Mode 2 → Verify backup integrity
```

### 4️⃣ **Security Auditing**
Detect potential malware modifications:
```powershell
# For system files, executables
Mode 1 → Baseline hash
Mode 2 → Periodic security checks
```

---

## 📁 File Structure

```
File-Integrity-Checker/
│
├── File-Integrity-Checker.ps1    # Main script
├── README.md                      # Documentation
├── LICENSE                        # MIT License
└── .gitignore                     # Git ignore rules
```

---

## 🎯 Hash Report Format

Saved hash files contain:
```
===============================================================
        FILE INTEGRITY CHECKER - HASH REPORT
        Developed by: Həmid Zəkəryayev
===============================================================

FAYL MELUMATLARI:
---------------------------------------------------------------
  Fayl adi      : example.exe
  Fayl yolu     : C:\Downloads\example.exe
  Fayl olcusu   : 1024.50 KB
  Yaradilma     : 01.01.2024 10:30:45
  Son deyisiklik: 01.01.2024 10:30:45

HASH MELUMATLARI:
---------------------------------------------------------------
  Hash metodu   : SHA256
  Hesablanma    : 07.02.2026 14:25:30

HASH DEYERI:
---------------------------------------------------------------
A1B2C3D4E5F6...

===============================================================
```

---

## ⚙️ Configuration

### Hash Algorithm Selection Guide

| Algorithm | Security | Speed | Recommended For |
|-----------|----------|-------|-----------------|
| **SHA256** | ⭐⭐⭐⭐ | ⚡⚡⚡ | General use, best balance |
| **SHA512** | ⭐⭐⭐⭐⭐ | ⚡⚡ | Maximum security needed |
| **SHA384** | ⭐⭐⭐⭐ | ⚡⚡ | High security, smaller hash |
| **SHA1** | ⭐⭐ | ⚡⚡⚡⚡ | Legacy compatibility only |
| **MD5** | ⭐ | ⚡⚡⚡⚡⚡ | Quick checks, low security |

**Recommendation:** Use SHA256 for most cases. Use SHA512 for highly sensitive data.

---

## 🛡️ Security Considerations

✅ **Do:**
- Store hash files securely (separate from original files)
- Use SHA256 or stronger for important files
- Regularly verify critical file integrity
- Keep hash reports in trusted locations

❌ **Don't:**
- Rely on MD5/SHA1 for security-critical applications
- Store hash files in same location as original files
- Share hash files publicly if file is confidential
- Ignore hash mismatch warnings

---

## 🔧 Troubleshooting

### Issue: Script won't run
```powershell
# Solution: Enable script execution
powershell -ExecutionPolicy Bypass
```

### Issue: File path not found
```
# Solution: Use full path with quotes if spaces exist
"C:\My Documents\file.pdf"
```

### Issue: Hash mismatch on same file
```
Possible causes:
- File was modified (timestamp check)
- Different hash algorithm used
- File corruption
```

---

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Həmid Zəkəryayev**

- GitHub: [@Hemidzh](https://github.com/Hemidzh)

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 Changelog

### Version 1.0.0 (2026-02-07)
- ✅ Initial release
- ✅ Dual mode operation
- ✅ 5 hash algorithms support
- ✅ Error handling and retry mechanism
- ✅ Detailed hash reports

---

## ⭐ Support

If you find this tool helpful, please consider giving it a star ⭐

---

## 📞 Contact

For questions, suggestions, or issues:
- Open an [Issue](https://github.com/Hemidzh/Proffessional-File-Integrity-Checker-AZ-/issues)
- Pull requests are welcome!

---

<div align="center">

**Made with ❤️ by Həmid Zəkəryayev**

*Protect your files, ensure integrity* 🔒

</div>
