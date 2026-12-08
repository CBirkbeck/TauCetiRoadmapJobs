# DESIGN-WeightedResolutionCharacteristicZero

Design of the roadmap `WeightedResolutionCharacteristicZero` from the triaged target
(`packages/WeightedResolutionCharacteristicZero/target.md`, verdict *design*, decisions D1–D6, filed
targets T1–T12). Deliverables: `packages/WeightedResolutionCharacteristicZero/design/README.md`,
`packages/WeightedResolutionCharacteristicZero/design/plan.json` (7 layers, 27 targets, 82 tests, 3 gaps,
validated by the worker's `design.validate_plan` with no error), and the updated
`packages/WeightedResolutionCharacteristicZero/sources.toml`.

## 1. What the design covers

Seven layers, named by their mathematics and ordered by the dependency chains of the final targets.

| Layer | Content | Filed targets |
| --- | --- | --- |
| 0 | The invariant order; the value sets `Γ_n` and their well-ordering | T4 (values) |
| 1 | Regular parameters, derivations and completions at arbitrary points (1.1); facts about the derivative ideal (1.2); maximal contact and MC-invariance (1.3); coefficient algebras `G(I, a)` and `C(I, a) = G_{a!}` (1.4); homogeneity (1.5); formal decomposition (1.6) | T1, T2 |
| 2 | Centres at a point and the monomial test (2.1); the admissibility calculus (2.2); admissibility through the weighted blow-up and weak transforms (2.3); derivatives, coefficient ideals and the hypersurface `V(x₁)` under the blow-up (2.4) | T3 |
| 3 | The invariant and centre at a point (3.1); independence and smooth functoriality (3.2); finitely many values, constructibility, upper semicontinuity (3.3); unique admissibility (3.4); powers, coefficient ideals, monotonicity, smooth points (3.5) | T4, T5 |
| 4 | The maximal admissible centre on a smooth scheme (4.1) and on a Deligne–Mumford stack (4.2) | T6, T7 |
| 5 | The invariant drops, local and global forms (5.1); the step `P₁` (5.2); principalization (5.3) | T8, T9 |
| 6 | DM pairs and one step (6.1); weighted embedded resolution (6.2); re-embedding (6.3); non-embedded resolution (6.4); stabilisers and coarse spaces (6.5) | T10, T11, T12 |

Every filed statement is planned; none is left to another roadmap except those the triage already named
as out of scope (coarse resolution, destackification, the logarithmic theory, McQuillan, the preprints).

### Decisions taken in the design (beyond D1–D6)

- **Points.** The invariant is defined at every scheme point, as in Abramovich–Temkin–Włodarczyk (ATW)
  and Quek. Tau Ceti's `TauCeti.exists_coordinates` and ResolutionOfSingularitiesCharacteristicZero §1.1
  cover only closed points (formally étale residue fields); 1.1 supplies the general point: a regular
  system `x₁, …, x_r` completed by functions `y_j` with separable residues, the dual derivations, and the
  completion `κ(p)[[x]]` for the `k(y)`-coefficient field (Tau Ceti `TauCeti.residueFieldSection`,
  `TauCeti.exists_surjective_mvPowerSeries_of_span_eq_maximalIdeal`), on which the `∂/∂y_j` act on
  coefficients. Witness: the generic point of `V(x)` in `𝔸²` (1.1, Checks).
- **The drop is proved without completions of the blow-up.** ATW's proof of Theorem 6.2.1 works with
  formal coordinates at `p` and then speaks of invariants at points of the blow-up of the completion, which
  is not of finite type over `k`. The design follows Quek's non-formal proof (Theorem 7.2, Lemma 7.4,
  Corollary 7.5): the induction runs through the strict transform `H′_c` of the maximal contact hypersurface
  and the restriction of weak transforms to it (2.4).
