FROM ubuntu:26.04

RUN apt update
RUN apt upgrade

RUN apt install -y neovim git wget

RUN mkdir -p /root/.config/nvim
RUN mkdir -p /root/.local

COPY . /root/.config/nvim

CMD /bin/sh
