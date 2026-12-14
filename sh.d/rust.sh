if [ -e ~/.cargo/env ]
then
  source ~/.cargo/env
fi

if command -v cargo > /dev/null 2>&1; then
  # Always prefer --locked (respects exact Cargo.lock; avoids silent updates)
  alias cargo-install='cargo install --locked'

  # cargo-safe: run security audit and vet before building
  if command -v cargo-audit > /dev/null 2>&1 && command -v cargo-vet > /dev/null 2>&1; then
    alias cargo-safe='cargo audit && cargo vet'
  elif command -v cargo-audit > /dev/null 2>&1; then
    alias cargo-safe='cargo audit'
  fi
fi
