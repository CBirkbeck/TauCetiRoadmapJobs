# Review of DeligneLusztigTheory (pull request #6701 at 53bb656)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 128 lines changed since 11b3c3e finds both earlier findings and both earlier small corrections repaired, and no new defect in the changed passages. The README and `Suggested.lean` now name the pinned Tau Ceti theorems for all of §2.12 (a) and (b) and no longer set them as targets, and Scope and ownership and the description both state that FiniteReductiveGroups on main states the same theorems until its revision in #3027 merges. There are no small corrections and no format notes; whether that interim state with two statements of the theory on main is acceptable is left for a human.

## Questions for the author

- §2.12 (d) and `exists_shintaniCorrespondence` allow `ε = ±1` together with `A^d = 1`. For odd `d` the sign cannot be absorbed into `A`. Does Shintani's Theorem 1 give `ε = +1` for a suitable extension for every `χ` and `d`? Shintani 1976 could not be read (the Project Euclid page offers no open PDF), so this stays a question, as in the previous review.

## Previous findings

- R01 — repaired: Scope and ownership now says "RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups states the theorems of both layers for the same groups, in its own numbering", with the section map; the description says both state them until #3027 merges. The second repair offered; a human accepts the interim state.
- R02 — repaired: §2.12 "From Tau Ceti" and the contract name the pinned theorems for the bijection, stabilisers, fibre count and isometry; `norm_isConj_bijective`, `card_norm_fiber_mul_card` and `shintaniLift_isometry` are gone from `Suggested.lean`, whose docstring lists them as not restated.
- C01 — repaired: §2.5 and the docstring of `nonempty_algEquiv_end_harishChandraProduct` say the abstract isomorphism does not determine the parameter, and that the relation `(T_s − q^d)(T_s + 1) = 0` of the README statement fixes it.
- C02 — repaired: the description now says "DeligneLusztigTheory's README and `Suggested.lean` differ as well", and lists the differences, including that §2.12 (a) and (b) are not restated.

## Verified sound

| Statement | Instances | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| §2.5 remark, `H_m(a) ≅ ℂ[S_m]` for `a > 0` | `m = 2, 3`; control `a = −1` | `m = 2`: roots `a ≠ −1`, `ℂ × ℂ`; `[2]_a[3]_a = (1+a)(1+a+a²) > 0`; `a = −1`: `(T+1)²`, not semisimple | agrees with TypeAHeckeAlgebras §1.2 (`Q = q²`) | none |
| `nonempty_algEquiv_end_harishChandraProduct` (docstring changed) | `m = 0, 1, 2`; `d = 0` | dimensions `1, 1, 2 = m!`; `d = 0`, `m = 2`: `1 ≠ 2`, excluded by `hd` | agrees; docstring now says the parameter is invisible | none |
| §2.12 (a) twisted root, `exists_isTwistedRoot_glMapMulAut` | `GL₁`, `𝔽_q ⊂ 𝔽_{q^d}` | `ρ(γ)` with `N(ρ(γ)) = γ` exists: the norm is onto; hypothesis `orderOf` of the permutation `= orderOf σ` holds for `Gal` | agrees | none |
| §2.12 (a) stabiliser, `map_eq_self_and_mul_mul_inv_eq`, `inl_mul_mul_inv` | `GL₁`; general | `{y : y^{q−1} = 1} = F^× = C_G(γ)`; `inl x·(inl ρ·inr σ)·inl x⁻¹ = inl(xρσ(x)⁻¹)·inr σ`, the `Fr`-twisted conjugation | agrees | none |
| §2.12 (a) fibre count, `card_smul_sum_eq` at an indicator | `GL₁`; `GL₂(𝔽₂) ⊂ GL₂(𝔽₄)` | `(q−1)·(q^d−1)/(q−1) = (q^d−1)·1`; `30·6 = 1·180` | agrees | none |
| §2.12 (b) isometry, `inv_card_mul_sum_star_mul_eq` | `GL₁`, `(f, f′) = (1, 1)`, `(ω, 1)` | `1 = 1`; `Σ ω∘N = 0 = Σ ω` for `ω ≠ 1`; pinned form has `star Ψ · Ψ′`, the README's with the roles exchanged | agrees | none |
| `Nm` as a `d`-th power, `AlgEquiv.inl_mul_inr_pow_orderOf_eq_shintaniNorm` | `d = 1`; `d = 2` | `δ`; `(δσ)² = δσ(δ)·σ² = Nm(δ)` | agrees | none |
| `Monoid.End.shintaniNormClassEquiv` and its two companions | hypotheses read at the pin | left Lang lifts for `F` on `G^{F^d}`, right lifts for `F^d` on `G^F`, as the README sentence says; equivalence onto `ConjClasses G^F` | agrees | none |
| Scope: map onto FiniteReductiveGroups | headings on main | §§4.1–4.11 ↔ 1.1–1.11; 0.4, 2.4, 5.2, 1.4, 5.4–5.7, 5.9, 5.10, 5.11 ↔ 2.1, 2.2, 2.4, 2.5, 2.6–2.9, 2.10, 2.11, 2.12; its 5.11 (d), (e) in prime degree | agrees | none |

The rows for the untouched statements stand as in the previous review, of 11b3c3e.

