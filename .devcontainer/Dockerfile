# Use the specified base image
FROM mcr.microsoft.com/devcontainers/base:ubuntu-22.04

# Switch to the vscode user
USER vscode

# Install Rust
COPY rust-toolchain.toml /tmp/
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | \
    sh -s -- -y --default-toolchain "$(sed -n 's/^channel = "\(.*\)"$/\1/p' /tmp/rust-toolchain.toml)"

# Update package lists and install dependencies
RUN sudo apt-get update && sudo apt-get install -y \
    g++ \
    ffmpeg \
    clang \
    cmake \
    libavformat-dev \
    libavfilter-dev \
    libavdevice-dev \
    libssl-dev \
    libxdo-dev \
    libclang-dev \
    libxtst-dev \
    libx11-dev \
    libxext-dev \
    libxrandr-dev \
    libxinerama-dev \
    libxcursor-dev \
    libxi-dev \
    libsoup-3.0-0 \
    libgl1-mesa-dev \
    libpipewire-0.3-dev \
    libgbm-dev \
    libegl-dev \
    libwayland-dev \
    libxcb1-dev \
    libdbus-1-dev \
    curl \
    desktop-file-utils \
    dbus-x11 \
    xdg-utils \
    pkg-config \
    libsqlite3-dev \
    sqlite3 \
    libbz2-dev \
    zlib1g-dev \
    libonig-dev \
    libayatana-appindicator3-dev \
    libgtk-3-dev \
    libwebkit2gtk-4.1-dev \
    librsvg2-dev \
    patchelf \
    webkit2gtk-driver \
    xvfb \
    x11-utils \
    x11-xserver-utils \
    x11-apps \
    xdotool \
    openbox \
    xterm \
    fonts-liberation \
    imagemagick \
    fonts-dejavu \
    && sudo apt-get clean \
    && sudo rm -rf /var/lib/apt/lists/*

# Install Bun
RUN curl -fsSL https://bun.sh/install | bash

# Install Tauri Driver
ENV PATH="${HOME}/.cargo/bin:${PATH}"
RUN cargo install tauri-driver

EXPOSE 3000 3030
