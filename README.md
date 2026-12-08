# BioResearch-RAG v2 | Spatial-Omics Evidence Checker

A localhost research assistant for checking **which study, experiment, measurement unit and interpretation a passage actually supports**. The GitHub demo bundles 17 evidence passages and notes across five sources, not the original full-text search corpus. See [source attribution](THIRD-PARTY-NOTICES.md).

## Run locally

Python 3.10+ (tested with Python 3.12), no credentials required for the checker or keyword search.

~~~sh
python -m biorag.scope_app --port 8765
~~~

Open http://127.0.0.1:8765. On Windows, start_search.bat runs the same command. The search of the demo bundle is at /search. Optional dense and hybrid search require the requirements.txt dependencies and pinned E5 model on first use. Do not expose the localhost server directly on a network.

- [Quick start in Chinese](START-HERE.md)
- [Real browser walkthrough](reports/scope-demo.mp4)
- [Technical report](reports/TECHNICAL_REPORT.md)

## Design

A typed check is (study, experimental_context, dimension, claim). A passage card can contribute only when it matches the study, exact context and dimension. A packet only supports citations present in that packet. An opposing value counts as contradictory **only for mutually exclusive dimensions in the selected context**. Conflicting same-scope records are surfaced. Missing records or nonexclusive mismatches yield “not established”, not a claim about all published literature. This is a curated layer, not a model that extracts facts automatically from every article.

| What “paired” might mean | An example in this release | What we do not infer |
|---|---|---|
| Physically adjacent slices | SPATCH CODEX vs spatial RNA | same-cut or same-cell measurements |
| Same physical slice for two assays | DBiTplus primary workflow | directly measured single-cell transcriptome |
| Same capture barcodes | Cervilla report; editorial note labeled as such | physical provenance of a released count matrix |
| Same aligned space for summary | SPATCH cross-modal bins | matching individual cells |

The records file stores manually curated facts and evidence IDs. The provenance manifest data/papers.json records source attribution and reuse notices. Scope data and new UI code are separate from the v1 corpus and search. scope_data/challenge.tsv defines fixed raw evidence packs and expected outcomes.

## Tests and evaluation

~~~sh
python -m unittest discover -s tests -v
python experiments/evaluate_scope.py
~~~

The 40 authored scope scenarios exercise known facts, contradictory claims, missing scope and distracting passages. The scope-blind ablation uses the same curated records but ignores experiment context. The record and question authors are not independent; the scenario results are a regression check, not a generalization benchmark.

The separate PaperQA2 evidence-pack run disables its online agent/search and gives its upstream Docs.aquery the same raw excerpts. It uses a pinned local Qwen2.5-3B GGUF. The typed checker has hand-labeled source metadata; the PaperQA2 arm does not. See the technical report for protocol and audit. Do not present this as superiority over PaperQA2 as a whole.
