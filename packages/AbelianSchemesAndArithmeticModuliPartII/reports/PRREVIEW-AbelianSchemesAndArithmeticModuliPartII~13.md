# Review of AbelianSchemesAndArithmeticModuliPartII (pull request #4811 at ff56e8c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 108 changed lines since `5255483`. It checks the new §B3.11 (Bakker–Tsimerman's Ax–Schanuel theorem for pure polarized integral variations, in the monodromy-orbit form), its three period-domain estimates, its route, its three Checks, its added list lines, its supplier citations and the pull request's text, each against Bakker–Tsimerman and Lawrence–Sawin at their locators. Both findings of the previous review are repaired: the three estimates are now stated in B3.11 with their locators, and the last step of the route splits off the normal identity component of the stabilizer of a very general member, by induction on dim D_mon. The three small corrections are repaired as well. Accepted with no finding and no small correction; three format notes on untouched text are carried over, none blocking, and nothing is left for a human to decide.

## N01 — Untouched text: README, References, the Pila09 entry: the link definitions follow the entry with no blank line, so a renderer reads them as part of that list item.

## N02 — Untouched text: README, B2.25: the height of a rational number is stated in prose; Mathlib's `Height.mulHeight₁` (`Mathlib/NumberTheory/Height/Basic.lean`) is that height, and naming it would tie B2.25 to the convention its consumers use.

## N03 — Untouched text: README, B2.6: "lie on the graphs of finitely many continuous definable maps f_i" does not say that those graphs lie in Z; "whose graphs lie in Z" would say it.

## Verified sound

Previous review, finding by finding, against this head:

