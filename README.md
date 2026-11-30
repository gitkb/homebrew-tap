# gitkb/homebrew-tap

Homebrew formulae for git-kb, atc, and meta.

## Releasing git-kb

When a version is published to `gitkb/gitkb-releases`, regenerate the formula and open a pull request:

```sh
scripts/update-gitkb.sh 1.0.0
```

The script reads that release's `checksums.txt` and rewrites `Formula/gitkb.rb`. From 1.0.0, releases also ship `git-kb-code` and `git-kb-semantic`; those archives are installed beside `git-kb`. Earlier releases install only `git-kb`.
