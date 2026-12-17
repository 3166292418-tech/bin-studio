# BIN STUDIO Website

Official static website for BIN STUDIO.

## Cloudflare Pages build settings
- Production branch: `main`
- Build command: `bash build.sh`
- Build output directory: `dist`
- Root directory: `/` (repository root)

The `build.sh` script joins the ordered `site-b64-00.txt` through `site-b64-10.txt` source chunks, decodes the archive, and extracts the site into `dist/`.

The extracted site includes `index.html`, `styles.css`, `script.js`, brand SVGs, favicon, and visual assets.

## Updates
Commit changes to `main` to trigger a new Cloudflare Pages deployment.
