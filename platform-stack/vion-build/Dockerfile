# Jenkins Remoting 3391.va_37fa_a_305d6d, Java 21, Git LFS 3.8.0.
# Pin the image by digest so the agent runtime and bundled tools cannot drift.
FROM jenkins/inbound-agent:3391.va_37fa_a_305d6d-3-jdk21@sha256:6a31d728c22ad74adbb6b9a1a210eb9ec2599f644b95edd7f8a3b8a71d20772c

USER root
SHELL ["/bin/bash", "-e", "-u", "-o", "pipefail", "-c"]

# The verified upstream archives below are for the platform host's linux/amd64.
ARG TARGETARCH
RUN test "${TARGETARCH}" = amd64

ARG NODE_VERSION=22.23.3
ARG NODE_SHA256=df450af89261115ef9f9e3830c3eeb2cc9213b63c720b1af623cb5dcbe2e02de
ARG BLENDER_VERSION=4.5.14
ARG BLENDER_SHA256=9ba871ff2ecd36526b77432745980b7e6664ecd0c7ca11c48849073dcfe06da3

# Debian's signed repositories supply OS libraries and native npm build tools.
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates curl xz-utils python3 make g++ \
        libgl1 libegl1 libopengl0 libx11-6 libxext6 libxrender1 \
        libxi6 libxfixes3 libxxf86vm1 libxkbcommon0 libsm6 libice6 \
        libxcursor1 libxrandr2 libgomp1 libdbus-1-3 libfontconfig1 libfreetype6 \
    && rm -rf /var/lib/apt/lists/*

# Checksums are from the versioned upstream manifests linked in the setup guide.
RUN curl --fail --show-error --silent --location --retry 3 \
        "https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-x64.tar.xz" \
        --output /tmp/node.tar.xz \
    && echo "${NODE_SHA256}  /tmp/node.tar.xz" | sha256sum --check --strict - \
    && tar -xJf /tmp/node.tar.xz --directory /usr/local --strip-components=1 \
    && rm /tmp/node.tar.xz

RUN curl --fail --show-error --silent --location --retry 3 \
        "https://download.blender.org/release/Blender4.5/blender-${BLENDER_VERSION}-linux-x64.tar.xz" \
        --output /tmp/blender.tar.xz \
    && echo "${BLENDER_SHA256}  /tmp/blender.tar.xz" | sha256sum --check --strict - \
    && mkdir -p /opt/blender \
    && tar -xJf /tmp/blender.tar.xz --directory /opt/blender --strip-components=1 \
    && ln -s /opt/blender/blender /usr/local/bin/blender \
    && rm /tmp/blender.tar.xz

# Git and Git LFS are included in the digest-pinned base image.
RUN git lfs version | grep -F 'git-lfs/3.8.0 ' \
    && git lfs install --system --skip-repo

COPY --chmod=0755 vion-build-agent /usr/local/bin/vion-build-agent
USER jenkins
WORKDIR /home/jenkins/agent

# These checks run when the operator builds the image, including headless Blender.
RUN test "$(id -u)" = 1000 \
    && test "$(node --version)" = "v${NODE_VERSION}" \
    && npm --version \
    && git --version \
    && git lfs version \
    && java -version \
    && blender --background --factory-startup --python-exit-code 1 \
        --python-expr "import bpy; assert bpy.app.version == tuple(map(int, '${BLENDER_VERSION}'.split('.')))"

ENTRYPOINT ["/usr/local/bin/vion-build-agent"]
