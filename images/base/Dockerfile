#
# Builder image
#
FROM archlinux:base AS build

RUN pacman -Syu --noconfirm
RUN pacman -S --noconfirm base-devel
RUN pacman -S --noconfirm git
RUN pacman -S --noconfirm rust

RUN useradd -m builder
RUN echo 'builder ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/builder && chmod 0440 /etc/sudoers.d/builder
USER builder
WORKDIR /home/builder

# build paru
RUN git clone --depth=1 https://aur.archlinux.org/paru.git && cd paru && makepkg -si --noconfirm

#
# Published image
#
FROM archlinux:base AS publish

# update & install packages
RUN pacman -Sy --noconfirm
RUN pacman -Su --noconfirm
# shells
RUN pacman -S --noconfirm bash
RUN pacman -S --noconfirm zsh
# basic tools
RUN pacman -S --noconfirm sudo
RUN pacman -S --noconfirm which
RUN pacman -S --noconfirm inetutils
RUN pacman -S --noconfirm openssh
RUN pacman -S --noconfirm rsync
# installers
RUN pacman -S --noconfirm uv
# compression tools
RUN pacman -S --noconfirm zstd
RUN pacman -S --noconfirm gzip
RUN pacman -S --noconfirm unzip
RUN pacman -S --noconfirm zip
# text manipulation / editors
RUN pacman -S --noconfirm nano
RUN pacman -S --noconfirm vim
RUN pacman -S --noconfirm less
RUN pacman -S --noconfirm jq
# url fetching
RUN pacman -S --noconfirm curl
RUN pacman -S --noconfirm wget
# devel
RUN pacman -S --noconfirm git
# monitoring
RUN pacman -S --noconfirm htop
# to build aurs with paru
RUN pacman -S --noconfirm fakeroot
RUN pacman -S --noconfirm debugedit

RUN sudo pacman -Scc --noconfirm

# Copy paru
COPY --from=build /usr/bin/paru /usr/bin/paru

# Create user with UID 1000 and use it
RUN useradd -m -u 1000 -s /bin/bash user
RUN echo 'user ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/user && chmod 0440 /etc/sudoers.d/user
USER user
WORKDIR /home/user

# Zsh setup as default shell
# oh-my-zsh + plugins
RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" --unattended
# RUN git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "/root/.oh-my-zsh/custom/themes/powerlevel10k"
COPY .zshrc .
RUN sudo chsh user -s /bin/zsh

ENTRYPOINT ["zsh"]
