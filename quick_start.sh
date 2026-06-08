#!/bin/bash
# Quick Start Script / Sürətli Başlama Skripti
# Offline English-Azerbaijani Translator

echo "🌍 Offline Translator - Quick Start"
echo "🌍 Çevrimdışı Tərcüməçi - Sürətli Başlama"
echo ""

# Check Python version
echo "Checking Python version... / Python versiyası yoxlanılır..."
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed! / Python 3 qurulmayıb!"
    echo "Please install Python 3.6+ / Python 3.6+ quraşdırın"
    exit 1
fi

python_version=$(python3 --version 2>&1 | awk '{print $2}')
echo "✓ Python $python_version found / Tapıldı"
echo ""

# Show menu
echo "Select an option / Seçim edin:"
echo ""
echo "[1] Run Interactive Translator / İnteraktiv Tərcüməçi Cəalışdırın"
echo "[2] Run Examples / Nümunələri Cəalışdırın"
echo "[3] Show Help / Kömək Göstər"
echo ""

read -p "Enter your choice / Seçiminizi daxil edin [1-3]: " choice

case $choice in
    1)
        echo ""
        echo "Starting interactive translator... / İnteraktiv tərcüməçi başladılır..."
        echo ""
        python3 translator.py
        ;;
    2)
        echo ""
        echo "Running examples... / Nümunələr işə düşür..."
        echo ""
        python3 examples.py
        ;;
    3)
        echo ""
        echo "📖 HELP / KÖMƏk"
        echo ""
        cat README.md
        ;;
    *)
        echo "❌ Invalid choice! / Yanlış seçim!"
        exit 1
        ;;
esac

echo ""
echo "Done! / Hazır!"
