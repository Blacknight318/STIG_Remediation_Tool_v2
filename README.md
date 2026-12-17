# STIG Remediation Tool v2

This is the last v2 build from before per-device CKLB answer-file generation was added. It is a standalone, offline browser tool for reviewing CKLB findings, optionally enriching them with XCCDF benchmark data, and building reviewable Cisco IOS remediation artifacts.

## Run it

Open `STIG CKLB Remediation Analysis v2.html` directly in a current desktop browser. No server, network access, account, Node.js installation, or package installation is required.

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

## Package metadata

`package.json` and `package-lock.json` are dependency-free metadata for source-control/tooling workflows. They are not required to open or use the standalone HTML tool.
