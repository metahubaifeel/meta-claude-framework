#!/bin/bash
#
# Everything Claude Code (ECC) Installation Script
#
# Usage:
#   ./install.sh                    # Install all components
#   ./install.sh golang python      # Install specific languages only
#   ./install.sh --dry-run          # Preview what would be installed
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
CLAUDE_DIR="${HOME}/.claude"
BACKUP_DIR="${HOME}/.claude-backup-$(date +%Y%m%d-%H%M%S)"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Parse arguments
DRY_RUN=false
SPECIFIC_LANGUAGES=()

while [[ $# -gt 0 ]]; do
    case $1 in
        --dry-run)
            DRY_RUN=true
            shift
            ;;
        --help|-h)
            echo "Usage: ./install.sh [options] [languages...]"
            echo ""
            echo "Options:"
            echo "  --dry-run       Preview what would be installed"
            echo "  --help, -h      Show this help message"
            echo ""
            echo "Languages:"
            echo "  golang          Go language support"
            echo "  python          Python language support"
            echo "  typescript      TypeScript/JavaScript support"
            echo "  swift           Swift language support"
            echo ""
            echo "Examples:"
            echo "  ./install.sh                    # Install everything"
            echo "  ./install.sh golang python      # Install Go and Python only"
            echo "  ./install.sh --dry-run          # Preview installation"
            exit 0
            ;;
        *)
            SPECIFIC_LANGUAGES+=("$1")
            shift
            ;;
    esac
done

# Helper functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Claude Code is installed
check_claude_code() {
    if ! command -v claude &> /dev/null; then
        log_warning "Claude Code CLI not found in PATH"
        log_info "Please install Claude Code first: https://docs.anthropic.com/claude-code"

        if [ "$DRY_RUN" = false ]; then
            read -p "Continue anyway? (y/N) " -n 1 -r
            echo
            if [[ ! $REPLY =~ ^[Yy]$ ]]; then
                exit 1
            fi
        fi
    else
        log_success "Claude Code CLI found"
    fi
}

