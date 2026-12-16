# Review of ArakelovGeometryAndAbelianHeights (pull request #6719 at e7aaa7a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `5f5a1c8`. It is accepted with no finding. The new citation of AbelianSchemesAndArithmeticModuli §A1.6a in §5.0b's Hodge-degree criterion matches that section's definition, and the renamed Tau Ceti declaration `pullbackToModulesBraided` exists at the pin with the strong monoidal structure the text claims (the old name does not exist). One small correction concerns the pull request itself: #6292 has merged, `main` already carries all five changed lines, and the branch conflicts with `main` in one paragraph, so after a rebase this part changes nothing in this folder. One more small correction and two format notes are on untouched text. Whether to keep this part open for this folder is for the humans to decide.

## C01 — `main` already carries this folder's whole change through #6292, and the branch conflicts with `main` in the supplier-contract paragraph; the description still says #6292 is open and that this part can merge at any point

A reader of the description expects this part to bring these lines to `main`. In fact it needs a rebase before it can merge. If the conflict were resolved in this head's favour, the merge would delete a sentence that `main` relies on.

#6292 merged as commit 7c87638, which is an ancestor of `main` at 79390ee. On that `main`, the following already read exactly as at this head:

- §5.0b's criterion with "(AbelianSchemesAndArithmeticModuli §A1.6a: constant after a finite étale cover)";
- its *Needs:* line, with `pullbackToModulesBraided`;
- the added sentence of the Layer 5 Dependencies;
- the Tau Ceti tensor-product pin.

Section A1.6a itself is on `main` word for word as at this head. On `main`, the paragraph of the supplier contracts that begins "**AbelianSchemesAndArithmeticModuli** §§A1.1 and A1.3 supplies" (line 1855) has this head's new A1.6a sentence. After it comes "Section A7.1 supplies semi-abelian schemes, which are the semi-abelian families of §2.0." A three-way merge of this head onto `main` leaves that paragraph as the only conflict. `main`'s §2.0 *Needs:* line and its Layer 2 Dependencies cite §A7.1, so `main`'s side must be kept.

In the description, "#6292 stays open meanwhile; once this part is merged and `main` is merged there, it no longer carries these hunks" and "it can merge at any point" no longer hold. The merge-order block also still lists #6292 under "Also changed by". The smallest repair is to rebase onto `main`, keeping `main`'s line 1855. The sentence could then read: "#6292 has merged; `main` already carries this part's changes to ArakelovGeometryAndAbelianHeights, so after the rebase this part changes nothing in that folder."

## C02 — Untouched text: README.md, §§1.1–1.6: the sections do not name the Tau Ceti declarations that realise them

The pinned Tau Ceti realises the hermitian bundle and its degree theory. It has `TauCeti.HermitianBundle` (`NumberTheory/NumberField/HermitianBundle/Basic.lean`) and `degree`, `normalizedDegree` and `slope` (`HermitianBundle/Degree/Det/Basic.lean`). It also has additivity, `degree_eq_add` (`Degree/Det/Quotient.lean`), and base change, `normalizedDegree_baseChange` (`Degree/Det/BaseChange.lean`). None of §§1.1–1.6 names any of them, so an implementer would re-prove them. A separate pull request could add an `*In Tau Ceti:*` line to each section. This was C05 of the previous review and is not repaired.

## N01 — Untouched text: README.md, §5.3, line 1379: the sentence writes the Hodge line first as `ω̄_G|_S` and then as "the extension `ω_G`"

Using `ω̄_G` in both places would read more clearly. This was N03 of the previous review.

## N02 — Untouched text: README.md, §5.10, first Check, line 1597: "No power of it is principal" is not the whole reason that §5.8 does not apply

§5.8 also treats `π_*ℒ^{⊗r²}` for a principal `ℒ`, which has rank `r⁴` on a surface. The reason is that the ranks `2n²` of this line's powers are never fourth powers, since the 2-adic valuation of `2n²` is odd. The conclusion stands. This was N04 of the previous review.

