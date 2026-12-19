# Review of SeifertFiberedSpaces (pull request #7165 at 7d9dc00)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The four findings of the previous review (the uniqueness of transverse Euclidean structures in §4.1, the bounded route of §2.4, the pants decomposition of §1.6, the fibre sign of §5.1) are repaired, each recomputed at this head, and so are its small correction and two format notes. There are no small corrections and no format notes; one question for the author is carried over, and three points are left to the human reviewers.

## Questions for the author

- Scott's 1978 paper has a published correction (J. London Math. Soc. (2) 32 (1985), 217–220). Does the "§3" locator of §7.3 rely on the corrected part? Both texts are behind the publisher's paywall, so I could not check.

## Previous findings

- R01 — repaired: §4.1 now "unique up to isotopy and scaling when `Q` is closed and either `χ° > 0` or `Q` is `S²(3, 3, 3)`, `S²(2, 4, 4)` or `S²(2, 3, 6)`", with `ℍ²` for `T²`, `S²(2, 2, 2, 2)` and a half-line for `K`, `P²(2, 2)`.
- R02 — repaired: §2.4 applies the vertical-or-horizontal theorem once to the union of the `f(Aᵢ)`, says the disconnected form is "proved here by his proof of Proposition 1.12", and excludes the horizontal case by `χ°(Q_N) ≠ 0`.
- R03 — repaired: §1.6 adds the fold, "identifying it with itself through a reflection of the circle, whose two fixed points become cone points of angle `π`", and says when one is needed.
- R04 — repaired: §5.1 now "it need not be defined on the kernel: for `K × S¹` over `T²` it is not (Checks)".
- C01 — repaired: §2.4's statement adds "the same holds when `M` and `N` are closed and each has base `S²(3, 3, 3)`, `S²(2, 4, 4)` or `S²(2, 3, 6)`", and the closed route names these bases.
- N01 — repaired: References name the file `3Mfds.pdf` and give the other file's numbers; both checked against the two texts.
- N02 — repaired: "[Hem] J. Hempel, *3-Manifolds*, Ann. of Math. Studies 86, Princeton University Press, 1976: Theorem 10.5".
- Question on §2.4's Assembly — answered in the text: an automorphism that is the identity on `π₁ᵒʳᵇ(Q_M)` and inverts `t` is realized by a fibre-reversing homeomorphism over the identity of `Q_M`, and `g` is composed with it.

## Verified sound

| statement | instances tried | values computed (README / computed) | result | change |
|---|---|---|---|---|
| 1.6 hyperbolic structures, route with folds | `D²(2,2,2)`; `P²(2,2,2)`; `D²(2,2,2,2)`; `D²(2,2,3)` | one piece {∂, 2, fold}: `χ° = −1/2`; {cross-cap, 2, fold}: `−1/2`; {∂,2,c}, {c,2,fold}: `−1/2` each; no fold needed | holds | none |
| 1.6 a fold keeps `χ°` and gives order 2 | a folded circle against `D²(2,2)` | `1 − 1/2 − 1/2 = 0`, so `χ°(Q₀) = χ°(Q)`; angle `π` on one side of a geodesic gives cone angle `π` | holds | none |
| 1.6 "a fold is needed when…" | disc or `P²` with `k ≥ 3` cone points of order 2; annulus `(2,2)`; `P²(2,2,3)` | a sphere with `≥ 4` holes has two end pieces, one without ∂: `D²(2,2)`, `χ° = 0`; {∂,2,c},{c,2,∂}; {x,2},{2,3}: no fold | holds | none |
| 2.4 statement with triangle bases | torus bundles of orders 3, 4, 6 (`e = 0`); Nil (`e ≠ 0`) | centre `⟨sⁿ⟩` is the only maximal normal `ℤ` (no invariant line in `ℤ²`); `e ≠ 0` already in the statement | holds | none |
| 2.4 bounded route, union of annuli | pants `× S¹` with three arcs; `M` over annulus, Möbius band, `D²(2,2)` | each `Aᵢ` essential in `M` itself; no cut manifolds used; bases with `χ° = 0`: `T² × I`, `K × I`, `Mb × S¹`, `K̃`, all excluded | holds | none |
| 2.4 disconnected form of Hatcher 1.12 | his proof read step by step | components treated together (Hat lines 738–746); vertical and horizontal circles in `∂M₁` cannot be disjoint (line 757): all vertical or all horizontal | holds | none |
| 2.4 Assembly, `t ↦ t⁻¹` over the identity | `S¹ × Σ₂`; a cone point `(m, k)` | `c ↦ c tⁿ` needs `m n = −2k`, so `m = 2`, and `e = −e = 0`; reversed invariants `(2, −1) ≡ (2, 1)`, `e = 0`: equal, so the homeomorphism exists | holds | none |
| 4.1 uniqueness and moduli | `T²`, `S²(2,2,2,2)`; `K`, `P²(2,2)`; triangle orbifolds; `S²(n,n)`, `S²(2,2,n)` | lattice shape in `ℍ²`; rectangular lattice, side ratio in `(0, ∞)`; dimension `3h − 6 + 2k = 1` for `P²(2,2)`; triangle groups rigid; spherical ones rigid | holds | none |
| 5.1 sign on the kernel | `K × S¹` over `T²` (Check); pullback to `Σ₂` | `Φ_1 = (t, −θ, b)` isotopic to the identity: both signs; over `Σ₂` degree forced `+1` / "need not be defined" | holds | none |

