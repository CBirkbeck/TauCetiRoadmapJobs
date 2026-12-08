# Review of EquivariantGlNLinkHomology (pull request #3924 at a1a1f37)

**Verdict:** needs changes

**Summary.** Needs changes: two findings, both in the two new targets of §5.2 that replace Rose–Wedrich's Proposition 68. The first target (the `λ`-localization of the evaluation) is correct as stated; I recomputed it from Robert–Wagner's Definition 2.12. The second (the identification of the tensorands) is false at the stated generality: an isomorphism of disk categories that is the identity on webs and compatible with planar composition forces `g_λ(x) = ∏_{μ≠λ} (x − μ)^{N_μ}` to be a square in `R[x]/((x − λ)^{N_λ})`, which fails for `R = ℚ`, `P = x²(x − 2)`; and its route's descent and fullness steps rest on a lemma that does not give them. There is one small correction and one format note; nothing is left for a human to decide.

## R01 (P1) — The identification of the tensorands of §5.2 does not exist over every coefficient system split with unit gaps: it needs a square root of `g_λ` in `R[x]/((x − λ)^{N_λ})`

The tensor product decomposition of §5.2, the repeated-root case of the split deformation theorem of §5.3 and the Summary's statement of it now rest on this target "over every coefficient system split with unit gaps" (lines 674–685), and an implementer over `ℚ` or `ℝ` would be asked to construct an isomorphism that is not there.

Write `A_λ = R[x]/((x − λ)^{N_λ})` and let `Φ` be any `R`-linear isomorphism from the rank-`N_λ` disk categories at `(x − λ)^{N_λ}` to the `λ`-colored part of the rank-`N` ones that is the identity on webs and compatible with planar composition. For `1`-labelled webs, the morphisms from the empty web to the `λ`-colored circle, from that circle to the empty web, and between the two matchings of four points are `A_λ·cup`, `A_λ·cap` and `A_λ·saddle` (free of rank `N_λ`, the state space of the circle), so `Φ(cup) = β·cup`, `Φ(cap) = γ·cap`, `Φ(saddle) = α·saddle` with `α, β, γ ∈ A_λ`. A birth followed by a saddle is the identity of an arc, so `αβ = 1`; a saddle followed by a death likewise gives `αγ = 1`. For the sphere decorated by `p`, the rank-`N_λ` value is `ε_λ(p)` and, by the first target of this same section, the rank-`N` value of the idempotent-colored sphere decorated by `pβγ` is `ε_λ(pβγ/g_λ)` (for `N = 3`, `G_λ = {1, 2}`: `Σ_{i=1,2} ev_2(F, c_i)·(X_i − X₃)^{−1}`). Equality for every `p` gives `βγ = g_λ`, hence `g_λ = α^{−2}`. For `R = ℚ`, `P = x²(x − 2)`, `λ = 0`: unit gaps hold, `g_λ = x − 2`, and `(a + bx)² = a² + 2abx` in `ℚ[x]/(x²)` would need `a² = −2`. The same instance fails over `ℝ`; over `𝔽₄` with `P = x²(x − 1)` the squares of `𝔽₄[x]/(x²)` are scalars and `g_λ = 1 + x` is not one. A change of sign convention replaces `−2` by `2`, which is still not a square in `ℚ`.

The step of the route that fails is "the weight is multiplicative under gluing along circles and seams, since Euler characteristics of monochrome surfaces add" (line 679): composition in the disk categories glues monochrome surfaces along arcs, of Euler characteristic `1`, so the share of the exponent `−χ/2` carried by a cup, a cap or a saddle between arcs is a half-integer, and the "unit decoration chosen to absorb the weight" is `g_λ^{±1/2}`. Rose–Wedrich's Proposition 68 does not meet this because ladder foams have no cups or caps, and over `ℂ` the root exists.

The smallest change that makes the text true: add to the second target the hypothesis that each `g_λ` is a square in `A_λ` (it holds for coefficient systems over `ℂ`, and whenever `2` is a unit and `∏_{μ≠λ} (λ − μ)^{N_μ}` is a square in `R`), correct the sentence on gluing, and carry the hypothesis into the sentence after the targets (lines 687–688), the last sentence of the first paragraph of §5.3, the Summary's split deformation theorem and the scope paragraph. If the general statement is wanted, what the first target does prove over every `R` is that the `λ`-colored part is the evaluated category of the weighted rank-`N_λ` evaluation `F ↦ Σ_c ev_{N_λ}(F, c)·w(c)`; a comparison of the tangle complexes of the weighted and unweighted theories would then be a further target with its own proof (at `N = 2` this is the invariance of the complex under twisting the Frobenius structure by a unit; I did not check a source for foams).

