# Security policy

Trilby is a fork of [ZacOS 9](https://github.com/chromasystemprofessional/Zac-OS-9)
for Fedora and its relatives. It's an early, one-person project with no
releases yet. This page explains what is supported and how to report a problem
privately.

## Supported versions

| Version | Supported |
|---|---|
| `main` | Yes, fixes land here |
| Anything older | No, pull the latest `main` and rebuild |

There are no Trilby packages, images or automatic updates yet. The **Fetch
Updates** window still comes from ZacOS 9 and is built around Debian packages,
so don't count on it to keep Trilby up to date.

## Reporting a vulnerability

**Do not open a public issue for a security problem.**

Report it privately here:

<https://github.com/Morkhelt/Trilby/security/advisories/new>

You can also open the repository's **Security** tab and click **Report a
vulnerability**. Only the maintainer can see the report until an advisory is
published.

Please include:

- the commit you built, from `git rev-parse --short HEAD`;
- your system, such as Fedora 44 or Bazzite, and whether Trilby was running in
  a container;
- the component: the window manager, the Sniffer, a control panel, a script or
  a privileged helper;
- the impact and who could trigger it;
- exact steps to reproduce it, or a small proof of concept;
- whether the problem is already public, and any suggested fix.

Do not include passwords, private keys, personal files, Apple ROMs or Mac OS
installers. If you need to send a sensitive file, ask first.

### Is it Trilby's bug or ZacOS 9's?

Most of this code comes from ZacOS 9, so many problems will affect both.

- **If it also happens in ZacOS 9,** please report it
  [to ZacOS 9 privately](https://github.com/chromasystemprofessional/Zac-OS-9/security/advisories/new)
  as well, so its users get the fix.
- **If it only happens on Fedora, or in something Trilby changed,** report it
  here.
- **If you aren't sure,** report it here and say so.

## What is in scope

- Code that Trilby adds or changes.
- Code inherited from ZacOS 9, as it runs on Fedora.
- Trilby's scripts, including `scripts/run-trilby.sh`.
- Privileged helpers, polkit rules and systemd units, once Trilby installs them.

Examples include a helper that lets someone gain extra privileges, a script
that trusts an unsafe path, a network service that turns on without the user's
knowledge, or `run-trilby.sh` changing files in your real home folder.

## What is out of scope

- Vulnerabilities in Fedora, Bazzite, wlroots, Qt, PipeWire, the kernel,
  Flatpak applications or other upstream projects. Report those upstream, and
  tell us if Trilby's defaults make them worse.
- Problems that require physical access, an already-compromised administrator
  account, or a malicious local user with the same privileges.
- Missing hardening or best practices with no practical impact.
- Social engineering, spam and denial-of-service tests against systems or
  people you do not own or have permission to test.
- Apple ROMs, Mac OS installers, themes or other material the project cannot
  legally distribute.

## What Trilby does not protect you from

- **Running it in a window is not a sandbox.** `run-trilby.sh` gives Trilby its
  own home folder and message bus to keep your settings and Trash separate. It
  does not contain hostile code, and your other drives are still your real
  drives.
- **Limited accounts and Puppy Mode are not security boundaries.** They keep a
  desktop tidy. Do not rely on them to contain hostile code.

## Coordinated disclosure

This is a hobby project run by one person, so response times are best effort.
Please allow time for a fix before you share the details publicly.

When a fix is ready, it will be published with a GitHub security advisory
describing the issue. You will be credited unless you ask to stay anonymous.

## Safe harbour

Good-faith research that follows this policy is welcome. Do not access other
people's data, disrupt services, or test against systems you do not own or have
permission to test. If you are unsure whether something is in scope, ask
privately first.

## Related

- [Trilby's security advisories](https://github.com/Morkhelt/Trilby/security/advisories)
- [ZacOS 9's security advisories](https://github.com/chromasystemprofessional/Zac-OS-9/security/advisories)
- [Security hardening](docs/security.md), from ZacOS 9: sanitizer builds,
  fuzzing and tracked dependency issues
- [Contributing](CONTRIBUTING.md)
