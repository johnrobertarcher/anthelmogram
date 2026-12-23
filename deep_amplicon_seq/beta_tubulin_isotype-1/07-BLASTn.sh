#!/bin/bash
### use generated [*_KEPT_SEQUENCES.fasta] to perform BLASTn
# NOTE: returns top three hits only (for future kNN = 3)
set -euo pipefail

# activate 'beta_tubulin_isotype-1' conda environment
eval "$(conda shell.bash hook)"
set +u
conda activate beta_tubulin_isotype-1
set -u

# input query fasta
INPUT_DIR="" ### <- */MOTHUR
QUERY_FASTA="$INPUT_DIR/" ### <- *_KEPT_SEQUENCES.fasta

# input reference databse fasta
REF_FASTA="" ### <- */reference_databases/beta_tub_iso-1_sequence_database_JA.fasta"

# input BLASTn database generated here
DB="" ### <- */reference_sequence_databases/beta_tub_iso-1_BLASTn_database

# output
BLAST_OUT="" ### <- */BLAST_kNN/*_BLASTn_output.tsv

# setup
mkdir -p "$(dirname "$BLAST_OUT")"

# build BLASTn database from reference FASTA if does not already exist
if [[ ! -f "${DB}.nhr" ]]; then

    makeblastdb \
        -in "$REF_FASTA" \
        -dbtype nucl \
        -out "$DB" \
        -title "beta_tubulin_database"

    echo "BLASTn database created: $DB"

else

    echo "BLASTn database already exists: $DB"

fi

# BLASTn. NOTE: top three hits returned only (for future kNN = 3)
echo "BLASTn in progress"
blastn \
    -query "$QUERY_FASTA" \
    -db "$DB" \
    -task megablast \
    -outfmt "6 qseqid sseqid pident length bitscore" \
    -max_target_seqs 3 \
    -max_hsps 1 \
    -num_threads 8 \
    -out "$BLAST_OUT"

echo "07-BLASTn.sh done"