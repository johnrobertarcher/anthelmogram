#!/bin/bash
### merge cutadapt'ed paired-end reads using MOTHUR make.contigs
set -euo pipefail

# activate 'beta_tubulin_isotype-1' conda environment
eval "$(conda shell.bash hook)"
set +u
conda activate beta_tubulin_isotype-1
set -u

# input illumina run-specific stability file
FILELIST="" ### <- generate_stability_file.sh output path: */*_stability_file.txt

# output
OUT_DIR="" ### <- */MOTHUR

# setup
mkdir -p "$OUT_DIR"
cd "$OUT_DIR"
THREADS=8

# MOTHUR make.contigs
mothur "#make.contigs(file=$FILELIST, outputdir=$OUT_DIR, processors=$THREADS)"

echo "03-MOTHUR_merge.sh done"

# output file names: 
# */*_stability_file.trim.contigs.fasta
# */*_stability_file.scrap.contigs.fasta
# */*_stability_file.contigs_report
# */*_stability_file.contigs.count_table