# STIG Remediation Tool v2

A standalone, offline browser tool for reviewing CKLB files, enriching findings with optional XCCDF benchmark data, and producing reviewable remediation artifacts for Cisco IOS environments.

## Included application

Open `STIG CKLB Remediation Analysis v2 - Answer Files.html` directly in a current desktop browser. No web server, network access, account, or package installation is required.

## What it does

- Imports one or more CKLB files, or a folder of CKLB files.
- Filters Open and optionally Not Reviewed findings.
- Extracts affected IP addresses and host names from checklist target data.
- Optionally imports matching XCCDF XML benchmarks to show official rule metadata, discussion, and fix text.
- Exports finding summaries, full finding details, read errors, remediation coverage, and group definitions.
- Creates named remediation groups from selected findings and approved Cisco IOS configuration.
- Exports reviewable Ansible bundles with inventory, configuration, playbooks, collection requirements, and a credential-vault template.
- Generates per-device CKLB answer files by appending one approved response to selected findings while preserving source finding status and source files.

## Use

1. Download and extract the ZIP.
2. Open `STIG CKLB Remediation Analysis v2 - Answer Files.html` in a modern desktop browser.
3. Choose CKLB files or a folder.
4. Optionally import the matching official XCCDF benchmark XML.
5. Review the findings and select only the findings that belong together.
6. For remediation bundles, enter an approved Cisco IOS configuration and optional post-change verification commands, then create and download a group.
7. For answer files, select findings, paste an approved response, and download the generated per-device CKLB answer-file ZIP.

## Safety and handling

- The application does not connect to switches or send imported CKLB/XCCDF data over the network.
- Source CKLB files are not modified; output is downloaded as new files.
- Review generated inventories, configuration, playbooks, answer-file manifests, and CKLB output before any operational or compliance use.
- Do not enter credentials unless you deliberately need the optional credential-fallback bundle. If used, generated `vars/vault.yml` contains plaintext credentials and must be encrypted with `ansible-vault` before storage or use.
- Generated Cisco IOS content is an operator-supplied proposal, not an automatically validated remediation.

## Node metadata

The tool has no runtime Node.js dependencies. `package.json` and `package-lock.json` are included only as package metadata for source-control and tooling workflows; `npm install` is not required to run the application.

## Contents

- `STIG CKLB Remediation Analysis v2 - Answer Files.html` — the standalone application.
- `README.md` — this guide.
- `package.json` and `package-lock.json` — dependency-free package metadata.