- Source locators checked against the text: none new (the diff adds no locator); the seeded sample falls in no changed passage.
- Library declarations opened at the pin: the 12 the diff newly names, among them `AlgEquiv.inl_mul_inr_pow_orderOf_eq_shintaniNorm`, `MonoidHom.IsTwistedRoot.map_eq_self_and_mul_mul_inv_eq`, `MonoidHom.IsTwistedRoot.inl_mul_mul_inv`, `Monoid.End.shintaniStabilizerEquivCentralizer` (files `TauCeti/GroupTheory/SemidirectProduct/TwistedRoot.lean`, `TauCeti/GroupTheory/FixedSubgroup/Shintani.lean`, `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/TwistedRoot.lean`, `.../Shintani/Norm.lean`); all exist under the namespaces written. No endomorphism-by-double-coset description of `Rep.harishChandraInd` at the pin, as the docstring says.
- Cross-roadmap citations resolved at this head: the rows below; all found.
- Changes outside the folder since 11b3c3e: EtaleDualityAndPerverseSheaves §7.6 has one sentence reworded (alternating trace) and §8.1 a sentence on `Suggested.lean` removed; the Lefschetz statements this roadmap cites are unchanged. GeometryOfNumbersAndQuadraticArithmetic is not cited here.
- Automatic checks: all passed; nothing outside the pull request's own folders changes.
- Elaboration of `Suggested.lean`: 17 `sorry` warnings (the 17 theorems), no error, no `set_option`. No theorem statement changed, so the one-tactic probe and the `#check` comparison stand as before.
- Description against the head: "22 sections", "does not restate §2.12 (a) and (b), which Tau Ceti proves" and the sentence on FiniteReductiveGroups hold.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | TypeAHeckeAlgebras §1.2 | yes, on main | yes: split semisimple, `∏_{λ⊢n} M_{f^λ}(K)`, when `∏_r [r]_Q ≠ 0` | used by the new remark |
| 2.5 | TypeAHeckeAlgebras §1.1; ReductiveGroups Layers 7b–7e, §§7c.1, 7h.3 | yes | yes | unchanged since 11b3c3e |
| 2.12 | ReductiveGroups Layers 7a, 7b, 7c | yes | yes | unchanged since 11b3c3e |
| 2.12 | InductionRestriction Layer 2 | yes, on main, as `TauCetiRoadmap/RepresentationTheory/InductionRestriction` | yes: induced characters | the README cites it as RepresentationTheory/InductionRestriction |
| 2.12 | ClassicalArithmeticCompletion §3.56 | yes, on main | yes | |
| Scope | FiniteReductiveGroups §§4.1–4.11, 0.4, 1.4, 2.4, 5.2, 5.4–5.7, 5.9–5.11 | yes, on main | yes: the same theorems; 5.11 (d), (e) in prime degree | not a supplier |

Overlap check: read FiniteReductiveGroups (on main and in #3027), IntegralRepresentationsOfGeneralLinearGroups and PSHAlgebras; Deligne–Lusztig induction, Green's theory and Shintani descent are stated by FiniteReductiveGroups on main and by this roadmap, and Scope and ownership now says so, the citing revision of FiniteReductiveGroups staying in #3027 (for the human reviewers); twisted roots, norm classes and the isometry are IntegralRepresentationsOfGeneralLinearGroups §5.1 (b)'s and Tau Ceti's, now cited and not restated; PSHAlgebras cites FiniteReductiveGroups only. #3027 changes this folder too; the description says it drops these files once this part merges.

`depcheck: 41 roadmaps, 137 edges, 0 problem(s)`

Source independence: changed passages only: 4 passages (the §2.5 remark, the §2.12 Tau Ceti paragraph, the Scope paragraph, two docstrings) compared with the pinned Tau Ceti docstrings and FiniteReductiveGroups, none shared with a source; no layer added, removed or reordered, so the arrangement was not compared again; largest share DeligneLusztig1976, 15 of about 110 source mentions, unread.

Research link: Layer 1 is Deligne–Lusztig 1976, the basis of Lusztig's classification of characters of finite reductive groups (DudasMichel2015 §15, Geck2017). Layer 2 is Green 1955, Kondo 1963, Shintani 1976 and Howlett–Lehrer 1980, used by FiniteReductiveGroups and IntegralRepresentationsOfGeneralLinearGroups on main. Rests on the README and the two texts read.

Scope: mainstream mathematics — Deligne–Lusztig, Ann. of Math. 103 (1976), verified in Geck2017's bibliography; Shintani and Kondo, J. Math. Soc. Japan 28 (1976) and 15 (1963), verified on the journal's DOI pages; Green, Trans. Amer. Math. Soc. 80 (1955), as the README gives it. No source is the author's.

## Not verifiable

- Deligne–Lusztig 1976 and 1983, Carter 1985, Digne–Michel 1991 and 2020 (all † locators): no open copy; unchanged by this head.
- Kondo 1963 and Shintani 1976: the Project Euclid pages offer no open PDF.

Automatic checks set aside as false positives: the four names reported as Lean names declared nowhere are the roadmap names in the supplier headings (`TauCetiRoadmap.RepresentationTheory.CharacterTheory` and three others).

## Source issues

- none

## For the human reviewers

- Ownership: after this merges, FiniteReductiveGroups Layers 4–5 and this roadmap's Layers 1–2 state the same theory on main until #3027's revision merges. README Scope and ownership and the description now say so; whether that interim state is acceptable is a maintainer's decision.
- Not tested: Deligne–Lusztig 1976 carries 15 locators (the largest share) and could not be read legally; its wording and table of contents were not compared with Layer 1.
