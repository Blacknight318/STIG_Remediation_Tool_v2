# STIG Remediation Tool v2

This is the last v2 build from before per-device CKLB answer-file generation was added. It is a standalone, offline browser tool for reviewing CKLB findings, optionally enriching them with XCCDF benchmark data, and building reviewable Cisco IOS remediation artifacts.

## Run it

Open `STIG CKLB Remediation Analysis v2.html` directly in a current desktop browser. No server, network access, account, Node.js installation, or package installation is required.

A hosted copy is available at [STIG Remediation Tool v2 on GitHub Pages](https://blacknight318.github.io/STIG_Remediation_Tool_v2/).

## Capabilities

- Import CKLB files individually or from a selected folder.
- Filter Open and optionally Not Reviewed findings.
- Extract affected IP addresses and host names from checklist target data.
- Optionally import one or more matching XCCDF benchmark XML files for official rule titles, severity, descriptions, fix text, and benchmark-group paths.
- Export finding summary, full finding-detail, read-error, coverage, and remediation-group files.
- Create remediation groups from selected findings and approved Cisco IOS configuration.
- Export reviewable remediation bundles containing inventory, Cisco IOS configuration, Ansible playbooks, collection requirements, and a vault template.

## Security and review

- The tool does not connect to a switch or upload imported data.
- It generates artifacts only; review every inventory, configuration, and playbook before operational use.
- The optional credential-fallback bundle may include plaintext `vars/vault.yml` when credentials are entered. Encrypt it with `ansible-vault` before storage or use.
- This build intentionally has no CKLB answer-file panel or answer-file ZIP export.

## GitHub Pages and scanning

- `docs/` is the GitHub Pages publish root. Its `index.html` is the static application copy and includes the SVG favicon.
- `.github/workflows/pages.yml` deploys `docs/` through GitHub Pages Actions. In repository Settings → Pages, select **GitHub Actions** as the source before the first deployment.
- `.github/workflows/code-scanning.yml` runs CodeQL for JavaScript/TypeScript and GitHub Actions workflows on pushes, pull requests, a weekly schedule, and manual dispatches.
- CodeQL does not support WebAssembly as a semantic-analysis language. The same workflow therefore validates every tracked `docs/**/*.wasm` binary with Bytecode Alliance `wasm-tools`; the current build includes no WebAssembly binaries.

## Package metadata

`package.json` and `package-lock.json` are dependency-free metadata for source-control/tooling workflows. They are not required to open or use the standalone HTML tool.
