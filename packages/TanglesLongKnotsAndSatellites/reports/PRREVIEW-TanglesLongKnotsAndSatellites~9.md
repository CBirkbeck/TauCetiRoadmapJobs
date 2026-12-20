# Review of TanglesLongKnotsAndSatellites (pull request #3779 at 174b3e8)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The 17 lines changed since the previous review repair its three small corrections: the diffeomorphism `C° ≅ B³` is now a radial rescaling damped to the identity near the centre, the supplier contract records that the rounded structure equals the product structure off the corner, and the description names TangentialBordism §2.1; the only Lean change drops an unused `simp` argument from a proof. The title and description agree with this head. There is no finding, no small correction and no format note; two facts about sources are left to the human reviewers, as before.

## Previous findings

- The previous review, of `5cda997`, had no finding (no R01).
- C01 (radial projection not smooth at the centre) — repaired: "a smooth radial rescaling from its centre, the identity near the centre and radial projection near the boundary, carries onto `B³`; radial projection itself is a homeomorphism but not smooth at the centre" (1.1, ball tangles).
- C02 (corner comparison rests on a property the contract did not record) — repaired: "That comparison assumes of it that the rounded smooth structure agrees with the product structure on the complement of the corner, as it does when the collar chart is `(r, θ) ↦ (r, 2θ)`" (From TangentialBordism); 1.1 points to it.
- C03 (description did not name the new supplier) — repaired: the description lists "the TangentialBordism roadmap (§2.1's corner rounding, …)" and says KnottedSurfaceMovies is "applied to the corner-rounded cylinder and to the ball".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 ball tangles: damped radial rescaling `C° → B³` is a diffeomorphism | rounded cylinder radius 1, half-height 1/2; ray in direction `u`, boundary at `R(u) ∈ [1/2, √5/2]` | `f_u(r) = r` for `r ≤ 1/4`, `r/R(u)` near `R(u)`; `1/4 < 1`, so a strictly increasing interpolation exists; `R` smooth in `u` (smooth boundary transverse to rays); Jacobian is the identity at 0 | true; undamped map has `ρ(x)/|x|` = 2 on the axis, 1 radially, not differentiable at 0, as the text now says | none |
| From TangentialBordism: rounded structure = product structure off the corner | quadrant `[0,∞)²`, chart `(r, θ) ↦ (r, 2θ)`, `θ ∈ [0, π/2]` | at `r > 0` the Jacobian of `θ ↦ 2θ` is 2, inverse `θ/2` smooth; at `r = 0` not a chart of the quadrant | true off `r = 0`; stated as an assumption on the supplier, with its justification | none |
| 1.1 corner comparison, as now worded | tangle through the interior of the collar of `Γ` | tangle meets `∂C` in open faces only; structures equal off `Γ` by the row above, so smoothness of the tangle agrees inside the collar too | consistent with the contract it cites | none |
| `twiceToEquator` (Suggested.lean): point lies in the orthogonal complement of the north pole | `x = (1, 2, 3)` | `⟨(0,0,0,1), (2,4,6,0)⟩ = 0`; the shortened `simp [northPole]` closes the goal at the pins | proof elaborates; definition unchanged | none |

The rows for all untouched statements stand as in the previous review, of `5cda997`.

- Change since `5cda997`: 15 lines of `README.md` (1.1 corner comparison and ball tangles; From TangentialBordism) and 1 proof line of `Suggested.lean`; no statement, section, target, source or `*Needs:*` line changed; no file changed outside the folder; the head merges with main without conflict.
- Cross-roadmap citation resolved on main: TangentialBordism §2.1, bullet "Corner rounding" (polar coordinates of a product collar; independence up to a diffeomorphism fixed away from a collar of the corner). All eight supplier roadmaps the README names are on main.
- Seeded sample: of its targets only 1.1 lies in the changed passages; the changed text cites the supplier above and no literature locator.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 54 roadmaps, 186 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else; no declaration's type changed, so the signatures stand as compared before.
- Pull request text read against this head: the title (adds the roadmap), the summary block and the prose agree with the README (headline results, generality of Riley's criterion and normal form, the suppliers named, what is left to GraphManifolds and GeometricTopologyPartII); nothing to correct.
- Overlap check: read GeometricTopologyPartII, GraphManifolds, GeometricTopology (main) as in the previous reviews; the change moves no ownership; nothing newly shared.

Source independence: changed passages only; 2 changed passages (1.1, From TangentialBordism) compared with the one supplier text they cite (TangentialBordism §2.1), none shared; no literature source is cited in them; largest share MPvL, as in the previous reviews (17 of 35 citations); arrangement not compared again, the diff adds, removes and reorders no layer. Schubert, Schultens, Burde–Zieschang, Rolfsen, Lickorish could not be read.

Research link: Layer 6 supplies the `J(k, l)` groups, Riley's normal form and the Riley polynomial that Macasieb–Petersen–van Luijk (2011) use for character varieties of two-bridge knots; Layer 5 states Schubert's genus formula (1953) and Seifert's satellite Alexander formula (1950). Rests on the README (§6.4, Downstream consumers) and MPvL §§2–3.

Scope: mainstream mathematics — knot theory: Schubert, Acta Math. 90 (1953); Seifert, Quart. J. Math. 1 (1950); Riley, Quart. J. Math. 35 (1984); Macasieb–Petersen–van Luijk, Proc. Lond. Math. Soc. 103 (2011); Budney, Topology 46 (2007); venues verified from publisher DOI metadata. No cited author is the pull request's author.

## Not verifiable

- Schubert 1953 and Schultens 2021, Theorem 2 (5.3): no legal copy found; unchanged by this head.
- Rolfsen §3.D and Hoste–Shanahan, Proposition 1 (6.2): not readable; unchanged by this head.
- Burde–Zieschang, Lickorish, Seifert 1950, Riley 1984, Habegger–Lin 1990: as in the previous reviews; no changed passage rests on them.

## Source issues

- **Error** in MPvL at Remark 2.3, printed page 9 (arXiv version): the source says the representations for `(λ₀, r₀)` and `(λ₀⁻¹, r₀)` are conjugate in general only in a group larger than `SL₂(ℂ)`, and not in `SL₂(ℂ)` for `r₀ = 0`; it should be that for `r₀ ≠ 2` they are conjugate in `SL₂(ℂ)`, and for `r₀ = 2`, `λ₀² ≠ 1` not conjugate even in `GL₂(ℂ)`; affects a stated result.

## For the human reviewers

- README 6.1 restates inline, with its locator, the four continued-fraction words of the 4-plat list in MPvL §2.3. I treated them as formulas, not as reused material.
- README 5.4 and References cite McConkey–Seaton, arXiv 2509.22939 (September 2025, a preprint), only as a readable restatement of Lickorish, Theorem 6.15; the primary locators (Seifert 1950, Lickorish) could not be read.
