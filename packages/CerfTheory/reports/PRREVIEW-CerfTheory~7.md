# Review of CerfTheory (pull request #7146 at fa179e2)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 267 changed lines since `84200f8`. I checked every changed passage against the pinned Tau Ceti declarations it now cites, the Cerf, Laudenbach and Gay–Kirby texts, its supplier citations and the elaboration, and changes are needed for two findings: the new route of §2.2 says the Tau Ceti normal-form chart loses a fixed number of derivatives, when it loses about half of them; and §3.2 now proves that the descending and ascending discs are embedded, a statement HeegaardFloer M.0a also owns, while this roadmap's scope paragraph disclaims it. There are four small corrections and two format notes, none blocking; nothing is left for a human to decide, and Whitney's 1943 paper could not be read.

## R01 (P2) — The Tau Ceti birth–death chart loses about half of the derivatives, not a fixed number

This sentence explains why the smooth chart of §2.2 remains a target, and it gives the wrong reason. The route of the family normal form (§2.2, line 331) says that the proof of `TauCeti.exists_birthDeathPotential_chart`, "(the splitting lemma, the one-variable normal form through Whitney's theorem on even functions, `Function.Even.exists_contDiff_apply_sq_eq`, and the inverse function theorem) loses a fixed number of derivatives". At the pin the theorem assumes the family is `C^(2k+15)` and returns a chart and functions σ, c of class `C^(k+1)`. That loses k + 14 derivatives: 14 for k = 0, 24 for k = 10. The loss comes from Whitney's theorem, which at finite order takes an even `C^(2k)` function to a `C^k` function of `x²`. The module docstring of `TauCeti.Analysis.Calculus.ContDiff.Even` says this loss is sharp: `|x|³` is even and `C²`, while `s^(3/2)` is not `C²` at 0. A fixed loss would let the construction run directly at class `C^∞`. The halving is what forces the separate smooth form of Whitney's theorem that the sentence then proposes.

The repair is to the clause: "loses about half of the derivatives (a family of class `C^(2k+15)` gives a chart of class `C^(k+1)`), through the finite-order form of Whitney's theorem".

## R02 (P2) — §3.2 now owns the embedding of the descending and ascending discs, which HeegaardFloer M.0a also owns

The change replaces §3.2's citation of HeegaardFloer M.0a with a target of its own, "Prove that they are embedded discs and spheres" (line 619). The route goes from Tau Ceti's local stable and unstable graphs and the monotonicity of f. HeegaardFloer M.0a, unchanged at this head (its line 264), still asks to "Establish the global embedding properties used for a Morse gradient". The two statements coincide on a closed manifold, which this roadmap treats as the absolute triad `(X; ∅, ∅)`, for a smooth metric gradient. A gradient-like field in the sense of §Conventions 8 is the gradient of f for some metric, so it is covered too. Meanwhile the scope paragraph (line 1130) lists among what this roadmap does not own "global stable and unstable manifolds as in HeegaardFloer §1.0a (M.0a) …, none of which is used here". So the object has two owners, and this roadmap's own text says both that it proves the embedding and that it does not own it. The cycle reason for dropping the citation is sound: HeegaardFloer now consumes this roadmap. But the cycle is broken by moving ownership, not by stating the theorem twice.

The smallest repair is to make this roadmap the owner, since it is now upstream of HeegaardFloer. The scope paragraph would name §3.2's embedded descending and ascending discs (and the attaching and belt spheres) of a gradient-like field as owned here, and keep the disclaimer for M.0a's general theory of hyperbolic zeros of `C^k` fields and its λ-lemma. HeegaardFloer M.0a, in this same pull request, would cite CerfTheory §3.2 for the global embedding of the discs of a smooth Morse gradient. It would keep, as its own, only what it needs beyond §3.2: finite regularity, and the injectively immersed parametrizations at general hyperbolic zeros. How the boundary between the two is drawn is the author's choice.

