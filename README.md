# NZW-T2T: Rabbit Genome Assembly and Analysis

This repository contains custom scripts and computational workflows associated with the study **A Near Telomere-to-Telomere Genome Assembly of the Rabbit Using Haploid Embryonic Stem Cells**. The New Zealand White (NZW) rabbit (*Oryctolagus cuniculus*) reference genome, designated NZW-T2T, was assembled from haploid embryonic stem cells using PacBio HiFi and Oxford Nanopore Technologies (ONT) ultra-long reads, together with Hi-C data for chromosome-level scaffolding and assembly validation.

The repository covers genome assembly, assembly quality assessment, repeat and gene annotation, comparative genomics, and characterization of immunoglobulin (IG) and major histocompatibility complex (MHC) regions. Small example datasets are provided for testing individual analysis steps.

## Repository structure

```text
rabbit-t2t-genome/
├── code/
│   ├── 00.demo/
│   ├── 01.Genome Assembly and Hi-C Scaffolding/
│   ├── 02.Genome Quality Check/
│   ├── 03.Repeat and Gene Annotation/
│   ├── 04.Collinearity Analysis/
│   └── 05.IG and MHC/
├── .zenodo.json
├── LICENSE
└── README.md
```

| Directory | Description |
| --- | --- |
| [`00.demo`](code/00.demo/) | Example sequencing reads, chromosome 1 sequences and IG reference sequences. |
| [`01.Genome Assembly and Hi-C Scaffolding`](code/01.Genome%20Assembly%20and%20Hi-C%20Scaffolding/) | De novo assembly, Hi-C processing and scaffolding, contact map visualization, and gap filling. |
| [`02.Genome Quality Check`](code/02.Genome%20Quality%20Check/) | Assembly continuity, completeness, k-mer-based quality assessment, read mapping and depth analysis, and telomere, centromere and rDNA characterization. |
| [`03.Repeat and Gene Annotation`](code/03.Repeat%20and%20Gene%20Annotation/) | Repeat annotation, ab initio, homology-based and RNA-seq-based gene prediction, and integration of gene models. |
| [`04.Collinearity Analysis`](code/04.Collinearity%20Analysis/) | Genome collinearity analysis and identification of regions not represented in previous rabbit genome assemblies. |
| [`05.IG and MHC`](code/05.IG%20and%20MHC/) | IG and MHC gene identification, read depth visualization, and evaluation of immune gene representation in previous assemblies. |

## Getting started

Clone the repository or download the corresponding release:

```bash
git clone https://github.com/ayungaa/rabbit-t2t-genome.git
cd rabbit-t2t-genome
```

The scripts are organized by analysis module and are intended for use in a Linux computing environment. Most shell scripts contain commands and parameter settings used in the study rather than a single automated, end-to-end workflow.

Before running an analysis:

1. Install the required software and databases, and activate the appropriate software environment.
2. Prepare the input sequencing data, genome assemblies and other files required by the selected script.
3. Adjust software paths, input and output paths, sample names, chromosome names, and computational resources as appropriate.
4. Prepare intermediate files and indexes required by downstream steps.
5. Run the commands in the corresponding analysis module in the appropriate order.

Refer to the associated manuscript and the individual scripts for detailed methods and parameter settings. Directory names containing spaces should be quoted when used on the command line.

## Demo data

Example datasets are available in [`code/00.demo/`](code/00.demo/).

