# Review of CompositeThetaLiftsAndShortForms (pull request #3533 at d21d226)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 29 lines changed since `0773b4c`. Section 6.1 again carries its statements (a) and (b) and the reading on lengths over a discrete valuation ring, now on the zeroth Fitting ideal, and each was recomputed and agrees with the sections it names (OneSidedPrimeSumBoundsAndAdmissibleData §1.1 (h), (i) and its paragraph *In standard terms*, 2.4 (e), 4.8, 4.9); the *Needs:* line of 1.3 is marked as the earlier format note asked. No finding; one small correction (a sentence of the family index that still calls 6.1 a section with no statement of its own) and no format note. The scope and licence questions about [ShortProof] remain for the human reviewers.

## C01 — The family index still describes 6.1 of this roadmap as a section that "states nothing of its own".

A reader who comes to 6.1 from the index expects a list of pointers and finds three statements; the same reader, looking for where 6.1 (a) is stated, is told by the index that it is stated nowhere in 6.1.

In `TauCetiRoadmap/ShortGRH/README.md` (lines 252–257) the sentence on index sections names "CompositeThetaLiftsAndShortForms §6.1" among the sections of which it says "it states nothing of its own and gives no proof". At this head 6.1 (lines 1653–1668 of this roadmap's README) states (a), (b) and the reading on lengths, each with the section that proves it, and only then lists the other comparisons; its own *Origin* says so, and so does the description of the pull request. The smallest change is in the index: take §6.1 of this roadmap out of that parenthesis, or add a clause that some of these sections (this one) restate, under their letters, statements proved in the sections they name.

## Previous findings

- R01 — repaired: 6.1 states "(a) *Elementary divisors.* `z ∈ Fitt₀(M/(M ∩ M′))` exactly when …" and "(b) *The divisibility at each prime.* …", with the reading on lengths, each naming the section that proves it. The repair introduced no new problem in the folder (C01 is its effect on the family index).
- N01 (format note of the previous report) — repaired: the *Needs:* line of 1.3 reads "Mathlib `MvPowerSeries.gaussNorm` (the weighted Gauss norm, for the comparison with the Gauss levels only)".

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| 6.1 (a): over a valuation domain, `M` free with a basis, `z ∈ Fitt₀(M/(M∩M′))` iff a basis `ε′_i` and `α_i` with `∏α_i | z`, `α_iε′_i ∈ M′` | `M = O`, `M′ = wO`; `n = 0`; `z = 0`; `M = 𝒪_ι²`, `M′ = 𝔪⊕𝔪`; `M′ ⊄ M`: `p⁻¹ℤ_p ⊕ pℤ_p` | `Fitt₀ = (w)`: `z ∈ (w)` iff `α = w·unit | z`; `Fitt₀(0) = O`, empty product `1`; all `α_i = 0`; `Fitt₀ = 𝔪`, `diag(z, 1)`-type basis for `v(z) > 0`, none for `z = 1`; `M∩M′ = ℤ_p ⊕ pℤ_p`, ideal `(p)` | holds; agrees with supplier §1.1 (h), (i), *In standard terms* |
| 6.1 (b): in 4.9 (d), `p^l ∈ Fitt₀((𝓜_ι ∩ 𝒮^ram)/S)` iff basis and `α_i ∈ 𝒪_ι` with `Σ v_p(ι(α_i)) ≤ l`, `α_iε′_i ∈ S`; in 4.8 with `𝓜_ι`, `S ∩ 𝓜_ι` | rank 1, `S = p^{1/2}𝒪_ι`, `l = 0, 1`; `α = 0`; `S = 0`; 4.8 with `S ⊄ 𝓜_ι` | `α = p^{1/2}·unit`, `1/2 ≤ 1` true, `≤ 0` false, and `Fitt₀ = (p^{1/2})` contains `p`, not `1`; `v = ∞ > l`, `0 ∤ p^l`; `Fitt₀ = 0 ∌ p^l`, no family; 4.8 writes `𝓜_ι/(𝓜_ι ∩ S)`, as (b) does | holds; `α | p^l` iff `v_p(ι(α)) ≤ l` in `𝒪_ι`; same wording as 4.9 *In standard terms* and 2.4 (e) |
| 6.1, lengths: over a DVR, `M` finitely generated, `z ∈ Fitt₀(M/(M∩M′))` iff `len ≤ v_O(z)` | `ℤ_p`, `M = ℤ_p²`, `M′ = pℤ_p ⊕ ℤ_p`, `z = 1, p, 0`; `M′ = 0`, `M = ℤ_p` | `len = 1`, `Fitt₀ = (p)`: `v(1) = 0 < 1` false, `v(p) = 1` true, `v(0) = ∞` true; `len = ∞`, `Fitt₀ = 0`: only `z = 0` | holds; `len = v_O(Fitt₀)` in supplier §1.1, *In standard terms* |
| 1.3, *Needs:* (the entry on the Gauss norm is used by the comparison sentence only) | the root lemma (b) and (c), (d) | none of (a)–(d) mentions the norm; the sentence "These are the closed balls …" alone does; `MvPowerSeries.gaussNorm` exists at the pin | holds |

The rows of the previous review, of `0773b4c`, for the statements this change does not touch stand as they are there.

- Seeded sample: none of the fifteen sampled sections (1.2, 1.5, 1.11, 2.1, 2.3, 2.11, 3.4, 3.5, 3.7, 4.1, 4.4, 4.5, 5.1, 5.2, 5.3) lies in a changed passage or is cited by one otherwise than through 4.1 (b) in the unchanged bullet on Fitting ideals; not re-read.
- Source locators checked against a text: 0 (the change adds none; it cites only sections of this roadmap and of OneSidedPrimeSumBoundsAndAdmissibleData).
- Library declarations opened at the pin: Mathlib `MvPowerSeries.gaussNorm` (`Mathlib/RingTheory/MvPowerSeries/GaussNorm.lean`).
- Cross-roadmap citations resolved at this head: OneSidedPrimeSumBoundsAndAdmissibleData §1.1 (h), (i), (j) and its paragraph *In standard terms* (the basis form over a valuation domain; `len_O(Q) = v_O(Fitt₀(Q))` over a discrete valuation ring); within the roadmap 2.4 (e), 4.8, 4.9 (d) and its paragraph *In standard terms*, 1.8, 1.14.
- The record: against the merge base `c5393aa`, 6.1 keeps its number, its letters (a), (b) with their subjects and the reading on lengths; its proof of the freeness stands in 2.4 (e) (*Proof route*) and the remark on what the bound does not record in the supplier's §1.1. No layer added, removed or reordered; no Lean declaration changed.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 45 roadmaps, 192 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file is unchanged since `0773b4c` (single `import Mathlib`, no declaration, no `sorry`, no `set_option`; the headlines named in the docstring as not statable).
- Changes outside the folder since `0773b4c`: two sibling folders of the family (AdelicUnitaryGroupsAndAlgebraicModularForms, CongruencesOfTwistedThetaLifts), the pull request's own; nothing outside `TauCetiRoadmap/ShortGRH/`. Title and description, read in full: the paragraph on this roadmap ("keeps its statements (a) … and (b) … and its reading on lengths … each naming the section that proves it") and the entries on colength and on lettered statements agree with the head.

Overlap check: read LocalGainOfThetaChains (open), ThetaLiftChainsAndTheSeesawIdentity, OneSidedPrimeSumBoundsAndAdmissibleData and the ShortGRH index (at this head). The restored statements of 6.1 are restatements that cite their owner: OneSidedPrimeSumBoundsAndAdmissibleData §1.1 owns the bounds on `Fitt₀`, the determinant criterion and the readings on elementary divisors and lengths; this roadmap owns `𝓜_ι` and its freeness (2.4 (e)) and the bounds 4.8, 4.9. No open pull request changes this roadmap or drops an id it cites; no other roadmap cites 6.1 (a) or (b).

Source independence: changed passages only; 2 changed passages (6.1; the *Needs:* line of 1.3) compared with the README at the merge base and with OneSidedPrimeSumBoundsAndAdmissibleData §1.1, the only texts they draw on, and with no external source, none being cited in them; largest share [ShortProof], 47 of 51 section-level attributions (text not read); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–5 prove the divisibility (4.9) and size (5.4, 5.7) halves of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData §5.3, a step of the formal proof [ShortProof] of a zero-free half-plane for Dirichlet L-functions; Layer 1 adapts Stepanov's method (Bombieri 1973) and Schur algebras (Green 1980; Benson–Doty 2009), 5.1 adapts Borel 1963. Rests on the README and its References.

## Not verifiable

- [ShortProof] is not among the texts held for this roadmap; the changed passages cite no declaration of it, so nothing in this change depends on it.

## Source issues

- none

## For the human reviewers

- Decision applied (colength as the zeroth Fitting ideal): 6.1 (a), (b) and the reading on lengths are restated on `Fitt₀` under their letters, not on the former colength; nothing beyond the decision was found.
- Scope: 47 of the 51 section-level source attributions of the README point to [ShortProof], an unpublished formal Lean proof in a public GitHub repository (README, References); the four published works are cited for adapted lemmas only.
- Licence: the licence of the [ShortProof] repository was not checked in this review.
- Not tested: [ShortProof], the source with the largest share of the locators, was not read, so neither the wording nor the arrangement was compared with it.
