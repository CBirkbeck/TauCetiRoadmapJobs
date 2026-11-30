# Review of NilsequenceEquidistribution (pull request #3272 at 0e5b29b)

**Verdict:** needs changes

**Summary.** Changes are needed, though all eight findings of the previous review are repaired. Three new findings remain: the many-shifts lemma of 0.2 is false when one side of the box is short (the same defect the README already corrects in the recurrence lemma beside it); the rational-conjugates statement of 2.3 drops the bound on the coordinates of the conjugating element and is false on the Heisenberg group; and two Lean statements let a constant depend on the dimension where the README says it does not. There are four small corrections and two format notes; two points are left for the human reviewers.

## R01 (P2) — The many-shifts lemma of 0.2 has no lower bound on the sides, and its conclusion for `σ = 0` fails when one side is short

An implementer of 0.2, and GowersInverseTheorem, which takes the lemma from here, would be given a false statement. In the many-shifts bullet (README lines 174–180) take `ℓ = 2`, `N⃗ = (1, N)`, `ρ = 1/4`, `P = 0`, `σ = 0` and `Q(n) = √2 n₁ n₂`, so `Q(0) = Q(e₁) = Q(e₂) = 0`. Every shift in the box is `h = (0, h₂)`, and `Q(n + h) − Q(n) = √2 h₂ n₁`, whose only nonzero binomial coefficient is that of `n₁`; its `C^∞[N⃗]`-norm is `N₁ ‖√2 h₂‖ ≤ 1/2 ≤ ρ⁻¹`. So the hypothesis holds for all `N` shifts. The conclusion asks for a nonzero `|q| ≤ C 4^E` with `‖q ∂_{e₁}∂_{e₂}Q(0)‖ = ‖q√2‖ ≤ C 4^E/(N₁N₂) = C 4^E/N`, which fails for large `N` since `‖q√2‖ ≥ 1/(3|q|)`. Leng's Lemma 4.2 is printed without a lower bound (Leng lines 1059–1069), but its proof applies Lemma A.11 (Leng lines 1083, 1129), to which the same bullet list already adds `min_i N_i ≥ C δ^{−E}`.

The smallest change: add "`0 < ρ < 1/2` and `min_i N_i ≥ C ρ^{−E}`" to the many-shifts bullet, as in the recurrence bullet. The route of 3.1 loses nothing, since short sides are its first alternative.

## R02 (P2) — The rational-conjugates statement of 2.3 omits the bound on the coordinates of `τ`, and is false for `τ ∈ Γ` on the Heisenberg group

README lines 382–383 state that for a `Q`-rational subgroup `H` and a `Q`-rational element `τ`, `τ⁻¹Hτ` is `(MQ)^{C d^E}`-rational. GT, Lemma A.13 assumes in addition that the coordinates `ψ(τ)` are bounded by `Q` (GT lines 2880–2883), and without it the statement fails: on the Heisenberg group with `[X, Y] = Z`, `H = exp(ℝX)` and `τ = exp(nY) ∈ Γ` (which is `1`-rational in the sense of NilmanifoldsAndNilsequences 4.3), the Lie algebra of `τ⁻¹Hτ` is the line through `X + nZ`. A spanning vector `(a/b)(X + nZ)` in lowest terms has coefficients of height at least `max(|b|, n/|b|) ≥ √n`, so the subgroup is not `Q′`-rational for `Q′ < √n`, while `(MQ)^{C d^E}` does not depend on `n`.

The smallest change: add "with `|ψ(τ)| ≤ Q`" to the bullet. The routes of 4.1 and 4.3 can supply it, since a rational element may be replaced by its bounded representative modulo `Γ` (NilmanifoldsAndNilsequences 2.2) before conjugating.

## R03 (P2) — In `refined_bracket_polynomial` and `IsSmooth.mul` the constants are chosen after the dimension, so the Lean statements are weaker than 1.2 and 2.2

