# Review of ComplexKahlerGeometry (pull request #6706 at 45d8174)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 167 changed lines since `2eed295`. I checked that this head repairs the small correction and the two format notes of the previous review that lie in this folder, and I recomputed the two added sections (3.5a, the extension of `∂̄`-equations across analytic sets; 4.2a, the curvature of sub-bundles and quotient bundles), their Checks, and the changed lines of 2.1, 2.3, 4.4 and 6.1 against Demailly's book, Demailly 1982, Skoda 1972, Griffiths 1970 and the pinned libraries. The statements are true as written, with their signs and hypotheses, and no finding remains in this folder. There is one format note, not blocking. The two points that only other folders can settle stay deferred; nothing is left for the human reviewers to decide.

## N01 — §§3.5a and 4.2a are also added, under the same ids, by the pull request this one is a part of

The open pull request from which this part is split adds the same two sections with the same ids. Whichever of the two merges second is rebased on the other; since the description says that the other pull request no longer carries these files once this part is on `main`, no renumbering follows and nothing in this folder needs to change.

## Earlier findings

- R01 — not repaired: deferred (D01)
- C01 — not repaired: deferred (D02)
- C02 — repaired. The second Check of 4.2a now reads "`θ_Q = |β*|²` is `|g|^(−2)|w|²·Σ_(j,k) (∂_j∂̄_k log|g|²) ξ_j ξ̄_k`, with `w ∈ Q_x` read as a number through `g`", and gives `|w|²|ξ|²(1+|z|²)^(−3)` for `g = (1, z)`; both values are recomputed in the table below.
- N01 — repaired. Griffiths 1969 is now cited "for the notion of Griffiths positivity in 4.2a, which Demailly, Chapter VII, Definition (6.4), credits to it", and the bare citation at the end of 4.2a(a) is gone; Demailly's Definition (6.4) does carry that attribution (demailly-agbook line 16657).
- N02 — repaired. The *Needs:* line of 3.5a and Layer 3's Dependencies now say "DifferentialGeometry 5.2's integration of top-degree forms", and the remark has left the *Needs:* line (the route already says that the expansion is proved as part of the target).

## Deferred findings

