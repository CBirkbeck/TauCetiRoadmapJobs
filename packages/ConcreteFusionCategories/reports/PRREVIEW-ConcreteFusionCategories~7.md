# Review of ConcreteFusionCategories (pull request #6862 at 0171cef)
**Verdict:** needs changes

**Summary.** The two Mathlib link changes repair the previous format note, but §2.3 still requires an α-induction supplier section absent from main. That unresolved prerequisite is one blocking finding; the previous review's dismissal does not satisfy the rule for suppliers of an existing roadmap. There are no small corrections or format notes. The previously noted merge coordination and published-version verification remain for human reviewers.

## R01 (P1) — Section 2.3 requires a supplier section absent from main

An implementer cannot resolve the prerequisite cited in `TauCetiRoadmap/ConcreteFusionCategories/README.md`, §2.3, line 209. The supplier contract at line 439 says “TensorMoritaAndCentres §1.3 supplies the two α-induction functors”, but `TauCetiRoadmap/TensorMoritaAndCentres/README.md` on main ends Layer 1 with §1.2 (lines 75–86). Section 1.3 exists only in the open revision #6631, at line 180; it constructs precisely the two functors needed here.

The description correctly names #6631 as a predecessor, but that does not put its new section on main. A cited prerequisite must exist in an eligible supplier even in an incremental review; without §1.3 on main, the two required α-induction functors have no available supplier. Complete the declared merge order and rebase this pull request after #6631 reaches main, then recheck the citation. Alternatively, include the required supplier addition in this pull request, coordinating ownership with #6631.

## Previous findings

The previous report had no blocking findings.

- N01 — repaired: the `finite-duality` and `closed-roots` reference definitions at lines 483–484 now use `blob/HEAD`; both resolve to their named Mathlib files.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.4 character extension and annihilator size, reached through `finite-duality` | A=C₄, B={0,2}, k=ℂ | χⱼ(2)=i^(2j)=(−1)^j; restriction values ±1; kernel indices {0,2}, size 2=4/2 | surjective; correct kernel | none |
| §2.4 biduality by evaluation, reached through `finite-duality` | A=C₄, a=2, χ₁(a)=i^a | η₂(χ₁)=i²=−1=χ₁(2); evaluation identifies η₂ with 2 | agrees with pinned API | none |
| §2.4 roots-of-unity input, reached through `closed-roots` | k=ℂ, n=1 and 4 | roots {1}, {1,i,−1,−i}; counts 1 and 4; 1≠0 and 4≠0 | instance hypotheses hold | none |
| §2.3 two α-induction constraints used by R01 | B=C₃, β(x,y)=ζ^(xy), ζ primitive | α⁺(1,1)=ζ; α⁻(1,1)=ζ⁻¹=ζ²; ratio ζ²=b_q(1,1) | distinct constraints; supplier needed | R01 |

