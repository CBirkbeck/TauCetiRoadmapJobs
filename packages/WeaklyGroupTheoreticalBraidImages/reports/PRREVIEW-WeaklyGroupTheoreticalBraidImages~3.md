# Review of WeaklyGroupTheoreticalBraidImages (pull request #6700 at 9b0cadb)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. Both findings of the previous review are repaired: 0.1 now claims a 3-cocycle only and constructs pair maps that normalize it (recomputed on the C₂ × C₂ instance: value 16 at (N, N, N+u), and an explicit rescaling that normalizes it), and the `*Needs:*` line of 0.1 names the supplier before each kind of id. The four earlier small corrections and the format note are repaired as well. There is one small correction (a normalization fact that 0.1 asks to prove is already stated by CohomologyOfGroups §6.1) and no format note; the two questions for the human reviewers stand as before.

## C01 — 0.1 asks to prove that every 3-cocycle is cohomologous to a normalized one, which CohomologyOfGroups §6.1 already states

In 0.1, lines 98–99: "Prove that every 3-cocycle is cohomologous to a normalized one". CohomologyOfGroups §6.1 on main states that the normalized cochains form a subcomplex whose inclusion into the inhomogeneous cochains is a quasi-isomorphism; surjectivity on H³ for the trivial module `k×` is this sentence. The `*Needs:*` line of 0.1 (lines 109–114) does not list that section, although 0.2 does, so an implementer of 0.1 is asked to prove again what a supplier owns and the scheduling edge is missing.

The smallest change: write "By CohomologyOfGroups §6.1 every 3-cocycle is cohomologous to a normalized one" and add `CohomologyOfGroups §6.1` to the `*Needs:*` line of 0.1. What stays a target of 0.1 is the realisation of the 2-cochain by rescaling the pair maps.

## Previous findings

- R01 — repaired: "Hence a_C² is a 3-cocycle … These cocycles need not be normalized … Hence the pair maps can be chosen so that a_C² (and a_C for even D) is normalized" (0.1, lines 94–104); 0.2 uses "the normalizing pair maps of §0.1" (line 147).
- R02 — repaired: "*Needs:* BasedRingsAndFusionGradings Layer 1 and BasedRingsAndFusionGradings §§2.1, 3.1" (lines 109–110).
- C01 — repaired: 1.2 and 2.2 cite "BraidImageFiniteness §0.1" alone (lines 255, 325); the contract gives §0.1 "the summand, quotient and pure-to-full image comparisons" (lines 355–357).
- C02 — repaired: "For integral braided G-crossed C,D whose G-gradings are both faithful prove …" (1.2, line 226), with the reason and "Equal supports … would suffice" (lines 229–232).
- C03 — repaired: 2.2 cites "BraidedFusionAndModularData §4.1, which gives one exponent killing all double braidings of an arbitrary braided fusion category over k and needs no positive spherical structure" (lines 305–307).
- C04 — repaired: the contract sentence ends "supply regular rays, faithful grading and square classes." (lines 376–377).
- N01 — repaired: locators at the claim in 0.1 (lines 95, 107), 1.1 (lines 192, 216) and 1.2 (lines 228–229).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 a_C² a 3-cocycle, not normalized for arbitrary pair maps; new Check | G = C₂×C₂, N = C₂×0, ω = δq, q(n,u) = 2; all 8 values on G/N | a_C = 1 except (N,N,N+u) = (N+u,N,N+u) = 16, (N,N+u,N+u) = (N+u,N+u,N+u) = 1/16; cocycle identity holds at all 16 arguments; a_C² = 256 | Check true | none |
| 0.1 rescaling pair maps changes a_C by a coboundary; every 2-cochain realised | p_f,g ↦ σ(f,g) p_f,g; same instance | transported α scales by δσ^±1 on D²R_fgh (FPdim D³), so a_C ↦ a_C·δ(σ^(D⁴))^±1; instance: s(·,N) = 2⁻⁴, s(·,N+u) = 2⁻⁸ gives a_C·δs ≡ 1; σ = 16th roots of s | holds | none |
| 0.1 every 3-cocycle cohomologous to a normalized one | CohomologyOfGroups §6.1, normalization bullet | inclusion of normalized cochains a quasi-isomorphism ⇒ onto on H³ | holds; supplier states it | C01 |
| 0.2 gauge on normalized a_C² | BraidImageFiniteness §1.1 with m = \|G\| | normalized ω ⇒ normalized γ, ω·δγ μ_m-valued; t normalized with t^(2D⁴) = γ; a_C(δt)² = a_C²·δt^(2D⁴) = a_C²·δγ, still normalized | holds | none |
| 1.2 faithful gradings | D = Vec in degree e, C_h ≠ 0; faithful case | unfaithful: T_g(R_h)⊠T_g(S_h) = 0, no information on C; faithful: T_g(R_h) regular in C_(ghg⁻¹), nonzero, so every block nonzero | holds with the hypothesis | none |
| 2.2 finite order of double braidings | BraidedFusionAndModularData §4.1 at the open revision the description lists | one exponent for all double braidings, arbitrary braided fusion category over k via PivotalSpherical §6.8; no positivity | citation states what is used | none |
| References: exponent in [GN] Theorem 7.2's proof | GN text, end of proof, p. 17 | source has λ^(N d(X₁)⋯d(Xₙ)) = 1; Ising: d = √2, exponent not an integer | README's description of the source correct | none |

