# Review of ModularFormsPartII (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `7d85c93`. The change closes the declared gap for the Bombieri–André and Katz theorems by citing DiophantineApproximationAndTranscendence §5.8. That section was checked clause by clause against the contract it replaces and against the route of §7.9: Galochkin's condition through Chudnovsky's theorem, then regular singularities with rational exponents, then quasi-unipotent and, with semisimplicity, finite local monodromy. The CDT locator, the dependency direction and the elaboration were also checked, and no finding was raised. The verdict is accepted with two small corrections and no format notes, none blocking: eight open revisions give DiophantineApproximationAndTranscendence a different §5.8 and already cite it in this README, and the scope's list of imports does not name §5.8. Nothing is left for a human to decide.

## C01 — Eight open revisions give DiophantineApproximationAndTranscendence a different §5.8, and the description names no order for that collision

If both changes land as written, this README gives one id two meanings. Eight open revisions (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) move Chudnovsky's theorem out of DiophantineApproximationAndTranscendence §5.3 into a new "§5.8 Chudnovsky's theorem" (their §5.9 is André's theorem). Each of them also rewrites line 988 of this README, in Scope and ownership, to "§5.8 Chudnovsky's theorem". This pull request makes §5.8 the Bombieri–André–Katz composite and cites it that way in §7.9 (lines 708, 710), in the Layer 7 Dependencies (line 777) and in the contract (line 1088). The supplier README conflicts textually and will be resolved by hand. The two edits to this README are on different lines, though, so they merge silently and leave line 988 and lines 708 and 1088 calling different statements "§5.8".

The description's paragraph on conflicts with the broad revisions covers EllipticCurves but not this case. A sentence would fix it, saying which change goes first and that the second renumbers its unit there and in this README. If this pull request is rebased, the Bombieri–André–Katz unit takes §5.10 at lines 708, 710, 777 and 1088, and the Chudnovsky citations ("§5.3 there" at line 708, the contract at line 1086) move to §5.8. If the revisions go second, their §5.8 and their edit of line 988 are renumbered instead.

## C02 — The scope's list of imports does not name the newly cited §5.8

Under "The following are imported and are not planned again", the only entry for that supplier is "DiophantineApproximationAndTranscendence §§5.2–5.3 owns G-functions, Galochkin's condition and Chudnovsky's theorem" (line 988). Section 7.9 and the contracts now import §5.8 as well, so a reader of the scope cannot tell that the Bombieri–André and Katz theorems are imported rather than unowned. Append "and §5.8 the Bombieri–André and Katz theorems, which carry Galochkin's condition to regular singularities with rational exponents". The eight revisions of C01 change this same line, so the edit also turns that collision into a textual conflict that cannot merge unnoticed.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §7.9 route through DiophantineApproximationAndTranscendence §5.8 | f = K₀(x) = Σ C(2n,n)² xⁿ, operator x(1−16x)y″ + (1−32x)y′ − 4y | (n+1)²a_(n+1) = 4(2n+1)²a_n gives 1, 4, 36, 400; exponents 0,0 at 0 and 1/16; 1/2,1/2 at ∞: all rational | holds | none |
| §7.9 "quasi-unipotent and semisimple, hence finite order" | same K₀ at ∞ | equal exponents 1/2, 1/2 force a logarithm: monodromy −1 times a Jordan block, quasi-unipotent of infinite order; §7.8's semisimplicity is what excludes it | hypothesis used | none |
| §7.9 Chudnovsky input (DAT §5.3) | (f, f′, …, f^(m−1)) for the companion system | a ℚ̄(x)-relation among them gives an operator of order < m killing f, contradicting minimality of `L_j`; §5.3 needs exactly ℚ̄(z)-independence | holds | none |
| Contract §5.8 (line 1088) against DAT §5.8 at this head | clause by clause | ℚ̄ coefficients, G = M/T with GalochkinCondition T M; regular singular at every ξ ∈ ℙ¹; rational residue eigenvalues; quasi-unipotent; exceptional S with Σ log p/p < ∞ (density 0) | matches | none |
| Contract hypothesis (DAT §5.8 Check) | T = z, M = √2 | P_m = binom(√2, m); exponent √2 at 0; monodromy exp(2πi√2) not a root of unity; Galochkin fails | hypothesis necessary | none |
| CDT locator, line 1088 and §7.9 | CDT25 lines 3803–3816 | printed p.691: Chudnovsky gives Galochkin, Bombieri–André the Bombieri condition, Katz quasi-unipotence; semisimple gives finite order | supports | none |
| Layer 7 Dependencies (line 777) | union of Layer 7 *Needs:* | §7.9 needs DAT §§5.2–5.3 and 5.8; the Dependencies line lists the same; no other Layer 7 item cites DAT | holds | none |
| C01: id DAT §5.8 | this head; heads of #4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629 | here: Bombieri–André–Katz composite; there: "Chudnovsky's theorem", with this README's line 988 citing it as §5.8 (identical edit in all eight) | collision | C01 |
| C02: scope line 988 | imports listed against contracts | scope: DAT §§5.2–5.3; contracts and §7.9: §§5.2, 5.3, 5.8 | §5.8 missing | C02 |
| `vectorValued_component_congruence` (§7.11, consumes §7.9) | Lean signature, README statement | both unchanged since merge base; elaborates with `sorry` only; route now runs through DAT §5.8 | holds | none |
| Sample §7.13 | σ(S) = diag(1,−1), σ(R) = [[2,1],[−7,−3]] | σ(R)² = [[−3,−1],[7,2]], σ(R)³ = I, σ(T) = [[2,1],[7,3]], X² − 5X − 1, roots 5.1926, −0.1926; Cor. 7.3.4 on p.691 | holds | none |
| Sample §7.6, §8.7 locators | CDT25 page markers | Theorem 7.3.3 on p.690, local-system passage pp.689–690; §7.4.8 begins p.694, deficient places defined p.695 | supports | none |

