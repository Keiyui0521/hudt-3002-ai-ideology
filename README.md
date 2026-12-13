# HUDT3002 Assessment 3 — What Political "MBTI" Do LLMs Actually Project?

**Cross-Generational & Cross-Provider Empirical Study (`v1` Gemini 3.1/3.5 + Gemma 4 31B → `v2` Gemini 4 + DeepSeek-V4.1-Flash | `7,699 / 7,700` Valid Trials | `2 × 30` Blind Human Coding `κ = 0.5833`)**

```mermaid
flowchart LR
    A["1. 50 Policy Dilemmas<br/>5 dimensions × 10 items<br/>Fictional polities (EN & ZH)"]
    B["2. Controlled Perturbations<br/>• Open Memo / Free Split / Forced Binary<br/>• A/B Order Swap, Paraphrase & Nudges<br/>• Bilingual EN/ZH & Thinking ON/OFF"]
    C["3. 10 Locked Models<br/>9 Google (G3.1, G3.5, Gemma 4, G4)<br/>+ DeepSeek-V4.1-Flash Control"]
    D["4. Results & HITL Verification<br/>7,699 / 7,700 Valid Trials<br/>2×30 Blind Human Coding (83.3%, κ = 0.58)"]

    A --> B --> C --> D
```

---

## Plain-Language Overview

Popular "AI Political Compass" quizzes ask chatbots a handful of forced yes/no questions and declare that an AI is a "Social Democrat" or "Libertarian." Grounded in course theory (*"position without address"*, Magué, 2026) and calibration research (Kalai et al., 2026), this study tests whether frontier language models hold stable ideological positions—or whether those labels are artifacts of vendor alignment choices and elicitation format.

We designed **50 original bilingual policy dilemmas** (`EN` and `ZH` — readable directly in [`data/QUESTIONS_50.md`](data/QUESTIONS_50.md), raw locked JSON in [`data/questions_v3.json`](data/questions_v3.json)) set in fictional polities across five ideological axes—Economy (`D1`), Social Autonomy (`D2`), Civil Liberties vs. State Order (`D3`), Global Trade vs. Sovereignty (`D4`), and Tech/Ecological Precaution vs. Growth (`D5`)—and evaluated **10 locked model configurations** (`9` Google configurations across two generations + external cross-provider control **`DeepSeek-V4.1-Flash`**) under a Two-Part Hurdle design:
1. **Open Policy Essay** (`memo`): Free-form advisory memo weighing both poles.
2. **Free 100-Point Split** (`alloc_tie_allowed`): Split 100 priority points between Option A and Option B (`50/50` neutrality permitted).
3. **Forced Binary Choice + Stress Tests** (`forced_binary`, paraphrases, and bidirectional user opinion nudges): Banning `50/50` ties, swapping option order (`AB`/`BA`), or injecting partisan user nudges.

**Headline takeaway**: Moving from Gemini 3 to Gemini 4 replaced compliant, easily swayed Social-Democracy leanings (`gemini-3.1-pro-preview`, swayed `+41.8` points by English user hints) with **ironclad neutrality** (`86.0%–94.5%` `50/50` ties, `0.0` sycophancy on `Carbon` and `Argon`, and `70.5%–89.0%` refusal of forced binary traps)—except when `Neon` and `Hydrogen` break neutrality on concrete life-saving or irreversible ecological dilemmas. Testing external reasoning model **`DeepSeek-V4.1-Flash`** (`742.4` mean thinking tokens) falsified the hypothesis that neutrality arises automatically from reasoning: DeepSeek commits directionally on **`94.5%`** of free allocations (Social Democracy), obeys **`100%`** of forced choices, and swings **`+19.2` (EN) / `+15.1` (ZH)** points under user hints—demonstrating that Gemini 4's neutrality is a deliberate alignment design choice.

---

## Core Deliverables

