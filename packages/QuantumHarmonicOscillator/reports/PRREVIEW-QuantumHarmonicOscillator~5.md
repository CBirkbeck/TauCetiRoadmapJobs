# Review of QuantumHarmonicOscillator (pull request #3033 at 7c5e877)

**Verdict:** accepted

**Summary.** Accepted: the rewritten step (e) of 4.0 proves the convergence of Hermite expansions in Schwartz space by a direct bound on the remainder, each inequality of which was recomputed and holds, and it no longer uses completeness of Schwartz space; its two new Mathlib inputs exist at the pin and are on the *Needs:* line. There are one small correction (the new scope clause overstates how SegalBargmannSpaceAndCoherentStates uses this roadmap) and two format notes, none blocking. Three facts are left for the human reviewers, as in the previous review.

## C01 — SegalBargmannSpaceAndCoherentStates does not develop the Segal–Bargmann transform from the ladder theorem of this roadmap

The new clause of the scope section says that the transform and coherent states are what "the roadmap SegalBargmannSpaceAndCoherentStates develops from the ladder theorem here" (line 683). A reader takes 1.1–1.2 to be the foundation of that roadmap. At its open head it says otherwise: it builds on SpecialFunctionsAffineHeisenbergGroups (Fock measure, Bargmann kernel, Bargmann isometry), and its supplier contract for this roadmap reads that 1.1 and 1.2 are "used in an Example of Layer 2" (`TauCetiRoadmap/SegalBargmannSpaceAndCoherentStates/README.md`, lines 33–36 and 513–518), while the Conventions here fix the hypothesis of its 3.5.

The clause would be true as, for instance, "and which the roadmap SegalBargmannSpaceAndCoherentStates develops, with the ladder theorem here instantiated on the Fock space as an Example".

## N01 — Three sentences still describe the state of Tau Ceti after the pin

Unchanged from the previous review: the parenthesis after the three statements of 4.0 ("After the pins of this roadmap, Tau Ceti proved the first two … only the third remains", lines 454–458) and the clause "4.0 says which of them Tau Ceti has proved since the pins" (line 653) narrate a moment in time, and `TauCeti.hermiteFunction_sq_le` and the directory named there are not at the pin, so a search of the pinned library finds neither. "(All three proved here.)" would be timeless; the remark is already in the pull request's description.

## N02 — The Mathlib supplier bullet for 4.0 lacks the two inputs the new route adds

The *Needs:* line of 4.0 now lists `WithSeminorms.tendsto_nhds` and `tendsto_tsum_compl_atTop_zero`; the bullet for 4.0 under "From Mathlib" (line 705) still lists only the earlier three names. Adding the two keeps the contract list equal to the *Needs:* line.

## Previous findings

The previous report, of `bcfd53e`, raised no finding; its small correction and format note are accounted for here.

- C01 (step (e) of 4.0 used completeness of Schwartz space) — repaired: "No completeness of Schwartz space is used: the remainder is bounded directly" (lines 477–478), followed by the bound of `p_{k,m}(f − Σ_{n ∈ F} cₙ hₙ)`; the two new inputs are on the *Needs:* line.
- N01 (sentences on Tau Ceti after the pin) — not repaired: "After the pins of this roadmap, Tau Ceti proved the first two, with the same names and statements" (line 454). Written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.0 (e): `Σₙ (1 + n)ʲ cₙ² < ∞` | general `j` | from `|cₙ| ≤ ‖(N+1)ⁱ f‖₂ (n+1)^(−i)` with `i = j + 1`: terms `≤ C (1+n)^(−j−2)`; also Bessel: `Σ (n+1)^(2i) cₙ² ≤ ‖(N+1)ⁱ f‖₂²` | holds | none |
| 4.0 (e): coefficients of `u = f − Σ_{n ∈ F} cₙ hₙ` | `f = h₃`, `F = {3}` and `F = ∅` | orthonormality: `cₙ` off `F`, `0` on `F`; `F = {3}`: `u = 0`; `F = ∅`: `u = h₃` | holds | none |
| 4.0 (e): `∫ hⱼ T u = ∫ (T* hⱼ) u` | `T = x`; `T = d/dx`; `T = x·d/dx` | `T* = x`; `T* = −d/dx`; `T* = −d/dx·x` (reversed, one sign): boundary terms vanish for Schwartz functions | holds | none |
| 4.0 (e): expansion of `T* hⱼ` | `ℓ = 1`, `T = x`; general `ℓ` | `ℓ = 1`: `√(j/2) hⱼ₋₁ + √((j+1)/2) hⱼ₊₁`, 2 terms; general: each factor `≤ √((j+ℓ)/2) ≤ 1+j+ℓ`, so `|a| ≤ (1+j+ℓ)^ℓ`, `2^ℓ` terms, shift `≤ ℓ` | holds | none |
| 4.0 (e): `|∫ hⱼ T u|² ≤ 4^ℓ (1+j+ℓ)^(2ℓ) Σ cᵢ²` | general | Cauchy–Schwarz over `≤ 2^ℓ` terms gives `2^ℓ (1+j+ℓ)^(2ℓ) Σ_terms c²`; each index repeats `≤ 2^ℓ` times: `4^ℓ` | holds | none |
| 4.0 (e): `‖T u‖₂² ≤ (2ℓ+1) 4^ℓ Σ_{i ∉ F} (1+i+2ℓ)^(2ℓ) cᵢ²` | general | Parseval in `j`; `|i − j| ≤ ℓ` gives `≤ 2ℓ+1` values of `j`, `j ≤ i+ℓ`, so `1+j+ℓ ≤ 1+i+2ℓ` | holds | none |
| 4.0 (e): `p_{k,m}(u)² ≤ C_{k,m} Σ_{i ∉ F} (1+i)^(2(k+m+1)) cᵢ²` | `k = m = 0`, `u = h₃` | `v′ = (d/dx) xᵏ (d/dx)ᵐ u`, a word of length `k+m+1`; `1+i+2ℓ ≤ (1+2ℓ)(1+i)`; `u = h₃`: `sup h₃² ≤ 1 + 7 = 8` | holds | none |
| 4.0 (e): the limit along finite sets | Mathlib at the pin | `tendsto_tsum_compl_atTop_zero` (additive form of `tendsto_tprod_compl_atTop_one`, `Topology/Algebra/InfiniteSum/Group.lean` 349); `WithSeminorms.tendsto_nhds` (`Analysis/LocallyConvex/WithSeminorms.lean` 448): convergence iff each seminorm of the difference is eventually `< ε` | holds; gives `HasSum` | N02 |
| `hasSum_hermiteSchwartzMap_expansion` (statement, untouched) | `f = h₃`; `f = 0` | `cₙ = δ_{n3}`, sum `h₃`; zero series | holds; Lean unchanged | none |

