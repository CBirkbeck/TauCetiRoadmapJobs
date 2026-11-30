# Review of BlochLandauAndSchottky (pull request #3335 at 4eb5e8a)

**Verdict:** needs changes

**Summary.** Needs changes, for one point: in the route of Bloch's theorem (2.1) the density `λ` is set to `0` at every critical point, which makes it discontinuous at a simple critical point, so the sentence "Thus `λ` is ultrahyperbolic" is false as written; one clause repairs it. The seven Lean statements, every Check and the other routes were recomputed and hold, and the five Simonič locators support what they are cited for. There are three small corrections and two format notes, none blocking; the human reviewers have two facts to weigh (a single readable source, and the shape of `bloch_theorem` beside two public formalisations).

## R01 (P2) — The density `λ` of the route of 2.1 is discontinuous at a simple critical point as defined, so it is not ultrahyperbolic

An implementer who follows the route literally cannot verify the hypothesis of 1.2: an ultrahyperbolic density is continuous by definition, and the `λ` defined here is not.

In the route of 2.1 (README lines 174–178) the text puts `ρ(z) = 0` where `f′(z) = 0` and `λ(z) = A |f′(z)| / (√ρ(z) (A² − ρ(z)))` "(and `0` where `f′(z) = 0`)". Two sentences later, near a critical point `z₁` of order `n` it computes `λ = A n |φ|^(n/2 − 1) |φ′| / (A² − |φ|ⁿ)` and calls this continuous and self-supporting when `n = 2`. For `n = 2` that expression tends to `2 |φ′(z₁)| / A > 0` as `z → z₁` (since `φ(z₁) = 0`, `φ′(z₁) ≠ 0`), whereas the definition gives `λ(z₁) = 0`. Example: `f(z) = z + z²` has the simple critical point `z₁ = −1/2` in the disc, with `f = −1/4 + (z + 1/2)²`, so `φ = z + 1/2`, the limit of `λ` at `z₁` is `2/A`, and the defined value is `0`. So for any `f` with a simple critical point in the disc, "Thus `λ` is ultrahyperbolic" (line 191) fails for the `λ` that was defined. The value `0` is right only for `n ≥ 3`, where the exponent `n/2 − 1` is positive.

Smallest change: replace "(and `0` where `f′(z) = 0`)" by the value the next sentence computes, for instance "(at a critical point of order `n`, `λ` is the limit of this expression: `2 |φ′(z₁)| / A` when `n = 2` and `0` when `n ≥ 3`, in the notation below)". The rest of the route then goes through: with that value `λ = μ_A(φ) |φ′|` near a simple critical point, which is `C²`, positive and of curvature −1.

## C01 — The Check with the doubled Poincaré density witnesses the sharpness claim only for `k ≤ 1/4`

In the third Check of the Conventions (lines 63–65) the density `4/(1 − |z|²)` has `Δ log = density²/4`, curvature exactly `−1/4`; it satisfies "curvature at most `−k`" only for `k ≤ 1/4`, so it does not by itself show that the bound "cannot be weakened to any `−k` with `k < 1`". The claim is true: for `0 < k < 1` the density `(2/√k)/(1 − |z|²)` has `Δ log = 4/(1 − |z|²)² = k · density²`, curvature exactly `−k`, and exceeds the Poincaré density by the factor `1/√k > 1`. Either state the Check with the factor `1/√k`, or restrict the conclusion to `k ≤ 1/4`.

## C02 — Simonič's Theorem 13 is stated on an arbitrary domain, not locally

The route of 3.2 (line 281) says "Simonič, Theorem 13, gives a local version". The theorem as stated there (Simonic2015 lines 740–741) asserts normality, with compact divergence allowed, of the family of holomorphic maps of any domain into the plane minus two points; only its proof works on a small disc and asserts that this suffices. What the README adds is the passage from local to global (the "boundedness spreads" step), so "Simonič, Theorem 13; its proof argues on a disc about each point and the globalisation is written out here" would describe the source accurately.

