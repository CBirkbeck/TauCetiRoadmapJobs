# Review of ModularFormsPartII (pull request #4811 at 2defaf5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `7d85c93`. The change replaces the declared gap for the Bombieri–André and Katz theorems in §7.9, the Layer 7 Dependencies and the supplier contract by a citation of DiophantineApproximationAndTranscendence §5.8. That section, as it stands at this head, was read clause by clause against the contract it replaces and against the route of §7.9, together with the CDT locator, the dependency direction and the elaboration; no finding was raised. The folder is unchanged since the previous review, which had no findings, and its two small corrections still apply: eight open revisions give DiophantineApproximationAndTranscendence a different §5.8 and cite it in this README, and the scope's list of imports does not name §5.8. Accepted with two small corrections and no format notes, none blocking; nothing is left for a human to decide.

## C01 — Eight open revisions give DiophantineApproximationAndTranscendence a different §5.8, and the description names no order for that collision

If both changes land as written, this README uses one id for two statements. Eight open revisions (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) move Chudnovsky's theorem out of DiophantineApproximationAndTranscendence §5.3 into a new "§5.8 Chudnovsky's theorem" (their §5.9 is André's theorem), and each rewrites this README's scope line (line 988) to "§§5.2–5.3 owns G-functions and Galochkin's condition, and §5.8 Chudnovsky's theorem". This pull request makes §5.8 the Bombieri–André–Katz composite and cites it so in §7.9 (lines 708 and 710), in the Layer 7 Dependencies (line 777) and in the contract (line 1088). The supplier's README conflicts textually and will be resolved by hand; the two edits to this README are on different lines, so they merge silently and leave line 988 and lines 708 and 1088 calling different statements "§5.8".

The description's paragraph on conflicts with the broad revisions says that whichever merges second is rebased, and details EllipticCurves, GeometryOfNumbersAndQuadraticArithmetic and QSeriesPartitionsAndMockModularForms, but not this id. One sentence would do: the change that merges second renumbers its Layer 5 unit of DiophantineApproximationAndTranscendence, there and in this README. If this pull request is second, the composite becomes §5.10 at lines 708, 710, 777 and 1088, and the Chudnovsky citations ("§5.3 there" at line 708, the contract at line 1086) move to §5.8.

## C02 — The scope's list of imports does not name the newly cited §5.8

Under "The following are imported and are not planned again", the only entry for this supplier is "DiophantineApproximationAndTranscendence §§5.2–5.3 owns G-functions, Galochkin's condition and Chudnovsky's theorem" (line 988). Section 7.9 and the contracts now import §5.8 as well, so a reader of the scope cannot tell that the Bombieri–André and Katz theorems are imported and not planned here. Append "and §5.8 the passage from Galochkin's condition to regular singularities with rational exponents (Bombieri–André, Katz)". The eight revisions of C01 edit the same line, so this also turns that collision into a textual conflict that cannot merge unnoticed.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §7.9 route through DiophantineApproximationAndTranscendence §5.8 | f = Σ C(2n,n)² xⁿ, x(1−16x)y″ + (1−32x)y′ − 4y = 0 | (n+1)²a_(n+1) = 4(2n+1)²a_n: 4·1=4; 4a₂=144, a₂=36; 9a₃=3600, a₃=400. Exponents 0,0 at 0 and 1/16; 1/2,1/2 at ∞: rational | holds | none |
| §7.9 "quasi-unipotent and semisimple, hence finite order" | same operator at ∞; y′ = y/(2z) | repeated exponent 1/2 gives −1 times a Jordan block: quasi-unipotent, infinite order, so §7.8's semisimplicity is used; z^(1/2): monodromy −1, order 2 | hypothesis used | none |
| §7.9 Chudnovsky input (supplier §5.3) | (f, f′, …, f^(m−1)) | a ℚ̄(x)-relation gives an operator of order < m annihilating f, against minimality; §5.3 asks exactly ℚ̄(z)-independence of a G-function solution | holds | none |
| Contract §5.8 (line 1088) against the supplier's §5.8 at this head | clause by clause | supplier: ℚ̄ coefficients, G = M/T under Galochkin's condition; regular singular at every ξ ∈ ℙ¹(ℂ); rational residue eigenvalues; quasi-unipotent; exceptional primes with Σ log p/p < ∞ | matches | none |
| Necessity of the contract's hypothesis | y′ = y; y′ = (√2/z)y | e^z: irregular at ∞ (dw/dt = −w/t²); z^(√2): monodromy exp(2πi√2), not a root of unity; both fail Galochkin's condition | hypothesis necessary | none |
| CDT locator of §7.9 and line 1088 | CDT25 lines 3766, 3803–3816 | Theorem 7.3.3 on printed p.690; p.691: Chudnovsky gives Galochkin, Bombieri–André the Bombieri condition, Katz quasi-unipotence, semisimple gives finite order | supports | none |
| Layer 7 Dependencies (line 777) | union of Layer 7 *Needs:* lines | §7.9 needs supplier §§5.2–5.3 and 5.8; the Dependencies line lists the same; no other Layer 7 item cites that supplier | holds | none |
| C01: the id §5.8 of the supplier | this head; heads of the eight revisions | here "Galochkin's condition forces regular singularities with rational exponents"; there "Chudnovsky's theorem", with this README's scope line citing it (line 989 in all eight) | collision | C01 |
| C02: scope line 988 | imports listed against contracts | scope: §§5.2–5.3; §7.9, line 777 and contracts: §§5.2, 5.3, 5.8 | §5.8 missing | C02 |
| `vectorValued_component_congruence` (§7.11, consumes §7.9) | Lean file against merge base | file unchanged; elaborates with `sorry` warnings only; its route now runs through the supplier's §5.8 | holds | none |
| Sample §7.10 (adjacent to the change) | CDT25 lines 3779–3788 | multiplier g·(λ/(16Δ(τ/2)))^((k+k′)/12) with 12 ∣ k+k′ reduces to weight 0, printed p.690; weight of λ/(16Δ(τ/2)) is −12, exponent (k+k′)/12 cancels k+k′ | supports | none |

