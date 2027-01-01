## here are what i have learnt from designing:

(Websites that I used for MUI)[https://mui.com/material-ui/discover-more/showcase/]
- to get inspiration for the MUI
- again MUI is similar to bootstrap that sense (with some css elements)

### MUI Theme
Create a file called theme.js or whatever


#### Initial MUI Setup
1. Create a theme file 
```ts
import { createTheme } from '@mui/material/styles';

const theme = createTheme({
  palette: {
    primary: { main: '#00897b' },
  },
});

export default theme;
```

2. Connect the theme to the app **src/main.ts**
- add the ThemeProvider, and the 
import { ThemeProvider } from '@mui/material/styles'
import theme from './styles/theme'
```ts
import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { ThemeProvider } from '@mui/material/styles'
import theme from './styles/theme'
import './index.css'
import App from './App.tsx'

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <ThemeProvider theme={theme}>
      <App />
    </ThemeProvider>
  </StrictMode>,
)
```

#### Using MUI

##### Typography
- It is the styling of `text`:

| Variant | Use | Example |
|---|---|---|
| `h1` to `h6` | headings (`h1` biggest) | `<Typography variant="h4">Welcome</Typography>` |
| `body1` | normal text (the default) | `<Typography>Hello</Typography>` |
| `body2` | smaller text | `<Typography variant="body2">Details</Typography>` |
| `subtitle1` / `subtitle2` | subtitles | `<Typography variant="subtitle1">Intro</Typography>` |
| `caption` | tiny notes | `<Typography variant="caption">Note</Typography>` |

| Prop | Does | Example |
|---|---|---|
| `variant` | sets the text style | `variant="h6"` |
| `color` | uses a theme color | `color="primary"` |
| `sx` | adds custom styles | `sx={{ fontWeight: 700 }}` |


### Box
- similar to `div` in HTML
- styled with sx

```html
<Box sx={{ display: 'flex', justifyContent: 'center', alignItems: 'center', flexGrow: 1, gap: 3}}>
  <Box> Here </Box>
  <Box> Here </Box>
  <Box> Here </Box>
</Box>
```

| Modifications: | Properties: | Examples: |
| --- | --- | --- |
| Size | `width`, `height`, `minWidth`, `maxWidth`, `minHeight` | `width: 300`, `width: '50%'`, `minHeight: '100vh'` |
| Margin (outside space) | `m`, `mx`, `my`, `mt`, `mb`, `ml`, `mr` | `m: 2`, `mx: 'auto'`, `mt: 1` |
| Padding (inside space) | `p`, `px`, `py`, `pt`, `pb`, `pl`, `pr` | `p: 2`, `px: 3` |
| Gap (between children) | `gap`, `rowGap`, `columnGap` | `gap: 2` |
| Colors | `bgcolor`, `color` | `bgcolor: 'primary.main'`, `color: 'text.secondary'` |
| Borders | `border`, `borderTop`, `borderBottom`, `borderLeft`, `borderRight`, `borderColor` | `border: 1`, `borderColor: 'divider'` |
| Corners | `borderRadius` | `borderRadius: 2` |
| Shadow | `boxShadow` | `boxShadow: 0` (none) to `boxShadow: 24` |
| Text | `fontSize`, `fontWeight`, `textAlign`, `fontStyle` | `fontSize: 14`, `fontWeight: 700`, `textAlign: 'center'` |
| Flex layout | `display`, `flexDirection`, `justifyContent`, `alignItems`, `flexGrow` | `display: 'flex'`, `flexDirection: 'column'`, `justifyContent: 'center'` |
| Position | `position`, `top`, `left`, `right`, `bottom` | `position: 'sticky'`, `top: 0` |
| Other | `overflow`, `opacity`, `cursor` | `overflow: 'hidden'`, `opacity: 0.5`, `cursor: 'pointer'` |
| Hover | `'&:hover'` | `'&:hover': { bgcolor: '#f6f6f4' }` |
| Screen sizes | `xs`, `sm`, `md`, `lg`, `xl` | `p: { xs: 1, md: 3 }`, `display: { xs: 'none', md: 'block' }` |

**Note:** spacing numbers × 8px (`2` = 16px)


### Stack
- Basically a `box` with a flex-direction set up (HBox or VBox)

```tsx
import { Stack } from '@mui/material'

<Stack direction="row" spacing={2}>
  <Button>Cancel</Button>
  <Button variant="contained">Save</Button>
</Stack>

// Form fields stacked
<Stack spacing={2}>
  <TextField label="Username" />
  <TextField label="Password" type="password" />
</Stack>

```








# backend:

-Installing Go:
```bash
brew install go
go version
```

Create a backend and enter inside of the backend
```bash
go mod init github.com/ZachWByte/querio/backend
go get github.com/gin-gonic/gin
```

- Setting Up Go:

```bash
mkdir backend
cd backend
touch main.go
```


```go
package main

import (
	"net/http"
	"github.com/gin-gonic/gin"
)

func main() {
	router := gin.Default()

	router.GET("/ping", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{"message": "pong"})
	})

	router.Run(":8080")
}
```

- To Run Go (Ensure you are in)
```bash
cd backend 
go run main.go


open http://localhost:8080/ping, expect {"message":"pong"}
```


## PostgreSQL setup


### Setup:
1. Install postgres from [here](https://postgresapp.com/downloads.html)
2. Click **Initialize** (first time only)
3. Type this into the terminal:
```bash
sudo mkdir -p /etc/paths.d && echo /Applications/Postgres.app/Contents/Versions/latest/bin | sudo tee /etc/paths.d/postgresapp
```

4. Opena new terminal
```bash
psql --version
createdb querio
```

- Can check the postgres app to see that querio is running right now

5. Creating the database (AND editing the database)
```bash (inside of backend)
mkdir db
touch db/schema.sql
```


Learn how to use (PostGres)[https://www.youtube.com/watch?v=P8rrhZTPEAQ]
- Implemenst he ACID model (Atomicity, COnsistency, Isolation, Durability)
- It adds in OOP stuff aspect
- allows for richer data types

- TOAST (The oversized-attribute storage technique):
  - large value  (2kb) --> compresses it (lossless algorithm)
  

- "Out-of-line Storage": any data that is too large (eg. a random description) will now store a pointer to a Table (improving performance)
- **Analogy**: think of a row as an array with one slot per column, where each item can be a different size. If the row gets too large (about 2 KB), PostgreSQL automatically compresses the largest items or moves them somewhere else (the TOAST table), leaving a pointer in their slot.

- MVCC (Multi-Version Concurrency Control)
- Allow multiple reading / writing (multiple trasncations) can happen without blocking each other 

- **xmin**: hidden column, the transaction that created this row version
- **xmax**: hidden column, the transaction that deleted or updated (replaced) it (0 if haven't been updated- **xmin**: hidden column, the transaction that created this row version
- **xmax**: hidden column, the transaction that deleted or updated (replaced) it)

### Syntax:
#### Data Types:
| Type | For | Examples: |




| `SERIAL` | Id that counts up by itself (is an integer)|
| `INTEGER` | Whole numbers |
| `TEXT` | Any text |
| `BOOLEAN` | `TRUE` / `FALSE` |
| `TIMESTAMPTZ` | Date and time |w