The dimension dependence is the content of both results, and 3.1 cannot be proved from the Lean forms. The README says of 1.2 "Here `C` is absolute" (line 277), but `Suggested.lean` line 232 reads `theorem refined_bracket_polynomial (d : ℕ) : ∃ C : ℝ, …`, so `C` may depend on `d` and the explicit factors `d^d` and `d^(C d)` carry no information. Likewise 2.2 gives products of smooth sequences the efficient bound `(MK)^{C d^E}`, with `C`, `E` depending only on `s` and `ℓ` (Convention 4), but line 289 reads `theorem IsSmooth.mul (d s ℓ : ℕ) : ∃ C E : ℕ, …`. I checked both elaborated types in a scratch copy. The other efficient statements (lines 347, 381, 408) bind `d` after `∃ C E`, as they should.

The smallest change: `theorem refined_bracket_polynomial : ∃ C : ℝ, 0 < C ∧ ∀ (d N : ℕ) …` and `theorem IsSmooth.mul (s ℓ : ℕ) : ∃ C E : ℕ, ∀ {G} … {d : ℕ} (P : MalcevPresentation G d s) …`.

## C01 — The multiparameter refined bracket lemma in 1.2 is described without its exceptional alternatives

README lines 277–281 give the hypothesis of Leng's Lemma 3.2 and say "the conclusion bounds `‖η_k · α_j‖` and `|w_i · a_j|`". Leng's lemma, like the one-parameter form above it, first allows `N_i ≤ C (δ/((dℓ)^{d+ℓ} M))^{−C}` for some `i` or `K/N_i > 1/(100ℓ)` for some `i` (Leng line 610); without these the bound fails for large `K`. Add the two alternatives, and likewise for the corollary (Leng line 974).

## C02 — The basepoint route of 2.4 needs the fundamental domain `(−1/2, 1/2]^d`, but the supplier it cites has `[0, 1)^d`

README line 394 takes `{·}` and `[·]` from "the fundamental domain of NilmanifoldsAndNilsequences 2.4", which is stated there with `ψ({x}) ∈ [0, 1)^d`; that gives `|ψ(g̃(e_i))| < 1`, not `≤ 1/2`, and the README's own example (`{0.7} = −0.3`) uses the centred cube. The same applies to `|ψ(a)| ≤ 1/2` in 2.6. Say that the centred variant is used and is proved in the same way, or ask the supplier for a general half-open unit cube.

## C03 — The Lipschitz bound in the one-dimensional vertical torus item of 2.4 does not say what is assumed of `F`

README line 403: "The descended function is `(ML)^{C d^E}`-Lipschitz". Leng's Lemma 2.2 bounds its norm by `(ML)^{…} ‖F‖_Lip` (Leng line 518). Write the factor `‖F‖_Lip`, as the basepoint item does, or say that `F` is `M`-Lipschitz.

## C04 — The description still lists Ruzsa covering for bodies among what Layer 1 contains

The description's layer list says "Ruzsa covering for bodies, progressions in lattice points of convex bodies, Leng's refined bracket-polynomial lemmas". At this head 1.1 cites AlmostPeriodicityAndBohrSets 3.1 for the covering lemma, as the description's own list of boundaries says. Drop the item from the Layer 1 line.

## N01 — "within `δ` of equidistributed" in 4.4 is not defined

Say what it means, for instance `|E_{n ∈ P_i} F(g(n)Γ) − ∫ F dμ_i| ≤ δ ‖F‖_Lip` for every Lipschitz `F` on `G/Γ`, with `μ_i` the Haar measure of the sub-nilmanifold.

## N02 — Several definitions of `Suggested.lean` are not named in the README

`horizLift`, `IsHorizCharOf`, `HorizSizeLE`, `IsRationalSubgroup`, `SmoothNormLE`, `leftNormedComm` and `signedFract` carry Conventions 5–7 into Lean; naming them in those conventions would let a reader match the two files.

## Verified sound

