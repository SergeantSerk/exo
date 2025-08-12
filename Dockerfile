FROM nvidia/cuda:13.0.0-cudnn-runtime-ubuntu24.04

RUN apt-get update && \
    apt-get install --no-install-recommends --yes git libgl1 libglib2.0-0 python3-pip python3.12 python3.12-venv && \
    apt-get clean

WORKDIR /opt/exo
RUN python3 -m venv .venv
RUN ./.venv/bin/pip install 'tensorflow[and-cuda]'

COPY . .
RUN ./.venv/bin/pip install -e .

EXPOSE 52415

ENV TF_ENABLE_ONEDNN_OPTS=0
ENTRYPOINT ["/opt/exo/.venv/bin/exo"]
