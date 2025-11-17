# Quick Start Guide

## Installation

```powershell
# Install dependencies
python -m pip install -r requirements.txt
```

## Running the Application

```powershell
# Start the Flask server
python app.py
```

Then open your browser to: `http://127.0.0.1:5000`

## Testing

```powershell
# Run component tests
python test_app.py
```

## Maintenance

```powershell
# Run full maintenance pipeline
powershell -ExecutionPolicy Bypass -File .\maintain-pdf-audio-translator.ps1
```

The maintenance script will:
- Optimize and format code
- Install/verify dependencies
- Run tests
- Clear caches
- Commit and push changes (if git repo)

## Features

- Upload PDF files
- Extract text using multiple methods (PyPDF2, pdfplumber, PyMuPDF)
- Translate to 100+ languages
- Convert to speech audio (MP3)
- Download audio file

## Troubleshooting

### PyMuPDF Not Available
This is optional - the app uses fallback PDF extraction methods (PyPDF2 and pdfplumber).

### Translation Errors
The app uses googletrans which may have rate limits. Wait a moment and try again.

### Audio Not Playing
Make sure your browser supports MP3 playback.
