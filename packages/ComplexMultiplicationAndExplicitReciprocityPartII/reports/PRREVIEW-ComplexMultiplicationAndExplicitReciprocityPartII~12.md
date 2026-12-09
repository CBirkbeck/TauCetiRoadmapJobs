# Review of ComplexMultiplicationAndExplicitReciprocityPartII (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `efa4dca`: the import of `Suggested.lean` and one file path in the README's Tau Ceti contract now name `TauCeti/AlgebraicGeometry/AbelianVariety/Isogeny/Basic.lean`, where the pinned Tau Ceti has the isogeny predicate after its module was split. Both are correct at the pin, the file elaborates, and the two supplier sections this pull request cites (ClassFieldTheory §13.3, GeometryOfNumbersAndQuadraticArithmetic §2.11) still state what is consumed. No finding; three format notes, two carried from the previous review, none blocking; nothing is left for a human to decide.

## N01 — Untouched text: locators that point into a text extraction

About eighty locators of the form "A line 5648" (§4.4) or "PT line 160" (§13.3) remain in Layers 0–13 and the supplier contracts, in text this pull request does not change. A reader of the published paper cannot resolve them; each already has a theorem number and a printed page beside it, so the parenthetical line numbers could go, in a separate pull request.

## N02 — The gap sentence for ClassFieldTheory uses g without saying what it is

In "From TauCetiRoadmap.ClassFieldTheory" the contract reads "χ_E/F(d_F)=(-1)^(g/2)". The sentence before it fixes g as the degree of F, but the gap sentence is also read on its own by the supplier; "for F totally real of degree g" in it would make it self-contained.

## N03 — Untouched text: line numbers after Tau Ceti declaration names have drifted

In "From Tau Ceti", the paragraph whose path this change corrects gives `AbelianVariety` at line 95, `dim` at line 118, `zeroPoint` at line 171 and `Hom.toSchemeHom` at line 133; at the pin they stand at lines 78, 101, 158 and 137 (`IsIsogeny`, `End` and `End.toHom` are still at 61, 74 and 83). The names and files are right and suffice; the line numbers could be dropped, here and in the neighbouring paragraphs.

## Previous findings

- none: the previous report (of `efa4dca`) had no finding. Its format notes N01 and N02 concern text this change does not touch and are written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 10.2 `distant_cm_isogenies` (cited by the changed README line; its import changed) | Carriers at the pin; g=1, E=ℚ(i), A=ℂ/ℤ[i]; the nine class-number-one imaginary quadratic fields | `IsIsogeny f` ↔ finite ∧ surjective (`isIsogeny_iff`, Isogeny/Basic.lean); h=1 forces B≅A, least degree 1; need c≤\|disc\|^(ε−1/4), least 163^(ε−1/4)>0 | Statement unchanged, consistent; README's description of the predicate ("finite and surjective; no degree") agrees |
| README "From Tau Ceti" path of `IsIsogeny` (changed) | Pinned Tau Ceti f98bd9c | `AbelianVariety/Isogeny.lean` absent; `AbelianVariety/Isogeny/Basic.lean` has `abbrev IsIsogeny` at line 61; `Isogeny/Dimension.lean` is the other half of the split | Path correct |
| ClassFieldTheory §13.3 (cited; supplier text changed since `efa4dca`) | Clause by clause at this head | 5 of 5 clauses still stated (Nm to Cl⁺, onto if ramified, else E⊆H⁺, image ker χ index 2, g even); changes are a dropped proposed name, a route lemma name, a narrower source locator | Contract still met; different identity still not stated, gap stays minimal |
| GeometryOfNumbersAndQuadraticArithmetic §2.11 (cited; supplier text changed) | Diff of §2.11 since `efa4dca` | Statement 2.11.1 unchanged; only its *Needs* gains 2.7.1 and the Layer 2 Dependencies name its inputs | Contract still met |

The rows of the previous review for untouched statements stand as in that review, of `efa4dca`.

- Source locators checked against the text: none; the diff changes no locator and no sampled target lies in a changed passage.
- Library declarations opened at the pin: 6 (`AbelianVariety`, `dim`, `zeroPoint` in AbelianVariety/Basic.lean; `IsIsogeny`, `isIsogeny_iff` in AbelianVariety/Isogeny/Basic.lean; `Hom.toSchemeHom` in AbelianVariety/Hom/Basic.lean; `End`, `End.toHom` in AbelianVariety/End/Basic.lean).
- Cross-roadmap citations resolved at this head: ClassFieldTheory §13.3 and GeometryOfNumbersAndQuadraticArithmetic §2.11, both present with the consumed statements.
- Folder against the base: still the 20 README lines of the previous review; `Suggested.lean` is identical to the base's, so the two changed lines come with the merge of the base, which carries the pin bump. No heading, layer or declaration removed.
- Dependency check: `depcheck: 34 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`, not raised). Elaboration of `Suggested.lean`: two `sorry` warnings (lines 50 and 72) and nothing else. No change outside the roadmap folders the pull request owns.
- Pull request text read against the head: the paragraph on ClassFieldTheory §13.3 and the retained sign-identity gap, and the table row for GeometryOfNumbersAndQuadraticArithmetic §2.11, agree with the head; "No other Lean changes" holds for this folder.
- Declared gaps: the five gap sentences of the README are untouched by the diff.

Overlap check: read ClassFieldTheory, GeometryOfNumbersAndQuadraticArithmetic, ArakelovGeometryAndAbelianHeights, FaltingsFinitenessAndIsogenyTheoremsPartII, GrossZagierAndArithmeticHeightsPartII; norm image and parity owned by ClassFieldTheory §13.3 (cited), hermitian balancing over CM orders owned by GeometryOfNumbersAndQuadraticArithmetic §2.11 (cited), the different identity a declared gap on ClassFieldTheory; nothing else shared. The open pull requests that conflict with this one do so in other folders only; none drops an id this README cites.

Source independence: changed passages only; 2 passages compared (a file path and an import line), which contain no prose from any source; largest share A, 42 of 80 bracketed locators; the diff adds, removes and reorders no layer, so contents were not compared again.

Research link: Layers 0–9 prove the averaged Colmez formula of Andreatta–Goren–Howard–Madapusi Pera (2018); Layers 10–12 are Tsimerman's (2018) Galois-orbit bounds for CM points, used for André–Oort for A_g; Layer 13 gives the CM height bounds of Pila–Tsimerman used by Masser–Zannier (2020). Rests on the README summary and on A and PT as read.

## Not verifiable

- The targets of the seeded sample (0.3, 2.1, 2.2, 2.6, 2.7, 3.5, 4.1, 4.2a, 4.4, 4.5, 10.1, 11.1, 12.1, 12.2, 12.5) lie outside the changed passages and were not re-opened in this incremental re-review.
- Armitage's theorem behind [A] Lemma 9.5.4 is in a text not in the cache (as in the previous review).

## Source issues

- none

## For the human reviewers

- none
