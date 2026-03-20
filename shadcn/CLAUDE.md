# Claude Code Instructions — shadcn/ui + Tailwind CSS

## Design System

This project uses **shadcn/ui** components with **Tailwind CSS v4**.

## Component Rules

- Always use shadcn/ui components from `@/components/ui/` instead of native HTML:
  - `<Button>` not `<button>`
  - `<Input>` not `<input>`
  - `<Card>` not `<div>` for card-like containers
  - `<Badge>` for status indicators
  - `<Dialog>` for modals
  - `<Sheet>` for side panels
  - `<DropdownMenu>` not custom dropdowns
- Use Radix UI primitives (via shadcn) for all interactive patterns
- Never build custom interactive components from scratch — check shadcn/ui first

## Styling Rules

- Use Tailwind CSS utility classes for all styling — never use inline `style={{}}` or CSS files
- Use shadcn/ui CSS variables for theme-aware colors — never hardcode:
  - `bg-background` not `bg-white`
  - `text-foreground` not `text-black`
  - `text-muted-foreground` not `text-gray-500`
  - `bg-primary` / `text-primary-foreground` for brand colors
  - `bg-destructive` for error/danger states
  - `border-border` not `border-gray-200`
- Use `cn()` utility from `@/lib/utils` to merge class names conditionally

## Import Pattern
```tsx
import { Button } from "@/components/ui/button";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Input } from "@/components/ui/input";
import { Badge } from "@/components/ui/badge";
import { cn } from "@/lib/utils";
import { Plus, Search, Trash2 } from "lucide-react";
```

## Layout Pattern
```tsx
<Card>
  <CardHeader>
    <CardTitle>Title</CardTitle>
  </CardHeader>
  <CardContent className="flex flex-col gap-4">
    <div className="flex items-center gap-2">
      <Input placeholder="Search..." className="flex-1" />
      <Button size="sm">
        <Plus className="mr-2 h-4 w-4" />
        Add
      </Button>
    </div>
  </CardContent>
</Card>
```

## Icon Usage

- Use `lucide-react` for icons
- Size icons with Tailwind classes: `<Search className="h-4 w-4" />`

## Dark Mode

- Use shadcn/ui built-in dark mode via CSS variables
- Never use `dark:` Tailwind variants for theme colors — CSS variables handle this automatically

## Component Variants

- `<Button variant="default">` / `"destructive"` / `"outline"` / `"secondary"` / `"ghost"` / `"link"`
- `<Badge variant="default">` / `"secondary"` / `"destructive"` / `"outline"`
- Size prop: `"default"` / `"sm"` / `"lg"` / `"icon"`

## References

- Components: https://ui.shadcn.com/docs/components
- Theming: https://ui.shadcn.com/docs/theming
- Tailwind CSS: https://tailwindcss.com/docs