Earlier findings at this head: R01 repaired (Convention 6, "`ker η` means the kernel of the real lift"; Lean line 372 uses `horizLift`); R02 repaired (`0 ≤ L` at Lean lines 263 and 214; I proved in a scratch copy that in dimension 0 every sequence is `δ`-equidistributed for a probability measure); R03 repaired (0.3 now `L (C/δ)^{3m²}`); R04 repaired (strict inequality, line 209); R05 repaired (`H` and `T` carry presentations through `IsRationalSubgroup`); R06 repaired (1.1 cites AlmostPeriodicityAndBohrSets 3.1); R07 repaired (the field is proved); R08 repaired (`[g₁(e_i)]`, lines 395–398). C01–C05 and N01–N03 applied. The first earlier question is settled: Leng's proof multiplies the whole phase by `q` (Leng lines 1100–1122), as the README does.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 smoothness norms | `p = n²/2`; `p = binom(n,2)`; Lean box with `N i = 0` | `α₁ = 1/2`, `α₂ ≡ 0`, norm `N/2`; `β₂ = 1/2`, `β₁ = −1/2`, `q = 2`; empty box | Checks true; matches GT 8.1–8.4, Leng A.10, A.12 | none |
| 0.2 recurrence | `N = 1`, `ε = 0`, `p = α₁n`; `ℓ = 0` in Lean | hypothesis holds, `‖qα₁‖ ≠ 0`; `q = 1` works | lower bound needed and present | none |
| 0.2 many shifts | `N⃗ = (1, N)`, `Q = √2 n₁n₂`, `P = σ = 0`, `ρ = 1/4` | hypothesis norm `≤ 1/2`; needs `‖q√2‖ ≤ C4^E/N` | false for large `N` | R01 |
| 0.3 Fourier approximation | `m = 0`; `m = 1`, `f = L₀e(x)` | `Σ|a| = |c| ≤ L`; `Σ|a| ≈ L₀ ≤ L(C/δ)³` | true in the stated form | none |
| 0.4 Weyl on tori | `F = 0`; `m = 0`; `p = n/2`, `F = cos 4πx` | `0 > 0` false; hypothesis false; average `1`, integral `0`, `‖2p‖ = 0` | true; Check true | none |
| 0.5 lag correlations | sums along multiples `kw`, `w ∈ [N⃗/K]`, `K = 4/δ²` | `K|N⃗| + 2Σ(K−j)Re C(jw) ≥ K²δ²|N⃗|/2`; `≥ δ^{2ℓ+2}|N⃗|` shifts | true | none |
| 1.1 progressions | covering applied to `(B, A)` and `(−B, A)` | `B ⊆ F + (A − A)`, `#F ≤ vol(A±B)/vol(A)` | matches the supplier's statement and Leng 3.3, Prop. 3.1 | none |
| 1.2 refined bracket lemma | `d = 0`; `d = 1, a = 0`; `d = 1, α = 0`; Lean quantifiers | `0^0 = 1`, `r = 0`; `|w·a| = 0`; `‖η·α‖ = 0`; `∀ d, ∃ C` | README matches Leng 3.1; Lean weaker | R03, C01 |
| 2.1 equidistribution | trivial `G` (scratch proof); circle, `F = 1/2 − ‖x‖` | holds for every `δ > 0`; `1/4 = (1/6)(3/2)` | definition repaired; Check true | none |
| 2.2 smooth, rational, products | LSS vs GT smoothness; `n/2`; `d = 0` in Lean; quantifiers | `(ℓ+1)K`; step `1/2 > 1/4`; bound `1`; `∀ d s ℓ, ∃ C E` | true; Lean weaker than README | R03 |
| 2.3 rational conjugates | Heisenberg, `H = exp(ℝX)`, `τ = exp(nY)` | line through `X + nZ`, height `≥ √n` | false without `|ψ(τ)| ≤ Q` | R02 |
| 2.3 complexity comparison | `exp(aX_i)exp(bX_j)`, `i > j` | coefficient of `x_i y_j` in `P_l` is `c_{ij}^l`; `0` for `i ≤ j` | true (height `≤ M ≤ 2M²`) | none |
| 2.4 normalisations | `g = 0.7 + 0.9n`; supplier's domain | `g₁ = 0.9n`, `g̃ = −0.1n`; `[0,1)` gives `{0.7} = 0.7` | statements match Leng 2.1, 2.2, A.6 | C02, C03 |
| 2.5 factorisation lemmas | Leng A.1, A.2; LSS B.1, B.2 | hypotheses and bounds agree item by item | supported | none |
| 2.6 Leibman squares | Leng A.3, A.4, 4.1; `F^□(g_h(n))` | `F({g_lin(h)}·{g_lin(h)}⁻¹g(n+h)Γ) = F(g(n+h)Γ)` | supported | none |
| 3.1 Leng's theorem | `G = ℝ`, `t = 1`; `t` above the step; `d = 0` | real kernel `0`, `ξ(0) = 0`; `ξ(1) ≠ 0` contradicts additivity; vacuous | true; matches Leng Thm 4, LSS 5.2 | none |
| 3.2 quantitative Leibman | `d = 0`; `ℓ = 0`; circle with `F = e(x)`; Heisenberg | hypothesis false; first coordinate, norm `0`; `δ/(1+2π)`; `N‖aα+bβ‖` | true; matches GT 2.9 and erratum Thm 8.6 | none |
| 4.1 central frequency | `dT = 0`; `dT = 1`; `F = 0` | no nonzero `ξ`; `ξ` injective so `H ∩ T = 1`; average `0 < δ` | matches LSS 5.4, 5.5 | none |
| 4.2 poorly distributed | `ℓ = 1`, short `N`; `ℓ ≥ 2` | first coordinate, norm `≤ N^s/2`; sides `≥ δ min N_i` | matches GT 9.2 and the erratum | none |
| 4.3 factorisation | `G = ℝ`, `N = 1`; `ℓ = 0`; `d = 0` | `G′ = 0`, `γ = ⌊a⌋ + ⌊b⌋n`; `ε = {g₀}`, `γ = [g₀]`; trivial | README and Lean true; matches GT 1.19, 10.2 | none |
| 4.4 Ratner-type | GT Cor. 1.20 | `q ≤ δ^{−C}`, lengths `≥ δ^C N`, rationality `δ^{−C}` | supported | N01 |