## Verified sound

| target | statement | instances and values computed | agrees |
|---|---|---|---|
| 5.0b criterion (changed sentence) | deg(det ω_G) ≤ 0 ⇒ torsion, degree 0, isotrivial (A1.6a) | constant `E × C`: ω trivial, deg 0; A1.6a with `S′ = C`, `B = E` | yes |
| 5.0b criterion | conclusion is torsion, cover is finite étale | genus-1 `C`, nontrivial `η ∈ Pic⁰(C)[2]`, twist of `E` by its double cover: `det ω = η`, deg 0, `η² = O ≠ η` | yes; "trivial" or Zariski-local would fail |
| 5.0b criterion | positive degree ⇒ not isotrivial (Check) | Hesse pencil over `ℙ¹`: four `I₃` fibres, Δ has 12 zeros as a section of `ω^{12}`, deg ω = 1; j nonconstant | yes |
| 5.0b criterion | degenerate `g = 0` and characteristic `p` | `g = 0`: `G = 0`, deg 0, `B = 0`. Char `p`: level 3 (level 4 if `p = 3`) cover finite étale, so constant moduli map gives constancy there | yes |
| 5.0b *Needs:* → A1.6a | A1.6a fits the use | A1.6a: field `k`, `k`-scheme `S`, finite étale surjective `S′ → S`, `A_{S′} ≅ B_{S′}`; here `k` algebraically closed, `S = C` | yes |
| 5.0b *Needs:*, contracts | `pullbackToModulesBraided` makes pullback strong monoidal | Tau Ceti instance `(ι ⋙ pullback f).Braided`; Mathlib `Functor.Braided extends F.Monoidal`; old name: 0 hits at pin | yes |
| Layer 5 Dependencies | only 5.0b uses A1.6a | A1.6a occurs at lines 1295, 1304 (5.0b), 1606, 1855 only | yes |
| Supplier contracts | A1.6a supplies isotriviality for 5.0b | the A1.6a heading and definition match the sentence | yes |
| C01 | change already on `main` | 4 of 5 lines identical on `main` 79390ee; merge leaves 1 conflict (line 1855, `main` adds the A7.1 sentence) | superseded |
| C02 | Tau Ceti realises §§1.1–1.6 | structure line 831, `degree` 70, `normalizedDegree` 84, `slope` 93, `degree_eq_add` 48 | yes |
| N02 | §5.8 cannot give the (1,2) line | `χ(L^n) = 2n²`; `2n² = r⁴` impossible (2-adic valuation odd vs even) | conclusion true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.0b (statement) | AbelianSchemesAndArithmeticModuli §A1.6a | yes (this head, and `main` 79390ee, identical) | yes | finite étale surjective cover, constant abelian variety over `k` |
| 5.0b (*Needs:*) | AbelianSchemesAndArithmeticModuli §A1.6a | yes | yes | as above |
| 5.0b (*Needs:*) | PELModuli §§M6.3, M6.5 and M6.9 | yes (`main` 79390ee; this pull request leaves PELModuli unchanged) | yes | the stack `𝔄_g` over `ℤ`, its coarse space `A_g`, the Hodge line descended to the stack; the citation is unchanged from the merge base |
| 5.0b (*Needs:*) | SchemeAndStackFoundations §§0.3, 1.22 and 1.23 | yes (`main` 79390ee; unchanged by this pull request) | yes | relative `Proj`, quasi-coherent modules on a stack as cocycle families, coarse moduli spaces; the citation is unchanged from the merge base |
| Layer 5 Dependencies | AbelianSchemesAndArithmeticModuli §A1.6a | yes | yes | used by 5.0b only |
| Exact supplier contracts | AbelianSchemesAndArithmeticModuli §A1.6a | yes | yes | isotriviality for the 5.0b criterion |

