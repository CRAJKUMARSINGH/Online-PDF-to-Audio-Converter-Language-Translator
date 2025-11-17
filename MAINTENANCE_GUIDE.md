# 🔧 Maintenance Guide for PDF-to-Audio Translator

## Quick Start

### Prerequisites
- Python 3.8 or higher
- Git
- pip (Python package manager)

### Running the Maintenance Script

```powershell
# Make sure you're in the project directory
cd path\to\Online-PDF-to-Audio-Converter-Language-Translator

# Run the maintenance script
powershell -ExecutionPolicy Bypass -File .\maintain-pdf-audio-translator.ps1
```

## What the Script Does

### 1. Update (📥)
- Pulls latest changes from the remote repository
- Ensures you're on the main/master branch

### 2. Optimize & Remove Bugs (🧹)
- Formats Python code with `black`
- Sorts imports with `isort`
- Runs `ruff` linter to fix common issues
- Normalizes line endings for cross-platform compatibility

### 3. Make Deployable (⚙️)
- Installs all Python dependencies from `requirements.txt`
- Verifies critical libraries:
  - PyPDF2 (PDF extraction method 1)
  - pdfplumber (PDF extraction method 2)
  - PyMuPDF (PDF extraction method 3)
  - gTTS (text-to-speech)
  - googletrans (translation)
  - Flask (web framework)

### 4. Test Run (🧪)
- Tests PDF extraction libraries
- Tests text-to-speech conversion
- Tests language translation
- Validates Flask application syntax

### 5. Remove Cache (🗑️)
- Clears Python cache files (`__pycache__`, `.pyc`, `.pyo`)
- Removes test artifacts
- Cleans up temporary audio files
- Removes log files

### 6. Push (📤)
- Commits changes with timestamp
- Pushes to remote repository

## Manual Testing

To manually test the application:

```powershell
# Install dependencies
pip install -r requirements.txt

# Run the Flask application
python app.py
```

Then open your browser to `http://127.0.0.1:5000`

## Troubleshooting

### Script Execution Policy Error
If you get an execution policy error, run:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Missing Dependencies
If dependencies fail to install, try:
```powershell
python -m pip install --upgrade pip
pip install -r requirements.txt --force-reinstall
```

### Git Push Fails
If the push fails, you may need to configure Git credentials:
```powershell
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

## CI/CD Integration

To run this script automatically, you can:

1. **Windows Task Scheduler**: Schedule the PowerShell script to run daily
2. **GitHub Actions**: Create a workflow file (see `.github/workflows/maintenance.yml`)
3. **Manual**: Run whenever you make changes

## Project Structure

```
Online-PDF-to-Audio-Converter-Language-Translator/
├── app.py                              # Main Flask application
├── index.html                          # Web interface
├── requirements.txt                    # Python dependencies
├── maintain-pdf-audio-translator.ps1   # Maintenance script
├── output.mp3                          # Generated audio files
└── README.md                           # Project documentation
```

## Key Features Tested

- ✅ Multiple PDF extraction methods (fallback support)
- ✅ 100+ language translation support
- ✅ Text-to-speech conversion
- ✅ Web-based interface
- ✅ Error handling and flash messages