- Source locators checked against the text: 71 (Leng 26, GT 27, LSS 17, the erratum 1), all at the stated numbers.
- Library declarations opened at the pins: `Subgroup.lowerCentralSeries` (Mathlib/GroupTheory/Nilpotent/LowerCentralSeries.lean:61), `Height.mulHeight₁` (Mathlib/NumberTheory/Height/Basic.lean:110), `UnitAddTorus.mFourier` (Mathlib/Analysis/Fourier/AddCircleMulti.lean:53), `ConvexBody` (Mathlib/Analysis/Convex/Body.lean:44), `ZLattice.successiveMin` and `ZLattice.exists_linearIndependent_gauge_eq_successiveMin` (TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean:111, 407), `ZLattice.prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume` (TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean:626), `TauCeti.binomialPolynomialBasis` (TauCeti/RingTheory/Polynomial/BinomialBasis.lean:153).
- Cross-roadmap citations resolved at the open heads or on main: NilmanifoldsAndNilsequences (17 names and the cited sections; its prototypes here agree with its definitions token for token, apart from the proof of one field), PolynomialOrbitsAndCubeGroups (5 names, sections 0.4, 2.1–2.3, 3.2, 4.1, 5.1, 5.2), ProbabilisticAndMetricNumberTheory §2.5a (5 names, at the head of its open revision), NilpotentLieHeightsAndFiltrations (1.1–1.3, 2.3, 4.2–4.3), AlmostPeriodicityAndBohrSets 3.1, SuccessiveMinima Layer 2; all found.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: 10 warnings, all `declaration uses sorry`, all on theorems. Elaborated types compared with the README; the lead on a dropped `[TopologicalSpace G]` in `SmoothNormLE` concerns an instance the definition does not use.
- One-tactic probe (`rfl`, `simp`, `simpa`) on `binomPhase_injective`: not closed. No padding found. All four headline theorems (3.1, 3.2, 4.1, 4.3) are stated.
- No change outside the roadmap folder.
- Overlap check: read NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups, GowersInverseTheorem, NilpotentLieHeightsAndFiltrations, GowersUniformityNorms, AlmostPeriodicityAndBohrSets and SuccessiveMinima; nothing shared (Ruzsa covering is now cited from AlmostPeriodicityAndBohrSets 3.1, and each nilsequence neighbour hands the quantitative theory to this roadmap).

Source independence: 71 passages compared with 4 sources, none shared beyond formulas and hypothesis lists; largest share Leng, about 30 of 77 locators; contents compared with Leng (§§2–4, Appendices A–B) and GT (§§3–10): independent (Layer 1 draws on Leng §3 and 3.1 on Leng §4, but Layers 0, 2 and 4 are assembled from all three; the order 3.1 → 3.2 → 4.2 → 4.3 is forced by the `*Needs:*` lines).