- **Derivatives under the blow-up with ordinary derivations.** Quek's Lemma 4.9 uses
  `D(E^N·I′) ⊆ E^N·D(I′)`, true for logarithmic derivations; for ordinary derivations it fails
  (`∂_u(u⁶) = 6u⁵ ∉ (u⁶)`). The route of 2.4 uses only `∂/∂x′_m` and the derivations in the other
  coordinates on the atlas `W` of WeightedBlowUps §6.2, which kill `u`, and never `∂/∂u`; the inclusion
  `D(I)·𝒪 ⊆ E^{ℓc−cw₁}·D(I′)` then holds for the ordinary derivative ideal of 1.2.
- **Admissibility through the blow-up (T3) without normality.** Quek's Proposition 4.4 uses normality of
  the cover and his Lemma A.1. The route of 2.3: `I ⊆ I_{x,cw,ℓc}` gives `f = u^{ℓc}·(f t^{ℓc})` on `W`
  directly; conversely `x_i^N f ∈ I_{x,cw,ℓc+Ncw_i}` on the chart `x′_i ≠ 0` and the monomial test (2.1).
- **The monomial test is proved, with rounding.** ATW Remark 5.2.3 is stated there without proof. 2.1
  proves `I_J = I_{x,w,⌈ℓ⌉}` for `J = J̄^ℓ`, `ℓ` rational, through the monomial valuation of WeightedBlowUps
  §6.2 at the generic point of `V(x)` (integer values, `J̄ = 1` there), and the formal version by faithful
  flatness of the completion (Tau Ceti `AdicCompletion.faithfullyFlat_of_isLocalRing`).
- **Stack centres (T7).** The filed statement "the centres `J(I·𝒪_U)` on the étale covers form a centre"
  is false for étale maps `U → 𝒴` that are not surjective: `J(I·𝒪_U)` is the centre of the maximum on `U`,
  which can be smaller than the maximum on `𝒴` (ATW, Theorem 6.1.1 (3), takes presentations). 4.2 puts
  `J(I)_U = J(I·𝒪_U)` when the maxima agree and `0` otherwise, and proves compatibility; the witness is the
  cover `𝔸² ⊔ (𝔸² ∖ {0})` and the cusp (4.2, Checks).
- **Non-embedded resolution without descent of stacks.** ATW §8.1 asserts that embeddings of equal
  dimension are étale locally equivalent and glues the resolutions. The design (6.4) uses that the strict
  transform is the weighted blow-up of `X` along the restricted Rees algebra (WeightedBlowUps §4.4; ATW
  Remark 1.3.1), proves independence of the embedding with Kollár's Lemma 39 and the re-embedding principle
  in hypersurface form (6.3), smooth functoriality with Kollár's Lemma 41, and glues Rees algebras, which
  are quasi-coherent and descend (WeightedBlowUps §3.5), as in Kollár's Proposition 37. No 2-descent of
  algebraic stacks is needed.
- **Re-embedding in hypersurface form.** 6.3 treats a smooth hypersurface `H ⊂ 𝒴` containing `X`, which
  includes ATW's `Y × 𝔸¹` and is what the iteration needs (`H₁ ⊂ 𝒴₁` is again a smooth hypersurface). The
  strict transform of `H` is exactly `Bl_{J̄(X,H)}H` because the weights of `J̄(X, 𝒴)` are
  `(a₁w₁, w₁, …, w_k)` with `a₁` an integer, so the `gcd` of `w₁, …, w_k` is `1` (`c′ = 1` in ATW Lemma 3.4.1).
- **Coefficient ideals for all `m ≤ ord`.** The drop proof needs `inv_{C(I,m)} = (m − 1)!·inv_I` for
  `1 ≤ m ≤ ord_p(I)` (Quek, Corollary 6.8 (ii)), not only `m = a₁` as filed; 3.5 states the general form and its
  negative control (`I = (x)`, `m = 2`).
