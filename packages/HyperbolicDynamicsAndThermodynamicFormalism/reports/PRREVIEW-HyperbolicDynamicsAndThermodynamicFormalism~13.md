# Review of HyperbolicDynamicsAndThermodynamicFormalism (pull request #6303 at f38aa10)

**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines changed since `ca3a4ca`, together with the pull request's title and description. The two new locators into Smale's paper were read at their printed pages and support what they are cited for, the new citation of PoincareBendixson §2.7 resolves to a section that states what §8.10 uses, and the title and description agree with this head; there is no finding, so the change is accepted. Two small corrections remain, neither blocking: the list of consumers omits a use that this pull request adds, and the older line-number locators are still in the text. Nothing is left for the human reviewers.

## C01 — The Downstream consumers list omits the use of §6.9 by SubadditiveAndMultiplicativeErgodicTheorems §5.6

A reader of this README cannot see that §6.9 has a consumer outside the roadmap. The consumer entry (line 1182) says that SubadditiveAndMultiplicativeErgodicTheorems §5.7 imports §§7.8, 7.12 and 8.9. At this head §5.6 of that roadmap also defines its stable sets W^s_a(x) as the exponential stable sets W^s_exp(x) of §6.9 and takes from it that membership is an equivalence relation (its README, lines 907–916, its *Needs:* line 960 and its contract, line 1479), and the description says that roadmap takes four sections from this one. Add to the entry: "and §5.6 imports §6.9's exponential stable sets, for the stable sets of the elements of an action".

## C02 — Untouched text: sources are still cited by line numbers of a text extraction

Carried from the previous review, and for a separate pull request. Locators such as "(Smale1967, Part I, Section 1.3, lines 381–473)" in §7.1 (line 437) and §9.1 (line 916) name lines of a plain-text extraction, which a reader holding the published paper cannot resolve. The locators this change adds are in the right form (theorem number and printed page), and the References entry of Smale1967 now gives Section 1.3 without line numbers; the same replacement is wanted for the older ones.

## Previous findings

The previous report (of `ca3a4ca`) had no finding; its five small corrections stand as follows.

- C01 — repaired: the description now says "The roadmap gains two suppliers, each with a contract: ComplexManifolds §§1.1–1.2 (realification, for §8.15) and PoincareBendixson §§2.7 and 2.9".
- C02 — repaired: the description lists §8.8 and §8.10 with §8.14 and §8.15 among the targets that definitions rely on, and says "each new definition gives sanity checks".
- C03 — repaired: the *Needs:* line of §8.10 reads "PoincareBendixson §2.7; Layers 7.1, 7.2, 8.4, 8.5"; the contract heading is "§§2.7, 2.9" with a paragraph on §2.7; the Layer 8 Dependencies name both.
- C04 — repaired: §8.8 cites Smale1967, Theorem (7.3) of Part I, p. 781, and Section II.2, p. 798; §8.14, §8.15 and the persistence item of §8.10 each say that they follow no source and are derived here.
- C05 — not repaired: "(Smale1967, Part I, Section 1.3, lines 381–473)" is still at lines 437 and 916; restated as C02 above, not blocking.

## Verified sound

