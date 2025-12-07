#!/bin/bash
set -e

# This script will be executed on the first startup of each new container with the "my-resources" feature enabled.
# Arbitrary code can be added in this file, in order to customize Exegol (dependency installation, configuration file copy, etc).
# It is strongly advised **not** to overwrite the configuration files provided by exegol (e.g. /root/.zshrc, /opt/.exegol_aliases, ...), official updates will not be applied otherwise.

# postman agent
cd /opt \
&& sudo wget https://dl-agent.pstmn.io/download/latest/linux -O postman-agent-0.4.15-linux-x64.tar.gz \
&& sudo tar -xvzf postman-agent-0.4.15-linux-x64.tar.gz -C /opt \
&& sudo ln -s /opt/Postman\ Agent/Postman\ Agent /usr/bin/postman-agent \
&& sudo rm postman-agent-0.4.15-linux-x64.tar.gz

# jwt_tool shortcut
sudo ln -s /opt/my-resources/bin/jwt_tool/jwt_tool.py /usr/bin/jwt_tool

# jwt wordpass
cd /opt \
&& mkdir jwt_wordlist \
&& cd jwt_wordlist \
&& sudo wget https://github.com/wallarm/jwt-secrets/raw/master/jwt.secrets.list

# Hacking-APIs
cd /opt \
&& mkdir api_wordlist \
&& cd api_wordlist \
&& sudo wget -c https://github.com/hAPI-hacker/Hacking-APIs/archive/refs/heads/main.zip -O HackingAPIs.zip \
&& sudo unzip HackingAPIs.zip \
&& sudo rm -f HackingAPIs.zip

# LunarVim
cd \
&& sudo wget https://raw.githubusercontent.com/LunarVim/LunarVim/release-1.4/neovim-0.9/utils/installer/install.sh -O install.sh \
&& sudo chmod +x install.sh \
&& LV_BRANCH='release-1.4/neovim-0.9' ./install.sh -y \
&& sudo rm install.sh

# OpenCode
cd \
&& curl -fsSL https://opencode.ai/install | bash