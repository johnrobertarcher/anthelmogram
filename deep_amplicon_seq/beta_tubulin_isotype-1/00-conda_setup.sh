#!/bin/bash
### create 'beta_tubulin_isotype-1' conda environment and install required packages
set -eo pipefail

# name environment
ENV_NAME="beta_tubulin_isotype-1"

# initialise conda
eval "$(conda shell.bash hook)"

# create environment and install packages needed for 'beta_tubulin_isotype-1' pipeline
conda create --yes \
    --name "$ENV_NAME" \
    python=3.11 \
    mothur \
    blast \
    pear \
    fastp \
    bwa \
    samtools \
    picard \
    vardict \
    snpeff \
    bcftools \
    --override-channels \
    --channel conda-forge \
    --channel bioconda \
    --strict-channel-priority

# activate 'beta_tubulin_isotype-1' environment
conda activate "$ENV_NAME"

# verify installation
echo "checking installed packages:"
conda list

echo "environment '$ENV_NAME' created and activated"
echo "beta_tubulin_isotype-1_environment.sh done"