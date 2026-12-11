# Deployment

The Compose file is a starting point for the HG680P ARM64 host.

Important:
- It publishes the API only on `127.0.0.1:8010` to avoid exposing it directly.
- It does not modify existing Nginx or Cloudflare Tunnel containers.
- Review resource usage before starting both services on a device with limited RAM.
- Build and test locally first; deploy only after checking the environment and reverse-proxy routing.
