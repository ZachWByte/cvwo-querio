import { AppBar, Toolbar, Typography } from '@mui/material'
import SchoolIcon from '@mui/icons-material/School'

export const NavBar = () => {
    return (
        <AppBar position="static">
            <Toolbar>
                <SchoolIcon sx={{ mr: 1 }} />
                <Typography variant="h6">
                    Querio
                </Typography>
            </Toolbar>
        </AppBar>
    )
};

export default NavBar;