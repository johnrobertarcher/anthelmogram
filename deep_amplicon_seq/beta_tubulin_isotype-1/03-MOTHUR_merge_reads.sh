#!/bin/bash
### merge cutadapt'ed paired-end reads using MOTHUR make.contigs
set -euo pipefail

# activate 'beta_tubulin_isotype-1' conda environment
eval "$(conda shell.bash hook)"
conda activate beta_tubulin_isotype-1

# input illumina run-specific stability file
FILELIST="" ### <- generate_stability_file.sh output path: */AHG_illumina_*_stability_file.txt

# output
OUT_DIR="" ### <- */AHG_illumina_*_merged_reads

# setup
mkdir -p "$OUT_DIR"
cd "$OUT_DIR"
THREADS=8

# MOTHUR make.contigs
mothur "#make.contigs(file=$FILELIST, outputdir=$OUT_DIR, processors=$THREADS)"

echo "MOTHUR_merge_reads.sh done"

# output file names: 
# */AHG_illumina_*_stability_filetrim.contigs.fasta
# */AHG_illumina_*_stability_filescrap.contigs.fasta
# */AHG_illumina_*_stability_filecontigs_report
# */AHG_illumina_*_stability_filecontigs.count_table