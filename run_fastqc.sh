#!/bin/bash

# Make output directory
mkdir -p fastqc_reports

# Run FastQC on all fastq.gz files
fastqc fastq/*.fastq.gz -o fastqc_reports
