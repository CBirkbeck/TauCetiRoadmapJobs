# Review of DistinctDistances (pull request #7280 at 10d2611)
**Verdict:** accepted

**Summary.** An incremental re-review of 14 changed lines since `70d7067`, with the title and description read against this head: accepted, with no findings. The change writes six proposed lemma names of §§1.1, 2.2, 2.3 and 3.1 as the statements they stood for and cites §1.1 in words in the route of §4.2; each statement was recomputed and none changed. The description now states this folder's change correctly. Three small corrections remain, one to the title and two in untouched text; none blocks, and nothing is left for a human to decide.

## C01 — The title and the opening sentence count fifteen roadmaps, but the pull request changes sixteen roadmap folders.

A reader of the title does not learn that `DistinctDistances` is changed as well: it is not one of the fifteen folders of the table, and the paragraph on it near the end does not say that it is a sixteenth folder. The diff against `main` touches sixteen folders under `TauCetiRoadmap/` (the fifteen of the table and `DistinctDistances`). The paragraph would open: "A sixteenth folder, `DistinctDistances`, which cites two of these roadmaps, changes in three lines of its supplier contracts: …"; the title may stay if the description says so.

## C02 — Untouched text: README, Exact supplier contracts, "From PolynomialMethodInCombinatorics" (lines 632–633), says 3.1 is implemented by a Tau Ceti declaration that is only the dimension count it uses.

An implementer of §3.2 who looks for the polynomial of low degree vanishing on a finite set is sent to the wrong declaration. The line says 3.1 and 3.3 are "both implemented by the Tau Ceti declarations above", which are `TauCeti.finrank_restrictTotalDegree` and `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero`. At the pin, PolynomialMethodInCombinatorics 3.1 itself is `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero` (`TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.lean`), and its 3.3 is `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` (`TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`). Naming these two under "From Tau Ceti" would point the reader to the theorems used.

## C03 — Untouched text: README, Scope and ownership (lines 579–580), lists incidence bounds for points and lines in ℝ³ as not treated, but §3.1 states one.

A reader checking ownership gets two answers. `incidences_lines_le` in §3.1 (line 294) bounds `incidences S 𝔏` for points and lines of `ℝ³` by `C (#S^(2/3) L^(2/3) + #S + L)`, and line 554 says this roadmap owns incidences of lines in `ℝ³` by projection. The excluded object is presumably the refined incidence bound with at most `B` lines in any plane, whose rich-point form is §3.4. If so, the sentence would name that bound instead.

## Previous findings

The review of `70d7067` had no finding (no R item). Its other remarks:

- C01 (description) — repaired: "`DistinctDistances` changes in three lines of its supplier contracts: repairs of PolynomialPartitioningAndIncidences and LinesOnSurfacesInThreeSpace had removed three names that it still cited".
- C02 — not repaired: untouched; written again above as C02.
- C03 — not repaired: untouched; written again above as C03.
- N01 — repaired: the six names are gone from lines 66–69, 197, 228, 300 and 528; each is replaced by its statement, and the route of §4.2 cites "the invariance of `distinctDistances` under isometries (§1.1)".

## Verified sound

| statement | instances tried | values computed (roadmap / check) | result | change |
|---|---|---|---|---|
| 1.1 empty iff `#P ≤ 1` | P = ∅, {0}, {0,1} | offDiag has 0, 0, 2 pairs; distance sets ∅, ∅, {1} | holds both ways | label dropped only |
| 1.1 `distinctDistances P ⊆ distinctDistances P'` for `P ⊆ P'` | P = {0,1,3}, P' = P ∪ {4} in ℝ | {1,2,3} ⊆ {1,2,3,4} | holds; same statement as the former name | label replaced by statement |
| 1.1 an isometry preserves `distinctDistances` | P = {0,1,3}, z ↦ z + 5; z ↦ −z | image {5,6,8}: {1,2,3}; image {0,−1,−3}: {1,2,3}; isometry injective, so `p ≠ q` kept | holds | label dropped only |
| 2.2 `(p, q) ↦ esLine p q` injective | (0,2) against (2,0); general | both through (1, 0); directions (i, 1) and (−i, 1) differ; point at t = 0 gives p + q, direction with last entry 1 gives q − p | holds; `#(esLines P) = N²` consistent (16 for the unit square) | label dropped only |
| 2.3 `esLine p q`, `esLine p q'` disjoint, not parallel for `q ≠ q'` | p = 0, q = 2, q' = 2i | equal height t forces (q − q')(1 + it)/2 = 0, impossible; directions (i,1), (−1,1) not proportional | holds | label dropped only |
| 3.1 `P_{k+1}(𝔏) ⊆ P_k(𝔏)`, `P_k(𝔏') ⊆ P_k(𝔏)` | three concurrent lines; drop one | P₃ = P₂ = {x}; after dropping, P₂ = {x} ⊆ {x}, P₃ = ∅ ⊆ {x} | holds ("at least k lines", line 48) | label replaced by "also" |
| 4.2 route, second statement | N = 2 in `EuclideanSpace ℝ (Fin 2)` | one distance: 1 ≥ 2c/log 2 for c ≤ 0.347; transfer needs only the isometry invariance of §1.1, which the *Needs:* line lists | holds | cites §1.1 in words |

