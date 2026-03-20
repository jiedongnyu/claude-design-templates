# Claude Code Instructions — HeroUI

## Design System

This project uses **HeroUI v3** (`@heroui/react`) with **Tailwind CSS v4**.

## Component Rules

- Always use HeroUI components instead of native HTML elements:
  - `<Button>` not `<button>`
  - `<Input>` not `<input>`
  - `<Card>` with `<Card.Header>`, `<Card.Content>`, `<Card.Footer>` not `<div>`
  - `<Chip>` for status indicators
  - `<Modal>` for dialogs
  - `<Dropdown>` for menus
  - `<Tooltip>` for hints
- HeroUI v3 uses compound component patterns with dot notation
- No Provider needed in v3 — just import and use components directly

## Styling Rules

- Use Tailwind CSS utility classes for custom styling — never use inline `style={{}}`
- Use HeroUI semantic color variants — never hardcode colors:
  - `color="primary"` / `color="success"` / `color="warning"` / `color="danger"`
  - `bg-accent` not `bg-blue-500`
  - `text-accent-foreground` not `text-white`
- Use `tailwind-variants` (`tv()`) for creating custom component variants
- Override component styles via `className` prop

## Import Pattern
```tsx
import {
  Button,
  Card,
  Input,
  Chip,
  Modal,
  Dropdown,
  Tooltip,
  Avatar,
  Spinner,
} from "@heroui/react";
```

## Component Pattern
```tsx
<Card>
  <Card.Header>
    <Card.Title>Team members</Card.Title>
    <Card.Description>Invite your team to collaborate.</Card.Description>
  </Card.Header>
  <Card.Content className="flex flex-col gap-3">
    <div className="flex items-center gap-3">
      <Avatar name="Jie Dong" />
      <div className="flex-1">
        <p className="text-sm font-medium">Jie Dong</p>
        <p className="text-xs text-default-500">jie@example.com</p>
      </div>
      <Chip size="sm" variant="flat" color="primary">Owner</Chip>
    </div>
  </Card.Content>
  <Card.Footer>
    <Input placeholder="Email address" size="sm" className="flex-1" />
    <Button color="primary" size="sm">Invite</Button>
  </Card.Footer>
</Card>
```

## Custom Variants
```tsx
import { tv } from "tailwind-variants";

const card = tv({
  base: "rounded-xl border border-default-200 p-4",
  variants: {
    elevated: {
      true: "shadow-lg",
      false: "shadow-none",
    },
  },
  defaultVariants: { elevated: false },
});
```

## Dark Mode

- Add `dark` attribute to `<html>` tag — HeroUI detects it automatically
- All semantic colors adapt automatically

## Animations

- HeroUI uses Framer Motion for built-in component animations
- For custom animations, import from `framer-motion` directly

## References

- Components: https://www.heroui.com/docs/components
- Theming: https://www.heroui.com/docs/customization/theme
- Tailwind Variants: https://www.tailwind-variants.org
