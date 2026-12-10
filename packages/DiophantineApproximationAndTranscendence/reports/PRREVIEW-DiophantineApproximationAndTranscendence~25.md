# Review of DiophantineApproximationAndTranscendence (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `a1addea`: the head merged `main`, which brought `main`'s regenerated `STATUS.md` and `PROGRESS.md` into the folder; the README and `Suggested.lean` are byte for byte those of `a1addea`, and against `main` the folder still differs only by the 32 README lines of §5.8 and its bookkeeping. No statement changed, the build and the dependency check are clean, and the small correction of the previous review is repaired in the description. No finding: accepted, with one format note carried over. Nothing is left for a human to decide.

## N01 — The code spans of two paragraphs of §5.8 still stop halfway

In the Bombieri–André paragraph and the one after it (lines 3842 and 3844) the first formulas are in code spans and later ones are not, for instance `([K_v:ℚ_p]/[K:ℚ])·log(1/R_v)`, `|G_(pk)|_v=1` and `log p/(p−1)`. One style throughout would read better.

## Previous findings

The previous report (of `a1addea`) had no finding; its small correction and its format note, at this head:

- C01 (the conflict of this README with #3027 unstated in the description) — repaired: "In DiophantineApproximationAndTranscendence the change also conflicts with #3027, which adds §§1.3a and 2.5a–2.5c … in three passages that both extend … whichever merges second keeps both additions in each."
- N01 (code spans of §5.8) — not repaired: lines 3842 and 3844 are unchanged; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §3.5 Liouville estimate (W00 (4.14)), which the changed status text cites: log\|D^σF(sy)\| ≥ −c₁(N + ‖σ‖log T₁ + T₀log(S₁+‖σ‖) + T₁S₁) | n=1, d₀=0, d₁=1, x=1; y=log 2 and y=−log 2; F=Σ p_t e^(tz), F=e^(T₁z), σ=0 | y=log 2: D^σF(sy)=Σ p_t t^σ 2^(ts)∈ℤ, so log≥0. y=−log 2: denominator divides 2^(T₁s), log≥−T₁S₁log 2; F=e^(T₁z), s=S₁−1 gives −T₁(S₁−1)log 2 | holds with c₁=1; the T₁S₁ term is attained up to a constant, so it is needed; the status text states the same four terms as the README |

The diff changes no statement; the rows for the other statements stand as in the previous review, of `a1addea`.

- Changed passages: 7 lines added to `PROGRESS.md` and 9 lines replaced in `STATUS.md`, both generated files, identical to those on `main` (the folder's diff against `main` is the README alone, 28 insertions and 4 deletions, as at `a1addea`). Their account of §3.5 (Liouville estimate landed; auxiliary function, extrapolation bound and criterion open) names the three steps the README's §3.5 states, in its order.
- The record: against the merge base no layer or item is removed, retitled or renumbered; one heading (§5.8) added; no Lean declaration removed, added or restated.
- Cross-roadmap citations: no changed passage cites another roadmap, so there is no citation table. #3027 at its head adds §§1.3a, 2.5a, 2.5b and 2.5c to this README and no Layer 5 unit, as the description now says; the eight pull requests with another §5.8 are named in the description with an order rule.
- Files changed outside the folder since `a1addea` (two issue templates, the top-level README, two completed roadmaps' status files) are `main`'s, brought by the merge: the pull request's diff against its merge base touches none of them.
- Seeded sample: no sampled target lies in a changed passage and no source locator changed, so none was re-read; §3.5 is in the table because the changed text cites it.
- Dependency check: `depcheck: 33 roadmaps, 151 edges, 0 problem(s)`. Automatic checks: all pass on the folder.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 46 `sorry` warnings, the output of its `#check` lines and nothing else.
- The three Lean names the citation resolver did not find are as in the previous review: two are this roadmap's own declarations in `Suggested.lean`, the third is in untouched text.

Overlap check: read SubspaceTheorem, HeightsAndUnits and LinearFormsInLogarithms; nothing shared with the changed passages or with §5.8.

Source independence: changed passages only; the diff changes two generated status files and no prose of the roadmap, so 0 passages were compared; largest share of the README's locators E19, 164 of about 440, as in the previous review; contents not compared, since no layer is added, removed or reordered.

Research link: §5.8 is the step from Galochkin's condition to quasi-unipotent monodromy that Calegari, Dimitrov and Tang (2025) use for their Theorem 7.3.3, through Katz (1970); ModularFormsPartII §7.9 consumes it. The summary's headlines are Roth, Schmidt's Subspace theorem, Evertse–Schlickewei–Schmidt (2002), Baker and Siegel–Shidlovskii. Rests on the README and on CDT's proof.

## Not verifiable

- The two Liouville declarations the status files link to (`TauCeti.SchneiderLang.exists_le_log_norm_mDeriv` and its number-field version): the pinned Tau Ceti predates them (its `SchneiderLang` folder holds `Auxiliary.lean` only); the status files report the library at a later commit, and the README does not name them.
- Dwork–Gerotto–Sullivan 1994, Theorem VII.2.1 and pp. 226–227: paywalled, recorded as uncertified; the numbering is known only as CDT quotes it, which is what the README says.
- CDT's journal page 691: the copy read is the arXiv version; the journal pagination was not checked.

Automatic checks set aside as false positives: a rerun of the checks reports the files changed in the other roadmap folders of this pull request as changes outside the folder; they are the pull request's own folders, each with its own review.

## Source issues

- none

## For the human reviewers

- none
