# Review of ArakelovGeometryAndAbelianHeights (pull request #6719 at 912fdcd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `5f5a1c8`. It is accepted with no finding: the citation of AbelianSchemesAndArithmeticModuli §A1.6a in §5.0b's Hodge-degree criterion matches that section's definition, and the Tau Ceti declaration `pullbackToModulesBraided` exists at the pin with the strong monoidal structure the text claims. The folder is unchanged since the previous review. One small correction concerns the pull request's text: the branch still conflicts with `main` in one paragraph of this folder, which the description does not say. One more small correction and two format notes are on untouched text. Whether to keep this part open for this folder is for the humans to decide.

## C01 — The branch conflicts with `main` in the supplier-contract paragraph of this folder, and the description says the pull request can merge as soon as it is approved

A reader of the description expects no rebase. The description now says, correctly, that #6292 has merged and that `main` holds every section this part adds; it says of AbelianSchemesAndArithmeticModuli that the folder merges without conflict, and nothing about this folder.

A three-way merge of this head with `main` (cb36662) leaves one conflict in this README: the paragraph of the supplier contracts that begins "**AbelianSchemesAndArithmeticModuli** §§A1.1 and A1.3 supplies" (line 1855). Both sides add the sentence on §A1.6a; `main` adds after it "Section A7.1 supplies semi-abelian schemes, which are the semi-abelian families of §2.0." `main`'s §2.0 and its Layer 2 Dependencies cite §A7.1, and the merge takes those lines from `main` without conflict, so `main`'s side of the paragraph must be kept. The other four changed lines are on `main` word for word, so once resolved this part changes nothing in this folder.

The smallest repair is to merge `main` into the branch keeping `main`'s line 1855, as was done for AbelianSchemesAndArithmeticModuli. Otherwise add to the description's ArakelovGeometryAndAbelianHeights bullet: "`main` already carries these lines; the branch conflicts with `main` in the supplier-contract paragraph for AbelianSchemesAndArithmeticModuli, where `main`'s text (with the §A7.1 sentence) is to be kept."

## C02 — Untouched text: README.md, §§1.1–1.6: the sections do not name the Tau Ceti declarations that realise them

The pinned Tau Ceti has `TauCeti.HermitianBundle` (`NumberTheory/NumberField/HermitianBundle/Basic.lean`), its `degree`, `normalizedDegree` and `slope` (`HermitianBundle/Degree/Det/Basic.lean`), additivity `degree_eq_add` (`Degree/Det/Quotient.lean`) and base change `normalizedDegree_baseChange` (`Degree/Det/BaseChange.lean`). None of §§1.1–1.6 names them, so an implementer would re-prove them. A separate pull request could add an `*In Tau Ceti:*` line to each section.

## N01 — Untouched text: README.md, §5.3, line 1379: the Hodge line is written first as `ω̄_G|_S` and then as "the extension `ω_G`"

Using `ω̄_G` in both places would read more clearly.

## N02 — Untouched text: README.md, §5.10, first Check, line 1597: "No power of it is principal" is not the whole reason that §5.8 does not apply

§5.8 also treats `π_*ℒ^{⊗r²}` for a principal `ℒ`, of rank `r⁴` on a surface. The reason is that the ranks `2n²` of this line's powers are never fourth powers (the 2-adic valuation of `2n²` is odd). The conclusion stands.

## Verified sound