## C01 — §2.2 uses k for both the regularity of the chart and the index of the birth–death point

The route at lines 325–333 says the Tau Ceti theorem "gives, for every k, a chart of class `C^(k+1)`". The formula it then quotes is `− Σ_(i<k) z_i² + Σ_(i≥k) z_i²`, where k must be the index of §Conventions 7, which Tau Ceti calls the Morse index of `f_(t₀)` at p. Line 333 uses k again, "it is `C^k` there for every k", for the regularity. A reader cannot tell that the index stays fixed while the regularity varies. Writing r for the regularity (`C^(r+1)`, "for every r") would fix it.

## C02 — The exponential dichotomy in §3.2's route is named in prose, though Tau Ceti provides it

The local-graph theorems take as hypotheses exponential bounds for the linearization `A` and a commuting idempotent `P`. The route says only "after the exponential dichotomy of the hyperbolic linearization" (line 623), and the *Needs:* line does not cite where these bounds come from. Near p the field is the gradient of f for a metric g (§Conventions 8), so `A = g_p⁻¹ Hess_p f` is symmetric for `g_p` and invertible. Tau Ceti's `LinearMap.IsSymmetric.exists_exponential_bounds_spectralSubspaces` (applied to `−A`) and `ContinuousLinearMap.IsIdempotentElem.exists_projection_exponential_bounds` (in `TauCeti.Analysis.ODE.ExponentialDichotomy`) give exactly the hypotheses. Add both to the route and to the *Needs:* line.

## C03 — The conversion of §Conventions 7 to HeegaardFloer's fold needs a change of parameter and the subtraction of c(t), not rescalings

§Conventions 7 (line 112, the sentence this change edits) says the family normal form `c(t) + x₁³ + σ(t)x₁ + Q_k` and HeegaardFloer M.5's `x₁³/3 ± (t − t₀)x₁ − Σ x_j²/2 + Σ x_j²/2` "agree after positive rescalings of `x₁`, of the parameter and of the quadratic coordinates". For `σ(t) = −(t − t₀) − (t − t₀)²` and `c(t) = t`, no rescaling of t makes σ linear, and the term c(t) remains. HeegaardFloer M.5 at this head does the conversion correctly, "a reparametrization of t near t₀ making σ linear … and subtraction of c(t)" (its line 650), and cites this convention for it. Write the same here: "after a change of the parameter making σ linear (σ′(t₀) ≠ 0), positive rescalings of `x₁` and of the quadratic coordinates (by `√2`), and the subtraction of c(t)".

## C04 — The downstream sentence on MorseNovikov says it consumes §2.5's statement, which does not apply to local potentials

The downstream sentence (line 1102) says MorseNovikov "consumes the same two statements through the local exact potentials of a closed one-form". The family normal form of §2.2 is local, so it applies to such potentials. Birth–death genericity (§2.5) does not. It is stated for a path in a relative triad space, whose functions are global and equal f₀ on U at every time. The local potentials of a varying closed form on a chart ball are not such a path. What applies to them is the chart step of §2.5's route: Tau Ceti's relative cubic-perturbation theorem with the persistence lemma. MorseNovikov §6.1 itself says it constructs the specialization with exact cutoff perturbations. The sentence would be accurate as "consumes §2.2 and the chart step of §2.5's route". Alternatively, that chart-level statement could become an item of §2.5 for MorseNovikov to cite.

## N01 — "Laudenbach, *op. cit.*" in §2.5 has two possible antecedents

The closed-manifold item (line 482) cites "Laudenbach, *op. cit.*, §1.2 (Genericity I) and §2". The references list two Laudenbach papers that use this numbering, 2014 and 2023, and the last Laudenbach citation is in §2.2. Name the 2014 paper, *A proof of Reidemeister–Singer's theorem by Cerf's methods*.

## N02 — Untouched text: README §2.7, the flow statement carries no locator

