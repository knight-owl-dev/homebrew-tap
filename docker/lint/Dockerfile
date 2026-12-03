# `make lint-brew` image: the tap is mounted at its installed path at run time,
# so brew indexes it alone, as in CI.
FROM ghcr.io/homebrew/brew:7.0.19@sha256:9c75f048be6efcf13d0857d137a185e09a6f730e934ab040c75c80fe9acc4c49

ENV HOMEBREW_DEVELOPER=1 \
    HOMEBREW_NO_ANALYTICS=1 \
    HOMEBREW_NO_AUTO_UPDATE=1 \
    HOMEBREW_NO_ENV_HINTS=1

# brew style installs these on first use; baked in, a run prints only lint output.
RUN brew install actionlint shellcheck shfmt \
  && brew install-bundler-gems --add-groups=style \
  && brew trust knight-owl-dev/tap \
  && brew cleanup --prune=all
