import type { Metadata } from "next";
import * as React from 'react';
import '@fontsource/roboto/300.css';
import '@fontsource/roboto/400.css';
import '@fontsource/roboto/500.css';
import '@fontsource/roboto/700.css';
import { ThemeProvider } from '@mui/material/styles';
import CssBaseline from '@mui/material/CssBaseline';
import theme from '@/theme';
import InitColorSchemeScript from '@mui/material/InitColorSchemeScript';
import { SessionProvider } from "next-auth/react";
import { getServerSession } from "next-auth";
import { authOptions } from "@/auth/next-auth-options";

export const metadata: Metadata = {
  title: "Next.js App Router Keycloak Example",
  description:
    "This is a sample Next.js application that demonstrates how to integrate Keycloak for authentication using NextAuth with App router. The app allows uploading files to a storage service and showcases how to manage user sessions and authentication using Keycloak.",
};

export default async function RootLayout({
  children,
}: {
  children: React.ReactNode;
  }) {
  
  
  const session = await getServerSession(authOptions);
  
  return (
    <html lang="en">
      <body>
        {/* <SessionProvider session={session}> */}
        {/* <InitColorSchemeScript attribute="class" /> */}
          <ThemeProvider theme={theme}>
            <CssBaseline />
            {children}
          </ThemeProvider>
          {/* </SessionProvider> */}
      </body>

    </html>
  );
}
