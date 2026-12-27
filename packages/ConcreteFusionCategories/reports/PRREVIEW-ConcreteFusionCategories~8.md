# Review of ConcreteFusionCategories (pull request #6862 at 7c57c2a)
**Verdict:** needs changes

**Summary.** Needs changes: this folder is unchanged since the previous review, so its one finding stands. Section 2.3 still takes the two α-induction functors from TensorMoritaAndCentres §1.3, a section main does not have. There are no small corrections and no format notes. The merge coordination and the published-version numbering of [DN] remain for the human reviewers.

## R01 (P1) — Section 2.3 requires a supplier section that main does not have

An implementer of 2.3 cannot resolve its prerequisite. In `TauCetiRoadmap/ConcreteFusionCategories/README.md`, the needs line of 2.3 (line 209) reads “TensorMoritaAndCentres §§0.2, 1.3”, and the supplier contract (line 439) says “TensorMoritaAndCentres §1.3 supplies the two α-induction functors”. On main, Layer 1 of `TauCetiRoadmap/TensorMoritaAndCentres/README.md` ends with “1.2 The double-dual comparison” (line 75); Layer 2 starts at line 86. Section 1.3, “Braided actions and the two induction functors”, exists only at the head of the open revision #6631 (its README line 181). The check of section needs reports the citation as unresolved at this head, as it did at the previous one.

The description names #6631 as a predecessor, which is accurate, but a roadmap already on main may take suppliers only from main and the pinned libraries, and no commit since the previous review touches this folder. The repair is unchanged: rebase after #6631 has reached main and recheck the citation, or add the general α-induction section to TensorMoritaAndCentres in this pull request, at the end of its Layer 1, coordinated with #6631 so that the section has one owner.

## Previous findings

- R01 — not repaired: line 209 still reads “TensorMoritaAndCentres §§0.2, 1.3”; main's TensorMoritaAndCentres Layer 1 still ends at §1.2. Written again above as R01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.3 α-induction characters b↦β(b,−), b↦β(−,b)⁻¹ (cited by the changed FusionExtensionsAndBrauerPicard §1.7; touched by R01) | B=C₄, β(x,y)=i^(xy), q(a)=i^(a²) | α⁺(1)(1)=i; α⁻(1)(1)=i⁻¹=−i; quotient i²=−1; b_q(1,1)=q(2)/q(1)²=1/(−1)=−1 | distinct, quotient equals b_q | R01 (supplier only) |
| same, symmetric degenerate case | B=C₂, β(x,y)=(−1)^(xy) | α⁺(1)(1)=−1; α⁻(1)(1)=(−1)⁻¹=−1; β(1,1)β(1,1)=1 | the two coincide, as they must when β·βᵗ=1 | none |
| §2.3 exact sequence 1→B̂→Aut→A/B→1 | A=C₄, B=C₂; B=0; B=A | orders 2·2=4; 1·4=4; 4·1=4 | consistent with rank \|A/B\| and \|B̂\|=\|B\| | none |

The rows for untouched statements stand as in the previous review, of `0171cef`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | TensorMoritaAndCentres §0.2 | yes, main (line 52) | yes: module functors and bimodules | unchanged |
| 2.3 | TensorMoritaAndCentres §1.3 | absent on main; present at the head of #6631 (line 181) | yes at the open head only | R01 |
| 2.3 | CohomologyOfGroups §6.1 | yes, main | yes: normalized cochains | unchanged |

- Change since `0171cef`: 0 lines in this folder. Outside it, 5 lines of `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/README.md` (a source locator in its §1.7 and “even order” in a Check of its §1.9), the pull request's second declared folder, reviewed separately; its citation “ConcreteFusionCategories §§2.1, 2.3” still resolves at this head (headings at 2.1 and 2.3 present). No other file outside the two folders changes.
- Source locators checked: none new; no source, target or layer was added in this folder.
- Dependency output: `depcheck: 180 roadmaps, 1074 edges, 0 problem(s)`; no UPWARD or CYCLE.
- Section output: `UNRESOLVED: TauCetiRoadmap/ConcreteFusionCategories/README.md:209: TensorMoritaAndCentres §1.3: not in the README`; `sections: 1 finding(s) against 0d4dfa08a2e7 (CYCLE, UNRESOLVED and HELD block)`. This is R01.
- Elaboration: `lake env lean` on `Suggested.lean` exits with no output (no error, no warning); the file has no named declaration, so no one-tactic or signature probe applies.
- Record: 5 layers at the merge base, 5 at the head; none removed or retitled; headings 2.3 and 2.4 added. No unit changes fingerprint.
- Pull request text: the title and description describe this head (the two documentation points of the last commit, the supplier #6631 still open, §1.3 absent from main); nothing in them is contradicted by the head.
- Filed text: none found.

Overlap check: read TensorMoritaAndCentres (main and #6631), FusionExtensionsAndBrauerPicard (main and this head), BraidedFusionWittAndCores (#6418); nothing shared: the pointed module and centre coordinates are owned here, the Picard computation by FusionExtensionsAndBrauerPicard, the general α-induction section by #6631. #6810 also changes this roadmap and merges cleanly with this head.

Source independence: changed passages only; the folder has no changed passage, so no passage was compared; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: 2.3–2.4 are the module classification and centre of a pointed braided fusion category from Davydov–Nikshych (2013), §§5.1–5.2, the input to their computation of the Picard crossed module, which FusionExtensionsAndBrauerPicard §§1.7–1.10 plans. Rests on the README and the text read.

Scope: mainstream mathematics — the added statements are Proposition 5.1, Corollary 5.2, Lemma 5.4 and Proposition 5.8 of Davydov–Nikshych, Algebra & Number Theory 7 (2013), no. 6, 1365–1403 (venue verified from its Crossref record; text read in arXiv v1); the author of the pull request is not an author of the source.

## Filed text

Filed text: none found.

## Not verifiable

- Published [DN] numbering: the earlier reviews read arXiv v1; nothing in this head reopens the comparison with the published article.
- The description's merge-preview and earlier build runs were not reproduced; this review checks this head against main and its pins.

## Source issues

- none

## For the human reviewers

- **Merge order.** `TauCetiRoadmap/ConcreteFusionCategories/README.md`, 2.3 (line 209) cites TensorMoritaAndCentres §1.3, which main lacks; the open revision #6631 named in the description adds it. Merging this first leaves the citation dangling.
- **Licence.** [DN] is cited by its published article with numbers following arXiv v1, the only text read (README reference entry); whether the published numbering agrees was not checked.
