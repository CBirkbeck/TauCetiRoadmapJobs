# Review of ShimuraCompactifications (pull request #9810 at 49522a4)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `f3fbafb`, and its change against `main` is still the one supplier addition, §6.19 (iterated Frobenius and Verschiebung), at the end of Layer 6. This round read the pull request's title and description against this head: the one point of the previous review about them (a supplier addition to SchemeAndStackFoundations that the head no longer makes) is repaired, and what they say of this folder agrees with the head. Accepted with no finding; one small correction and four format notes are carried over (two of the five on text the pull request did not write), none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: Layer 6's opening says the Klingen correspondence closes the layer, but §§6.18 and 6.19 follow it

The opening of Layer 6 (`TauCetiRoadmap/ShimuraCompactifications/README.md`, line 1821) says that the compactified Klingen correspondence "closes the layer". At this head 6.16–6.17 are followed by 6.18 (already so at `8c4420f`) and by 6.19, so a reader looking for the layer's last sections is sent to the wrong place. A supplier addition may not edit that old line, so this is for a separate pull request: say that the Klingen correspondence (6.16–6.17) is followed by the Frobenius and Verschiebung of commutative group schemes (6.18–6.19).

## N01 — §6.19's route uses two Tau Ceti statements that its *Needs:* line does not name

At the pin, Tau Ceti's `F_n` is the relative Frobenius along the `n`-fold Frobenius of `S`, not the composite §6.19 defines. `AlgebraicGeometry.Scheme.Hom.iterateRelativeFrobenius_add` (`TauCeti/AlgebraicGeometry/Frobenius/Twist.lean`) identifies the two, and `AlgebraicGeometry.Scheme.Hom.finrank_comp` (`TauCeti/AlgebraicGeometry/Morphisms/Flat/Rank.lean`) is "ranks multiply along composites". Adding both names to the line at 2270–2272 would point an implementer to them.

## N02 — §6.19 writes the twist `G^(p)`, `G^(pⁿ)` and `[pⁿ]_(G^(pⁿ))`, where 6.15 and 6.18 write `G^{(p)}` and `[p]_{G^{(p)}}`

The same object in one layer; one notation would do.

## N03 — The third Check of §6.19 (line 2278) holds for every elliptic curve, not only a supersingular one

For an ordinary curve too, `deg F_n = pⁿ`, `deg [pⁿ] = p^(2n)` and so `deg V_n = pⁿ`. Either drop "supersingular", or say what the supersingular case adds: there `V_n` is purely inseparable, while for an ordinary curve `V_1` is separable.

## N04 — Untouched text: §0.22 gives Mathlib's `TotalAddMonoidAlgebra` API without its namespace and leaves the carrier off its *Needs:* line

The bare `coeff_mul`, `nonUnitalSemiring`, `semiring` and `single_mul_single` (lines 655–658 and 687) are declarations of the `TotalAddMonoidAlgebra` namespace (`Mathlib/Algebra/TotalMonoidAlgebra/Defs.lean`), and the *Needs:* paragraph of §0.22 does not list `TotalAddMonoidAlgebra`, the type the section is built on. For a separate pull request.

## Previous findings

The previous review (at `f3fbafb`) had no finding. Its small corrections and format notes, at this head:

- C01 — not repaired: line 1821 still reads "closes the layer"; the text is `main`'s and the addition may not edit it. Carried as C01.
- C02 — repaired: the description now says "Tangent modules of a group scheme over a base are defined in this roadmap's §1.1 (g)" and lists three supplier additions; no folder of SchemeAndStackFoundations is changed.
- N01–N04 — not repaired, the folder being unchanged; carried as N01–N04, each read again at this head.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.19 as AbelianDualityAndLifting §3.5 (a) cites it at this head (`n ≥ 1`, `H ≅ G^(pⁿ)`) | `n = 1`; `n = 2` on an elliptic curve; `G_m`, `n = 3`; `n = 0` | `n = 1`: rank `p^g`, equal to 6.18. `E`, `n = 2`: `deg F_2 = p²`, `deg [p²] = p⁴`, `deg V_2 = p²`. `G_m`: `F_3 = z^(p³) = [p³]`, `V_3 = id`. `n = 0`: not cited to 6.19; `F_c = c⁻¹`, rank `1 = p⁰` | the citation covers the use; `n = 0` is handled by the consumer itself | none |
| 6.19 Check, supersingular elliptic curve | ordinary and supersingular `E` | both: `pⁿ · deg V_n = p^(2n)`, so `deg V_n = pⁿ` | true, not specific | N03 |
| Layer 6 opening: Klingen "closes the layer" | heading order at this head | 6.16, 6.17, 6.18, 6.19, Examples | false at the base and at the head | C01 |
| 8.55 `proper_flat_globalFunctions_baseChange` (the one Lean statement, untouched) | elaboration at this head | one `sorry` warning at line 46, nothing else | unchanged | none |

