# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3533 at 2580282)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed since `a182f34`, together with the pull request's title and description read against this head. The one small correction of the previous review is repaired: `FramedSpace.landherr` no longer assumes the 5040 condition, its docstring and the sentence of 3.3 (a) say so, and the statement is true for every CM field by the README's own derivation. The title and description agree with the head. No finding: accepted, with two format notes carried over, none blocking, and nothing left for a human to decide.

## N01 — The last conjunct of `FramedSpace.landherr` follows from the third for every `γ ∈ GL_n(E)`

With `x′ = a⁻¹xg`, the identity `x⁻¹(aγa⁻¹)x = g(x′⁻¹γx′)g⁻¹` is group algebra, so the hypothesis `γ*J′γ = J′` is not used and the clause adds no obligation. It is the README's sentence and may stay; a word in the docstring that it is a consequence of the third clause would say so. Carried over from the previous review; the docstring was rewritten in this change without it.

## N02 — Untouched text: README 7.1 (line 1524), "forms of level `gKg⁻¹`"

`gKg⁻¹` need not lie in `K₀`, so it is not a level in the sense of 3.1. "Forms right invariant under `gKg⁻¹` (5.1)" would avoid the double use. Carried over; the text is unchanged since the merge base.

## Previous findings

- C01 (`FramedSpace.landherr` assumed the 5040 condition) — repaired: the signature is `(V V' : FramedSpace E s)` with `[IsCMField E]` only; the docstring opens "Let `E` be a CM field"; 3.3 (a) says "stated for every CM field, as the derivation of (a) above does not use the 5040 condition".
- N01 (last conjunct follows from the third) — not repaired: the docstring still gives the clause without saying it is a consequence; carried over as N01.
- N02 ("level `gKg⁻¹`" in 7.1) — not repaired: untouched text, carried over as N02.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| `FramedSpace.landherr` without the 5040 hypothesis, route of 3.3 (a) | `g = x⁻¹ax′`, `D` the sign form | `g*Dg = x′*a*(x⁻¹)*D x⁻¹ax′ = x′*(a*Ja)x′ = x′*J′x′ = D`; `xg = ax′` so `x′ = a⁻¹xg`; only input HermitianFormsAndLattices §3.1, any quadratic `E/F` | true for every CM field | none |
| same, a field without `ζ_5040` | `E = ℚ(i)`, `n = 1`, `s = +1`, `V = (1, 1)`, `V′ = (2, (1+i)⁻¹)` | frame of `V′`: `(1−i)⁻¹·2·(1+i)⁻¹ = 1`; `a = 1+i`: `ā·1·a = 2`; `g = x⁻¹ax′ = 1`, `ḡg = 1`; `a⁻¹xg = (1+i)⁻¹ = x′` | holds | none |
| same, `n = 0` | empty matrices | every conjunct an identity of empty matrices, `a = g = 1` | holds | none |
| same, README against Lean | 3.3 (a) stands under the section's 5040 sentence; Lean for every CM field | Lean statement implies the README's; line 637–639 states the difference and its reason (line 627) | consistent, the wider form is declared | none |
| same, padding probe | `simp`, `rfl`, `exact ⟨1, 1, by simp⟩`, `aesop` on a copy | unsolved goals, `rfl` fails, unsolved goals, timeout | not padding | none |
| same, last conjunct | hypothesis `x′ = a⁻¹xg` only | `g(x′⁻¹γx′)g⁻¹ = g·g⁻¹x⁻¹a·γ·a⁻¹xg·g⁻¹ = x⁻¹aγa⁻¹x`, any `γ` | follows from the third conjunct | N01 |

The rows of the previous review for untouched statements stand as in the previous review, of `a182f34`.

- Source locators: the changed passages carry no published locator. No target of the seeded sample (1.5, 2.1, 2.4, 3.7, 3.8, 4.3, 5.1, 5.3, 6.1, 6.4, 6.6, 7.1, 7.9, 7.11, 8.2) has a changed line; the README flags no locator as unverified.
- Cross-roadmap citations resolved on `main` this round (1): HermitianFormsAndLattices §3.1, "Let `E/F` be a quadratic extension of number fields", with the Gram-matrix form `hermitian_congr_iff_forall_place`; it has no root-of-unity hypothesis.
- Library declarations: the elaborated type of `FramedSpace.landherr` uses `NumberField.IsCMField.complexConj` and `TauCeti.GlobalNumberFields.adeleGaloisAction` as at `a182f34`; no new library name enters.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `declaration uses sorry` (line 92). The elaborated signature of `FramedSpace.landherr` carries `[Field E] [NumberField E] [NumberField.IsCMField E]`, `{n}`, `{s}`, `(V V' : FramedSpace E s)`; no binder is lost. One `import Mathlib`, one Tau Ceti module, no `set_option`, no sorried data.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 51 roadmaps, 254 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Title and description against the head: the table row "1.1, 4.3: AnalyticNumberTheoryPartII; 3.3, 4.3, 4.4, 7.9: HermitianFormsAndLattices; 4.3, 4.4: AdelicAlgebraicGroups" matches the sections that gained those suppliers since the merge base; the paragraph on the Lean headline (3.3 (a), two definitions, `adeleGaloisAction`, no CM type) matches `Suggested.lean`; "no section removed, renumbered or reordered" matches (0 headings removed or added, 8 layers kept); the sibling paragraphs cite this roadmap's §1.4, which exists. The quoted description is cut in "How it was checked"; what follows was not read.
- Record: no layer or heading removed or retitled against the merge base; 3.3 keeps (a)–(c). No file is changed outside `TauCetiRoadmap/ShortGRH/`.
- Overlap check: read HermitianFormsAndLattices, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData. Landherr's theorem for Gram matrices: HermitianFormsAndLattices §3.1, which 3.3 (a) cites; spaces with adelic frames and 3.3 (a): this roadmap. Nothing has two owners; `FramedSpace` and `landherr` occur in no other roadmap file of this head.

Source independence: changed passages only. 2 passages compared (the sentence of 3.3 (a) and the docstring of `FramedSpace.landherr`) with 0 published sources, since they cite none, and with HermitianFormsAndLattices §3.1: nothing shared beyond formulas and standard names. Largest share of locators: `[ShortProof]`, as before. Arrangement not compared: no layer is added, removed or reordered.

Research link: 3.3 (a), stated in Lean, is the case of Landherr's Hasse principle for hermitian forms (Landherr 1936; Kneser 1969) for locally standard spaces over CM fields; 4.3 and 4.4 rest on the reduction theory of adele groups (Borel 1963) and Weil's convergence criterion (Weil 1965). Rests on the README's Origin lines.

## Not verifiable

- The published locators of the seeded sample (Bourbaki, Borel 1963, Weil 1965 and the others in the Origin lines) stand in untouched text and no source text is recorded for this roadmap; they were not read.
- The `[ShortProof]` declarations (`New.…`) are not in the pinned libraries and were not opened.
- The part of the description after the cut of the quoted text was not read.

## Source issues

- none

## For the human reviewers

- none