- D01 — stands
- D02 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.5a, sign of the weak equation | `u` of type `(p,q)`, `α` of type `(n−p,n−q−1)` | `d(u∧α) = ∂̄u∧α + (−1)^(p+q) u∧∂̄α`, so `∫v∧α = (−1)^(p+q+1)∫u∧∂̄α`; Demailly's `(−1)^(p+q)` is for `v` of degree `p+q−1` | agrees | none |
| 3.5a, first statement | `n=1`, `Z={0}`, `u=1/z`; `Z=Ω` | `∫|z|^(−2)` diverges near 0 and `∂̄(1/z)=πδ₀`, so `L²_loc` is needed; `Z=Ω` excluded by nowhere-density | holds | none |
| 3.5a, cut-off route | `Z ⊂ {z₁=0}`, `λ_ε = λ(|z₁|/ε)` | `|∂̄λ_ε| ≤ C/ε` on `ε/2 ≤ |z₁| ≤ ε`, slab volume `≤ C′ε²`, so second factor `≤ CC′`; first factor `→ 0` | sound | none |
| 3.5a, second statement | `g = Σ a_k(z′) z_n^k` on polydisc × punctured disc | `∫_(0<|z_n|<r)|g|² = 2πΣ|a_k|²∫₀^r ρ^(2k+1)dρ`, infinite when `a_k ≠ 0` for some `k ≤ −1` | holds | none |
| 4.2a, forms | trivial line, weight `e^(−φ)` | `Θ = ∂∂̄φ`, `θ(ξ⊗v) = φ_(jk̄)ξ_jξ̄_k|v|²`; `⟨a,b⟩ = h(b,a)` linear in `a` | agrees with Demailly VII (6.1)–(6.4) | none |
| 4.2a(a), three formulas | `(β*∧β)_(jk̄) = −β_k*β_j`, `(β∧β*)_(jk̄) = β_jβ_k*` | `θ_S(ξ⊗v) = θ_E − |Σξ_jβ_jv|²`; `θ_S(u) = θ_E(u) − |Σβ_ju_j|²`; `θ_Q(ξ⊗w) = θ_E + |Σξ̄_jβ_j*w|²` | Demailly V (14.6)–(14.7), VII (6.10) | none |
| 4.2a(b) | unit disc, `V=ℂ²`, `k = diag(1,−1)`, `S = span(1,z)` | `τ = σ*` on `W`, `Θ(S) = −σ*∧σ`, `Θ_(jk̄) = σ_k*σ_j`; direct: `h = 1−|z|²`, `Θ_(11̄) = (1−|z|²)^(−2) > 0` | equal signs, semipositive | none |
| 4.2a Check 1 | `O(−1) ⊂ ℂ²⊗O`, frame `(1,w)` | `h = 1+|w|²`, `Θ_(11̄) = −(1+|w|²)^(−2)`; quotient `O(1)`: `+(1+|w|²)^(−2)` | true | none |
| 4.2a Check 2 (changed) | `g = (1,z)`, `p = 2`; general `g` | norm of `1 ∈ Q` is `min{|v| : g·v = 1} = |g|^(−1)`; `Θ(Q) = ∂∂̄log|g|²`; `g=(1,z)`: `(1+|z|²)^(−1)·(1+|z|²)^(−2) = (1+|z|²)^(−3)` | true as now written | none |
| 4.2a Check 3 | `k = diag(1,1)`, same `S` | `h = 1+|z|²`, `Θ_(11̄) = −(1+|z|²)^(−2) ≤ 0`, the sign of (a) | true | none |
| 2.1 and 2.3, holomorphy off the support | pinned statement; `f = 0`; `χf` | pin: `Integrable f → DifferentiableOn ℂ (cauchyTransform f) (tsupport f)ᶜ`; `tsupport(χf) ⊆ tsupport χ` | matches the pin | none |
| 4.4, *Needs:* | Mathlib torsion at the pin | `CovariantDerivative.torsion x : T_x → T_x → T_x`, continuous bilinear | exists as cited | none |
| 6.1 (sampled), Nakano positivity from 4.2a | trivial line, `φ = |z|²` on ℂ | `Θ_(11̄) = 1`, `θ(u) = |u₁|²`; 4.2a's form is the one 6.1's bound `iΘ(E) ≥ aω⊗Id_E` is read with | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | GlobalHolomorphicFunctions Layer 2.5 (finite-rank Runge operator) | yes, on `main` | yes | `exists_finite_rank_runge_operator`; the change in 2.3 only renames a Tau Ceti declaration |
| 2.3 | GlobalHolomorphicFunctions Layer 7.1 (scalar solver) | yes, on `main` | yes | `exists_smooth_conjWirtingerDeriv_eq`, every open `Ω ⊆ ℂ` |
| 3.5a | DifferentialGeometry 5.2 (integration of top-degree forms) | yes, on `main` | yes | `integralTopForm` of rough top forms that are compactly supported with integrable chart coefficients, which covers `v∧α` and `u∧∂̄α` |
| 4.2a | SmoothBundlesConnections B2.2 (fibre metrics) | yes, on `main` | yes | positive-definite metrics; the indefinite form of (b) is defined in 4.2a |
| 4.2a | SmoothBundlesConnections Layers 3–4 (connections, flatness, curvature) | yes, on `main` (B3.3, B4.1) | yes | B4.1: curvature and `d_∇²` |
| 4.4 | SmoothBundlesConnections Layers 3–4 (induced covariant derivatives, curvature) | yes, on `main` (B3.3, B4.1) | yes | |

