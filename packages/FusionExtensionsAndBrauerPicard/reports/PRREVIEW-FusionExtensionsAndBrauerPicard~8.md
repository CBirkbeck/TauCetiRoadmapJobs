# Review of FusionExtensionsAndBrauerPicard (pull request #6631 at d11144c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `5ef5b07`. Accepted: the two changed passages (the narrowed needs of 0.1, and 0.3 taking the two induction functors from TensorMoritaAndCentres §1.3 instead of defining them) were checked against the supplier section this pull request adds and against [DN] §2.9, and the braiding conventions and hypotheses agree. There is no finding; there are two small corrections (the supplier contracts do not list the new §1.3, and 1.1 still needs the whole of the supplier's Layer 3, which now holds the index theorem) and no format note. One fact is left for the human reviewers.

## Previous findings

- The previous review of this folder had no finding and one small correction, which it recorded as repaired; nothing is carried over.

## C01 — The supplier contracts do not list TensorMoritaAndCentres §1.3, which 0.3 now uses

A reader who takes the list under "From TensorMoritaAndCentres" as what this roadmap assumes of that supplier misses the one section the change adds a dependency on. In 0.3 (line 99) the needs now read "0.1–0.2; TensorMoritaAndCentres §1.3", while the contract paragraph (lines 303–305) still names only §§0.1–0.2, 2.1, §§1.1–1.2, 2.2 and §§3.1–3.2. A clause there would do, for example: "§1.3 for the two induction functors of a braided action on a nonzero exact module and their left/right action comparison; that they are equivalences for invertible modules is proved in 0.3 here".

## C02 — 1.1 needs "TensorMoritaAndCentres Layer 3", which now includes the index theorem it does not use

This pull request adds §3.4 (the categorical Lagrange theorem, needing §2.3) to that layer, so the untouched needs of 1.1 (lines 118–119, "Layer 0 and TensorMoritaAndCentres Layer 3") now place the BrPic–centre isomorphism behind tensor-functor duality and the index theorem, which its route does not use. The description says the broad layer needs were narrowed so that the new targets add no prerequisites; 0.1 was narrowed, 1.1 was not. Naming the sections would restore the old meaning: "TensorMoritaAndCentres §§3.1–3.3" (the layer as it was before the change). No cycle arises either way.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 needs: TensorMoritaAndCentres Layer 0, §§1.1–1.2, 2.1–2.2 | closure of the needs lines at this head | §2.2 needs Layer 0, §§1.1–1.2, 2.1; §2.1 needs Layer 0; §§1.1–1.2 need Layer 0, 1.1. Closure omits §§1.3, 2.3, 3.4 | same set as "Layers 0–2" before the change | none |
| 0.3: α⁺, α⁻ from TensorMoritaAndCentres §1.3, "braiding and inverse braiding, respectively" | B=Vec_{C₃}, braiding β(1,1)=ω; B=Vec | §1.3: comparisons c_(X,Y) and c_(Y,X)⁻¹; [DN] §2.9: c_{X,Y} and c⁻¹_{Y,X}. Ratio β(x,y)β(y,x)=ω²≠1 on C₃; 1 on Vec | conventions agree; the two functors differ exactly by double braiding | none |
| 0.3: hypotheses of §1.3 cover the use | invertible M over braided fusion B, char 0 | §1.3 asks: braided finite tensor C, M nonzero finite exact. Fusion ⇒ finite tensor; invertible ⇒ nonzero; semisimple module over fusion ⇒ exact | covered | none |
| 0.3: `∂_M=(α⁻_M)⁻¹ α⁺_M` | regular module M=B | [DN] (23): α⁻∘∂=α⁺, Lemma 4.4: ∂=(α⁻)⁻¹∘α⁺. For M=B both functors are X↦X⊗− with tensorator m⁻¹: ∂_B≅id, the unit of Pic(B) | composition order as in the source | none |
| 0.3: isomorphism only in the nondegenerate case | B=Vec_{C₃} with trivial (symmetric) braiding | α⁺=α⁻ on the symmetric centre ([DN] p. 22), so ∂_M≅id on all of B; Aut_br(B)⊇{inversion}, order 2 | ∂ not surjective: the README's "do not claim … for arbitrary braided B" is needed | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TensorMoritaAndCentres Layer 0 | yes (0.1, 0.2) | yes | relative algebra tensor products, module functors as bimodules |
| 0.1 | TensorMoritaAndCentres §§1.1–1.2 | yes | yes | dual category, double-dual comparison |
| 0.1 | TensorMoritaAndCentres §§2.1–2.2 | yes | yes | relative products `M ⊠_C N`; inverse bimodule witnesses and the module 2-equivalence |
| 0.3 | TensorMoritaAndCentres §1.3 | yes, added by this pull request at the end of Layer 1 | yes | both functors for every nonzero exact module, the right action and its constraints; leaves the invertible-module criterion to the consumer |
| 0.3 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes, on main | yes | centralizers, the functor `C ⊠ C^revBraided → Z(C)`, factorizability over algebraically closed characteristic-zero k |

