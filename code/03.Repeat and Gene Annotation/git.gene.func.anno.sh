### Swiss-Prot annotation
diamond makedb --in /dir/to/uniprot_sprot.fasta -d Swissprot
diamond blastp -d /dir/to/Swissprot.dmnd -q dir/to/gene.pep --evalue 1e-5 > swissprot.blastp.outfmt6
### TrEMBL annotation
diamond makedb --in /dir/to/uniprot_trembl.fasta -d Trembl
diamond blastp -d /dir/to/Trembl.dmnd -q /dir/to/gene.pep --evalue 1e-5 > trembl.blastp.outfmt6
### NR annotationi
diamond makedb --in /dir/to/nr -d nr
diamond blastp -d /dir/to/nr.dmnd -q /dir/to/gene.pep --evalue 1e-5 > nr.blastp.outfmt6
### InterPro annotation
/dir/to/interproscan/bin/interproscan.sh -appl CDD,Gene3D,HAMAP,PANTHER,Pfam,SFLD,SMART,SUPERFAMILY -i /dir/to/gene.pep
### eggNOG annotation
python /dir/to/eggnog-mapper-2.1.12/emapper.py -i /dir/to/gene.pep -m diamond -o eggnog -d euk --data_dir /dir/to/eggnog-mapper-2.1.12/data --dmnd_ignore_warnings

