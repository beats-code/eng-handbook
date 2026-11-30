#!/bin/sh
# Verifica las reglas del handbook:
#   - cada regla tiene el formato "### PREFIJO-NN · NIVEL" (NIVEL: DEBE, DEBERÍA, PUEDE o DEPRECATED);
#   - cada regla vigente trae "Por qué:", un ejemplo ✅ y uno ❌ (o un {{FILL}} que los pida);
#   - el prefijo coincide con el «Prefijo de IDs» del encabezado del documento;
#   - las reglas de un .local.md llevan L (PR-L01) y usan el prefijo de su documento hermano;
#   - ningún ID se repite en todo el repo;
#   - el prefijo de ejemplo STK solo aparece en standards/_stack-template/;
#   - todo ID citado en el texto existe (salvo los de ejemplo: con L o con prefijo STK).
set -eu
cd "$(dirname "$0")/.."

find . -name '*.md' -not -path './.git/*' -print | sed 's|^\./||' | sort | perl -e '
  use utf8; binmode STDOUT, ":utf8";
  my (%seen, %prefixes, @errors, @cites, @blocks);
  sub prefix_of {
    my ($file) = @_;
    open my $fh, "<:utf8", $file or return undef;
    while (<$fh>) { return $1 if /^> \*\*Prefijo de IDs:\*\* `([A-Z]+)`/ }
    return undef;
  }
  sub close_block {
    my $b = pop @blocks or return;
    return if $b->{level} eq "DEPRECATED" || $b->{text} =~ /\{\{FILL /;
    my @missing = grep { index($b->{text}, $_) < 0 } ("Por qué:", "✅", "❌");
    push @errors, "$b->{where}: $b->{id} no tiene " . join(", ", @missing) if @missing;
  }
  while (my $file = <STDIN>) {
    chomp $file;
    my $local = $file =~ /\.local\.md$/;
    (my $owner = $file) =~ s/\.local\.md$/.md/;
    my $prefix = prefix_of($owner);
    $prefixes{$prefix} = 1 if defined $prefix;
    open my $fh, "<:utf8", $file or die "$file: $!";
    my $fence = 0;
    while (my $line = <$fh>) {
      if ($line =~ /^\s*```/) { $fence = !$fence }
      if ($fence || $line =~ /^\s*```/) { $blocks[-1]{text} .= $line if @blocks; next }
      if ($line =~ /^#{1,3} /) { close_block() }
      if ($line =~ /^### ([A-Z]+-L?\d+)\b(.*)$/) {
        my ($id, $rest) = ($1, $2);
        my ($level) = $rest =~ /^ · (DEBE|DEBERÍA|PUEDE|DEPRECATED)\s*$/;
        push @errors, "$file:$.: $id sin nivel válido (· DEBE, · DEBERÍA, · PUEDE o · DEPRECATED)" unless $level;
        push @blocks, { id => $id, level => $level // "", where => "$file:$.", text => "" };
        my ($p, $l) = $id =~ /^([A-Z]+)-(L?)/;
        if (!defined $prefix) { push @errors, "$file:$.: $id en un documento sin «Prefijo de IDs» en el encabezado" }
        elsif ($p ne $prefix) { push @errors, "$file:$.: $id no usa el prefijo del documento ($prefix)" }
        push @errors, "$file:$.: $id usa el prefijo de ejemplo STK; cámbialo por el del stack" if $p eq "STK" && $file !~ m{^standards/_stack-template/};
        push @errors, "$file:$.: $id es una regla local y debe llevar L ($p-L01)" if $local && !$l;
        push @errors, "$file:$.: $id lleva L pero no está en un .local.md" if !$local && $l;
        if ($seen{$id}) { push @errors, "$file:$.: $id repetido (ya está en $seen{$id})" } else { $seen{$id} = "$file:$." }
        next;
      }
      $blocks[-1]{text} .= $line if @blocks;
      push @cites, [$1, "$file:$."] while $line =~ /\b([A-Z]{2,4}-\d{2})\b/g;
    }
    close_block();
  }
  for (@cites) {
    my ($id, $where) = @$_;
    my ($p) = $id =~ /^([A-Z]+)-/;
    next if $p eq "STK" || !$prefixes{$p};
    push @errors, "$where: cita $id, que no existe" unless $seen{$id};
  }
  if (@errors) { print "$_\n" for @errors; exit 1 }
  printf "OK: %d reglas, sin IDs repetidos ni citas rotas.\n", scalar keys %seen;
'