| target | statement | instances and values computed | agrees |
|---|---|---|---|
| 5.0b criterion (changed sentence) | deg(det ω_G) ≤ 0 ⇒ torsion, degree 0, isotrivial (A1.6a) | constant `E × C`: ω trivial, deg 0; A1.6a holds with `S′ = C`, `B = E` | yes |
| 5.0b criterion | conclusion is torsion, cover finite étale | genus-1 `C`, `η ∈ Pic⁰(C)[2]` nontrivial, twist of `E` by its double cover: `det ω = η`, deg 0, `η² = O ≠ η` | yes; "trivial" would fail |
| 5.0b criterion | positive degree ⇒ not isotrivial | Hesse pencil over `ℙ¹`: four `I₃` fibres, Δ has 12 zeros in `ω^{12}`, deg ω = 1; `j` nonconstant | yes |
| 5.0b criterion | degenerate `g = 0` | `G = 0`, deg 0, `B = 0`, `S′ = C` | yes |
| 5.0b *Needs:* → A1.6a | A1.6a covers the use | A1.6a: field `k`, any `k`-scheme `S`, finite étale surjective `S′`, `A_{S′} ≅ B_{S′}`; here `k` algebraically closed, `S = C` | yes |
| 5.0b *Needs:*, Tau Ceti pin | `pullbackToModulesBraided` makes pullback strong monoidal | instance of `(ι ⋙ pullback f).Braided` on `QuasicoherentSheaf Y`; `Functor.Braided extends F.Monoidal`; old name `pullbackToModulesMonoidal`: 0 hits at pin | yes |
| Layer 5 Dependencies | only 5.0b uses A1.6a | A1.6a occurs at lines 1295, 1304 (both 5.0b), 1606, 1855 only | yes |
| Supplier contracts | A1.6a supplies isotriviality for 5.0b | heading "A1.6a Isotrivial abelian schemes"; definition matches | yes |
| C01 | conflict with `main` | merge of head with `main` cb36662: one conflict hunk, lines 1855–1859; 4 of 5 changed lines identical on `main` | conflict stands |
| C02 | Tau Ceti realises §§1.1–1.6 | `HermitianBundle`, `degree`, `normalizedDegree`, `slope`, `degree_eq_add`, `normalizedDegree_baseChange` all found at pin; no `*In Tau Ceti:*` line in §§1.1–1.6 | yes |
| N02 | §5.8 cannot give the (1,2) line | `χ(L^n) = 2n²`; `2n² = r⁴` impossible (valuation odd vs divisible by 4) | conclusion true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.0b (statement) | AbelianSchemesAndArithmeticModuli §A1.6a | yes (this head; identical to `main`) | yes | finite étale surjective cover, constant abelian variety over `k`; A1.6a itself names §5.0b's notion |
| 5.0b (*Needs:*) | AbelianSchemesAndArithmeticModuli §A1.6a | yes | yes | as above |
| 5.0b (*Needs:*) | PELModuli §§M6.3, M6.5 and M6.9 | yes | yes | stack `𝔄_g` over `ℤ`, coarse moduli, Hodge line; citation and supplier unchanged from the merge base |
| 5.0b (*Needs:*) | SchemeAndStackFoundations §§0.3, 1.22 and 1.23 | yes | yes | relative `Proj`, quasi-coherent modules on stacks, coarse moduli; unchanged from the merge base |
| Layer 5 Dependencies | AbelianSchemesAndArithmeticModuli §A1.6a | yes | yes | used by 5.0b only |
| Exact supplier contracts | AbelianSchemesAndArithmeticModuli §A1.6a | yes | yes | isotriviality for the 5.0b criterion |

- Previous review (at e7aaa7a; no finding): its C01 is partly repaired, since the description now says #6292 is merged and `main` holds these sections, but the conflict remains and is unstated (C01 above). Its C02, N01 and N02 concern untouched text, are not repaired, and are carried under the same numbers.
- Change since the previous review: none in this folder; the head commit replaces AbelianSchemesAndArithmeticModuli's `README.md` and `Suggested.lean` by `main`'s, which keeps §A1.6a as cited.
- Seeded sample: none of the fifteen targets lies in changed or affected text; none was re-verified.
- Source locators: the change adds and alters none; the Faltings–Chai V locators of the changed paragraph are unchanged (see Not verifiable).
- Library: Tau Ceti `AlgebraicGeometry.Scheme.Modules.pullbackToModulesBraided` (`AlgebraicGeometry/Modules/Pullback/Monoidal/Basic.lean`), Mathlib `Functor.Braided` (`CategoryTheory/Monoidal/Braided/Basic.lean`) and six `HermitianBundle` declarations opened.
- Cross-roadmap citations resolved: 6 rows above (A1.6a three times, PELModuli, SchemeAndStackFoundations); ShimuraCompactifications §7.33, a consumer of the criterion, located.
- Dependency check: `depcheck: 42 roadmaps, 157 edges, 0 problem(s)`; no upward edge, no cycle. Nothing changes outside the pull request's four roadmap folders.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no output, exit 0; the file is unchanged, declares nothing, and the change touches no headline.

Downstream use: not run (a review of a change).

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, ArakelovGeometryAndAbelianHeightsPartII and SlopesOfHermitianVectorBundles (scope, on `main`). The change touches isotriviality of abelian schemes, owned by AbelianSchemesAndArithmeticModuli §A1.6a, and the Hodge-degree criterion, owned by §5.0b here and consumed by ShimuraCompactifications §7.33; nothing shared. Semi-abelian families (§2.0, untouched) are tied to AbelianSchemesAndArithmeticModuli §A7.1 by `main`'s text, which the merge keeps (C01).

Source independence: changed passages only; 5 changed lines compared with 0 sources, since they add citation clauses and a declaration name and no source material; largest share in the changed paragraph Faltings–Chai, 4 of 4 locators, none changed; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 5's integral minimal compactification and Hodge-degree criterion (Faltings–Chai 1990, Ch. V) give the modular-height comparison behind Faltings' finiteness theorems (Faltings 1983), used by FaltingsFinitenessAndIsogenyTheorems. Rests on the README's summary and references.

## Not verifiable

- Faltings–Chai, *Degeneration of Abelian Varieties* (Springer 1990), Ch. V, Propositions 2.1–2.2, pp. 149–150: not among the texts held and behind the publisher's paywall. The locator of the changed sentence is unchanged from `main`.

## Source issues

- none

## For the human reviewers

- `main` (cb36662) already carries all five lines this pull request changes in ArakelovGeometryAndAbelianHeights, through #6292. After a merge of `main` this part changes nothing in this folder; whether to keep it open for this folder is the operator's decision.
- Faltings–Chai, the only source cited in the changed paragraph, could not be read (publisher paywall). The changed words are citations only, so no wording is at stake.
