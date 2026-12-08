# Review of EquivariantGlNLinkHomology (pull request #3924 at 7580dea)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new defect. The identification of the tensorands of §5.2 now carries the square-root hypothesis (each `g_λ` a square in `R[x]/((x − λ)^{N_λ})`), with a correct proof that it cannot be dropped and a correct sufficient condition, and the hypothesis is carried into §5.3, the Summary, the scope paragraph and the pull request's description; the route's descent and fullness steps now rest on a rank argument that I recomputed. There is one small correction (a sentence of §6.2 that the new hypothesis makes too wide) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — §6.2 still says that §5.3 computes the abutment "when `P` splits", which is now true only under the square-root hypothesis

In §6.2 (line 827) the abutment's "underlying vector space §5.3 computes when `P` splits". Over a field the gaps are automatically units, but since this change §5.3 claims nothing for a repeated root without the square-root hypothesis of §5.2: for `k = ℚ`, `P = x²(x − 2)` the polynomial splits and `g_0 = x − 2` is not a square in `ℚ[x]/(x²)` (the README's own example). Write "when `P` splits and, if some root is repeated, satisfies the square-root hypothesis of §5.2". The Summary's bullet on spectral sequences ("which the split deformation theorem computes", line 40) would take the same qualifier, for instance "computes when `P` splits as in that theorem".

## N01 — "a cup or a cap between `1`-labelled arcs" in the route of §5.2

The exponent `1` is that of the cup from the empty web to a `1`-labelled circle (a disc, `χ = 1`, boundary webs of `χ = 0`) and of the cap; "between `1`-labelled arcs" describes the saddle. Would read better as "on a `1`-labelled cup or cap it is `1`, and on a saddle between `1`-labelled arcs `−1`".

## Previous findings

- R01 — repaired: "Assume the *square-root hypothesis*: each `g_λ` is a square in `A_λ`, and fix `h_λ ∈ A_λ` with `h_λ² = g_λ`"; carried into the Summary, §5.3, the sentence after the targets and the scope paragraph.
- R02 — repaired: the route now takes spanning from "the images of a basis … and of its dual basis pair to the identity matrix" plus equality of ranks, and descent from the spanning; *Needs:* adds Foams §§2.8, 2.10.
- C01 — repaired: "From Foams" lists "§§1.1–1.2 (the Robert–Wagner coloring formula and its unit normalization, for §5.2)" and "§6.5 (relations as the kernel of compilation, for §5.2)".
- N01 — repaired: References list "Definition 66, Lemma 67 and Proposition 68 (§5.3)"; the sign sentence adds "the circles of type `(i, j)` with `i`, `j` both in `G_λ`".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §5.2 square-root hypothesis, sufficient condition | `g_λ = c_λ(1 + (x − λ)u)`; `R = ℚ`, `x²(x − 2)`; `ℚ(i√2)` | `binom(1/2, k) ∈ ℤ[1/2]`, series stops at `(x − λ)^{N_λ}`; over `ℚ`: `c_0 = −2`, not a square; over `ℚ(i√2)`: `h = i√2(1 − x/4)`, `h² = −2 + x` | holds | none |
| §5.2 "holds for coefficient systems over `ℂ`" | `R` a `ℂ`-algebra, roots not assumed in `ℂ` | `∏_z (λ − z)^{m_z} = 0` with comaximal factors, so `λ = z + nilpotent` on each factor of `R`; `c_λ` = nonzero complex number + nilpotent, a square; `2` a unit | holds | none |
| §5.2 necessity (`αβ = αγ = 1`, `βγ = g_λ`) | cup, cap, saddle; decorated sphere | Hom spaces `A_λ·cup`, `A_λ·cap`, `A_λ·saddle`; sphere: `ε_λ(p)` against `ε_λ(pβγ/g_λ)`; `(a + bx)² = a² + 2abx ≠ x − 2` over `ℚ` | holds | none |
| §5.2 route, additivity of the exponent | vertical gluing along `W'_i`; planar gluing along `k` vertical arcs | vertical: `χ(F) + χ(G) − χ(W'_i)` on both sides; planar: `−k` from the foam, `+k` from the two webs; integer since `χ(W_i) = χ(W'_i)` = half the boundary points | holds | none |
| §5.2 route, values on generators | cup, cap, saddle, identity of an arc, birth then saddle; zip, unzip, digon, singular vertex | cup `1 − 0`, saddle `1 − (2 + 2)/2 = −1`, arc `1 − 1 = 0`, birth + saddle `0`; seamed generators: every pigment surface a disc from one arc to one arc, exponent `0` | holds; decoration `h_λ`, `h_λ^{−1}`, none | none |
| §5.2 route, spanning and descent | pairing matrix; ranks over `Frac(A)` | `⟨Φv_i, Φw_j⟩ = δ_ij` gives a free summand of rank `r`; `λ`-part projective over the domain `A` of rank = colorings by subsets of `G_λ` = `r`; complement of rank `0` | holds | none |
| §5.2 first target, sign sentence | Robert–Wagner Definition 2.12 | sign = `Σ_i i·χ(F_i)/2 + Σ_{i<j} θ⁺_ij`; with `G_λ = {1, …, N_λ}` the indices and the circles of type `(i, j)`, `i, j ∈ G_λ`, are those of rank `N_λ` | agrees | none |
| §5.3 split deformation theorem and Summary (headline) | hypotheses against §5.2 | repeated root: square-root hypothesis in the Summary (lines 27–28), §5.3 (lines 746–747), scope (lines 932–933); separable: `N_λ = 1`, no identification used | agree | none |
| §6.2 "§5.3 computes when `P` splits" | `k = ℚ`, `P = x²(x − 2)` | splits with unit gaps; hypothesis fails; §5.3 claims nothing | too wide | C01 |

