# Review of NonordinaryCMSpecialValues (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `c72263e`: the `### Dependencies` paragraph of Layer 4 now cites `AutomorphicLFunctionsAndLocalFactors §§AL.1.3.4 and AL.1.3.5` where it had the bare label `AL.1`. These are exactly the two sections that §4.1 needs, so the one small correction of the previous review is repaired. No statement, layer or Lean declaration changes. Accepted, with no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report had no finding (R); its one small correction is accounted for here.

- C01 (previous) — repaired: line 648 now opens `AutomorphicLFunctionsAndLocalFactors §§AL.1.3.4 and AL.1.3.5; AnalyticNumberTheoryPartI §2.3a; …`, the two sections on the `*Needs:*` line of §4.1.

## Verified sound

The diff changes no statement; the rows are for §4.1, the one section of Layer 4 that uses the changed citation.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.1 `W_q(λ) = (−1)^{v_q(f_λ)}` at inert `q` | `q = 3, 7`, `e(q) = 1`; every nontrivial character of `F_{q²}^×` trivial on `F_q^×` | character sum `= q` (3 cases, 7 cases); `λ(q⁻¹) = −q`; `W_q = q⁻²·(−q)·q = −1`; right side `−1` | equal | none |
| §4.1 the same, unramified | `e(q) = 0` | `G = 1`, `N(q)^0 = 1`: `W_q = 1`; right side `(−1)^0 = 1` | equal | none |
| §4.1 `μ_ℓ` of a character with unit values `ζ_ℓ` | `ℓ = 3`; control: values `±1` | `N(ζ_3 − 1) = 3`, degree 2: `v_3 = 1/2 = 1/(ℓ−1)`; control `v_3(−2) = 0` | as stated | none |

The rows of the previous review for untouched statements stand as in the previous review, of `c72263e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 4 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 | yes, `AL.1.3.4 The local Gauss sum` | yes: the Gauss integral for a ramified character of conductor `c`, of absolute value 1, with independence of `ϖ`; used by §4.1 | replaces `AL.1` |
| Layer 4 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.5 | yes, `AL.1.3.5 Explicit local ε-factors` | yes: the unramified, ramified and archimedean formulas; used by §4.1 | replaces `AL.1` |

- Source locators checked against the text: 1, Finis §1, pp.768–769 (FINIS06 lines 61–99): the Gauss sum, both root numbers, the inert sign and `μ_ℓ` agree with §4.1. No section of the seeded sample falls in the changed paragraph.
- Library declarations opened: 0; the folder's `Suggested.lean` is unchanged since the merge base. Cross-roadmap citations resolved: 2 (table above), opened at this head. The supplier's edits since `c72263e` change neither section.
- Needs against Dependencies: the `*Needs:*` lines of §§4.1–4.8 were read; §4.1 alone cites AutomorphicLFunctionsAndLocalFactors, and the paragraph's other entries match §§4.2, 4.4, 4.5 and 4.7.
- Elaboration: `lake env lean` on `TauCetiRoadmap/NonordinaryCMSpecialValues/Suggested.lean` gives only `declaration uses sorry` warnings.
- Automatic checks: all passed at this head, the targeted build included. Rerun: `depcheck: 74 roadmaps, 275 edges, 0 problem(s)`; `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Record and text: 7 layers kept with their ids and titles; `core = true` is set; no change outside the pull request's own folders except its record file; no sentence of the title or description is contradicted by this folder.
- Fingerprints: the repository's check, run by hand against the merge base, gives 0 unclassified and 0 record problems. This folder's 48 sections are recorded `editorial`; its whole diff is six Dependencies paragraphs, so that is right.
- Filed text: none found.

Overlap check: read ModularIwasawaMainConjecturesPartII, InertAnticyclotomicCMMainConjecture, KatoEulerSystems; no object has two owners: the first two cite this roadmap for elliptic units, root numbers and central nonvanishing, and the theta unit is owned by KatoEulerSystems §0.0 and cited here. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 1 passage compared with 0 sources: the changed text is a roadmap's name and two section numbers, with no prose that a source could share. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the roadmap proves the parity dichotomy and almost-all nonvanishing of central Hecke `L`-values in anticyclotomic towers (Rohrlich 1984, Jia 2024), Finis's divisibility theorem (2006) and the unit theorem of Burungale–Kobayashi–Ota (2021), via Kato's reciprocity law for CM characters (Kato 2004); README summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Rohrlich, Invent. Math. 75 (1984); Finis, Ann. of Math. 163 (2006); Burungale–Kobayashi–Ota, Ann. of Math. 194 (2021), venues read on the texts' first pages; Jia read as arXiv:2412.05867v1, Acta Arith. per the README, not verified. No source is the pull request author's.

## Not verifiable

- The automatic fingerprint report could not be made at this head; the hand run recorded above stands in its place.
- Jia's publication in Acta Arithmetica 224 (2026): only the arXiv version was read; the README's locators are to that version.

## Source issues

- none

## For the human reviewers

- none
