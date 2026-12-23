#!/bin/bash
### use PICKARD TOOLS to add header and sample information back to BAM files (lost during BAM processing) and re-index
set -euo pipefail

# activate 'beta_tubulin_isotype-1' conda environment
eval "$(conda shell.bash hook)"
set +u
conda activate beta_tubulin_isotype-1
set -u

# input BWA alignments
BAM_DIR="" ### <- */BWA

# output
OUT_DIR="" ### <- */PICKARD

# setup
mkdir -p "$OUT_DIR"

# loop over all BAM files
for bam in "$BAM_DIR"/*.sorted.bam
do
    base=$(basename "$bam" .sorted.bam)

    echo "processing $base"

    # pickard AddOrReplaceReadGroups
    picard AddOrReplaceReadGroups \
        I="$bam" \
        O="${OUT_DIR}/${base}.RG.bam" \
        RGID="$base" \
        RGLB="beta_tub_amplicon" \
        RGPL="ILLUMINA" \
        RGPU="run1" \
        RGSM="$base"

    # samtools index to re-index BAM files
    samtools index "${OUT_DIR}/${base}.RG.bam"

done

echo "14-PICKARD.sh done"