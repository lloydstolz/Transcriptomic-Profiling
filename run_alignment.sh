#!/bin/bash
# run_alignment.sh
# Script for aligning paired-end trimmed FASTQ files using HISAT2 and processing with Samtools

# Paths
TRIMMED_DIR="trimmed"
OUTPUT_DIR="alignments"
REFERENCE="reference/saureus_index"   # Your HISAT2 index prefix

# Create output directory if it doesn't exist
mkdir -p "$OUTPUT_DIR"

# Loop through all trimmed FASTQ files (_1.trimmed.fastq.gz)
for R1 in "$TRIMMED_DIR"/*_1.trimmed.fastq.gz; do
    # Get sample name by removing _1.trimmed.fastq.gz
    SAMPLE=$(basename "$R1" "_1.trimmed.fastq.gz")
    R2="$TRIMMED_DIR/${SAMPLE}_2.trimmed.fastq.gz"

    # Check if the paired file exists
    if [ ! -f "$R2" ]; then
        echo "Paired file missing for $SAMPLE, skipping..."
        continue
    fi

    echo "Aligning sample $SAMPLE..."

    # HISAT2 alignment
    hisat2 -x "$REFERENCE" -1 "$R1" -2 "$R2" -S "$OUTPUT_DIR/${SAMPLE}.sam"
    if [ $? -ne 0 ]; then
        echo "HISAT2 failed for $SAMPLE, skipping..."
        continue
    fi

    # Convert SAM to BAM, sort, and index
    samtools sort -o "$OUTPUT_DIR/${SAMPLE}_sorted.bam" "$OUTPUT_DIR/${SAMPLE}.sam"
    if [ $? -ne 0 ]; then
        echo "Samtools sort failed for $SAMPLE, skipping..."
        continue
    fi

    samtools index "$OUTPUT_DIR/${SAMPLE}_sorted.bam"
    if [ $? -ne 0 ]; then
        echo "Samtools index failed for $SAMPLE, skipping..."
        continue
    fi

    # Optional: remove intermediate SAM to save space
    rm "$OUTPUT_DIR/${SAMPLE}.sam"

    echo "Finished processing $SAMPLE."
done

echo "All alignments complete!"