- **Finitely many values.** A well-ordered value set gives minima, not maxima; `max inv(I)` exists because
  `inv_I` takes finitely many values on the quasi-compact `Y` (3.3), which the design states explicitly.
- **Smooth points (T5).** ATW §6.3 states the equivalence with smoothness without proof; 3.5 proves
  "equality iff `𝒪_{X,p}` regular iff `X` smooth near `p`" without a general "regular implies smooth"
  theorem (absent at the Tau Ceti pin): equality forces `I_{X,p}` to be generated by part of a regular system,
  whence smoothness by 1.1.
- **Ownership of the derivative ideal.** The object is ResolutionOfSingularitiesCharacteristicZero's
  (§2.15 on polynomial rings, glued in §4.1). 1.2 states the further facts this roadmap uses (order at
  non-closed points, restriction to hypersurfaces, completion, descent to stacks) as facts about that object,
  with the agreement on `𝔸ⁿ_k` as an API bullet. No second definition is introduced.

## 2. Adversarial pass

One row per statement; the values are those computed in the design.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Order on invariants (0.1, Conventions) | ATW chain; `()`; Mathlib list order | `(1,1,1)<(1,1,2)<(1,2,1)<(1,2)<(2,2,1)`; `List.Lex` gives `(1,2)<(1,2,1)` | holds; Mathlib's order is the reverse on prefixes | Check added (non-example) |
| `Γ_n` well-ordered (0.2) | `(5,15/2)`, `(4,4,4)`, unbounded length, non-integral entries, `(2,1)` | `b = (5,180)`, `(4,24,24·23!)`; `(1)>(1,1)>(1,1,1)>⋯`; `(1,1)>(1,1/2)>⋯` | both hypotheses needed; `Γ_n` not monotone | Checks for both descending chains |
| Normalisation `(b_j−1)!` (Conventions, 3.1) | `x⁵+x³y³+y⁸` | `a₂ = 180/4! = 15/2`; printed form `180/5! = 3/2 < a₁ = 5` | printed form refuted | misprint recorded in the Conventions and the manifest |
| Regular parameters at a point (1.1) | generic point of `V(x)` in `𝔸²`; `y²−x³` | `r = 1 < n = 2`, `Ω` rank 2; `y²−x³ ∈ 𝔪²` | Tau Ceti coordinates do not apply at non-closed points | general-point statement with `n_p` |
| Derivative ideal (1.2) | `(x³)` over `ℚ` and `𝔽₃`; `(x²y)` at a generic point; `(xy+y³)` on `V(x)`; `(xy)` | `D = (x²)`, `D² = (x)`; `(x³)` in char 3; order `2 → 1`; `D_H = (y²) ⊊ (y)`; `(x,y)` | order drop needs char 0; restriction only an inclusion | Checks |
| Maximal contact (1.3) | cusp; `(x)` with `a = 1`; MC-invariance of the cusp | `D(I) = (y,x²)`, `x ∉ D(I)`; `y ∉ (x)`; `(y²,x²y,x⁴) ⊄ (y²−x³)` | holds | Checks |
| Coefficient algebras (1.4) | cusp; `(x⁴,y³)`, `a=3`; `x⁵+x³y³+y^k`; `(x²)`, `a=1`; `(x₁x₂)` | `C = (y²,x²y,x³)`; `x⁷y ∈ C(I,3)`, not in `I²+D(I)³+D²(I)⁶`; `(y^{180})`, `(y^{168})`; `D(G₂)=(x³) ≠ (x²)`; `(x₁,x₂)²` | `D(G_{s+1}) = G_s` needs `a = max-ord`; the two coefficient ideals differ | Checks; D-balanced for `a!` via Aside 99.10 (`a = 4`: `(a−1)·lcm = 36 > 24 = a!`) |
| Homogeneity (1.5) | cusp, `y ↦ y + x²` and `y ↦ y + x` | `x²·(y,x²) ⊆ G₂`; image of `y²−x³` is `y²+2x²y+x⁴−x³ ∉ I`; `(y+x)²` has an `x²` term `∉ G₂` | `G_j` preserved, `I` not; non-MC change fails | Checks; statement uses `r = dim 𝒪_{Y,p}`, not `n` |
| Formal decomposition (1.6) | cusp | `C₁ = (x²)`, `C₂ = (x³)`, `Ĝ₂ = (y²,x²y,x³)`; `C̃₁² = (x⁴) ⊆ (x³)` | holds | Checks |
| Monomial test (2.1) | `(x₁³x₂³)`; `x⁵+x³y³+y⁷`; cusp; `(x^{1/2})` | `3/6+3/6 = 3/5+3/(15/2) = 1`; `14/15 < 1`; `2/2 = 3/3 = 1`; `I_J = (x)` with `⌈1/2⌉ = 1` | rounding up is needed | Check for rounding |
| Admissibility calculus (2.2) | `(x²,y³)` for `(x²)`; `(x₁)` for `(x₁x₂)`; `(x³)` for `(x²)`; exchange for the cusp | `J^{1/2}` admissible for `(x)`, `J^{2/3}` not (`3/4`); `C((x₁x₂),2) = (x₁,x₂)²` fails at `x₂²`; `2/3 < 1`; degrees `6,7,8 ≥ 6` | derivative step uses the smallest exponent; coefficient criterion needs `m ≤ a₁` | Checks (two non-examples) |
| Blow-up criterion, weak transform (2.3) | cusp, `ℓ = 6, 7`; `(x^a)` on `𝔸¹` | `u⁶(y′²−1)`, `u⁶(1−x′³)`; `y²` has degree `6 < 7`; identity blow-up, `I = E^a` | holds, `ℓ = 7` fails on both sides | route without normality |
| Derivative transform (2.4) | cusp, `j = 1`; `∂_u` on `u⁶` | `D(I)𝒪 = u³(y′,u) ⊆ E³`; `∂_u(u⁶) = 6u⁵ ∉ (u⁶)` | log form of Quek fails for ordinary derivations | route avoids `∂/∂u` |
| Invariant at a point (3.1) | cusp; `x⁵+x³y³+y^k`; `(x²,y²)`; Whitney umbrella; `0`, `𝒪`, `(x^a)`, `(x²)` at a generic point | `(2,3)`; `(5,15/2)`, `(5,7)`; `(2,2)`; `(2,3,3)` at `0`, `(2,2)` on the `z`-axis, `J = (x²,y³,z³)` (same for `x₂ = y` or `z`); `()`, `(0)`, `(a)`, `(2)` | holds; `a₁ ≤ a₂` from `b_{i+1} ≥ b_i!` | Checks |
| Independence (3.2) | cusp with `y+x²` and `y+x` | `(x³)` vs `(x²)` | MC hypothesis needed | Check |
| Semicontinuity (3.3) | cusp; umbrella | `{≥(2,3)} = {0}`, `{≥(1)}` the curve; `{≥(2,2)}` the `z`-axis | upper, not lower | "finitely many values" added |
| Unique admissibility (3.4) | `(x₁³x₂³)`; cusp | `inv = (6,6)` (`b₂ = 720`, `a₂ = 720/5!`); `(5,15/2) < (6,6)`; `(2,2) < (2,3)` | holds | Checks |
| Consequences (3.5) | `(x³)` with `m = 3, 2`; `(x)` with `m = 2`; `(x²) ⊆ (x)`; `V(x,y) ⊂ 𝔸³`, node, cusp; line plus point | `C = (x⁶)`, inv `(6) = 2!·(3)`; `C = (x³)`; `C((x),2) = 𝒪`, `(0) ≠ (1)`; `(1) ≤ (2)`; `(1,1)`, `(2,2)`, `(2,3)`; `(1,1)` at the isolated point | `m ≤ ord` needed; codimension is local | general `m`; negative control |
| Maximal centre (4.1) | cusp; `(x²)`; punctured plane; char 2 umbrella | `(y²,x³)`; `(x²)`; `g⁻¹J = 0` vs the punctured curve's centre; local centres do not glue | dichotomy needed; char 0 needed | Checks |
| Stack centre (4.2) | `[𝔸¹/μ₂]`, `(x²)`; cover `𝔸² ⊔ (𝔸² ∖ 0)` | `inv = (2)`, `J = (x²)`; filed family incompatible | filed T7 false for non-surjective covers | defined with the comparison of maxima |
| Drop (5.1) | cusp; ATW §7 `k = 7, 8, ≥9`; `x²−y₁y₂y₃`; total transform | `(1) < (2,3)`; `(3, 2k−15) < (5,15/2)` (e.g. `k = 9`: `b₂ = 6`, `a₂ = 3`); `(2,3,3,3) → (2,2,2)`, ordinary blow-up keeps `(2,3,3,3)`; order `7` | weights are needed; only the weak transform drops | Checks |
| Step `P₁` (5.2) | cylinder over the cusp | product with `𝔸¹` | holds | Check |
| Principalization (5.3) | cusp; `(x^a)`; `𝒪`; `x²yz+yz⁴` | two steps; one; none; `(4,4,4)`, tangent centre | not normal crossings | Checks |
| One step (6.1) | cusp; component inside `X`; `V(x²)` | smooth `X₁`; `()` and empty blow-up; `X₁ = ∅` | weak transform `⊆` strict ideal since `E` is a nonzerodivisor on `X₁` | Checks |
| Embedded resolution (6.2) | cusp; node; plane with cuspidal curve; `V(x²)` | one step; two disjoint lines; `(1) > (1,2,3)`, `F` empty, `X` singular; `F` empty | constant codimension and generic reducedness both needed | Checks (two non-examples) |
| Re-embedding (6.3) | cusp in `𝔸³` | `(1,2,3)`, weights `(6,3,2)`, `gcd(3,2) = 1` | `c′ = 1` in general | hypersurface form |
| Non-embedded (6.4) | cusp in `𝔸²`/`𝔸³`; plane with cuspidal curve | same `X₁`; process stops early | pure dimension needed | route via Rees algebras on `X` |
| Stabilisers, coarse spaces (6.5) | weights `(1,2)`, `(3,2)`; cusp; `[𝔸²/S₃]` | `μ₂`, `A₁`; `μ₃` with weights `(−1,2)` (type `1/3(1,1)`) and `μ₂` by `−1`; cusp not normal; points of the blow-up of the origin of `[𝔸²/S₃]` have cyclic stabilisers (the reflection representation fixes no line), so the non-abelian witness is the untouched origin | scheme hypothesis needed | Check corrected to the untouched origin |

