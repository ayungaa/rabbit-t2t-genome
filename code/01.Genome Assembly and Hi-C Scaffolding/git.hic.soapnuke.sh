SOAPnuke filter \
	--lowQual 5 --qualRate 0.5 --nRate 0.05 --trim 0,0,0,0 \
	-1 /dir/to/hic_1.fq.gz \
	-2 /dir/to/hic_2.fq.gz \
	-C soapnuke_hic_R1.fq.gz \
	-D soapnuke_hic_R2.fq.gz \
	-o 01.soapnuke/ 
