import urllib.request
from urllib.parse import urlparse

url = "http://13.237.161.185:8080/login"

# URL ko hisson mein todo
parts = urlparse(url)
print("Protocol:", parts.scheme)
print("Host    :", parts.hostname)
print("Port    :", parts.port)
print("Path    :", parts.path)

try:
    response = urllib.request.urlopen(url, timeout=5)
    print("Jenkins chal raha hai, status code:", response.status)
except Exception as error:
    print("Jenkins band hai:", error)
