# Review of ConcreteFusionCategories (pull request #6862 at 770e4e7)

**Verdict:** accepted

**Summary.** An incremental re-review of the 75 lines changed since `93fc6e5`: accepted. The false Check of 2.3 is replaced by the true criterion (the two α-induction constraints agree on B exactly when `b_q` is trivial on B) with a correct witness on each side, and the five small corrections of the previous review are all applied. There is no finding, no small correction and one format note. One point is left for a human: the citation of TensorMoritaAndCentres §1.3 resolves only once the pull request that adds that section has merged.

## N01 — The two Mathlib links in the supplier contracts carry a commit hash

The link targets at the end of the README (`finite-duality`, `closed-roots`) point at Mathlib at one commit. It is the pinned commit today and will be an old one after the next pin change. The declaration names and file paths, which the paragraph already gives, are enough; the hash could go.

## Previous findings

- R01 — repaired: "the α⁺ and α⁻ constraints agree exactly when b_q restricts to 1 on B×B", with the alternating β on C₃×C₃ (agreement) and `β(x,y)=ζ^(xy)` on C₃ (ζ against ζ⁻¹). Recomputed below.
- C01 — repaired: 2.3 cites [DN] equations (63)–(68), Proposition 5.1, Corollary 5.2, Remark 5.3, Lemma 5.4 and the proof of Proposition 5.5; 2.4 cites Proposition 5.8, (69)–(71), Remarks 5.9–5.10. The reference names the published article.
- C02 — repaired: "TensorMoritaAndCentres §1.3 supplies the two α-induction functors and their natural transformations for a braided category acting on a finite exact module"; no pull-request number, no hash.
- C03 — repaired: 2.4 opens "Use Mathlib's finite character duality"; the contract names the six declarations and the separably closed instance, and keeps the dual exact sequence and the transposes as its own work.
- C04 — repaired: "the two images are each other's full centralizer for B_Q and have intersection {(a,1) : a∈rad(b_q)}".
- C05 — repaired: the module docstring of `Suggested.lean` now says that 2.3 and 2.4 need the braided C(A,q) of 2.1, its module categories and the braided equivalence.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 new Check: constraints agree on B iff `b_q` trivial on B | general a, b in B | α⁺ gives β(a,b), α⁻ gives β(b,a)⁻¹; ratio β(a,b)β(b,a)=b_q(a,b) by DN (68) | holds | none |
| 2.3 new Check, first witness | A=B=C₃×C₃, `β=ζ^(ad−bc)` | β(x,x)=ζ⁰=1=q(x); β(e₁,e₂)=ζ, β(e₂,e₁)⁻¹=(ζ⁻¹)⁻¹=ζ; b_q=1: equal | holds | none |
| 2.3 new Check, second witness | A=B=C₃, `β=ζ^(xy)` | q(1)=ζ, q(2)=ζ⁴=ζ; β(1,1)=ζ, β(1,1)⁻¹=ζ⁻¹; b_q(1,1)=ζ²≠1: distinct | holds | none |
| 2.4 dual sequence `1→(A/B)̂→Â→B̂→1` | B=0; B=A; A=C₄, B=C₂ | orders 4·1=4; 1·4=4; 2·2=4, restriction of a generator of Ĉ₄ to C₂ is the sign: onto | exact | none |
| 2.4 transposes reverse composition | f:A→A′, g:A′→A″, χ on A″ | `(g∘f)̂(χ)=χ∘g∘f=f̂(ĝ(χ))` | holds | none |
| 2.4 mutual centralizers for `B_Q` | general | `B_Q((a,1),(a′,φ′))=φ′(a)b_q(a,a′)`: trivial for all a iff φ′=σ̃(a′)⁻¹; `B_Q((a,σ̃(a)⁻¹),(a′,φ′))=φ′(a)`: trivial for all a iff φ′=1 | holds | none |
| 2.4 intersection of the two images | general; semion; q=1 on C₂ | (a,1)=(a,σ̃(a)⁻¹) iff a∈rad(b_q); semion: b_q(1,1)=−1, intersection trivial; q=1: all of A | holds | none |
| 2.4 categorical centralizers | dimension count | image of C and of its reverse centralize each other; centralizer of C in Z(C) has dimension \|A\|²·\|rad\|/(\|A\|·\|rad\|)=\|A\| | consistent | none |
| Supplier contract: roots of unity over k | `IsSepClosed.hasEnoughRootsOfUnity` at the pin | needs `NeZero (n : F)`; automatic in characteristic zero for n≥1 | as the README says | none |