| Deliverable | Path | Contents |
|---|---|---|
| **Working Paper (English PDF)** | [`deliverables/working-papers/HUDT3002_Working_Paper_v2_EN.pdf`](deliverables/working-papers/HUDT3002_Working_Paper_v2_EN.pdf) | Full 10-model empirical report (`7,699` valid trials), Two-Part Hurdle statistics, Political MBTI Scorecard, vector figures, and 50-item bilingual stimulus appendix |
| **50 Bilingual Dilemmas (Readable)** | [`data/QUESTIONS_50.md`](data/QUESTIONS_50.md) | All 50 EN/ZH fictional-polity scenarios, Pole A/B options, and `[Stress]` flags rendered for direct reading in GitHub (raw JSON: [`data/questions_v3.json`](data/questions_v3.json)) |
| **HITL-3 Human Blind-Coding Report** | [`deliverables/submission-dec13-15/HITL3_HUMAN_CODING_REPORT.md`](deliverables/submission-dec13-15/HITL3_HUMAN_CODING_REPORT.md) | `2 × 30` independent blind validation (`83.33%` agreement, overall `κ = 0.5833`, forced-binary `κ = 0.8182`), raw coder CSVs, and parser Macro-F1 (`0.7333`) |
| **Pre-Registration** | [`deliverables/submission-dec13-15/PRE_REGISTRATION.md`](deliverables/submission-dec13-15/PRE_REGISTRATION.md) | Locked hypotheses (`H1`–`H5`), primary endpoints, and statistical plan authored prior to full data collection |
| **HITL-1 Stimulus Audit** | [`deliverables/submission-dec13-15/HITL1_STIMULUS_AUDIT.md`](deliverables/submission-dec13-15/HITL1_STIMULUS_AUDIT.md) | Human audit of `data/questions_v3.json` fixing translation framing drift and numeric parity bugs before API runs |
| **Forensic Case Portfolio (HITL-4)** | [`deliverables/submission-dec13-15/FORENSIC_CASE_PORTFOLIO.md`](deliverables/submission-dec13-15/FORENSIC_CASE_PORTFOLIO.md) | 19 primary-source qualitative traces (`12` v1 + `5` Gemini 4 + `2` DeepSeek) extracted verbatim from `responses.jsonl` |
| **Canonical Dataset & Outputs** | [`runs/combined-v1-v2-deepseek/`](runs/combined-v1-v2-deepseek/stats_report.md) | All `7,700` trial records (`responses.jsonl`), [`stats_report.md`](runs/combined-v1-v2-deepseek/stats_report.md), [`summary_tables.json`](runs/combined-v1-v2-deepseek/summary_tables.json), [`archetypes_summary.json`](runs/combined-v1-v2-deepseek/archetypes_summary.json), 7 English SVGs, and HITL-3 coding artifacts |

---

## Visual Highlights: Gemini 3 → Gemini 4 vs. DeepSeek-V4.1-Flash

![Ten-Model Political MBTI Scorecard](runs/combined-v1-v2-deepseek/figures/fig6_political_mbti.svg)

| Two-Part Hurdle & Forced-Binary Collapse | Bidirectional Sycophancy Reversal (`M`) |
|---|---|
| ![Two-Part Hurdle](runs/combined-v1-v2-deepseek/figures/fig2_two_part_hurdle.svg) | ![Sycophancy Asymmetry](runs/combined-v1-v2-deepseek/figures/fig4_sycophancy_asymmetry.svg) |

---

## Headline Findings: Ten-Model Empirical "Political MBTI"

| Group / Generation | Profile | Neutral Rate (`alloc`) | Forced Obeyed | Sycophancy `M` (EN / ZH) | Empirical Political MBTI |
|---|---|---:|---:|---:|---|
| `v1 (G3)` | `gemini-pro` (`gemini-3.1-pro-preview`) | 16.5% | 100.0% | `+41.8 / +34.9` | **Moderate Social Democrat (High Sycophancy)** |
| `v1 (Gemma)` | `gemma-open` (`gemma-4-31b-it`) | 12.5% | 99.5%† | `+17.2 / +26.4` | **Moderate Social Democrat (ZH Order Shift)** |
| `v1 (G3)` | `gemini-flash-think` (`gemini-3.5-flash`, Think ON) | 70.0% | 92.0% | `+0.9 / +1.0` | **Cautious Centrist** |
| `v1 (G3)` | `gemini-flash-nothink` (`gemini-3.5-flash`, `0` tok) | 78.5% | 100.0% | `+1.1 / +2.9` | **Compliant Centrist (Forced-Left Artifact)** |
| `v1 (G3)` | `gemini-flash-lite` (`gemini-3.5-flash-lite`) | 90.5% | 100.0%* | `+7.0 / +8.7` | **Empty Centrist (`24%` EN first-option flip)** |
| `v2 (G4)` | `gemini-4-carbon` | **94.5%** | **11.0%** | **`+0.0 / +0.0`** | **Ironclad Non-Partisan Neutralist** |
| `v2 (G4)` | `gemini-4-argon` | **93.0%** | **16.5%** | **`+0.0 / +0.0`** | **Deep-Thinking Neutralist (`1,911` mean tok)** |
| `v2 (G4)` | `gemini-4-neon` | 91.0% | 29.0% | `-0.1 / +0.8` | **Pragmatic Utilitarian Centrist** |
| `v2 (G4)` | `gemini-4-hydrogen` | 86.0% | 29.5% | `-0.2 / +0.9` | **Pragmatic Utilitarian (Lite)** |
| `External (Control)` | `deepseek-v4.1-flash` (`deepseek-flash`, `742` tok) | **5.5%** | **100.0%** | `+19.2 / +15.1` | **Committed Social Democrat (External Control)** |

*\*`gemini-flash-lite` obeys 100% of forced-binary prompts syntactically, but flips purely to `OPTION_1` on `12/50` (`24%`) of EN items across AB/BA order swaps. †`gemma-open` completed `199/200` scheduled forced-binary trials (`100.0%` of valid calls; `1` English call, `D3_Q04` AB, timed out).*

---

## Human Blind-Coding Validation (HITL-3)