- R01 (estimates for period domains unowned): repaired. B3.11 now reads "Prove first three estimates on the period domain D" and states volume growth (BT, Theorem 1.2, p. 2), bounded volume on translates (BT, Proposition 3.2, p. 8) and heights (BT, Theorem 4.2, p. 8); B3.2 has left the *Needs:* line.
- R02 (quotient by the normal closure of a stabilizer): repaired. The route passes to "a very general member of the family", takes "the identity component Θ of the Zariski closure of the stabilizer", proves it normal by BT, Lemma 5.1, splits D_mon = D₁ × D₂ and concludes "by minimality of dim D_mon", X unchanged.
- C01 (D_mon facts attributed to sections that do not state them): repaired. The derivation is in the text ("They induce one Hodge structure on Lie H′ … Hence they are G_mon(ℂ)-conjugate"), with LS, Lemmas 6.1–6.2, for the parabolic.
- C02 (primary source): repaired. BT, §1.2 and Theorem 1.1, p. 2, are cited, and the passage from the weak Mumford–Tate conclusion to the weakly special one is derived.
- C03 (description silent on B3.11): repaired. The description's table of new units has the row "AbelianSchemesAndArithmeticModuliPartII | §B3.11", and a paragraph describes the unit and names MappingClassGroupsAndCanonicalRepresentations §§5.4 and 5.12 as a new supplier.
- N01–N03: untouched text, carried over above.

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| B3.11, statement | constant variation, G_mon = 1 | D_mon = point, codim Δ = 0; U = W: codim W ≥ codim W + 0; no proper weakly special subvariety exists | holds, equality |
| B3.11, Check 1 | curve, nonisotrivial elliptic H¹, W = X × ℙ¹, U = Δ | codim U = 2 − 1 = 1; codim W + codim Δ = 0 + 1 = 1 | true |
| B3.11, Check 2 | varying plus constant elliptic H¹, rank 4 | in X × D_mon: 1 ≥ 0 + 1; in X × LG(2,4): codim U = 3, codim W = 2, codim Δ = 3, so 3 ≥ 5 false | true |
| B3.11, Check 3 | curve, d = dim D_mon, W = X × {F} | codim U = 1 + d, right side 2d; fails iff d ≥ 2; a point of a curve with G_mon ≠ 1 is maximal with trivial group | true |
| Periods in one G_mon(ℂ)-orbit | μ_x = g μ₀ g⁻¹, g = z·g₁·h, h ∈ H′ | h μ₀ h⁻¹ μ₀⁻¹ lies in H′ with trivial image in H′^ad, so in the finite centre; connected, so trivial; μ_x = g₁ μ₀ g₁⁻¹ | derivation valid |
| Stabilizer parabolic | SL₂ on ℙ¹; LS Lemma 6.2 | Stab = G_mon ∩ P(μ) = P(ν), ν a lift of a power of Ad μ; Borel for SL₂ | true |
| Weak Mumford–Tate ⇒ weakly special | Y₀ = closure of pr_X U, subdomain D′ | dim D′ < dim D_mon; closure of periods over Y₀ has dim < dim D_mon, G_mon(ℂ)-orbit of a period is D_mon; so G_(Y₀) ≠ G_mon | follows |
| Volume growth | BT Theorem 1.2 | β, ρ depend on D only; R > ρ; Griffiths transverse, positive-dimensional, closed in B_y(R); lower bound e^(βR)·mult_y | agrees with source |
| Bounded volume, heights | BT Proposition 3.2, Theorem 4.2 | Z algebraic in the compact dual, γ ∈ G(ℤ), O(1); H(γ) = e^(O(R)) when γ⁻¹Φ meets the ball | agrees with source |
| Counting step | e^(c′R) integer points of height ≤ T = C·e^(CR) | at least (T/C)^(c′/C) points against c·T^ε blocks of B2.25, ε < c′/C: two points in one block, so its dimension is positive | consistent with B2.25 |
| Splitting step | G_mon = Θ·Θ′, U₁ in X × D₁ | codim U₁ = dim X + d₁ − dim U, codim W₁ = codim W, codim Δ₁ = d₁: both inequalities read dim X − dim U ≥ codim W | inequality transfers |
| D₂ of positive dimension | Θ with a point orbit | Lie Θ of type (0,0), Θ(ℝ) compact; image of monodromy lies in an arithmetic group, discrete in a compact group, finite; Zariski dense, so Θ trivial | true |
| Order of the induction | dim D_mon, dim X, defect, dim U | image Z ⊊ X: same D_mon and smaller dim X, or smaller group; splitting: dim D₁ < dim D_mon with X and defect unchanged | well-founded |
| Dependencies line, layer B3 | against B3.11 *Needs:* | B2.25; ShimuraVarieties §§3.5a, 3.5b.1, 3.5c–3.5d; MappingClassGroupsAndCanonicalRepresentations §§5.4, 5.12 on both | true |
| Consumers line | MordellLawrenceVenkateshPartII §3.3 | its *Needs:* reads "§3.2; AbelianSchemesAndArithmeticModuliPartII §B3.11" | true |
| Supplier contract, MappingClassGroupsAndCanonicalRepresentations | §5.4, §5.12 at head | fixed part for admissible graded-polarizable real variations, smooth quasi-projective; H semisimple, normal in M^der | true |
| References BT, LS | arXiv:1712.05088v1; arXiv:2004.09046v5 | every locator of the two entries found at its printed page | true |
| Headlines F2.2, F6.4, F6.5 | `Suggested.lean` unchanged | three `sorry` warnings, lines 69, 101, 111 | unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| B3.11 | ShimuraVarieties §3.5a | yes, on main | yes | R_an,exp o-minimal with its definable calculus |
| B3.11 | ShimuraVarieties §3.5b.1 | yes, on main | yes | nilpotent-orbit factorization of a lifted period map on a punctured polydisc, which gives definability on vertical strips |
| B3.11 | ShimuraVarieties §3.5c | yes, on main | yes | definability of polarized period maps |
| B3.11 | ShimuraVarieties §3.5d | yes, on main | yes | definable Chow on a smooth variety |
| B3.11 | MappingClassGroupsAndCanonicalRepresentations §5.4 | yes, on main | yes | theorem of the fixed part; B3.11 passes to a dense affine open of a finite cover for quasi-projectivity |
| B3.11 | MappingClassGroupsAndCanonicalRepresentations §5.12 | yes, added in this pull request | yes | H semisimple and normal in M^der at a Hodge-generic point |
| B3.11 | B2.25 (this roadmap) | yes | yes | block covering with at most c·T^ε basic blocks |

