"""
Quick test script for PDF-to-Audio Translator
Run this to verify all components work correctly
"""

import sys


def test_imports():
    """Test if all required libraries can be imported"""
    print("🔍 Testing imports...")

    tests = [
        ("Flask", "import flask", True),
        ("PyPDF2", "import PyPDF2", True),
        ("pdfplumber", "import pdfplumber", True),
        ("PyMuPDF", "import fitz", False),  # Optional - app works without it
        ("gTTS", "from gtts import gTTS", True),
        ("googletrans", "from googletrans import Translator", True),
    ]

    failed = []
    warnings = []
    for name, import_stmt, required in tests:
        try:
            exec(import_stmt)
            print(f"  ✅ {name}")
        except ImportError as e:
            if required:
                print(f"  ❌ {name}: {e}")
                failed.append(name)
            else:
                print(f"  ⚠️  {name}: Not available (optional)")
                warnings.append(name)

    if warnings:
        print(f"\n  ℹ️  Optional libraries not available: {', '.join(warnings)}")
        print("     App will use fallback PDF extraction methods")

    return len(failed) == 0, failed


def test_text_to_speech():
    """Test text-to-speech functionality"""
    print("\n🗣️  Testing text-to-speech...")
    try:
        import os
        import tempfile

        from gtts import gTTS

        temp_file = os.path.join(tempfile.gettempdir(), "test_tts.mp3")
        tts = gTTS("Hello world", lang="en")
        tts.save(temp_file)

        if os.path.exists(temp_file) and os.path.getsize(temp_file) > 0:
            os.remove(temp_file)
            print("  ✅ Text-to-speech works")
            return True
        else:
            print("  ❌ Audio file empty")
            return False
    except Exception as e:
        print(f"  ❌ Error: {e}")
        return False


def test_translation():
    """Test translation functionality"""
    print("\n🌐 Testing translation...")
    try:
        from googletrans import Translator

        translator = Translator()
        result = translator.translate("Hello", dest="es")
        print(f"  ✅ Translation works: 'Hello' → '{result.text}'")
        return True
    except Exception as e:
        print(f"  ⚠️  Translation: {e}")
        return False


def test_app_syntax():
    """Test if app.py has valid syntax"""
    print("\n🚀 Testing Flask app syntax...")
    try:
        import py_compile

        py_compile.compile("app.py", doraise=True)
        print("  ✅ app.py syntax valid")
        return True
    except Exception as e:
        print(f"  ❌ Syntax error: {e}")
        return False


def main():
    print("=" * 50)
    print("PDF-to-Audio Translator - Component Tests")
    print("=" * 50)

    results = []

    # Run all tests
    imports_ok, failed_imports = test_imports()
    results.append(("Imports", imports_ok))

    if imports_ok:
        results.append(("Text-to-Speech", test_text_to_speech()))
        results.append(("Translation", test_translation()))
        results.append(("App Syntax", test_app_syntax()))
    else:
        print(
            f"\n❌ Cannot proceed - missing dependencies: {', '.join(failed_imports)}"
        )
        print("\nInstall missing dependencies with:")
        print("  pip install -r requirements.txt")

    # Summary
    print("\n" + "=" * 50)
    print("Test Summary")
    print("=" * 50)

    passed = sum(1 for _, result in results if result)
    total = len(results)

    for test_name, result in results:
        status = "✅ PASS" if result else "❌ FAIL"
        print(f"  {status}: {test_name}")

    print(f"\nTotal: {passed}/{total} tests passed")

    if passed == total:
        print("\n🎉 All tests passed! Application is ready to run.")
        print("\nStart the application with:")
        print("  python app.py")
        return 0
    else:
        print("\n⚠️  Some tests failed. Please fix issues before running.")
        return 1


if __name__ == "__main__":
    sys.exit(main())
