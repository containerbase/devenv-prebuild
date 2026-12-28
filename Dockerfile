FROM ghcr.io/containerbase/base:15.1.64@sha256:a9de2e1fe9c5f42f1b16b1a2ba8079ac5ccc1a3cd26d6c6f3f86221dbb6ff9ca


#--------------------------------------
# builder images
#--------------------------------------
# FROM build-${DISTRO} as builder

ARG APT_HTTP_PROXY


ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY --chmod=755 bin /usr/local/bin

ENV TOOL_NAME=devenv

RUN install-builder.sh

WORKDIR /usr/src/devenv

USER 12021

RUN bash <(curl --fail -L https://nixos.org/nix/install) --no-daemon