This was the previous review's N01, and it is not repaired. The flow statement for fields vanishing on the boundary (§2.7, from line 543) still cites no source, while every other target of Layer 2 does. It lies in text this change does not touch or affect.

## Questions for the author

- I read Gay–Kirby in arXiv v5, where Theorem 1.4, Definitions 2.11 and 2.12, Lemmas 2.13 and 4.10 and Theorem 4.5 carry the numbers §3.5 cites. The reference cites the Geom. Topol. 19 (2015) version, and GaugeQuiltFieldTheory says "theorem numbers as in arXiv v5". Do the published numbers agree, or should the entry say that the numbering is arXiv v5's? I could not open the published version.

## Previous findings

The previous review, of pull request #3782 at `87be010`, had no findings, one small correction and one format note.

- C01, repaired: §2.7 now reads "A face gluing gives in general a manifold with corners; this one has no corner points and carries a structure over `𝓡∂ m`, since its seam bicollar …".
- N01, not repaired. It lies in untouched text that this change does not affect, so it is carried here as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §2.2 family normal form from `exists_birthDeathPotential_chart` | `f_t = x³ − (t − t₀)x`; `y = 3^(1/3)x₁` | `D³ = 6`, `∂_t(df)(1) = −1`, product −6; TC σ′ > 0, pair for t > t₀; `y³/3 = x₁³`, `−σy = (−3^(1/3)σ)x₁` | conversion and birth sign agree with Conventions 7 |
| §2.2 critical points after conversion | TC `y = ±√σ_TC`, `σ_R = −3^(1/3)σ_TC` | `x₁ = y/3^(1/3) = ±√(−σ_R/3)`; index k at `+`, lower value | agrees with §Conventions 7 |
| §2.2 regularity count (R01) | k = 0, 10 | `C^15 → C^1` (loss 14), `C^35 → C^11` (loss 24); Whitney `|x|³ ∈ C²`, `s^(3/2) ∉ C²` | loss about half, not fixed |
| §2.2 smooth Whitney via Seeley | `e = cos`, `e = exp(−1/x²)` | `E = cos√s` on `[0,∞)`, extended by `cosh√(−s)`; `E = exp(−1/s)`, extended by 0 | true; `contDiffOn_infty` gives `C^∞` on `[0, ∞)` |
| §2.2 Laudenbach locator | §2, paragraph before Def. 2.3, p. 6 | normal form `z³ ± (t − t₀)z + q(y)` derived from Whitney's cusp normal form | supports citation |
| §2.5 birth–death genericity | `f_t = x³ − (t−½)²x`, add `εχ(t)x` | ε > 0: degenerate at `t = ½ ± √ε`, `∂_tσ = ∓2√ε ≠ 0`; ε < 0: Morse throughout | statement and route hold |
| §2.5 route against the pin | `exists_eqOn_zero…cubicPerturbation`, persistence, finiteness, `surjective_fderiv_fderiv_iff` | cutoff 0 outside `(a′, b′) ⊂ (0,1)`; needs `C⁴`, `C³` on compacts; kernel `ℝv` with `∂_t(df)v ≠ 0` | each step provided |
| §2.5 closed manifolds | `X = S¹`, `f_t = (1+t)cos θ`, A = 3 | `G = (F+3)/6 ∈ [1/3, 5/6]`; crit. points 0, π kept; speeds scaled by 1/6 | affine change preserves all strata |
| §2.5 openness of `(−A, A)` paths | paths constant outside `(0,1)` | sup over `[0,1] × X` = sup over `ℝ × X`; compact, so `C⁰`-open | true in the path subspace |
| §1.2, §2.3, §2.5 Cerf locators | Ch. I §3.1, printed p. 24 | "Description de ℱ⁰": excellent open dense; 1° codim-one submanifold; 2° good paths dense, `C⁰` | supports citations |
| §3.2 embedded discs | round `S²`, height, `ξ = grad` | max N: descending disc `S² ∖ {S}`, level `1 − δ` a circle (dim λ−1 = 1); `Dξ(N) = −Id`, stable dim 2 | true; owner shared with M.0a (R02) |
| §3.2 dichotomy input (C02) | Milnor field `(−u, v)` | `A = diag(−1, 1)`, `P` = u-projection, `K = 1`, `α = 1` | hypotheses met; Tau Ceti provides them |
| §3.5 connected level sets | `S² × [0,1]` height; m = 2 genus-one cobordism | no crit. points, levels `S²`; ordered pair of saddles: middle level two circles | true; `m ≥ 3` needed (GK Lemma 2.13) |
| §3.5 no local extrema | local min, m = 3, V₀, V₁ ≠ ∅ | level above min: small `S²` component plus frontier of V₀-component | disconnected, so excluded |
| §3.5 Gay–Kirby hypotheses | §4 data (1), Thm 1.4 | connected cobordism, `F₀, F₁ ≠ ∅`, m ≥ 2; no orientation | dropping "oriented" is justified |
| Conventions 7 conversion (C03) | `σ = −(t−t₀) − (t−t₀)²`, `c = t` | quadratic term in t survives any rescaling; c(t) remains | needs change of parameter and subtraction |
| Headline: one-parameter theorem | `exists_isGenericPath_mem_nhds` | statement unchanged; docstring now names consumers | stated |
| Headline: handle-move theorem | module docstring | not statable: handle attachment (GeometricTopology §1.3) absent at the pin | named as not statable |
| Headline: Cerf's theorem | `cerfTheorem : TauCeti.CerfTheorem` | unchanged | stated |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | MorseTheory §1.3 | yes, on main | yes: persistence with index, open Morse locus, C² continuation of a C³ family | boundaryless model, so used on the interior minus the closure of U; *Needs:* unchanged from main |
| §1.2 | DifferentialGeometry §5.5b | yes, on main | yes: smooth face structure (local quadrant data, depth, abstract boundary) | only for §1.3's cornered instances; unchanged from main |
| §2.2 | MorseTheory §1.1 | yes, on main | yes: model transport, critical sets and indices kept | reads F at an interior point |
| §2.2 | ComplexKahlerGeometry K5a (§5.4) | yes, on main | yes: half-space Seeley extension of a function smooth up to the boundary | one-dimensional case `[0, ∞)` |
| §2.3 | MorseTheory §1.3 | yes, on main | yes for the continuations `p_g`, `q_g` and transversality: C² branch and C² critical value of a C³ family | smoothness of `δ ∘ F` at every order is that argument at each order, not stated there; that sentence is untouched; the change only drops GaugeQuiltFieldTheory §3.1 |
| §2.5 | GeometricTopology §1.1 | yes, on main | yes: the interior is a boundaryless smooth manifold | for the closed-manifold item |
| §2.5 | DifferentialGeometry §10.2 | yes, on main | yes: Sard | unchanged from main |
| §3.2 | DifferentialGeometry Layer 3 | yes, on main | yes: maximal flows, joint smoothness | flow between levels |
| §3.2 | GeometricTopology §1.3.1 | yes, on main | yes: regular bands | unchanged from main |
| §3.5 | GeometricTopology §1.3 | yes, on main | yes: gluing and handle attachment | unchanged from main |

