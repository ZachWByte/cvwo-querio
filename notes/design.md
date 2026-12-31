## here are what i have learnt from designing:

(Websites that I used for MUI)[https://mui.com/material-ui/discover-more/showcase/]
- to get inspiration for the MUI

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