The rows of the previous review for untouched statements stand as in that review, of `08d2c5b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | BasedRingsAndFusionGradings Layer 1 | yes (open pull request) | yes | positive character and FP dimension |
| 0.1 | BasedRingsAndFusionGradings §2.1 | yes (open pull request) | yes | regular dimension rays |
| 0.1 | BasedRingsAndFusionGradings §3.1 | yes (open pull request) | yes | equal dimensions of faithful components |
| 0.1 | FusionArithmeticAndLifting §0.1 | yes (open pull request) | yes | dimension and grading comparisons |
| 0.1 | PivotalSpherical §3.3 | yes (main) | yes | split simple families |
| 0.1 | FiniteTensorAndExactModuleCategories §0.5 | yes (main) | yes | Frobenius–Perron theory |
| 0.2 | CohomologyOfGroups §6.1 | yes (main) | yes | normalized cochains; also what 0.1 uses (C01) |
| 0.2 | TensorGroupActionsAndEquivariantization §§0.1, 1.1, 3.1 | yes (main) | yes | actions, equivariantization, crossed category |
| 0.2 | ConcreteFusionCategories §0.1 | yes (main) | yes | change of associator |
| 0.2 | BraidImageFiniteness §1.1 | yes (open pull request) | yes | normalized cocycles; a_C² is now normalized before it is applied |
| 1.1 | FiniteTensorAndExactModuleCategories §0.4 | yes (main) | yes | Deligne products |
| 1.1 | TensorGroupActionsAndEquivariantization §§1.1–1.2, 3.1–3.2 | yes (main) | yes | as in the previous review |
| 1.1 | ConcreteFusionCategories §§2.1–2.2 | yes (main) | yes | quadratic forms, centralizers |
| 1.1 | FusionArithmeticAndLifting §1.1 | yes (open pull request) | yes | Lagrangian recognition |
| 1.1 | BraidedFusionAndModularData §§0.1, 1.2 | yes (main) | yes | centralizers, nondegeneracy |
| 1.2 | BraidImageFiniteness §0.1 | yes (open pull request) | yes | subobject and quotient images, pure-to-full on direct sums, transport |
| 1.2 | TensorGroupActionsAndEquivariantization §1.1 | yes (main) | yes | induction |
| 2.2 | BasedRingsAndFusionGradings §3.3 | yes (open pull request) | yes | square-class grading |
| 2.2 | FusionArithmeticAndLifting §§0.2–0.3 | yes (open pull request) | yes | closure, weak integrality |
| 2.2 | BraidedFusionAndModularData §4.1 | yes (open revision the description lists) | yes | common exponent for all double braidings |
| 2.2 | BraidImageFiniteness §0.1 | yes (open pull request) | yes | mixed pure comparison |

- Source locators checked against the text this round: 7 of GN (Proposition 4.3, Example 4.4, Remark 4.5, Definition 6.1, the action (34) at the start of Section 7, Proposition 7.1, the last line of the proof of Theorem 7.2; GN lines 466–496, 553–568, 580–590, 690–694).
- Supplier sections reopened: BraidImageFiniteness §§0.1, 1.1 and BasedRingsAndFusionGradings Layer 1, §§2.1, 3.1, 3.3 at the heads of the pull requests that add them; BraidedFusionAndModularData §4.1 at the open revision; CohomologyOfGroups §6.1 on main; the remaining headings confirmed present on main.
- Dependency check: `depcheck: 148 roadmaps, 757 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: one line, `UNRESOLVED: TauCetiRoadmap/WeaklyGroupTheoreticalBraidImages/README.md:325: BraidedFusionAndModularData §4.1: not in the README`; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration: `Suggested.lean` is unchanged since the previous review and elaborates with `sorry` the only warning (two).
- No change outside the folder against main; `metadata.toml` has `core = true`. No fingerprint of the folder changes.
- The pull request's text read against this head: its paragraph on the revision for the review of `08d2c5b` agrees with the head item by item; nothing contradicted and no change left unstated.
- Overlap check: read BraidedFusionWittAndCores, BraidImageFiniteness, FusionArithmeticAndLifting (scopes as in the previous review; the change adds no object); the normalized-cochain comparison → CohomologyOfGroups §6.1 (C01); nothing else shared.
- Filed text: none found.

