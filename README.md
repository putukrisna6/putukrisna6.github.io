# putukrisna6.github.io

My personal portfolio, built with [Jekyll](https://jekyllrb.com/) and hosted on GitHub Pages.

Content (experience, education, projects, contact links) lives in plain YAML and Markdown files.
The page layout is written once and shared by every page, so most edits never touch HTML.

## Editing content

| To change…                         | Edit                                |
| ---------------------------------- | ----------------------------------- |
| Experience timeline                | `_data/experience.yml`              |
| Education entries                  | `_data/education.yml`               |
| Social links and email             | `_data/contact.yml`                 |
| A project (card + detail page)     | `_projects/<name>.md`               |
| Project filter buttons             | `_data/project_categories.yml`      |
| Side menu                          | `_data/navigation.yml`              |
| Intro page text and rotating words | `index.html` (top section + body)   |
| Site title, description, footer    | `_config.yml`                       |

Each data file has comments at the top explaining its fields.
In experience and education text, wrap words in `**double asterisks**` to highlight them in blue.

### Adding a project

Create `_projects/my-project.md`. It becomes both the gallery card on `/projects/` and the
page at `/projects/my-project.html`:

```markdown
---
title: My Project                  # browser tab title ("My Projects | My Project")
order: 14                          # position in the gallery, lowest first (no order = shown first)
category: other                    # an id from _data/project_categories.yml
image: /img/projects/my-project.png
card:                              # text on the gallery card
  title: My
  highlight: Project               # shown in bold
  summary: One-line description.
heading: A Longer Page Heading     # optional, defaults to title
tagline: Shown in orange under the heading.
link: https://example.com          # optional, adds a "Link" after the tagline
stack: [fab fa-laravel, fab fa-bootstrap]   # optional Font Awesome icons
---
Optional write-up in Markdown.

{% include project-image.html src="/img/projects/assets/my-project/shot.jpg" alt="Screenshot" %}
```

For a project that only has a screenshot (no detail page), replace `heading`/`tagline`/`link`/`stack`
and the body with `redirect_to: /img/projects/my-project.png`. The card then links straight to the image.

## Running locally

Requires [Docker Desktop](https://www.docker.com/products/docker-desktop/) (running). No Ruby install needed.

```sh
./serve.sh
```

Open <http://localhost:4000>. The site rebuilds and the browser reloads whenever you save a file.
Stop it with `Ctrl+C`.

- The first run takes a few minutes to download Ruby and the gems; later runs start in seconds.
  Gems are cached in a Docker volume named `putukrisna6-site-gems`.
- `./serve.sh build` builds once into `_site/` without starting a server.
- Restart `./serve.sh` after editing `_config.yml`; other files reload automatically.
- To update to the latest GitHub Pages gem versions: `docker volume rm putukrisna6-site-gems`, then run `./serve.sh` again.

<details>
<summary>Without Docker (Homebrew Ruby)</summary>

```sh
brew install ruby
# add Homebrew's Ruby to your PATH as printed by brew, then open a new terminal
bundle install
bundle exec jekyll serve --livereload
```
</details>

## Deploying to GitHub Pages

GitHub builds the site itself; there is no build step to run before pushing.

1. One-time setup (already done for this repo): in **Settings → Pages**, set
   **Source: Deploy from a branch**, **Branch: `main`**, folder **`/ (root)`**.
2. Push to `main`:
   ```sh
   git push origin main
   ```
3. GitHub runs the **pages build and deployment** workflow (see the repo's **Actions** tab).
   The site at <https://www.putukrisna.com> updates about a minute later.

### Custom domain

The site is also served at <https://www.putukrisna.com> (and `putukrisna.com` redirects to it).
The `CNAME` file in the repo root tells GitHub Pages which domain to use, so don't delete it.
DNS for the domain is managed at the domain provider, with these records:

| Type  | Name  | Value                                                                  |
| ----- | ----- | ---------------------------------------------------------------------- |
| CNAME | `www` | `putukrisna6.github.io`                                                |
| A     | `@`   | `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153` |
| AAAA  | `@`   | `2606:50c0:8000::153`, `2606:50c0:8001::153`, `2606:50c0:8002::153`, `2606:50c0:8003::153` |

In **Settings → Pages**, the custom domain should show `www.putukrisna.com` with **Enforce HTTPS** ticked.

If a build fails, the Actions run shows the error (usually a YAML typo, e.g. a missing quote
or wrong indentation). Running `./serve.sh build` locally shows the same error before you push.

Only plugins supported by GitHub Pages are used (`jekyll-redirect-from`), and the `Gemfile`
pins the `github-pages` gem, so local builds match production.

## Project structure

```
_config.yml          site settings, page defaults
_data/               YAML content (experience, education, contact, navigation, project categories)
_projects/           one Markdown file per project
_layouts/            default.html (shared page shell), project.html (project detail pages)
_includes/           head, header, nav, footer and small reusable snippets
index.html, experience/, education/, contact/, projects/   page templates
projects/golang-api/receipts/   demo pages for the Go REST API project
css/, js/, img/      styles, scripts, images
serve.sh             local preview via Docker
```
