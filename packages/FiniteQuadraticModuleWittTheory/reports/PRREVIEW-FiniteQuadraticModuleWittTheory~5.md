# Review of FiniteQuadraticModuleWittTheory (pull request #6418 at 871301d)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and this head repairs its two small corrections and two format notes without introducing a new problem. The two corrected docstring locators of `Suggested.lean` were read against the source and now point at the passages that state what they are attached to; no statement changed. There are no small corrections and no format notes; one point is left for the human reviewers.

## Previous findings

- C01 — repaired: the docstrings now read "DGNO §A.7.1 and Lemma A.32: isometric isotropic reductions" and "derived from DGNO §A.7.1, Remark A.34 and the proof of Lemma A.35"; both match the source (below).
- C02 — repaired: the description names no commit id; it says "fresh build and review belong to the current head" and describes this folder's three repairs as the head has them.
- N01 — repaired: §1.2 reads "the quotient type and this map are README targets, not declarations of `Suggested.lean`."
- N02 — repaired: the *Needs:* line of §2.2 reads "§§0.1, 1.1–1.2; Mathlib roots of unity, torsion units and algebraically closed fields; the native quadratic/polar pairing API."

## Verified sound

The change alters no statement: two docstrings, one sentence of §1.2 and one *Needs:* line. The rows are for the statements the changed text cites.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `wittEquivalent_iff_isMetabolic` (docstring locator changed) | A=B=(ℤ/3, x²/3); A=(ℤ/3, x²/3), B=(ℤ/3, 2x²/3) | first: diagonal of A⊕(−B) has q=(x²−x²)/3=0, order 3, 3²=9, metabolic; equivalent by trivial subgroups. Second: q=(x²+y²)/3 vanishes only at 0 (−1 a nonresidue mod 3), not metabolic; values {1/3} against {2/3}, not equivalent | true/true and false/false | none |
| `WittEquivalent` (docstring locator changed) | DGNO §A.7.1 and Lemma A.32 against the Lean body | source: equivalent iff isomorphic quotients H⊥/H for isotropic H; Lean: an isometry between `orthogonalQuotient`s of quadratic-isotropic H, K | the same relation | none |
| §2.2 *Needs:* §0.1 | the sentence of §2.2 on the metric-group Witt group | it uses "the same isotropic-reduction relation … as §§0.1–1.1"; §0.1 precedes §2.2 and needs only the library | the edge is used, and creates no cycle | none |

The rows for the untouched statements stand as in the previous review, of `c41bff4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ConcreteFusionCategories §2.1 | yes, on main ("2.1 Abelian cocycles and quadratic forms") | yes: the pre-metric groups | terminology only, as the scope section says |
| 2.2 | BraidedFusionWittAndCores §3.2 | yes, in this pull request | consumer: its *Needs:* cite §§1.1, 2.1–2.2 here | not a supplier |

- Source locators checked against the text: 5, all in DGNO (§A.7.1 with the sentence defining equivalence, DGNO line 3809; Lemma A.32, line 3811; Definition A.33, line 3822; Remark A.34, line 3826; Lemma A.35 with its proof, lines 3832–3840). The proof of Lemma A.35 has the two diagonal Lagrangians the criterion is derived from; §A.7.1 has the inverse class and the definition of the relation.
- Seeded sample: 1.1, 1.2 and 2.2 fall in the changed passages and were checked there; 0.1 and 2.1 are untouched.
- Library declarations opened at the pin: none new; the changed passages name none.
- Cross-roadmap citations resolved: 2 (table above).
- Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else. Automatic checks: all passed.
- Dependency check: `depcheck: 39 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- No change outside the pull request's own roadmap folders.
- Pull request text read against the head: the sentence on this folder ("corrects its two Suggested.lean source locators, uses timeless carrier wording and restores the §0.1 dependency of §2.2") agrees with the diff.

Overlap check: read IntegralLattices, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, BraidedFusionWittAndCores; the arithmetic Witt group is owned here, pre-metric groups and pointed braided categories by ConcreteFusionCategories §2.1, the categorical map by BraidedFusionWittAndCores §3.2; nothing shared.

Source independence: changed passages only: 4 passages (two docstrings, the sentence of §1.2, the *Needs:* line of §2.2) compared with 1 source (DGNO), none shared; largest share DGNO, as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The Witt group of metric groups of Drinfeld–Gelaki–Nikshych–Ostrik (2010, Appendix A.7), which Davydov–Müger–Nikshych–Ostrik (2013, Proposition 5.17) embed in the Witt group of nondegenerate braided fusion categories; on the lattice side, Nikulin's discriminant forms via IntegralLattices. Rests on the README's sources, both read.

Scope: mainstream mathematics — headline targets are in Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Mathematica 16 (2010), and Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 677 (2013); both venues verified from the DOI registry records. No cited author matches the pull request's author. The lowest rung is the library's finite quadratic modules.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Licence.** The README's last line (line 245) gives a contributor's personal email address and credits two AI tools; whether an email address belongs in a published roadmap is yours to decide.
