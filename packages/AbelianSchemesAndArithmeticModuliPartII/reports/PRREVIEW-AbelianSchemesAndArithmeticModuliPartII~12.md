# Review of AbelianSchemesAndArithmeticModuliPartII (pull request #4811 at 858b07d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 58 changed lines since `5255483`. It checks the new §B3.11 (Bakker–Tsimerman's Ax–Schanuel theorem for pure polarized integral variations), its three Checks, its four added list lines, its supplier citations and the pull request's text. The statement of B3.11 is true, and the ambient X × D_mon is the right one. Two findings concern its route. First, the counting step rests on volume and height estimates for period domains that no cited section provides: B3.2 states them only for Kuga data. Second, the quotient step divides by the normal closure of a stabilizer, which need not preserve W. There are three small corrections (the derivation of the facts about D_mon, the primary source, and the description, which does not mention this roadmap) and three format notes carried over from untouched text; nothing is left for a human to decide.

## R01 (P2) — The counting step of B3.11's route rests on volume and height estimates for period domains that no cited section states; B3.2 gives them only for Kuga data

As written, the route cannot be carried out from what it cites. Its key input is "volume growth of Δ in the period domain, as B3.2 gives for Kuga data" (line 1755), and the *Needs:* line cites B3.2 for it. B3.2 (lines 1566–1597) is stated "in the graph-component setting of Gao–Ax Theorem 4.1 … for a connected Kuga datum", for the pure projection to a Hermitian symmetric domain with Gao–Ax's hyperbolic metric and Siegel-set heights. D_mon is in general not of that kind. For a weight-three variation with Hodge numbers (1,1,1,1) and monodromy Zariski dense in Sp₄ (the mirror-quintic family), D_mon = Sp₄(ℂ)/B has dimension 4, and the period domain Sp₄(ℝ)/U(1)² is not Hermitian symmetric (the Hermitian one, Sp₄(ℝ)/U(2), has dimension 3). Bakker–Tsimerman call the period-domain volume bound "the essential new ingredient" of their proof (abstract, p. 1). It holds only for Griffiths-transverse subvarieties (their footnote 1, p. 2), so it is not a transposition of the Hermitian estimate. The counting uses three estimates, none stated anywhere: the exponential volume lower bound for positive-dimensional Griffiths-transverse analytic subvarieties of a ball B_x(R) ⊂ D, with constants depending only on D (BT, Theorem 1.2, p. 2, proved in §2); the bound on vol(Z ∩ γΦ), uniform in γ ∈ G(ℤ), for algebraic Z ⊂ Ď and the definable fundamental set Φ (Proposition 3.2, p. 8); and the height bound e^{O(R)} for γ with γ⁻¹Φ meeting B_{x₀}(R) (Theorem 4.2, p. 8). No other roadmap, on main or in an open pull request, states them.

The smallest repair would be to state these three estimates inside B3.11 as the first things to prove, with those locators, and to add Bakker–Tsimerman to the References. The route would then cite them in place of "as B3.2 gives for Kuga data", and B3.2 would leave the *Needs:* line. A separate unit B3.12 would also work, but B3.11 would then cite a later unit.

## R02 (P2) — The route's quotient step divides by the normal subgroup that the stabilizer of W generates, and that subgroup need not preserve W

As written, the route's last step does not work. It reads "the induction on dim X passes to the quotient by the normal subgroup of G_mon that this stabilizer generates" (lines 1758–1759), and the stabilizer meant is that of the counterexample W. Passing to a quotient only preserves the codimension count when W is a union of fibres of the quotient map. The normal closure of a stabilizer is usually larger than the stabilizer. Take X a curve carrying a nonisotrivial elliptic H¹, so G_mon = SL₂ and D_mon = ℙ¹, and W = X × {0, ∞}. The identity component of the stabilizer of W is the diagonal torus, its normal closure is SL₂, and D_mon/SL₂ is a point. The quotient inequality then reads 0 ≥ 0 + 0 and says nothing about U. Bakker–Tsimerman avoid this as B3.5 does for Kuga data. They pass to a very general member of the Hilbert family of W. The identity component of the ℚ-Zariski closure of that member's monodromy stabilizer is normal, because the Zariski-dense monodromy permutes the very general members (BT, Lemma 5.1, p. 10). They then split D = D₁ × D₂ and pass to D₁ with X unchanged (Proposition 5.2, p. 11). The quotient step therefore keeps X and lowers the dimension of the ambient, not dim X.

