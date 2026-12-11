# Review of CohomologyComparisonsPartII (pull request #5289 at 3935e45)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines of §4.6 changed since `c5d74b7`, and of the pull request's title and description against this head. The two mathematical corrections of the previous review are repaired: §4.6 now names the local Fontaine–Messing map of Colmez–Nizioł instead of the map of 4.2, and assumes bounded chart dimension when p=2, so that one exponent exists. There is no finding; one small correction (the description does not mention the new p=2 hypothesis) and two format notes remain, none blocking. Nothing is left for a human to decide.

## C01 — The description states §4.6 for all formal schemes with the completed charts; at this head it assumes bounded chart dimension when p=2

The description says that §4.6 "states the bounded Fontaine–Messing comparison for p-adic formal schemes that are étale locally completions of the charts of its §4.4 … with the constants of §4.4". The head adds a hypothesis (line 467: "need not be quasi-compact, but for p=2 its chart dimension d is bounded") and takes, for p=2, the largest c_2 over the dimensions that occur. A reader of the description alone would apply §4.6 at p=2 to a formal scheme of unbounded dimension.

The sentence would be right with "…of the charts of its §4.4 (of bounded chart dimension when p=2), on formal nearby cycles and with the constants of §4.4". The rest of the description's account of this folder (one new unit, §4.6, for ProetaleCohomologyOfPAdicCurvesAndTowers; nothing moved or renumbered; no locator beyond those the README already gives) agrees with the head: 23 lines added against the base, none removed, two headings added.

## N01 — The *Needs:* line of 4.6 lists §4.4 for steps that 4.4 itself takes from contracts

Line 474 is unchanged: "*Needs:* §3.2; §4.1; §4.2; §4.4; ClassicalAdicEtaleCohomology §4.1." The route uses the K(π,1) step, the ramified descent and the chain behind CN Theorems 4.14 and 4.16, and says it does not use the approximation and rigid étale comparison steps; naming the local-period contracts the route uses, beside §4.4, would tell an implementer what 4.6 waits on.

## N02 — Untouched text: source locators given as lines of a text extraction

Locators such as "EN line 299–308" (for example lines 288, 359, 429) name a place in a file a reader does not have; the source's own theorem, section or printed page is what a reader can resolve. §4.6 itself cites only by section and theorem number. A remark for a separate change.

## Previous findings

The previous review (of `c5d74b7`) had no finding (no R-numbered point). Its small corrections and format notes:

- C01 (4.2 does not construct the local map) — repaired: "On each Spf R the local Fontaine–Messing map of CN Theorem 4.16, built from the Poincaré lemma and the fundamental sequences used in 4.2, sends the undivided syntomic complex of R to continuous cochains".
- C02 (dimension dependence at p=2) — repaired: "for p=2 the largest of the c_2 for the chart dimensions d that occur in 𝔛 … need not be quasi-compact, but for p=2 its chart dimension d is bounded"; the route adds "(for p=2 because d is bounded)".
- C03 (description sentence on locators) — repaired: the description now reads "cites no locator beyond those the README already gives (§4.4 and its local-period contracts)".
- N01 (*Needs:* of 4.6) — not repaired: line 474 unchanged. N01 above.
- N02 (extraction-line locators, untouched text) — not repaired. N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §4.6, local map (changed sentence) | CN §4.7 and Theorem 4.16, p. 50 (CN line 2370–2385) | CN: Syn(R,r)_n=[F^rΩ• →(p^r−p^•φ) Ω•] → C(G_R,·) ← C(G_R,[F^rA_cr→A_cr]) ← C(G_R,ℤ/p^n(r)′); middle step is the Poincaré lemma (cf. Lemma 2.37) | Matches: undivided complex (p^r−p^•φ), Poincaré lemma, fundamental sequence, Galois cochains |
| §4.6, p=2 exponent (changed clause) | d∈{1,2,3}; 𝔛=⊔_{d≤D} Spf V⟨x₁,…,x_d⟩; unbounded union | c_2 contains 2^(2(d+1)) (CN Prop. 3.10): 2^4, 2^6, 2^8; bounded d≤D: max is 2^(2(D+1)), finite; unbounded: no maximum | With the new hypothesis the maximum exists; unbounded case now excluded |
| §4.6, p odd | p=3, any d | CN Prop. 3.10 factor 2^(2(d+1)) is a 3-adic unit; c_p depends on p only | No dimension hypothesis needed, none imposed |
| §4.6, stalk passage (changed route sentence) | uniform exponent vs growing | colimit of groups killed by p^m is killed by p^m; ⊕_i ℤ/p^i is killed by no p^m | "One constant serves all" true exactly under bounded d at p=2, as now stated |
| §4.6 at r=0 | p=2,3 | a=0, L_EN(0)=ℤ_p, only q=0; no dimension enters the lattice | Consistent with 4.3 and 4.4 |
| Consumer use (ProetaleCohomologyOfPAdicCurvesAndTowers §5.3) | p=2, semistable pieces of fixed dimension | its route: "c_p depending only on p and, for p=2, on the dimension of U"; d constant, hence bounded | New hypothesis satisfied; consumer text still true |

