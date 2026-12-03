# juliacoursey.com — Jekyll site

A GitHub Pages copy of juliacoursey.com (previously on GoDaddy's website builder), with the GoDaddy branding and account menu removed.

## 1. Get the photos (once)

The three photos still live on GoDaddy's image server. Download them into `assets/images/` before you push:

```bash
bash fetch_images.sh
```

This saves `julia-coursey.jpeg` (hero), `whale.jpeg` (About section), and `julia-booth.jpg` (Publications).

## 2. Publish on GitHub Pages

1. Create a repository. Name it `<username>.github.io` for a site at `https://<username>.github.io/`, or give it any name for a project site.
2. Push these files to the `main` branch.
3. In the repository, go to **Settings → Pages**, and under "Build and deployment" choose **Deploy from a branch**, branch `main`, folder `/ (root)`.
4. If it's a project site (e.g., `https://<username>.github.io/website/`), set `baseurl: "/website"` in `_config.yml`.

### Using the juliacoursey.com domain

1. Add a file named `CNAME` at the repository root containing the single line `juliacoursey.com`, or set the custom domain under **Settings → Pages** (which creates the file for you).
2. At the domain registrar (GoDaddy), point the domain at GitHub Pages: four `A` records for the apex domain (`185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`) and a `CNAME` record for `www` pointing to `<username>.github.io`. GitHub's current instructions: https://docs.github.com/pages/configuring-a-custom-domain-for-your-github-pages-site
3. Once DNS has propagated, tick **Enforce HTTPS** under **Settings → Pages**.

## Editing

| What | Where |
| --- | --- |
| About text, photos, and alt text on the home page | `index.md` (Markdown; the front matter at the top sets the images) |
| Publications list | `_data/publications.yml` |
| Menu items | `_config.yml` |
| Colours, fonts, and layout | `assets/css/style.css` (colour variables are at the top) |

## Preview locally (optional)

```bash
bundle install
bundle exec jekyll serve
```

Then open http://localhost:4000.
