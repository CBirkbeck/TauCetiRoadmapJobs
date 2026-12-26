# Review of TuraevViroStateSum (pull request #6681 at e05b3f7)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: the closed and the two relative move-connectivity targets of §0.2 now ask for moves performed in M that end at a skeleton ambient isotopic to the second, which is what the independence of the skeleton in §1.2 needs, and the text no longer attributes that form to Matveev's theorem. There is one small correction (which collar the relative isotopy fixes) and one format note, neither blocking, one question for the author, and one fact for the human reviewers (two imported theorems could not be read by this review).

## C01 — In the two relative targets of §0.2, "with the chosen collar fixed pointwise" does not say which collar, and for a collar chosen independently of the skeletons the statement fails.

An implementer has to know what the final isotopy fixes. The collar-connectivity target (lines 153–155) and the relative special-skeleton target (lines 162–164) end at a skeleton "ambient isotopic to the second relative to the boundary … with the chosen collar fixed pointwise". The identification of the boundary part of the complement with `(∂M∖G)×[0,1)` (lines 100–102) belongs to each skeleton, so two skeletons need not agree in any one neighbourhood of ∂M. Instance: M = B³, G = ∅, P a special skeleton inside the ball of radius 1/2 and Q its image under scaling by 3/2; if the collar is `{r ≥ 0.6}`, a homeomorphism that is the identity there carries P′ onto Q only when P′ already equals Q there, and moves made away from the boundary never produce that. With the isotopy fixing ∂M pointwise, the two are isotopic with no move at all. Turaev–Virelizier §8.1 has the second form: isotopies keep the boundary pointwise and the moves leave the skeleton unchanged near G. (The wording comes from the previous report's suggested repair, which was loose on this point.)

Either form would make the sentence exact: "by an ambient isotopy of M fixing ∂M pointwise", or "fixing pointwise a collar of ∂M in which both skeletons are the product `G×[0,ε]`". Nothing downstream changes: §2.1 uses only that the resulting homeomorphism of pairs preserves orientation and is the identity on ∂M.

## N01 — "Printed p.16 was not obtained" (§0.2, lines 139–140, and the Matveev entry of the References) describes how the text was written.

A reader a year from now needs only "No later item of Theorem 1.2.5 is used"; the first half of each sentence can go.

## Questions for the author

- In §0.2 (lines 151–156) the parenthesis "(Turaev–Viro 1992, Corollary 6.4.C, p.887 …)" now closes a sentence that includes the ambient endpoint relative to the boundary. Does Corollary 6.4.C state its moves for collar 2-skeletons embedded in M up to ambient isotopy, or is it, like Matveev's theorem, a statement about the underlying polyhedra, in which case the sentence wants the same caveat as the closed target? I could not read the article (the publisher's page is closed to me).

## Previous findings

- R01 — repaired: "connected by 2↔3 moves performed on the embedded skeletons in the manifold, with the final skeleton carried to the second by an ambient isotopy of the manifold" (lines 126–128); relative forms at lines 153–155 and 162–164 (wording: C01).
- C01 — repaired: the description now reads "This pull request adds the three files of the roadmap folder".
- C02 — repaired: "The separate ribbon-category surgery theory, with its different normalization, belongs to ReshetikhinTuraevSurgeryInvariants and is not used here" (lines 452–454); the description calls it a scope boundary, not a merge dependency.
- N01 — repaired: "DifferentialGeometry Layer 2 and DifferentialGeometry §5.1" on the `*Needs:*` lines of §§0.2, 1.1 and 2.1.
- N02 — repaired: "*Needs:* §§1.2, 2.1–2.2; GeometricTopology §1.4" in §2.3.
- N03 — repaired: §2.2 (lines 380–385) names the eight declarations and says they are a linear-algebra sanity check that does not supply the geometric cylinder construction.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 closed special-skeleton target (changed) | S³, P and its mirror r(P) | final map isotopic to the identity, so orientation-preserving: `TV_C(S³;P) = TV_C(S³;rP)`; with naturality under r this is `TV_C(S³) = TV_C(−S³)`, true since r is a homeomorphism | true; gives §1.2 its independence | none |
| §0.2 hypothesis "same number of complementary balls" (changed sentence) | closed M, skeleton with b balls | 2↔3 move: V+1, E+2, F+1, χ(P) unchanged; χ(P) = χ(M) + b = b; so b equal is necessary; P is a spine of M minus b balls, the "same 3-manifold" of the abstract theorem | consistent | none |
| §0.2 formulation against Turaev–Virelizier | §7.1 (line 1064–1067), §7.4 (lines 1207–1216), §8.1 (lines 1308–1338) | source: moves on skeletons in M, ambient isotopies counted as moves; §7.4 passes through the underlying polyhedra; §8.1 isotopies keep ∂M pointwise | README's ambient form is the source's statement; its caveat on Matveev is right | none |
| §0.2 relative targets (changed) | B³, G = ∅, P and its scaling by 3/2, collar `{r ≥ 0.6}` | collar-fixing reading: P′ ∩ collar = ∅ ≠ Q ∩ collar, no isotopy; boundary-fixing reading: isotopic with zero moves | ambiguous as worded | C01 |
| §2.3 `*Needs:*` (changed) | closed bordism scalar | statement compares with `TV_C(M)` of §1.2; line now lists §1.2; no cycle (§1.2 needs §§0.1–1.1) | complete | none |
| §2.2 sentence naming the Lean declarations (added) | the eight names against the file | `CylinderSystem`, `stateSpace`, `cylinder_idempotent`, `cylinder_eq_self`, `imageMap`, `imageEquiv`, `imageEquiv_apply`, `imageEquiv_trans`: all eight declared, all proved, none else in the file | true | none |

