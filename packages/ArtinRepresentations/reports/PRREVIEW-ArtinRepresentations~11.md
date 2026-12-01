# Review of ArtinRepresentations (pull request #3391 at 344f8b7)

**Verdict:** accepted

**Summary.** An incremental re-review of the 15 lines changed since `673e3d9`, and of the pull request's title and description. The earlier review had no finding; its two small corrections on the README are repaired correctly: the ramification citations now name Layer 2 and `hasseArf`, which exist where cited, and the transitive-group classification is credited by degree to the two roadmaps that state it. There is no finding. One small correction (the description gives an outdated diff size and does not mention these repairs) and one format note remain, neither blocking; a human has only the standing question of the publisher-only sources.

## C01 — The description gives the diff size of an earlier head and does not state the repairs made in this folder

A reader of the description expects, in this folder, nine relinked archived roadmaps and one cross-reference, and a diff of another size than the one shown.

- It says "a human should read the diff (20 files, 88 insertions, 59 deletions)". At this head the pull request is 20 files, 94 insertions and 69 deletions.
- It says "Each edit is traceable to one finding number, except six heading anchors noted under S7 and one comment line of `ExpanderGraphs/Suggested.lean`." In this folder the S7 row names nine links and the B2 row the §1.7 cross-reference; three further edits belong to neither. The *Needs:* line of §9.2 (lines 1669–1672) now cites the archived local-fields roadmap's Layer 2 and the declaration `hasseArf` in place of "Layer 3" and `HasseArf.lean`; the supplier contract (lines 2142–2144) cites Layer 2 (Hasse–Arf) and that roadmap's *From Tau Ceti* list in place of Layers 2, 3 and 4; and the two scope bullets on transitive groups (lines 1796–1797, 2216–2219) now credit the archived polynomial Galois groups roadmap for `n ≤ 5` and PolynomialGaloisGroupsPartIII Layer 1 for `6 ≤ n ≤ 11`. (The same sentence is also outdated for ArithmeticStatisticsPartV, where the S7 row names one link and the head rewrites a proof route and removes reference [91].)

The text that would be right: "(20 files, 94 insertions, 69 deletions)", and in the S7 row, after "`ArtinRepresentations` (9)": "there, beside the repaired links, the layer cited for Hasse–Arf becomes Layer 2 of the archived roadmap with the declaration `hasseArf`, and the scope bullets on the classification of transitive groups name the archived roadmap for `n ≤ 5` and PolynomialGaloisGroupsPartIII Layer 1 for `6 ≤ n ≤ 11`"; the sentence on traceability then lists these among its exceptions. No supplier is added: Part III is named in the scope section only.

## N01 — The §1.7 cross-reference is still missing from §9.1's *Needs:* line and from the supplier contract

§9.1 cites ArithmeticGaloisRepresentations §1.7 in its text (lines 1618–1619), but its *Needs:* line (line 1629, "§§1.4, 4.1") and that roadmap's entry in the supplier contracts (lines 2102–2117) do not list §1.7. Adding it to both would close it.

## Previous findings

- The review of `673e3d9` had no finding (no R-numbered remark). Its other remarks:
- C01 (stale layer ids and file name for local-fields ramification) — repaired: "`herbrand`, `hasseArf`; … Layer 2" and "Layer 2 (Hasse–Arf) and, among the results its *From Tau Ceti* contract lists, Frobenius of unramified extensions, the lower and upper filtrations with the Herbrand functions, and the tame quotient".
- C02 (transitive-group classification credited in every degree) — repaired: "for `n ≤ 5` (its Layer 6) and to its Part III for `6 ≤ n ≤ 11` (its Layer 1); neither states it above degree 11".
- C03 (description of an earlier head) — partly repaired: the file count and the ClassicalArithmeticCompletion sentences are now right; the insertion and deletion counts are again outdated (C01 above).
- N01 (§1.7 missing from *Needs:* and the contract) — not repaired: line 1629 still reads "§§1.4, 4.1" (N01 above).

## Verified sound

