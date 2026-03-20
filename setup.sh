#!/bin/bash

TARGET="${1:-.}"

echo ""
echo "🎨 Claude Code Design System Setup"
echo "──────────────────────────────────"
echo ""
echo "Pick a design system:"
echo ""
echo "  1) shadcn/ui + Tailwind  — Minimal, sharp, most AI-friendly"
echo "  2) HeroUI                — Smooth, colorful, polished out of box"
echo "  3) MUI (Material UI)     — Systematic, Google-style"
echo ""

read -p "Enter your choice (1/2/3): " choice

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

case $choice in
  1)
    cp "$SCRIPT_DIR/shadcn/CLAUDE.md" "$TARGET/CLAUDE.md"
    echo ""
    echo "✅ shadcn/ui + Tailwind → $TARGET/CLAUDE.md"
    ;;
  2)
    cp "$SCRIPT_DIR/heroui/CLAUDE.md" "$TARGET/CLAUDE.md"
    echo ""
    echo "✅ HeroUI → $TARGET/CLAUDE.md"
    ;;
  3)
    cp "$SCRIPT_DIR/mui/CLAUDE.md" "$TARGET/CLAUDE.md"
    echo ""
    echo "✅ MUI (Material UI) → $TARGET/CLAUDE.md"
    ;;
  *)
    echo "❌ Invalid choice. Please enter 1, 2, or 3."
    exit 1
    ;;
esac

echo "Done! Claude Code will now use this design system."
echo ""
