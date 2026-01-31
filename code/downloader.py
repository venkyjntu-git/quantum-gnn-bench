import os
import requests
import zipfile
import io
from pathlib import Path

# Configuration
SOURCES = {
    "mqt_bench": "https://github.com/cda-tum/mqt-bench/archive/refs/heads/main.zip",
    "qasmbench": "https://github.com/pnnl/QASMBench/archive/refs/heads/master.zip"
}

RAW_DIR = Path("raw")

def download_and_extract(name, url):
    print(f"--- Processing {name} ---")
    target_dir = RAW_DIR / name
    
    if target_dir.exists() and any(target_dir.iterdir()):
        print(f"Directory {target_dir} already exists and is not empty. Skipping.")
        return

    print(f"Downloading from {url}...")
    response = requests.get(url)
    
    if response.status_code == 200:
        with zipfile.ZipFile(io.BytesIO(response.content)) as zip_ref:
            # We extract to a temp folder first to avoid messy nesting
            temp_extract = RAW_DIR / f"temp_{name}"
            zip_ref.extractall(temp_extract)
            print(f"Extracted to {temp_extract}")
            
            # TODO: Add logic here to move only .qasm files 
            # to the final 'raw/{name}' directory
    else:
        print(f"Failed to download {name}. Status code: {response.status_code}")

if __name__ == "__main__":
    RAW_DIR.mkdir(exist_ok=True)
    for name, url in SOURCES.items():
        download_and_extract(name, url)