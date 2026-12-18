# Review of CerfTheory (pull request #7146 at f4c3671)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 290 changed lines since `84200f8`. I checked every changed passage against the pinned Tau Ceti declarations it cites, the Cerf, Laudenbach and Gay–Kirby texts at their locators, the supplier citations, the dependency check and the elaboration; the previous review's finding on the derivative loss in §2.2 is repaired, and its finding on the two owners of the embedded discs is repaired inside this folder, the rest being the deferred D01. No finding remains: the folder is accepted, with one small correction and one format note, neither blocking. Nothing is left for a human to decide; Whitney's 1943 paper could not be read.

## C01 — The downstream sentence on MorseNovikov leaves out its use of §2.5 on closed manifolds

The sentence in Downstream consumers (line 1112) says MorseNovikov §6.1 "consumes the family normal form (§2.2) and the chart step of the route of §2.5's birth–death genericity …, applied to the local exact potentials of a closed one-form". MorseNovikov §6.1 at this head also consumes the statement of §2.5 itself: "its birth–death genericity for exact families α_t=df_t (§2.5, closed manifolds)", and its *Needs:* line and its supplier contract cite CerfTheory §§2.2 and 2.5. A reader of this roadmap would conclude that MorseNovikov uses only the route's chart step. Adding "and §2.5's birth–death genericity on closed manifolds, for exact families `α_t = df_t`" makes the two texts agree.

## N01 — Untouched text: README §2.7, the flow statement carries no locator

The flow statement for fields vanishing on the boundary (§2.7) cites no source, while every other target of Layer 2 does. It lies in text this change does not touch or affect, and is carried from the two previous reviews.

## Previous findings

- R01 — repaired: §2.2 now reads "loses about half of the derivatives (a family of class `C^(2r+15)` gives a chart of class `C^(r+1)`), through the finite-order form of Whitney's theorem, which takes an even function of class `C^(2r)` to a function of `x²` of class `C^r`", which is what the pinned theorems state.
- R02 — not repaired: deferred (D01)
- C01 — repaired: the regularity is now r ("for every r, a chart of class `C^(r+1)`"), and "k is the index of §Conventions 7".
- C02 — repaired: the route names `ContinuousLinearMap.exists_projection_exponential_bounds_of_charpoly` and says why its hypothesis holds ("self-adjoint for `g_p` and invertible, with no eigenvalue on the imaginary axis"); the *Needs:* line and the Tau Ceti contract list it.
- C03 — repaired: "after a change of the parameter making σ linear (possible since `σ′(t₀) ≠ 0`), positive rescalings of `x₁` and of the quadratic coordinates (by `√2`), and the subtraction of `c(t)`".
- C04 — repaired in substance ("the chart step of the route of §2.5's birth–death genericity"); what the new sentence still leaves out is C01 above.
- N01 — repaired: the closed-manifold item names Laudenbach's *A proof of Reidemeister–Singer's theorem by Cerf's methods*.
- N02 — not repaired, untouched text the change does not affect: carried as N01.
- Question on the Gay–Kirby numbering — answered: the reference entry now says "numbering refers to arXiv:1102.0750v5".