Repair: replace the sentence by this step. For example: "replace W by a very general member of its Hilbert family, whose monodromy stabilizer has normal identity component in G_mon, the monodromy being Zariski dense; by MappingClassGroupsAndCanonicalRepresentations §5.12 that subgroup is normal in the generic Mumford–Tate group, so D_mon splits and the period map with it, and W is the product of its image with the second factor; conclude by induction on the dimension of the ambient, X unchanged."

## C01 — The assertion that D_mon is a projective orbit containing every value of φ̃ is attributed to two sections that state neither fact

A reader who opens MappingClassGroupsAndCanonicalRepresentations §§5.4 and 5.12, cited at lines 1740–1742, finds the theorem of the fixed part and the normality of the connected monodromy group in M^der. They do not find either fact as stated. Both facts are true and follow from those two sections. MordellLawrenceVenkateshPartII gives the derivation in its §3.1 (one orbit) and §3.2 (parabolic stabilizer); LS gives it in Lemmas 6.1–6.2, pp. 63–64. In B3.11 the second reason ("all Hodge filtrations along X̃ are G_mon(ℂ)-conjugate") restates the claim. One sentence would make the derivation visible: M^ad = (G_mon)^ad × (H′)^ad, and the H′-component of the period map is constant by the theorem of the fixed part; after a power, the Hodge cocharacter acts on G_mon by inner automorphisms, so the stabilizer of a filtration is the parabolic of a cocharacter of G_mon. Alternatively, B3.11 could put these facts under "Prove".

## C02 — B3.11 cites Bakker–Tsimerman only through Lawrence–Sawin's application, while the theorem is already in the monodromy-orbit form in Bakker–Tsimerman's own Theorem 1.1, with a different conclusion

The theorem is cited through "LS, proof of Lemma 6.3, p. 64". That passage applies the theorem with Ď = (G_mon/P)_ℂ and concludes only that the projection lies in a proper subvariety, so a reader cannot check B3.11's weakly special conclusion there. Bakker–Tsimerman's Theorem 1.1, p. 2 (arXiv:1712.05088v1) is the statement. Its setup on p. 1 already takes G to be the identity component of the ℚ-Zariski closure of the monodromy, after a finite cover, and Ď to be the compact dual of D(G). The monodromy-orbit ambient is therefore theirs, not an adaptation by LS. Their conclusion is "a proper weak Mumford–Tate subvariety". That conclusion implies B3.11's. Let Y₀ be the Zariski closure of the projection of U. If its connected monodromy were all of G_mon, that Zariski-dense monodromy would preserve the Zariski closure of φ̃(Ỹ₀) inside the compact dual of the proper subdomain, so that subdomain would be all of D. Repair: cite Theorem 1.1, p. 2, which LogicAndDefinabilityInNumberTheory §7.6 already cites, add the reference, and say in one clause that the weakly special form follows.

## C03 — The pull request's title and description do not mention this roadmap's new §B3.11 or its new supplier

The table "New sections" lists 23 suppliers but not AbelianSchemesAndArithmeticModuliPartII. No sentence says that this roadmap gains §B3.11, a supplier contract with MappingClassGroupsAndCanonicalRepresentations (§§5.4 and 5.12, the latter itself new in this pull request) and an LS reference. The repair would add the row "AbelianSchemesAndArithmeticModuliPartII | §B3.11" and a sentence: "AbelianSchemesAndArithmeticModuliPartII §B3.11 states Bakker–Tsimerman's Ax–Schanuel theorem for pure polarized integral variations in the monodromy-orbit form. MordellLawrenceVenkateshPartII §3.3 cites it in place of `gap:period-map-ax-schanuel`, and the roadmap gains MappingClassGroupsAndCanonicalRepresentations §§5.4 and 5.12 as suppliers." The counts in the title and description ("64", "70", "23 supplier roadmaps") would follow.

## N01 — Untouched text: README, References, line 3662: the link definitions still follow the Pila09 entry with no blank line, so a renderer reads them as part of that list item.

## N02 — Untouched text: README, B2.25 (line 1480): the height of a rational number is stated in prose; Mathlib's `Height.mulHeight₁` (`Mathlib/NumberTheory/Height/Basic.lean`) is that height, and naming it would tie B2.25 to the convention its consumers use.