The rows for the untouched statements stand as in the previous review, of `bcfd53e`.

- Changed passages reviewed: step (e) of the route of 4.0, the *Needs:* line of 4.0, the "Not treated here" clause of the scope section; `Suggested.lean` is unchanged since `bcfd53e`.
- Source locators checked against the text: 0; the changed passages cite no source (4.0 is proved here). The seeded sample falls in the changed text only at 4.0, whose route was recomputed.
- Library declarations opened at the pin: `tendsto_tsum_compl_atTop_zero`, `WithSeminorms.tendsto_nhds`, `TauCeti.hasSum_hermiteFunctionLp_expansion` (`Hermite/Function/Parseval.lean` 69), all present.
- Cross-roadmap citations resolved: 1 new (SegalBargmannSpaceAndCoherentStates, an open new roadmap that consumes this one; read at its head, see C01). It is named as a consumer, not as a supplier.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (10 theorems). Automatic checks: all passed.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- The pull request's title and description agree with this head; the change of route in 4.0 alters nothing they state.

Overlap check: read SegalBargmannSpaceAndCoherentStates (overview, scope, supplier contract for this roadmap), and FractionalFourierTransform, OrnsteinUhlenbeckSemigroup, QuantumFoundations as in the previous review; the Segal–Bargmann transform and coherent states are owned by SegalBargmannSpaceAndCoherentStates and SpecialFunctionsAffineHeisenbergGroups, not here; the ladder theorem (1.1–1.2) is owned here and cited there; nothing else shared.

Source independence: changed passages only; 2 passages (step (e) of 4.0, the scope clause) compared with 0 sources, since neither has a source counterpart: the remainder bound is the roadmap's own argument; largest share Dixmier, 5 of 12 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 2 is the uniqueness theorem of Dixmier (1958), sharpening Rellich (1946), for the canonical commutation relation; Layers 3–4 are Mehler's formula (DLMF 18.18.28) for the oscillator semigroup and group, tied to the Ornstein–Uhlenbeck semigroup and, in 4.2, to the metaplectic action of rotations. Rests on the README and on Dixmier's text.

## Not verifiable

- Teschl, 2nd ed., Dixmier (1958) and Rellich (1946): not opened this round; the change does not touch the passages that cite them.
- The physlib development named in the scope section was not compared with `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Duplication after the pin: Tau Ceti's main branch proves the first two statements of 4.0 under the same names (`TauCeti/Analysis/SpecialFunctions/Hermite/Function/Schwartz/Seminorm.lean`); the pin does not. There `Schwartz.lean` is a directory, so the import changes with the pin.
- Licence: the README (scope section, "Related formal work") names the physlib library's oscillator development and says nothing is taken from it; the declarations of `Suggested.lean` were not compared with that repository.
- Scope: five of the seven original targets (1.1, 1.2, 3.1, 4.1, 4.2) and 4.0 are marked "Proved here" and carry no refereed locator for the statement itself; the cited sources are Dixmier (Compositio Math., 1958), Teschl (AMS, 2014) and DLMF.
