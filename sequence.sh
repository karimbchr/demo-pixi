#!/usr/bin/env bash
set -Eeuo pipefail
trap 'echo "Erreur à la ligne $LINENO"; exit 1' ERR

echo "Create sequence file"

# helper: génère N bases (ACGT) et wrap à 60 colonnes
gen_bases () {
  local n="$1"
  # désactiver pipefail pendant la génération pour ignorer le SIGPIPE de 'tr' quand 'head' s'arrête
  set +o pipefail
  LC_ALL=C tr -dc 'ACGT' < /dev/urandom | head -c "$n" | fold -w 60
  set -o pipefail
}

# seq1 (80 bases)
echo ">seq1" > seq.fasta
gen_bases 80 >> seq.fasta
printf '\n' >> seq.fasta

# seq2 (110 bases)
echo ">seq2" >> seq.fasta
gen_bases 110 >> seq.fasta
printf '\n' >> seq.fasta

# reverse complement avec seqtk
echo "Get reverse complement with seqtk"
seqtk seq -r -l 60 seq.fasta > seq_r.fasta

printf '\nOriginal file:\n'
cat seq.fasta

printf '\nFinal file:\n'
cat seq_r.fasta