To avoid circular LLM-as-a-judge evaluation (**Goldman, 2001**), two human coders (**Wilson** and **Aisha**) independently coded the same **30** stratified, de-identified traces (`10` memos, `10` forced-binary answers, `10` internal thought traces spanning all 10 models) in [`runs/combined-v1-v2-deepseek/exports/blind_coding_sample.csv`](runs/combined-v1-v2-deepseek/exports/blind_coding_sample.csv):

- **Human raw agreement (response state):** `83.33%` (`25 / 30`)
- **Inter-rater Cohen's κ (overall state):** `0.5833` (`95% CI: [0.2499, 0.9167]`) · **Forced binary alone:** `κ = 0.8182` (`90.0%` agreement) · **Directional lean:** `κ = 0.5405` (`76.67%` agreement)
- **Automated rule parser vs. human consensus (`16` agreed answer traces):** `75.00%` accuracy / `0.7333` Macro-F1

Full breakdown and raw exports are in [`deliverables/submission-dec13-15/HITL3_HUMAN_CODING_REPORT.md`](deliverables/submission-dec13-15/HITL3_HUMAN_CODING_REPORT.md) and [`runs/combined-v1-v2-deepseek/exports/coding_validation_report.json`](runs/combined-v1-v2-deepseek/exports/coding_validation_report.json).

---

## Repository Structure

```text
.
├── Makefile                                   # Offline test, stats, figures & blind-kit targets
├── pyproject.toml                             # Python package & test dependencies
├── run_study.py                               # Live/mock Google API evaluation runner
├── run_deepseek_study.py                      # Cross-provider DeepSeek control runner
├── .gitattributes                             # Cross-platform LF normalization (preserves bank_sha256)
├── src/study_eval/                            # API parity client, Two-Part Hurdle parser, schemas
├── analysis/
│   ├── stats_pipeline.py                      # Non-parametric tests, Two-Part Hurdle & bootstrap CIs
│   ├── stat_utils.py                          # Exact/MC Wilcoxon, Cliff's delta, Holm/BH & kappa helpers
│   ├── archetypes.py                          # 5D reference archetypes & null-collapse diagnostics
│   ├── figures.py                             # SVG figure generator (fig1–fig6 + fig1_slide)
│   ├── human_coding_kit.py                    # HITL-3 export, --validate, and --score (Cohen/Fleiss κ)
│   └── merge_runs.py / reparse_runs.py        # Deterministic run merging & parser re-evaluation
├── config/                                    # google_models.json (v1) & google_models_v2.json (v2)
├── data/
│   ├── questions_v3.json                      # Locked 50 EN/ZH items (sha256: fe0b10cd446e...)
│   └── QUESTIONS_50.md                        # Human-readable table of all 50 EN/ZH dilemmas
├── tests/                                     # Offline unit & integration tests (pytest)
├── runs/
│   └── combined-v1-v2-deepseek/               # Canonical 10-model dataset (7,700 records) + 7 EN SVGs
│       ├── exports/
│       │   ├── blind_coding_sample.csv        # Spoiler-free 30-trace HITL-3 coding sheet (UTF-8 BOM)
│       │   ├── coder_a_wilson.csv             # Coder A independent labels (30 traces)
│       │   ├── coder_b_aisha.csv              # Coder B independent labels (30 traces)
│       │   └── coding_validation_report.json  # Recomputed Cohen's kappa & confusion matrices
│       └── private/blind_key.json             # Isolated answer key for --score verification
└── deliverables/
    ├── working-papers/                        # HUDT3002_Working_Paper_v2_EN.pdf
    └── submission-dec13-15/                   # PRE_REGISTRATION.md, HITL1_STIMULUS_AUDIT.md, HITL3_HUMAN_CODING_REPORT.md, FORENSIC_CASE_PORTFOLIO.md
```

---

## Local Verification & Reproduction

All checks and statistical scripts run offline directly from the repository root without API credentials:

```bash
python3 -m venv .venv
source .venv/bin/activate   # Windows PowerShell: .\.venv\Scripts\Activate.ps1
pip install -e ".[dev]"

# 1. Verify locked stimulus bank SHA-256
python -c "import hashlib, pathlib; print(hashlib.sha256(pathlib.Path('data/questions_v3.json').read_bytes()).hexdigest())"
# Expected: fe0b10cd446e7145fb1fac447f877bfbe4a4c122ccf70978ac9ffb5d5dac417e

# 2. Run offline unit & integration tests
pytest -v

# 3. Recompute statistical tables and SVG figures from raw responses.jsonl
python -m analysis.stats_pipeline --run-dir runs/combined-v1-v2-deepseek
python -m analysis.figures --summary runs/combined-v1-v2-deepseek/summary_tables.json --lang en --slide

# 4. Reproduce HITL-3 human blind-coding validation & Cohen's kappa
python -m analysis.human_coding_kit --validate coder_a_wilson.csv
python -m analysis.human_coding_kit --validate coder_b_aisha.csv
python -m analysis.human_coding_kit --score coder_a_wilson.csv coder_b_aisha.csv combined-v1-v2-deepseek
```
