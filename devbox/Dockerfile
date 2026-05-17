    FROM ubuntu:24.04

ARG USERNAME=devbox
ARG MIRROR_HOST=mirrors.tuna.tsinghua.edu.cn

ENV DEBIAN_FRONTEND=noninteractive \
    TZ=Asia/Shanghai \
    LANG=en_US.UTF-8 \
    LC_ALL=en_US.UTF-8

# apt mirror. arm64 routes through ports.ubuntu.com.
RUN set -eux; \
    for f in /etc/apt/sources.list.d/ubuntu.sources /etc/apt/sources.list; do \
        [ -f "$f" ] && sed -i \
            -e "s|http://archive.ubuntu.com|http://${MIRROR_HOST}|g" \
            -e "s|http://security.ubuntu.com|http://${MIRROR_HOST}|g" \
            -e "s|http://ports.ubuntu.com|http://${MIRROR_HOST}|g" \
            "$f"; \
    done

RUN apt-get update && apt-get install -y --no-install-recommends \
        bash-completion build-essential ca-certificates curl fd-find file fzf \
        git gnupg htop iputils-ping jq less locales lsb-release man-db net-tools \
        openssh-client procps ripgrep tmux tzdata unzip vim wget zip zsh \
    && ln -snf /usr/share/zoneinfo/${TZ} /etc/localtime && echo ${TZ} > /etc/timezone \
    && sed -i 's/# *\(en_US.UTF-8\)/\1/' /etc/locale.gen && locale-gen en_US.UTF-8 \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -ms /bin/bash ${USERNAME}

# install homebrew
RUN mkdir -p /home/linuxbrew/.linuxbrew && chown -R ${USERNAME}:${USERNAME} /home/linuxbrew

ENV PATH="/home/linuxbrew/.linuxbrew/bin:/home/linuxbrew/.linuxbrew/sbin:${PATH}"

USER ${USERNAME}
RUN NONINTERACTIVE=1 \
    bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

ENV PATH="/home/${USERNAME}/.linuxbrew/bin:/home/${USERNAME}/.linuxbrew/sbin:${PATH}"

ENV HOMEBREW_NO_AUTO_UPDATE=1 \
    HOMEBREW_NO_ANALYTICS=1 \
    HOMEBREW_API_DOMAIN=https://mirrors.ustc.edu.cn/homebrew-bottles/api \
    HOMEBREW_BOTTLE_DOMAIN=https://mirrors.ustc.edu.cn/homebrew-bottles

USER root
WORKDIR /workspace
CMD ["bash", "-l"]
