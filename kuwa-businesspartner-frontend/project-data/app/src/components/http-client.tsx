import axios from "axios";

export const httpClient = axios.create({
  baseURL: `http://host.docker.internal:8282/api`,
  headers: {
    "Content-Type": "application/ld+json",
    "Access-Control-Allow-Origin":'*'
  },
  withCredentials: true,
});