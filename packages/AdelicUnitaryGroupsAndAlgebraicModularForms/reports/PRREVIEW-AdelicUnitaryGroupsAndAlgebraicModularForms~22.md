# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #6490 at 7bccc74)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `1f77b74`. Accepted: 3.3 (a) and (b) are now stated for every CM field. Both derivations from HermitianFormsAndLattices §3.1 and §3.5 (a) hold at that generality, both new Checks over `ℚ(i)` are true, and the `Suggested.lean` docstring matches the unchanged signature, which elaborates. There are four small corrections and one format note, none blocking: two Tau Ceti declarations the new paragraph names are not in the pinned Tau Ceti; "the source" in the *Origin* reads as Landherr and Kneser, which do not assume the 5040 condition; (c) keeps a hypothesis its route no longer uses; and the description says no statement changes meaning, but (b) does. Nothing is left for a human to decide.

## C01 — The two Tau Ceti declarations named in "What this method does not reach" are not in the pinned Tau Ceti

A reader at the pin who looks up `NumberField.IsCMField.exists_conjTranspose_mul_mul_eq_diagonal` or `TauCeti.FramedHermitianSpace.exists_star_mul_gram_mul_eq` (3.3, lines 761–762) finds nothing. The pinned Tau Ceti (`f98bd9c`, the pin of this head and of `main`) has no declaration of either name and no form of Landherr's theorem for framed spaces. So the paragraph's claims that they "assume primitive fourth and seventh roots of unity" and "state only the first sentence of (a)" cannot be checked against the libraries this roadmap is pinned to. The third name, `NumberField.IsCMField.exists_star_mul_self_eq_neg_one`, is at the pin (`NumberTheory/NumberField/CMField/IntegralAdeleNorm.lean`). So are the inputs to Landherr's theorem that carry the root-of-unity hypotheses: `NumberField.IsCMField.exists_sq_add_sq_add_mul_eq_of_isPrimitiveRoot` and `IsPrimitiveRoot.exists_hermitian_eq_one` (`NumberTheory/NumberField/CMField/SumTwoSquares.lean`).

Either repair would do. Name the pinned declarations instead: "Tau Ceti's inputs to this method, `…exists_sq_add_sq_add_mul_eq_of_isPrimitiveRoot` and `…exists_star_mul_self_eq_neg_one`, assume …". Or describe the two declarations without their names. The description's "Why" paragraph calls them "the library's" on the same basis.

## C02 — In the *Origin* of 3.3, "the source" that "works over a CM field with the 5040 condition" reads as Landherr (1936) and Kneser (1969), which do not

The *Origin* names only Landherr (1936) and Kneser (1969), §5.5, as what 3.3 is adapted from. The added sentence "The source works over a CM field with the 5040 condition" (line 747) therefore attributes the hypothesis to them. Landherr's theorem is over an arbitrary number field: the title the README's own References give says so, "über einem beliebigen algebraischen Zahlkörper". HermitianFormsAndLattices §3.1 states it for every quadratic extension of number fields. The source that assumes the 5040 condition is `[ShortProof]`, as the next paragraph says. A reader would conclude that the classical theorem needs the hypothesis that this change removes. Would "`[ShortProof]` works over a CM field with the 5040 condition" do?

## C03 — (c) keeps the 5040 condition, which its route uses only through (a), and (a) no longer needs it

The added sentence "Statement (c) is under the 5040 condition on `E`" (line 790) keeps a hypothesis that the proof route does not use. The route of (c) is Hilbert's theorem 90 followed by a correction through (a), and (a) is now stated for every CM field. Let `s = hσ(h)⁻¹` with `h ∈ GL_n(E′)` (Hilbert 90) and put `J = h*h`. Then `σ(J) = σ(h)*σ(h) = h*s s⁻¹h = J`, since `s*s = 1`, so `J ∈ M_n(E)` is hermitian. `J` is positive definite at every infinite place. `c_f = h⁻¹u` is fixed by `σ` and has `c_f*Jc_f = u*u = 1`, so `J` has an adelic frame of signs `(1, …, 1)`. (a) against `I_n` gives `a ∈ GL_n(E)` with `a*Ja = 1`. Then `g = ha` satisfies `g*g = 1` and `gσ(g)⁻¹ = hσ(h)⁻¹ = s`. No root of unity is used. Unless something else in (c) needs the hypothesis, (c) could be stated for every CM field as well, or the sentence could say that the hypothesis is kept from `[ShortProof]`.

## C04 — The description says no statement changes meaning, but (b) is generalised

The description opens "No statement changes meaning". On `main`, the statement block of 3.3 opened "Let `E` be a CM field with the 5040 condition", and that sentence governed (b) as well as (a) and (c). At this head, (b) is stated for every CM field. Its *What changes* list says so, but the opening sentence contradicts it. Text that would be right: "Statement (b) is generalised from CM fields with the 5040 condition to every CM field. (a) already said it was stated for every CM field, and `FramedSpace.landherr` is unchanged."