- Source locators checked against the text: 5 in DN (§2.9 at DN lines 432–450; Theorem 4.3 at 841; Lemma 4.4 at 936–945; Remark 4.5 at 968; Corollary 4.6 at 971–973), all supporting 0.3 as written; none in ENO (no ENO locator lies in a changed or affected passage).
- Seeded sample: 0.1 and 0.3 fall in the changed passages and were checked; 0.1 carries no source locator; the other ten targets are untouched and unaffected. The README flags no locator as unverified.
- Library declarations opened at the pin: none (the Lean file declares nothing and is unchanged).
- Cross-roadmap citations resolved: 5 (table above), each against the supplier at this head or on main.
- Record: the README at the merge base and the head have the same 5 layers and the same headings; no item removed or reduced.
- Dependency check: `depcheck: 37 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head; `lake env lean` on `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/Suggested.lean` prints nothing and exits 0 (no declaration, so no one-tactic probe and no signatures to compare).
- Pull request text: the sentence about this folder ("§0.3 consumes the general induction construction while retaining the invertible-module equivalence and nondegenerate Picard comparison it owns") agrees with the head; the only file changed outside the folder is `TauCetiRoadmap/TensorMoritaAndCentres/README.md`, the pull request's own.

Overlap check: read ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, TensorMoritaAndCentres, BraidedFusionAndModularData, BraidedFusionWittAndCores, FusionArithmeticAndLifting; the two induction functors of a braided action are owned by TensorMoritaAndCentres §1.3 and only consumed here (no other roadmap, open or on main, states them); the equivalence for invertible modules and the Pic(B)→Aut_br(B) comparison stay owned here (0.3), as the supplier's §1.3 and its scope paragraph say; nothing else shared. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 2 passages (the changed sentence of 0.3 and its definition of `∂_M`) compared with 1 source, DN §2.9, none shared beyond the formula and the standard name; largest share ENO, 16 of 17 locator groups in the layers; contents not compared (no layer added, removed or reordered).

Research link: The headline targets are Theorems 1.1 and 1.3 of Etingof–Nikshych–Ostrik (2010); the Picard comparison of 0.3 is Davydov–Nikshych (2012 preprint), Theorem 4.3 and Corollary 4.6, which the changed passage now reaches through general α-induction. Rests on the README's sources and the DN text read.

## Not verifiable

- The numbering of the published version of [DN] (Algebra Number Theory 7 (2013)): only arXiv v1 was read, which is the version the README cites.
- The EGNO locators of the supplier's §1.3 ((8.20), Proposition 8.7.1, Remark 8.7.2): not read here; they belong to the review of that folder.
- Ownership against open pull requests was checked through the closest roadmaps and a search for the induction functors and the Picard comparison at all open heads; other open roadmaps were not read in full.

## Source issues

- none

## For the human reviewers

- Authorship: the README's authorship paragraph (lines 26–29) names one AI system for the original draft; the pull request description names two others for this change. The README is not updated; whether it should be is yours to decide.
