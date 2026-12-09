# Review of QuadraticFormInvariants (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `ac43bb3`; the previous review had no findings and this one has none. The two small corrections of that review are repaired: the scope paragraph and the build guide now except Layer 9's exact sequence of a quadratic extension from "discharged by a Tau Ceti declaration" (still true at the new pin), and the description now names the Layer 9 conflict. The other changed lines follow renamed Tau Ceti files and one renamed declaration, each of which I opened at the pin. Accepted; two small corrections and two format notes (both carried over), none blocking. One point is left for the human reviewers: the new theorem's only cited source, Lam, has no legal copy here.

## C01 — The description does not say that this README now conflicts with #1411

The repair rewrote the scope paragraph "What this roadmap covers" (lines 19–29) and the last paragraph of the build guide (lines 403–406). #1411 (IntegralLattices: dyadic classification, …) rewrites the opening of this README and moves its supplier contracts, and a trial merge of the two heads conflicts in this README in exactly those two paragraphs; `main` merges with #1411 cleanly, so the conflict is this pull request's own. The description's paragraph on conflicts covers #4396, #4628 and #4629 for this README and does not name #1411.

One sentence would cover it, for example: "In QuadraticFormInvariants the two sentences that except Layer 9's exact sequence (scope paragraph and build guide) conflict with #1411, which rewrites that README's opening; whichever merges second carries the exception into the other's text."

## C02 — Three pointers in unchanged text name Tau Ceti files or declarations that the pinned library does not have

The pin moved with the merge of `main`, and this head follows five renamed files, but not these, so a reader who looks them up finds nothing. They are `main`'s text, not this pull request's change, and could equally be fixed separately.

- The file table's row for Layer 5 (line 310) gives `LinearAlgebra/QuadraticForm/RegularFormClass/{Hasse/Basic,Clifford}.lean`; at the pin the second file is `RegularFormClass/Clifford/Basic.lean` (the head already says so in Layer 5, lines 932 and 1206).
- The old → new list (lines 58–63) and the ⚠ remark of Layer 7 (line 1759) name `TauCeti.hilbertSign`, `TauCeti.hilbertSign_add`, `TauCeti.hilbertSign_sum` and `TauCeti.hilbertSymbol_eq_hilbertSign_kummerBrauerClass`; a search of the pinned Tau Ceti for `hilbertSign` finds no declaration.
- Layer 6 (line 1351) names `TauCeti.unitFiltrationGradedSuccEquivResidueField`; the pin has only `TauCeti.IsDiscreteValuationRing.unitFiltrationGradedSuccEquivResidueFieldOfUniformizer` (`TauCeti/NumberTheory/LocalField/UnitFiltration/Uniformizer.lean`).

The repair is the name each object has at the pin, or, where the pin has none, the statement in prose without a backticked name.

## N01 — The new theorem cites only Lam, which cannot be read here, though a source in the README's References states the same result

Unchanged since the previous review. The citation is "(Lam VII Theorem 3.5, cited by locator only)", lines 2700–2701. Elman–Karpenko–Merkurjev, Corollary 34.12, p. 141, states the same exact triangle under the same hypotheses; Theorem 34.4, p. 139, is exactness at `W(L)` and Theorem 34.7, p. 140, exactness at the target of the transfer. Adding these locators lets a reader check the statement. "Cited by locator only" is bookkeeping and could go.

## N02 — The new theorem is statable at the pins and is the README's one open target, but `Suggested.lean` does not state it

Unchanged since the previous review, and the README now says in two places that this is the one statement Tau Ceti does not prove. The three clauses (kernel of `TauCeti.WittRing.baseChange` is the span of `TauCeti.oneFoldPfisterClass a`; kernel of `TauCeti.WittRing.scharlauTransfer s hs` is the range of base change; its range is the annihilator of the Pfister class) are statable against `TauCeti.LinearAlgebra.QuadraticForm.Transfer.Witt.Basic`, whose declarations are still there at this pin. The README does not call the theorem a headline, so stating it is the author's choice; if it is one, the module docstring and the build guide would count six headline theorems, one of them open.

## Previous findings

The previous review (of `ac43bb3`) had no findings (R); its small corrections and format notes are accounted for here.

- C01 (previous) — repaired: "Every layer is implemented in Tau Ceti except Layer 9's exact sequence of a quadratic extension, which Tau Ceti does not prove"; build guide: "(Layer 9's exact sequence of a quadratic extension has none)". The repair introduced the conflict of C01 above.
- C02 (previous) — repaired: the description now says "In QuadraticFormInvariants the new Layer 9 unit conflicts with #4396, #4628 and #4629 as well … letters the new unit §9E".
- N01 (previous) — not repaired: "(Lam VII Theorem 3.5, cited by locator only)"; restated as N01.
- N02 (previous) — not repaired: `Suggested.lean` states no exact-sequence theorem; restated as N02.

## Verified sound

