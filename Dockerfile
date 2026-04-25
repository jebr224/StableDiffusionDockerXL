FROM nvcr.io/nvidia/pytorch:24.12-py3 

WORKDIR /app

# 1. Install EVERYTHING needed for OpenCV, Cairo, and building Python tools
RUN apt-get update && apt-get install -y \
    libgl1 \
    libglib2.0-0 \
    libcairo2-dev \
    pkg-config \
    python3-dev \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# 2. Clone Forge
RUN git clone https://github.com/lllyasviel/stable-diffusion-webui-forge.git .

# 3. CRITICAL: Downgrade NumPy immediately
# We use --force-reinstall to make sure no "cached" 2.x version survives
RUN pip install --upgrade pip
RUN pip install --force-reinstall "numpy<2.0"

# 4. Install requirements (now pycairo will build successfully)
RUN pip install -r requirements_versions.txt

# 5. Launch
# Added --skip-install to prevent the launch script from trying to "auto-update" 
# libraries back to the broken versions.
CMD ["python", "launch.py", "--listen", "--enable-insecure-extension-access", "--skip-install"]
