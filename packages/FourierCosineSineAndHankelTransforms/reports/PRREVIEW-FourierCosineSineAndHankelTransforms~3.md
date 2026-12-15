# Review of FourierCosineSineAndHankelTransforms (pull request #6097 at f95ebda)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no new finding arises from the 125 changed lines. The identity `(f # g)(x) = ∫ τ_x f(y) g(y) dm_ν(y)` now stands in 5.3 with `f ∈ L^p`, `g ∈ L^q`, `1/p + 1/q ≥ 1`, for almost every `x`, and is stated in Lean; the `L²` agreement of 1.3 is stated in Lean as an existence-and-uniqueness theorem; every new Check was recomputed and holds. There is one small correction, on the description, and no format note. As before, none of the six books can be read legally, so their locators remain unchecked; that and the relation of the Lean file to the author's own formalization are left to the human reviewers.

## C01 — The description lists two suppliers under "Suppliers in open PRs" that are now on main.

The description says "**Suppliers in open PRs.**" for FourierTransformPositivityInversionAndClassicalPairs and MellinTransformOnWeightedSpaces. Both roadmaps are on main at this head's merge base (the branch has merged main since), with the cited sections §§1.1, 1.3, 2.1, 2.2 and §§4.1, 5.1 under those numbers, so a reader is told of a merge-order dependency that no longer exists. Move the two entries under "Suppliers on main".

## Previous findings

- R01 — repaired: 5.3, "for `1 ≤ p, q ≤ ∞` with `1/p + 1/q ≥ 1`, `f ∈ L^p(dm_ν)` and `g ∈ L^q(dm_ν)`, `(f # g)(x) = ∫ τ_x f(y) g(y) dm_ν(y)` for almost every `x > 0`"; 5.1 keeps only the form that holds by unfolding.
- C01 — repaired: 1.3, "there is exactly one unitary `U` of `L²(0, ∞)` with `U ∘ U = id` and `U f = fourierCos f` almost everywhere for every `f ∈ L¹(0, ∞) ∩ L²(0, ∞)`", stated in Lean for cosine and sine; the docstring no longer calls it a corollary.
- C02 — repaired: 2.1, "(Sneddon (5-2-8), p. 301, for real `ν`)".
- N01 — repaired: the bullet moved to 5.3, whose needs line has 5.1 and 5.2; the route reads the symmetry of `D_ν` "off from its definition".

## Verified sound

Adversarial table (statements the change adds or alters; values recomputed by Simpson quadrature and in closed form).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3 `existsUnique_unitary_fourierCos`, `…Sin` | isometry by the even/odd extension; uniqueness; involution clause | `‖𝓕 f_e‖² = 2‖fourierCos f‖²`, `‖f_e‖² = 2‖f‖²`; `L¹ ∩ L²` dense and `U` continuous, so two candidates agree; `U_c` satisfies all three clauses | holds | none |
| 1.4 sine–sine form | `f = e^{−x}`, `g = 1_(0,1)`, `ξ = 0.3`; sign via `𝓕 f_o = −i fourierSin f`; `g` extended by zero | `h = −f_o ⋆ g_o` by splitting the integral; left `1.1500114`, right `0.828001 · 1.388910 = 1.1500114`; control `0.7966375` | holds | none |
| 5.1 superposition of translates | arbitrary `f`, `g`, `x` | closes in Lean by unfolding and `integral_const_mul`, no integrability used | holds | none |
| 5.3 convolution through the translation | Gaussians, `x = 1.4`; `f = 1`, `g = e^{−r²/2}`; `f = |r − 1|^{−1/2} 1_(0,2)`, `g = 1_(0,1)`, `ν = 1/2`, `x = 1/2`; `f = 1/|r − 1|` | `2^{−ν−1} e^{−0.49}` = `0.216596`, `0.248804`; `∫ e^{−r²/2} dm_ν = 1` both sides; `0.7758516` both sides; left `0` (junk), right `(2/π)^{1/2}(1/4 − 1/12) = 0.1329808` | holds; fails only outside the hypotheses, as the Check says | none |
| 5.3 route of the new target | `r = ∞` (`1/p + 1/q = 1`), `r = 1` | Hölder bound for every `x`; `L¹` norm finite, so finite for a.e. `x`; Fubini then exchanges, `D_ν(x, y, z) = D_ν(y, x, z)` | holds | none |
| 2.1 kernel bound, locator wording | README against the docstring | both now say Sneddon's bound is for real `ν` | consistent | none |

The rows for the untouched statements stand as in the previous review, of `f95c1e1`.

