#!/bin/bash
### filter and remove MOTHUR-merged reads if < 200 bp and > 450 bp in length, and if there are ambiguous bases in the contig overlapping region
set -euo pipefail

# activate 'beta_tubulin_isotype-1' conda environment
eval "$(conda shell.bash hook)"
set +u
conda activate beta_tubulin_isotype-1
set -u

# input MOTHUR_merge.sh output
INPUT_DIR="" ### <- */MOTHUR
FASTA="$INPUT_DIR/" ### <- *_stability_file.trim.contigs.fasta
COUNT="$INPUT_DIR/" ### <- *_stability_file.contigs.count_table

# output
OUTPUT_DIR="" ### <- */MOTHUR

# setup
mkdir -p "$OUTPUT_DIR"
cd "$OUTPUT_DIR"

# MOTHUR screen.seqs
mothur "#screen.seqs(fasta=$FASTA, count=$COUNT, minlength=200, maxlength=450, maxambig=0)"

echo "04-MOTHUR_filter.sh done"

# output file names:
# *_stability_filetrim.contigs.good.fasta
# *_stability_filetrim.contigs.bad.accnos
# *_stability_filecontigs.good.count_table