| Demo dataset | Files |
| --- | --- |
| Paired-end DNA sequencing reads | `DNA.PairedEnd.reads.demo.R1.fastq`, `DNA.PairedEnd.reads.demo.R2.fastq` |
| PacBio HiFi reads | `hifi.reads.demo.fasta` |
| ONT reads | `nanopore.reads.demo.fasta` |
| Hi-C reads | `HiC.reads.demo.R1.fastq`, `HiC.reads.demo.R2.fastq` |
| RNA-seq reads | `RnaSeq.reads.sampleA.R1.demo.fastq`, `RnaSeq.reads.sampleA.R2.demo.fastq` |
| Chromosome 1 example sequences | `NZW-T2T-demo-chr1.fasta`, `OryCun2.0-demo-chr1.fasta`, `UM_NZW_1.0-demo-chr1.fasta` |
| IG reference sequences | `IGHV.demo.fasta`, `IGHD.demo.fasta`, `IGHJ.demo.fasta`, `IGHC.demo.fasta`, `IGKV.demo.fasta`, `IGKJ.demo.fasta`, `IGKC.demo.fasta`, `IGLV.demo.fasta`, `IGLJ.demo.fasta`, `IGLC.demo.fasta` |

The demo datasets are intended to illustrate input formats and support small-scale tests of applicable commands. They are not the complete sequencing datasets used to generate NZW-T2T and are not sufficient to reproduce the full genome assembly or all study results. Whole-genome inputs and chromosome-specific coordinates in the analysis scripts must be adapted when using the demo data.

For example, a chromosome 1 sequence alignment can be generated using Minimap2, and the corresponding FASTA indexes can be generated using SAMtools:

```bash
cd code/00.demo
minimap2 -x asm5 NZW-T2T-demo-chr1.fasta OryCun2.0-demo-chr1.fasta > demo.align.paf
samtools faidx NZW-T2T-demo-chr1.fasta
samtools faidx OryCun2.0-demo-chr1.fasta
```

This is an illustrative alignment command, not a replacement for the full comparative analysis in the manuscript.

## Analysis workflows

### 1. Genome assembly and Hi-C scaffolding

Directory: [`code/01.Genome Assembly and Hi-C Scaffolding/`](code/01.Genome%20Assembly%20and%20Hi-C%20Scaffolding/).

PacBio HiFi and ONT ultra-long reads were independently assembled using hifiasm in ultra-long-read mode (hifiasm-ul) and Verkko. Hi-C data were used for subsequent scaffolding and assembly validation rather than for contig assembly. The hifiasm-ul assembly (`asm_hia`) was selected as the primary assembly, while the Verkko assembly (`asm_vko`) was used as an auxiliary donor for reference-assisted gap filling (RAGF).

| Script | Description |
| --- | --- |
| `git.hifiasm.sh` | Long-read assembly using hifiasm-ul and extraction of primary contig sequences from the assembly graph. |
| `git.verkko.sh` | Independent long-read assembly using Verkko. |
| `git.hicpro.sh`, `git-config-hicpro.txt` | Hi-C read processing and configuration of HiC-Pro. |
| `git.getreadsFromHicPro.sh` | Extraction of reads corresponding to valid Hi-C interaction pairs. |
| `git.juicer.sh`, `git.3ddna.sh` | Hi-C processing and chromosome-level scaffolding using Juicer and 3D-DNA. |
| `git.showhic.py` | Visualization of a selected region of an assembly Hi-C contact map from a `.hic` file. |
| `git.masurca.sh` | Long-read-supported scaffold gap closing using MaSuRCA. |
| `universal_stitch.py`, `git.stitch.sh` | Reference-assisted gap filling and integration of primary and donor assembly sequences. |

#### Reference-assisted gap filling (RAGF)

The custom `universal_stitch.py` script splits the primary assembly at N gaps, aligns the resulting sequences against the donor assembly using Minimap2, selects alignment anchors, and integrates primary assembly segments with intervening and flanking donor sequences. The companion `git.stitch.sh` script provides the parameter settings used for chromosomes 19 and X.

For example, the chromosome 19 integration command is:

```bash
python universal_stitch.py \
    --donor_seq verkko.chr19.fasta \
    --main_seq hifiasm.chr19.fasta \
    --out Filled-CHR19.fasta \
    --min_aln_len 500000 \
    --min_mapq 60 \
    --trim_edge 10000 \
    --keep_tmp \
    --aln-x asm5 \
    --aln-t 16 \
    --aln-k 27 \
    --aln-secondary no
```

