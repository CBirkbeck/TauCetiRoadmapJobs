# Review of BlochLandauAndSchottky (pull request #3335 at 783f3e0)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. The density `λ` of the route of Bloch's theorem (2.1) now takes at a critical point the limit of the nearby expression, which makes it continuous and, at a simple critical point, its own supporting density; the computation was redone and holds. The three small corrections and two format notes are also repaired, and the repairs introduce nothing false. One format note, not blocking; the human reviewers have the same two facts to weigh as before (a single readable source, and the shape of `bloch_theorem` beside two public formalisations).

## N01 — The `*Needs:*` line of 2.1 uses the branch theorem on a disc without naming the simple connectedness of the disc

`TauCeti.exists_differentiableOn_eqOn_exp_comp` (line 211) asks for a simply connected open set; the route of 2.1 applies it on small discs for `ψ` and for the `n`-th root that gives `φ`. The `*Needs:*` line of 3.1 names `Convex.isSimplyConnected` for the same purpose; the line of 2.1 would name it too.

## Previous findings

- R01 — repaired: "At `z₁` put `λ(z₁)` equal to the limit of this expression: `2 |φ′(z₁)| / A` when `n = 2` and `0` when `n ≥ 3`. With this value `λ` is continuous at every critical point."
- C01 — repaired: "For `0 < k < 1` the density `(2/√k)/(1 − |z|²)` has `Δ log = 4/(1 − |z|²)² = k · density²`: curvature exactly `−k`."
- C02 — repaired: "Simonič, Theorem 13; its proof argues on a disc about each point, and the globalisation is written out here".
- C03 — repaired: the description now reads "(Theorem 8, §5.1, Theorems 9, 11, 13)" and "which follows from 3.2 (Examples of Layer 3)".
- N01 — repaired: the Conventions give `TauCeti.hyperbolicLength` with its density `poincareDensity z / 2`; the Scope, the Check of 1.2, the Examples of Layer 1 and the supplier contracts name `TauCeti.norm_deriv_div_one_sub_norm_sq_le`.
- N02 — repaired: 2.1 names the local-form and local-inverse declarations and says the continuation along a disc "is proved by the implementer"; 2.2 names the open mapping theorem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 Bloch, route at a critical point (changed) | `f = w₁ + φⁿ`, `ρ = |φ|ⁿ`; `n = 2`; `n ≥ 3`; `f = z + z²` at `−1/2` | `A n|φ|^(n−1)|φ′| / (|φ|^(n/2)(A²−|φ|ⁿ))`; `n=2`: `2A|φ′|/(A²−|φ|²) = μ_A(φ)|φ′|`, value `2|φ′(z₁)|/A`; `n≥3`: limit 0; example: `2/A` both sides | continuous; self-supporting for `n = 2` | none |
| 2.1 Bloch, supporting density at `z₁`, `n = 2` | `Δ log(μ_A∘φ · |φ′|)` | `|φ′|² μ_A(φ)² + 0`, the square of the density (1.1 and `log|φ′|` harmonic, `φ′(z₁) ≠ 0`) | curvature −1 | none |
| 2.1 Bloch, final inequality (depends on the change) | `λ(0)` with `|f′(0)| = 1`; `ρ(0) ≤ b < A²/3` | `A/(√ρ(0)(A²−ρ(0))) ≤ 2`; `√x(A²−x)` increasing on `[0, A²/3]`; `A² ↓ 3b`: `3b ≤ 16b³` | `b ≥ √3/4` | none |
| Conventions: Check with `(2/√k)/(1−|z|²)` (changed) | `g = 1−|z|²`, `0 < k < 1` | `Δ log = 4/g²`; density² `= 4/(k g²)`; quotient `k`; ratio to Poincaré `1/√k > 1` | curvature −k; not ultrahyperbolic by 1.2 | none |
| Conventions: `hyperbolicLength` (added) | density `1/g` | `Δ log(1/g) = 4/g² = 4·(1/g)²`: curvature −4; `poincareDensity/2 = 1/g` | as the library has it (`Length.lean` line 225) | none |
| 1.2 Check and Layer 1 Example: Schwarz–Pick (changed) | Tau Ceti statement against the Check | library: `‖f′(z)‖/(1−‖f z‖²) ≤ 1/(1−‖z‖²)`; Check: `|g′| ≤ (1−|g|²)/(1−|z|²)`; equal after multiplying by `1−|g|² > 0` | same inequality | none |
| 2.2 Landau, open mapping input (Needs changed) | `f` with `f′(0) = 1` on the disc | not constant, so the second alternative of `AnalyticOnNhd.is_constant_or_isOpen` with `s = U =` disc gives `f(𝔻)` open | holds | none |
| 3.2 Montel, attribution (changed) | Simonic2015 Theorem 13 and proof | statement for every domain (lines 740–741); proof on a disc about each point (743–748) | README sentence accurate | none |