# Create backup of existing configuration
backup_existing() {
    if [ -d "$CLAUDE_DIR" ]; then
        log_info "Backing up existing configuration to $BACKUP_DIR"

        if [ "$DRY_RUN" = false ]; then
            mkdir -p "$BACKUP_DIR"
            cp -r "$CLAUDE_DIR"/* "$BACKUP_DIR/" 2>/dev/null || true
            log_success "Backup completed"
        else
            log_info "[DRY-RUN] Would backup to $BACKUP_DIR"
        fi
    fi
}

# Install common rules
install_common_rules() {
    log_info "Installing common rules..."

    local source_dir="$REPO_DIR/rules/common"
    local target_dir="$CLAUDE_DIR/rules/common"

    if [ "$DRY_RUN" = false ]; then
        mkdir -p "$target_dir"
        cp -r "$source_dir"/* "$target_dir/"
        log_success "Common rules installed"
    else
        log_info "[DRY-RUN] Would copy $source_dir to $target_dir"
    fi
}

# Install language-specific rules
install_language_rules() {
    local lang=$1
    local source_dir="$REPO_DIR/rules/$lang"
    local target_dir="$CLAUDE_DIR/rules/$lang"

    if [ -d "$source_dir" ]; then
        log_info "Installing $lang rules..."

        if [ "$DRY_RUN" = false ]; then
            mkdir -p "$target_dir"
            cp -r "$source_dir"/* "$target_dir/"
            log_success "$lang rules installed"
        else
            log_info "[DRY-RUN] Would copy $source_dir to $target_dir"
        fi
    else
        log_warning "No rules found for $lang"
    fi
}

# Install skills
install_skills() {
    log_info "Installing skills..."

    local source_dir="$REPO_DIR/skills"
    local target_dir="$CLAUDE_DIR/skills"

    if [ "$DRY_RUN" = false ]; then
        mkdir -p "$target_dir"

        # Copy all skills
        for skill_dir in "$source_dir"/*; do
            if [ -d "$skill_dir" ]; then
                local skill_name=$(basename "$skill_dir")
                cp -r "$skill_dir" "$target_dir/"
                log_info "  Installed: $skill_name"
            fi
        done

        # Count installed skills
        local skill_count=$(ls -1 "$target_dir" | wc -l)
        log_success "$skill_count skills installed"
    else
        local skill_count=$(ls -1 "$source_dir" | wc -l)
        log_info "[DRY-RUN] Would install $skill_count skills to $target_dir"
    fi
}

# Install agents
install_agents() {
    log_info "Installing agents..."

    local source_dir="$REPO_DIR/agents"
    local target_dir="$CLAUDE_DIR/agents"

    if [ "$DRY_RUN" = false ]; then
        mkdir -p "$target_dir"
        cp -r "$source_dir"/* "$target_dir/"

        # Count installed agents
        local agent_count=$(ls -1 "$target_dir"/*.md 2>/dev/null | wc -l)
        log_success "$agent_count agents installed"
    else
        log_info "[DRY-RUN] Would copy agents to $target_dir"
    fi
}

# Install commands
install_commands() {
    log_info "Installing commands..."

    local source_dir="$REPO_DIR/commands"
    local target_dir="$CLAUDE_DIR/commands"

    if [ -d "$source_dir" ]; then
        if [ "$DRY_RUN" = false ]; then
            mkdir -p "$target_dir"
            cp -r "$source_dir"/* "$target_dir/"
            log_success "Commands installed"
        else
            log_info "[DRY-RUN] Would copy commands to $target_dir"
        fi
    fi
}

# Create registry file
create_registry() {
    log_info "Creating skill registry..."

    local registry_file="$CLAUDE_DIR/skills/registry.json"

    if [ "$DRY_RUN" = false ]; then
        mkdir -p "$CLAUDE_DIR/skills"

        cat > "$registry_file" << 'EOF'
{
  "version": "1.0.0",
  "installed_at": "INSTALLED_AT",
  "skills": {},
  "categories": {
    "language-specific": [],
    "framework-specific": [],
    "domain-specific": [],
    "testing": [],
    "security": []
  }
}
EOF

        # Replace placeholder with actual timestamp
        sed -i.bak "s/INSTALLED_AT/$(date -u +%Y-%m-%dT%H:%M:%SZ)/" "$registry_file"
        rm -f "$registry_file.bak"

        log_success "Registry created"
    else
        log_info "[DRY-RUN] Would create registry at $registry_file"
    fi
}

# Create global learning system
setup_learning_system() {
    log_info "Setting up learning system..."

    local learning_file="$CLAUDE_DIR/GLOBAL-LEARNING-SYSTEM.md"

    if [ "$DRY_RUN" = false ]; then
        cat > "$learning_file" << 'EOF'
# Claude 全局学习系统配置

## 📍 文件位置

所有学习资源都保存在全局配置目录：`~/.claude/`

## 🎯 已安装的全局 MCP 服务器

### 1. Playwright MCP (@playwright/mcp)
**用途**: 浏览器自动化
**安装命令**: `npm install -g @playwright/mcp`

### 2. Mermaid MCP (mcp-mermaid)
**用途**: AI 驱动的图表生成
**安装命令**: `npm install -g mcp-mermaid`

## 📝 学习记录

### 已完成
- ✅ ECC 框架安装
- ✅ Skills 系统配置
- ✅ Agents 系统配置
- ✅ Rules 系统配置

### 待完成
- ⏳ 探索更多 MCP 服务器
- ⏳ 创建自定义 skills

---
**最后更新**: LAST_UPDATED
EOF

        # Replace placeholder
        sed -i.bak "s/LAST_UPDATED/$(date -u +%Y-%m-%dT%H:%M:%SZ)/" "$learning_file"
        rm -f "$learning_file.bak"

        log_success "Learning system configured"
    else
        log_info "[DRY-RUN] Would create learning system at $learning_file"
    fi
}

# Print installation summary
print_summary() {
    echo ""
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║     Everything Claude Code (ECC) Installation Complete    ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo ""

    if [ "$DRY_RUN" = true ]; then
        log_warning "This was a dry run. No files were actually installed."
        echo ""
        echo "To perform actual installation, run:"
        echo "  ./install.sh"
        return
    fi

    log_success "Installation completed successfully!"
    echo ""
    echo "Installed components:"
    echo "  📚 Rules:    $(ls -1 "$CLAUDE_DIR/rules/common"/*.md 2>/dev/null | wc -l) common + $(ls -1d "$CLAUDE_DIR/rules/"*/ 2>/dev/null | wc -l) language-specific"
    echo "  🛠️  Skills:   $(ls -1d "$CLAUDE_DIR/skills/"*/ 2>/dev/null | wc -l) skills"
    echo "  🤖 Agents:   $(ls -1 "$CLAUDE_DIR/agents"/*.md 2>/dev/null | wc -l) agents"
    echo ""
    echo "Quick start:"
    echo "  1. Open a new terminal"
    echo "  2. Run: claude"
    echo "  3. Try: /plan Create a REST API for user management"
    echo ""
    echo "Documentation:"
    echo "  - Rules:     ~/.claude/rules/"
    echo "  - Skills:    ~/.claude/skills/"
    echo "  - Agents:    ~/.claude/agents/"
    echo ""

    if [ -d "$BACKUP_DIR" ]; then
        log_info "Backup saved to: $BACKUP_DIR"
    fi
}

# Main installation flow
main() {
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║     Everything Claude Code (ECC) Installer v1.0.0         ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo ""

    # Check prerequisites
    check_claude_code

    # Backup existing config
    backup_existing

    # Install common rules (always)
    install_common_rules

    # Install language-specific rules
    if [ ${#SPECIFIC_LANGUAGES[@]} -eq 0 ]; then
        # Install all languages
        for lang_dir in "$REPO_DIR/rules/"*/; do
            local lang=$(basename "$lang_dir")
            if [ "$lang" != "common" ]; then
                install_language_rules "$lang"
            fi
        done
    else
        # Install only specified languages
        for lang in "${SPECIFIC_LANGUAGES[@]}"; do
            install_language_rules "$lang"
        done
    fi

    # Install skills
    install_skills

    # Install agents
    install_agents

    # Install commands
    install_commands

    # Create registry
    create_registry

    # Setup learning system
    setup_learning_system

    # Print summary
    print_summary
}

# Run main function
main "$@"