Supplier citations of the changed sections (each opened on main this round).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | SpecialFunctionsMotionGroupsBessel §5.2 | yes | yes | unitary involution for real `ν > −1`, used at `ν = ∓1/2` |
| 2.1 | SpecialFunctionsBessel §§6.2, 6.5, 11.2 | yes | yes | §6.2 has the leading form 10.7.8 for real `x → ∞`, §6.5 the bound 10.14.4 for real `ν ≥ −1/2`, §11.2 the Mellin transform 10.22.43; the added "for real `ν`" matches §6.5 |
| 2.1 | MellinTransformOnWeightedSpaces §5.1 | yes | yes | improper product kernels with `h = J_ν`, applied to `t f(t)`: `mellin (t f) (1 − s) = mellin f (2 − s)`, hypotheses as in §5.1 |
| 5.3 | SpecialFunctionsBessel §6.5 | yes | yes | bounds in the argument (10.14.4), unchanged use |

- Source locators checked against the text: 0 new; the change adds no locator (it adds "for real `ν`" to one). The seeded sample falls in untouched text whose book locators could not be read last round and cannot be read now.
- Library declarations: Mathlib `MeasureTheory.integral_const_mul` used in the probe of 5.1; the carriers of the new statements (`Lp ℂ 2 (volume.restrict (Ioi 0))`, `≃ₗᵢ[ℂ]`, `MemLp.toLp`, `eLpNorm`) elaborate at the pin.
- Cross-roadmap citations resolved: the four rows above; the six sections of FourierTransformPositivityInversionAndClassicalPairs and MellinTransformOnWeightedSpaces that the README cites exist on main under their numbers.
- Dependency check: `depcheck: 33 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier. Against main the pull request changes nothing outside the folder.
- Elaboration: `Suggested.lean` elaborates with 27 `sorry` warnings and nothing else. The three new theorems were tried with `first | rfl | simp | infer_instance | simp [the definitions]` on a copy of the file; none closes. Their elaborated types were compared with the README: every hypothesis is an explicit binder.
- Headline theorems: the two that were prose (the `L²` agreement, the convolution through the translation) are now stated; the docstring's list of prose headlines matches the 18 bullets marked prose.
- Description against the head: 27 Lean theorems and 18 prose headlines, 45 in all, agree with the files; the stale heading is C01.

Overlap check: read ContinuousWaveletAndWeinsteinTransforms, KontorovichLebedevTransform, MehlerFockAndOtherIndexTransforms, FractionalIntegralsAndAbelIntegralEquations, StieltjesTransform, MellinTransformOnWeightedSpaces, FourierTransformPositivityInversionAndClassicalPairs, SpecialFunctionsBessel as in the previous review; the change adds no object and moves none between owners. Shared objects as before: `hankelTransform` and its `L²` theory, owner SpecialFunctionsMotionGroupsBessel §5.2; the Layer 5 definitions, owner this roadmap; the Mellin form of `H_ν`, owner MellinTransformOnWeightedSpaces §5.1. Nothing has two owners.

Source independence: changed passages only; 0 passages could be compared with a source, since the changed text carries no new locator and none of the six books is readable; largest share Debnath–Bhatta, 16 of 39 paged book locators; contents not compared again (the diff adds, removes and reorders no layer).

Research link: Layer 5 is the Hankel convolution structure that Upadhyay–Maurya (2025) use for the Bessel wavelet transform and that the README's Beyond section relates to the Hankel hypergroup (Kingman, Hirschman); Layers 1, 2 and 4 are prerequisites of the index transforms named under Downstream consumers. Rests on the README only.

## Not verifiable

- Debnath–Bhatta 2015 (all locators of Layer 1, 3.2, 6.1), Sneddon 1972, Lebedev 1965, Oberhettinger 1972, Erdélyi et al. vol. 2 and Upadhyay–Maurya 2025: no legal copy, as in the previous review; not searched again.

Automatic checks set aside as false positives: the comment that heads the `#check` lines pinning Mathlib declarations in `Suggested.lean` was reported as a section heading with no declaration under it; the lines under it pin library declarations, which the file may do. The report that the roadmap is not in the merge order is expected for a roadmap this pull request adds.

## Source issues

- none

## For the human reviewers

- Not tested: Debnath–Bhatta 2015 has the largest share of the book locators (16 of 39); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it, nor with the other five books.
- Licence: the README's Prior formalization section says lean-SFIT (Apache 2.0, the pull request author's repository, commit `33d8c89`) holds the definitions of 5.1 and proofs of Layers 1–3 and 6; whether `Suggested.lean` is adapted from it was not checked.
- Scope: all six references are textbooks or tables (1954–2025); the only research-level link the README gives is the Bessel wavelet and Hankel hypergroup line in Layer 5 and its Beyond section.