- Previous review of this folder: accepted, no findings, so nothing to repair; its two small corrections (C01, C02 above) are not applied at this head, and the folder's text is unchanged since the head it read.
- Seeded sample: none of the sampled targets lies in the changed or affected text (§7.9, line 777, lines 988 and 1088); §7.10 was checked as the nearest.
- Automatic checks at this head: all pass; the one note (a bare `import Mathlib`) is not a remark. Nothing outside `TauCetiRoadmap/` changes, and the other changed folders are those the pull request owns.
- Dependency check: `depcheck: 48 roadmaps, 184 edges, 0 problem(s)`. DiophantineApproximationAndTranscendence, PCurvature and ComplexComparisonPartII are on main.
- Elaboration of `TauCetiRoadmap/ModularFormsPartII/Suggested.lean`: 15 warnings, all `declaration uses sorry`, no error. The file is unchanged since the merge base, so the one-tactic probe and the signature comparison were not repeated.
- Source locators checked against CDT25: Theorem 7.3.3 (p.690), its proof (pp.690–691), the first reduction (p.690).
- Cross-roadmap citations resolved: the supplier's §§5.2, 5.3 and 5.8 at this head (§5.8 changed since the previous review only in its DGS94 locators for Bombieri–André); the supplier's Layer 5 headings and this README's scope line at the eight open heads.
- The record is kept: 9 layers at the merge base and at the head, no heading or item removed or retitled. The description's sentence that the supplier's §5.8 depends on "PCurvature §§1.1, 1.5 and ConformalMappingPartII §0.3" differs from that section's *Needs:* line (PCurvature §§1.1, 1.3–1.5; ComplexComparisonPartII §C5.6); it concerns the supplier's folder and its review.

Downstream use: `vectorValued_component_congruence` (§7.11, through §7.9), 4 clauses touched by the change: the integral x-germ is a G-function → DiophantineApproximationAndTranscendence §5.2; the companion system satisfies Galochkin's condition → §5.3 there (Chudnovsky); regular singular with rational exponents and quasi-unipotent local monodromy → §5.8 there at this head; finite order → semisimplicity from §7.8.

Overlap check: read NoncongruenceModularForms, ModularForms and HalfIntegralWeightModularForms; nothing shared. The object of the change, the Bombieri–André–Katz composite, has the single owner DiophantineApproximationAndTranscendence §5.8.

Source independence: changed passages only. Four passages (the §7.9 proof sketch, its *Needs:* line, the Layer 7 Dependencies and the §5.8 contract) compared with one source (CDT25, proof of Theorem 7.3.3, pp.690–691), none shared beyond the theorems' names; largest share CDT25, 58 of 64 page locators; contents not compared, as no layer is added, removed or reordered.

Research link: §7.9 is the arithmetic step (Chudnovsky; Bombieri–André; Katz 1970) in Calegari–Dimitrov–Tang's Theorem 7.3.3 on vector-valued modular forms (CDT25, 2025); the roadmap's headline is their proof of the unbounded denominators conjecture. Rests on the README summary and CDT25 §7.3.

## Not verifiable

- DGS94 (Theorem VII.2.1 and the meaning of "globally nilpotent" used at CDT25 p.691) was not opened; the roadmap's sketch at line 708 claims only nilpotence on a set of primes of density one, the form the supplier's §5.8 states.
- Ihara1994 is not cited in the changed text and is settled as uncertified.

## Source issues

- none

## For the human reviewers

- none