The rows of the previous review for the untouched statements stand as in that review, of `b98f5c0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | FuchsianOrbifolds §§2.1, 2.3, 2.6, 4.5 | yes, main | yes | headings read |
| 2.4 | GeometricTopology §§1.7.2, 8.1, 8.4 | yes, main | yes | §8.4's essential-surface bullet is for a connected surface; the README now says so and derives the form it uses; classification bullet read |
| 2.4 | GraphManifolds §2.7 | yes, main | yes | heading read |
| 2.4 | TeichmullerGeometry §5.2 | yes, main | yes | heading read |
| 5.1 | GraphManifolds §§2.1, 2.4 | yes, main | yes | headings read |
| 5.1 | GeometricTopology §1.7.2 | yes, main | yes | heading read |

- Source locators checked against the text this round: in Hatcher's `3Mfds.pdf`, Propositions 1.12, 1.13, 1.14, Lemmas 1.16, 1.18, Proposition 2.4 with its proof (Hat lines 707–763, 811, 837, 884, 928, 1278–1316); in `3M.pdf`, Propositions 1.11–1.13 and Lemmas 1.14, 1.16 and the preface's "1999 and 2000" (lines 17, 606, 703, 728, 761, 790). The correspondence the References give is exact.
- Library declarations: no Lean statement changed; none opened again.
- Cross-roadmap citations resolved: the 6 rows above, against main.
- Automatic checks: all passed. The dependency check printed `depcheck: 47 roadmaps, 158 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` is unchanged since `b98f5c0`; it gave 8 `sorry` warnings and no errors.
- Nothing changed outside the folder. The pull request's title and description were read against this head: no sentence is contradicted, and the change removes or renumbers nothing they describe.

Overlap check: read CharacteristicSubmanifoldsOfThreeManifolds, GeometrizationAndItsConsequences, PositivityOfUniversalPairings, HyperbolizationOfHakenManifolds and VirtualPropertiesOfThreeManifoldGroups (open), and GraphManifolds, TeichmullerGeometry and SurfaceBundlesAndMappingClassGroupsOfSpheres (main), as in the previous review; the change adds no object, and nothing has two owners.

Source independence: changed passages only; 4 passages (the fold of §1.6, the annulus system of §2.4, the Assembly of §2.4, the moduli of §4.1) compared with 1 source (Hatcher, proofs of Propositions 1.12 and 2.4), none shared. No layer was added, removed or reordered, so the arrangement was not compared again. Sco83's text was not read.

Research link: Layer 5 supplies the Seifert-piece facts that Calegari–Freedman–Walker (2010) use for positivity of the universal pairing; Layer 7 is the Seifert case of Agol's virtual Haken theorem (2013, Theorem 9.1) and Scott's LERF theorem (1978); Layer 6 is Waldhausen's (1967) Seifert fibre space theorem. Rests on the README and the CFW and Agol texts.

Scope: mainstream mathematics — geometric topology, stated in Scott, Bull. London Math. Soc. 15 (1983); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Scott, J. London Math. Soc. (2) 17 (1978); Waldhausen, Topology 6 (1967); venues from DOIs and earlier rounds' publisher records; no cited author is the pull request's author.

## Not verifiable

- Sco83: every locator, so Scott's §4 in the changed §4.1 and Theorem 3.9 and §3 in the changed §2.4; the publisher's page is paywalled and no legal copy was found.
- Rat, §3.5 (the changed §1.6) and Hem, Theorem 10.5 (the new reference): books, not read.
- Sco78, §3 (§7.3), Wal67b and Jac, Chapter VI (§6.1): as in the previous review.

## Source issues

- **Error** in CFW at Theorem 4.17, arXiv v3 p. 23: the source says every automorphism of a sufficiently large Seifert space off Theorem 4.13's list, other than `T² × I` and `T³`, is isotopic to a fibre-permuting one; it should also exclude the Hantzsche–Wendt manifold `M(−1, 0; 1/2, −1/2)`; affects a stated result.

## For the human reviewers

- Not tested: Sco83, tied with Hatcher for the largest share of the locators (17 of 53 in the layers), could not be read legally, so wording and arrangement were not checked against it.
- Licence: the only copy of Sco83 found in an earlier round was one taken from a third party's course page, which is not a legal place to read it; no review used it for any locator.
- §§5.2 and 5.5 state corrected forms of Calegari–Freedman–Walker's Theorem 4.17 and gluing number that no refereed source states in this form; the Hantzsche–Wendt computation was redone in the previous round.