## R02 (P2) — The route of the second target infers descent from the preservation of closed evaluations and fullness from Rose–Wedrich's Lemma 67, and neither inference holds in Foams' disk categories

No source states this target, so its route is its only support, and two of its steps (lines 680–683) have no input behind them. A functor of prefoams that preserves closed evaluations is faithful on the quotients, but it is well defined on them only if every rank-`N` test foam between `λ`-colored webs is, modulo the radical, a combination of images; that is the spanning statement the next clause attributes to Lemma 67. Lemma 67 (p. 58 of arXiv:1501.02567v1) concerns the 2-subcategory of Definition 66, which consists by definition of the `λ`-colored ladder foams; with ladder boundary colored `λ` every intermediate web is `λ`-colored. In a disk category a morphism between `λ`-colored webs can carry other colors: the identity of a `λ`-colored arc together with a `μ`-colored sphere, or a `μ`-colored circle born, merged into the arc and split off again. That these lie in the span of the `λ`-colored foams is true but needs an argument.

One that works with what Foams provides: the state spaces are free with perfect pairings and explicit dual bases, also after specialization (Foams §§2.8, 2.10); the images of a basis and of its dual basis pair to the identity matrix, so they span a direct summand of the `λ`-part; and the two ranks agree, by counting colorings over the fraction field of `A`, where `P_N` is split separable (§5.1). The complement is then projective of rank `0`, which gives spanning, and descent follows. State this (or another argument) in place of the two clauses and add Foams §§2.8, 2.10 to the *Needs:* line.

## C01 — The supplier contract for Foams does not list the sections §5.2 now needs

The *Needs:* line of §5.2 (line 692) cites Foams §§1.1–1.2 and 6.5, and the first target is proved "from Robert–Wagner's Definition 2.12 as Foams §§1.1–1.2 formalize it", but "From Foams" (lines 1028–1034) lists neither Layer 1 nor §6.5. Add §§1.1–1.2 (the coloring formula and its unit normalization) and §6.5 there.

## N01 — Rose–Wedrich's Lemma 67 is cited in §5.2 and missing from the list of their locators in References

The entry lists "Remark 63 and Theorem 65 (§5.2), Proposition 68 (§5.3)"; add Definition 66 and Lemma 67 (§5.3). In the first target, "the sign … involve only the monochrome surfaces of the pigments used" omits the circles of type `(i, j)` with both pigments in `G_λ`, which the sign also counts.

## Previous findings

- R01 — partly repaired: the missing input is now two targets of §5.2 with a *Needs:* line; the first is correct, the second ("isomorphic, compatibly with planar composition … over every coefficient system split with unit gaps") is false in general (R01, R02 above).
- N01 — repaired: Conventions 4 now reads "It is *over `ℂ`* when `φ` is the composite of a ring map `Λ_N → ℂ` and a ring map `ℂ → R`", and §4.1 points to it.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §5.2 first target, `λ`-localization (sampled) | RoW17 Def. 2.12 term by term; `N = 2`, `N_λ = 1` sphere | `j ∉ G_λ`: `F_ij = F_i`, no `(i,j)` circles, `Q` gains `g_λ(X_i)^{χ(F_i)/2}`; sphere: `−1/(X₁ − X₂)` against rank-one `−1` | holds | none |
| §5.2 idempotent values | `1_λ(X_i)` for `i ∈ G_μ` | `1_λ ≡ δ_{λμ}` mod `P_μ`, `P_μ(X_i) = 0`, so value `δ_{λμ}`; comaximal since resultants are products of inverted `X_i − X_j` | holds | none |
| §5.2 example, `N_λ = 1` sphere | against ETW17 Lemma 2.31 | README: `∏_{μ≠λ} (λ − μ)^{−N_μ}`; ETW17: `r(A)^{−1}`, `r({λ}) = ∏_{μ≠λ} (λ − μ)` | agrees | none |
| §5.2 second target, identification (sampled) | `ℚ`, `x²(x − 2)`; `𝔽₄`, `x²(x − 1)`; `ℂ` | constraints `αβ = αγ = 1`, `βγ = g_λ`; `a² = −2` no solution; `1 + x` not a scalar; over `ℂ` root exists | false in general | R01 |
| §5.2 route, descent and fullness | arc plus `μ`-sphere; RW15 Def. 66, Lemma 67 | Lemma 67 is about `λ`-colored ladder foams only; rank argument: both ranks = colorings by subsets of `G_λ` | unsupported step | R02 |
| §5.2 source paragraph | RoW17 Props 4.2, 4.7, Lemma 4.4; ETW17 Prop. 2.20 | 4.2: ladders, graded, sketch; 4.7: sketch over `ℂ`; 4.4: single root, `X_i ↦ X_i − z₁`; 2.20: QR relations (3.8)–(3.20) hold | as described | none |
| §5.3 split deformation theorem (sampled; headline) and Summary | hypotheses against §5.2 | "over every coefficient system that splits with unit gaps" rests on the second target; holds for separable `P` and when `g_λ` is a square | unsupported otherwise | R01 |
| §4.1 reversal (sampled) | wording | "over `ℂ` (Conventions 4)"; definition present in Conventions 4 | agrees | none |

