# wifi-file-share

> A simple command-line tool to share any file over your local Wi-Fi network.
> The script automatically starts a local HTTP server, detects your IP address, and generates a QR code so other devices on the same network can download your file instantly.

Works on Linux, macOS, and Windows (via WSL).

## Features

- Share files over local Wi-Fi
- Generates a QR code for quick mobile downloads
- Uses Python's built-in `http.server`
- Supports all file types (APK, PDF, ZIP, MP4, etc.)
- Serves the file directly from its directory
- Server stays active until you press `Ctrl + C`
- Works on Linux, macOS, and Windows (WSL)

## Requirements

1.  **Python 3**
    - Needed for the local HTTP server.
2.  **QR Code Generator: `qrencode`**
    - Required for displaying QR codes in the terminal.

### Installing qrencode

#### Linux

*   **Arch Linux:**
    ```bash
    sudo pacman -S qrencode
    ```
*   **Ubuntu / Debian:**
    ```bash
    sudo apt install qrencode
    ```
*   **Fedora:**
    ```bash
    sudo dnf install qrencode
    ```
*   **openSUSE:**
    ```bash
    sudo zypper install qrencode
    ```

#### macOS

Requires [Homebrew](https://brew.sh/):
```bash
brew install qrencode
```

#### Windows (WSL)

Inside WSL (Ubuntu recommended):
```bash
sudo apt install qrencode python3
```

## Installation

1.  Clone the repository:
    ```bash
    git clone https://github.com/YOUR_USERNAME/wifi-file-share.git
    cd wifi-file-share
    ```
2.  Make the script executable:
    ```bash
    chmod +x share.sh
    ```
3.  (Optional) Install globally:
    ```bash
    sudo cp share.sh /usr/local/bin/wifi-share
    ```
    Now you can run it from anywhere:
    ```bash
    wifi-share yourfile.ext
    ```

## Usage

To share a file:
```bash
./share.sh myfile.zip
```

The script will:
- Detect your Wi-Fi IP address
- Start a local HTTP server
- Generate and display a QR code
- Print a direct download link

### Example output:

```
Scan this QR code to download the file.

[QR Code will be displayed here]

Direct link:
http://192.168.1.4:8000/myfile.zip

Press Ctrl+C to stop the server.
```

### Example Commands

```bash
wifi-share app-debug.apk
wifi-share document.pdf
wifi-share video.mp4
wifi-share archive.zip
wifi-share photo.jpg
```

## License

This project is licensed under the [MIT License](https://opensource.org/licenses/MIT).

## Contributing

Pull requests, feature suggestions, and issues are welcome.
