# A Measurement of HISAT2 Across Variant Count and Graph Coverage

Completed Fall 2026 for Harvard Extension School's BIOT E-104 final project, Joseph Ross

> AI disclaimer: Code written in this repo was developed in cursor with help from claude code.

## Summary

I've compared the performance of HISAT2 (a graph based genome alignment tool) across several levels of known variant expression in reads and index coverage. 

#### Assignment 
For the final project of my intro to bioinformatics course I was assigned a short final project.  Choose and explore any concept or approach covered during the course, then write up a basic report outlining your results.

We barely touched on graph based aligners during class, but I found the topic immediately fascinating.  By incorporating known variants (like common SNPs) into the reference genome, we could reduce the alignment struggles caused by higher evolutionary difference from a given reference. 

#### Process
I explored the only graph based aligner we covered in class, HISAT2.  I used a sample data set and read simulation library provided along with the aligner to create DNA read datasets with known true locations and varying levels of variants from the reference using known SNPs.  This read set was then aligned to the reference genome using HISAT2 with four levels of graph knowledge in the index.  The indexes varied by how many of the known variants were included in the graph.

Sensitivity was measured by counting the number of reads where the first alignment option provided was within 10 bp of the known location.

The results shown below displays how increasing the amount of variants covered in the graph representation given to the aligner can reduce the alignment error as DNA reads become more distant from a reference.

> AI disclosure: Code for this project was developed using modern practices including cursor and claude code.  The writeup work is completely my own.

#### Motivation
Several of the studies I found when researching graph based aligners use a simulated dataset where the full collection of variants is known by the aligner.  This is then compared to an aligner with no knowledge of the variants.  This seems to present a situation not found in reality.  We are often trying to align DNA to a reference that could contain true variants that are not included in the reference graph.  I try to measure (at a very basic level) how partial knowledge of these variants can lift the performance of an alignment algorithm.

## Results
Results show alignment sensitivity increasing as more of the graph was included in the index when variants were simulated.  There is a slight accuracy cost when including unused variants in the graph index so this tradeoff is worth considering when choosing variants to be included in a genome representation.

| Reads | Linear | Half graph | Two-thirds graph | Full graph |
|---|---|---|---|---|
| Reads carrying a SNP, variant probability 1.0 (n = 57,358) | 97.40 | 98.76 | 99.03 | 99.71 |
| All reads, variant probability 1.0 (n = 200,000) | 96.16 | 96.60 | 96.74 | 97.01 |
| All reads, no variants simulated (n = 200,000) | 97.08 | 96.99 | 96.96 | 96.91 |


![Accuracy on all reads by index and read set, and the gain of each graph index over the linear index](figure_variant_load.png)

*(a) Percentage of all reads placed correctly, against the share of reads carrying a variant in each read set. (b) Change from the linear index in percentage points, on the same reads.*

More information and my submitted writeup can be found in the pdf `final_project_JosephRoss.pdf`

#### Limitations

I have done no exploration of the noise floor here or ensuring changes are significant.  Report shows the trends found during a single run.



#### Setup

If planning to rerun the sampler and index creation, you must install HISAT2.  The project expects installation at `./hisat2`.  Follow instructions at https://github.com/daehwankimlab/hisat2  

The following should replicate my setup:
```
git clone https://github.com/DaehwanKimLab/hisat2.git hisat2
git -C hisat2 checkout v2.2.3
git -C hisat2 apply ../patches/hisat2_simulate_reads.chr_filter.patch
make -C hisat2 both

python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

./run_all.sh
git diff scores.txt
```

`run_all.sh` simulates the reads, builds the indexes, runs the 16 alignments and rewrites `scores.txt`.

### Credits 
- **HISAT2** 2.2.3 (commit `0d24432`), GPL-3.0: https://github.com/DaehwanKimLab/hisat2. I used its read simulator, index builder and aligner. It is not included here; the steps above fetch it.
- References mentioned in my report: 
  - Kim D, Paggi JM, Park C, Bennett C, Salzberg SL. Graph-based genome alignment and genotyping with HISAT2 and HISAT-genotype. Nat Biotechnol. 2019;37(8):907-915. doi:10.1038/s41587-019-0201-4. 
  - Grytten I, Rand KD, Nederbragt AJ, Sandve GK. Assessing graph-based read mappers against a baseline approach highlights strengths and weaknesses of current methods. BMC Genomics. 2020;21(1):282. doi:10.1186/s12864-020-6685-y.
- My own code is released under the MIT licence (see `LICENSE`).