The rows of the previous review, of `25bebfe`, for statements this change does not touch stand as recorded there.

- Source locators checked against the text this round: RoW17 Lemma 2.5, Definitions 2.11–2.12, Propositions 4.1, 4.2, 4.7, Lemma 4.4, Definition 4.5 (RoW17 lines 351–367, 469–498, 1724–1850); ETW17 Proposition 2.20, Lemmas 2.28–2.31 (ETW17 lines 691–693, 810–854); RW15 Theorem 65, Definition 66, Lemma 67, Proposition 68 (RW15 lines 3663–3665, 3834–3955).
- Cross-roadmap citations resolved: Foams on main §§1.1, 1.2, 2.1, 2.8, 2.10, 6.5 read; §§1.1–1.2 give the coloring formula and the factor `(−σ)^(χ_lin/2)` as the README uses them; §6.5 is the kernel of compilation.
- Library declarations: `Suggested.lean` is unchanged since `25bebfe`; the eight elaborated signatures stand as compared before.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings only.
- Pull request text: the description's "for a repeated root, resting on this roadmap's own comparison of the evaluated foam categories of ranks N and N_λ" matches this head; it will need the hypothesis of R01 once that is repaired.

Overlap check: read Foams (main) where the changed passages touch it; GlNLinkHomologyFunctoriality, EquivariantKhovanovHomology, AnnularKhovanovHomology, TwoKacMoodyAlgebras, TensorProductAlgebrasAndKnotHomology, KhovanovHomology, GeometricTopology as in the previous review. The evaluation and the evaluated foam categories: Foams; the `λ`-localization and the identification of the tensorands: this roadmap, stated nowhere else. Nothing else shared.

Source independence: changed passages only; 5 passages compared with 3 sources (Robert–Wagner, Ehrig–Tubbenhauer–Wedrich, Rose–Wedrich), none shared beyond forced formulas; largest share Ehrig–Tubbenhauer–Wedrich and Lewark–Lobb (2016), about a dozen distinct locators each of about 90 locator mentions; the change adds, removes or reorders no layer, so the contents comparison stands: independent.

Research link: Layers 5–7 state the deformation and filtration results of Gornik (2004), Lobb (2009), Wu (2009, 2011), Rose–Wedrich (2016) and Lewark–Lobb (2016, 2019), inputs to the sl(N) slice-genus bounds and slice-torus invariants; Layers 1–3 are the complexes of Ehrig–Tubbenhauer–Wedrich (2018). Rests on the sources, read at their locators.

## Not verifiable

- Whether the tensor product decomposition and the split deformation theorem themselves hold over rings where `g_λ` has no square root (by a comparison of complexes rather than of categories): not decided; only the stated identification was refuted.
- That Queffelec–Rose's relations hold in Foams' category with integral coefficients and Foams' sign normalization `σ = 1`: read in Ehrig–Tubbenhauer–Wedrich's Proposition 2.20, whose proof is a pointer to Robert–Wagner's sketch; not recomputed relation by relation.
- The multiplicativity of the corrected weight for foams with seams and singular vertices in general planar position: checked for cups, caps, saddles and blisters only.
- Lee 2005, and the works cited only in the scope section: untouched by this change; not opened.

## Source issues

- **Misprint** in Ehrig–Tubbenhauer–Wedrich, *Functoriality of colored link homologies* (arXiv:1703.06691v2) at Definition 3.3, display (3-2), p. 19: the source says the term `k` of the positive crossing carries the shift `q^(k−x)` with `x = b(N−b)`; it should be `q^(k+x)` for the invariance under the first Reidemeister move claimed in Remark 3.8; affects a stated result.

## For the human reviewers

- none
