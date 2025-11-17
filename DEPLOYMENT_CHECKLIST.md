# Deployment Checklist

## Pre-Deployment

- [x] Dependencies installed (`requirements.txt`)
- [x] All tests passing (`test_app.py`)
- [x] Code formatted and optimized
- [x] No syntax errors
- [x] Cache cleared

## Production Considerations

### 1. Security
```python
# In app.py, change:
app.secret_key = os.environ.get('FLASK_SECRET_KEY', 'default_secret_key')

# Set environment variable:
# $env:FLASK_SECRET_KEY = "your-secure-random-key-here"
```

### 2. Debug Mode
```python
# In app.py, change for production:
if __name__ == "__main__":
    app.run(debug=False, host='0.0.0.0', port=5000)
```

### 3. File Upload Limits
Add to `app.py`:
```python
app.config['MAX_CONTENT_LENGTH'] = 16 * 1024 * 1024  # 16MB max file size
```

### 4. Temporary File Cleanup
Consider adding cleanup for old output files:
```python
import glob
import time

# Clean files older than 1 hour
for f in glob.glob("output_*.mp3"):
    if time.time() - os.path.getmtime(f) > 3600:
        os.remove(f)
```

### 5. Error Handling
The app already has good error handling with:
- Multiple PDF extraction fallbacks
- Flash messages for user feedback
- Try-except blocks

### 6. Production Server
For production, use a proper WSGI server:
```powershell
pip install gunicorn  # Linux/Mac
pip install waitress  # Windows

# Run with waitress (Windows):
waitress-serve --host=0.0.0.0 --port=5000 app:app
```

## Deployment Options

### Option 1: Local/Development
```powershell
python app.py
```

### Option 2: Heroku
1. Create `Procfile`:
```
web: gunicorn app:app
```

2. Create `runtime.txt`:
```
python-3.11.0
```

3. Deploy:
```bash
heroku create your-app-name
git push heroku main
```

### Option 3: Docker
Create `Dockerfile`:
```dockerfile
FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
CMD ["python", "app.py"]
```

Build and run:
```powershell
docker build -t pdf-audio-translator .
docker run -p 5000:5000 pdf-audio-translator
```

### Option 4: Azure/AWS
- Use Azure App Service or AWS Elastic Beanstalk
- Upload code and requirements.txt
- Configure Python runtime
- Set environment variables

## Post-Deployment

- [ ] Test PDF upload
- [ ] Test translation (multiple languages)
- [ ] Test audio generation
- [ ] Test audio download
- [ ] Monitor error logs
- [ ] Set up automated backups
- [ ] Configure SSL/HTTPS
- [ ] Set up monitoring/alerts

## Maintenance Schedule

Run maintenance script:
- Daily: `maintain-pdf-audio-translator.ps1`
- Or set up automated task in Windows Task Scheduler
- Or use CI/CD pipeline (GitHub Actions, etc.)
