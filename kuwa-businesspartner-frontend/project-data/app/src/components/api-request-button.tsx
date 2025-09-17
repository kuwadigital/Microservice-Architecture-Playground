"use client";
import * as React from 'react';
import Button from '@mui/material/Button';
// import { useSession } from "next-auth/react"
import { authOptions } from "@/auth/next-auth-options";
import { httpClient } from './http-client';

export const RequestBusinessPartner = ({session}) => {

    // const { data: session, status } = useSession();

    const getBusinessPartners = async () => {

      try {
        const response = await httpClient({
          method: "GET",
          headers: {
            "Authorization": `Bearer ${session?.access_token}`
            },
          url: "/business_partners"
        });
        console.log(response);
        
      } catch (error) {
        console.log(error);
      }
        
      
        // Check if the response is ok
        // if (!response.ok) {
        //   throw new Error("Network response was not ok");
        // }

        
        
        //return await response.json();
    }


    return <Button variant="contained" onClick={() => getBusinessPartners()}>Request Business Partner</Button>;
};