## N03 — Untouched text: README, B2.6 (lines 1105–1107): "lie on the graphs of finitely many continuous definable maps f_i" does not say that those graphs lie in Z, which the arc γ needs; "whose graphs lie in Z" would say it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| B3.11, Check 1 | X curve, nonisotrivial elliptic H¹; W = X×ℙ¹, U = Δ | G_mon=SL₂, D_mon=ℙ¹; codim U=2−1=1; codim W+codim Δ=0+1=1 | holds, equality |
| B3.11, Check 2 | H¹(E_t)⊕H¹(E₀), rank 4 | D_mon≅ℙ¹ in LG(2,4), dim 3; in X×D_mon 1≥0+1; in X×LG codim U=3, codim W=2, codim Δ=3: 3≥5 false; in X×ℙ¹×ℙ¹: 2≥3 false | Check true |
| B3.11, Check 3 | curve, Sp₄-dense monodromy, W=X×{F} | d=dim D_mon=3: codim U=1+3=4, codim W+codim Δ=3+3=6, fails; {x} maximal since G_mon(X)≠1 | Check true |
| B3.11, constant variation | G_mon=1 | D_mon=pt, codim Δ=0; U=W gives codim W≥codim W+0 | holds |
| B3.11 ambient vs BT | BT setup p.1, Thm 1.1 p.2 | BT: G=identity component of ℚ-Zariski closure of Γ; Ď=G(ℂ)·F₀=D_mon | same ambient (C02) |
| B3.11 conclusion vs BT | Y₀=Zariski closure of pr_X U | BT: proper weak MT subvariety ⇒ G_mon(Y₀)≠G_mon(X) ⇒ proper weakly special | follows; derivation absent (C02) |
| D_mon parabolic quotient | SL₂ on ℙ¹; Sp₄ CY3 type | stabilizers: Borel of SL₂; Borel of Sp₄, dim Sp₄/B=10−6=4 | true (C01) |
| φ̃ values in D_mon | Check 2 variation | φ̃=F_t⊕F₀∈SL₂·(F_{t₀}⊕F₀) | true (C01) |
| Route input B3.2 | Sp₄, Hodge numbers (1,1,1,1) | D=Sp₄(ℝ)/U(1)², dim 4; Hermitian Sp₄(ℝ)/U(2), dim 3; B3.2 is Hermitian only | unowned (R01) |
| Route quotient step | SL₂, W=X×{0,∞} | Stab°=diagonal torus; normal closure SL₂; D_mon/SL₂=pt; image inequality 0≥0+0 | step fails (R02) |
| Dependencies line 1785 | against B3.11 *Needs:* | ShimuraVarieties §§3.5a, 3.5c–3.5d; MCG §§5.4, 5.12 on both | true |
| Consumers line 3139 | MordellLawrenceVenkateshPartII §3.3 | its *Needs:* "§3.2; AbelianSchemesAndArithmeticModuliPartII §B3.11" | true |
| MCG contract lines 3599–3604 | MCG §5.4 at head; §5.12 at head | fixed part for admissible graded-polarizable real variations, smooth quasi-projective; H semisimple, normal in M^der | true |
| LS reference line 3637 | LS v5 p.64 | proof of Lemma 6.3 starts p.64 (Ď=(G_mon/P)_ℂ), ends p.65 | true |
| Consumer use, MordellLawrenceVenkateshPartII §3.3 | W=X×Z, codim Z≥d | dim U≤(d+dim Z)+d−(d+dim D_mon)=d−codim Z≤0 | consistent with B3.11 |
| Headlines F2.2, F6.4, F6.5 | Suggested.lean unchanged | three `sorry` warnings, lines 69, 101, 111 | unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| B3.11 | ShimuraVarieties §3.5a | yes, on main and at head | yes | R_an,exp o-minimal, with §§3.4c–3.4e applied to it |
| B3.11 | ShimuraVarieties §3.5c | yes | yes | definability of the period map for smooth quasi-projective S; B3.11's X needs a dense affine open |
| B3.11 | ShimuraVarieties §3.5d | yes | yes | definable Chow on a smooth variety |
| B3.11 | MappingClassGroupsAndCanonicalRepresentations §5.4 | yes, on main | the fixed part, yes | single orbit not stated (C01) |
| B3.11 | MappingClassGroupsAndCanonicalRepresentations §5.12 | yes, added to that roadmap in this pull request | normality, yes | parabolic stabilizer not stated (C01) |
| B3.11 | B2.6 (this roadmap) | yes | yes | block counting in any o-minimal expansion |
| B3.11 | B3.2 (this roadmap) | yes | no | Kuga pure projection only (R01) |

Downstream use: MordellLawrenceVenkateshPartII §3.3 through B3.11, 6 clauses: X smooth irreducible, d ≥ 1 → B3.11 hypotheses; pure polarized integral variation → B3.11; D_mon projective → B3.11 preamble (C01) and MordellLawrenceVenkateshPartII §3.2; W = X × Z algebraic → B3.11's W; components of the inverse image under a local lift → components of W ∩ Δ (LS, proof of Lemma 6.3); inequality unless the projection lies in a proper weakly special subvariety → B3.11.

