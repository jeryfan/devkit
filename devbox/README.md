##### 带完整systemd的基础镜像

```shell
trfore/docker-ubuntu2404-systemd,pavelpikta/docker-systemd:ubuntu-24.04
```

##### playwright相关依赖

```shell

# 安装 Chromium/Playwright 运行时依赖
RUN apt-get update && apt-get install -y --no-install-recommends \
    # --- 核心 20 个（Playwright 官方最低要求）---
    libglib2.0-0t64 \
    libnss3 \
    libnspr4 \
    libatk1.0-0t64 \
    libatk-bridge2.0-0t64 \
    libatspi2.0-0t64 \
    libdbus-1-3 \
    libcups2t64 \
    libxcb1 \
    libxkbcommon0 \
    libasound2t64 \
    libgbm1 \
    libx11-6 \
    libxext6 \
    libcairo2 \
    libpango-1.0-0 \
    libxcomposite1 \
    libxdamage1 \
    libxfixes3 \
    libxrandr2 \
    # --- 增强 14 个（复杂网页/媒体/字体）---
    libdrm2 \
    mesa-libgallium \
    libwayland-client0 \
    libfontconfig1 \
    fonts-dejavu-core \
    libjpeg-turbo8 \
    libpng16-16t64 \
    libwebp7 \
    libxml2 \
    libxslt1.1 \
    libre2-10 \
    libsnappy1v5 \
    libvpx9 \
    libopus0 \
    libsqlite3-0 \
    libicu74 \
    && rm -rf /var/lib/apt/lists/*

# 如果你还需要安装 Playwright 本身
# RUN pip install playwright && playwright install chromium
```