## N01 — "an element of norm `−1`" should say where the element lives

In 3.3 (line 763), "which enter through an element of norm `−1`" could be read as an element of `E`. No nonzero element of a CM field has `ȳy = −1`, since `ȳy` is totally positive. The element is a unit `ν` of `Ô` with `ν̄ν = −1`, as 3.1 and 3.2 (d) write it.

## Previous findings

- The previous review (of `24641b7`) had no finding. Its one small correction is repaired on `main`, at the merge base: the sentence about 8.1 and 8.4 under "Origin and method" (line 142) now reads "8.1 and 8.4 restate, under their letters, results of 1.1 and of 1.4 and 7.1, 8.4 (a) for an arbitrary subgroup `K` by the arguments of the proof route of 1.4". The opening of Layer 8 (line 2137) reads "8.4 restates their results, its (a) for an arbitrary subgroup".

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 3.3 (a), every CM field | `E = ℚ(i)`, `n = 1`, `s = (1)`, `J = 1`, `J′ = 2` | `a*Ja = (1−i)(1+i) = 2 = J′`; `g = x⁻¹ax′ = (1+i)(1+i)⁻¹ = 1`; `γ ∈ E¹`: both sides `γ` | true, no root of unity used | none |
| 3.3 (a), signs `(1, −1)` over `ℚ(i)` | `det J < 0` | product formula: `∏_v η_v(det J) = 1`, `η_∞ = −1`, so some finite `η_p = −1`: no frame | vacuous there, not false | none |
| 3.3 (a), derivation | `P_v = x_vx′_v⁻¹` | `P_v*JP_v = x′_v⁻*·(x_v*Jx_v)·x′_v⁻¹ = x′_v⁻*·S·x′_v⁻¹ = J′` | HFL §3.1 applies to any quadratic extension | none |
| 3.3 (b), every CM field | `ℚ(i)`: `K = (2)`; `K = (3)`; `K = diag(3,3)`; `K = diag(1,0)` | `z = (1+i)⁻¹`; at `3`, `3·N(z) = 1` impossible; `z = ((1+i)/3, 1/3)`: `3(2/9+1/9) = 1`; `z = (1,0)` | true | none |
| 3.3 (c), 5040 condition | route with `J = h*h`, `c_f = h⁻¹u` | `σ(c_f) = h⁻¹s·s⁻¹u = c_f`; `c_f*Jc_f = u*u = 1`; `g = ha`: `g*g = a*Ja = 1`, `gσ(g)⁻¹ = s` | hypothesis unused | C03 |
| Check 1 of 3.3 | `V′ = (2, (1+i)⁻¹)` | `x′*J′x′ = 2/((1−i)(1+i)) = 1` at every place; `a⁻¹xg = (1+i)⁻¹ = x′` | true | none |
| Check 2 of 3.3 | `(3, x)` over `ℚ(i)`, place `3` inert | `N(x) = 3⁻¹`, `v_3 = −1` odd; `v_3(N y) = 2v(y)` even; `3 ≠ a²+b²` over `ℚ` | true; `⟨1⟩ ≇ ⟨3⟩` | none |
| "In standard terms", without 5040 | two locally standard spaces, same `p` | isometric at every place of `E⁺`; Landherr (HFL §3.1) gives a global isometry | true for every CM field | none |
| "degree at least 12" | `ζ₄, ζ₇ ∈ E` | `ℚ(ζ₂₈) ⊂ E`, `φ(28) = 2·6 = 12` | true | none |
| Tau Ceti names in 3.3 | grep at pin `f98bd9c` | two names: 0 hits; `exists_star_mul_self_eq_neg_one`: unit `ν` of `Ô`, `star ν * ν = −1` | two absent | C01, N01 |
| *Origin* "The source …" | Landherr (1936) title; HFL §3.1 | "über einem beliebigen algebraischen Zahlkörper"; any quadratic extension | misattributed | C02 |
| `FramedSpace.landherr`, docstring | `#check @FramedSpace.landherr` | binders `[Field E] [NumberField E] [IsCMField E]`, no root of unity | docstring matches | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 (a), proof route | HermitianFormsAndLattices §3.1 | yes, on `main`; same text at the head of its open revision | yes: `σ(P)^THP = H′` iff it holds at every place, any quadratic extension | conjugate-linear in the first variable, as here |
| 3.3 (b), proof route | HermitianFormsAndLattices §3.5 (a) | yes, on `main` | yes: `U ↪ V` iff at every place, `dim U ≤ dim V` | `U = ⟨1⟩`, `K_W` nondegenerate |
| 3.3, "In standard terms" | HermitianFormsAndLattices §3.1 | yes | yes | none |