## C03 — The pull-request description cites results the head no longer has

The description lists the Simonič locators as "(Theorem 8, §5.1, Theorems 4, 9, 11, 13, 14)"; the README at the head cites Theorem 8, §5.1 and Theorems 9, 11 and 13 only (Theorems 4 and 14 are the Picard theorems, which the same description says were cut). It also says that the infinitely-often form of the great Picard theorem "follows from 3.4"; Layer 3 at the head ends at 3.2. The right text: "(Theorem 8, §5.1, Theorems 9, 11, 13)" and "which follows from 3.2 (Examples of Layer 3)".

## N01 — Two library conventions next to this roadmap's are not mentioned

Tau Ceti already proves the infinitesimal Schwarz–Pick inequality, `TauCeti.norm_deriv_div_one_sub_norm_sq_le` (`TauCeti/Analysis/Complex/Conformal/SchwarzPick/Derivative.lean`, line 100), which is exactly the first Example of Layer 1 and the third Check of 1.2; the Scope paragraph names only Mathlib's Schwarz lemma. And Tau Ceti's `hyperbolicLength` (`TauCeti/Analysis/Complex/Conformal/Hyperbolic/Length.lean`, line 224) uses the density `(1 − ‖z‖²)⁻¹`, half of `poincareDensity` (curvature −4 rather than −1). A line in the Conventions giving the factor 2, and the Tau Ceti name in the Scope list, would save a reader the comparison.

## N02 — The `*Needs:*` lines of 2.1 and 2.2 omit inputs their routes use

