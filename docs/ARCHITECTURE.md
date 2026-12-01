# Architecture

## Purpose
Personal portfolio site for michaelportale.com: a single static page with About, Experience, Projects and Contact.

## Components
- `index.html`: the whole site. Sections: title/hero (`#top`), `#about`, `#experience`, `#projects`, and footer contact (`#contact`). One inline script sets the footer year.
- `css/style.css`: all styles, laid out as a "datasheet" using a fixed spacing scale.
- `favicon.svg`, `og-image.png`: tab icon and link-preview image (Open Graph tags are in `index.html`).
- `CNAME`: custom domain for GitHub Pages.

## Data flow
None at runtime. Content is hand-written HTML; the browser loads the page, the stylesheet and images from GitHub Pages. No backend, no build, no framework.

## Decisions and constraints
- Static HTML/CSS only. An earlier React app and root Node manifests were removed as unused, so there is nothing to install or build.
- Pushes to `main` publish via GitHub Pages.
- `og-image.png` is rendered from the hero and must be regenerated if the hero changes.
- Contact details in the footer are intentionally public.

## Build, test, run
- No build or tests.
- Local preview: `python3 -m http.server 8000`, then http://localhost:8000.