Hypotheses checked for context and generality: every statement of Layers 1–3 is on a smooth `k`-scheme of
finite type with all points (D1); the stack statements are for Deligne–Mumford stacks smooth and of finite
type (D2); the zero ideal is handled by the convention `I ⊆ I_J` for admissibility (Conventions) and by `()`.
No hypothesis contains its conclusion; each headline mentions the roadmap's objects.

## 3. Notions moved down, owned here, proposed Part IIs

- Moved down from later roadmaps: none.
- Owned here, with the search that found no other owner (roadmaps grep over main and the open heads, and
  the board packages, for derivative ideals, coefficient ideals, maximal contact, admissible centres,
  weighted blow-ups, quotient singularities, birational stack morphisms, stack dimension, Cohen structure):
  the general-point form of 1.1 (closed points are ResolutionOfSingularitiesCharacteristicZero §1.1); the
  notion of an abelian quotient singularity (6.5; McKaySkewGroup treats only `SL₂` quotients over `ℂ`);
  generic reducedness and constant codimension of closed substacks (6.2, by StackPointsAndResidualGerbes
  §0.1's framework and étale atlases). Dimension of stacks is VirtualFundamentalClass §0.2 (on main), which
  closes one of the gaps the triage foresaw.
- Proposed Part IIs: WeightedBlowUpsPartII (already proposed by WeightedBlowUps) for destackification and
  the coarse resolution of ATW Theorem 8.1.3; a later logarithmic roadmap after toroidal embeddings. The
  extension to smooth Artin stacks is not proposed: no consumer asks for it.

## 4. Gaps (listed in the README under "Exact supplier contracts")

| Slug | Supplier, section | What is missing | Needed by |
| --- | --- | --- | --- |
| `wbu-stack-strict-transform` | WeightedBlowUps §4.7 | strict transforms of closed substacks over an algebraic-stack base, compatible with flat base change | 6.1–6.4 |
| `ssf-birational-stack-morphisms` | SchemeAndStackFoundations §1.20 | dense open substacks, birational and generically representable morphisms of algebraic stacks | 6.2, 6.4 |
| `ssf-dm-local-structure` | SchemeAndStackFoundations §1.23 | étale-local structure `[V/G_x]` on the coarse space with `G_x` the stabiliser of a geometric point | 6.5 |

Through WeightedBlowUps the design also rests on that roadmap's declared gap
`ssf-graded-algebras-on-stacks` (Rees algebras on stacks, §§3.5, 4.7).

## 5. Sources

All cited works are recorded in `sources.toml` under the existing keys; `locator` and `cited_for` were
rewritten to the design's sections; every field the sources service recorded is unchanged. Locators were
checked against the extractions:

- ATW 2024 (journal numbering): Definition 1.2.1 (`abramovich-temkin-wlodarczyk2024` line 94), Theorem 1.2.2
  (line 107; base change printed `×_Y Y_1`, line 115), Theorem 1.2.5 (line 156), Remark 1.3.1 (line 192),
  Definition 2.4.1 (line 433), Definition 2.4.3 (line 450), Lemma 2.4.4 and Remark 2.4.5 (lines 457–462),
  Lemma 3.4.1 (line 545), Definition 4.1.1 (line 587), §4.2 (line 603), Theorem 4.3.1 (line 615),
  Proposition 4.4.1 (line 630), Corollary 4.4.2 (line 656), Definition 5.1.1 (line 663, `b_j!` printed at
  line 668, recursion with `(a₁ − 1)!` at line 671), §5.1 order and `Γ_n` (lines 684–693), Theorem 5.1.3
  (line 694), Remark 5.1.4 (line 713), Remark 5.2.3 (line 741), Lemmas 5.2.6–5.2.10 (lines 755–791),
  Theorem 5.3.1 (line 796), Remark 5.3.2 (line 830), Corollary 5.3.3 (line 839), Theorem 6.1.1 (line 845),
  Theorem 6.2.1 (line 867), Theorem 6.3.1 (line 913), smooth points (line 934), §7.1 (`a₂ = 180/4!`,
  line 945), §8.1 and Theorem 8.1.1 (lines 976–988), §8.2 (line 1008), §8.3 (line 1013).
- Quek 2022 (published numbering): Lemma 1.3 (`quek2022` line 153), Definition 3.1 (line 624), Lemma 3.2
  (line 669), Remark 3.5 (line 698), Lemmas 3.7, 3.9–3.11 (lines 731–778), Proposition 4.4 (line 972),
  Lemmas 4.6–4.10 (lines 993–1125), Corollary 4.11 (line 1128), Lemmas 4.12–4.13 (lines 1145–1189), Theorem
  5.1 (line 1240), Lemma 5.2 (line 1277), Lemma 5.4 (line 1296), Corollary 5.5 (line 1316), Proposition 5.7
  (line 1375), Definition 6.2 (line 1465), Lemma 6.3 (line 1485), Theorem 6.5 (line 1561), Lemma 6.7 (line
  1585), Corollary 6.8 (line 1722), Theorem 6.9 (line 1730), Corollary 6.13 (line 1819), Theorem 7.2 (line
  1867), Lemma 7.4 (line 1891), Corollary 7.5 (line 1926), §7.5 (line 2027). The OCR renders `⩾` as `>`
  (Lemma 5.4 (vii) reads "r > a − 1"); Kollár's Proposition 99 (7) prints `r ≥ m − 1`, which the design uses.
- Kollár, Seattle lecture (arXiv v3 numbering): Proposition 37 (`kollar2007` line 1238), Lemma 39 (line
  1273), Lemma 41 (line 1296), Lemma 74 (line 2115), Theorem 76 (line 2160), Theorem 92 (line 2589),
  Proposition 94 (line 2608), proof (95) (line 2644), Definition 98 (line 2726), Proposition 99 (line
  2738), Claim 99.9 (line 2779), Aside 99.10 (lines 2786–2797).
- Temkin 2023 (arXiv v1): Example 6.4.17 (`temkin2023` line 2398), §6.4.18 (line 2417).
- Włodarczyk 2005 (arXiv v1): Lemmas 2.9.4–2.9.5 (`wlodarczyk2005` lines 481, 505). ATW 2020 (arXiv v1):
  §2.9.4 (`abramovich-temkin-wlodarczyk2020` line 758), §5.3 (line 1738).

Not opened (as recorded in the manifest, nothing new requested): Kollár's book (the lecture notes are cited
in their own numbering); the journal versions of McQuillan (paywalled), of ATW 2020, Temkin 2023, Włodarczyk
2005 and Bergh 2017 (the arXiv versions are cited, numbering noted); Włodarczyk 2023 (paywalled,
`uncertified`, named only). No `needs-references.toml` was written: every text the targets rest on was read.