- Source locators checked against the text: 11 (Cerf 1970 Ch. I §3.1, p. 24; Laudenbach 2014 §1.2, §2, before Def. 2.3; Gay–Kirby Thm 1.4, Defs 2.11–2.12, Lemmas 2.13, 4.10, Thm 4.5, §4 data).
- Library declarations opened at the pin: 17 (Tau Ceti `Analysis/Calculus/Morse/Cerf/*`, `ContDiff/Even`, `ODE/LyapunovPerron/VectorField`, `ODE/ExponentialDichotomy`, `Geometry/Manifold/Morse/Persistence`).
- Cross-roadmap citations resolved: 10 supplier citations on main; consumer citations at this head (GaugeQuiltFieldTheory §3.1, HeegaardFloer M.5, MorseNovikov §6.1) all name existing sections; no id dropped.
- Record kept: no layer, item, Check or example of the merge base removed or renumbered; only the From HeegaardFloer and From GaugeQuiltFieldTheory contract subsections go.
- Dependency check: `depcheck: 40 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on the worker's run; nothing changes outside the four folders of this pull request.
- Elaboration: 5 `sorry` warnings, nothing else; only docstrings changed; `#check @` types match the README (`IsTriadFunction` omits `IsManifold`, which its body does not need).
- Pull request text: title and description agree with the head (moved ownership, suppliers dropped, Tau Ceti declarations, smooth chart as target, Whitney unread).