The route of 2.2 uses the open mapping theorem, and the route of 2.1 uses the local form `f = f(z₁) + φⁿ` at a critical point and the continuation of a local inverse along a disc; none is on a `*Needs:*` line or in the supplier contracts. Naming the library declarations intended for them would help.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: Poincaré density has curvature −1 | `g = 1 − r²`; radius-`r` disc | `Δ log g = −4/g − 4r²/g² = −4/g²`; so `Δ log(2/g) = 4/g² = (2/g)²`; radius `r`: `4r²/(r²−|z|²)²` | holds | none |
| Conventions: punctured-disc density | `t = |w|`, `L = log(C/t)` | `Δ log t = 0`, `Δ log L = −1/(t²L²)`; `Δ log(1/(tL)) = 1/(t²L²)` = density² | holds | none |
| Conventions: doubled density Check | `4/g`; `(2/√k)/g` | `Δ log = 4/g²` vs density² `16/g²`: curvature −1/4; scaled: curvature −k | true; witness covers `k ≤ 1/4` only | C01 |
| 1.1 Laplacian of a composite | `u=|w|², f=z²`; `f=2z`; `f′(z)=0`; route algebra | `Δ|z|⁴ = 16|z|² = |2z|²·4`; `16 = 4·4`; both sides 0; `dα(v,iv) = D²u(v,v)+D²u(iv,iv)` | holds; Tau Ceti lemma hypotheses met | none |
| 1.2 Ahlfors' lemma | `σ = poincareDensity`; `σ ≡ 0`; `σ = 2·`Poincaré; max-principle step | equality; `0 ≤ 2/g`; doubled has no support (else `4/g ≤ 2/g`); `τ² ≤ Δ log τ ≤ μ_r²` at the maximum | holds | none |
| 1.3 Ahlfors–Schwarz | `Ω=𝔻, f=z²`; `f` constant; `Ω` not open | `4|z|/(1−|z|⁴) ≤ 2/(1−|z|²)` iff `2|z| ≤ 1+|z|²`; `0 ≤ 2/g`; support lives on a ℂ-neighbourhood, pullback works | holds | none |
| 2.1 Bloch (statement) | `R ≤ 0`; `f = z` | `S = ∅`, `ball c R = ∅`; schlicht radius `1 ≥ √3/4 ≈ 0.433` | holds | none |
| 2.1 Bloch (route) | `μ_A(√(w−w*))·|d√|`; monotonicity; limit `A² ↓ 3b`; `f = z + z²` at `z₁ = −1/2` | `2A/(A²−t)·1/(2√t)`; `(x(A²−x)²)′ = (A²−x)(A²−3x)`; `3b ≤ 16b³` gives `b ≥ √3/4`; limit `2/A` vs defined `0` | constants right; `λ` discontinuous as defined | R01 |
| 2.2 Landau | `R ≤ 0`; `f = z`; route | trivial; radius 1; `(x log(C/x))′ = log(C/x) − 1`; `σ(f(0)) ≤ 2` gives `ℓ log(C/ℓ) ≥ 1/2`, `C ↓ eℓ`: `ℓ ≥ 1/2` | holds | none |
| Layer 2 Example: Bloch-function bound | rescaling on `D(z, 1−|z|)` | image discs of radius `< (1−|z|)|f′(z)|/2`, so `(1−|z|)|f′| ≤ 2ρ` | holds | none |
| 3.1 Schottky (statement) | `r < 0`; `C < 0`; `e^(Nz)` omitting one value | no `z`; no `f`; `|f_N(1/2)| = e^(N/2)` unbounded | holds; two values needed | none |
| 3.1 Schottky (route) | grid `±arcosh√n + iπm`; `κ`; cases on `|a|` | gaps `0.8814, 0.2648, 0.1707`; `h* = ½√(0.7769+9.8696) = 1.6314`; `2h* = 3.263 < 4`; `|H(0)| ≤ log(2√(κ+1)) + π`; `1/2 < |1−a| < 3/2` | holds | none |
| 3.2 Montel (statement and route) | `U = ∅`; two discs; `n+2`; `2+1/n`; `e^(nz)` | first alternative; fails at `3` and at `0`; diverges; limit 2; bounded for `Re z<0`, unbounded for `Re z>0` | holds; connectedness and two values needed | none |
| Layer 3 Examples: Picard sketches | `g(2Rz)`, `r=1/2`; annulus `R/4<|z|<R` | bound `M(1/2, |g(0)|)` independent of `R`; circles `|z| = 2^(−n)R/2` lie in the rescaled annulus | holds | none |
| Supplier contracts | five Tau Ceti and five Mathlib declarations | each opened at the pin; hypotheses and conclusions as the README states them | holds | none |

- Source locators checked against the text: 5 of 5 in Simonic2015 (Theorem 8 at lines 457–512, the pullback paragraph at 443–448, §5.1 at 541–578, Theorem 9 at 581–599, Theorem 11 at 689–700, Theorem 13 at 740–757).
- Library declarations opened at the pins: `TauCeti.JHolomorphic.laplacian_comp_eq_of_fderiv_comp_eq_neg` (`MaximumPrinciple.lean` line 86), `TauCeti.exists_differentiableOn_eqOn_exp_comp` (`BranchLogRoot.lean` 173), `Convex.isSimplyConnected` (`Analysis/Convex/SimplyConnected.lean` 35), `TauCeti.montel` (`Montel/Basic.lean` 58), `TauCeti.hurwitz` (`Hurwitz.lean` 221); Mathlib `laplacian_eq_iteratedFDeriv_complexPlane` (`Laplacian.lean` 231), `laplacian_eq_iteratedFDeriv_orthonormalBasis` (171), `AnalyticAt.harmonicAt_log_norm` (`Harmonic/Constructions.lean` 110), `TendstoLocallyUniformlyOn.differentiableOn`, `Complex.norm_deriv_le_one_of_mapsTo_ball` (`Schwarz.lean` 261); all five Mathlib names also resolved by `#check`.
- Duplication by object: no statement of Ahlfors' lemma, Bloch, Landau (image disc), Schottky or omitted-value normality in the pinned Mathlib or Tau Ceti, on main, or at the open heads searched; Tau Ceti's Schwarz–Pick and hyperbolic length are neighbours, not duplicates (N01).
- Cross-roadmap citations resolved: 1 (ConformalMappingPartII Layer 1 and §1.4, on main, as cited).
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: seven `sorry` warnings and nothing else; one `import Mathlib`, no `set_option`, both definitions with real bodies. The nine elaborated types were compared with the README statements: same hypotheses and generality, no binder lost.
- One-tactic probe: 35 attempts (`simp`, `rfl`, `infer_instance`, `simp` unfolding the two definitions, `aesop` on each of the seven theorems); none closed. All headline theorems of the Summary are stated; nothing is padding.
- Prior-formalization claims spot-checked at the cited commits: atlas-lean `bloch` (radius `1/128`, no `sorry`) and formal-conjectures `Bloch.lean` (the two lower bounds stated with `sorry`); both as the README says.