Source independence: changed passages only; 6 passages compared with 1 source (GN), none shared beyond forced formulas; largest share GN; the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The headline is Green–Nikshych (2021), Theorem 7.2: property F for weakly group-theoretical braided fusion categories, a case of the Naidu–Rowell conjecture, extending Etingof–Rowell–Witherspoon (2008) and using Natale's core theorem (2018); rests on the README's references and the GN text read.

Scope: mainstream mathematics — tensor categories (algebra). Headline: Green–Nikshych, J. Algebra Appl. 20 (2021); inputs: Natale, Internat. J. Math. 29 (2018); Etingof–Rowell–Witherspoon, Pacific J. Math. 234 (2008). The first two venues verified through Crossref; no cited author matches the pull request's author; lowest rung sits on roadmaps on main.

## Filed text

Filed text: none found.

## Not verifiable

- The published version of [GN] (J. Algebra Appl. 20 (2021)) is behind a paywall; whether it corrects Proposition 7.1 or the proof of Theorem 7.2 was not checked. The README cites arXiv v1 explicitly.

Automatic checks set aside as false positives: the section check — its one UNRESOLVED line is for BraidedFusionAndModularData §4.1, which the README on main lacks and which exists, stating what 2.2 uses, at the head of the open revision of that roadmap that the description lists among the suppliers that merge first; the citation is right at that head and wrong only until that revision merges.

## Source issues

- **Error** in GN at Section 7, before Proposition 7.1, p. 14: the source says the kernel of the action on G^(2n) lies in the pure braid group; it should exclude trivial G or intersect with the pure braid group; affects nothing.
- **Gap** in GN at Proposition 7.1, p. 14: the source says the transfer holds for any two integral braided G-crossed categories; it should assume equal supports of the two gradings, since a zero block of the fibre product says nothing about the factor; affects the proof.
- **Gap** in GN at Theorem 7.2, proof, p. 17: the source says the determinant of a scalar is λ to the power N d(X₁)⋯d(Xₙ), whose exponent need not be an integer; it should use an ordinary determinant on a nonzero Hom space; affects the proof.

## For the human reviewers

- Scope: the sign cochain ε, the squared determinant data and the bounds `2|G|D²` and `2|G|D^(n+2)` (0.1, 0.2, 1.2) correct [GN] arXiv v1 and appear in no published source or erratum found; the headline theorem itself is published.
- Licence: the published version of [GN] could not be read; the README's locators and corrections refer to arXiv v1 only.
