#!/usr/bin/perl
# SPDX-FileCopyrightText: Copyright (c) 2021-2026 Yegor Bugayenko
# SPDX-License-Identifier: MIT

use strict;
use warnings;
use Test::More tests => 3;

open(my $file, '<', '.github/workflows/l3build.yml')
  or die "Cannot open l3build workflow\n";
my $workflow = do { local $/; <$file> };
close($file);
like(
  $workflow,
  qr/brew install ghostscript biber\n        if: matrix\.os == 'macos-15'/,
  'macOS cannot rely on TeX Live Biber'
);
my ($step) = $workflow =~ /\n      - if: matrix\.os == 'macos-15'\n        run: \|\n(.*?)(?=\n      - )/s;
like(
  $step // '',
  qr/"\$\(brew --prefix biber\)\/bin\/biber" --version\n          echo "\$\(brew --prefix biber\)\/bin" >> "\$GITHUB_PATH"/,
  'macOS cannot select an unchecked Biber executable'
);
like(
  $workflow,
  qr/zauguin\/install-texlive.*?\n      - if: matrix\.os == 'macos-15'\n.*?\n      - run: l3build ctan/s,
  'macOS cannot select Biber before TeX Live changes PATH'
);