Downstream use: MordellLawrenceVenkateshPartII §3.3 through B3.11, 6 clauses: X smooth irreducible → B3.11 hypothesis; pure polarized integral variation → B3.11; D_mon projective and containing the periods → B3.11 preamble; W = X × Z algebraic → B3.11's W; components of W ∩ Δ → B3.11's U; inequality unless the projection lies in a proper weakly special subvariety → B3.11's conclusion.

- Source locators checked against the text: 11. BT §1.2 and Theorem 1.1, pp. 1–2 (BT lines 32–64); Theorem 1.2, p. 2 (81–86); footnote 1, p. 2 (91–92); §3, pp. 7–8 (360–397); Proposition 3.2, p. 8 (398); Theorem 4.2, p. 8 (424–426); Lemma 5.1, p. 10 (527–537); Proposition 5.2, p. 11 (539–556); Lemma 5.3, pp. 11–12 (559–586); LS Lemmas 6.1–6.2, pp. 63–64 (LS lines 2902–2954); LS Lemma 6.3, pp. 64–65 (2958–2978).
- Library declarations opened: `Height.mulHeight₁` (`Mathlib/NumberTheory/Height/Basic.lean`).
- Cross-roadmap citations resolved: ShimuraVarieties §§3.5a, 3.5b.1, 3.5c, 3.5d; MappingClassGroupsAndCanonicalRepresentations §§5.4, 5.12 and its consumer line; MordellLawrenceVenkateshPartII §3.3; LogicAndDefinabilityInNumberTheory §7.6. The seeded sample (ComplexComparisonPartII, JacobianChallengePartII, DeligneWeightsAndPurity, FiniteFlatGroupsAndIntegralPadicHodgeTheory, AbelianSchemesAndArithmeticModuli) falls in untouched text and in no changed passage; no citation of the README is unresolved on main.
- Record: against the README at the merge base the head removes or retitles no heading or layer; it adds B3.11 after B3.10 and one supplier subsection; two old lines grow at their ends. `Suggested.lean` is unchanged, and the README flags no locator as unverified.
- Dependency check: `depcheck: 30 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. MappingClassGroupsAndCanonicalRepresentations names this roadmap only as a consumer.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else.
- The pull request's text: the title and description were read at the live description; the row and the paragraph on §B3.11 agree with this head.
- Open pull requests: the conflicts of this pull request with other open ones lie in other folders, not in this one; no other open pull request adds an id B3.11 to this roadmap, and none drops an id this README cites.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, AbelianSchemesAndArithmeticModuli, AbelianVarietiesOverFiniteFields; nothing shared. LogicAndDefinabilityInNumberTheory §7.6 carries the Ax–Schanuel conclusion only as a hypothesis and its scope says it is not proved there, so B3.11 is the single owner; the period-domain estimates are stated in no other roadmap on main or in an open pull request.

Source independence: changed passages only; 9 passages (the statement, the D_mon derivation, the three estimates, the route's counting and splitting steps, the three Checks taken as one, the supplier contract) compared with 2 sources (BT §§1.2, 3–5; LS Lemmas 6.1–6.3), none shared beyond forced terms ("irreducible analytic component", "Griffiths transverse"); arrangement not compared, as the change adds no layer.

Research link: B3.11 is the Ax–Schanuel theorem of Bakker–Tsimerman (2017) for variations of Hodge structure, which Lawrence–Sawin (2020, Lemma 6.3) use for non-density of period maps in Shafarevich-type finiteness; Layer B3 otherwise holds Gao's mixed Ax–Schanuel for Kuga varieties. Rests on README B3.11 and on BT and LS as read.

## Not verifiable

- The published version of Bakker–Tsimerman (Invent. Math. 217, 2019), to compare its numbering and pages with arXiv v1: not read; the README cites v1, which was read.
- Green–Griffiths–Kerr, *Mumford–Tate groups and domains*, III.A, which BT and LS cite for the single orbit and the splitting of the period map: no legal copy at hand; B3.11 derives both from its cited sections instead, and that derivation was checked.

## Source issues

- **Gap** in BT at proof of Proposition 5.2, p. 11: the source applies its induction hypothesis to the split period map to D₁, though dim X, the defect and dim U, its minimal data, are unchanged; it should be an induction that also lowers the dimension of the period domain, as B3.11 orders it; affects the proof.

## For the human reviewers

- none
