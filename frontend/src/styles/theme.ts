import { createTheme } from '@mui/material/styles'
import '@fontsource/source-serif-4/400.css'
import '@fontsource/source-serif-4/700.css'

const theme = createTheme({
    palette: {
        primary: { main: '#3f51b5'},
        secondary: { main: '#ffb300' },
    },

    typography: {
        fontFamily: '"Source Serif 4", serif',
    },
});

export default theme;