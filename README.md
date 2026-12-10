# Rabbit near-T2T Genome Assembly (NZW-T2T)

Rabbits are widely used in biomedical research, but existing reference genomes contain gaps. Here, we present a near telomere-to-telomere genome assembly of the New Zealand White rabbit. The NZW-T2T genome was assembled using PacBio HiFi and Oxford Nanopore ultra-long reads, together with Hi-C data for chromosome-level scaffolding. NZW-T2T allows for detailed annotation of the rabbit immunoglobulin loci and major histocompatibility complex region, with improved sequence representation relative to previous assemblies. This repository contains the scripts and workflows used in the study **A Near Telomere-to-Telomere Genome Assembly of the Rabbit Using Haploid Embryonic Stem Cells**.


## Repository structure

```text
code/
├── 00.demo/
├── 01.Genome Assembly and Hi-C Scaffolding/
├── 02.Genome Quality Check/
├── 03.Repeat and Gene Annotation/
├── 04.Collinearity Analysis/
└── 05.IG and MHC/
```

## Usage

Clone this repository:

```bash
git clone https://github.com/ayungaa/rabbit-t2t-genome.git
cd rabbit-t2t-genome
```

Install the required software, modify the input and output paths in the scripts, and run the corresponding analysis commands. Example datasets are provided in `code/00.demo/`.


For detailed software versions, parameters and analysis procedures, please refer to the Methods section of the associated manuscript.

## Citation

If you use the code in this repository, please cite the associated study and the relevant software publications.

## License

This repository is distributed under the [MIT License](LICENSE).
