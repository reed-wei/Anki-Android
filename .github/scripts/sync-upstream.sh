#!/usr/bin/env bash
set -euo pipefail

upstream=$(git rev-parse --verify "$1^{commit}")
if git merge-base --is-ancestor "$upstream" HEAD; then
  echo 'No new upstream commits to sync.'
  exit 0
fi

git diff --quiet
git diff --cached --quiet
git config user.name 'github-actions[bot]'
git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
if ! git merge --no-ff --no-commit "$upstream"; then
  git rev-parse --verify MERGE_HEAD >/dev/null
fi
git restore --source=HEAD --staged --worktree -- README.md
conflicts=$(git diff --name-only --diff-filter=U)
if [[ -n "$conflicts" ]]; then
  printf 'Unresolved upstream merge conflicts:\n%s\n' "$conflicts" >&2
  git merge --abort
  exit 1
fi

perl - "$upstream" "$(date -u '+%Y-%m-%d %H:%M:%S UTC')" <<'PERL'
use strict;
use warnings;

my ($sha, $now) = @ARGV;
open my $input, '<:raw', 'README.md' or die "Cannot read README.md: $!\n";
my $content = do { local $/; <$input> } // '';
close $input or die "Cannot close README.md: $!\n";
my $short = substr($sha, 0, 11);
my $entry = "**Last upstream sync:** $now ([`$short`](https://github.com/ankidroid/Anki-Android/commit/$sha))";
my $count = ($content =~ s/^(<!-- upstream-sync -->\r?\n)[^\r\n]*(\r?\n)(?=<!-- \/upstream-sync -->\r?$)/$1$entry$2/gm);
die "Expected exactly one upstream-sync record in README.md.\n" unless $count == 1;
open my $output, '>:raw', 'README.md' or die "Cannot write README.md: $!\n";
print {$output} $content or die "Cannot write README.md: $!\n";
close $output or die "Cannot close README.md: $!\n";
PERL

git add -- README.md
git commit -m 'Merge upstream AnkiDroid' \
  -m 'Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>'
