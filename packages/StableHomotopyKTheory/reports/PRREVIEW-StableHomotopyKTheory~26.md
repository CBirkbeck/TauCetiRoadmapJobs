# Review of StableHomotopyKTheory (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 116 lines changed since `45a4865`. All of them come from merging `main` into the branch (the new §7.35, the bullet moved from §6.1 to §6.2, a pinned declaration renamed, the removed citations of a roadmap that does not exist); the pull request's own change to this folder is still §4.24a with its two list sentences and two references, word for word as previously reviewed. No finding. Accepted, with three small corrections carried from the previous review (the `*Needs:*` line of §4.24a, a missing locator, a scope sentence), none blocking; the fourth earlier correction is repaired. For the human reviewers: the decision on published theorems was applied, and Arlettaz's survey still could not be read.

## C01 — The `*Needs:*` line of §4.24a omits what steps (i)–(iii) of its route use

An implementer who follows the route (README line 1743) meets two inputs the `*Needs:*` line (line 1747) does not name. Step (ii) runs "the Serre exact sequences of the Postnikov fibrations": that is DGFloer Layer 1 item 2, which eleven other `*Needs:*` lines of this README name and this one does not. Step (i), that Lᵢ₋ₙ kills Hᵢ(K(G,n);ℤ) for every abelian group G and 2≤n<i<2n, is the heaviest input of the section and is stated by no roadmap; the text says (i) is "cited from the published proof", which leaves open whether it is proved here.

The smallest change: say that step (i) is proved in this section, and add to the `*Needs:*` line DGFloer Layer 1 item 2 (the Serre exact sequence) and, if the mod-p computation is the intended starting point for (i), TangentialBordism B4.7. Both roadmaps are already suppliers of this one, so no supplier is added.

## C02 — The comparison §4.24a asks to prove first has no locator

The paragraph beginning "Prove first" (line 1741) states that Segal's zeroth space Ω|BA_C(1)| for finite projective modules is K₀(R)×BGL(R)⁺, so that BGL(R)⁺ is an infinite loop space, and cites only internal sections. Weibel, *The K-book*, Chapter IV, states it as Remark 4.11.2, p. IV.45, resting on Corollary 4.11.1 and on Theorem 4.4.3, p. IV.39. Adding "(W IV Remark 4.11.2, p. IV.45, with Thm. 4.4.3, p. IV.39)" at the end of that paragraph would do.

## C03 — The scope section does not account for §4.24a