Research link: Layers 3–4 state Leng's efficient equidistribution theorem (2023), the Green–Tao quantitative Leibman and factorisation theorems (2012, erratum 2013) and the Leng–Sah–Sawhney central-frequency factorisation (2024), the equidistribution input to their quasipolynomial inverse theorem for the Gowers norms; rests on the README summary and the sources read.

## Not verifiable

- Tao–Vu, *Additive combinatorics* (Lemmas 3.14 and 3.33 as cited by Leng): no legal open copy; checked only through Leng's restatements (Leng lines 638–659).
- The repository named under Provenance (openai/math at `adc7f124`): not opened.

Automatic checks set aside as false positives: four names reported as declared nowhere (the fundamental-domain theorem, the two metric comparison theorems and the coordinate criterion for polynomial maps) are names of NilmanifoldsAndNilsequences' `Suggested.lean`, listed as such in the supplier contracts, and exist at that roadmap's head; the dropped-binder lead on `SmoothNormLE` concerns an instance the definition does not use.

## Source issues

- **Error** in Leng at Lemma 4.2, printed page 23: the source says the conclusions hold for all side lengths; it should assume `min_i N_i ≥ ρ^{−O(1)}` (with sides `(1, N)` and `Q = √2 n₁n₂` the hypothesis is trivial and the conclusion fails); affects a stated result.
- **Misprint** in Leng at Lemma 4.2, printed page 23: the source says `q` multiplies only the term `σ(h) · n` in the first conclusion; it should multiply the whole phase, as in the proof on page 24; affects a stated result.
- **Error** in GT at Lemma 4.5, printed page 22: the source says a polynomial that is `ε`-recurrent on `δN` points of `[N]` has a bounded multiple of smoothness norm `≪ ε δ^{−O(1)}`, for every `N ≥ 1`; it should assume `N ≥ C δ^{−C}`; affects a stated result.
- **Error** in Leng at Lemma A.11, printed page 45: the source says the multiparameter recurrence lemma holds with no lower bound on the `N_i`; it should assume `min_i N_i ≥ C δ^{−C}`; affects a stated result.
- **Error** in GT-E at Proposition 2.3, printed page 5: the source says the multiparameter recurrence lemma holds for all `N_i ≥ 1`; it should assume `min_i N_i ≥ C δ^{−C}` (for `N = 1` take `g = α(n − 1)`, `ε = 0`); affects a stated result.
- **Error** in Leng at Lemma A.5, printed page 42: the source says the coefficient sum is at most `(δ/CL)^{−3d²}`; it should be `L (C/δ)^{3d²}`, as its proof gives; affects a stated result.
- **Misprint** in Leng at Lemma A.5, printed page 42: the source says frequencies are truncated at `(Cδ)^{−2d−1}` with `C ≥ 1`; it should be `(C/δ)^{3d}`, as in the proof; affects a stated result.
- **Misprint** in Leng at Lemma 3.2, printed page 13: the source says `r` for both the number of parameters and the number of vectors `w_i`; it should be two letters (Corollary 3.1 uses `d′`); affects nothing.
- **Error** in GT at Theorem 8.6, printed page 47: the source says the multiparameter theorem holds for all `N_i ≥ 1`; it should exclude small `N_i` or assume equal sides; affects a stated result; corrected in print at the note on page 47 and in GT-E.
- **Misprint** in GT at Definition 8.5, printed pages 46–47: the source says a sum over `P` is compared with the integral; it should be the average over `P`; affects nothing.
- **Misprint** in LSS at Definition 3.13, printed page 15: the source says the height is the supremum of `|ξ(x) − ξ(y)|/d(xΓ, yΓ)` on `T/(Γ ∩ T)`, where real-valued `ξ` is not defined; it should use `e(ξ(·))` or the distance to `ℤ`, as in Leng Definition 2.12; affects nothing.

## For the human reviewers

- Licence: the README's Provenance section says the roadmap was extracted from a Lean development partly derived from openai/math (Apache-2.0, commit `adc7f124`); that repository was not opened, so whether any declaration of `TauCetiRoadmap/NilsequenceEquidistribution/Suggested.lean` is adapted from it was not checked.
- Supply: ProbabilisticAndMetricNumberTheory §2.5a, cited at README lines 187, 224, 237 and 720, exists only in the open revision #3267 of a roadmap on main; the description names that pull request as a dependency.
