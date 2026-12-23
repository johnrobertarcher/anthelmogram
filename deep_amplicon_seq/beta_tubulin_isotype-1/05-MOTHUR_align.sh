#!/bin/bash
### align retained sequences to reference sequence database [beta_tub_iso-1_sequence_database_JA.fasta] using MOTHUR align.seqs (default Needleman-Wunsch algorithm)
# NOTE: output fasta is an alignment
set -euo pipefail

# activate 'beta_tubulin_isotype-1' conda environment
eval "$(conda shell.bash hook)"
set +u
conda activate beta_tubulin_isotype-1
set -u

# input MOTHUR_filter.sh output
INPUT_DIR="" ### <- */MOTHUR
FASTA="$INPUT_DIR/" ### <- *_stability_filetrim.contigs.good.fasta

# input reference database
REF="" ### <- */reference_databases/beta_tubulin_isotype-1/beta_tub_iso-1_sequence_database_JA.fasta

# output
OUTPUT_DIR="" ### <- */MOTHUR

# setup
mkdir -p "$OUTPUT_DIR"

# MOTHUR align.seqs
mothur "#align.seqs(fasta=$FASTA, reference=$REF, outputdir=$OUTPUT_DIR, processors=8)"

echo "05-MOTHUR_align.sh done"

# output file names: 
# *_stability_filetrim.contigs.good.align
# *_stability_filetrim.contigs.good.align_report
# *_stability_filetrim.contigs.good.flip.accnos