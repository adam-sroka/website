# Adam's Website

[![Status](https://img.shields.io/uptimerobot/status/m794909251-ab664c7426a0c9d159974cbd?label=Status)](https://stats.uptimerobot.com/mz8VrF1pRX/794909251) [![30-day uptime](https://img.shields.io/uptimerobot/ratio/m794909251-ab664c7426a0c9d159974cbd?label=30-day%20uptime)](https://stats.uptimerobot.com/mz8VrF1pRX/794909251) [![License: CC BY-SA 4.0](https://img.shields.io/badge/License-CC_BY--SA_4.0-lightgrey.svg)](https://creativecommons.org/licenses/by-sa/4.0/) [![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-%23FE5196?logo=conventionalcommits&logoColor=white)](https://conventionalcommits.org)

[![statichost.eu status](https://builder.statichost.eu/a-s/status.svg)](https://builder.statichost.eu/a-s/)

Hey 👋, welcome to the repo of my personal website built with [Hugo](https://gohugo.io)! It uses the [Congo](https://git.io/hugo-congo) Hugo theme and is deployed on [statichost.eu](https://statichost.eu) 🇪🇺.

## Requirements

- Linux (cause I like [long options](https://matklad.github.io/2025/03/21/use-long-options-in-scripts.html))
- Make
- Docker
- Internet 🙃

## Running Locally

To see your changes with the same Hugo image used by statichost, run:

```sh
make serve
```

Then open <http://localhost:1313>. If you want to pass Hugo server flags, use `HUGO_ARGS`, for example:

```sh
make serve HUGO_ARGS=-D
```

To create the production build of the site in the container image, run:

```sh
make build
```

The Hugo container image used for the site is defined in [statichost.yml](/statichost.yml). The site build script, [scripts/build.sh](/scripts/build.sh), is used for both local builds and by statichost. It runs other scripts to keep the Hugo version, Go version, build flags, and dependencies in sync.

For local development, `make` commands like `make build`, `make serve`, `make shell`, and `make update-modules` use the same Go and Hugo module cache in the container, so that modules downloaded by one command can be reused by other ones.

If needed, the volume name can be overridden with `CACHE_VOLUME`. To clear the default cache, stop any container using the volume, then run:

```sh
docker volume rm website-build-cache
```

## Writing Posts

### Blog

To create a new blank blog post named `my-post` in the `/blog`, run:

```sh
hugo new content blog/my-post
```

Make sure to set the `url` to something nice and short, and ideally also choose a cover image by setting `cover`, `images`, `coverAlt`, and potentially also the `coverCaption` in the front matter. Using a cover image includes it in shared link previews but not in pages such as `/blog` or the main page under the apex domain.

Once the blog post is published and ready, you can create a short social-media feed post using the full URL of the blog post at its end, which will then generate the feed post's `social.txt` linking the blog post. See [slop](/content/blog/slop/) and [slop-post](/content/feed/slop-post/) for an example.

### Feed

To create a new blank short-form social-media-styled post named `my-post` in the `/feed`, run:

```sh
hugo new content feed/my-post
```

Then, fill out the post, while making sure it's below 280 characters (including links and hashtags); just run `make build` to check, as the build will fail otherwise. Also set the `url` in the front matter to something nice and short if the feed post warrants it.

Afterwards, commit and push the post up, then post it to whichever social media you deem worthy, and lastly update the `syndication` links to the URLs of those posts, and commit and push again.

## Deploying

To build the site and deploy it to [adam.sr](https://adam.sr) using [statichost.eu](https://statichost.eu), simply push the changes to the main branch of the Codeberg repo! Behind the scenes, there is a [_forgejo_ webhook](https://forgejo.org/docs/latest/user/webhooks/#example) configured in the [settings of this repo](https://codeberg.org/adam/website/settings/hooks) that [notifies the statichost builder](https://www.statichost.eu/docs/webhooks/) to automatically build and deploy the site!

Statichost uses the build config specified in the [statichost.yml](/statichost.yml) file. In essence, statichost takes a Docker image (note that Congo requires an _extended_ Hugo version along with go and git, see [here](https://hugomods.com/docs/docker/#image-tags)), a build command, and an output directory, and runs the build command in that docker image, and then deploys the static files from the build directory.

Note that in my case, since I use [Congo as a Hugo module](https://jpanther.github.io/congo/docs/installation/#install-using-hugo), the Congo version is pinned in [go.mod](/go.mod) and verified through [go.sum](/go.sum). The build script invokes a bootstrap script that downloads and verifies those pinned modules before running Hugo.

## Debugging

If Hugo fails to build locally or on statichost, try `make build` first to (hopefully) reproduce the same issue with the same containerised configuration. If you need to inspect the build environment, run `make shell` to get a shell in the container. Also check out the [Congo repository](https://github.com/jpanther/congo) for issues and help; others often run into the same issue!

## Upgrading

To upgrade the version of Congo, first see the docs [here](https://jpanther.github.io/congo/docs/installation/#update-using-hugo) and make sure to read the [release notes of Congo](https://github.com/jpanther/congo/releases) for announcements and breaking changes.

Then update the `hugomods/hugo` image tag in `statichost.yml` to a newer version supported by the given Congo release (if necessary) and run:

```sh
make update-modules
make build
make serve
```

and check it for breakage (I know, lack of tests).

Then check the output of `make build` to see which `go version` the new image uses, change it in [go.mod](/go.mod), and also potentially adjust the `min` Hugo version in the site config's [module.toml](/config/_default/module.toml).

Lastly, if everything looks good, commit the updated [go.mod](/go.mod), [go.sum](/go.sum), and potentially [statichost.yml](/statichost.yml) and [module.toml](/config/_default/module.toml) files and push!

## TODOs

- [ ] Add some CI tests to the website (e.g. check broken links), see [this](https://techteapot.com/posts/handy-hugo-website-test-scripts/) (also check out why the woodpecker CI is failing, maybe the [webhook](https://codeberg.org/adam/website/settings/hooks) is wrong?)
- [ ] Make a tutorial/blog about deploying Hugo to statichost.eu and migrating from Codeberg pages

## License

This work is licensed under a [Creative Commons Attribution-ShareAlike 4.0 International License](https://creativecommons.org/licenses/by-sa/4.0/) ([CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)).
