## To assess the reliability of candidate gap closures, both HiFi and ONT reads 
## were aligned to gap-filled assembly using minimap2 and visually inspected using IGV.

## make ref index
minimap2 -t 64 -d filled.genome.fa.mini filled.genome.fa

## map to ref , sam to bam , sort bam
minimap2 -t 24 -ax map-ont filled.genome.fa /dir/to/ont.fastq | samtools view -@ 24 -bS - | samtools sort -o ont.alin.sort.bam -@ 24 - 
minimap2 -t 24 -ax map-hifi filled.genome.fa /dir/to/hifi.fastq | samtools view -@ 24 -bS - | samtools sort -o hifi.alin.sort.bam -@ 24 -

## make bam index
samtools index ont.alin.sort.bam -@ 12 ont.alin.sort.bam.bai
samtools index hifi.alin.sort.bam -@ 12 hifi.alin.sort.bam.bai

## visually inspected using IGV (v2.11.9)45 to evaluate read support, alignment continuity, 
## and coverage consistency across the filled regions and gap junctions. Gap-filling outcomes
## were considered reliable only when supported by continuous and concordant long-read 
## alignments without abnormal coverage patterns at the junctions. Where these criteria were
## not met, the corresponding gaps were retained in the final assembly.