The rows for the untouched statements (the sampled 3.2, 4.1, 4.4 and the other rows on 4.6) stand as in the previous review, of `c5d74b7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.6 (statement and *Needs:*) | ClassicalAdicEtaleCohomology §4.1 (main) | yes, "4.1 Formal étale sites and specialization" in its Layer 4 | yes: étale morphisms of type-(S) formal schemes, the site and the specialization; no quasi-compactness imposed | 𝔛 locally noetherian, hence type (S); supplier at merge-order line 82, this roadmap at 219 |

- Source locators checked against the text: 3, in CN (§4.7 definition of the local Fontaine–Messing map; Theorem 4.16, p. 50; Lemma 2.37 as the Poincaré lemma it refers to); Proposition 3.10 as in the previous review.
- Library declarations opened: none; the change names none and `Suggested.lean` has no named declaration, so there is no signature to compare and no one-tactic probe.
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §4.1 on main (it does not cite this roadmap: 0 occurrences); ProetaleCohomologyOfPAdicCurvesAndTowers §5.3 at this head still lists CohomologyComparisonsPartII §4.6 in its *Needs:*.
- Record against the base: 23 insertions, 0 deletions; no layer or unit removed or renumbered; headings added: 4.6 and the supplier subsection for ClassicalAdicEtaleCohomology.
- Automatic checks: all passed on this head. Dependency check rerun: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyComparisonsPartII/Suggested.lean` exits 0 with no output; file unchanged, no `set_option`, no sorried data.
- Changes outside the folders the pull request names: none (the diff restricted to everything else is empty). The files changed outside this folder since `c5d74b7` are in other roadmap folders of the pull request, each with its own review. The two open tree-wide revisions conflict with this pull request in other folders only; the doubly added AlgebraicModuliForArithmeticGeometry §7.10.3 concerns another folder (the second to merge renumbers its addition and its citations).
- Pull request text: title count 32 = 30 declarations turned into citations + 2 stated in their consumer; 35 new units = 11+6+3+3+2+1+2+1+1+3+1+1 over the 12 suppliers of its table; 24 README files = the 24 folders changed. For this folder: one unit, §4.6.

Overlap check: read PadicHodgeRegulators, CohomologyComparisons, ProetaleCohomologyOfPAdicCurvesAndTowers (the third list is empty); nothing shared. The bounded formal comparison of 4.6 is owned here and consumed by ProetaleCohomologyOfPAdicCurvesAndTowers §5.3.

Source independence: changed passages only; 3 passages compared (the local-map sentence, the p=2 clause, the route's parenthesis) with 1 source (CN), none shared beyond standard names; largest share of the README's locators AM, as in the previous count (117 of 461); no layer added, removed or reordered, so contents were not compared.

Research link: §4.6 is the formal-scheme form of the bounded Fontaine–Messing comparison with p-adic nearby cycles of Colmez–Nizioł (2015, Theorem 1.1 and §5.2.3), on the lattice of Ertl–Nizioł (2016, Theorem 2.3); ProetaleCohomologyOfPAdicCurvesAndTowers uses it for Stein spaces. Rests on the README and on CN as read.

## Not verifiable

- Whether the general exponent A(e,2,r) of 4.4 and 4.6 is independent of the chart dimension at p=2: it rests on the printed statement of CN Theorem 1.1(ii), whose proof descends from a bound that depends on d. With d bounded in 4.6 a single A exists in any case.
- BesserII stays uncertified; no changed line uses it.
- The description's account of the other folders of the pull request was checked for its counts only.

Automatic checks set aside as false positives: no check failed. The citation resolver's lead "HuberKings §2.2" (line 216) is a reference key of this README, not a roadmap citation.

## Source issues

- **Gap** in CN at Theorem 1.1(ii), p. 2: the source says the general exponent N(e,p,r) is independent of X; it should record a dependence on the dimension d at p=2, since the proof (Theorem 5.4(ii), p. 55) descends from the bound of (i), whose c_2 depends on d; affects a stated result.
- **Misprint** in CN at Theorem 5.4(i), p. 54: the source says the constants N and c_p are universal; it should say, as Theorem 1.1(i) does, that c_p depends on p and, for p=2, on d; affects nothing.

## For the human reviewers

- none
