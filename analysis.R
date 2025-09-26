###############################################################
# Transcriptomic Profiling of Staphylococcus aureus
# Acute vs Chronic Phases of Periprosthetic Joint Infection
# Author: Lloyd Ochieng'
# Date: Sys.Date()
###############################################################

# Load libraries
library(DESeq2)
library(ggplot2)
library(pheatmap)

# 1. Load data -------------------------------------------------
# Replace with your actual file paths
counts <- read.csv("data/counts_matrix.csv", row.names = 1)
sample_info <- read.csv("data/sample_info.csv", row.names = 1)

# Create DESeq2 dataset
dds <- DESeqDataSetFromMatrix(countData = counts,
                              colData = sample_info,
                              design = ~ condition)

# 2. Run DESeq2 ------------------------------------------------
dds <- DESeq(dds)
res <- results(dds)

# Shrink log2 fold changes
res_shrink <- lfcShrink(dds, coef=2, type="apeglm")
resOrdered <- res[order(res$padj),]

# 3. Variance Stabilizing Transformation ----------------------
vsd <- vst(dds, blind = FALSE)

# 4. Heatmap of top DEGs --------------------------------------
N <- 20
top_genes <- head(rownames(resOrdered[!is.na(resOrdered$padj),]), N)
mat <- assay(vsd)[top_genes, , drop=FALSE]
mat_scaled <- t(scale(t(mat)))

pheatmap(mat_scaled, annotation_col=sample_info, 
         show_rownames=TRUE, 
         main=paste("Top", length(top_genes), "DEGs"),
         filename="plots/Heatmap_top_DEGs.png", 
         width=7, height=8)

# 5. Save results ---------------------------------------------
res_shrink_df <- as.data.frame(res_shrink)

# Significant genes padj < 0.05
sig_genes <- subset(res_shrink_df, !is.na(padj) & padj < 0.05)
write.csv(sig_genes, "results/significant_genes_padj0.05.csv", row.names=TRUE)

# Top 200 genes by padj
topN <- head(rownames(resOrdered), 200)
write.table(topN, "results/top200_by_padj.txt",
            row.names=FALSE, col.names=FALSE, quote=FALSE)

###############################################################
# End of Script
###############################################################
