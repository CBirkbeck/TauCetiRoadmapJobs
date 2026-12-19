# Review of HilbertCubeAndZSets (pull request #7209 at 6e363da)
**Verdict:** accepted

**Summary.** Accepted: no finding. The seven findings of the previous review that lay inside this folder are repaired at this head (the three false Lean statements, the route of §4.2 from `ℓ²` to the cap-set machinery, the covering-dimension input, the endface route of §3.1, the two missing headlines), and the eighth, about WhiteheadTorsionAndSCobordism, is settled at that roadmap's open head. The new route of §4.2 through the elliptical Hilbert cube was checked against Bessaga–Pełczyński and Dijkstra–van Mill at its locators. There is one small correction, not blocking, and one question for the author. One fact is noted for the human reviewers: van Mill's book could not be read.

Earlier findings (previous review, at f0552b3):

- R01 — repaired: `HilbertCube.isZSet_endface` now carries `(hc : c = 0 ∨ c = 1)`.
- R02 — repaired: §4.2 states three targets ("The elliptical Hilbert cube", "The unit sphere", "Stereographic projection") and the chain `ℓ² ≅ S ∖ {pt} ≅ rbd K ∖ {pt} ≅ s ∖ {pt} ≅ s`.
- R03 — repaired: `HilbertCube.exists_homeomorph_extension` now has `(hε₀ : 0 < ε)`.
- R04 — repaired: `IsZSet.interior_eq_empty` now has `[MetrizableSpace X]`.
- R05 — repaired: §1.1 no longer claims a covering dimension; §2.2 has "`Q` is not a finite-dimensional cube" proved from Z-sets (interior points of `Iⁿ` against points of `Q`).
- R06 — repaired: the first target of §3.1 reads "the theorem for `A`, `B` contained in a single endface", with no route clause.
- R07 — repaired: `HilbertCube.isGδ_and_dense_setOf_isZEmbedding` and `HilbertCube.IsCapSet.nonempty_homeomorph_compl` are stated.
- R08 — not repaired: deferred (D01)

## Deferred findings

- D01 — resolved: WhiteheadTorsionAndSCobordism §4.1 at its open head cites HilbertCubeAndZSets §§1.1, 2.2, 3.1, 3.2 and takes its Z-sets from this roadmap's Conventions.

## C01 — The second Check of §3.2 holds for every homeomorphism of `Q`

The Check says that for the constant sequences `0` and `1` "the theorem provides one that moves no point by `1 + δ`" (§3.2, Checks, line 310–312). Since `ρ ≤ 1` on all of `Q` (§1.1), every self-map of `Q` moves no point by `1 + δ`, so this instance cannot tell the estimated form from plain homogeneity. An instance that could fail: for `x`, `y` differing only in coordinate `n`, where they are `0` and `1`, `ρ x y = 2⁻ⁿ⁻¹`, and the estimated form gives a homeomorphism with `H x = y` that moves no point by `2⁻ⁿ⁻¹ + δ`, although coordinate `n` of `x` travels the whole interval.

## Questions for the author