- Seeded sample: none of the fifteen targets lies in changed text or in text the change affects, so none was re-verified.
- Source locators: the change adds and alters no locator. The Faltings–Chai V locators in the changed paragraph are unchanged and were not re-read (see Not verifiable).
- Library: Tau Ceti `pullbackToModulesBraided` (`AlgebraicGeometry/Modules/Pullback/Monoidal/Basic.lean`) was opened, and `pullbackToModulesMonoidal` is absent at the pin. Mathlib `Functor.Braided` (`CategoryTheory/Monoidal/Braided/Basic.lean`) and six `HermitianBundle` declarations (C02) were also opened.
- Affected text: the 32 AbelianSchemesAndArithmeticModuli sections this README cites were compared at the merge base and at this head; all are unchanged except the new A1.6a. The sections it changes (A3.9, A4.5, A4.12, A6.25, A6.37) are not cited here. The cited FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.5–R07.1.21 and the cited NeronModelsAndSemistableAbelianVarieties sections are untouched. ShimuraCompactifications §7.33, a consumer of the 5.0b criterion, was read.
- Dependency check: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`. There is no upward edge and no cycle.
- Automatic checks: the worker's checks all passed. A rerun passed every text check; its flags on this pull request's other three folders are set aside below.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output and exit 0. The file is unchanged and declares nothing; its docstring names every headline as not statable, and the change touches no headline.
- Previous review: it reviewed #6706 at bc395f8. Its R01–R03, C01–C04 and N01–N02 concern sections #6706 adds (Layers 1A–1B, §§1.2a, 1.5a, 1.5b, 1.6a, 5.1a–5.1d), which are absent here, so they are not applicable. C05, N03 and N04 concern untouched text and are not repaired; they are carried as C02, N01 and N02.

Downstream use: not run (a review of a change).

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, ArakelovGeometryAndAbelianHeightsPartII and SlopesOfHermitianVectorBundles (scope, on `main`), and ShimuraCompactifications §7.33. The change touches two objects. Isotriviality of abelian schemes is owned by AbelianSchemesAndArithmeticModuli §A1.6a; GroupSchemesOverABase §2.5's isotriviality is of tori, a different object. The Hodge-degree criterion is owned by §5.0b here; ShimuraCompactifications §7.33 consumes it and generalises it. Nothing is shared.

Source independence: changed passages only; 5 changed lines, all wording of their own (cross-roadmap citation clauses and a declaration name), compared with no source, since none adds source material. Largest share in the changed paragraph: Faltings–Chai, 4 of 4 locators, none changed. Arrangement not compared (no layer added, removed or reordered).

Research link: Layer 5's integral minimal compactification and its Hodge-degree criterion (Faltings–Chai 1990, Ch. V) give the exact modular-height identity behind Faltings' finiteness theorems (Faltings 1983) as used by FaltingsFinitenessAndIsogenyTheorems. ShimuraCompactifications §7.33 builds on the criterion. This rests on the README's summary and references.

## Not verifiable

- Faltings–Chai, *Degeneration of Abelian Varieties* (Springer 1990), Ch. V, Propositions 2.1–2.2, pp. 149–150: not in the sources cache and behind the publisher's paywall. The locator of the changed sentence is unchanged from `main`.

Automatic checks set aside as false positives: when rerun by hand, the check that a pull request changes nothing outside the roadmap's folder except supplier additions flags the three other roadmap folders of this pull request (AbelianSchemesAndArithmeticModuli, FiniteFlatGroupsAndIntegralPadicHodgeTheory, NeronModelsAndSemistableAbelianVarieties). Those folders belong to this pull request and each has its own review, so they are not stray edits to someone else's roadmap.

## Source issues

- none

## For the human reviewers

- `main` (79390ee) already carries all five lines this pull request changes in ArakelovGeometryAndAbelianHeights, through #6292 (commit 7c87638). After a rebase this part changes nothing in this folder. Whether to keep it open for this folder is the operator's decision.
- Faltings–Chai, the only source cited in the changed paragraph, could not be read (publisher paywall). The changed words are citations only, so no wording is at stake.