- Previous review of this folder: accepted with no findings, so there was nothing to repair. The seeded sample lies outside the changed and affected text, and §§7.6, 7.13 and 8.7 were spot-checked.
- Gate at efa4dca: every check passes, and its one note (bare `import Mathlib`) is not a remark. Nothing outside `TauCetiRoadmap/` changes, and the other changed folders are the 43 the brief names.
- Dependency check: `depcheck: 48 roadmaps, 184 edges, 0 problem(s)`. DiophantineApproximationAndTranscendence, PCurvature and ComplexComparisonPartII are on main.
- Elaboration of `TauCetiRoadmap/ModularFormsPartII/Suggested.lean`: exit 0, 15 warnings, all `declaration uses sorry`. The file is unchanged since the merge base.
- Source locators checked against CDT25: proof of Theorem 7.3.3 (pp.690–691), Theorem 7.3.3 (p.690), Corollary 7.3.4 (p.691), the passage before Theorem 7.3.3 (pp.689–690) and §7.4.8 (pp.694–695).
- Cross-roadmap citations resolved: DAT §§5.2, 5.3 and 5.8 at this head; §5.8's suppliers PCurvature §§1.1–1.5 and ComplexComparisonPartII §C5.6 on main; DAT's Layer 5 headings at eight open heads.
- The record is kept: no layer, heading or item is removed or retitled. The board's plan.json still lists the closed slug `udc-bombieri-andre-katz`, which is board metadata and not part of the pull request.
- Description, about another folder: it says DAT §5.8 depends on "PCurvature §§1.1, 1.5 and ConformalMappingPartII §0.3", but the head cites PCurvature §§1.1, 1.3–1.5 and ComplexComparisonPartII §C5.6. This is for that folder's review.

Downstream use: `vectorValued_component_congruence` (§7.11, through §7.9), 4 clauses touched by the change: the integral x-germ is a G-function → DAT §5.2; the companion system satisfies Galochkin's condition → DAT §5.3 (Chudnovsky); regular singular with rational exponents and quasi-unipotent local monodromy → DAT §5.8 at this head; finite order → semisimplicity from §7.8.

Overlap check: read NoncongruenceModularForms, ModularForms and HalfIntegralWeightModularForms, and, for the object of the change, PCurvature, PadicDifferentialEquationsAndRigidCohomology and LefschetzPencilsAndVanishingCycles. None of them states Galochkin's condition, the Bombieri–André theorem or Katz's local monodromy theorem for complex systems. The owner is DiophantineApproximationAndTranscendence §5.8, and nothing else is shared.

Source independence: changed passages only. Four passages (the §7.9 proof sketch, its *Needs:* line, the Layer 7 Dependencies and the §5.8 contract) were compared with one source (CDT25, proof of Theorem 7.3.3, pp.690–691), and nothing is shared beyond theorem names. Largest share CDT25, 58 of 64 page locators. Contents not compared, since no layer is added, removed or reordered.

Research link: §7.9 is the arithmetic step (Chudnovsky; Bombieri–André; Katz 1970) of Calegari–Dimitrov–Tang's Theorem 7.3.3 on vector-valued forms (CDT25, 2025). The roadmap's headline is their proof of the unbounded denominators conjecture. This rests on the README summary and CDT25 §7.3.

## Not verifiable

- The meaning of "globally nilpotent" in CDT25, p.691: it rests on DGS94's definition, which was not opened. Read as nilpotent p-curvature at almost all primes, it would be stronger than the Bombieri condition gives. The roadmap's sketch (line 708) claims only the density-one form.
- Ihara1994 is not in the changed text; it is settled as uncertified.

## Source issues

- none

## For the human reviewers

- none