| Target | Instances tried | Statement side | Computed on the instance | Result |
|---|---|---|---|---|
| §8.8, first item, against Smale1967 (7.3) | cat map A = (2 1; 1 1), x = 0 | W^s(0) an injectively immersed line tangent to E^s_0, the set of y with d(f^n y, f^n 0) → 0 | eigenvalue (3 − √5)/2 ≈ 0.382, direction (1, −(1 + √5)/2); source clauses (a) and (e) give the same set and tangent space | holds |
| §8.8, fourth item, against Smale1967 Section II.2 | suspensions of A and of −A, closed orbit through 0 | quotient by (v, y) ∼ (v − T, g^T y): cylinder or Möbius band | g^T on W^s(p) is multiplication by 0.382 (orientation kept, cylinder) or by −0.382 (reversed, Möbius band); source names both cases | holds |
| §8.10, Λ_U(f') against PoincareBendixson §2.7 | g_b(x) = 2x + b, U = (−1, 1) | {y : g_b^n y ∈ U for all n ∈ ℤ} = set of points on a ℤ-indexed orbit in U | g_b^n x = −b + 2^n(x + b), bounded for n → ∞ iff x = −b; in U iff \|b\| < 1; a bijection has one full orbit per point, so the two sets agree | holds |

The rows for every other statement stand as in the previous review, of `ca3a4ca`; the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.10 (*Needs:* and statement) | PoincareBendixson §2.7 | yes, added by this pull request (its README, line 554) | yes | `maximalInvariantSet f S` by ℤ-indexed orbits in S, for any map of a topological space |
| Layer 8 Dependencies | PoincareBendixson §§2.7, 2.9 | yes | yes | §2.9 unchanged since the previous review; the change to that README since `ca3a4ca` touches §2.8's remarks only |
| Supplier contract §§2.7, 2.9 | PoincareBendixson §§2.7, 2.9 | yes | yes | the contract's wording of §2.7 matches the section; its reduction for a bijective f is immediate |

- Source locators checked against the text: 2, both new. Smale1967 line 1306 carries the printed page 781 and lines 1309–1321 Theorem (7.3) (injective immersion, image the points with d(f^m x, f^m y) → 0, tangent space E^s at points of Λ); line 1976 carries the printed page 798 and lines 1984–1994, in the section headed II.2 (line 1968), the stable manifold of a hyperbolic closed orbit as a 1-1 immersed cell bundle over the circle. The References entry of Smale1967 gives the same places.
- Seeded sample: of its targets only §8.15 falls in a changed passage; the sentence added there cites no source, so no locator was to be checked.
- Library declarations opened: none new; the change names no library declaration that the previous review did not open.
- Cross-roadmap citations resolved: 3 (table above); none missing. The use of §6.9 by SubadditiveAndMultiplicativeErgodicTheorems §5.6 was read on both sides (C01).
- Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass. The pull request changes no file outside the folders it owns.
- Elaboration of `Suggested.lean` (unchanged): 16 `sorry` warnings, no error, no `set_option`.
- Title and description against this head: 61 new sections counted in the table (6 + 10 + 14 + 10 + 2 + 7 + 1 + 11), 14 of them in this roadmap, matching the 14 section headings added; the two supplier sentences, the Smale1967 References sentence, the §6.3, §10.1 and Layer 7 sentences and the list of targets agree with the head; no sentence about this roadmap is contradicted and no change to it is left unstated.
- Overlap check: read ClassicalErgodicTheory, PeriodicPointsOfHyperbolicToralAutomorphisms, HolderMapsBetweenManifolds, RiemannianGeometry, HartmanGrobmanTheorem; nothing shared. The one other open pull request that touches this folder merges cleanly with this one.
- Source independence: changed passages only; 2 passages compared with 1 source (Smale1967), none shared beyond the standard term "generalized Möbius band"; the three other added sentences cite no source; largest share as counted in the previous review, BowenRuelle1975, 46 of 133 mentions; arrangement not compared, since no layer is added, removed or reordered.
- Research link: §8.11's homoclinic relation is the one by which Buzzi, Crovisier and Sarig (2022) organise measures of maximal entropy of surface diffeomorphisms (BCS2022 lines 92–95); §§2.1 and 10.3 concern the flows of Tsujii and Zhang (2023). Rests on the README's Downstream consumers and on BCS2022.

## Not verifiable

- KatokHasselblatt1995, Bowen1975, FH2019, Walters1982, Newhouse1989, BowenWalters1972 and HirschPalisPughShub1970 are recorded as uncertified and were not read; no changed passage adds a locator into them.
- Smale1967 states Theorem (7.3) without a proof and refers the closed-orbit case to another paper; the README cites the two places for the statements only and gives its own route, which was reviewed at `ca3a4ca` and is unchanged.
- The description's statements about how it was checked (second readings, counts of the tree-wide graph of needs) have nothing in the pull request to compare with; the part of the description after the point where its quoted text is cut was not read.

## Source issues

- none

## For the human reviewers

- none