- Changed passages read in full: the *Origin*, the new paragraph, the statement block, "In standard terms" and the two Checks of 3.3, and the docstring of `FramedSpace.landherr`. Affected passages also read: the proof route of 3.3, 3.5 and 7.10 (both use 3.3 and remain valid: the change only drops a hypothesis), the overview's third headline, and the supplier list entry for HermitianFormsAndLattices §§3.1, 3.5 (a).
- Record against the merge base `1f77b74`: 8 layers, no heading, id or declaration removed or renamed; 3.3 keeps (a)–(c) with their subjects.
- Seeded sample: none of the 15 sampled targets lies in the changed or affected text. The README flags no locator as unverified. No new locator is added.
- Library declarations opened at the pins: `NumberField.IsCMField` (Mathlib `NumberTheory/NumberField/CMField.lean`); `NumberField.IsCMField.exists_star_mul_self_eq_neg_one` (Tau Ceti `NumberTheory/NumberField/CMField/IntegralAdeleNorm.lean`); `NumberField.IsCMField.exists_sq_add_sq_add_mul_eq_of_isPrimitiveRoot` and `IsPrimitiveRoot.exists_hermitian_eq_one` (Tau Ceti `NumberTheory/NumberField/CMField/SumTwoSquares.lean`). The two names of C01 are absent.
- `[ShortProof]`, `src/Lib/Adelic/Landherr.lean` at the README's commit, read online: `New.Space.landherr`, `New.Core.exists_form_eq_one` and `New.U.hasse_principle_coboundary` each carry `HasPrimitiveRoot5040 E`. This agrees with "[ShortProof] carries the method out under the 5040 condition".
- Elaboration: `lake env lean` on `Suggested.lean` gives only `declaration uses sorry` (line 99). `#check @` on `signForm`, `FramedSpace` and `FramedSpace.landherr` shows no lost binder. The change is to a docstring only; there is no `set_option` and no sorried data.
- Automatic checks: all pass. Dependency check: `depcheck: 33 roadmaps, 134 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing is changed outside the folder.
- Headline theorems (7.13, 5.4, 3.3 (a), 4.4, 6.4 (a)): only 3.3 (a) is statable at the pins and stated; the module docstring names what each of the others lacks. This is unchanged by this pull request.
- Downstream use: 3.3 (a) for every CM field, 5 clauses: CM field → Mathlib `NumberField.IsCMField`; adeles and conjugation → Mathlib `NumberField.AdeleRing`, Tau Ceti `TauCeti.GlobalNumberFields.adeleGaloisAction`; framed space → `FramedSpace`; local–global step → HermitianFormsAndLattices §3.1; `G(s)` membership → 3.2 (c), as the sign-form identity in Lean.
- Overlap check: read HermitianFormsAndLattices (on `main`, and §3.1 at the head of its open revision), WeilRepresentationsOnBanachSpacesOfData and the ShortGRH index. Searched SiegelWeilAndRallisFormulasOnUnitaryGroups, ThetaLiftChainsAndTheSeesawIdentity, ThetaLiftsForDefiniteUnitaryGroups, GaloisRepresentationsOfUnitaryEigenforms and AdelicAlgebraicGroups for Landherr's theorem and framed spaces. Landherr's theorem for hermitian spaces is owned by HermitianFormsAndLattices §3.1; its form for spaces with adelic frames is this roadmap's 3.3 (a). WeilRepresentationsOnBanachSpacesOfData only uses it. The change adds no object.

Source independence: changed passages only. 6 passages compared (the *Origin* sentence, the new paragraph, the statement preamble, "In standard terms", the two Checks, the docstring) with HermitianFormsAndLattices §§3.1, 3.5 and their Checks and with the Tau Ceti docstrings of `SumTwoSquares.lean` and `IntegralAdeleNorm.lean`. Nothing is shared beyond declaration names, formulas and the standard example `2 = N(1 + i)`. Landherr (1936) and Kneser (1969) are not held. The largest share of locators is `[ShortProof]` (57 mentions). Arrangement not compared: no layer is added, removed or reordered.

Research link: 3.3 (a) is Landherr's Hasse principle for hermitian forms (Landherr 1936; Kneser 1969, §5.5), for spaces standard at every finite place. It feeds the comparison of traces for unitary groups (7.10, 7.13; Labesse 2011, Harris and Labesse 2004) used for the spanning theorem of the argument. This rests on the README's *Origin* lines and overview.

## Not verifiable

- Landherr (1936) and Kneser (1969), §5.5: no legal copy is held. C02 rests on the title in the README's References and on HermitianFormsAndLattices §3.1.
- Whether the two declarations of C01 exist in a Tau Ceti later than the pin: only the pin was searched.

## Source issues

- none

## For the human reviewers

- none
