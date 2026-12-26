# Review of TuraevViroStateSum (pull request #6681 at a90209d)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The small correction and the format note of the previous review are both repaired: the two relative move-connectivity targets of §0.2 now end at a skeleton carried onto the second by an ambient PL isotopy of M fixing ∂M pointwise, with the local moves leaving the skeleton unchanged near G, which is the form of Turaev–Virelizier §8.1, and §2.1 says how that endpoint gives equal boundary factors. There are no small corrections and no format notes. One fact is left for the human reviewers: the README's account of Turaev–Viro 1992, §6.4, and of Matveev, Theorem 1.2.5, could not be read by this review.

## Previous findings

- C01 — repaired: "with the final model carried onto the second by an ambient PL isotopy of M fixing ∂M pointwise" (§0.2, lines 156–158; the special-skeleton form at lines 163–166; moves "leave the skeleton unchanged near G", lines 114–116).
- N01 — repaired: "Only item 1 of Theorem 1.2.5 is used" (§0.2, line 140); the Matveev entry of the References reads "The ambient endpoint in §0.2 is a separate theorem target".
- Question on Corollary 6.4.C — answered in the text: §0.2 (lines 151–158) now gives the corollary as connectivity through collar 2-skeletons and sets the ambient endpoint as an additional target to prove; the account of the source itself stays unread (below).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 relative collar and special-skeleton targets (changed) | B³, G = ∅, P inside radius 1/2, Q its scaling by 3/2 | isotopy fixing ∂M pointwise: radial rescaling, identity on r = 1, carries P to Q with zero moves; the earlier collar-fixing reading gave no isotopy | true and unambiguous | none |
| §0.2 relative moves "supported in Int(M), unchanged near G" (added) | Turaev–Virelizier §8.1 | source: moves keep ∂P = G and preserve the skeleton near G; T1 adds an edge with endpoints in Int(M); isotopies keep ∂M pointwise and count as primary moves | README agrees with the source | none |
| §0.2 special relative target "MP and lune moves in the interior of M" (changed) | Turaev–Virelizier §8.1, G trivalent or empty | source: any two s-skeletons of (M,G) related by MP and lune moves away from G, L⁻¹ only when the union is a disk with compatible orientations; README lines 163–175 carry all three clauses | agrees | none |
| §2.1 independence under relative moves and isotopies (changed) | endpoint map h = time-one of an isotopy from the identity fixing ∂M | h has degree +1 on M; h restricted to ∂M is the identity, so G, its colours and H(Gᵒᵖ;−∂M)* are the same on both sides | the two tensors lie in one space with equal boundary factors | none |
| §0.2 closed target (wording around it changed) | S³, P and its mirror | endpoint isotopic to the identity, so orientation-preserving; TV_C(S³;P) = TV_C(S³;rP) only via naturality under r, as before | unchanged in substance | none |

The rows for untouched statements stand as in the previous review, of `e05b3f7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2, 2.1 | AlgebraicTopology §6.3 | yes | yes | homological orientation and fundamental classes |
| 0.2, 2.1 | DifferentialGeometry Layer 2 | yes | yes | orientations and the orientation double cover |
| 0.2, 2.1 | DifferentialGeometry §5.1 | yes | yes | the boundary interface, outward-first orientation |
| 0.2, 2.1 | GeometricTopology §§1.1, 1.3, 1.6 | yes | yes | collars, gluing, PL manifolds |
| 0.2 | GeometricTopology §1.7 | yes | yes | compact surfaces |
| 0.2, 2.1 | GeometricTopology §§11.1–11.3 | yes | yes | realization, PL structures in dimension three, smoothing |

- Source locators checked against the text: 2 (Turaev–Virelizier arXiv:1006.3501v5 §8.1 with Lemma 8.1, lines 1293–1338 of the extraction; §8.3, lines 1429–1460); both hold. The sampled §§0.2 and 2.1 are the only sampled sections the change touches.
- Library declarations opened at the pin: none; the change touches no Lean statement.
- Cross-roadmap citations resolved: 6 rows above, all on main; the `*Needs:*` lines of the changed sections are unchanged, and §2.1 lists §0.2, which its new sentence uses.
- Dependency check: `depcheck: 154 roadmaps, 794 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. The supplier-gap check and every other automatic check passed.
- Elaboration: `Suggested.lean` elaborates with no error and no warning; no `sorry`, no `set_option`; unchanged since `e05b3f7`. No change outside the folder; `metadata.toml` has `math.GT` and `core = true`.
- Pull request text: title and description read against this head; the second paragraph states the boundary-pointwise PL endpoint, the moves unchanged near the boundary graph and the use in §2.1, as the head has them; no sentence contradicted.
- Filed text: none found.

Overlap check: read CrossedModuleHomotopyStateSums, TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, GradedCentresAndHQFTComparison, ModularFunctorsAndAnomalyReconstruction (open) and DiagrammaticCoherence, TangentialBordism, BraidedFusionAndModularData (main); nothing shared (as in the previous review; the change adds no object and no layer).

Source independence: changed passages only: 4 passages compared with 1 source (Turaev–Virelizier §§8.1, 8.3), none shared; Matveev and Turaev–Viro 1992 could not be read; largest share Turaev–Virelizier; arrangement not compared again (no layer added, removed or reordered).

Research link: The state sum of Turaev–Viro (1992) and Barrett–Westbury (1996) in the skeleton form of Turaev–Virelizier (2010), whose Theorems 11.1–11.2 compare it with Reshetikhin–Turaev theory of the Drinfeld centre; rests on the README's sources and on the two texts read.

Scope: mainstream mathematics — Turaev–Viro, Topology 31 (1992) 865–902 (bibliography of the preprint read; publisher page not readable); Barrett–Westbury, Trans. Amer. Math. Soc. 348 (1996) 3997–4022 (journal reference on its arXiv record); Turaev–Virelizier arXiv:1006.3501 is a preprint restating these. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Turaev–Viro 1992, Corollary 6.4.C (p.887), the proof of Theorem 6.4.B (p.886) and §4.1 (p.877): the article resolves only to a closed publisher page, and the copy the description links was not accepted as a legal place by the sources service; the new sentences of §0.2 on what the corollary gives and on the isotopies in the proof of Theorem 6.4.B are unchecked against it. Turaev–Virelizier §8.1 quotes the corollary in the form the README gives.
- Matveev, second edition, Definition 1.2.3, Remark 1.2.4 and Theorem 1.2.5 item 1, printed p.15: closed publisher page; the README's paraphrase is unchecked.
- Ownership against open pull requests was checked for the five closest ones only.

## Source issues

- **Gap** in Turaev–Virelizier arXiv:1006.3501v5 at §7.4 (proof of Lemma 7.1), p. 20: the source says the polyhedra underlying two special skeletons of M are related by moves, and concludes that the skeletons are; it should say that the moves in M end at a skeleton ambient isotopic to the second, since a homeomorphism of polyhedra may extend to an orientation-reversing map of M; affects the proof.

## For the human reviewers

- Not tested: Matveev, Theorem 1.2.5, and Turaev–Viro 1992, Theorem 6.4.B and Corollary 6.4.C, on which the move-completeness targets of §0.2 rest, could not be read by this review; the description says the author read both passages.
- §0.2 sets the ambient endpoint of the closed and of the relative connectivity theorems as targets to be proved here; the only source read that states them is the preprint Turaev–Virelizier (Lemmas 7.1 and 8.1), whose proof of Lemma 7.1 has the gap listed under Source issues.