Run this command from the assembly module or provide the full path to `universal_stitch.py`. The donor FASTA should contain a single corresponding chromosome sequence. Use separate working directories for independent runs because the script uses fixed temporary filenames. Integrated sequences should be validated before inclusion in the final assembly.

To display the available parameters:

```bash
python universal_stitch.py --help
```

### 2. Genome quality assessment

Directory: [`code/02.Genome Quality Check/`](code/02.Genome%20Quality%20Check/).

| Script | Description |
| --- | --- |
| `git.contigNX.sh`, `git.contigNx.r` | Calculation and visualization of assembly Nx statistics. |
| `git.compleasm.sh` | Assessment of gene-space completeness using compleasm and the `mammalia_odb10` lineage dataset. |
| `git.kmerBasedCheck.sh` | k-mer-based assessment of assembly quality using Meryl and Merqury, with k = 21. |
| `git.inspector.sh` | Long-read-based assembly evaluation using Inspector. |
| `git.mapReadsTogenome.sh` | Long-read mapping and generation of sorted and indexed BAM files. |
| `git.reads.mapping.depth.sh` | Chromosome-level read depth visualization using SVhawkeye. |
| `git.telo.sh` | Telomere identification using quarTeT TeloExplorer. |
| `git.centro.sh` | Computational centromere inference using Centromics and processing of CENP-A CUT&Tag data. |
| `git.rDNA.sh` | Identification of rDNA-containing regions using BLASTN. |
| `git.telo.centro.pos.plot.r` | Chromosomal visualization of telomeres, centromeres and gaps using RIdeogram. |

The computational centromere predictions provide auxiliary evidence for comparison with the CENP-A CUT&Tag results.

### 3. Repeat and gene annotation

Directory: [`code/03.Repeat and Gene Annotation/`](code/03.Repeat%20and%20Gene%20Annotation/).

| Script | Description |
| --- | --- |
| `git.repeat.sh` | Repeat library construction, repeat masking and tandem repeat identification using RepeatModeler, RepeatMasker and Tandem Repeats Finder (TRF). |
| `git.augustus.sh` | Ab initio gene prediction using AUGUSTUS. |
| `git.homologBasedGeneAnno.sh` | Homology-based gene prediction using GeneWise. |
| `git.rnabased.sh` | RNA-seq alignment and transcript reconstruction using HISAT2 and StringTie, followed by coding sequence prediction using TransDecoder and protein homology searches using DIAMOND against UniProtKB/Swiss-Prot. |
| `git.evm.sh`, `weights.txt` | Integration of gene prediction evidence using EVidenceModeler. |

The evidence weights in `weights.txt` are 10 for transcript evidence, 5 for protein evidence and 1 for ab initio gene predictions.

### 4. Collinearity analysis

Directory: [`code/04.Collinearity Analysis/`](code/04.Collinearity%20Analysis/).

NZW-T2T is compared with four previously available rabbit genome assemblies: OryCun2.0, OryCun3.0, UM_NZW_1.0 and mOryCun1.1.

| Script | Description |
| --- | --- |
| `NGenomeSyn.5genome.sh` | Chromosome-level synteny analysis using NGenomeSyn and Minimap2 for chromosomes 1–21 and X. |
| `ChrX-collonearity.R` | Visualization of chromosome X collinearity using Asynt. |
| `git.statictics.with.previous.assemblies.sh` | Whole-genome alignment using Winnowmap, followed by identification and quantification of regions not represented in the previous assemblies. |

The Asynt script requires a corresponding PAF alignment file (`align.paf`) and FASTA index files for the reference and query assemblies. Run each comparison with its matching PAF file. The chromosome X script contains separate plotting commands for each of the four previous assemblies.

### 5. IG and MHC analysis

Directory: [`code/05.IG and MHC/`](code/05.IG%20and%20MHC/).

