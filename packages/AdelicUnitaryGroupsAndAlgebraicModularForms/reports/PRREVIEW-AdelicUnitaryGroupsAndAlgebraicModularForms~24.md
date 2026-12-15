# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #6490 at eef8401)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 32 changed lines since `1f77b74`. Accepted: 3.3 (a) and (b) are stated for every CM field, their derivations from HermitianFormsAndLattices §3.1 and §3.5 (a) hold at that generality, both Checks over `ℚ(i)` are true, the two Tau Ceti declarations the new paragraph names are in the pinned Tau Ceti with the hypotheses the paragraph gives them, and the `Suggested.lean` docstring matches the unchanged signature, which elaborates. The four small corrections and the format note of the previous review are all repaired. There is one format note, not blocking, and nothing is left for a human to decide.

## N01 — "The [ShortProof] works over a CM field" in the *Origin* of 3.3

In the *Origin* of 3.3 (lines 746–747) the article before the source key is left over from "The source works over …". "[ShortProof] works over a CM field with the 5040 condition" would read as the next paragraph does ("[ShortProof] carries the method out …").

## Previous findings

The previous review (of `7bccc74`) had no finding. Its remarks, at this head:

- C01 (two Tau Ceti declarations named in "What this method does not reach" were not in the pinned Tau Ceti): repaired. The paragraph now names `NumberField.IsCMField.exists_sq_add_sq_add_mul_eq_of_isPrimitiveRoot` and `NumberField.IsCMField.exists_star_mul_self_eq_neg_one` as "Tau Ceti's inputs to this method". Both are at the pin, each with hypotheses `IsPrimitiveRoot ζ₄ 4` and `IsPrimitiveRoot ζ₇ 7`.
- C02 ("The source works over a CM field with the 5040 condition" read as Landherr and Kneser): repaired. The sentence now names `[ShortProof]`.
- C03 ((c) keeps a hypothesis its route does not use): repaired by the second option offered. The sentence reads "Statement (c) keeps the 5040 condition on `E` from [ShortProof]", and the description says that generalising (c) is left to a separate change.
- C04 (the description said no statement changes meaning): repaired. The description opens "Statement (b) is generalised from CM fields with the 5040 condition to every CM field".
- N01 ("an element of norm `−1`" did not say where the element lives): repaired. The paragraph reads "a unit `ν` of `Ô` with `ν̄ν = −1`, as in 3.2 (d)".

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 3.3 (a), every CM field | `E = ℚ(i)`, `n = 1`, `s = (1)`, `J = 1`, `J′ = 2` | `a*Ja = (1−i)(1+i) = 2 = J′`; `g = x⁻¹ax′ = (1+i)(1+i)⁻¹ = 1`; for `γ ∈ E¹` both sides are `γ` | true with no root of unity | none |
| 3.3 (a), derivation | `P_v = x_vx′_v⁻¹`, `g = x⁻¹ax′` | `P_v*JP_v = x′_v⁻*(x_v*Jx_v)x′_v⁻¹ = J′`; `g*(x*Jx)g = x′*J′x′ = x*Jx` | HFL §3.1 holds for any quadratic extension | none |
| 3.3 (a), signs `(1, −1)` over `ℚ(i)` | `det J < 0` | `−1` at `∞` in the norm residue symbol forces `−1` at a finite place: no frame exists | vacuous there, not false | none |
| 3.3 (b), every CM field | `ℚ(i)`: `K = (2)`; `K = (3)`; `K = diag(3, 3)`; `K = diag(1, 0)` | `z = (1+i)⁻¹`; at `3`, `3·N(z) = 1` impossible, so no hypothesis; `z = ((1+i)/3, 1/3)`: `3(2/9 + 1/9) = 1`; `z = (1, 0)` | true | none |
| 3.3 (b), rank 1 after reduction | `m = 1`, `K_W = (c)` | `dim U = dim V`, so HFL §3.5 (a) is §3.1: `c` a local norm everywhere, hence global | covered | none |
| 3.3 (c), 5040 condition kept | route `J = h*h`, `c_f = h⁻¹u`, `g = ha` | `σ(c_f) = c_f`; `c_f*Jc_f = u*u = 1`; `g*g = a*Ja = 1`; `gσ(g)⁻¹ = s` | hypothesis not used by the route; text now says it is kept from [ShortProof] | none |
| Check 1 of 3.3 | `V′ = (2, (1+i)⁻¹)` | `x′*J′x′ = 2/((1−i)(1+i)) = 1` at every place; `a⁻¹xg = (1+i)⁻¹ = x′` | true | none |
| Check 2 of 3.3 | `(3, x)`, `3` inert in `ℚ(i)` | need `N(x_3) = 3⁻¹`, valuation `−1`; norms have valuation `2v(y)`; `3 ≠ a² + b²` in `ℚ` | true; `⟨1⟩ ≇ ⟨3⟩` | none |
| "degree at least 12" | `ζ₄, ζ₇ ∈ E` | `ℚ(ζ₂₈) ⊂ E`, `φ(28) = 2·6 = 12`; `[ℚ(i):ℚ] = 2 < 12` | true | none |
| Tau Ceti names in the new paragraph | both opened at the pin | both take `ζ₄ ζ₇` with `IsPrimitiveRoot … 4`, `… 7`; the second gives `ν : (integralAdeles)ˣ`, `star ν * ν = -1` | as the README says | none |
| `FramedSpace.landherr`, docstring | elaborated type | binders `[Field E] [NumberField E] [IsCMField E]`, no root of unity; four conjuncts as 3.3 (a) | docstring matches | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 (a), proof route and *Origin* | HermitianFormsAndLattices §3.1 | yes, on `main` | yes: Gram-matrix form, `σ(P)^T H P = H′` globally iff at every place, for any quadratic extension of number fields | forms conjugate-linear in the first variable, as here |
| 3.3 (b), proof route and *Origin* | HermitianFormsAndLattices §3.5 (a) | yes, on `main` | yes: `U ↪ V` iff at every place, `dim U ≤ dim V` | `U = ⟨1⟩`, `V = (E^m, h_{K_W})` nondegenerate |
| 3.3, "In standard terms" and the new paragraph | HermitianFormsAndLattices §3.1, §3.5 (a) | yes | yes | none |

