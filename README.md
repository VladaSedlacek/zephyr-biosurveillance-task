# Zephyr metagenomic biosurveillance task

Taxonomic classification, genome coverage, and embedding-based clustering of
SecureBio Zephyr respiratory swab pools (human-removed, vertebrate-virus-filtered
Oxford Nanopore reads).

## Contents
- `zephyr_part2.ipynb` — full analysis notebook (Parts 2 & 3B), with outputs.
- `download_pools.sh` — downloads the 12-pool selection used (optional; the
  notebook also downloads them itself).


## Running
Open `zephyr_part2.ipynb` in **Google Colab** and run top to bottom.
- The viral Kraken2 DB (~700 MB) fits in Colab's free RAM; the full standard DB
  would not, so a viral-only DB is used (appropriate, since reads are already
  virus-filtered upstream).
- `condacolab` restarts the kernel once after the install cell — expected; just
  continue with the next cell. The install cell clears a stale `python=3.12`
  pin condacolab leaves behind, which otherwise blocks the bioconda install.

## Pipeline
- **Classification:** Kraken2 vs the prebuilt `k2_viral` DB → per-pool taxon
  read counts. Reported at **genus level** (LCA on divergent long reads often
  can't resolve species; raw labels also reflect current ICTV renaming).
- **Coverage:** `minimap2 -ax map-ont` → RefSeq genome → `samtools depth` →
  breadth (% ≥1×) and mean depth.
- **Part 3B clustering:** normalized 4-mer composition vectors (alignment-free,
  no model download, ONT-noise-robust) → HDBSCAN → compared to Kraken2 labels
  via Adjusted Rand / AMI.

## Deliberate choices & known limits
- **No Bracken:** its abundance model assumes short fixed-length reads and is
  ill-posed for ONT long reads; read counts + genome breadth are the honest
  confidence signal.
- **Viral-only DB:** cannot flag host/bacterial contamination by design — stated,
  not hidden.
- Single-reference coverage understates serotype-diverse taxa (rhinovirus/EV).
- One pool (`251205`) excluded for failed gzip integrity on repeated download.
- AI use: Claude was used for coding, debugging, and feedback, with answers
  checked where possible.
