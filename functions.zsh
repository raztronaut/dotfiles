# Copy Context for AI Agents
# Usage: copy-context
function copy-context() {
  local target_dir="${1:-.}"
  
  if ! command -v tree &> /dev/null; then
    echo "Error: 'tree' is not installed. Run: brew install tree"
    return 1
  fi

  echo "Generating context for: $target_dir"
  
  # Use a subshell to group commands for pbcopy
  (
    echo "Directory Structure:"
    echo '```'
    tree -L 2 -I 'node_modules|.git|.next|dist|build|coverage' "$target_dir"
    echo '```'
  ) | pbcopy

  echo "✅ Context copied to clipboard!"
}
