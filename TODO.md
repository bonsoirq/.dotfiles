# TODO

## git (packages/git/.gitconfig)

- [ ] Diff/merge/UI: `diff.algorithm=histogram`, `diff.colorMoved=default`, `diff.mnemonicPrefix=true`, `diff.renames=true`, `merge.conflictStyle=zdiff3`, `branch.sort=-committerdate`, `tag.sort=version:refname`, `column.ui=auto`, `help.autocorrect=prompt`, `commit.verbose=true`
- [ ] SSH signing: `gpg.format=ssh`, `user.signingKey=~/.ssh/id_ed25519.pub`, `commit.gpgSign=true`, `tag.gpgSign=true` — add key on GitHub as *Signing key* first
- [ ] Integrity: `transfer.fsckObjects=true`
- [ ] Local overrides: `[include] path = ~/.gitconfig.local` (work identity, machine-specific)
