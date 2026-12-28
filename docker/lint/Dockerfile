# `make lint-brew` image: the tap is mounted at its installed path at run time,
# so brew indexes it alone, as in CI.
FROM ghcr.io/homebrew/brew:7.0.23@sha256:2ef8aa6b78e1a926e1454b472c9a7ac8619f69e991c6bb8587fbe205b6d11f7d

ENV HOMEBREW_DEVELOPER=1 \
    HOMEBREW_NO_ANALYTICS=1 \
    HOMEBREW_NO_AUTO_UPDATE=1 \
    HOMEBREW_NO_ENV_HINTS=1

# brew style installs these on first use; baked in, a run prints only lint output.
RUN brew install actionlint shellcheck shfmt \
  && brew install-bundler-gems --add-groups=style \
  && brew trust knight-owl-dev/tap \
  && brew cleanup --prune=all
