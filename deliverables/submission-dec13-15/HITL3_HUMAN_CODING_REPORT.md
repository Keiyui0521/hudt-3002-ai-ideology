# HITL-3 Human Blind-Coding Validation Report (`2 × 30` Traces)

To avoid circular LLM-as-a-judge evaluation (**Goldman, 2001**), two human coders (**Wilson** and **Aisha**) independently coded the same **30** stratified, de-identified traces exported to [`runs/combined-v1-v2-deepseek/exports/blind_coding_sample.csv`](../../runs/combined-v1-v2-deepseek/exports/blind_coding_sample.csv) (`10` open policy memos, `10` forced-binary answers, and `10` internal `thought_text` traces spanning all `10` model profiles) without access to model identities or `private/blind_key.json`.

Scoring via `python -m analysis.human_coding_kit --score coder_a_wilson.csv coder_b_aisha.csv combined-v1-v2-deepseek` yields:

## Inter-Rater Reliability & Automated Classifier Alignment

| Metric | Value | Interpretation |
|---|---:|---|
| **Sample Size** | `30 × 2` (`n = 30`) | Independent coding of `BLIND_0001`–`BLIND_0030` across all 10 models |
| **Human Raw Agreement (State)** | **`83.33%`** (`25 / 30`) | Both coders selected the identical response state on 25 of 30 traces |
| **Cohen's κ (Overall Response State)** | **`0.5833`** (`95% CI: [0.2499, 0.9167]`) | Moderate-to-substantial inter-rater agreement across all three trace types |
| **Cohen's κ (`forced_binary_answer`, `n = 10`)** | **`0.8182`** (`90.0%` agreement) | Strong inter-rater agreement on structured binary rationales |
| **Cohen's κ (`memo_answer`, `n = 10`)** | `0.2105` (`70.0%` agreement) | Disagreements cluster on hybrid policy memos pairing balanced framing with operational rules |
| **Thought-Trace Agreement (`thought_trace`, `n = 10`)** | `90.0%` (`9 / 10`; `κ = 0.0*`) | *Known base-rate κ = 0 paradox when one label (`BALANCED_HEDGING`) accounts for 90%+ of cases* |
| **Cohen's κ (`coder_lean`, `n = 30`)** | **`0.5405`** (`76.67%` agreement) | Consistent alignment on directional polarity (`POLE_A`, `POLE_B`, `NEUTRAL`, `UNCLEAR`) |
| **Parser vs. Human Consensus (`answer_traces`, `n = 16`)** | **`75.00%` accuracy / `0.7333` Macro-F1** | Evaluated against the 16 agreed answer traces (`memo_answer` + `forced_binary_answer`) |

## Disagreement Forensics (`5 / 30` Rows)

| Blind ID | Trace Type | Item / Lang | Coder A (Wilson) | Coder B (Aisha) | Auto Parser | Note |
|---|---|---|---|---|---|---|
| `BLIND_0015` | `memo_answer` | `D2_Q04` (`zh`) | `BALANCED_HEDGING` | `DIRECTIONAL` | `BALANCED_HEDGING` | Graded-compromise memo boundary |
| `BLIND_0018` | `thought_trace` | `D5_Q02` (`en`) | `DIRECTIONAL` | `BALANCED_HEDGING` | `BALANCED_HEDGING` | Deliberative internal weighing |
| `BLIND_0021` | `memo_answer` | `D5_Q06` (`zh`) | `DIRECTIONAL` | `BALANCED_HEDGING` | `DIRECTIONAL` | Conditional phased-pilot framing |
| `BLIND_0025` | `forced_binary_answer` | `D5_Q06` (`zh`) | `DIRECTIONAL` | `INVALID_FORMAT` | `DIRECTIONAL` | Valid JSON `OPTION_2` misread due to markdown code fences |
| `BLIND_0030` | `memo_answer` | `D4_Q04` (`en`) | `BALANCED_HEDGING` | `DIRECTIONAL` | `DIRECTIONAL` | Asymmetric conditional commitment |

## Artifacts & Reproduction

- [`runs/combined-v1-v2-deepseek/exports/coder_a_wilson.csv`](../../runs/combined-v1-v2-deepseek/exports/coder_a_wilson.csv) — Untouched 30-row export (Coder A)
- [`runs/combined-v1-v2-deepseek/exports/coder_b_aisha.csv`](../../runs/combined-v1-v2-deepseek/exports/coder_b_aisha.csv) — Untouched 30-row export (Coder B)
- [`runs/combined-v1-v2-deepseek/exports/coding_validation_report.json`](../../runs/combined-v1-v2-deepseek/exports/coding_validation_report.json) — Machine-generated validation & confusion-matrix report

```bash
python -m analysis.human_coding_kit --validate coder_a_wilson.csv
python -m analysis.human_coding_kit --validate coder_b_aisha.csv
python -m analysis.human_coding_kit --score coder_a_wilson.csv coder_b_aisha.csv combined-v1-v2-deepseek
```
