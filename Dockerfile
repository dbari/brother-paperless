FROM ubuntu:22.04

RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt,sharing=locked \
    apt update && \
    apt-get --no-install-recommends install -y wget curl libsane python3 python3-pip

RUN \
    wget https://download.brother.com/welcome/dlf105200/brscan4-0.4.11-1.amd64.deb && \
    wget https://download.brother.com/welcome/dlf006652/brscan-skey-0.3.2-0.amd64.deb && \
    dpkg -i *.deb && \
    rm -f *.deb

WORKDIR /root/brother-paperless
COPY entrypoint.sh /root/brother-paperless

ENTRYPOINT ["/root/brother-paperless/entrypoint.sh"]
CMD ["bash"]
