# Review of DGAInfinity (pull request #6567 at 311e255)

**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `19fc396`, together with the pull request's title and description. The change is one bullet at the end of the From Mathlib contract naming the three declarations §5.6 uses; each exists at the pinned Mathlib under the name given and says what the bullet says, so the previous review's C02 is repaired. No finding: the folder is accepted. There is one small correction (the description still places a conflict with #5319, which has merged into `main` since, so the conflict is now with `main`) and one format note carried over, neither blocking. Nothing is left for a human to decide.

## C01 — The description's sentence on #5319 is out of date: #5319 has merged, and this branch now conflicts with `main` at that place

The description says "In that folder this pull request conflicts with #5319 in one place only: both append an entry after the McKaySkewGroup entry of Downstream consumers, and whichever merges second keeps both entries". #5319 is now on `main` (commit `047409a`), so this pull request is the second to merge and cannot merge as it stands. A trial merge of this head with `main` (`fb0d861`) gives exactly one conflict in `TauCetiRoadmap/DGAInfinity/README.md`: the TensorTriangularGeometryDictionary entry of Downstream consumers (lines 1885–1887) against the ProfiniteCohomologyPartII entry `main` has at the same place. Everything else merges, including §5.6 beside `main`'s §8.5 and the new From Mathlib bullet.

Merge `main` into the branch keeping both entries, and replace the sentence by one that says so, for example: "#5319 is on main; the branch has merged it, and Downstream consumers keeps both the ProfiniteCohomologyPartII entry and this roadmap's". The rest of the description's account of this folder (§5.6, the Downstream consumers entry, the Neeman entry in References, the From Mathlib line, nothing else) agrees with the head, and the title needs no change.

## N01 — The *Needs:* line of §5.6 omits the two library facts its route uses

The route uses the exactness of `Hom(−, W)` along distinguished triangles (the instance that `CategoryTheory.preadditiveYoneda.obj W` is homological, `Mathlib/CategoryTheory/Triangulated/Yoneda.lean`) and the five lemma for abelian groups (`Mathlib/Algebra/FiveLemma.lean`). Naming them would point an implementer straight at them. Unchanged since the previous review.

## Previous findings

The previous report (at `19fc396`, accepted) had no finding (no R-numbered point). Its small corrections and format note:

- C01 (conflict with #5319 unstated) — repaired in the description, then overtaken: #5319 has merged; raised again as this report's C01.
- C02 (From Mathlib list lacks three names of §5.6) — repaired: "`CategoryTheory.Limits.HasCoproducts`, `CategoryTheory.preadditiveCoyoneda` … and `CategoryTheory.ObjectProperty.IsStableUnderRetracts`, for the compact objects of §5.6" (lines 1990–1992).
- C03 (untouched text: §0.2 names `TauCeti.ReducedTensorWords.coalgHomEquivTaylor`) — not repaired at this head (line 294); `main` now carries the corrected name and the trial merge takes it without conflict, so nothing is asked.
- N01 — not repaired; kept as N01.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| From Mathlib bullet: `preadditiveCoyoneda` "sending `X` to `Hom(X, −)` as a functor to abelian groups" | the declaration at the pin | type `Cᵒᵖ ⥤ C ⥤ AddCommGrpCat.{v}`; at `op X` it is `Hom(X, −)`, covariant; not `preadditiveYoneda` (`Hom(−, Y)`) | the gloss is right | none |
| From Mathlib bullet: `ObjectProperty.IsStableUnderRetracts` for §5.6's summand step | its one field at the pin | `of_retract : Retract X Y → P Y → P X`: retract of a compact is compact, the direction §5.6 proves | matches | none |
| §5.6 summand step (cited by the bullet) | `k` a retract of `k ⊕ k[1]` in `D(k)`, family `(k)_{n∈ℕ}` | `⨁_n Hom(k, k) = k^(ℕ)`; `Hom(k, ⨁_n k) = H⁰(⨁_n k) = k^(ℕ)`; canonical map the identity | bijective | none |
| From Mathlib bullet: `HasCoproducts` for "small coproducts, indexed by types in the universe of its morphisms" | the class at the pin | `HasCoproducts.{w}` takes the index universe; §5.6's reading is `w = v`, matching `AddCommGrpCat.{v}` | consistent | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `19fc396`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| From Mathlib (lines 1990–1992) | Mathlib `CategoryTheory.Limits.HasCoproducts` | `Mathlib/CategoryTheory/Limits/Shapes/Products.lean` | yes | no other roadmap is cited by the changed passage |
| From Mathlib (lines 1990–1992) | Mathlib `CategoryTheory.preadditiveCoyoneda` | `Mathlib/CategoryTheory/Preadditive/Yoneda/Basic.lean` | yes: to `AddCommGrpCat` | |
| From Mathlib (lines 1990–1992) | Mathlib `CategoryTheory.ObjectProperty.IsStableUnderRetracts` | `Mathlib/CategoryTheory/ObjectProperty/Retract.lean` | yes | the `MorphismProperty` class of the same short name is another object; the bullet gives the full name |

- Source locators checked against the text: 0 this round; the change cites no source, and the seeded sample lies wholly in untouched sections.
- Library declarations opened at the pin: 3 Mathlib (above).
- Cross-roadmap citations resolved: 0 in the changed passage; the three names agree with §5.6's *Needs:* line (lines 1187–1189).
- Record: 46 insertions and 0 deletions against the merge base; 12 layers kept; one heading added (§5.6); no Lean declaration changed; nothing outside the pull request's two folders changes.
- Pull request text: title and description read against the head; one sentence out of date (C01); the other sentences on this folder agree with the head.
- Trial merges: with `main`, one conflict (C01); the other three open pull requests that change this folder merge cleanly with this head.
- Automatic checks: all passed for this folder. Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` (unchanged) elaborates with three `sorry` warnings only.

Overlap check: the change adds no object, only three Mathlib names to a contract list, so nothing new is shared; the scopes of LocalizationOfDGCategories, HochschildHomologyAndHKR, ZigzagPreprojective, RationalHomotopyModels and GrothendieckEulerForms were read for the previous review and not read again; compact objects of `D(C)` stay with DGAInfinity §§5.5–5.6.

Source independence: changed passages only; 1 passage (the From Mathlib bullet) compared with 0 sources, since it names library declarations and takes nothing from a source; no layer added, removed or reordered, contents not compared.

Research link: §5.6 is the thickness of compact objects that Neeman (1992) uses for the Thomason–Trobaugh–Yao localization theorem and that TensorTriangularGeometryDictionary builds compactly generated localization on; the roadmap's headlines are Kadeishvili's theorem, Keller's derived Morita theory (1994) and Koszul duality. Rests on the README and Neeman1992.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