Inside this folder, what R02 asked of the scope paragraph is done: it lists as owned "the descending and ascending discs of a gradient-like field and its attaching and belt spheres, with their embedding and their dependence on the field", and keeps for HeegaardFloer M.0a only "the stable and unstable manifolds of hyperbolic zeros of general `C^k` vector fields, with their injectively immersed parametrizations, and the λ-lemma".

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §2.2 regularity count | r = 0, 3; `e = |x|³`, r = 1 | pin: `C^(2r+15)` in, `C^(r+1)` out: `C^15 → C^1`, `C^21 → C^4`, loss r + 14; `E = s^(3/2)` is `C¹`, not `C²` | sentence true; halving sharp |
| §2.2 conversion from the Tau Ceti form | `y = 3^(1/3) x₁` | `y³/3 = x₁³`; `−σy = (−3^(1/3)σ) x₁`; TC critical points `y = ±√σ`, `f″ = 2y`: `+` has index k | agrees with §Conventions 7 (index k at `+√(−σ/3)`) |
| §2.2 smooth Whitney via Seeley | `e = cos` | `E(s) = cos √s` on `[0, ∞)`, `C^r` there for each r by the pinned theorem with k = r; extension `cosh √(−s)` | route sound; E unique on `[0, ∞)` |
| Conventions 7 conversion | `σ = −(t−t₀) − (t−t₀)²`, `c = t` | `x₁ = 3^(−1/3)u`: `u³/3 + 3^(−1/3)σu`; `τ − t₀ = ∓3^(−1/3)σ(t)` a local diffeomorphism since `σ′(t₀) = −1`; `x_j = y_j/√2`; minus c | repaired statement true |
| §3.2 dichotomy hypothesis | `A = diag(−1, 1)`; rotation by 90° | charpoly `z² − 1`, roots ±1, `P = e₁`-projection, `‖exp(tA)Pv‖ = e^(−t)|v₁|`, K = α = 1; rotation: roots ±i, excluded | pinned hypothesis met by `g_p⁻¹ Hess` |
| §3.2 embedded discs | round `S²`, height, `ξ = grad`, p = N | `A = −Id`, `P = Id`, stable dimension 2 = index; descending disc `S² ∖ {S}`, cut at a level: a circle `S¹ = S^(λ−1)` | true; descending = stable for upward ξ |
| §3.2 parameter dependence | pinned `…_contDiffAt_prod`, `…_tendstoUniformlyOn_fderiv` | joint `C^n` in `(z, c)` on `‖z‖ ≤ ρ`, radii independent of c; `C¹` convergence of graphs for `C¹`-convergent fields | supports §3.3's *Needs:* on §3.2 |
| §2.5 birth–death genericity | `f_t = x³ − (t−½)²x` plus `εχ(t)x` | ε > 0: degenerate at `t = ½ ± √ε`, `∂_tσ = ∓2√ε ≠ 0`; ε < 0: Morse throughout | statement holds; each route step is a pinned declaration |
| §2.5 closed manifolds | `X = S¹`, `f_t = (1+t)cos θ`, A = 3 | `(F+3)/6 ∈ [1/6, 5/6] ⊂ (0,1)`; critical points 0, π kept; Hessians scaled by 1/6 > 0 | affine change keeps index and strata |
| §3.5 connected level sets | m = 2, torus minus two discs, two saddles | level between the saddles: two circles, disconnected | `m ≥ 3` needed, as Gay–Kirby Lemma 2.13 assumes |
| §3.5 Gay–Kirby hypotheses | Thm 1.3–1.4, Lemma 2.13, Lemma 4.10, Thm 4.5 | connected cobordism, `F₀, F₁ ≠ ∅`; `m > 2` for fibre-connected; `F₀, F₁` connected in 2.13: here levels 0 and 1 | README's hypotheses cover the source's |
| §2.3, §1.2 Cerf locator | Ch. I §3.1, printed p. 24 | excellent open dense; 1° codimension-one submanifold; 2° good paths dense, `C⁰` topology | supports the absolute case as cited |
| Downstream sentence (C01) | MorseNovikov §6.1 at this head | cites §2.5 (closed manifolds) for exact families, and the Tau Ceti chart statements in nonzero classes | sentence incomplete, not false |
| Headline: one-parameter theorem | `exists_isGenericPath_mem_nhds` | unchanged statement; docstring names the consumers | stated |
| Headline: handle-move theorem | module docstring | handle attachment absent at the pin | named as not statable |
| Headline: Cerf's theorem | `cerfTheorem : TauCeti.CerfTheorem` | unchanged | stated |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | MorseTheory §1.3 | yes, on main | yes: C² persistence, openness of the Morse locus, continuation branch | separation of critical values in the openness route |
| §1.2 | DifferentialGeometry §5.5b | yes, on main | yes: smooth face structure for corners | used only for the cornered instances of §1.3 |
| §2.2 | MorseTheory §1.1 | yes, on main | yes: model transport | reads F at an interior point |
| §2.2 | ComplexKahlerGeometry K5a (§5.4) | yes, on main | yes: half-space Seeley extension | one-dimensional case `[0, ∞)` |
| §2.3 | MorseTheory §1.3 | yes, on main | yes: persistence and continuation | the change only drops GaugeQuiltFieldTheory §3.1 |
| §2.5 | GeometricTopology §1.1 | yes, on main | yes: boundaryless interior | closed-manifold item |
| §2.5 | DifferentialGeometry §10.2 | yes, on main | yes: Sard | unchanged from main |
| §3.2 | DifferentialGeometry Layer 3 | yes, on main | yes: flows | flow between levels |
| §3.2 | GeometricTopology §1.3.1 | yes, on main | yes: regular bands | unchanged from main |
| §3.5 | GeometricTopology §1.3 | yes, on main | yes: gluing and handle attachment | unchanged from main |

