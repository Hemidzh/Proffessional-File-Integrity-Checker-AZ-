# ================================================
# File Integrity Checker - PowerShell Script
# Developed by: Hemid Zekeryayev
# ================================================

# Set Console Encoding
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# Banner
Write-Host ""
Write-Host "===============================================================" -ForegroundColor Cyan
Write-Host "                                                               " -ForegroundColor Cyan
Write-Host "            FILE INTEGRITY CHECKER                             " -ForegroundColor Yellow
Write-Host "                                                               " -ForegroundColor Cyan
Write-Host "            Developed by: Hemid Zekeryayev                     " -ForegroundColor Gray
Write-Host "                                                               " -ForegroundColor Cyan
Write-Host "===============================================================" -ForegroundColor Cyan
Write-Host ""

# Ana menu - Istifadeci rejimi secir
Write-Host "===============================================================" -ForegroundColor Cyan
Write-Host "              REJIM SECIN                                      " -ForegroundColor Yellow
Write-Host "===============================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "  1. Yeni Hash Hesabla   - Faylin hash deyerini hesabla ve saxla" -ForegroundColor White
Write-Host "  2. Hash Muqayise Et    - Faylin deyisib-deyismedigini yoxla" -ForegroundColor White
Write-Host ""
Write-Host "---------------------------------------------------------------" -ForegroundColor DarkGray

do {
    $mode = Read-Host "`nSeciminiz (1-2)"
    $validMode = $mode -match '^[1-2]$'
    if (-not $validMode) {
        Write-Host "[X] Xeta: Zehmet olmasa 1 ve ya 2 daxil edin." -ForegroundColor Red
    }
} while (-not $validMode)

Write-Host ""

