#!/bin/bash
mkdir -p trimmed

for fq1 in fastq/*_1.fastq.gz
do
    fq2=${fq1/_1.fastq.gz/_2.fastq.gz}
    sample=$(basename $fq1 _1.fastq.gz)

    fastp -i $fq1 -I $fq2 \
          -o trimmed/${sample}_1.trimmed.fastq.gz \
          -O trimmed/${sample}_2.trimmed.fastq.gz \
          -h trimmed/${sample}_fastp.html \
          -j trimmed/${sample}_fastp.json
done
