#!/bin/sh
# Verifica las reglas del handbook:
#   - cada regla tiene el formato "### PREFIJO-NN · NIVEL" (NIVEL: DEBE, DEBERÍA, PUEDE o RETIRADA);
#   - el prefijo coincide con el «Prefijo de IDs» del encabezado del documento;
#   - las reglas de un .local.md llevan L (PR-L01) y usan el prefijo de su documento hermano;
#   - ningún ID se repite en todo el repo;
#   - el prefijo de ejemplo STK solo aparece en standards/_stack-template/.
set -eu
cd "$(dirname "$0")/.."

find . -name '*.md' -not -path './.git/*' -print | sed 's|^\./||' | sort | perl -e '
  use utf8; binmode STDOUT, ":utf8";
  my (%seen, @errors);
  sub prefix_of {
    my ($file) = @_;
    open my $fh, "<:utf8", $file or return undef;
    while (<$fh>) { return $1 if /^> \*\*Prefijo de IDs:\*\* `([A-Z]+)`/ }
    return undef;
  }
  while (my $file = <STDIN>) {
    chomp $file;
    my $local = $file =~ /\.local\.md$/;
    (my $owner = $file) =~ s/\.local\.md$/.md/;
    my $prefix = prefix_of($owner);
    open my $fh, "<:utf8", $file or die "$file: $!";
    while (my $line = <$fh>) {
      next unless $line =~ /^### ([A-Z]+-L?\d+)\b(.*)$/;
      my ($id, $rest) = ($1, $2);
      push @errors, "$file:$.: $id sin nivel válido (· DEBE, · DEBERÍA, · PUEDE o · RETIRADA)"
        unless $rest =~ /^ · (DEBE|DEBERÍA|PUEDE|RETIRADA)\s*$/;
      my ($p, $l) = $id =~ /^([A-Z]+)-(L?)/;
      push @errors, "$file:$.: $id usa el prefijo de ejemplo STK; cámbialo por el del stack" if $p eq "STK" && $file !~ m{^standards/_stack-template/};
      if (!defined $prefix) { push @errors, "$file:$.: $id en un documento sin «Prefijo de IDs» en el encabezado" }
      elsif ($p ne $prefix) { push @errors, "$file:$.: $id no usa el prefijo del documento ($prefix)" }
      push @errors, "$file:$.: $id es una regla local y debe llevar L ($p-L01)" if $local && !$l;
      push @errors, "$file:$.: $id lleva L pero no está en un .local.md" if !$local && $l;
      if ($seen{$id}) { push @errors, "$file:$.: $id repetido (ya está en $seen{$id})" } else { $seen{$id} = "$file:$." }
    }
  }
  if (@errors) { print "$_\n" for @errors; exit 1 }
  printf "OK: %d reglas, sin IDs repetidos.\n", scalar keys %seen;
'