The rows for untouched statements stand as in the previous review, of `70d7067`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 *Needs:* (line 265) | LinesOnSurfacesInThreeSpace §1.1 | yes, at this head | yes: restriction to a line | supplier text unchanged since `70d7067` in these sections |
| §2.3 *Needs:* (line 265) | LinesOnSurfacesInThreeSpace §1.2 | yes | yes: `Z(L) ⊆ Z(P)` iff `L ∣ P` (its line 125) | |
| §2.3 *Needs:* (line 265) | LinesOnSurfacesInThreeSpace §1.3 | yes | yes: the Bézout bound for lines | |
| §2.3 *Needs:* (line 265) | LinesOnSurfacesInThreeSpace §2.1 | yes | yes: a point on three lines of `Z(P)` is critical or flat (its line 236) | |
| §3.1 *Needs:* (line 312) | PolynomialPartitioningAndIncidences §3.1 | yes | yes: `incidences` and degrees of freedom | folder unchanged since `70d7067` |
| §3.1 *Needs:* (line 312) | PolynomialPartitioningAndIncidences §3.2 | yes | yes: the incidence theorem for lines | |
| §3.1 *Needs:* (line 312) | PolynomialPartitioningAndIncidences §3.3 | yes | yes: the rich-point bound `C (n²/r³ + n/r)` | |

- Source locators checked in this round: 0 new; the change alters no locator and no statement, and the seeded sample falls in the changed passages only at statements whose locators (Guth–Katz, Propositions 2.7 and 2.8, Theorems 4.6 and 1.1) the previous reviews read.
- Library declarations opened at the pin: none new; the change names no library declaration.
- Cross-roadmap citations resolved at this head: 7 (the rows above). Since `70d7067` LinesOnSurfacesInThreeSpace changed in one *Needs:* line of its §4.3 route only; PolynomialPartitioningAndIncidences did not change.
- Fingerprints: the record calls the five changed units (1.1, 2.2, 2.3, 3.1, 4.2) editorial; each was read at the base and at this head, and each change drops or rewords a label with the hypotheses and conclusions unchanged. Editorial is right.
- Record: no heading, layer id or Lean declaration is removed, renamed or added; `metadata.toml` reads `math.CO` with `core = true`. No file outside the pull request's own folders and its fingerprint record changes.
- Dependency check: `depcheck: 64 roadmaps, 228 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean`, unchanged, elaborates with 15 `sorry` warnings and nothing else. Every automatic check passed.
- Title and description: the paragraph on `DistinctDistances` agrees with the diff (three contract lines; six names in §§1.1, 2.2, 2.3, 3.1; the route of §4.2); "No section id and no `*Needs:*` id is renumbered" holds for this folder; the count of roadmaps is C01.

Overlap check: read LinesOnSurfacesInThreeSpace, PolynomialPartitioningAndIncidences and PolynomialMethodInCombinatorics. Lines in one zero set belong to LinesOnSurfacesInThreeSpace; partitioning, sign classes and planar incidences to PolynomialPartitioningAndIncidences; polynomials vanishing on finite sets and along lines to PolynomialMethodInCombinatorics. Incidences in ℝ³, degree reduction for families of lines and the Elekes–Sharir framework belong to DistinctDistances. No open pull request changes this roadmap.

Source independence: changed passages only. 7 passages compared with 1 source (Guth–Katz, arXiv v3); they are single statements of a dozen words that the mathematics forces, none shared. Largest share Guth–Katz, 18 of 26 locators, as counted by an earlier review. Contents not compared, because the change adds, removes and reorders no layer.

Research link: Layers 2–4 are the Elekes–Sharir reduction (Elekes–Sharir 2011) and the incidence theorems for lines in ℝ³ (Guth–Katz 2015, Theorems 2.10 and 4.5), by which Guth and Katz prove the N/log N bound for Erdős's distinct distances problem; this rests on the README summary and Guth–Katz §§2–4.

Scope: mainstream mathematics — the headline targets are stated in Guth–Katz, Ann. of Math. 181 (2015) 155–190, and Elekes–Sharir, Combin. Probab. Comput. 20 (2011) 571–608, both confirmed from their Crossref DOI records; the change adds no target or source, and no cited author is the pull request's author.

## Not verifiable

- none

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in Guth–Katz (arXiv:1011.4105v3) at the proof of Lemma 2.9, p. 9: the source says `V · ∇f` has degree 2 because `f` has degree 2; it should be degree at most 3, since `V` has quadratic entries and `∇f` linear ones, so five lines do not give the conclusion directly; affects the proof.

## For the human reviewers

- none
