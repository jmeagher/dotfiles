# Sourced from ~/.zshenv for ALL zsh instances: interactive, non-interactive, scripts, Makefiles.
# Keep this file to env-var exports only. No aliases, no functions, no prompts.

# --- npm ---
# Native npm min-release-age (documented, npm >= 11.10). Env vars beat per-project
# .npmrc files. Bypass for one command: npm install <pkg> --min-release-age=0
export NPM_CONFIG_MIN_RELEASE_AGE=10
export NPM_CONFIG_IGNORE_SCRIPTS=true

# --- Homebrew ---
# Prevent silent tap updates pulling in new (unreviewed) formula versions.
export HOMEBREW_NO_AUTO_UPDATE=1