The rows for untouched statements stand as in the previous review, of `dcfc60e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2, 1.1, 2.1 | AlgebraicTopology §6.3 | yes | yes | homological orientation and fundamental classes |
| 0.2, 1.1, 2.1 | DifferentialGeometry Layer 2 | yes | yes | orientations and the orientation double cover |
| 0.2, 1.1, 2.1 | DifferentialGeometry §5.1 | yes | yes | outward-first boundary orientation |
| 0.2, 2.1 | GeometricTopology §§1.1, 1.3, 1.6 | yes | yes | collars, gluing, PL manifolds |
| 0.2 | GeometricTopology §1.7 | yes | yes | compact surfaces |
| 0.2, 2.1 | GeometricTopology §§11.1–11.3 | yes | yes | realization, PL structures in dimension three, smoothing |
| 2.3 | GeometricTopology §1.4 | yes | yes | connected sum |

- Source locators checked against the text: 3 (Turaev–Virelizier arXiv:1006.3501v5 §7.1 with Lemma 7.1, §7.4, §8.1 with Lemma 8.1); all hold. The sampled §0.2 is the only sampled section the change touches in substance.
- Library declarations opened at the pin: none new; the change touches no Lean statement.
- Cross-roadmap citations resolved: 7 rows above, all on main.
- Dependency check: `depcheck: 143 roadmaps, 709 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with no error and no warning; it has no `sorry` and no `set_option`, and is unchanged since `dcfc60e`. No change outside the folder; `metadata.toml` has `math.GT` and `core = true`.
- Pull request text: title and description read against this head; no sentence contradicted, the addition of the folder and the non-dependency on ReshetikhinTuraevSurgeryInvariants are stated.
- Filed text: none found.

Overlap check: read CrossedModuleHomotopyStateSums, TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, GradedCentresAndHQFTComparison, ModularFunctorsAndAnomalyReconstruction (open) and DiagrammaticCoherence, TangentialBordism, BraidedFusionAndModularData (main); nothing shared (as in the previous review; the change adds no object and no layer).

Source independence: changed passages only: 3 passages compared with 1 source (Turaev–Virelizier §§7.1, 7.4, 8.1), none shared; Matveev and Turaev–Viro 1992 could not be read; largest share Turaev–Virelizier; arrangement not compared again (no layer added, removed or reordered).

Research link: The state sum of Turaev–Viro (1992) and Barrett–Westbury (1996) in the skeleton form of Turaev–Virelizier (2010), whose Theorems 11.1–11.2 compare it with Reshetikhin–Turaev theory of the Drinfeld centre; rests on the README's sources and on the two texts read.

Scope: mainstream mathematics — Turaev–Viro, Topology 31 (1992) 865–902 (bibliography of the preprint read; publisher page not readable); Barrett–Westbury, Trans. Amer. Math. Soc. 348 (1996) 3997–4022 (journal reference on its arXiv record); Turaev–Virelizier arXiv:1006.3501 is a preprint restating these. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Matveev, second edition, Definition 1.2.3, Remark 1.2.4 and Theorem 1.2.5 item 1, printed p.15: the book resolves only to a closed publisher page, so the README's paraphrase of item 1 and its account of what the Remark says are unchecked.
- Turaev–Viro 1992, §4.1, Theorem 6.4.B and Corollary 6.4.C with their pages: the article resolves only to a closed publisher page (see the question above).
- Ownership against open pull requests was checked for the five closest ones only.

## Source issues

- **Gap** in Turaev–Virelizier arXiv:1006.3501v5 at §7.4 (proof of Lemma 7.1), p. 20: the source says the polyhedra underlying two special skeletons of M are related by moves, and concludes that the skeletons are; it should say that the moves in M end at a skeleton ambient isotopic to the second, since a homeomorphism of polyhedra may extend to an orientation-reversing map of M; affects the proof.

## For the human reviewers

- Not tested: Matveev, Theorem 1.2.5, and Turaev–Viro 1992, Corollary 6.4.C, on which the move-completeness targets of §0.2 rest, could not be read by this review; the description says the author read both passages.
- §0.2 (lines 137–139) sets the ambient form of the closed connectivity theorem as a target to be proved here; the only source read that states it is the preprint Turaev–Virelizier, Lemma 7.1, whose proof has the gap listed under Source issues.
