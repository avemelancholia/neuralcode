FROM python:3.13

ARG DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y build-essential procps curl file git iputils-ping
RUN /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

ENV PATH="/home/linuxbrew/.linuxbrew/bin:${PATH}"

RUN brew install anomalyco/tap/opencode
RUN brew install --cask claude-code
RUN brew install --cask codex

CMD ["tail", "-f", "/dev/null"]