## 6. Ownership against open pull requests and overlaps

The brief gives the files of 40 open roadmap pull requests; `roadmaps grep` over their heads and main for
the objects above found only ResolutionOfSingularitiesCharacteristicZero (on main, supplier) and
AlgebraicModuliForArithmeticGeometry §9.2a (on main, a consumer of ResolutionOfSingularitiesCharacteristicZero
§2.15). The board packages (LocalUniformization, IntegralClosureOfIdealsAndReductionsPartII,
ConeComplexesAndSubdivisions, ReesValuationsAndNormalizedBlowUps, AlgebraicFoliations) mention weighted
blow-ups only as objects of WeightedBlowUps. `roadmaps overlaps` reports no roadmap of this name yet; for the
suppliers (SchemeAndStackFoundations, ResolutionOfSingularitiesCharacteristicZero,
StackPointsAndResidualGerbes, VirtualFundamentalClass) it reports no id dropped by an open pull request and
no id defined only by an open revision; the global list of dropped ids concerns only SemisimpleAlgebras.
WeightedBlowUps is a board package (accepted design, package on its branch) at merge-order position before
this roadmap; its section numbers are those of its package README.

## 7. Dependency check

    candidate: WeightedResolutionCharacteristicZero is not in the merge order yet; checked as if placed after WeightedBlowUps (the intake inserts it when its design is accepted)
    depcheck: 47 roadmaps, 203 edges, 0 problem(s)

No UPWARD or CYCLE line. The full gate, run on a scratch copy with a placeholder `Suggested.lean` and
metadata, reports zero on every check except `depcheck` (NOT IN ORDER, expected at the design stage) and
`git` (the scratch copy is not a repository). `roadmaps resolve` lists only "WeightedBlowUps §6.5: no
roadmap WeightedBlowUps on main or in an open pull request", expected for a board package; every Mathlib and
Tau Ceti name in the README was checked at the pins by hand (the resolver does not check them on this host).

## 8. Untrusted text

Nothing read in the sources, the target or other roadmaps asked for an action; nothing to report.