| Statement | Instances | Values computed on each side | Result; change |
|---|---|---|---|
| §9.2 *Needs:* Tau Ceti `hasseArf` (upper breaks of a finite abelian extension of local fields are integers) | `ℚ₂(ζ₈)/ℚ₂`, group `C₂ × C₂` | Lower groups: orders 4, 4, 2, 2, 1 at `i = 0..4`; lower breaks 1, 3; `φ(1) = 1`, `φ(3) = 1 + 2·½ = 2`: upper breaks 1, 2, integers. | Holds; pin `Herbrand/HasseArf/Abelian.lean:50`, hypothesis `IsAbelianGalois` in scope (line 46). |
| same, non-abelian control | totally ramified `Q₈`-extension of `ℚ₂` (Serre's example) | Lower breaks 1, 3 with orders 8, 2: `φ(3) = 1 + 2·(2/8) = 3/2`, not an integer. | Abelian hypothesis needed and present; none. |
| §9.2 *Needs:* local fields and ramification "Layer 2" | archived README headings | Layers 0, 1, 2; Layer 2 is "the Hasse–Arf theorem" (line 476, §2.3 line 537). | Resolves; none. |
| Supplier contract: Layer 2 and the *From Tau Ceti* list | archived README lines 151–289 | Unramified/Frobenius (185–192), tame (199–203, 219–221), lower numbering (206–215), Herbrand and upper numbering (222–233) all listed. | Each named item is there; none. |
| Scope: transitive classification, `n ≤ 5` archived roadmap, `6 ≤ n ≤ 11` Part III Layer 1 | degrees 5, 6, 11, 12 | Archived: `n ≤ 5` only (line 35), counts 1, 1, 2, 5, 5. Part III Layer 1 (line 97): 16, 7, 50, 34, 45, 8 for 6–11 (line 180); above eleven outside (line 652). | True in each degree; none. |
| "neither states it above degree 11" | degree 12 | Archived `numTransitiveGroups` is 0 above 5; Part III line 652 excludes degrees above eleven. | True; none. |
| §9.1 clause citing ArithmeticGaloisRepresentations §1.7 (unchanged since `673e3d9`) | *Needs:* line, contract | Line 1629: "§§1.4, 4.1"; contract lists §§1.4, 2.7, 3.1–3.6, 4.1, 4.4, 5.1, 5.3, 5.7. | §1.7 absent; N01. |

The rows of the previous review for untouched statements stand as in the previous review, of `673e3d9`.

- Record: 9 layers at the merge base, 9 at the head; no heading, layer or item removed or retitled; `Suggested.lean` unchanged since the merge base.
- Cross-roadmap citations resolved (4): archived LocalFieldsRamification Layer 2 and its *From Tau Ceti* list; archived PolynomialGaloisGroups scope and Layer 6; PolynomialGaloisGroupsPartIII Layer 1 and scope (on main); all three link targets exist at this head.
- Library declarations opened at the pin (1): Tau Ceti `TauCeti.LocalFieldsRamification.hasseArf`, `NumberTheory/LocalField/Herbrand/HasseArf/Abelian.lean:50`.
- Source locators: none of the changed lines carries a source locator; the 15 sampled targets lie in text the change neither touches nor affects (§9.1's changed clause was read in the previous round).
- Automatic checks: all pass at this head. Dependency check: `depcheck: 42 roadmaps, 357 edges, 0 problem(s)`; no UPWARD or CYCLE line. PolynomialGaloisGroupsPartIII is on main and is named in the scope section only, not as a supplier.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArtinRepresentations/Suggested.lean` gives 11 `declaration uses sorry` warnings and nothing else; the file is unchanged, so the signature comparison and the one-tactic probe of earlier rounds stand.
- Pull request text: title and description read against the head; diff size computed as 20 files, 94 insertions, 69 deletions; this folder 17 insertions, 13 deletions against the merge base.
- Changes outside the folder: only the seventeen other roadmap folders the pull request names as its own. No other open pull request changes this roadmap; it cites no id an open pull request drops.

Overlap check: read InductionRestriction, ZerosOfLFunctions, RiemannHypothesisStatementsAndConsequences, PadicExtensionFamilies, AutomorphicLFunctionsAndLocalFactors (open heads), ArithmeticGaloisRepresentations, NumberFieldArithmetic, GL2AutomorphicRepresentationsAndTransfer (main), as in the previous round; the third list is empty. The change adds no object. Classification of transitive groups: archived PolynomialGaloisGroups (`n ≤ 5`) and PolynomialGaloisGroupsPartIII (`6 ≤ n ≤ 11`), as the scope section now says; absolute irreducibility: ArithmeticGaloisRepresentations §1.7; conductors: ArithmeticGaloisRepresentations Layer 3; root numbers of Artin representations: this roadmap.

Source independence: changed passages only; 3 passages compared (the §9.2 *Needs:* line and the supplier-contract bullet with the archived LocalFieldsRamification README, the scope bullet with PolynomialGaloisGroupsPartIII's scope) with 0 external sources, none shared; the source the README cites most, `neukirch1999`, is publisher-only and was not read; no layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layer 8 states the weight-one dictionary of Deligne–Serre (1974) and the proved cases of Artin's conjecture; Layers 2–6 carry Artin's formalism, Brauer's continuation and Deligne's local constants. Rests on the README's summary and `deligneserre1974` §3.

## Not verifiable

- The publisher-only sources of the README (`neukirch1999`, Serre's *Linear Representations* and others) lie in untouched text and were not sought.
- Serre's `Q₈` example in the table was computed from the lower breaks as recalled from *Local Fields*, not read in the text.

## Source issues

- none

## For the human reviewers

- Not tested: `neukirch1999`, the source the README cites most, and Serre's *Linear Representations* (§7.7's locator) are publisher-only; no wording or arrangement comparison with them was possible.