- §4.2, "The elliptical Hilbert cube": the route takes `K ≃ₜ Q` "by an elementary argument (van Mill, §6.6, …)". Dijkstra and van Mill (p. 148) confirm that such an argument is there, but the book could not be read. Which argument is meant, and does it use only §§1.1–3.1 of this roadmap? The alternative the same page names, Keller's theorem, belongs to HilbertCubeManifolds, a later roadmap; a sentence naming the inputs of the elementary argument would let an implementer see that no later roadmap is needed.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| Conventions: `2ρ` is the Bessaga–Pełczyński metric | `t ↦ 2t − 1`, index shift by 1 | `∑_{i≥1} 2⁻ⁱ·2·|x(i−1) − y(i−1)| = 2·∑_n 2⁻ⁿ⁻¹|x n − y n|`; BP70 line 93–98 has `∑ 2⁻ⁱ|x(i) − y(i)|` on `[−1,1]` | holds | none |
| Conventions: `PiCountable.metricSpace` truncates at `2⁻ⁿ` | Mathlib `PiNat.lean` docstring | `dist x y = ∑' i, min (1/2)^(encode i) (dist (x i) (y i))`; a `protected def` | holds | none |
| 1.1 `ρ`, Checks, sections | constants 0, 1; one coordinate; tail fill | `ρ(0,1) = ∑2⁻ⁿ⁻¹ = 1`; `2⁻ⁿ⁻¹`; `∑_{k≥n} 2⁻ᵏ⁻¹ = 2⁻ⁿ` | holds | none |
| 1.1 convex model (Lean) | endpoints `±1/(n+1)` | map gives 0 and 1; `∑ 1/(n+1)² < ∞`; unit box has `‖e n − e m‖ = √2` | holds | none |
| 1.2 homotopy onto the pseudo-boundary (Lean) | `t = 1`, `t ∈ [1/(n+2), 1/(n+1)]`, `t → 0` | `t = 1`: coordinate 0 is 0; in each interval coordinate `n` or `n+1` is 0; only coordinates `≥ n` move, so `ρ ≤ 2⁻ⁿ` | holds | none |
| 2.1 empty interior (Lean, with `MetrizableSpace`) | open `U ⊆ A`, `x ∈ U` | cover `{U, X ∖ {x}}` forces `f x ∈ U ⊆ A` | holds | none |
| 2.1 Checks | `{0}`, `{1/2}` in `[0,1]`; discrete; `ℚ` | `(1−ε)x + ε` moves `≤ ε`; one-sided image moves 0 or 1 by `≥ 1/2`; singleton cover forces `f = id`; clopen partition of `ℚ` | holds | none |
| 2.2 equivalence 1 ⇔ 2 ⇔ 3 (Lean ×2) | `X = ∅`; `X` a point, `A = X`; `n = 0` | `∅`: all hold; point: no `f` misses `A`, `∅` not homotopy dense, cube map cannot miss: all false | holds | none |
| 2.2 countable unions (Lean) | pseudo-boundary of `Q` | σ-Z-set, dense, not closed, not a Z-set: `hcl` needed and present | holds | none |
| 2.2 closed subsets of pseudo-boundary or pseudo-interior | homotopies of §1.2 | complement contains a homotopy dense set; BP70 Prop. 2.2 (b), Cor. 2.7 | holds | none |
| 2.2 `isZSet_endface` (Lean) | `c = 1/2` | excluded by `hc`; README Check `{x 0 = 1/2}` not a Z-set (disconnected complement) | consistent | none |
| 2.2 Bowers–Walsh | comb, `p = (0,0)` | TOR85 line 46–52: Z-set, not strong Z-set | holds | none |
| 2.3 dense `G_δ` (Lean) and insertion Check | `A = ∅`; insert 0 at `n` | `C(∅,Q)` a point, empty range a Z-set; `2⁻ⁿ⁻¹ + ∑_{k>n} 2⁻ᵏ⁻¹ = 2⁻ⁿ` | holds | none |
| 3.1 estimated theorem (Lean) | `A = B = ∅`, `ε ≤ 0`; `ε > 1` | `ε ≤ 0` excluded by `hε₀`; `ρ ≤ 1 < ε` admits every `h` | holds | none |
| 3.1 moving a Z-set into one endface | `A = W 0 0 ∪ W 0 1` | embedding into `W n 0` within `2⁻ⁿ` (§2.3), then the estimated theorem: `n` with `2⁻ⁿ < ε` | holds | none |
| 3.1 corners Check | swap `(1,0)`, `(1,1)` | not in the dihedral group of the square | holds | none |
| 3.2 homogeneity (Lean), Checks | constants 0, 1 | `ρ = 1`; bound `1 + δ` holds for every map since `ρ ≤ 1` | Check vacuous | C01 |
| 4.1 cap set definition (Lean) | `M = ∅`; one endface; `Q` | `∅`: no embedding of a nonempty `K` into `∅`; endface not dense; `Q` not σ-Z by Baire | holds | none |
| 4.1 endfaces over infinite `S` | `S` = odd numbers | `B(Q_S) × Q_{ℕ∖S}`, dense since `S` infinite | holds | none |
| 4.1 uniqueness, complement (Lean ×2) | `M = N` | identity; `Q ∖ B(Q)` is the pseudo-interior `≅ s` (§1.2) | holds | none |
| 4.2 elliptical cube | `K` unit ball in `ℝ^ℕ` | compact convex in a Fréchet space, `0 ∈ rint K`, `rint K = {∑ < 1}`; BP70 Props. 2.6, 6.2, 6.5 at pp. 162, 181, 182 | holds | question |
| 4.2 unit sphere | `x k → x` coordinatewise in `S` | bounded, so `⟪x k, x⟫ → 1`; `‖x k − x‖² = 2 − 2⟪x k, x⟫ → 0` | holds | none |
| 4.2 stereographic | Mathlib `stereographic` | `OpenPartialHomeomorph (sphere 0 1) (ℝ ∙ v)ᗮ`, source `{v}ᶜ`, target `univ` | holds | none |
| 4.2 Anderson's theorem (Lean), chain | each link | `ℓ² ≅ S∖pt` (stereographic), `S ≅ rbd K`, `rbd K ≅ s` (6.5 + §1.2), `s∖pt ≅ s` (§4.1) | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | AbsoluteRetractsAndExtensors §2.1 | yes | yes | covers, closeness, `𝒰`-homotopies |
| Conventions | AbsoluteRetractsAndExtensors §5.1 | yes | yes | homotopy dense, same definition as the local Lean copy |
| 1.1 | AbsoluteRetractsAndExtensors §1.2 | yes | yes | metrizable convex sets are ARs |
| 1.1 | AbsoluteRetractsAndExtensors §1.4 | yes | yes | countable products of ARs |
| 1.2 | AbsoluteRetractsAndExtensors §1.2 | yes | yes | |
| 1.2 | AbsoluteRetractsAndExtensors §5.1 | yes | yes | |
| 2.1 | AbsoluteRetractsAndExtensors §2.1 | yes | yes | |
| 2.1 | AbsoluteRetractsAndExtensors §5.1 | yes | yes | "Control" bullet, metrizable `X` |
| 2.2 | AbsoluteRetractsAndExtensors §2.2 | yes | yes | homotopy extension |
| 2.2 | AbsoluteRetractsAndExtensors §2.3 | yes | yes | close maps are homotopic with control |
| 2.2 | AbsoluteRetractsAndExtensors §5.1 | yes | yes | `A ∩ U` homotopy dense in `U` |
| 2.2 | AbsoluteRetractsAndExtensors §5.2 | yes | yes | its statement 2 for `X ∖ A` is statement 4 here |
| 3.1 | CellLikeMapsAndNearHomeomorphisms §1.2 | yes | yes | compact form |
| 4.1 | CellLikeMapsAndNearHomeomorphisms §1.2 | yes | yes | compact form |