Line 2815 gives the "ring-specific comparisons" to GeneralAlgebraicKTheory, and the list of local foundations (line 2819) names for Layer 4 only the stable-linear and cofinality adapters and the function-ring model. §4.24a states here a ring-specific comparison (Segal's zeroth space against K₀(R)×BGL(R)⁺) and the Hurewicz bound that BernoulliBoundsForClassGroupEigenspaces 9.8 (a) consumes, so a reader who uses the scope section to find their owner is sent elsewhere. Adding "the Segal-machine comparison for finite projective modules and the bounded exponent of the Hurewicz kernel (§4.24a)" to the Layer 4 clause of line 2819 would fix it.

## Previous findings

The previous review (at `45a4865`) had no finding. Its four small corrections:

- C01 — not repaired: the `*Needs:*` line of §4.24a (line 1747) is unchanged; written again as C01.
- C02 — not repaired: the "Prove first" paragraph (line 1741) still has no locator; written again as C02.
- C03 — not repaired: the Layer 4 clause of the scope section (line 2819) still does not name §4.24a; written again as C03.
- C04 — repaired: the name HomotopyTheoryOfCategories no longer occurs in the README (its consumer-table row and scope paragraph are gone, with the merge of `main`).

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §7.35, E² page and Check 1 | C₂ on Hℤ, trivial and sign action, n = 0,…,3 | trivial: ℤ, ℤ/2, 0, ℤ/2; sign: coinvariants ℤ/2, then 0, ℤ/2, 0 | agrees with the Check; the two actions differ, so the twisted coefficients are tested |
| §7.35, Check 2 | E = G₊∧X | π_q = ℤ[G]⊗π_qX is induced, H_p = 0 for p > 0, H₀ = π_qX | agrees with (G₊∧X)_hG ≃ X |
| §7.35, bounded-below clause | π_qE = 0 for q < b; total degree n | pieces need p ≥ 0 and q = n−p ≥ b, so 0 ≤ p ≤ n−b; n < b gives none; n = b gives only H₀(G;π_bE), no differential in or out | holds; edge map an isomorphism |
| §7.35, Check 3 | E = ⋁ Σ^(−k)Hℤ, C₂ trivial, n = 0 | pieces at (p,q) = (k,−k): H_k(C₂;ℤ), nonzero for k = 0 and k odd | infinitely many pieces; lower bound needed, as stated |
| §7.35, differential | homological first-quadrant-in-p grading | dᵣ:(p,q)→(p−r,q+r−1) lowers total degree by 1 | convention consistent with §7.23 |
| §6.1 → §6.2 move | the comparison bullet and the `*Needs:*` sentence | bullet now in §6.2 as "Compare §6.1's spectrum with Ω|wS•C|, …"; §6.1 no longer needs §6.2 | no statement lost; §6.1/§6.2 cycle removed |
| Sample 6.1 | W IV §8.3 and 8.5.5 | Definition 8.3 on printed p. 67 (WeibelKbookIV line 3138), 8.3.1 at lines 3169–3180 (pp. 67–68), Infinite Loop Structure 8.5.5 on p. 69 (line 3236) | locators correct |
| §4.27, renamed declaration | Tau Ceti at the pin | `LinearMap.isometryGroup` is defined in `TauCeti/LinearAlgebra/SesquilinearForm/IsometryGroup.lean` and used by `TauCeti/LinearAlgebra/BilinearForm/Isometry.lean` | name exists; the old name does not |
| `Suggested.lean`, three changed lines | `continuous_subtypeVal` | exists in the pinned Mathlib; file elaborates | no statement changed |
| §4.24a (the pull request's own change) | text at this head against `45a4865` | the folder's diff against `main` is the same 24 lines (22 insertions, 2 deletions) | unchanged; rows of the previous review stand |

The rows of the previous review for §4.24a (Lₖ, Rⱼ, the three clauses, steps (i)–(iv)) stand as in the previous review, of `45a4865`: the section is unchanged.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.24a | GeneralizedCohomology G2.8 | yes, README line 842 | yes | group completion for Γ-spaces |
| §4.24a | AlgebraicTopology 8.3 | yes, README line 3086 | yes | the absolute Hurewicz map |
| §4.24a | AlgebraicKTheory 5.1 | yes, README line 487 | yes | St(R) as universal central extension of E(R) |
| §4.27 | IntegralLattices 0A, 0E, 2C, 6A | yes (6A at README line 2336) | yes | citation unchanged; only the declaration name changed |
| §4.27 | OrthogonalSpinGroups 0C | yes, Completed/OrthogonalSpinGroups README line 368 | yes | the link now points to the completed folder |
| §6.1 | GeneralizedCohomology G2.2 | yes, README line 478 | yes | symmetric sphere modules; unchanged |
| §6.2 | GeneralizedCohomology G2.3 and G2.6 | yes, README lines 517, 763 | yes | G2.3: Ω-spectra as the stably fibrant objects, functorial replacement; G2.6: positive Ω-spectra, semistability; citation unchanged |
| §7.23 | GeneralizedCohomology G2.4 | yes, README line 550 | yes | triangulated stable category, cofibre triangles and their long exact sequence of π; citation unchanged |
| §7.35 | BordismFormalGroups F6.5 | yes, README line 3215 | yes | BG-diagrams of G2's spectra for finite G, homotopy orbits |
| §7.35 | GeneralizedCohomology G2.3–G2.6, G3.4 | yes, README lines 517, 550, 608, 763, 2076 | yes | stable model structure, homotopy groups, telescopes |

- Source locators checked against the text: 3 (W IV Definition 8.3, 8.3.1, 8.5.5). The other sampled targets lie in text the change does not touch.
- Library declarations opened at the pin: 2 (`LinearMap.isometryGroup`, `continuous_subtypeVal`).
- Cross-roadmap citations resolved: 10 rows above, and the consumers ArithmeticKTheory §3.5 (README lines 1120, 1133, cites §7.35) and BernoulliBoundsForClassGroupEigenspaces 9.8 (a) (README lines 602–626, 1220, cites §4.24a with the same Rⱼ).
- Automatic checks: all passed. Dependency check output: `depcheck: 37 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins with 11 `sorry` warnings and nothing else. Its three changed lines rename a Mathlib lemma inside a term; no signature changes.
- Record: against the merge base the head removes, renumbers or retitles no layer or item; it adds the id 4.24a only. The description names §4.24a and its consumer correctly; nothing to correct there.
- Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory, AlgebraicTopology; the Γ-space group completion is GeneralizedCohomology G2.8's and the Hurewicz map AlgebraicTopology 8.3's, both cited; the Hurewicz-kernel bound is stated nowhere else; nothing else shared. The other open pull requests that change this folder merge cleanly with it or conflict only in other folders.
- Source independence: changed passages only; 2 passages (§6.1, §7.35) compared with 1 source (WeibelKbookIV), none shared; §7.35 cites no source and derives its statement from its `*Needs:*` sections; largest share W IV, as in the previous review; contents not compared, since no layer is added, removed or reordered.
- Research link: §4.24a is Arlettaz's bound (1991; survey 2000) on the kernel of Kₘ(R) → Hₘ(GL(R);ℤ), which BernoulliBoundsForClassGroupEigenspaces 9.8 uses with group-homology bounds for torsion in Kₘ(𝒪_L) and Banaszak (2012) uses for wild kernels; the roadmap is the homotopy foundation of Quillen–Waldhausen K-theory. Rests on the README and Banaszak's text.

## Not verifiable

- D. Arlettaz, *Algebraic K-theory of rings from a topological viewpoint*, Publ. Mat. 44 (2000), the items of §7 cited by §4.24a, pp. 52–55: the journal's host is one the sources service does not classify, and no other legal copy was found; as in the previous review.
- D. Arlettaz, *The Hurewicz homomorphism in algebraic K-theory*, J. Pure Appl. Algebra 71 (1991): paywalled, not read.
- Sample targets 1.23, 2.2, 2.9, 3.1, 3.17, 3.29, 4.30, 5.16, 7.9, 7.10, 7.13, 7.18, 7.19 and 7.26 lie in text the change neither touches nor affects; their locators were not checked in this re-review.

## Source issues

- none

## For the human reviewers

- Decision applied: published theorems of the family live in the general roadmaps. §4.24a states in full the Hurewicz bound that BernoulliBoundsForClassGroupEigenspaces 9.8 (a) cites; nothing leaves this roadmap.
- Not tested: Arlettaz, Publ. Mat. 44 (2000), the source of §4.24a's statements and route, could not be read (the journal's host is unclassified). Its wording and the numbering of the cited items were not compared.