- Source locators checked against the text: 9. demailly-agbook VIII Lemma 7.3 (lines 18681–18700, pp. 382–383), V §14 with Th. 14.3, Th. 14.5, (14.6)–(14.7) (lines 13453–13554), VII (6.1)–(6.4) and (6.10) (lines 16633–16722, pp. 338, 340); Demailly 1982 Lemme 6.9 (lines 1023–1041, pp. 485–486, which itself gives Skoda's Lemme 2 as p. 560); Skoda 1972 Lemme 2 (line 557); Griffiths 1970 Lemmas 4.3, 4.5, 4.13, 4.14 and Theorem 5.2 (lines 483–569).
- Library declarations opened at the pin: `TauCeti.differentiableOn_cauchyTransform_compl_tsupport` (`TauCeti/Analysis/Complex/Pompeiu/Basic.lean`); `CovariantDerivative.torsion` (`Mathlib/Geometry/Manifold/VectorBundle/CovariantDerivative/Torsion.lean`). The old name `differentiableOn_integral_sub_inv_smul_compl` occurs nowhere at the pinned Tau Ceti, so the rename is right.
- Cross-roadmap citations resolved: 6 in the changed sections (table above); internal references of the new text (1.1's complex orientation, 3.3, 3.4, 3.5, 4.1–4.2, 7.2) each resolve to a section of this head.
- Record audit: the merge base has 8 layers, none removed or retitled; no item removed, two sections added; `Suggested.lean` unchanged.
- Dependency check output: `depcheck: 38 roadmaps, 149 edges, 0 problem(s)`. No upward or cyclic supplier.
- Automatic checks: all passed. `Suggested.lean` elaborates with 27 `sorry` warnings and nothing else.
- The pull request's text: its sentence on this roadmap ("ComplexKahlerGeometry (∂̄-equations across analytic sets; curvature of sub- and quotient bundles)") agrees with the head: two sections added, none removed, no supplier roadmap added.
- Deferred points checked at this head: SingularHermitianMetricsAndL2Methods still states §§3.2a and 3.4 without citing §§4.2a and 3.5a; ShimuraData Layer 3.1 on `main` does not cite §4.2a.

Overlap check: read ComplexComparisonPartII, SmoothBundlesConnections and RealAnalyticGeometry. ComplexComparisonPartII consumes §§3.5a and 4.2a, whose owner is ComplexKahlerGeometry; nothing else is shared with these three. The two objects shared with SingularHermitianMetricsAndL2Methods and ShimuraData are the deferred points D01 and D02 (owner: ComplexKahlerGeometry).

Source independence: changed passages only. 9 passages compared with 4 sources (3.5a's statement and route with demailly-agbook VIII.7.3, Demailly 1982 Lemme 6.9 and Skoda Lemme 2; 4.2a's definitions, statements and route with demailly-agbook V §14 and VII §6 and Griffiths 1970 §4), none shared beyond formulas; largest share demailly-agbook, 5 of 10 locators in the changed passages; contents not compared, since no layer is added, removed or reordered.

Research link: 3.5a and 4.2a are inputs of Skoda's division theorem (Skoda 1972) and of Demailly's `L²` estimates for semipositive bundles (Demailly 1982); 4.2a(b) is the computation behind Griffiths' curvature of Hodge bundles (Griffiths 1970, Theorem 5.2). Rests on the README's citations and the sources read.

## Not verifiable

- Griffiths 1969 (in the Kodaira volume): not held; it is cited only for the attribution of Griffiths positivity, which Demailly's Definition (6.4) confirms, and no stated result rests on it.

Automatic checks set aside as false positives: the citation resolver reported `TauCeti.Analysis.Distribution.DeltaSeries` (5.2, untouched) as found nowhere; it is a module of the pinned Tau Ceti, not a declaration.

## Source issues

- **Misprint** in demailly-agbook at Chapter VIII, Lemma 7.3, p. 382: the source asks only for an analytic subset of the open set; it should require empty interior, since for the whole open set the hypothesis is empty and the conclusion fails; affects nothing.
- **Misprint** in demailly-1982 at Lemme 6.9, p. 485: the source omits the same empty-interior hypothesis on the analytic set; it should be required; affects nothing.

## For the human reviewers

- none
