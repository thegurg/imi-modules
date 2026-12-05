# imi-modules

First-party module collection for [imi-core](../imi-core). This repository is
the future home of all modules so the kernel and the module ecosystem can
version independently.

> **Status:** bootstrap. During active development modules still live in
> `imi-core/modules/`. This repo mirrors them and provides a sync helper.

## Layout

```
imi-modules/
├── modules/
│   ├── index.toml          # machine-readable module catalog
│   ├── audit/              # 5 defensive audit modules
│   ├── triage/             # python-audit, go-scan
│   ├── web/                # web-recon
│   ├── forensic/           # nvox, gethisengine bridges
│   ├── recon/              # findarat bridge
│   ├── ctf/                # decoder-chain
│   └── utility/            # seeds check
├── scripts/
│   └── sync-from-imi-core.sh
├── LICENSE                 # MIT
└── README.md               # this file
```

## Contract

Every module obeys the imi-core v1.0 contract: one `ModuleInput` JSON on stdin,
one `ModuleOutput` JSON on stdout. See
[`imi-core/docs/MODULE_CONTRACT.md`](../imi-core/docs/MODULE_CONTRACT.md).

## Sync from imi-core during development

```bash
./scripts/sync-from-imi-core.sh
```

This copies `imi-core/modules/*` (including `index.toml`) into this repo.
Review the diff, validate with `imi-core doctor <id>`, then commit.

## Using these modules

Point imi-core at this repo's modules directory:

```bash
imi-core modules list --modules-dir /home/persius/dev/imi-modules/modules
imi-core scan --profile /home/persius/dev/imi-core/profiles/desktop-baseline.toml \
  --modules-dir /home/persius/dev/imi-modules/modules
```

Or install a single module from Git:

```bash
imi-core plugin install https://github.com/your-org/imi-modules.git
```

## Contributing

Add a module under the right category with `manifest.json` and a contract-
speaking entrypoint, add it to `modules/index.toml`, validate with
`imi-core doctor <id>`, and open a PR. MIT licensed.