Overlap check: read DiscSelfMapsAndDenjoyWolff, NevanlinnaPickInterpolation, ConformalMapping, ConformalMappingPartII, HardyAndRellichInequalitiesInSeveralVariables; nothing shared (ConformalMappingPartII owns the sharp conformal-radius form of Landau's radius theorem in its §1.4, which this roadmap cites and does not restate).

Source independence: 12 passages compared with 1 source (Simonic2015), none shared; largest share Simonic2015, 7 of 7 locators; contents compared with Simonic2015: independent (Layers 1, 2, 3 run in the order of its §4, §5.1, §5.3–5.4, an order forced by the lines 1.3 → 2.2 → 3.1 → 3.2, and Layer 3 replaces the source's complete-metric proof and drops its §§2, 3, 5.2). Ahlfors 1938 could not be read.

Research link: Ahlfors' lemma (Ahlfors, 1938) is the starting point of hyperbolic complex analysis and Kobayashi hyperbolicity, as Simonič (2015) §6 describes; the Bloch and Landau constants bounded here are open problems with later refinements (Chen–Gauthier, Yanagihara) named in the README's prior-formalization paragraph. Rests on the README and Simonic2015.

## Not verifiable

- Ahlfors, Trans. Amer. Math. Soc. 43 (1938): the publisher's page refused the request and no other legal copy was tried; the attribution of the word "ultrahyperbolic" and of the constants `√3/4` and `1/2` to that paper rests on Simonic2015 alone. The README cites it without a locator.
- The README's statements about math-proof/lemma, lean-CKMA, lean-CA and the Isabelle `Great_Picard` theory, and about the private lemmas of the atlas-lean Great Picard file, were not opened.
- Ownership against open pull requests was checked through the search of the open heads and the closest-roadmap lists; the three closest open roadmaps were read through the roadmap index, not from sibling checkouts.

## Source issues

- **Gap** in Simonic2015 at §5.1, printed page 11: the source says the largest simple disc about a noncritical value has on its boundary the image of a point of the open disc; it should be a critical value or a boundary value of the closed disc, which need not be an interior image; affects the proof.
- **Gap** in Simonic2015 at Theorem 11, printed page 13: the source says the bound from compactness of a closed metric ball about `f(0)` depends only on the radii and `C`; it should argue uniformity as `f(0)` ranges over the punctured disc of radius `C`; affects the proof.

## For the human reviewers

- **Scope / sources.** Every locator of the README (7 of 7) is into one unrefereed arXiv survey, Simonic2015; the primary paper (Ahlfors 1938) is listed without a locator and was not read by the author or by this review.
- **Licence.** `bloch_theorem` has the conclusion shape (`IsOpen`, subset of the disc, `InjOn`, image a ball) of `bloch` in facebookresearch/atlas-lean `MathlibExt/Analysis/Complex/Bloch.lean` and of `blochRadius` in google-deepmind/formal-conjectures `FormalConjectures/Wikipedia/Bloch.lean`; names and binders differ.