# ============================================================
# REJIM 1: YENI HASH HESABLA
# ============================================================
if ($mode -eq "1") {
    Write-Host "===============================================================" -ForegroundColor Green
    Write-Host "              YENI HASH HESABLAMA REJIMI                       " -ForegroundColor Yellow
    Write-Host "===============================================================" -ForegroundColor Green
    Write-Host ""
    
    # Faylin yolunu almaq
    do {
        Write-Host "Faylin tam yolunu daxil edin:" -ForegroundColor Yellow
        $filePath = Read-Host "Fayl yolu"
        
        # Eger fayl yolu dirnaq icindedirse, temizle
        $filePath = $filePath.Trim('"')
        
        if (-not (Test-Path -Path $filePath)) {
            Write-Host ""
            Write-Host "[X] Xeta: Fayl tapilmadi!" -ForegroundColor Red
            Write-Host "    Yol: $filePath" -ForegroundColor DarkRed
            Write-Host ""
            $retry = Read-Host "Yeniden cehd etmek isteyirsiniz? (B/X)"
            if ($retry -ne "B" -and $retry -ne "b") {
                Write-Host ""
                Write-Host "Emeliyyat legv edildi." -ForegroundColor Yellow
                Read-Host "`nBaglamaq ucun ENTER basin"
                exit
            }
            Write-Host ""
        }
    } while (-not (Test-Path -Path $filePath))
    
    # Faylin melumatlari
    try {
        $fileInfo = Get-Item -Path $filePath -ErrorAction Stop
        Write-Host ""
        Write-Host "[OK] Fayl tapildi: $($fileInfo.Name)" -ForegroundColor Green
        Write-Host "[i] Fayl olcusu: $([math]::Round($fileInfo.Length / 1KB, 2)) KB" -ForegroundColor Cyan
        Write-Host "[i] Son deyisiklik: $($fileInfo.LastWriteTime)" -ForegroundColor Cyan
    }
    catch {
        Write-Host ""
        Write-Host "[X] Xeta: Fayla giris elde edile bilmedi." -ForegroundColor Red
        Read-Host "`nBaglamaq ucun ENTER basin"
        exit
    }
    
    # Hash metodunu secmek
    Write-Host ""
    Write-Host "===============================================================" -ForegroundColor Cyan
    Write-Host "              HASH METODU SECIN                                " -ForegroundColor Yellow
    Write-Host "===============================================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  1. SHA256   - Tovsiye edilir (guclu ve suretli)" -ForegroundColor White
    Write-Host "  2. SHA512   - En guclu tehlukesizlik" -ForegroundColor White
    Write-Host "  3. SHA1     - Kohne standart" -ForegroundColor White
    Write-Host "  4. MD5      - Suretli, lakin zeif" -ForegroundColor White
    Write-Host "  5. SHA384   - SHA512-nin orta versiyasi" -ForegroundColor White
    Write-Host ""
    Write-Host "---------------------------------------------------------------" -ForegroundColor DarkGray
    
    do {
        $choice = Read-Host "`nSeciminiz (1-5)"
        $validChoice = $choice -match '^[1-5]$'
        if (-not $validChoice) {
            Write-Host "[X] Xeta: Zehmet olmasa 1 ile 5 arasinda reqem daxil edin." -ForegroundColor Red
        }
    } while (-not $validChoice)
    
    # Hash metodunu teyin etmek
    $hashAlgorithm = switch ($choice) {
        "1" { "SHA256" }
        "2" { "SHA512" }
        "3" { "SHA1" }
        "4" { "MD5" }
        "5" { "SHA384" }
    }
    
    Write-Host ""
    Write-Host "[OK] Secilmis metod: $hashAlgorithm" -ForegroundColor Green
    
    # Hash deyerini hesablamaq
    Write-Host ""
    Write-Host "[...] Hash deyeri hesablanir..." -ForegroundColor Yellow
    Start-Sleep -Milliseconds 500
    
    try {
        $hash = Get-FileHash -Path $filePath -Algorithm $hashAlgorithm
        $hashValue = $hash.Hash
        
        Write-Host ""
        Write-Host "===============================================================" -ForegroundColor Green
        Write-Host "                  HASH NETICESI                                " -ForegroundColor Yellow
        Write-Host "===============================================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "  Fayl adi    : $($fileInfo.Name)" -ForegroundColor Cyan
        Write-Host "  Hash metodu : $hashAlgorithm" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "  Hash deyeri:" -ForegroundColor Cyan
        Write-Host "  $hashValue" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "---------------------------------------------------------------" -ForegroundColor DarkGray
    }
    catch {
        Write-Host ""
        Write-Host "[X] Xeta: Hash hesablanarken problem yarandi." -ForegroundColor Red
        Read-Host "`nBaglamaq ucun ENTER basin"
        exit
    }
    
    # Hash deyerini fayla yazmaq
    $scriptDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path
    if (-not $scriptDirectory) {
        $scriptDirectory = (Get-Location).Path
    }
    
    $fileName = [System.IO.Path]::GetFileNameWithoutExtension($fileInfo.Name)
    $hashFileName = "$fileName" + "_$hashAlgorithm" + "_hash.txt"
    $hashFilePath = Join-Path -Path $scriptDirectory -ChildPath $hashFileName
    
    try {
        $content = @"
===============================================================
        FILE INTEGRITY CHECKER - HASH REPORT
        Developed by: Hemid Zekeryayev
===============================================================

FAYL MELUMATLARI:
---------------------------------------------------------------
  Fayl adi      : $($fileInfo.Name)
  Fayl yolu     : $filePath
  Fayl olcusu   : $([math]::Round($fileInfo.Length / 1KB, 2)) KB
  Yaradilma     : $($fileInfo.CreationTime)
  Son deyisiklik: $($fileInfo.LastWriteTime)

HASH MELUMATLARI:
---------------------------------------------------------------
  Hash metodu   : $hashAlgorithm
  Hesablanma    : $(Get-Date -Format "dd.MM.yyyy HH:mm:ss")

HASH DEYERI:
---------------------------------------------------------------
$hashValue

===============================================================
  ISTIFADE QAYDALARI
===============================================================

1. Bu hash deyerini tehlukesiz yerde saxlayin
2. Gelecekde faylin butovluyunu yoxlamaq ucun:
   - Skripti acin ve "2 - Hash Muqayise Et" rejimini secin
   - Yoxlanacaq fayli gosterin
   - Bu hash faylini gosterin
   - Netice ekranda gosterilecek

3. Hash deyerleri TAMIMILE eyni olmalidir:
   [OK] Eyni olarsa -> Fayl deyismeyib
   [X]  Ferqli olarsa -> Fayl DEYISDIRILIR ve ya korlanib

---------------------------------------------------------------
(c) Hemid Zekeryayev - File Integrity Checker
---------------------------------------------------------------
"@
        
        $content | Out-File -FilePath $hashFilePath -Encoding UTF8
        
        Write-Host ""
        Write-Host "[OK] Hash deyeri ugurla saxlanildi!" -ForegroundColor Green
        Write-Host ""
        Write-Host "    Fayl yolu: $hashFilePath" -ForegroundColor Cyan
        Write-Host "    Fayl adi : $hashFileName" -ForegroundColor Cyan
        Write-Host ""
    }
    catch {
        Write-Host ""
        Write-Host "[X] Xeta: Hash deyeri fayla yazillarken problem yarandi." -ForegroundColor Red
        Write-Host "    Sebeb: $($_.Exception.Message)" -ForegroundColor DarkRed
    }
}

