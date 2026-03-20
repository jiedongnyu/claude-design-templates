# Claude Code Instructions — Material UI (MUI)

## Design System

This project uses **Material UI v6** (`@mui/material`).

## Component Rules

- Always use MUI components instead of native HTML elements:
  - `<Button>` not `<button>`
  - `<TextField>` not `<input>`
  - `<Typography>` not `<p>`, `<h1>`, `<span>`
  - `<Card>` not `<div>` for card-like containers
  - `<Divider>` not `<hr>`
  - `<Link>` not `<a>`
  - `<Box>` for generic layout containers
  - `<Stack>` for flex layouts
- Wrap the app root with `<ThemeProvider theme={theme}>` and include `<CssBaseline />`

## Styling Rules

- Use the `sx` prop for one-off styles:
```tsx
  <Box sx={{ p: 2, display: 'flex', gap: 1 }}>
```
- Use `theme.spacing()` via shorthand numbers in `sx` (e.g., `p: 2` = `16px`)
- Use MUI theme tokens — never hardcode colors or spacing:
  - `'primary.main'` not `#1976d2`
  - `'text.primary'` not `#000`
  - `'background.paper'` not `#fff`
- Use `styled()` for reusable styled components when `sx` is not sufficient
- Never use inline `style={{}}` — always prefer `sx` or `styled()`

## Import Pattern
```tsx
import {
  Button,
  TextField,
  Typography,
  Card,
  CardContent,
  Box,
  Stack,
  ThemeProvider,
  CssBaseline,
} from "@mui/material";
import { Add, Search, Delete } from "@mui/icons-material";
```

## Styling Pattern
```tsx
<Card sx={{ p: 2, mb: 2, borderRadius: 2 }}>
  <Typography variant="h6" color="text.primary" gutterBottom>
    Title
  </Typography>
  <Stack direction="row" spacing={2} alignItems="center">
    <TextField label="Search" size="small" fullWidth />
    <Button variant="contained" startIcon={<Add />}>
      Add
    </Button>
  </Stack>
</Card>
```

## Typography

- Always use `<Typography>` with a `variant` prop:
  - `variant="h1"` through `variant="h6"` for headings
  - `variant="body1"` for body text
  - `variant="caption"` for small text

## Layout

- Use `<Box>` as a generic container with `sx` prop
- Use `<Stack>` for flex-based layouts with consistent spacing
- Use `<Grid>` (Grid v2) for responsive grid layouts
- Use `<Container>` for page-level max-width constraints

## References

- Components: https://mui.com/material-ui/all-components/
- Customization: https://mui.com/material-ui/customization/theming/
- sx prop: https://mui.com/system/getting-started/the-sx-prop/
