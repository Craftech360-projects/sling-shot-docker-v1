# Use Node.js 18.12.0
FROM node:18.12.0

# Print system info for debugging
RUN echo "=== Base image OS ===" && cat /etc/os-release && echo " "

# Install system dependencies for Ruby and build tools
RUN apt-get update && \
    apt-get install -y \
    curl \
    git \
    autoconf \
    bison \
    build-essential \
    libssl-dev \
    libreadline-dev \
    zlib1g-dev \
    libyaml-dev \
    libgdbm-dev \
    libncurses5-dev \
    libffi-dev \
    && echo "=== Installed system packages ===" && \
    dpkg -l curl git autoconf bison build-essential libssl-dev libreadline-dev zlib1g-dev libyaml-dev libgdbm-dev libncurses5-dev libffi-dev && \
    echo " " && \
    rm -rf /var/lib/apt/lists/*

# Install rbenv and ruby-build with debugging
RUN echo "=== Cloning rbenv/ruby-build ===" && \
    git clone https://github.com/rbenv/rbenv.git ~/.rbenv && \
    git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build && \
    echo "=== rbenv directory structure ===" && \
    ls -la ~/.rbenv && \
    echo " "

# Add rbenv to PATH and initialize
ENV PATH="/root/.rbenv/shims:/root/.rbenv/bin:$PATH"
RUN echo 'eval "$(rbenv init -)"' >> ~/.bashrc

# Verify PATH and shell setup
RUN echo "=== Current PATH ===" && echo $PATH && \
    echo "=== rbenv version ===" && rbenv --version && \
    echo " "

# Install Ruby 3.1.2 with debug output
RUN echo "=== Installing Ruby 3.1.2 ===" && \
    rbenv install 3.1.2 && \
    rbenv global 3.1.2 && \
    echo "=== Ruby/Gem versions ===" && \
    ruby -v && gem -v && \
    echo " "

# Install bundler and compass with gem verification
RUN echo "=== Installing Bundler and Compass ===" && \
    gem install bundler compass && \
    echo "=== Installed gems ===" && \
    gem list && \
    echo "=== Compass binary check ===" && \
    which compass && compass --version && \
    echo " "

# Verify Node.js environment
RUN echo "=== Node.js environment ===" && \
    node -v && npm -v && \
    echo " "

# Create and set working directory
WORKDIR /usr/src/app

# Copy package files and verify
COPY package*.json ./
RUN echo "=== Copied package files ===" && ls -la package*.json && echo " "

# Install Node.js dependencies with npm log level
RUN echo "=== Installing Node.js dependencies ===" && \
    npm install --loglevel verbose && \
    echo "=== Node modules size ===" && \
    du -sh node_modules && \
    echo " "

# Copy application files and list structure
COPY . .
RUN echo "=== Application directory structure ===" && ls -la && echo " "

# Expose port
EXPOSE 3000

# Start command with debug echo
CMD echo "=== Starting application... ===" && npm start