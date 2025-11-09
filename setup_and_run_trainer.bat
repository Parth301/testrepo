@echo off
title DocX Style Trainer Setup
echo ==========================================
echo  🧠 DocX Style Trainer - Environment Setup
echo ==========================================
echo.

:: 1. Check Python installation
where python >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Python not found! Please install Python 3.8+ and add it to PATH.
    pause
    exit /b
)
for /f "tokens=2 delims= " %%a in ('python -V') do set PYVER=%%a
echo ✅ Python detected: %PYVER%
echo.

:: 2. Create folder structure
echo 📁 Creating folder structure...
for %%F in (models data logs cache) do (
    if not exist %%F mkdir %%F
)
mkdir data\research_paper 2>nul
mkdir data\srs 2>nul
mkdir data\thesis 2>nul
mkdir data\legal_document 2>nul
mkdir data\technical_report 2>nul
mkdir data\business_proposal 2>nul
mkdir data\new_types 2>nul
mkdir cache\rendered_paragraphs 2>nul
mkdir cache\preprocessed_features 2>nul
echo ✅ Folder structure created.
echo.

:: 3. Create requirements.txt if missing
if not exist requirements.txt (
    echo 📦 Creating requirements.txt...
    echo torch>requirements.txt
    echo torchvision>>requirements.txt
    echo python-docx>>requirements.txt
    echo pillow>>requirements.txt
    echo numpy>>requirements.txt
    echo tqdm>>requirements.txt
    echo ✅ requirements.txt created.
) else (
    echo ℹ️ requirements.txt already exists.
)
echo.

:: 4. Install dependencies
echo ⚙️ Installing dependencies (this may take a few minutes)...
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo ❌ Failed to install dependencies!
    pause
    exit /b
)
echo ✅ Dependencies installed.
echo.

:: 5. Check for tkinter
echo 🧩 Checking Tkinter (for GUI)...
python -c "import importlib.util; print('✅ Tkinter is available.' if importlib.util.find_spec('tkinter') else '❌ Tkinter not found. Run: pip install tk')"
echo.

:: 6. Run the GUI
echo 🚀 Launching DocX Style Trainer GUI...
echo ==========================================
python docx_style_trainer_gui_v2.py
echo ==========================================
echo 🎉 Setup Complete. GUI closed.
pause