- Source locators checked against the text: 10 (Cerf1970 lines 728–751, printed p. 24; Laudenbach2014 lines 63–74 and 217–241; GayKirby lines 65–78, 563–584, 917–926, 1360–1372, 1948–1953).
- Library declarations opened at the pin: 9 (`exists_birthDeathPotential_chart` in `Analysis/Calculus/Morse/Cerf/BirthDeathChart`, `Function.Even.exists_contDiff_apply_sq_eq` in `Analysis/Calculus/ContDiff/Even`, `exists_projection_exponential_bounds_of_charpoly` in `Analysis/ODE/ExponentialDichotomy/Hyperbolic`, the six local-graph theorems in `Analysis/ODE/LyapunovPerron/VectorField`).
- Cross-roadmap citations resolved: 10 supplier citations on main; the consumers' citations at this head (GaugeQuiltFieldTheory §3.1, HeegaardFloer M.5, MorseNovikov §6.1) all name existing sections of this roadmap; no id dropped.
- Record kept: no layer, item, Check or example of the merge base removed or renumbered; only the two supplier-contract subsections for HeegaardFloer and GaugeQuiltFieldTheory go, with the supply reversed.
- Dependency check: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; nothing changes outside the four folders of this pull request.
- Elaboration: five `sorry` warnings, nothing else; only docstrings changed in the Lean file, so the elaborated types are those of the merge base (`IsTriadFunction` does not mention `IsManifold`, which its body does not need).
- Pull request text: title and description agree with the head (the dichotomy lemma, the scope paragraph's ownership of the discs, the arXiv v5 numbering, the unread Whitney paper).

Overlap check: read PseudoIsotopy (#7162), KirbyCalculus (#7166), DiffeomorphismGroupsOfThreeManifolds (#4019), and this pull request's HeegaardFloer, GaugeQuiltFieldTheory and MorseNovikov; PseudoIsotopy, KirbyCalculus and DiffeomorphismGroupsOfThreeManifolds only consume CerfTheory, and leave two-parameter Cerf theory to themselves; the one-parameter theorem, the birth–death normal form and the connected-level-set form are owned by CerfTheory and cited by the three sibling folders; the embedded discs of a Morse gradient are the deferred D01. The conflict with the SphereSystemsInThreeManifolds pull request in this README is covered by the description's rule that the second to merge is rebased.

Source independence: changed passages only. 8 passages compared with 3 sources (Cerf 1970, Laudenbach 2014, Gay–Kirby arXiv v5), none shared beyond standard terms; largest share of locators Laudenbach 2023, about 33 of 75, as before; contents not compared again, since the change adds, removes and reorders no layer.

Research link: Layers 2–3 are Cerf's one-parameter theory (Cerf 1970; Laudenbach 2014) and the handle-move theorem. Layer 5 proves Cerf's `Γ₄ = 0` (Cerf 1968) by Laudenbach's 2023 route. §3.5 carries Gay–Kirby's (2015) connected-level-set theorem, used by Wehrheim–Woodward's connected Cerf theorem through GaugeQuiltFieldTheory §3.1. Rests on the README's references and the texts read.

Scope: mainstream mathematics — the new targets are stated in Cerf, Publ. Math. IHÉS 39 (1970) (verified on Numdam), Laudenbach, Ann. Fac. Sci. Toulouse Math. 23 (2014), and Gay–Kirby, Geom. Topol. 19 (2015), both read on arXiv. No cited author matches the pull request's author.

## Not verifiable

- H. Whitney, *Differentiable even functions*, Duke Math. J. 10 (1943) 159–160: no open copy; the README cites it as Tau Ceti cites it, and the pages were not checked.
- Gay–Kirby and Laudenbach 2014 were read in their arXiv versions; the published pagination was not checked (the README cites Gay–Kirby by the arXiv v5 numbering and says so).
- Milnor, *h-cobordism*; Gompf–Stipsicz; and Cerf, Lecture Notes in Math. 53: paywalled; none of their locators lies in changed text.

## Source issues

- **Misprint** in Laudenbach2014 at §2, the paragraph before Definition 2.3, p. 6: the source says that in coordinates keeping t the path reads the constant `F(t₀, x₀)` plus `z³ ± (t − t₀)z + q(y)`; it should be a function `c(t)` in place of the constant, since critical values move with t; affects nothing.

## For the human reviewers

- none
