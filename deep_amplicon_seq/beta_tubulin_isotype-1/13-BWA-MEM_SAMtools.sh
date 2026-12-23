#!/bin/bash
### align formatted FASTQ files to best-match susceptible reference sequence found in file: [beta_tub_iso-1_consensus_sequences_JA.fasta] using BWA-MEM, convert to BAM and sort/index
# NOTE: species-level calls only; removes genus-level calls
set -euo pipefail

# activate 'beta_tubulin_isotype-1' conda environment
eval "$(conda shell.bash hook)"
set +u
conda activate beta_tubulin_isotype-1
set -u

# input fastq directory (generated during [12-species_fastq.Rmd])
FASTQ_DIR="" ### <- */species_fastq

# input reference database
REF="" ### <- */reference_databases/beta_tubulin_isotype-1/reference_directory/beta_tub_iso-1_consensus_sequences_JA.fasta

# output
OUT_DIR="" ### <- */BWA

# threads
THREADS=8

# setup
mkdir -p "$OUT_DIR"

# create reference index, if not already made
if [ ! -f "${REF}.bwt" ]; then
    bwa index "$REF"
fi

# loop over FASTQ files
for fq in "$FASTQ_DIR"/*.fastq
do
    [[ -e "$fq" ]] || { echo "no FASTQ files found" >&2; break; }
    base=$(basename "$fq" .fastq)

    # skip genus-level
    if [[ "$base" == *"_sp"* ]]; then
        echo "skipping genus-level file: $base"
        continue
    fi

    echo "processing $base"

    # BWA-mem
    bwa mem -t "$THREADS" "$REF" "$fq" | \

        # remove unmapped reads (-F 4); keep headers (-h)
        samtools view -h -F 4 - | \

        # sort and convert to .bam
        samtools sort -@ "$THREADS" -T "${OUT_DIR}/${base}.tmp" -o "${OUT_DIR}/${base}.sorted.bam" -

    # index
    samtools index "${OUT_DIR}/${base}.sorted.bam"

done

echo "13-BWA-MEM_SAMtools.sh done"