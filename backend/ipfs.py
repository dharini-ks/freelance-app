import requests
import os

def upload_to_ipfs(file_path):
    url = "https://api.pinata.cloud/pinning/pinFileToIPFS"
    headers = {
        "pinata_api_key": os.getenv("PINATA_API_KEY"),
        "pinata_secret_api_key": os.getenv("PINATA_SECRET_API_KEY")
    }

    with open(file_path, 'rb') as f:
        files = {'file': (file_path, f)}
        res = requests.post(url, headers=headers, files=files)

    return res.json().get("IpfsHash")