- Downstream use: Anderson's estimated extension theorem (§3.1; HilbertCubeManifolds, HilbertSpaceManifolds and WhiteheadTorsionAndSCobordism cite it), 7 clauses: Q → `HilbertCube`; ρ → `HilbertCube.rho`; Z-set → `IsZSet` (§2.1); `A ≃ₜ B` → Mathlib `Homeomorph`; `0 < ε` → `hε₀`; smallness of `h` → `hε`; limit homeomorphism → CellLikeMapsAndNearHomeomorphisms §1.2. Stated in Lean; elaborates.
- Downstream use: `ℓ² ≃ₜ ℕ → ℝ` (§4.2; HilbertSpaceManifolds), 5 clauses: `ℓ²` → Mathlib `lp`; `s` → `ℕ → ℝ`; `ℓ² ≅ S ∖ pt` → Mathlib `stereographic`; `S ≅ rbd K ≅ s` → §4.2 targets on §§1.2, 4.1; `s ∖ pt ≅ s` → §4.1. Stated in Lean; elaborates.
- Downstream use: Z-sets in ANRs (§2.2; both manifold roadmaps), 5 clauses: ANR → local copy of AbsoluteRetractsAndExtensors Conventions; homotopy dense → its §5.1; cubes → `Fin n → unitInterval`; closeness → its §2.1; countable union → Mathlib Baire, `IsCompletelyMetrizableSpace`. Stated in Lean; elaborates.
- Source locators checked against the text: 15 (BP70 §1 p. 157, Prop. 2.2 and 2.3 p. 160, Prop. 2.6 p. 162, Cor. 2.7 and Thm 3.1 p. 163, Prop. 6.2 p. 181, Prop. 6.5 p. 182; DvM92 p. 148 Z-set definition, pp. 147–148 outline, p. 148 sphere; TOR78 Cor. 2.7 p. 100, `Z_k`-sets p. 102, Cor. 3.3 p. 103; TOR85 Example A2).
- Library declarations opened at the pins: `isCompact_univ_pi` (Compact.lean), `exists_embedding_l_infty` (Urysohn.lean), `lp.instInnerProductSpace` (l2Space.lean), `stereographic` (Sphere.lean), `PiCountable.dist`/`metricSpace` (PiNat.lean), `TauCeti.noRetraction_diskBoundary` (BrouwerFixedPoint.lean); the eight Mathlib files of the supplier contracts exist. No Z-set, Hilbert cube or cap-set declaration at either pin.
- Cross-roadmap citations resolved: the 14 rows above at this head; WhiteheadTorsionAndSCobordism §4.1 at its open head; CantorSetAndCompactMetricSpaces scope on main.
- Elaboration: `Suggested.lean` elaborates, 19 `sorry` warnings and nothing else. Each elaborated signature was compared with its README statement: no difference. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, unfold-and-`simp`) on a copy: none of the 19 theorems closes.
- Automatic checks: all passed. Dependency check: `depcheck: 48 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Other changes of the pull request outside its five folders: none.
- Pull request text against the head: the bullet on this roadmap and the sentence on its imports agree with the head.

Overlap check: read WhiteheadTorsionAndSCobordism (the only roadmap the three closest lists name), CantorSetAndCompactMetricSpaces and PeanoContinuaAndHahnMazurkiewicz; the homogeneity of `Q`, `Q × Q ≃ₜ Q`, Z-sets and Anderson's extension theorem are owned here and WhiteheadTorsionAndSCobordism §4.1 now cites them; the other two share nothing (the Hilbert cube appears there in examples only).

Source independence: 7 passages compared with 4 sources (the Z-set and strong Z-set definitions and the outline of §4.2 with Dijkstra–van Mill §§1–2; the Hilbert cube bullet of §2.2, the cap-set definition and the elliptical-cube route with Bessaga–Pełczyński 2.2, 4.1, 6.2; the Bowers–Walsh example with Toruńczyk 1985; the countable-union route with Toruńczyk 1978), none shared beyond definitions the mathematics forces; largest share Bessaga–Pełczyński 1970, 8 of 24 locators (van Mill 1989 has 7 and could not be read); contents compared with Bessaga–Pełczyński 1970 (§§1–7): independent, since Layers 1 and 2 (ANR Z-set theory, Z-embeddings), homogeneity and compacta in `s` have no section there, its §§5 and 7 have no layer here, and the order Z-sets → extension → absorbers is forced by the *Needs:* lines of §§3.1 and 4.1.

Research link: Layers 2–4 are the Z-set and absorber theory on which Toruńczyk's characterisation of `ℓ²`-manifolds (1978, corrected 1985) and Bessaga–Pełczyński's skeleton method (1970) rest, and which Dijkstra–van Mill (1992) survey as the base of absorbing-set classification; rests on the README and on these four texts as read.

Scope: mainstream mathematics — Bessaga–Pełczyński, Fund. Math. 69 (1970); Toruńczyk, Fund. Math. 101 (1978) and 125 (1985); Dijkstra–van Mill, in Recent Progress in General Topology, Elsevier 1992; all four read. Anderson, Bull. AMS 72 (1966); Chapman, Trans. AMS 154 (1971); Keller, Math. Ann. 105 (1931), by Crossref records. No source is by the pull request's author.

## Not verifiable

- van Mill, *Infinite-Dimensional Topology*, North-Holland 1989: paywalled, no legal copy. Its seven locators (§§2.2, 2.3, 3.1 twice, 4.1, 4.2 twice) are unchecked; Dijkstra–van Mill p. 148 confirms only that §6.6 treats the elliptical Hilbert cube and Anderson's theorem.
- Sakai, *Topology of Infinite-Dimensional Manifolds*, Springer 2020: uncertified; §§2.8 and 2.10 unchecked.
- Anderson 1966, Chapman 1971 and Keller 1931: no readable legal copy; cited by title or name only.

## Source issues

- none

## For the human reviewers

- Not tested: van Mill 1989 carries 7 of the README's 24 source locators (one fewer than Bessaga–Pełczyński 1970, which was read); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
