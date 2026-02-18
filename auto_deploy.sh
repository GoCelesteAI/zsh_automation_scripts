#!/bin/zsh
# Deploy Automation — check, build, deploy, version

# Color helpers
success() { echo "\e[32m✓ $1\e[0m"; }
error()   { echo "\e[31m✗ $1\e[0m"; }
info()    { echo "\e[34mℹ $1\e[0m"; }

DEPLOY_DIR="/tmp/auto_demo/deploy_target"
BUILD_DIR="/tmp/auto_demo/build"
SOURCE="/tmp/auto_demo/myproject"

echo "=== Deploy Script ==="
echo ""

# --- Step 1: Dependency check ---
echo "--- Step 1: Check Dependencies ---"
REQUIRED_TOOLS=(rsync tar gzip)
for tool in "${REQUIRED_TOOLS[@]}"; do
  if command -v "$tool" > /dev/null; then
    success "$tool found"
  else
    error "Missing: $tool"; exit 1
  fi
done
echo ""

# --- Step 2: Build ---
echo "--- Step 2: Build ---"
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"
cp -r "$SOURCE"/* "$BUILD_DIR/"
info "Copied source to build dir"
file_count=$(find "$BUILD_DIR" -type f | wc -l | tr -d ' ')
success "Build ready ($file_count files)"
echo ""

# --- Step 3: Rollback safety ---
echo "--- Step 3: Rollback Safety ---"
if [[ -d "$DEPLOY_DIR/current" ]]; then
  rm -rf "$DEPLOY_DIR/previous"
  mv "$DEPLOY_DIR/current" "$DEPLOY_DIR/previous"
  info "Saved previous version for rollback"
else
  info "No previous version (first deploy)"
fi
echo ""

# --- Step 4: Deploy with rsync ---
echo "--- Step 4: Deploy ---"
mkdir -p "$DEPLOY_DIR/current"
rsync -av "$BUILD_DIR/" "$DEPLOY_DIR/current/" | tail -1
echo "v1.0.0 deployed $(date +%Y-%m-%d_%H:%M)" > "$DEPLOY_DIR/current/VERSION"
success "Deployed to $DEPLOY_DIR/current/"
echo ""

# --- Summary ---
echo "--- Deploy Summary ---"
cat "$DEPLOY_DIR/current/VERSION"
success "All steps completed successfully!"