The remaining rows for untouched statements stand as in the previous review, of `770e4e7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | CohomologyOfGroups §6.1 | yes, main | yes: normalized cochains | README line 1282 |
| 2.3 | TensorMoritaAndCentres §0.2 | yes, main | yes: module functors and bimodules | README line 52 |
| 2.3 | TensorMoritaAndCentres §1.3 | absent on main; present in #6631 | yes at the open head, unavailable on main | R01; open README line 180 |
| 2.4 | TensorMoritaAndCentres §3.1 | yes, main | yes: half-braiding centre and dimension | README line 130 |

- Changed references: 2; both the [finite-duality link](https://github.com/leanprover-community/mathlib4/blob/HEAD/Mathlib/GroupTheory/FiniteAbelian/Duality.lean) and [closed-roots link](https://github.com/leanprover-community/mathlib4/blob/HEAD/Mathlib/RingTheory/RootsOfUnity/AlgebraicallyClosed.lean) resolve. No theorem, source or layer was added or changed; no new literature locator required checking.
- Pinned declarations opened: 7 — `CommGroup.forall_apply_eq_apply_iff`, `MonoidHom.domRestrict_surjective`, `CommGroup.card_domRestrictHom_ker`, `CommGroup.monoidHomMonoidHomEquiv`, `CommGroup.apply_monoidHomMonoidHomEquiv`, `CommGroup.subgroupOrderIsoSubgroupMonoidHom` in `Mathlib/GroupTheory/FiniteAbelian/Duality.lean` at lines 72, 107, 133, 151, 164, 176; `IsSepClosed.hasEnoughRootsOfUnity` in `Mathlib/RingTheory/RootsOfUnity/AlgebraicallyClosed.lean`, line 32.
- Cross-roadmap citations resolved: 4, as above. The other folder's revised uses of §§2.3–2.4 still consume these module and centre coordinates, with no reverse dependency introduced here.
- Dependency output: `depcheck: 158 roadmaps, 820 edges, 0 problem(s)`; no UPWARD or CYCLE.
- Section output: `UNRESOLVED: TauCetiRoadmap/ConcreteFusionCategories/README.md:209: TensorMoritaAndCentres §1.3: not in the README`; `sections: 1 finding(s) against 0d4dfa08a2e7 (CYCLE, UNRESOLVED and HELD block)`. Full gate rerun confirms this and reports two reports about edits in the other folder set aside below; other scanners and supplier-gap checks pass.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 without warnings. The targeted build also exits 0: `Build completed successfully (5964 jobs)`. There are zero declarations, so no one-tactic or signature probe applies.
- Record and description: the incremental diff changes only two URLs; all five layers and all targets remain. No file outside the two declared roadmap folders changes. The title and description accurately describe this folder's additions and name its unmerged supplier.
- Filed text: none found.

Overlap check: read TensorMoritaAndCentres (main and #6631), FusionExtensionsAndBrauerPicard (main and this head), and BraidedFusionWittAndCores (#6418); the changed links add no owned object. Pointed module/centre coordinates remain here, the Picard computation remains in FusionExtensionsAndBrauerPicard, and the required general α-induction section is in #6631. The broader overlap audit stands as in the previous review.

Source independence: changed passages only; 2 reference definitions compared with 2 library source files, no prose or source material reused. No literature locators changed, so no largest-source share arises in this diff; no layer was added, removed or reordered, so arrangement was not compared again.

Research link: 2.3–2.4 are the module classification and centre of a pointed braided fusion category from Davydov–Nikshych (2013), §§5.1–5.2, the input to their computation of the Picard crossed module, which FusionExtensionsAndBrauerPicard §§1.7–1.10 plans. Rests on the README and the text read.

Scope: mainstream mathematics — the added statements are Proposition 5.1, Corollary 5.2, Lemma 5.4 and Proposition 5.8 of Davydov–Nikshych, Algebra & Number Theory 7 (2013), no. 6, 1365–1403 (venue verified from its Crossref record; text read in arXiv v1); the author of the pull request is not an author of the source.

## Filed text

Filed text: none found.

## Not verifiable

- Published [DN] numbering: the previous review read arXiv v1; this URL-only revision does not reopen that comparison.
- The description's private merge-preview, consumer and axiom-audit runs were not independently reproduced; this review checks this head against main and its pins.

Automatic checks set aside as false positives: the two reports about edits outside the reviewed folder concern `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/README.md` and `Suggested.lean`; this is the pull request's explicitly declared second roadmap folder, reviewed separately, not an unauthorized supplier edit.

## Source issues

- **Misprint** in Mathlib at the docstring of `CommGroup.monoidHomMonoidHomEquiv`, `Mathlib/GroupTheory/FiniteAbelian/Duality.lean`, line 147: the source says the evaluation equality has right side η(g); it should be η(φ), as the theorem `CommGroup.apply_monoidHomMonoidHomEquiv` states; affects nothing.

## For the human reviewers

- **Merge order.** `TauCetiRoadmap/ConcreteFusionCategories/README.md`, 2.3 (line 209) cites TensorMoritaAndCentres §1.3, which main lacks; the open revision of that roadmap named in the description adds it. Merging this first leaves the citation dangling.
- **Licence.** [DN] is cited by its published article with numbers following arXiv v1, the only text read (README reference entry); whether the published numbering agrees was not checked.
