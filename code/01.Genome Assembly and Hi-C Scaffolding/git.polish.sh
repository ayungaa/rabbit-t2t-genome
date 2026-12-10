conda activate nextpolish2 
meryl count k=15 output merylDB genome.fasta
meryl print greater-than distinct=0.9998 merylDB > repetitive_k15.txt
winnowmap -t 48 -W repetitive_k15.txt -ax map-pb genome.fasta /dir/to/hifi.fasta.gz | samtools sort -o hifi.map.sort.bam -
samtools index hifi.map.sort.bam
yak count -o k21.yak -k 21 -b 37 <(zcat paired-end_short_reads_1.fq.gz) <(zcat paired-end_short_reads_2.fq.gz)
yak count -o k31.yak -k 31 -b 37 <(zcat paired-end_short_reads_1.fq.gz) <(zcat paired-end_short_reads_2.fq.gz)
nextPolish2 -t 8 hifi.map.sort.bam genome.fasta k21.yak k31.yak > polished.fasta
