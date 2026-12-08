# BioResearch-RAG v2 | Spatial-Omics Evidence Checker

A local research assistant that checks whether evidence supports a claim about the **right study, experiment, measurement unit, and interpretation**. It distinguishes the same physical slice, adjacent slices, shared capture barcodes, and matching coordinates. Those are not interchangeable.

## Download and run

**[Download the runnable source bundle](BioResearch-RAG-v2-GitHub.zip)** (open the file and use Download raw file). Unzip it first. The bundle includes the Python source, browser interface, tests, technical report, and a 22-second demonstration in `reports/scope-demo.mp4`.

With Python 3.10+, run this from the extracted folder, or double-click `start_search.bat` on Windows:

```sh
python -m biorag.scope_app --port 8765
```

Open http://127.0.0.1:8765. The scope checker and keyword search run locally without an API key. See [Chinese quick start](START-HERE.md) and [third-party source notices](THIRD-PARTY-NOTICES.md).

## Examples

| Study | What the evidence establishes | What that does not imply |
| --- | --- | --- |
| SPATCH | RNA and CODEX references are from adjacent slices | Same physical slice or matched individual cells |
| DBiTplus | A same-section assay workflow and two adjacent comparison sections can both be true | That the two comparisons describe the same relationship |
| Cervilla | RNA and antibodies are described as sharing capture barcodes | Proof of the physical origin of the specific released matrices |

The demo bundles 17 attributed evidence excerpts or editorial notes across five sources; no full-text corpus, private data, model weights, or credentials are included. The checker uses 22 manually curated evidence records.

## Verification

```sh
python -m unittest discover -s tests -v
python experiments/evaluate_scope.py
```

The scope-aware checker matched 40/40 authored cases; removing experiment context reduced agreement to 31/40 using the same records. All 9 unit tests passed. These are regression checks of curated facts, not generalization results on new papers. The bundle also describes an exploratory PaperQA2 comparison and its limitations.