| # | Statement | Instances | Values computed | Result |
|---|---|---|---|---|
| B1 | "Every layer is implemented in Tau Ceti except Layer 9's exact sequence" (changed) | search of the pinned Tau Ceti | `Transfer/Witt/Basic.lean`, `Transfer/Witt/BaseChange.lean`, `Transfer/QuadraticExtension.lean`: 27 declarations, none on kernel or range of `WittRing.baseChange` or `WittRing.scharlauTransfer` | true |
| B2 | The excepted theorem (cited by the changed text): `ker r = ⟨1,−a⟩W(K)`, `ker s_* = im r`, `im s_* = ann⟨1,−a⟩` | `𝔽₃`, `a = −1`, `L = 𝔽₉` | `W(𝔽₃) = ℤ/4`, `⟨1,1⟩ = 2`; `ker r = {0,2} = 2·ℤ/4`; `|W(𝔽₉)| = 4`, `|im r| = 2`, so `|im s_*| = 2 = |ann(2)| = |{0,2}|` | holds |
| B3 | `c(q)` "computed on forms by `cliffordInvariant_formClass_eq_mk` and `…_of_odd`" (changed name) | declarations at the pin | `eq_mk`: `CliffordAlgebra Q ≃ₐ A`, `A` central simple, gives `c = [A]` (forces even rank); `of_odd`: `Odd finrank`, `even Q ≃ₐ A` gives `c = [A]` | matches the sentence |
| B4 | Five changed file paths | pinned Tau Ceti | `RegularFormClass/Clifford/Basic.lean` (defines `cliffordInvariant`), `GaloisCohomology/Kummer/Basic.lean` (`kummerMapCanonical`), `GaloisCohomology/Units/Restriction.lean` (`galoisResUnits`), `ContCohomology/Inhomogeneous/F2.lean` (`f2CocycleClass_add`, `_eq_add`): all exist and hold the named declarations | true |
| B5 | `Suggested.lean` without `import Mathlib` | elaboration | no output, exit 0; the five cited headline declarations and `quaternionSubgroupSignEquiv_apply_hasseInvariant` exist at the pin | true |
| B6 | C01: conflict with #1411 | trial merge of the two heads | 2 conflict regions in this README (scope paragraph; end of build guide); `main` against #1411: 0 | conflict is this change's |
| B7 | C02: stale pointers | pinned Tau Ceti | `RegularFormClass/Clifford.lean` absent; `hilbertSign`: 0 occurrences; `unitFiltrationGradedSuccEquivResidueField` only with suffix `OfUniformizer` | stale |

The rows of the previous review for untouched statements (A1–A13) stand as in the previous review, of `ac43bb3`.

- Source locators checked against the text: 0 new (the diff changes no locator); the seeded sample's 13 targets lie in untouched text except "The Clifford invariant", whose only change is the file path and declaration name of row B3.
- Library declarations opened at the pin: 9 (`cliffordInvariant`, `cliffordInvariant_formClass_eq_mk`, `cliffordInvariant_formClass_of_odd`, `cliffordInvariant_eq_hasseInvariant_mul` in `RegularFormClass/Clifford/Basic.lean`; `kummerMapCanonical`; `galoisResUnits`; `f2CocycleClass_add`; `omearaHasseSymbol_eq` in `RegularFormClass/Hasse/Basic.lean`; `WittRing.scharlauTransfer`).
- File pointers: every `TauCeti/….lean` and `Mathlib/….lean` path written in full in the README exists at the pins (the brace-abbreviated row of C02 excepted).
- Cross-roadmap citations resolved: none changed; the tool's list of citations found nowhere is empty.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output, exit 0; the only change to the file is the dropped `import Mathlib`; its 4 declarations keep every binder.
- README at the merge base against the head: 50 lines inserted, 12 replaced (the two repaired paragraphs); no layer or item removed, renumbered or retitled.
- Overlap check: read QuadraticFormInvariantsPartII, GlobalQuadraticForms, ProfiniteCohomology; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only; 2 passages (the two repaired paragraphs, which cite no source) compared with 1 source (ekm2008 §34), none shared; largest share Lam, about 33 of the README's locators, not readable; contents not compared (no layer added, removed or reordered).

Research link: The new sequence is the Witt-ring exact triangle of a quadratic extension (Elman–Karpenko–Merkurjev 2008, Corollary 34.12), the base case of their exact sequences for powers of the fundamental ideal; Layer 9's main result is Kahn's relative Stiefel–Whitney formula (Kahn 1984). Rests on ekm2008 §34 and the README's References.

## Not verifiable

- Lam, *Introduction to Quadratic Forms over Fields* (2005), VII Theorem 3.5: settled as uncertified, no legal copy; the statement was checked against EKM Corollary 34.12 in the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: the new Layer 9 theorem (README lines 2700–2701) cites only Lam (2005), VII Theorem 3.5, settled as uncertified; its wording was compared only with ekm2008 Corollary 34.12. Lam also has the largest share of the README's locators.
