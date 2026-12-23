#!/bin/bash
### filter [*_stability_filetrim.contigs.good.align_report] to remove any sequences that do not align to at least 10% of any reference sequence with at least 60% similarity, and generate a new FASTA file containing only retained sequences
set -euo pipefail

# activate 'beta_tubulin_isotype-1' conda environment
eval "$(conda shell.bash hook)"
set +u
conda activate beta_tubulin_isotype-1
set -u

# input MOTHUR_align.sh output
INPUT_DIR="" ### <- */MOTHUR
REPORT="$INPUT_DIR/" ### <- *_stability_filetrim.contigs.good.align_report 

# input MOTHUR_initial_filtering.sh output
FASTA="$INPUT_DIR/" ### <- *_stability_filetrim.contigs.good.fasta

# output
OUTPUT_DIR="" ### <- */MOTHUR
PASSED_IDS="$OUTPUT_DIR/" ### <- *_KEPT_SEQUENCE_IDs.txt
FILTERED_FASTA="$OUTPUT_DIR/" ### <- *_KEPT_SEQUENCES.fasta

# setup
mkdir -p "$OUTPUT_DIR"

# extract passing sequence IDs
awk -F'\t' '
NR==1 {next}
{
    query = $1
    template_len = $4
    align_len = $12
    sim = $16

    if (template_len > 0) {
        cov = align_len / template_len
    } else {
        cov = 0
    }

    if (cov >= 0.10 && sim >= 60) {
        print query
    }
}
' "$REPORT" | sort -u > "$PASSED_IDS"

# MOTHUR get.seqs
mothur "#get.seqs(fasta=$FASTA, accnos=$PASSED_IDS)"
PICKED_FASTA="${FASTA%.fasta}.pick.fasta"

if [[ ! -f "$PICKED_FASTA" ]]; then
    echo "warning: mothur did not produce expected file"
    exit 1
fi

# move
mv "$PICKED_FASTA" "$FILTERED_FASTA"

echo "06-MOTHUR_alignment_filter.sh done"

# output file names:
# *_stability_filetrim.contigs.good.pick.fasta
# *_KEPT_SEQUENCE_IDs.txt
# *_KEPT_SEQUENCES.fasta