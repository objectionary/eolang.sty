#!/usr/bin/perl
# SPDX-FileCopyrightText: Copyright (c) 2021-2026 Yegor Bugayenko
# SPDX-License-Identifier: MIT

use strict;
use warnings;

open(my $fh, '<', '.github/workflows/l3build.yml') or die "Cannot open workflow\n";
my $yml = do { local $/; <$fh> };
close($fh);
$yml =~ /(biber-MSWIN64\.zip.*?)(?=\n      - run:)/s
  or die "Windows job must install a pinned Biber binary\n";
my $step = $1;
$step =~ /sha256|Get-FileHash/i or die "Pinned Biber must be checked against a checksum\n";
my $install = index($yml, 'biber-MSWIN64.zip');
my $tex = index($yml, 'zauguin/install-texlive');
$install > $tex or die "Pinned Biber must be installed after TeX Live\n";
print "ok\n";
