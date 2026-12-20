# Review of BMWAlgebras (pull request #7188 at bab760d)
**Verdict:** accepted

**Summary.** Accepted: no finding. The change since `c56e455` is six lines: the section sign is added to four citations of other roadmaps on the Needs lines of 2.3, 7.3 and 8.1, which settles the one format note of the previous review; each cited section exists on main and states what the citing section uses, and no statement changed. There are no small corrections and no format notes; one question for the author is carried over. Nothing is left for a human to decide.

## Questions for the author

- 5.1: is "At `q = 1`, `ζ = 1` this is the cellular basis of the Brauer algebra (Enyang–Goodman §6.3)" your comparison of their formulas (6.2) with §6.3.1? It looks right, but Enyang–Goodman do not state it and I did not compare the branching factors of their Theorem 5.7 term by term (carried over; the sentence is unchanged).

## Previous findings

- The previous report had no finding (R-numbered); nothing to carry.
- N01 (previous format note) — repaired: the Needs lines now read `GeometricTopology §4.6.1` (2.3), `QuantumEnvelopingAlgebras §5.3; QuantumGroupsAtRootsOfUnity §6.3` (7.3) and `QuantumEnvelopingAlgebras §3.3` (8.1).

The repair introduced no new problem: the dependency check and the section check read the same supplier edges and report nothing.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 2.3, curl and circle factors of `D` (cites GeometricTopology §4.6.1) | `a ↦ −iλ⁻¹`, `x ↦ iz` in §4.6.1's `d = (a + a⁻¹)x⁻¹ − 1` | `a⁻¹ = iλ`; `a + a⁻¹ = i(λ − λ⁻¹)`; `d = (λ − λ⁻¹)/z − 1`; `−d = 1 + (λ⁻¹ − λ)/z = δ` by the relation of `Λ`; curl `+1`: `i·(−iλ⁻¹) = λ⁻¹` | holds | none |
| 2.3 Check, positive Hopf link | `L = x(a + a⁻¹) − d`, `μ = 2`, `w = 2` | `x(a + a⁻¹) = z(λ⁻¹ − λ) = z²(δ − 1)`; `−d = δ`; prefactor `(−1)³i² = 1`; `D = δ(z²(δ − 1) + δ) = δ² + z²δ(δ − 1)`; algebra side `δ² + zδ(λ⁻¹ − λ)` gives the same | agree | none |

The diff changes no statement; the rows of the earlier reviews stand for every untouched statement, as in the previous review, of `c56e455`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | GeometricTopology §4.6.1 | yes (main) | yes | the regular-isotopy construction gives the skein relation with `x`, the curl factors `a^{±1}`, `Λ(unknot) = 1`, the circle factor `d`; the split-union law for nonempty factors is in the same section |
| 7.3 | QuantumEnvelopingAlgebras §5.3 | yes (main) | yes | the modified algebra `U̇`, its integral form `U̇_A` and `U̇_A = ⊕ U_A 1_λ`, free over `A` |
| 7.3 | QuantumGroupsAtRootsOfUnity §6.3 | yes (main) | yes | the filtration theorem for based modules, through the canonical basis of `U̇`; the decomposition by dominant weights and the ideals stay a target of 7.3, as its text says |
| 8.1 | QuantumEnvelopingAlgebras §3.3 | yes (main) | yes | `U_A` at `v = 1` modulo `(K_μ − 1)` is the Kostant form, compatibly with the Hopf structures and base change |

- Cross-roadmap citations resolved on main: 4 (the table above); no open pull request drops or renumbers any of the four ids.
- Source locators: the diff adds and changes none; the sampled sections 2.3, 7.3 and 8.1 change only by the sign on their Needs lines.
- Library declarations: the diff names none; none opened this round.
- Automatic checks: every check passed. Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (six theorems); the file is unchanged since `c56e455`.
- The pull request's text against this head: unchanged and still right; the change of this round alters nothing it describes (the suppliers and their sections are the same).

Overlap check: read SchurWeyl, SpidersAndWebs, CyclotomicHeckeAlgebras, QuantumTypeAWebs, TypeAHeckeAlgebras; SchurWeyl owns §9.1 (Brauer's relations) and §9.3 (the symplectic first fundamental theorem), cited here; TypeAHeckeAlgebras owns §1.2, cited; nothing else shared.

Source independence: changed passages only: 3 Needs lines compared with no source, since the diff adds four section signs and no prose or locator; none shared. The largest share is Hu, about 45 of about 90 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again (independent, as in the earlier reviews).

Research link: Layers 3, 5 and 7 are Morton–Wassermann's basis theorem, Enyang–Goodman's (2017) Murphy cellular basis and Hu's (2011) integral type C Schur–Weyl duality; Layer 8 recovers Dipper–Doty–Hu (2008) at `q = 1`. This line rests on the README's sources and on Hu §1 as read.

Scope: mainstream mathematics — the headline targets are stated in Enyang–Goodman, Algebr. Represent. Theory 20 (2017) 71–121 (Theorems 6.4, 6.15), and Hu, Represent. Theory 15 (2011) 1–62 (Theorems 1.4, 1.5, Corollary 1.6). Morton–Wassermann is an unpublished arXiv preprint whose basis theorem Enyang–Goodman restate as Theorem 6.4. Venues were verified on Crossref and arXiv. No cited author is the pull request's author.

## Not verifiable

- The items of the earlier reviews stand (Kauffman 1990, Birman–Wenzl, Murakami, Lusztig 29.1.1 and 29.2, Oehms, Kashiwara, Du–Parshall–Scott, Dipper–Doty–Hu, Enyang 2004, Chari–Pressley, Hayashi, Murphy 1995, Xi 2000): not opened; the diff touches none of their locators.

## Source issues

- none

## For the human reviewers

- none
