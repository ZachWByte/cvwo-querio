import { AppBar, Toolbar, Typography, Box, Stack, Button } from '@mui/material'
import { School, Notifications, Add, Search } from '@mui/icons-material'

export const NavBar = () => {
    return (
        <AppBar position="static">
            <Toolbar>
                <Stack direction="row" sx={{flex: 1, alignItems: 'center'}}>
                    <School sx={{ mr: 1 }} />
                    <Typography variant="h5" sx={{ pl: 2 }}>
                        Querio
                    </Typography>
                </Stack>
                

                <Stack direction="row" spacing={3} sx={{  }}>
                    <Box color="inherit"> Topics </Box>
                    <Box> Ask </Box>
                    <Box> Revision Notes </Box>
                </Stack>

                <Stack direction="row" spacing={2} sx={{ flex: 1, justifyContent: 'flex-end', alignItems: 'center' }}>
                    <Box> You are Not Logged in. </Box>
                    <Button color="inherit"> Login / Register </Button>
                    <Notifications sx={{ mr: 1}} />
                </Stack>

                
            </Toolbar>
        </AppBar>
    )
};

export default NavBar;