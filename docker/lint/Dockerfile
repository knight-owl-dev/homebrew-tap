# `make lint-brew` image: the tap is mounted at its installed path at run time,
# so brew indexes it alone, as in CI.
FROM ghcr.io/homebrew/brew:7.0.20@sha256:64f93ba5bd4296e482c2368f1063c83676cabee77d31f096f9b7e1cf7f0867fc

ENV HOMEBREW_DEVELOPER=1 \
    HOMEBREW_NO_ANALYTICS=1 \
    HOMEBREW_NO_AUTO_UPDATE=1 \
    HOMEBREW_NO_ENV_HINTS=1

# brew style installs these on first use; baked in, a run prints only lint output.
RUN brew install actionlint shellcheck shfmt \
  && brew install-bundler-gems --add-groups=style \
  && brew trust knight-owl-dev/tap \
  && brew cleanup --prune=all
