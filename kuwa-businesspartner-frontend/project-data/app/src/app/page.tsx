import { getServerSession } from "next-auth";
import { SignIn, SignOut } from "@/components/next-auth-buttons";
import { authOptions } from "@/auth/next-auth-options";
import * as React from 'react';
import Box from '@mui/material/Box';
import Stack from '@mui/material/Stack';
import Grid from '@mui/material/Grid2';
import Button from '@mui/material/Button';
import Alert from '@mui/material/Alert';
import { colors } from "@mui/material";
import { RequestAssociation, RequestBusinessPartner } from '../components/api-request-button';


export default async function Home() {
  const session = await getServerSession(authOptions);

  let apiData = null;
  let authEndpoint = process.env.OIDC_ISSUER + "/protocol/openid-connect/token";
  let clientId = process.env.OIDC_CLIENT_ID; 

  // Check if the user has a session and an access token
  if (session && session.access_token) {
    try {
      // Make a request to the API endpoint using the access token
      const response = await fetch(authEndpoint, {
        method: "POST",
        headers: {
          Authorization: `Bearer ${session.access_token}`,
          "Content-Type": "application/x-www-form-urlencoded",
        },
        body: new URLSearchParams({
          grant_type: "urn:ietf:params:oauth:grant-type:uma-ticket",
          audience: "kuwa-businesspartner-api",
          response_mode: "permissions"
        }).toString() // Convert to URL-encoded string
      });

      // Check if the response is ok
      if (!response.ok) {
        throw new Error("Network response was not ok");
      }
      // Parse the JSON response
      apiData = await response.json();
    } catch (error) {
      console.error("Error fetching data:", error);
    }
  }

  
  return (
    <main>
      <Grid p={4} spacing={2} container>
        <Grid>
          <Alert severity="warning">
            <h4>Admin User</h4>
            username: testuser <br></br>password: testuser
          </Alert>
        </Grid>
      
        <Grid>
          <Alert severity="warning">
            <h4>Support User</h4>
            username: supportuser <br></br>password: supportuser
          </Alert>
        </Grid>

        <Grid>
        <Alert severity="warning">
          <h4>Normal User</h4>
           username: normaluser <br></br>password: normaluser
          </Alert>
          </Grid>
      </Grid>
    
      <Box component="section" p={6}>
        <Box>
          <h2 style={{ color: "#43a047" }}>Signed in as: {!!session && session.user.name}</h2>
          
          <Grid
          spacing={2}
            container
            p={4}
          >
            {!!session ? <SignOut /> : <SignIn />}
            <RequestBusinessPartner session={session}/>
            {/* <RequestAssociation /> */}
          </Grid>
        </Box>
        <Grid
          spacing={2}
          container
        >
           {session ? (
            <>
              <Grid size={6} overflow="scroll">
                <h3>Access Token</h3>
                {!!session && <pre>{JSON.stringify(session, null, 2)}</pre>}
              </Grid>

              <Grid size={6}>
                <h3>Resource Permissions</h3>
                {!!apiData && <pre>{JSON.stringify(apiData, null, 2)}</pre>}
              </Grid>
            </>
          ) : (
              
            <Grid item size={12}>
              <h2>Sign in to continue</h2>
            </Grid>
          )}

        </Grid>
      </Box>
    </main>
  );
}