The rows of the previous review, of `a1a1f37`, for statements this change does not touch stand as recorded there.

- Source locators checked against the text this round: Rose–Wedrich §5.3 heading, Lemma 67, Proposition 68 (RW15 lines 3833, 3838, 3871); Robert–Wagner Lemma 4.4 (RoW17 line 1761). The seeded sample falls in the changed passages only at §5.2 and §5.3.
- Cross-roadmap citations resolved: Foams on main §2.8 (integral freeness), §2.10 (perfect pairings with explicit dual bases, specialization to a commutative ring), §6.5 (kernel of compilation) read; §§1.1–1.2 as in the previous review. Consumers at their open heads (GlNLinkHomologyFunctoriality §§4, 6; EquivariantKhovanovHomology) cite only the split separable case of §5.2 and §5.3, which the new hypothesis does not touch.
- Library declarations: `Suggested.lean` is unchanged since `a1a1f37`; the eight elaborated signatures stand as compared before.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings only.
- Pull request text: the description states the square-root hypothesis for a repeated root and the roadmap's own comparison of foam categories; it agrees with this head.

Overlap check: read Foams (main) where the changed passages touch it, and GlNLinkHomologyFunctoriality and EquivariantKhovanovHomology where they cite §§5.2–5.3; AnnularKhovanovHomology, TwoKacMoodyAlgebras, TensorProductAlgebrasAndKnotHomology, KhovanovHomology, GeometricTopology as in the previous review. The evaluation and the evaluated foam categories: Foams; the `λ`-localization and the identification of the tensorands: this roadmap, stated nowhere else. Nothing else shared.

Source independence: changed passages only; 4 passages compared with 2 sources (Rose–Wedrich, Robert–Wagner), none shared (the new argument is in neither); largest share Ehrig–Tubbenhauer–Wedrich and Lewark–Lobb (2016), about a dozen distinct locators each of about 90 locator mentions; the change adds, removes or reorders no layer, so the contents comparison stands: independent.

Research link: Layers 5–7 state the deformation and filtration results of Gornik (2004), Lobb (2009), Wu (2009, 2011), Rose–Wedrich (2016) and Lewark–Lobb (2016, 2019), inputs to the sl(N) slice-genus bounds and slice-torus invariants; Layers 1–3 are the complexes of Ehrig–Tubbenhauer–Wedrich (2018). Rests on the sources, read at their locators.

## Not verifiable

- Whether the tensor product decomposition holds without the square-root hypothesis, by a comparison of complexes: the README now says it claims nothing there; not decided.
- That Queffelec–Rose's relations hold in Foams' category with integral coefficients and `σ = 1`: read in Ehrig–Tubbenhauer–Wedrich's Proposition 2.20, not recomputed relation by relation.
- The unit decorations for every generating foam of Foams §6: computed for cups, caps, saddles, zip, unzip, digon foams and the singular vertex; the README makes the general case part of the target.
- Lee 2005, and the works cited only in the scope section: untouched by this change; not opened.

## Source issues

- **Misprint** in Ehrig–Tubbenhauer–Wedrich, *Functoriality of colored link homologies* (arXiv:1703.06691v2) at Definition 3.3, display (3-2), p. 19: the source says the term `k` of the positive crossing carries the shift `q^(k−x)` with `x = b(N−b)`; it should be `q^(k+x)` for the invariance under the first Reidemeister move claimed in Remark 3.8; affects a stated result.

## For the human reviewers

- none