The rows for the untouched statements stand as in the previous review, of `4eb5e8a`.

- Source locators checked against the text this round: 3 in Simonic2015 (§5.1 at lines 541–578, Theorem 11 at 689–700, Theorem 13 at 740–757).
- Library declarations opened at the pins: `TauCeti.norm_deriv_div_one_sub_norm_sq_le` (`SchwarzPick/Derivative.lean` line 100), `TauCeti.hyperbolicLength` (`Hyperbolic/Length.lean` 224), `TauCeti.exists_differentiableOn_eqOn_exp_comp` (`BranchLogRoot.lean` 173); Mathlib `AnalyticOnNhd.is_constant_or_isOpen` (`OpenMapping.lean` 165), `DifferentiableOn.analyticOnNhd` (`CauchyIntegral.lean` 729), `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff` (`IsolatedZeros.lean` 178), `HasStrictDerivAt.localInverse` and `.to_localInverse` (resolved by `#check`); each says what the supplier contracts say.
- Cross-roadmap citations: unchanged by the diff (ConformalMappingPartII Layer 1 and §1.4, on main).
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: seven `sorry` warnings and nothing else. The diff changes no Lean statement, so the signature comparison and the one-tactic probe stand as in the previous review.
- The worker's automatic checks all passed at this head.
- The pull request's title and description were read against this head: no sentence contradicted, no change left unstated.

Overlap check: read DiscSelfMapsAndDenjoyWolff, NevanlinnaPickInterpolation, ConformalMapping, ConformalMappingPartII, HardyAndRellichInequalitiesInSeveralVariables; nothing shared (as in the previous review; the diff adds no object, and the overlap lists are unchanged).

Source independence: changed passages only; 4 passages compared with 1 source (Simonic2015), none shared; largest share Simonic2015, 7 of 7 locators; contents compared with Simonic2015: independent (the diff adds, removes and reorders no layer). Ahlfors 1938 could not be read.

Research link: Ahlfors' lemma (Ahlfors, 1938) is the starting point of hyperbolic complex analysis and Kobayashi hyperbolicity, as Simonič (2015) §6 describes; the Bloch and Landau constants bounded here are open problems with later refinements (Chen–Gauthier, Yanagihara) named in the README's prior-formalization paragraph. Rests on the README and Simonic2015.

## Not verifiable

- Ahlfors, Trans. Amer. Math. Soc. 43 (1938): not read (as in the previous review); the attribution of "ultrahyperbolic" and of the constants to that paper rests on Simonic2015 alone.
- The README's statements about math-proof/lemma, lean-CKMA, lean-CA and the Isabelle `Great_Picard` theory were not opened; the diff does not touch them.
- Ownership against open pull requests: the overlap lists were read; no sibling checkout was opened this round, since the diff adds no object.

## Source issues

- **Gap** in Simonic2015 at §5.1, printed page 11: the source says the largest simple disc about a noncritical value has on its boundary the image of a point of the open disc; it should be a critical value or a boundary value of the closed disc, which need not be an interior image; affects the proof.
- **Gap** in Simonic2015 at Theorem 11, printed page 13: the source says the bound from compactness of a closed metric ball about `f(0)` depends only on the radii and `C`; it should argue uniformity as `f(0)` ranges over the punctured disc of radius `C`; affects the proof.

## For the human reviewers

- **Scope / sources.** Every locator of the README (7 of 7) is into one unrefereed arXiv survey, Simonic2015; the primary paper (Ahlfors 1938) is listed without a locator and was not read by the author or by this review.
- **Licence.** `bloch_theorem` has the conclusion shape (`IsOpen`, subset of the disc, `InjOn`, image a ball) of `bloch` in facebookresearch/atlas-lean `MathlibExt/Analysis/Complex/Bloch.lean` and of `blochRadius` in google-deepmind/formal-conjectures `FormalConjectures/Wikipedia/Bloch.lean`; names and binders differ.
