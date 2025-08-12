FROM python:3-slim

RUN apt-get update && \
    apt-get install --no-install-recommends --yes build-essential git libdrm-dev libgl1 libglib2.0-0 && \
    apt-get clean

WORKDIR /opt/exo
RUN python3 -m venv .venv
RUN ./.venv/bin/pip install --no-cache-dir --upgrade llvmlite pip setuptools wheel
RUN ./.venv/bin/pip install --no-cache-dir --upgrade torch torchvision --index-url https://download.pytorch.org/whl/cpu

COPY . .
RUN ./.venv/bin/pip install -e .

VOLUME ["/root/.cache/exo/downloads"]
EXPOSE 52415

ENV TF_ENABLE_ONEDNN_OPTS=0
ENTRYPOINT ["/opt/exo/.venv/bin/exo"]
