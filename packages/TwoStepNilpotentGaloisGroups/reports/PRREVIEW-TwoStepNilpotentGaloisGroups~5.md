# Review of TwoStepNilpotentGaloisGroups (pull request #10398 at 15118ab)
**Verdict:** accepted

**Summary.** An incremental re-review of 6 changed lines since `51ecab0`. Accepted: no finding, no small correction and no format note. The change names the characteristic `p` in the last sentence of 0.1, as the previous format note asked, and the sentence is true as it now stands; the description no longer claims that the pinned Tau Ceti has the class-two declaration. Nothing is left for a human to decide.

## Previous findings

The previous report, of `51ecab0`, had no finding (no R-numbered remark). Its two non-blocking remarks:

- C01 — repaired: the description now reads "Tau Ceti proves this as `maximalNilpotentExtension_eq_fixedField_inf_separableClosure` (…, on its current `main`; the commit this repository pins is older)", which no longer contradicts the pin.
- N01 — repaired: 0.1 now reads "When `K` is imperfect, of characteristic `p`, it is smaller: every automorphism of the algebraic closure over `K` fixes the `p`-power roots of the elements of `K`".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1, changed sentence: `K` imperfect of characteristic `p` ⟹ `K^2` strictly smaller than the fixed field `F` of `λ_2(G_K)` | `K = 𝔽_p(t)`, `a = t`; `p = 2` | `X^p − t = (X − t^{1/p})^p`: one root, fixed by every automorphism, so in `F`; inseparable of degree `p`, so not in `K^2` | true | none |
| 0.1: "imperfect, of characteristic `p`" is no extra hypothesis | characteristic 0; `𝔽_p`; `𝔽_p(t)` | characteristic 0 and finite fields are perfect; imperfect forces characteristic `p > 0` and some `a ∉ K^p` | consistent | none |
| 0.1: `K` perfect ⟹ `K^2 = F` (sentence before the changed one) | `ℚ`, `𝔽_p` | `K̄ = K^sep`, so `F ∩ K^sep = F` | true, agrees with the changed sentence | none |

The rows for the untouched statements stand as in the previous review, of `51ecab0`.

- Changed passage: one sentence of 0.1 (README lines 96–98); it carries no locator and no source, and the seeded sample falls in the change only at 0.1, checked by the computations above.
- Cross-roadmap citations: the `*Needs:*` line of 0.1 is unchanged and cites no other roadmap, so no citation table is owed.
- Library at the pin: `maximalNilpotentExtension` has 0 occurrences in the pinned Tau Ceti, as the description now says of the pin; the README does not cite the name.
- Automatic checks: all passed. `depcheck: 164 roadmaps, 1135 edges, 0 problem(s)`; `sections: 0 finding(s) against f9e444c17af5 (CYCLE, UNRESOLVED and HELD block)`; `Suggested.lean` (unchanged) elaborates with 14 `sorry` warnings and nothing else.
- Record against the merge base: no layer, heading or Lean declaration removed, renamed or added; outside the folder the pull request changes only its own fingerprint-change record.
- Fingerprint change: unit 0.1 is recorded `strengthened` and read so (`a9626a300636` → `1308023f5eae`); the conclusion about `K^2` changes against the base, so the kind is right.
- Pull request's text: title and description agree with the head (the counterexample `t^{1/p}` over `𝔽_p(t)` recomputed); naming the characteristic changes nothing they describe. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read DecoratedRadoGroups, StableSetsOfPrimes, DecompositionGroupsOfNumberFields (on main); nothing shared.

Source independence: changed passages only: 1 passage compared with 1 source (KP §1, which treats number fields only and has no counterpart of the sentence on imperfect fields), none shared; largest share KP, about 36 of 42 locators as counted earlier; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline targets are Theorems 1.1, 1.2, 1.4 and Corollaries 1.3, 1.5 of Koymans–Pagano (2024), a negative anabelian result beside Neukirch–Uchida and Saïdi–Tamagawa; Shimizu (arXiv:2303.02931, Conj. 7.12, Rem. 7.15) discusses its conjectural pro-`p` extension. Rests on the README's statement of purpose and its sources.

Scope: mainstream mathematics — Koymans–Pagano, Math. Z. 306 (2024), Paper No. 31, carries every headline target; venue verified from the reference list of Shimizu, arXiv:2303.02931v2, the text read as arXiv:2301.10342v1. Field: number theory. No cited author matches the pull request's author; the lowest rung stands on Tau Ceti's Chebotarev theorem and class field theory.

## Filed text

Filed text: none found.

## Not verifiable

- That Tau Ceti's current `main` has `maximalNilpotentExtension_eq_fixedField_inf_separableClosure` in `TauCeti/FieldTheory/Galois/MaximalNilpotent.lean`, as the description says: only the pinned library was read.
- The sources were not opened again: the change adds no locator and no source.

## Source issues

- none

## For the human reviewers

- none