- Changed passages read in full: the *Origin*, "What this method does not reach", the statement preamble, "In standard terms" and the two Checks of 3.3, and the docstring of `FramedSpace.landherr`. Affected passages read: the proof route of 3.3 and 3.2 (d) with its route (the unit `ν` with `ν̄ν = −1`).
- Record against the merge base `1f77b74`: 8 layers, no heading, id or declaration removed or renamed; 3.3 keeps (a)–(c) with their subjects.
- Seeded sample: none of the 15 sampled targets lies in the changed or affected text; the README flags no locator as unverified; the change adds no source locator.
- Library declarations opened at the pin (Tau Ceti): `NumberField.IsCMField.exists_sq_add_sq_add_mul_eq_of_isPrimitiveRoot` (`NumberTheory/NumberField/CMField/SumTwoSquares.lean`), `NumberField.IsCMField.exists_star_mul_self_eq_neg_one` (`NumberTheory/NumberField/CMField/IntegralAdeleNorm.lean`), `TauCeti.ClassFieldTheory.cyclicHasseNorm` (`NumberTheory/ClassFieldTheory/Global/HasseNorm/Basic.lean`).
- Cross-roadmap citations resolved: 2 sections of HermitianFormsAndLattices on `main` (3 rows above).
- Elaboration: `lake env lean` on `Suggested.lean` gives only `declaration uses sorry` (line 99). The elaborated types of `signForm`, `FramedSpace` and `FramedSpace.landherr` were compared with 3.1 and 3.3 (a); no binder is lost. The change is to a docstring only; no `set_option`, no sorried data.
- Automatic checks: all pass. Dependency check: `depcheck: 33 roadmaps, 134 edges, 0 problem(s)`, no UPWARD or CYCLE line. Nothing is changed outside the folder.
- The pull request's text against the head: each sentence of the description holds. The two declarations its "Why" paragraph calls the library's are in the Tau Ceti repository's current `NumberTheory/NumberField/CMField/UnitaryGroup/Landherr.lean`, later than the pin, with the `ζ₄`, `ζ₇` hypotheses.
- Headline theorems (7.13, 5.4, 3.3 (a), 4.4, 6.4 (a)): only 3.3 (a) is statable at the pins and stated; unchanged by this pull request.
- Downstream use: 3.3 (a) for every CM field, 5 clauses: CM field → Mathlib `NumberField.IsCMField`; adeles and conjugation → Mathlib `NumberField.AdeleRing`, Tau Ceti `TauCeti.GlobalNumberFields.adeleGaloisAction`; framed space → `FramedSpace`; local–global step → HermitianFormsAndLattices §3.1; `g ∈ G(s)` → 3.2 (c), as the sign-form identity.
- Overlap check: read HermitianFormsAndLattices, WeilRepresentationsOnBanachSpacesOfData, SiegelWeilAndRallisFormulasOnUnitaryGroups; Landherr's theorem for hermitian spaces is owned by HermitianFormsAndLattices §3.1, its form for spaces with adelic frames by this roadmap's 3.3 (a); the change adds no object. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 6 passages compared (the *Origin* sentence, the new paragraph, the statement preamble, "In standard terms", the two Checks, the docstring) with 2 texts, HermitianFormsAndLattices §§3.1, 3.5 and the Tau Ceti docstrings of `SumTwoSquares.lean` and `IntegralAdeleNorm.lean`; nothing shared beyond declaration names and formulas. Landherr (1936) and Kneser (1969) are not held. Largest share of locators: `[ShortProof]`. Arrangement not compared: no layer is added, removed or reordered.

Research link: 3.3 (a) is Landherr's Hasse principle for hermitian forms (Landherr 1936; Kneser 1969, §5.5) for spaces standard at every finite place; it feeds the comparison of traces for unitary groups (7.10, 7.13; Labesse 2011, Harris and Labesse 2004). This rests on the README's *Origin* lines and overview.

## Not verifiable

- Landherr (1936) and Kneser (1969), §5.5: no legal copy is held; the change adds no locator into either, and the statements used are taken from HermitianFormsAndLattices §3.1 and §3.5 (a).

## Source issues

- none

## For the human reviewers

- none
