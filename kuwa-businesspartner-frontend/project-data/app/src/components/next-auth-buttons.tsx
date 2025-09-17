"use client";
import { signIn, signOut } from "next-auth/react";
import * as React from 'react';
import Button from '@mui/material/Button';

export const SignIn = () => {
  return <Button variant="contained" onClick={() => signIn("keycloak")}>Sign In</Button>;
};

export const SignOut = () => {
  return <Button variant="outlined" onClick={() => signOut()}>Sign Out</Button>;
};