| Script | Description |
| --- | --- |
| `git.igh.sh` | Identification of immunoglobulin heavy-chain (IGH) gene segments. |
| `git.igk.sh` | Identification of immunoglobulin kappa light-chain (IGK) gene segments. |
| `git.igl.sh` | Identification of immunoglobulin lambda light-chain (IGL) gene segments. |
| `git.mhc.sh` | Homology-based identification of MHC regions using genBlastA and GeneWise. |
| `git.IG.MHC.reads.depth.sh` | Visualization of PacBio HiFi and ONT read depth across selected immune-related regions. |
| `immune.resolve.statistics.sh` | Comparison of IG and MHC gene representation across previous rabbit genome assemblies. |
| `statistics-step1.py`, `statistics-step2.py`, `statistics-step3.py` | Classification of immune gene representation, processing of evaluation results, and generation of summary tables. |

IG gene searches use BLASTN (v2.15.0+) in the annotation scripts. The comparative evaluation uses BLASTN for IG sequences and Minimap2 for MHC sequences, followed by coverage- and identity-based classification.

## Software requirements

The principal software and packages referenced by the analysis scripts are listed below. Only the tools required for the selected analysis need to be installed.

| Module | Software and dependencies |
| --- | --- |
| Genome assembly and Hi-C scaffolding | hifiasm, Verkko, HiC-Pro, Bowtie2, SeqKit, Juicer, 3D-DNA, Juicebox (manual curation), MaSuRCA, Minimap2, Python, hic-straw, NumPy, Matplotlib |
| Genome quality assessment | compleasm, BUSCO plotting utilities, Inspector, Meryl, Merqury, Minimap2, SAMtools, SVhawkeye, quarTeT, Centromics, Bowtie2, Picard, BEDTools, deepTools, SEACR, BLAST+, R |
| Repeat and gene annotation | RepeatModeler, RepeatMasker, TRF, AUGUSTUS, GeneWise, HISAT2, SAMtools, StringTie, TransDecoder, DIAMOND, EVidenceModeler |
| Collinearity analysis | NGenomeSyn, Minimap2, Winnowmap, paftools.js, SeqKit, BEDTools, Asynt, R and `xlsx` |
| IG and MHC analysis | BLAST+, SeqKit, JCVI, genBlastA, GeneWise, Minimap2, SVhawkeye, Python |

Additional R packages used for quality assessment plots include `ggplot2`, `reshape2` and `RIdeogram`. External databases and reference datasets, including repeat libraries, UniProtKB/Swiss-Prot, the compleasm lineage dataset and homologous sequences, should be prepared where required.

Software versions and parameters are specified in individual scripts where available; consult the associated manuscript for the complete methodological details.

## Reproducibility notes

- Paths such as `/dir/to/`, `/Software/` and local Conda environment names must be adapted to the computing environment.
- Some commands require auxiliary scripts or intermediate files not distributed in this release, including `Nx.py`, `add-len-info.py`, `filter-cover.py`, `filter.py` and `paf2blast6.py`. Obtain or implement the corresponding utilities before running those steps.
- Check input filenames, chromosome identifiers, reference indexes, coordinate ranges and intermediate output names before execution, particularly when adapting commands to different assemblies or demo datasets.
- The shell command files are intended as analysis references. Individual commands may need to be executed separately, with manual curation and intermediate data preparation as described in the manuscript.

## Data availability

The full sequencing datasets, genome assembly and associated annotations are described in the Data Availability section of the associated manuscript. Example datasets included in this repository are available in `code/00.demo/`.

## Citation

If you use the code in this repository, please cite the associated study:

> A Near Telomere-to-Telomere Genome Assembly of the Rabbit Using Haploid Embryonic Stem Cells.

Please also cite the relevant third-party software used in your analysis. When referring to this code release, specify version **v1.0.1**. Repository release metadata are provided in [`.zenodo.json`](.zenodo.json).

## License

The scripts in this repository are distributed under the [MIT License](LICENSE). Third-party software and databases are subject to their respective licenses and terms of use.

## Contact

For questions about the code or analysis workflows, please open an [issue](https://github.com/ayungaa/rabbit-t2t-genome/issues).
