#!/bin/sh
# Rewrite Formula/gitkb.rb from a gitkb-releases checksums.txt, or each asset's
# .sha256. update-gitkb.sh [--checksums FILE] [--output PATH] VERSION
set -eu

repo=gitkb/gitkb-releases
platforms="darwin-arm64 darwin-x64 linux-arm64 linux-x64"
extensions="code semantic"
die() { printf '%s\n' "$1" >&2; exit 1; }
usage() { printf '%s\n' "Usage: update-gitkb.sh [--checksums FILE] [--output PATH] VERSION" >&2; exit 2; }

checksums=${GITKB_CHECKSUMS:-}
output=
version=
while [ $# -gt 0 ]; do
  case "$1" in
    --checksums) [ $# -ge 2 ] || usage; checksums=$2; shift 2 ;;
    --output) [ $# -ge 2 ] || usage; output=$2; shift 2 ;;
    -h | --help) usage ;;
    -*) die "unknown option: $1" ;;
    *) [ -z "$version" ] || usage; version=$1; shift ;;
  esac
done
[ -n "$version" ] || usage
version=${version#v}
case "$version" in *[!0-9A-Za-z._-]*) die "bad version: $version" ;; esac

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
[ -n "$output" ] || output=$root/Formula/gitkb.rb
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT INT TERM
sums=$tmp/sums
mkdir -p "$sums"
base="https://github.com/${repo}/releases/download/v${version}"

if [ -n "$checksums" ]; then
  [ -f "$checksums" ] || die "checksums file not found: $checksums"
  cp "$checksums" "$tmp/checksums.txt"
else
  command -v curl >/dev/null 2>&1 || die "curl is required to fetch release checksums"
  if ! curl -fsSL "${base}/checksums.txt" -o "$tmp/checksums.txt"; then
    printf '%s\n' "checksums.txt unavailable for v${version}; reading per-asset .sha256 files" >&2
    : >"$tmp/checksums.txt"
    for platform in $platforms; do
      curl -fsSL "${base}/gitkb-${platform}.tar.gz.sha256" >>"$tmp/checksums.txt" \
        || die "no checksum for gitkb-${platform}.tar.gz in v${version}"
    done
    if curl -fsSL "${base}/gitkb-code-darwin-arm64.tar.gz.sha256" >"$tmp/probe"; then
      cat "$tmp/probe" >>"$tmp/checksums.txt"
      for ext in $extensions; do
        for platform in $platforms; do
          asset="gitkb-${ext}-${platform}.tar.gz"
          [ "$asset" = "gitkb-code-darwin-arm64.tar.gz" ] && continue
          curl -fsSL "${base}/${asset}.sha256" >>"$tmp/checksums.txt" \
            || die "no checksum for ${asset} in v${version}"
        done
      done
    fi
  fi
fi

# checksums.txt is the release's *.sha256 files concatenated: "<sha256>  <name>".
awk -v dir="$sums" '
function die(msg) { print msg > "/dev/stderr"; exit 2 }
{
  sub(/\r$/, "")
  if ($0 ~ /^[[:space:]]*(#|$)/) next
  if (NF < 2) die("checksum line has no name: " $0)
  hash = $1; name = $2; sub(/^\*/, "", name); sub(/^.*\//, "", name)
  if (name !~ /^gitkb-.*\.tar\.gz$/) next
  if (hash !~ /^[0-9a-fA-F]{64}$/) die("bad sha256 for " name)
  hash = tolower(hash); path = dir "/" name
  if ((getline old < path) > 0) {
    close(path)
    if (old != hash) die("conflicting checksum for " name)
    next
  }
  close(path); print hash > path; close(path)
}
' "$tmp/checksums.txt" || die "could not parse checksums"

hash_of() { [ -f "$sums/$1" ] || die "missing checksum for $1"; cat "$sums/$1"; }
has_ext=0
for ext in $extensions; do
  for platform in $platforms; do
    [ -f "$sums/gitkb-${ext}-${platform}.tar.gz" ] && has_ext=1
  done
done
for platform in $platforms; do hash_of "gitkb-${platform}.tar.gz" >/dev/null; done
if [ "$has_ext" = 1 ]; then
  for ext in $extensions; do
    for platform in $platforms; do hash_of "gitkb-${ext}-${platform}.tar.gz" >/dev/null; done
  done
fi

# #{version} keeps a no-extension release identical. A resource block instance_evals, so its URL embeds the release version literally.
emit_url() {
  if [ "$3" = ruby ]; then ver='#{version}'; else ver=$version; fi
  printf '%surl "https://github.com/%s/releases/download/v%s/%s"\n' "$1" "$repo" "$ver" "$2"
  printf '%ssha256 "%s"\n' "$1" "$(hash_of "$2")"
}
emit_arch() {
  printf '    %s do\n' "$1"
  emit_url "      " "gitkb-$2.tar.gz" ruby
  if [ "$has_ext" = 1 ]; then
    for ext in $extensions; do
      printf '\n      resource "%s" do\n' "$ext"
      emit_url "        " "gitkb-${ext}-$2.tar.gz" literal
      printf '      end\n'
    done
  fi
  printf '    end\n'
}
emit_os() {
  printf '  %s do\n' "$1"
  emit_arch on_arm "$2"
  emit_arch on_intel "$3"
  printf '  end\n'
}

{
  printf '%s\n' \
    '# typed: false' \
    '# frozen_string_literal: true' \
    '' \
    'class Gitkb < Formula' \
    '  desc "Git-native knowledge base with AI-powered code intelligence"' \
    '  homepage "https://github.com/gitkb/gitkb-releases"'
  printf '  version "%s"\n  license "MIT"\n\n' "$version"
  emit_os on_macos darwin-arm64 darwin-x64
  printf '\n'
  emit_os on_linux linux-arm64 linux-x64
  printf '\n  def install\n    bin.install "git-kb"\n'
  if [ "$has_ext" = 1 ]; then
    for ext in $extensions; do
      printf '    resource("%s").stage do\n      bin.install "git-kb-%s"\n    end\n' "$ext" "$ext"
    done
  fi
  printf '  end\n\n  test do\n    system "#{bin}/git-kb", "--version"\n'
  if [ "$has_ext" = 1 ]; then
    for ext in $extensions; do
      printf '    system "#{bin}/git-kb-%s", "--version"\n' "$ext"
    done
  fi
  printf '  end\nend\n'
} >"$tmp/gitkb.rb"

mv -f "$tmp/gitkb.rb" "$output"
chmod 644 "$output"
printf 'wrote %s\n' "$output"
