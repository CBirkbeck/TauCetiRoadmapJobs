# Review of TanglesLongKnotsAndSatellites (pull request #3779 at 2f00bb9)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The two findings of the previous review, both about meridian signs (the product identity of §3.1 for endpoints of mixed orientation, and the generator `b` of the odd-`l` presentation of §6.2), are repaired, and so are its three small corrections; I recomputed each repaired statement and found no new defect. There is no small correction and one format note, which does not block. One question to the author stands from the previous round, and two facts about sources are left to the human reviewers.

## N01 — The closure formula of §1.3 refers forward to §3.1, which its *Needs:* line does not list

The closure formula now takes its loops `βᵢ`, `τᵢ` "as in 3.1" (line 258), while 1.3's *Needs:* line names only §1.2 and suppliers. No cycle arises (3.1 needs only §1.2). Either list §3.1 there, or say in 1.3 that only the definition of the loops is borrowed.

## Questions for the author

- Does KnottedSurfaceMovies §1.1 admit `M = C`? Its Convention 1 takes `M` a compact smooth 3-manifold with boundary and a fixed collar, while this README makes `C = D² × [0, 1]` a manifold with corners (Conventions, lines 81–82) and uses it as that `M` in 1.1. I could not tell whether that carrier allows corners away from the marked points or a corner smoothing is silently applied; in the second case the corner-smoothing comparison of 1.1 would be consumed before it is built. This head does not touch the passage.

## Previous findings

- R01 — repaired: "once around it counterclockwise (in `D² ⊂ ℂ`)"; "`βᵢ` is a positive meridian … when `T` is oriented upward there (sign `εᵢ = 1`) and the inverse of one when `T` is oriented downward". The cap is now a Check.
- R02 — repaired: "here `b⁻¹`, not `b`, is a positive meridian … the relator abelianizes to `a + b`"; "for odd `l` and `k = 2m`, `a` and `b⁻¹` are conjugate". A Check on `J(2, 1)` pins the sign.
- C01 — repaired: "over an algebraically closed field, every nonabelian representation is conjugate to one of these".
- C02 — repaired: "also `A ρ(v)⁻¹ − ρ(v)⁻¹ B = F_v · (A − B)`, whose `(1, 2)` entry is `F_v`"; item 5: "and this is `F_{wₖ^{−n}}`".
- C03 — repaired: "`[P] − w[λ_V] = 0` in `H₁(V) = ℤ`, which `[λ_V]` generates".
- Question (KnottedSurfaceMovies §1.1 and corners): not addressed by this head; asked again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.1 boundary word, base `x₀ = (i, 0)` | two punctures, loops counterclockwise, path order | `x₁x₂`: down west of `p₁`, under both, up east of `p₂` = boundary circle counterclockwise; from `(−i, 0)` it would be `x₂x₁` | true; base point change is needed and right | none |
| 3.1 signs | upward strand; `(2, 0)` boundary-parallel arc | counterclockwise loop links an upward strand `+1`; arc: `ε₂ = −ε₁`, `β₁β₂ = μ^{ε₁}μ^{−ε₁} = 1` = empty `τ`-product | true; Check true and separates the wrong variant (`μ² ≠ 1` in `ℤ`) | none |
| 3.1 against GeometricTopology 4.2.8 | Artin.A boundary word `x_0 ⋯ x_(n−1)`; Artin.G | `A_0` fixes `x_0x_1`; path-order product `β₁ ⋯ βₘ` matches it; Artin.G fixes no base point beyond "bottom basepoint" | consistent | none |
| 1.3 closure formula | orientation-free loops; Hopf link | faces glued carry counterclockwise loops to counterclockwise loops, any orientation; `σ₁²` relators give `x₁x₂ = x₂x₁`, `ℤ²` | true | N01 |
| 3.2 (cites 3.1) | string link, all strands upward | `εᵢ = ε′ᵢ = 1`, so `xᵢ ↦` positive meridian class under both maps | still true as written | none |
| 5.3 relative Seifert surfaces | `w = 0`; core | `[P] = w[λ_V]` in `H₁(V) = ℤ`; core: `[P] − [λ_V] = 0` | true | none |
| 6.2 even `l` | relator `a wₖⁿ b⁻¹ wₖ⁻ⁿ`, `k` even and odd | abelianizes to `a − b` for every `wₖ`; `b = wₖ⁻ⁿ a wₖⁿ` | true | none |
| 6.2 odd `l`, `k = 2m` | `m ∈ [0, 4]`, `n ∈ [0, 3]` by free reduction; `(k, l) = (2, 1)` | `(ab⁻¹)ᵐ a (a⁻¹b)ᵐ = a`; `wₖ^{−(n+1)} a wₖⁿ = g⁻¹ a g`, `g = (a⁻¹b)ᵐ wₖⁿ`; relator `↦ a + b`; `ab = ab⁻¹a⁻¹b ⟹ a = b⁻¹` | true (MPvL §2.3, after equation (6), read) | none |
| 6.2 Check *Unknot* | `l = 0` (`n = 0`) | relation `a = b`, group `ℤ` | true | none |
| 6.4 item 2, second identity | symbolic; 546 cases: `k ∈ [−6, 6]`, `n ∈ [−3, 3]`, 6 rational `(λ, u)` | `V(A − B)V = [[0, det V], [u det V, 0]]` given `V₂₁ = −uV₁₂`; `VA − BV`, `AV⁻¹ − V⁻¹B` both `= F_v(A − B)` exactly | true | none |
| 6.4 item 5 | trefoil `(2, 1)`, `λ = 2`, `u = 3` | `(1, 2)` entry of `Aρ(w₂) − ρ(w₂)B` `= 1/4 = y − 1 − u = F` | true | none |
| Summary, normal form | `ℝ`, elliptic `ρ(a)` | not conjugate to `A(λ)`, `λ ∈ ℝˣ`; sentence now restricted to algebraically closed fields, as item 1 and the Lean statement (`[IsAlgClosed K]`) | true | none |

