#!/bin/bash
### use bcftools mpileup to count reads (all alleles: resistant and susceptible) at codons 28 (167), 59 (198) and 61 (200)
# NOTE: uses curated beta-tubulin-isotype-1 amplicon BED file that defines positions of codons of interest [bcftools_BED_coordinates_JA.bed]
# NOTE: default maximum depth is 250 reads per file; raised here to 1,000,000 so that reads are not capped
# NOTE: -a AD,DP adds allele depth and read depth to the output; base quality filtering still applies
# NOTE: output is written as compressed, indexed VCF using bcftools view (no variant calling)
set -euo pipefail

# activate 'beta_tubulin_isotype-1' conda environment
eval "$(conda shell.bash hook)"
set +u
conda activate beta_tubulin_isotype-1
set -u

# input BAM directory
BAM_DIR="" ### <- */PICKARD

# input reference fasta
REF="" ### <- */reference_sequence_databases/beta_tub_iso-1_consensus_sequences_JA.fasta

# input curated [bcftools_BED_coordinates.bed] file
REGIONS="" ### <- */reference_sequence_databases/bcftools_BED_coordinates_JA.bed

# output
OUT_DIR="" ### <- */BCFtools

# setup
mkdir -p "$OUT_DIR"

# bcftools mpileup. NOTE: -a flag too keep all alleles at all sites... followed by bcftools call
for bam in "$BAM_DIR"/*.bam; do

    sample=$(basename "$bam" .bam)

   bcftools mpileup \
    -f "$REF" \
    -R "$REGIONS" \
    -a AD,DP \
    -d 0 \
    -Ou \
    "$bam" |
    bcftools view \
    -Oz \
    -o "$OUT_DIR/${sample}.vcf.gz"

    # index the VCF
    bcftools index "$OUT_DIR/${sample}.vcf.gz"

done

echo "19-BCFtools.sh done"