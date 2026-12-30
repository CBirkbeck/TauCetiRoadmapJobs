# Review of TwoStepNilpotentGaloisGroups (pull request #10398 at 51ecab0)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `f9e444c`. Accepted: no finding. The one changed passage, the description of `K^2` in 0.1, was checked by computation for perfect and imperfect `K`, and the new text is true where the text on `main` was false for imperfect `K`; no other passage of the folder depends on the corrected sentence. There is one small correction (the description names a Tau Ceti declaration that the pinned library does not have) and one format note, neither blocking; nothing new is left for a human to decide.

## C01 — The description names a Tau Ceti declaration that the pinned Tau Ceti does not contain

The description says "Tau Ceti proves this as `maximalNilpotentExtension_eq_fixedField_inf_separableClosure`". A reader who looks for it at the pin of this repository finds nothing: no declaration and no file of the pinned Tau Ceti contains `maximalNilpotentExtension`. What the pin has is the abelian analogue, `TauCeti.maximalAbelianExtension_eq_fixedField_inf_separableClosure` in `TauCeti/FieldTheory/Galois/Abelian/Maximal.lean` (for `Ω/K` normal, `K^{ab}` is the fixed field of the closed commutator subgroup intersected with the separable closure). The README itself does not cite the name, so nothing in the roadmap is affected.

The description would be right as: "Tau Ceti proves the abelian analogue as `TauCeti.maximalAbelianExtension_eq_fixedField_inf_separableClosure`", or by saying that the class-two statement is in a version of Tau Ceti later than the pin, if that is the case.

## N01 — `p` is used in 0.1 without being introduced

In the last sentence of the new paragraph of 0.1 (README line 97), "the `p`-power roots of the elements of `K`" uses `p` for the characteristic of `K`, which the section has not named. "When `K` is imperfect, of characteristic `p`, it is smaller: …" would do.

## Previous findings

The previous review, of an earlier pull request of this roadmap, was an acceptance with no finding, no small correction and no format note: nothing to repair.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1: `K^2` is the separable part of the fixed field `F` of `λ_2(G_K)` in `K̄` | any `K`; finite Galois `L/K` | `L ⊆ F` iff `G_K → Gal(L/K)` kills `λ_2` iff `Gal(L/K)` of class ≤ 2; `F ∩ K^sep` is the union of such `L` | true | none |
| 0.1: `Gal(K^2/K) ≅ G_K^2` | `K` perfect; `K = 𝔽_p(t)` | restriction `G_K → Gal(K^2/K)` onto; kernel fixes `F ∩ K^sep`, equals closed `λ_2` (same fixing subgroup as `F`) | true for every `K` | none |
| 0.1: `K` perfect ⟹ `K^2 = F` | `ℚ`, number fields, `𝔽_p` | `K̄ = K^sep`, so `F ∩ K^sep = F` | true | none |
| 0.1: `K` imperfect ⟹ `K^2 ⊊ F` | `K = 𝔽_p(t)`, `a = t` | `t^{1/p}` is the unique root of `X^p − t`, fixed by every automorphism: in `F`; inseparable: not in `K^2` | true | none |
| old text on `main` (fixed field = compositum, every `K`) | `K = 𝔽_p(t)` | `t^{1/p} ∈ F`, in no Galois extension of `K` | false, as the description says | repaired by this change |
| Summary, line 3 (cites `G_K^2` as the group of the compositum; untouched) | number field `K` | `K` perfect: compositum `= F`, group `G_K/λ_2` | agrees with new 0.1 | none |
| 0.2 "for every field `K`, `G_K^2 ≅ ∏ G_K^2(ℓ)`" (untouched, uses 0.1) | imperfect `K` | statement is about the group `G_K/λ_2` only; field `K^2` not used | unaffected | none |
| abelian analogue at the pin | `Ω/K` normal | `maximalAbelianExtension K Ω = fixedField (closure of commutator) ⊓ separableClosure K Ω`; docstring notes the purely inseparable closure | same shape as new 0.1 | none |

- Source locators: the changed passage carries none (it is elementary Galois theory); the seeded sample falls in the change only at 0.1, which was verified by the computations above. The other sampled sections are untouched and unaffected.
- Library declarations opened at the pin: `TauCeti.maximalAbelianExtension_eq_fixedField_inf_separableClosure`, `TauCeti.isAbelianGalois_fixedField_inf_separableClosure`, `TauCeti.fixingSubgroup_maximalAbelianExtension` (`TauCeti/FieldTheory/Galois/Abelian/Maximal.lean`); `Field.absoluteGaloisGroup` (`Mathlib/FieldTheory/AbsoluteGaloisGroup.lean`: the group of `K^al/K`, so the fixed field in question is taken in the algebraic closure, as the new text says). `maximalNilpotentExtension`: 0 occurrences in the pinned Tau Ceti.
- Cross-roadmap citations: the `*Needs:*` line of 0.1 is unchanged and cites no other roadmap, so no citation table is owed.
- Automatic checks and elaboration: every automatic check passed; `depcheck: 166 roadmaps, 1150 edges, 0 problem(s)`; `sections: 0 finding(s) against f9e444c17af5`; `Suggested.lean` (unchanged) elaborates with 14 `sorry` warnings and nothing else.
- Record against the merge base: no layer, heading or Lean declaration removed, renamed or added; the diff is the one paragraph of 0.1. Outside the folder the pull request changes only its own fingerprint-change record.
- Fingerprint change: unit 0.1 is recorded `strengthened`. The conclusion about `K^2` changes (separable part for every `K`, whole fixed field for perfect `K`), so the kind is right.
- Pull request's text: the title and the other sentences of the description agree with the head (the counterexample `t^{1/p}` over `𝔽_p(t)` recomputed); one sentence is C01. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read DecoratedRadoGroups, StableSetsOfPrimes, DecompositionGroupsOfNumberFields (on main); nothing shared: none states the class-two compositum or the fixed field of `λ_2(G_K)`.

Source independence: changed passages only: 1 passage compared with 1 source (KP §1, where the class-two quotient is introduced for number fields only; the sentence on imperfect fields has no counterpart there), none shared; largest share KP, about 36 of 42 locators as the previous review counted; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline targets are Theorems 1.1, 1.2, 1.4 and Corollaries 1.3, 1.5 of Koymans–Pagano (2024), a negative anabelian result beside Neukirch–Uchida and Saïdi–Tamagawa; Shimizu (arXiv:2303.02931, Conj. 7.12, Rem. 7.15) discusses its conjectural pro-`p` extension. Rests on the README's statement of purpose and its sources.

Scope: mainstream mathematics — Koymans–Pagano, Math. Z. 306 (2024), Paper No. 31, carries every headline target; venue verified from the reference list of Shimizu, arXiv:2303.02931v2, the text read as arXiv:2301.10342v1. Field: number theory. No cited author matches the pull request's author; the lowest rung stands on Tau Ceti's Chebotarev theorem and class field theory.

## Filed text

Filed text: none found.

## Not verifiable

- Whether a version of Tau Ceti later than the pin has `maximalNilpotentExtension_eq_fixedField_inf_separableClosure`: only the pinned library was searched (C01).
- The sources were not opened again in this review: the change adds no locator and no source.

## Source issues

- none

## For the human reviewers

- none
