# Transcriptomic Profiling of *Staphylococcus aureus* During Acute vs Chronic Phases of PJI

## Tools Used
- **fastp** → read trimming and quality filtering  
- **HISAT2** → alignment to reference genome  
- **samtools** → BAM file sorting and indexing  
- **featureCounts** → generation of gene count matrix  
- **R (DESeq2)** → differential expression analysis  

## Workflow Steps
1. **Quality Control & Trimming**  
   Used `fastp` on raw FASTQ files to trim adapters and low-quality reads.  

2. **Alignment**  
   Built HISAT2 index and aligned reads:  
   - Output: `*_sorted.bam` files  

3. **Sorting & Indexing**  
   Sorted BAM files with `samtools`.  

4. **Counting**  
   Used `featureCounts` with GTF annotation to produce `counts.txt`.  

5. **Differential Expression Analysis**  
   - Imported `counts.txt` into R  
   - Created sample metadata (`acute` vs `chronic`)  
   - Ran DESeq2 for normalization and differential expression analysis  

---

📌 **Note**: The dataset used in this analysis was from HackBio RNA-seq challenge.  