- Source locators checked against the text: 11. LS, proof of Lemma 6.3, pp. 64–65 (LS lines 2958–2978); LS, Lemmas 6.1–6.2, pp. 63–64 (lines 2902–2954); BT arXiv v1: setup p. 1 and Theorem 1.1 p. 2 (BT lines 32–64), Theorem 1.2 p. 2 (81–86), footnote 1 (91–92), Proposition 3.2 p. 8 (398), Theorem 4.2 p. 8 (424–426), Lemma 5.1 p. 10 (527–537), Proposition 5.2 p. 11 (539–556); BT lectures, Theorem 6.1.1 p. 36 and §6.2 (lectures lines 1633–1651).
- Library declarations opened: `Height.mulHeight₁` (`Mathlib/NumberTheory/Height/Basic.lean`).
- Cross-roadmap citations resolved: ShimuraVarieties §§3.5a, 3.5c, 3.5d; MappingClassGroupsAndCanonicalRepresentations §§5.4, 5.12; MordellLawrenceVenkateshPartII §§3.1–3.3; LogicAndDefinabilityInNumberTheory §7.6 and its scope sentence; seeded sample: 13 targets, all in untouched text and none in a changed passage, all found on main (SchemeAndStackFoundations §§2.6, 4.9, 4.15; JacobianChallengePartII §§2.6, 7.2; FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1; DeligneWeightsAndPurity DWP.0, DWP.1; ComplexComparisonPartII C0, C1.1; AbelianSchemesAndArithmeticModuli A2, A4, A5).
- Record: against the README at the merge base, the head removes or retitles no heading or layer; it adds B3.11 after B3.10 (the next free id) and a `### From TauCetiRoadmap.MappingClassGroupsAndCanonicalRepresentations` subsection; old lines are unchanged except two grown at their ends. `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 31 roadmaps, 159 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. MappingClassGroupsAndCanonicalRepresentations is on main and cites this roadmap only as a downstream consumer.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else.
- Earlier remarks (review of the merge-base text): C01 repaired at the merge base, since B2.6's *Needs:* reads "ShimuraVarieties §§3.4b–3.4e, … definable choice and curve selection; B2.25" and the contract says "B2.6 consumes §§3.4b–3.4e"; N01, N02 and N03 are not repaired and are carried over as untouched-text notes.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, AbelianSchemesAndArithmeticModuli, AbelianVarietiesOverFiniteFields; nothing shared (none mentions Ax–Schanuel or period maps). The Ax–Schanuel theorem for variations of Hodge structure is carried by LogicAndDefinabilityInNumberTheory §7.6 only as the hypothesis (I-BT), and that roadmap's scope says it is not proved there: B3.11 is its owner. The projective orbit and single-orbit facts are targets of MordellLawrenceVenkateshPartII §§3.1–3.2, a later consumer; B3.11 asserts them, citing MappingClassGroupsAndCanonicalRepresentations (C01).

Source independence: changed passages only; 7 passages (the statement of B3.11, its route, its three Checks, the MappingClassGroupsAndCanonicalRepresentations contract, the LS reference) compared with 2 sources (BT Theorem 1.1 and §5; LS, proof of Lemma 6.3), none shared beyond forced terms ("irreducible analytic component", "projection of U to X"); arrangement not compared, as the change adds no layer.

Research link: B3.11 is the Ax–Schanuel theorem for variations of Hodge structure of Bakker–Tsimerman (2019). Lawrence–Sawin (2020, proof of Lemma 6.3) and Lawrence–Venkatesh (Corollary 9.2) use it for non-density of p-adic period maps in Shafarevich-type finiteness. Layer B3 holds Gao's mixed Ax–Schanuel for Kuga varieties. This rests on README B3.11 and on LS and BT as read.

## Not verifiable

- The published version of Bakker–Tsimerman (Invent. Math. 217, 2019), to check that Theorem 1.1, Lemma 5.1, Proposition 5.2 and the page numbers agree with arXiv v1. Not read: arXiv v1 and the authors' lecture notes were read instead.
- Green–Griffiths–Kerr, *Mumford–Tate groups and domains*, III.A, cited by LS for the single-orbit property. A book with no legal copy at hand; checked through MordellLawrenceVenkateshPartII §3.1's derivation instead.

## Source issues

- **Gap** in Bakker–Tsimerman (arXiv:1712.05088v1) at proof of Proposition 5.2, p. 11: the source invokes the induction hypothesis for the split period map to D₁, but passing to D₁ leaves its stated minimal data (dim X, codimension defect, dim U) unchanged; it should be an induction that also lowers dim V − dim(V ∩ W), as the authors' lectures (§6.2) order it by type; affects the proof.

## For the human reviewers

- none