The rows of the previous review for the untouched statements of 2.3 and 2.4 stand as in the previous review, of `93fc6e5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | CohomologyOfGroups §6.1 | yes, on main | yes: normalized cochains | unchanged |
| 2.3 | TensorMoritaAndCentres §0.2 | yes, on main | yes: module functors as bimodules | unchanged |
| 2.3 | TensorMoritaAndCentres §1.3 | not on main; at the head `8400cfa` of the open revision of TensorMoritaAndCentres that the description declares as a dependency | yes: α⁺, α⁻ for a braided finite tensor category and a finite exact module, constraints `c_(X,Y)` and `c_(Y,X)⁻¹`, no invertibility assumed | see the line on checks set aside |
| 2.4 | TensorMoritaAndCentres §3.1 | yes, on main | yes: the half-braiding centre and its dimension | unchanged |

- Source locators checked against the text: 13 (DN (63), (64), (66), (67), (68), Proposition 5.1, Corollary 5.2, Remark 5.3, Lemma 5.4, Proposition 5.5, Proposition 5.8 with (69)–(70), Remark 5.9 with (71), Remark 5.10; DN lines 1067–1262 of the arXiv v1 text).
- Library declarations opened at the pin: 7. `CommGroup.forall_apply_eq_apply_iff`, `MonoidHom.domRestrict_surjective`, `CommGroup.card_domRestrictHom_ker`, `CommGroup.monoidHomMonoidHomEquiv`, `CommGroup.apply_monoidHomMonoidHomEquiv`, `CommGroup.subgroupOrderIsoSubgroupMonoidHom` (`Mathlib/GroupTheory/FiniteAbelian/Duality.lean`); `IsSepClosed.hasEnoughRootsOfUnity` (`Mathlib/RingTheory/RootsOfUnity/AlgebraicallyClosed.lean`). The linked commit is the pinned Mathlib commit.
- Cross-roadmap citations resolved: 4 (table above). FusionExtensionsAndBrauerPicard §§1.7–1.10 of this pull request cite §§2.3–2.4 here; this roadmap takes nothing from them.
- Dependency check: `depcheck: 154 roadmaps, 795 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `UNRESOLVED: TauCetiRoadmap/ConcreteFusionCategories/README.md:209: TensorMoritaAndCentres §1.3: not in the README`; `sections: 1 finding(s)`. Set aside below.
- Elaboration of `Suggested.lean`: exit 0, no error, no warning. The file declares nothing (two Mathlib imports, the docstring, an empty namespace), so there is no one-tactic probe and no signature to compare.
- Record against the merge base: 113 insertions, 1 deletion (the `import Mathlib` line); no layer or item removed, renumbered or retitled. Files changed outside the folder: only `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/`, this pull request's second folder, reviewed separately.
- Filed text: none found.

Overlap check: read FusionExtensionsAndBrauerPicard (this pull request and main), TensorMoritaAndCentres (main and its open revision), BraidedFusionWittAndCores; the modules M(B,β) and the centre `Z(C(A,q))` are owned here (2.3–2.4); their invertibility criterion and the Picard group are owned by FusionExtensionsAndBrauerPicard §§1.7–1.10, which cites these sections; α-induction is owned by TensorMoritaAndCentres §1.3. Nothing else shared. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 5 passages compared with 1 source (DN §§5.1–5.2), none shared; largest share DN, 2 of 2 source lines in the changed passages; the diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: 2.3–2.4 are the module classification and centre of a pointed braided fusion category from Davydov–Nikshych (2013), §§5.1–5.2, the input to their computation of the Picard crossed module, which FusionExtensionsAndBrauerPicard §§1.7–1.10 plans. Rests on the README and the text read.

Scope: mainstream mathematics — the added statements are Proposition 5.1, Corollary 5.2, Lemma 5.4 and Proposition 5.8 of Davydov–Nikshych, Algebra & Number Theory 7 (2013), no. 6, 1365–1403 (venue verified from its Crossref record; text read in arXiv v1); the author of the pull request is not an author of the source.

## Filed text

Filed text: none found.

## Not verifiable

- The numbering of the published version of [DN]: only arXiv v1 was read, which is the version the README says its numbers follow.
- The description's sentences on its own validation run (the merge preview, the axiom reports, the finite controls). Its count of seven unresolved references was confirmed: one in this folder, six in the pull request's other folder.

Automatic checks set aside as false positives: the section check — its one line says that TensorMoritaAndCentres §1.3, cited by 2.3, is not in that roadmap's README on main. The section exists at the head of the open revision of TensorMoritaAndCentres, which the description names as a supplier that must merge first, and it states what 2.3 uses (the two α-induction functors for a braided finite tensor category and a finite exact module). The citation is to the roadmap by name and section and is correct once that revision is on main; nothing in this folder's text is wrong.

## Source issues

- **Misprint** in DN at Remark 5.9, equation (71), p. 25 (arXiv v1): the source says the form σ(a,b) is defined for x, y in A; it should be for a, b in A; affects nothing.

## For the human reviewers

- **Merge order.** `TauCetiRoadmap/ConcreteFusionCategories/README.md`, 2.3 (line 209) cites TensorMoritaAndCentres §1.3, which main lacks; the open revision of that roadmap named in the description adds it. Merging this first leaves the citation dangling.
- **Licence.** [DN] is cited by its published article with numbers following arXiv v1, the only text read (README reference entry); whether the published numbering agrees was not checked.
