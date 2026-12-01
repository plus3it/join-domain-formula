# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md


## Repository-specific

### Purpose

This formula joins a Windows or Enterprise Linux system to an Active Directory domain. The main state is `join-domain`. There is also `join-domain.clean`. `init.sls` chooses the Windows or the Red Hat family states from the `os_family` grain. `clean.sls` has only a Red Hat family branch, because there are no Windows clean states. Both do nothing unless the `join-domain` pillar key exists. On Enterprise Linux, the `ad_connector` pillar key selects the join tool. The default is `sssd` on release 8 and 9, and `pbis` on release 7. CI tests Enterprise Linux 8 and 9 and Windows Server 2019 and 2022.

### Formula-specific files

- `join-domain/windows/`: Windows states. `map.jinja` builds the settings. `files/` holds the PowerShell scripts that the states copy or run.
- `join-domain/elx/`: Enterprise Linux states. The `ad_connector` value names the subdirectory that `elx/init.sls` includes. `README.md` says only `pbis` and `sssd` are supported, although `centrify`, `quest` and `winbind` directories also exist. `auth-config.sls` sets up sshd and sudoers access. `common-tools/` and `files/` hold shell scripts.
- `join-domain/elx/openldap-client/`: the name-collision check that `join-domain/elx/sssd/init.sls` references.
