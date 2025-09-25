#!/bin/bash

# Create output directory if it doesn’t exist
mkdir -p multiqc_report

# Run MultiQC on FastQC outputs
multiqc fastqc_reports -o multiqc_report