The rows of the other statements stand as in the previous review, of `f3fbafb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.19 | (this roadmap) §6.18 | yes | yes | no other roadmap is cited by the pull request's section |
| 6.19 | Tau Ceti `AlgebraicGeometry.Scheme.iterateRelativeFrobeniusCommGrpHom` | yes, `Frobenius/Twist.lean` | yes | `F_n` as a homomorphism |
| 6.19 | Tau Ceti `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension` | yes, `Frobenius/Smooth.lean` | yes | rank `p^g` of `F_1` |

- Change since `f3fbafb`: none in the folder (the diff is empty); the pins are unchanged. Against the merge base `8c4420f`: 27 insertions, 0 deletions, one heading added (6.19), 10 layers at both ends, `Suggested.lean` unchanged, no unit's fingerprint changes.
- Library declarations opened again at the Tau Ceti pin: `iterateRelativeFrobeniusCommGrpHom` and `Hom.iterateRelativeFrobenius_add` (`Frobenius/Twist.lean`), `Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension` (`Frobenius/Smooth.lean`), `Hom.finrank_comp` (`Morphisms/Flat/Rank.lean`).
- Cross-roadmap citations resolved: the citations of this folder's §§6.18 and 6.19 in AbelianDualityAndLifting at this head (§3.5 (a) and its route, the Dependencies of Layer 3, the supplier contract) state what 6.18 and 6.19 state, with `n ≥ 1` for 6.19.
- Pull request text, read against this head: the title names the roadmap the pull request adds; the description names the three supplier additions, this folder among them ("iterated Frobenius and Verschiebung in ShimuraCompactifications"), five sections of AbelianSchemesAndArithmeticModuli (A1.10, A2.11, A2.12, A3.14, A7.10 at the head), §5.6 of GroupSchemesOverABase with its theorem, and that SchemeAndStackFoundations Layer 0 on main ends at §0.32 (so it does). No sentence about this folder is contradicted; no section or declaration of this folder is removed or renumbered and no supplier of it is added or dropped.
- Other changes of the pull request: none outside its four roadmap folders and its fingerprint-change record.
- Automatic checks: every check passed at this head. My runs: `depcheck: 170 roadmaps, 1187 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26`; `Suggested.lean` elaborates with the one `sorry` warning.
- `metadata.toml`: `topic = "math.AG"`, `core = true`.
- Filed text: none found.

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties and AbelianSchemesAndArithmeticModuli (with this pull request's additions) in the previous review, and the overlap facts again at this head; nothing shared: the iterated Frobenius and Verschiebung of commutative group schemes are owned here and consumed by AbelianDualityAndLifting. The other open pull request that changes this roadmap merges cleanly with this head. The ids that two open pull requests add to AbelianSchemesAndArithmeticModuli (A1.10, A2.11, A2.12) are that folder's: the second to merge renumbers its addition and its citations.

Source independence: changed passages only; no passage of the folder changed since `f3fbafb`, so none was compared in this round (the previous review compared four passages of §6.19 with two texts, none shared); largest share [Lan], 66 of 217 locators by an earlier review's count; contents not compared: the change adds, removes and reorders no layer.

Research link: the roadmap's targets are the arithmetic toroidal and minimal compactifications of Pink (1990), Lan (2013) and Madapusi Pera (2019), which carry higher coherent cohomology (Pilloni 2020). §6.19 iterates the Frobenius–Verschiebung of 6.18, on which the boundary Hasse invariant of 6.15 rests. Rests on the README's Summary, §§6.15 and 6.18, and its references.

Scope: mainstream mathematics — headline targets in Pink (Bonner Math. Schriften 209, 1990), Lan (LMS Monographs 36, Princeton UP, 2013), Madapusi Pera (Ann. Sci. ÉNS 52, 2019), venues from the README's references; §6.19 iterates SGA 3 VII_A's Frobenius–Verschiebung (6.18). Author's work: [BHW], refereed (Ann. Inst. Fourier 73, 2023), unused by the change.

## Not verifiable

- The fifteen targets of the seeded sample lie in text that did not change since `f3fbafb` and that the pull request does not affect; their locators were not opened in this round.
- SGA 3, Exposé VII_A §§4.1–4.3 (the main locator of 6.18) was not opened: 6.18 is untouched, and 6.19 cites no source.
- The venues of Pink, Lan, Madapusi Pera and [BHW] were taken from the README's references; the publishers' pages were not opened.
- The description's generated blocks (the dependency list and the merge order) are outside the check of the text and were not verified.

## Source issues

- none

## For the human reviewers

- none