Overlap check: read DiffeomorphismGroupsOfThreeManifolds (#4019), KnottedSurfaceMovies (main, #7143), SurfacesInFourManifolds (main, #6433), SphereSystemsInThreeManifolds (#7149), MorseTheory (main), and this pull request's HeegaardFloer, GaugeQuiltFieldTheory and MorseNovikov; one-parameter Cerf theory on closed manifolds and absolute triads, the birth–death normal form and the connected-level-set form are owned by CerfTheory and cited by the three; embedded descending and ascending discs of a Morse gradient have two owners, CerfTheory §3.2 and HeegaardFloer M.0a (R02); the others only consume CerfTheory.

Source independence: changed passages only. I compared 9 passages with 3 sources (Cerf 1970, Laudenbach 2014, Gay–Kirby 2015). None is shared beyond standard terms ("normal form of cusps", "ordered", "indefinite"). The §3.5 route wording comes from GaugeQuiltFieldTheory on main, a roadmap of this repository, not a source. The largest share of locators is still Laudenbach 2023, about 33 of 75, as in the previous review. Contents were not compared again: the change adds, removes and reorders no layer.

Research link: Layers 2–3 are Cerf's one-parameter theory (Cerf 1970; Laudenbach 2014) and the handle-move theorem. Layer 5 proves Cerf's `Γ₄ = 0` (Cerf 1968) by Laudenbach's 2023 route. §3.5 now carries Gay–Kirby's (2015) connected-level-set theorem, which Wehrheim–Woodward's connected Cerf theorem uses through GaugeQuiltFieldTheory §3.1. This line rests on the README's references and the texts read.

Scope: mainstream mathematics — the new targets are stated in Cerf, Publ. Math. IHÉS 39 (1970) (verified on Numdam), Laudenbach, Ann. Fac. Sci. Toulouse Math. 23 (2014), and Gay–Kirby, Geom. Topol. 19 (2015), both read on arXiv. No cited author matches the pull request's author.

## Not verifiable

- H. Whitney, *Differentiable even functions*, Duke Math. J. 10 (1943). The DOI resolves to Project Euclid (title and volume match) with no open PDF; the pages 159–160 were not checked.
- Gay–Kirby and Laudenbach 2014 were read in their arXiv versions (v5 and v4); the published numbering was not checked.
- Carried over: Milnor, *h-cobordism*; Gompf–Stipsicz; and Cerf, Lecture Notes in Math. 53, are paywalled; none of their locators lies in changed text.

Automatic checks set aside as false positives: the check for changes outside the folder, when run on this roadmap alone, reports the three sibling roadmap folders that this pull request also revises (each reviewed on its own) as changes outside the folder.

## Source issues

- **Misprint** in Laudenbach2014 at §2, the paragraph before Definition 2.3, p. 6: the source says that in coordinates keeping t the path reads `F(t₀, x₀) + z³ ± (t − t₀)z + q(y)`; it should be a function `c(t)` in place of the constant (critical values move with t), or the form holds up to a change of the target, as Definition 2.3's semi-conjugacy allows; affects nothing.

## For the human reviewers

- none
