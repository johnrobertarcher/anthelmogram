#!/bin/bash
### format PEAR-ed and fastp-filtered FASTQ headers to match headers in kNN file (i.e., replace colons with underscores)
set -euo pipefail

# input PEAR-ed and fastp-filtered fastq files
INPUT_DIR="" ### <- */PEAR/filtered

# output
OUTPUT_DIR="" ### <- */PEAR/formatted

# setup
mkdir -p "$OUTPUT_DIR"

# loop over fastq files
for fq in "$INPUT_DIR"/*.fastq; do

    out="$OUTPUT_DIR/$(basename "$fq")"

    awk '
    NR % 4 == 1 {

        # remove @
        sub(/^@/, "", $0)

        # keep only first token (remove everything after space)
        split($0, a, " ")
        id = a[1]

        # change colons to underscores
        gsub(":", "_", id)

        # re-add FASTQ header marker
        print "@" id
        next
    }

    { print }

    ' "$fq" > "$out"

done

echo "11-format_fastq.sh done"