The rows for untouched statements stand as in the previous review, of `105d18d`.

- Source locators checked against the text: 2 (MPvL equations (4)–(6), MPvL lines 418–425; the comparison `a ↦ a`, `b ↦ b⁻¹` for odd `l`, MPvL lines 486–490).
- Cross-roadmap citations resolved for the changed passages: GeometricTopology 4.2.8 (Artin.A, Artin.G, Check *Pure braid*) on main; GeometricTopology 4.3; SurfaceGroupCharacterVarieties §§0.4, 0.7 remain defined only by its open revision, which the description's dependency block names.
- Library declarations: no Lean statement changed; `rileyA`, `rileyB`, `rileyValue` and the three Riley theorems reread against the changed prose (same normalization, `[IsAlgClosed K]` in the normal form).
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `Suggested.lean` (unchanged since `105d18d`) elaborates with five `sorry` warnings and nothing else.
- Pull request text: title and description read against this head; nothing they say is contradicted (the description already has the criterion over every commutative ring and the normal form over algebraic closures).
- Overlap check: read GeometricTopologyPartII, GraphManifolds, GeometricTopology (main), DiagrammaticCoherence, KhovanovHomology as in the previous review; the change moves no ownership: Riley's normal form, criterion and polynomial and the `J(k, l)` groups are owned here; the Artin action and its markings by GeometricTopology 4.2.8; coordinate-free double-twist identities by SurfaceGroupCharacterVarieties §0.7; stacking laws by DiagrammaticCoherence §1.1.

Source independence: changed passages only; 4 passages compared with 1 source (MPvL §2.3), none shared beyond the forced formulas; largest share MPvL, as in the previous review (17 of 35 citations then); arrangement not compared again, the diff adds, removes and reorders no layer. Schubert, Schultens, Burde–Zieschang, Rolfsen, Lickorish could not be read.

Research link: Layer 6 supplies the `J(k, l)` groups, Riley's normal form and the Riley polynomial that Macasieb–Petersen–van Luijk (2011) use for character varieties of two-bridge knots; Layer 5 states Schubert's genus formula (1953) and Seifert's satellite Alexander formula (1950). Rests on the README (§6.4, Downstream consumers) and MPvL §§2–3.

## Not verifiable

- Schubert 1953 and Schultens 2021, Theorem 2 (5.3): no legal copy found; unchanged by this head apart from the homology group named in the existence argument, which was checked directly.
- Rolfsen §3.D and Hoste–Shanahan, Proposition 1 (6.2): not readable; the presentations were read in MPvL §2.3, which cites them.
- Burde–Zieschang, Lickorish, Seifert 1950, Riley 1984, Habegger–Lin 1990: as in the previous review; no changed passage rests on them.

## Source issues

- **Error** in MPvL at Remark 2.3, printed page 9 (arXiv version): the source says the representations for `(λ₀, r₀)` and `(λ₀⁻¹, r₀)` are conjugate in general only in a group larger than `SL₂(ℂ)`, and not in `SL₂(ℂ)` for `r₀ = 0`; it should be that for `r₀ ≠ 2` they are conjugate in `SL₂(ℂ)`, and for `r₀ = 2`, `λ₀² ≠ 1` not conjugate even in `GL₂(ℂ)`; affects a stated result.

## For the human reviewers

- README 6.1, lines 712–714, restates inline, with its locator, the four continued-fraction words of the 4-plat list in MPvL §2.3. I treated them as formulas, not as reused material.
- README 5.4 and References cite McConkey–Seaton, arXiv 2509.22939 (September 2025, a preprint), only as a readable restatement of Lickorish, Theorem 6.15; the primary locators (Seifert 1950, Lickorish) could not be read.
