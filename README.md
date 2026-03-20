# HR Design Templates

Fluent UI React v9 design system templates for GitHub Copilot in VS Code.

## What's inside

```
hr-design-templates/
├── .github/
│   └── copilot-instructions.md   ← Auto-applied to every Copilot chat
└── README.md
```

## Quick start

### Use this template for a new project

Click **"Use this template"** on GitHub to create a new repo with these instructions pre-loaded.

### Add to an existing project

```bash
cp -r .github/ /path/to/your-project/
```

GitHub Copilot will automatically read `.github/copilot-instructions.md` and follow Fluent UI conventions in every chat session.

## What it does

This template tells GitHub Copilot to:

- Use `@fluentui/react-components` (v9) for all UI components
- Use `makeStyles()` with Griffel for styling — no inline styles, no CSS modules
- Use Fluent design tokens (`tokens.*`) for all colors, spacing, and typography
- Use `@fluentui/react-icons` for icons
- Follow Fluent UI slot patterns for component customization

## Customizing

Edit `.github/copilot-instructions.md` to add project-specific rules like:

- State management patterns (Redux, Zustand, etc.)
- API/data fetching conventions
- Folder structure
- Testing requirements

## References

- [Fluent UI React v9 docs](https://react.fluentui.dev)
- [Fluent UI Icons](https://react.fluentui.dev/?path=/docs/icons-catalog--docs)
- [GitHub Copilot custom instructions](https://code.visualstudio.com/docs/copilot/customization/custom-instructions)
