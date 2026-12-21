# furmixhub

A Roblox script hub and its companion website. The site displays the available scripts, their features and changelogs; a universal loader uses the current game to select a matching entry from the catalog.

[Visit the website](https://se86b.github.io/scriptroblox/) · [Join the Discord server](https://discord.gg/h43AEKyMHu)

## Available scripts

| Script | Game | Highlights |
| --- | --- | --- |
| Prison Life Hub | Prison Life | Combat options, player and vehicle ESP, movement, teleports and utilities |

See [`scripts.json`](scripts.json) for the current catalog, availability, features and changelogs. Script availability and compatibility can change as games are updated.

## How it works

- The website loads script details from `scripts.json` and displays available entries.
- [`loader.lua`](loader.lua) fetches the catalog and matches the current place or universe to an available script.
- Game-specific scripts live in [`scripts/`](scripts/).

Review code before running it, particularly code fetched from a remote URL. Use of third-party scripts may violate Roblox or individual games' rules and could put your account at risk.

## Run the website locally

The website is static; no package installation or build step is required. With Python 3 installed, run this from the repository root:

```sh
python3 -m http.server 8000
```

Then open <http://localhost:8000/> in your browser. The website tries the catalog hosted on GitHub first and falls back to the local `scripts.json`, so local catalog edits may not appear while the remote catalog is reachable. Some external services and images also require an internet connection.

## Repository structure

```text
index.html      Main website
style.css       Website styles
script.js       Website behavior and catalog loading
scripts.json    Script catalog and roadmap data
loader.lua      Universal game-aware loader
scripts/        Game-specific scripts
assets/         Images and other website assets
legal.html      Legal information
404.html        Not-found page
```

## Contributing

Contributions and bug reports are welcome. For catalog changes, keep the metadata in `scripts.json` consistent with the corresponding script, and test website changes locally before submitting a pull request. Please describe what changed and how you tested it.

## License

This project is licensed under the [GNU Affero General Public License v3.0](LICENSE).