# ============================================================
# REJIM 2: HASH MUQAYISE ET
# ============================================================
elseif ($mode -eq "2") {
    Write-Host "===============================================================" -ForegroundColor Magenta
    Write-Host "              HASH MUQAYISE REJIMI                             " -ForegroundColor Yellow
    Write-Host "===============================================================" -ForegroundColor Magenta
    Write-Host ""
    
    # Yoxlanacaq faylin yolunu almaq
    do {
        Write-Host "Yoxlanacaq faylin tam yolunu daxil edin:" -ForegroundColor Yellow
        $filePath = Read-Host "Fayl yolu"
        
        # Eger fayl yolu dirnaq icindedirse, temizle
        $filePath = $filePath.Trim('"')
        
        if (-not (Test-Path -Path $filePath)) {
            Write-Host ""
            Write-Host "[X] Xeta: Fayl tapilmadi!" -ForegroundColor Red
            Write-Host "    Yol: $filePath" -ForegroundColor DarkRed
            Write-Host ""
            $retry = Read-Host "Yeniden cehd etmek isteyirsiniz? (B/X)"
            if ($retry -ne "B" -and $retry -ne "b") {
                Write-Host ""
                Write-Host "Emeliyyat legv edildi." -ForegroundColor Yellow
                Read-Host "`nBaglamaq ucun ENTER basin"
                exit
            }
            Write-Host ""
        }
    } while (-not (Test-Path -Path $filePath))
    
    try {
        $fileInfo = Get-Item -Path $filePath -ErrorAction Stop
        Write-Host ""
        Write-Host "[OK] Fayl tapildi: $($fileInfo.Name)" -ForegroundColor Green
        Write-Host "[i] Fayl olcusu: $([math]::Round($fileInfo.Length / 1KB, 2)) KB" -ForegroundColor Cyan
        Write-Host "[i] Son deyisiklik: $($fileInfo.LastWriteTime)" -ForegroundColor Cyan
        Write-Host ""
    }
    catch {
        Write-Host ""
        Write-Host "[X] Xeta: Fayla giris elde edile bilmedi." -ForegroundColor Red
        Read-Host "`nBaglamaq ucun ENTER basin"
        exit
    }
    
    # Evvelki hash faylinin yolunu almaq
    do {
        Write-Host "Evvelki hash faylinin (.txt) tam yolunu daxil edin:" -ForegroundColor Yellow
        $hashFilePath = Read-Host "Hash fayl yolu"
        
        # Eger fayl yolu dirnaq icindedirse, temizle
        $hashFilePath = $hashFilePath.Trim('"')
        
        if (-not (Test-Path -Path $hashFilePath)) {
            Write-Host ""
            Write-Host "[X] Xeta: Hash fayli tapilmadi!" -ForegroundColor Red
            Write-Host "    Yol: $hashFilePath" -ForegroundColor DarkRed
            Write-Host ""
            $retry = Read-Host "Yeniden cehd etmek isteyirsiniz? (B/X)"
            if ($retry -ne "B" -and $retry -ne "b") {
                Write-Host ""
                Write-Host "Emeliyyat legv edildi." -ForegroundColor Yellow
                Read-Host "`nBaglamaq ucun ENTER basin"
                exit
            }
            Write-Host ""
        }
    } while (-not (Test-Path -Path $hashFilePath))
    
    Write-Host ""
    Write-Host "[OK] Hash fayli tapildi" -ForegroundColor Green
    Write-Host ""
    
    # Evvelki hash deyerini oxumaq
    try {
        $oldContent = Get-Content -Path $hashFilePath -Raw
        
        # Hash metodunu tapmaq
        if ($oldContent -match 'Hash metodu\s*:\s*(\w+)') {
            $hashAlgorithm = $matches[1].Trim()
            Write-Host "[i] Hash metodu: $hashAlgorithm" -ForegroundColor Cyan
        }
        else {
            Write-Host "[X] Xeta: Hash metodu hash faylinda tapilmadi!" -ForegroundColor Red
            Read-Host "`nBaglamaq ucun ENTER basin"
            exit
        }
        
        # Hash deyerini tapmaq
        if ($oldContent -match 'HASH DEYERI:\s*-+\s*([A-F0-9]+)') {
            $oldHash = $matches[1].Trim()
            Write-Host "[i] Evvelki hash oxundu" -ForegroundColor Cyan
        }
        else {
            Write-Host "[X] Xeta: Hash deyeri hash faylinda tapilmadi!" -ForegroundColor Red
            Read-Host "`nBaglamaq ucun ENTER basin"
            exit
        }
    }
    catch {
        Write-Host ""
        Write-Host "[X] Xeta: Hash fayli oxunarkken problem yarandi." -ForegroundColor Red
        Read-Host "`nBaglamaq ucun ENTER basin"
        exit
    }
    
    # Yeni hash deyerini hesablamaq
    Write-Host ""
    Write-Host "[...] Yeni hash deyeri hesablanir..." -ForegroundColor Yellow
    Start-Sleep -Milliseconds 500
    
    try {
        $hash = Get-FileHash -Path $filePath -Algorithm $hashAlgorithm
        $newHash = $hash.Hash
        
        Write-Host ""
        Write-Host "===============================================================" -ForegroundColor Cyan
        Write-Host "                  MUQAYISE NETICESI                            " -ForegroundColor Yellow
        Write-Host "===============================================================" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "  Fayl adi    : $($fileInfo.Name)" -ForegroundColor Cyan
        Write-Host "  Hash metodu : $hashAlgorithm" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "  Evvelki Hash:" -ForegroundColor Cyan
        Write-Host "  $oldHash" -ForegroundColor Gray
        Write-Host ""
        Write-Host "  Yeni Hash:" -ForegroundColor Cyan
        Write-Host "  $newHash" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "---------------------------------------------------------------" -ForegroundColor DarkGray
        Write-Host ""
        
        # Muqayise
        if ($oldHash -eq $newHash) {
            Write-Host "  [OK] NETICE: Hash deyerleri EYNIDIR" -ForegroundColor Green
            Write-Host ""
            Write-Host "  >>> FAYL DEYISMEYIB <<<" -ForegroundColor Green
            Write-Host "  Fayl butovlukde qorunub ve hec bir deyisiklik edilmeyib." -ForegroundColor Green
        }
        else {
            Write-Host "  [!] XEBERDARLIQ: Hash deyerleri FERQLIDIR!" -ForegroundColor Red
            Write-Host ""
            Write-Host "  >>> FAYL DEYISDIRILIR! <<<" -ForegroundColor Red
            Write-Host "  Fayl deyisdirilmis ve ya korlanmis ola biler!" -ForegroundColor Red
            Write-Host "  Bu fayla etibar etmeyin!" -ForegroundColor Red
        }
        
        Write-Host ""
        Write-Host "===============================================================" -ForegroundColor Cyan
    }
    catch {
        Write-Host ""
        Write-Host "[X] Xeta: Hash hesablanarken problem yarandi." -ForegroundColor Red
        Read-Host "`nBaglamaq ucun ENTER basin"
        exit
    }
}

Write-Host ""
Write-Host "===============================================================" -ForegroundColor Cyan
Write-Host "              EMELIYYAT TAMAMLANDI                             " -ForegroundColor Green
Write-Host "===============================================================" -ForegroundColor Cyan
Write-Host ""

Read-Host "Baglamaq ucun ENTER basin"
