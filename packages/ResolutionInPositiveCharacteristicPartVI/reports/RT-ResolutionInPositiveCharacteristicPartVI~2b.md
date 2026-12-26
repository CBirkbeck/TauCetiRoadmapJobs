<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45690#issuecomment-8082256031 -->
Red team round 2 pass b (claude) of 7a8022a

Verdict: accepted

**Source independence:** the README, the Lean file and the six units compared with the comment text of 99 cached files of OAI26lib (longest shared run nine words, all formulas or fixed terms) and about 50 definitions and statements set beside their declarations in 17 of those files; Stacks 10.48.2, 10.48.3, 10.48.6 beside the SchemeAndStackFoundations unit; none shared; largest share OAI26lib, 133 of 137 locators; contents compared with OAI26lib's folders: independent (Layers 2, 5, 7, 8 and 9 each draw on several folders; the order is forced by the needs 4.2 → 3.x, 5.4 → 4.2, 8.4 → 5.4 and 7.x, 10.x → 9.x).

**Research link:** 4.3, 5.4, 8.4, 10.3 and 10.4 are the inputs, in the formal library of OpenAI (2026), of the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in characteristic `p`, the named input for finiteness of Ш over global function fields; this rests on the README's Summary and on OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": it meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), the only source of the headlines. Field: mathematics (valued fields in characteristic `p`). The pull request's author matches no author of the source. Contact with the pins through p-bases, unitriangular groups, bounded series.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and three format notes, none blocking. The five
findings of round 1 are repaired at this head, and the repairs introduce no error: the four new
clauses (6.1(d), 6.2(d), 9.1(c), 9.1(d)) and the new route of 8.2(a) were recomputed and compared
with the source. This round read the whole README (2061 lines), the whole `Suggested.lean` (258
lines, 13 declarations), the six supplier units and the filed text, and, unlike round 1, compared
the statements of Layers 2 to 10 with the files of OAI26lib themselves: all 133 declaration names
the README cites exist in the files it names, and the statements read agree with the README's.

## Round 1 findings at this head

| round 1 finding | state | witness at this head |
|---|---|---|
| pass a F01 and pass b F03: the route of 9.2 used an extension stated only inside 9.3, which needs 9.2; two lemmas of 9.3 stated nowhere | repaired | 9.1 now states "(c) *Extension of coefficient maps*" and "(d) *Tate subrings under perturbations of the identity*" (README lines 1452–1463), each with a route (lines 1480–1499). The route of 9.2(a) reads "Invert the extension `τ^` of `τ` to `B(D)`, an isometric automorphism (9.1(c))" (line 1539); steps 1, 2 and 4 of 9.3 cite 9.1(c) and 9.1(d) (lines 1575–1586). Needs: 9.1 → 6.2; 9.2 → 9.1; 9.3 → 9.1, 9.2: no back edge. |
| pass a F02 and pass b F02: the semilinear projection used by four routes was a target of none | repaired | 6.1(d) "*The semilinear projection along `A`*" (lines 900–904) with a complete route (lines 913–928); 6.2(d) "*The bounded projection*" (lines 973–980) with its route (lines 991–1002). 6.1(b) (line 911), 7.4 step 1 (line 1171), 8.3 step 4 (line 1346) and 9.1(b) (line 1475) cite them. |
| pass b F01: "has the same residues" in the route of 8.2(a) is false for a motion without trivial reduction | repaired (differently from the proposed sentence, and rightly) | The clause is gone; the route now bounds the coefficients of a p-sum in `τ(b)` by peeling off constant terms (lines 1297–1304) and says "This holds for every motion: the residues of the `j(τ(b_i))` need not be those of the `j(C(b_i))`" (line 1304). The reviewer's instance is the third Check of 8.2 (lines 1318–1323). |
| pass a C01, C03, C04, C05; pass b C01, C02, C04; pass a N01, N02; pass b N02, N03 | applied | Tau Ceti `PowerSeries.subst_add_eq_iff_coeff_eq_zero` and `PowerSeries.cartier` named in 7.1 and 7.2 (lines 1058–1059, 1106–1108); `{D : Type*} {M : Type u}` in `exists_algebraic_frame`; 4.2 called "the deep statement through which 5.4 is reached" (lines 149–151); status of 3.1 "T1" (line 436); "commutative" in 2.3 (line 333); `TauCeti.Huber.BanachModule.productSeminorm` beside AdicSpacesPartII §R0.5 (lines 107–110, 770–772); full roadmap names in every "its §"; docstrings on the four fields of `FrameAction`; `Subring.unitClosedBall` placed in `Ultra.lean` (line 1890). |
| pass a C02 and pass b C03: the filed comparison with TropicalAndBerkovichArithmetic §0.17a | applied in the ownership paragraph | lines 1819–1821. The reason given for not putting it in the unit holds: §0.17a on main needs AdicSpacesPartII §R0.18, so a citation from AdicSpacesPartII Layer R0 would point upward. |
| pass b N01: three unit ids also taken by other open work | settled, not raised again | the second to merge renumbers its addition and its citations |

No repair introduced an error. Each new statement was recomputed (table below) and read against
the source: OAI26lib (FormalSeries.lean) for 6.1(d); OAI26lib (Projection.lean) lines 36–66 for
6.2(d); OAI26lib (Extension.lean) for 9.1(c); OAI26lib (Filtration.lean) lines 376–380 for 9.1(d);
OAI26lib (FractionField.lean) lines 295–302 for 8.2(a). 9.1(d) is stated without the hypothesis
`PreservesScales f` that the source carries (line 378); the README's own argument for the
non-integral elements (`f(x) = f(C(d))·f(C(d⁻¹)·x)` with `‖d‖ ≥ ‖x‖`, lines 1497–1499) is correct,
so the stronger statement is true.

## C01 — The Dependencies paragraph of Layer 8 no longer lists the two sections of ResolutionInPositiveCharacteristicPartIV that the new Check of 8.2 uses

The third Check of 8.2 (lines 1318–1323) rests on ResolutionInPositiveCharacteristicPartIV §3.2
(Checks: `(s)` is an orthonormal p-basis of `𝔽_p(s)((t^ℝ))`) and §3.5(d) (the lift with
`τ(s) = C(s) + T`). The Dependencies paragraph, where by the README's own convention that roadmap is
cited section by section, reads "8.2 uses 6.2 and ResolutionInPositiveCharacteristicPartIV §§2.1,
2.2 and 3.1" (lines 1415–1416): §3.2 was removed with the old route and §3.5 was never added. Add
"and, for the Checks, §§3.2 and 3.5". No supplier edge changes: the roadmap is cited in the same
sentence.

## C02 — The route of 10.1 applies 9.1(a) and 9.3 without saying how their scale hypotheses and the distance inequality of 9.1(a) are met

9.1(a) asks that `β` preserve scales and that `dist(β, ι_*) ≤ dist(β∘C, C∘ι)`; 9.3 asks that the
extension of `χ` preserve scales. Steps 2 and 4 of the route of 10.1 (lines 1636–1648) apply both
and name neither hypothesis, so an implementer has to find them. They follow from what the route
already has. For `d` in the perfect field `k`, which has all radii, `τ(d) = C(d)` (step 1), so
`β(C(d)) = β(τ(d)) = χ(d)`, and `χ(d)` is constant because a motion sends an element with
`p^m`-th roots for every `m` to its constant term (ResolutionInPositiveCharacteristicPartIV §7.3,
second Check); the same gives `χ^(C(d)) = C(d)`. And `β = (β∘C)^`, `ι_* = (C∘ι)^` by the uniqueness
of 9.1(c), both fixing `T`, so `dist(β, ι_*) = dist(β∘C, C∘ι)`. The source supplies the scales
the same way, from the ground field (OAI26lib (FrameRatioCriterion.lean) line 405). One sentence in
step 2 saying this closes the route.

## C03 — 9.3 keeps the hypothesis that the extension of `χ` preserves scales, which its route no longer uses

Since 9.1(d) is stated without a scale hypothesis, step 4 of 9.3 (lines 1583–1586) obtains
`χ^(Q) ⊆ Q` from `χ(L) ⊆ Q` alone, and the closing sentence of the route of 9.1(d) says that no
scale hypothesis is needed. The statement of 9.3 (line 1570) still asks for it, as the filed text
(section 13(iii) of board issue 40830) and the source (OAI26lib (Newton.lean) line 420) do. The
statement should stay as filed; a reader is helped by one sentence after the route saying that the
hypothesis is the source's and that the route here does not use it.

## N01 — The reference list names six files that no section cites

The entry [OAI26lib] says "The sections above name, for each statement, the file and the
declarations" and then lists, among the files cited, `Tensor/{Seminorm, Pushout}`,
`NormedSpace/HahnBanach`, `BerkovichSpectrum/Idempotents`, `Frobenius/NormedLift` and
`Unitriangular/CoefficientReduction` (lines 2048–2055); no section names them (their material is
now cited from the suppliers). Either drop them from the list or say that they are the source's
form of the supplier sections.

## N02 — Layer 3 calls `D` "a normed `C`-algebra that is a field"

The opening of Layer 3 (line 388) can be read as a field with a merely submultiplicative algebra
norm; the Lean file (`[NormedField D]`) and the filed text mean a normed field. "A normed field
that is a normed `C`-algebra" removes the doubt.

## N03 — Two sentences describe the consumer differently

The Summary says that ResolutionInPositiveCharacteristicPartVII derives the named input of
ResolutionInPositiveCharacteristicPartIII "from them" (the two named statements, line 10); Downstream
consumers says "from the second" (line 1766). Use one wording.

## Verified sound

Counts: 13 Lean declarations read (9 definitions, 4 theorems) beside their elaborated types and
their README statements; 33 README sections and 6 supplier units read, every line; 133 OAI26lib
declaration locators checked against the 28 files the README names (all found as declarations), and
the 4 Stacks locators of the unit SchemeAndStackFoundations §0.32 (Stacks lines 5403, 5425, 5440,
5457); 80 Checks read (62 of the README, 18 of the units), those carrying a computation recomputed;
43 pinned Mathlib and Tau Ceti names opened at the pins (25 of Tau Ceti, 18 of Mathlib); supplier citations resolved in the table
below.

**Dependency check** (output):

    depcheck: 140 roadmaps, 689 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check** (output):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Declarations of `Suggested.lean`.**

| declaration | section and context | README | compared, with values |
|---|---|---|---|
| `frameNorm` | section Frames; `[NormedCommRing R]`, `{n}` | Conventions; ResolutionInPositiveCharacteristicPartIV §1.2 | `max 1 (⨆ i j, i < j, ‖g_ij‖^(1/(j−i)))`; `n = 0`: empty supremum `0`, value `1`; `g₀₁ = p⁻¹, g₁₂ = 1, g₀₂ = p⁻³` over `ℚ_p`: `max(1, p, 1, p^(3/2)) = p^(3/2)`, as §1.2's Check; the natural subtraction `j − i` stands under `i < j` |
| `pSum` | section PBases; `[Fintype κ] [DecidableEq κ]`, `[CommRing M]` | Conventions | `Σ_(e : κ → Fin p) c_e^p ∏ x_i^(e_i)`; `κ` empty: one exponent, value `c^p` |
| `IsPSpanning` | same; `[Field M]`, `K : Subfield M` | ResolutionInPositiveCharacteristicPartIV Conventions | `κ` empty: every element of `K` a `p`-th power of one of `K` (perfect) |
| `IsPBasisOfDistortionLE` | same; `[NormedField M]` | ResolutionInPositiveCharacteristicPartIV §3.1, read in `K` | members in `K`, nonzero, p-spanning, every term at most `a` times the p-sum; a p-sum equal to `0` forces every `c_e = 0`, so the family is p-independent; `(t)` in `𝔽_p((t))`: `a = 1`; `(1 + t)`: `c_0 = 1, c_1 = −1` gives p-sum `−t`, term norm `1 > a·(1/2)` for `a < 2` |
| `IsOrthonormalPBasis` | same | §3.1 | norms `1` and the previous with `K = ⊤`, `a = 1` |
| `FrameAction` | section Actions; universe `u` for the rings | §5.1 | rank, action, `one_act`, `mul_act`, naturality, triangularity; standard action of `U_2` with `ρ(i) = 1 − i`: `(g·x)_0 − x_0 = g₀₁x_1` depends on rank `0` only |
| `FrameAction.WoundStabilizer` | `{R : Type u} [CommRing R]` | §5.2 | standard `U_2` on a field: holds exactly for `x_1 ≠ 0`; trivial action, `n ≥ 2`: fails by `e₀₁(X)` |
| `FrameAction.WoundReduction` | `[NormedCommRing R] [IsUltrametricDist R] [NormOneClass R]` | §5.2 | `(0, p)` over `ℚ_p`: integral, residue `(0, 0)`, fails; `(0, 1)` holds |
| `HasSeparatedBranches` | Layer 3; `C : Subfield D`, `T : Type u` | 3.1 | `ℚ_p(√p)`, `e₀₁(1/√p)`: ratio norm `p^(1/2)`, holds for `Δ ≤ p^(1/2)`; `Δ ≤ 1`: vacuous, norms being `≥ 1`; same quantifiers as OAI26lib (BranchDistance.lean) lines 194–196 |
| `norm_frame_ratio_le_one` | Layer 4; all binders explicit | 4.2 | `H = M`: ratio `1`; standard `U_2`, `y ∈ H²`, `g = e₀₁(a)`: wound reduction gives `‖y_1‖ = 1`, `‖y_0 + ay_1‖ ≤ 1`, so `f(a) − f′(a) = (f − f′)((y_0 + ay_1)/y_1)` has norm `≤ 1`; hypotheses as OAI26lib (FrameRatios.lean) lines 565–574 |
| `not_strictAnti_of_frame_gap` | Layer 4 | 4.3 | `n ≤ 1`: separation forces `[D : C_i] = 1`; hypotheses as OAI26lib (FrameRatios.lean) lines 589–605, the pair "p-basis and monomial bound `a`" being `IsPBasisOfDistortionLE` |
| `exists_algebraic_frame` | Layer 5; `D : Type*`, `M : Type u` | 5.4(a) | the `U_2` instance: `g′ = e₀₁(−y_0/y_1)` over `H`, `g′/g = e₀₁(−(y_0 + ay_1)/y_1)` integral; hypotheses as OAI26lib (AlgebraicFrames.lean) lines 335–348 |
| `exists_algebraic_frame_of_isAlgClosed` | Layer 5 | 5.4(b) | same instance; OAI26lib (AlgebraicFrames.lean) lines 368–375 |

No definition has `sorry` in its body; no `set_option`, no `lemma`, no `True` placeholder, no
hypothesis containing a conclusion, no admitted `example`; five individual imports. No padding:
every definition occurs in the type of one of the four theorems. Headline theorems: 4.3 and 5.4
stated; 8.4, 10.3 and 10.4 named in the module docstring with the carriers they lack (motions and
coefficientwise reduction, twisted maps on bounded series, defect fields and Cartier data), none of
which is at the pins; I agree that stating 8.4 would need about ten definitions with proof
obligations. The elaborated types supplied with the package were read; no Lean was run here.

**Adversarial pass** (statement; instances; values on each side; result; change).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 | `S = ℤ ⊆ ℚ`, `d = 1`, `g = h = e₀₁(½)e₁₂(½)`; `i = j`; `d = 0` | `g₀₂ = ¼`, `(gh)₀₂ − g₀₂ − h₀₂ = ¼ ∉ ℤ` at distance `2`; diagonal: `1 − 1 − 1 = −1 ∈ S`; empty condition | holds, range sharp | none |
| 1.2 route | `u = 1 + N`, `N` at distance `d ≥ 1` | `u⁻¹ = 1 − N + N² − …`, `N²` at distance `2d ≥ d + 1`, so `(u⁻¹)_ij = −u_ij` at distance `d` | step closes | none |
| unit ProfiniteCohomologyPartII §1.7 | `S = 0`; `S = ½ℤ`, `d = 2`; `S = 2ℤ` | `G_d(0) = {g_ij = 0, 0 < j − i < d} = U^(d−1)` in the indexing of §1.2 on main, kernel `U^d`; `¼ ∉ ½ℤ`; `12 ≡ 8` mod `2ℤ` | holds | none |
| 2.1 Checks | `M(ℤ, |·|_p)`; `ℚ_p ⊗_ℚ ℚ_p` | a point has `x(p) ≤ p⁻¹ < 1`, so it is `|·|_p^s`, `s ≥ 1`, or has kernel `pℤ`; `|a ⊗ 1 − 1 ⊗ a|_π ≤ |a − a_m| → 0` | holds | none |
| 2.2 | `𝔽_(p²) ⊗ 𝔽_(p²)`; slices | pure idempotent: `x² = λx`, `y² = λ⁻¹y`, so `x ⊗ y = λ ⊗ λ⁻¹ = 1 ⊗ 1`; the slice span of `z` has dimension the rank `r` and lies in `S_s` | holds in every characteristic | none |
| 2.3 route | `e` idempotent, `‖l(x) − e‖ < 1` | `l(x^(p^n)) − e = (l(x) − e)^(p^n)`, norm `≤ ‖l(x) − e‖^(p^n) → 0`; `l(z² − z) = 0` and `l` isometric for a norm | closes; `P` need not be complete | none |
| 3.1(a), (b) | a submultiplicative algebra norm on `D = ℚ_p(√p)`, `max(|a|, |b|)`; `Aut(N/M)` | `|a + b√p| ≤ max(|a|, |b|p^(−1/2))`: algebra maps stay contractive; fixed field purely inseparable over `M`, values of `l` separable | holds | N02 |
| 3.3 route | the map `f′` | `f′(e) = Σ f(j t_k) f(j b_k) = Σ f(i t_k) f(j b_k) = f(e)` | closes | none |
| 4.1 | `r = 1`; `n ≤ 1` | `x̄_j = (f(z_j)‾ − ā_j^p)/b̄^p`; every frame is `1 ≠ δ` | consistent with ResolutionInPositiveCharacteristicPartIV §5.5(b) | none |
| 4.2 route | hypotheses of ResolutionInPositiveCharacteristicPartIV §3.5(c) | `‖Y_i − f(x_i)‖ = ‖t‖·‖X_i‖ = ‖t‖·‖x_i‖`, `a²‖t‖ < 1`, target `R{X_σ}` complete; 3.3 with `C = D = M`: tests separable over `H` lie in `H` | closes | none |
| 4.3 route | indices of step 5 | `i < j` gives `C_j ⊆ C_(i+1)`: `f_i` fixes `x ∈ C_j`, `f_j(x) ≠ x`, `f_i = f_j` on `C_k ∋ x` | contradiction as stated | none |
| 5.1 | (a); empty family; `n = 0`; `K = M` | root `s` of `T^(p^n) + Σ G_i(1)T^(r_i) − c`, `u = s^(p^n)` fixed by the recurrence; `u = c` gives `‖y − c‖ ≤ 1`; `G_i(s) = G_i(1) = G_i(0) = 0`; `u = y` | holds | none |
| 5.4 route | hypotheses of 4.2 for `K̄`; (b) | `K̄` closed in `M`, hence complete; limits of `p`-th powers are `p`-th powers (`‖b_n − b_m‖^p = ‖a_n − a_m‖`); the residue field of `D` embeds in that of `K` | closes | none |
| 6.1(a)–(c) | `(0, X + X^p)`; `A·B`, `B·A` for `(0, X + tX^p)`, `(1, X)` | `(c⁻¹)^(q)(c(T)^q) = (c⁻¹(c(T)))^q = T^q`; `c_A^(q_B)(c_B(y_B(y_A))) = c_A^(q_B)(y_A^(q_B)) = T^(q_Aq_B)`; `X + t^pX^p` against `X + tX^p` | holds | none |
| 6.1(d) | coefficient of `T^n` in `π(α_A(f)·h)`; `K[T] = K[c(T), T^q]` | `Σ_(i≤n) P(f_i^q g_(n−i)) = Σ f_i P(g_(n−i))`; `T^(p^i) = c_0^(−p^i)(c(T)^(p^i) − Σ_(j≥1) c_j^(p^i)T^(p^(i+j)))`, descending on `i < e` | holds for every field | none |
| 6.2(d) | `C_0` on `b^p·a`; iterate; perfect `K`, `A = (1, X)` | `C_0(b^p a) = b·C_0(a)`, `‖C_0(a)‖^p ≤ ‖a‖`; `P(b^q a) = b·P(a)`; `‖π(C(a))‖ = ‖a‖^(1/p) > ‖a‖` for `‖a‖ < 1` | holds; the bound is attained | none |
| 6.2(a), (b) | `A·B` integral; `h ∈ T_A` of norm `1` | linear coefficient `c_(A,0)^(q_B)c_(B,0)` and leading coefficient of norm `1`; `α_A(h)` Tate of norm `1` has a coefficient of norm `1` | holds | none |
| 7.1 | `Λ` at `k = 𝔽_p`, `n = 2`, `N = 2`, `d = 0`; additive series over a ring killed by `p` | `J = 2·2·2·1 = 8`; `gcd` of the `binom(m, i)`, `0 < i < m`, is `p` for `m = p^k` and `1` otherwise | agrees with OAI26lib (Decimation.lean) lines 62–69 and the pinned lemma | none |
| 7.2 | `e₀₁(T + T^p)`, `N = 1`, `p = 2` | coefficients at `1, 2`; `m + 1 = 2, 3` not divisible by `4`; `dec_1 = e₀₁(T)`, `H = e₀₁(T)` | holds | none |
| 7.3 Check | `e₀₁(T^p)`, `m = p`, twist `0` | `deg c ≤ 1`, `E₀₁ = (c_0T)^p − bT` additive, not divisible by `T^(p+1)`; twist `1 ≤ J = 4p` | holds | none |
| 8.1 | `y = Σ c^(p^i)X^(p^i)`; `z = y^p/c^p` | `y − cX = y^p`; coefficients `c^(p^(i+1)−p)`, in `(c)` for `i ≥ 1` | holds | none |
| 8.2(a) route | p-sum in `(T, C(b))`; in `τ(b)` | coefficient of `T^(pm+r)` is the p-sum of the `m`-th coefficients; `‖c_e(0)‖^p ≤` constant term norm, remainder `T^p·Σ c′_e^p τ(b)^e` | bounds hold for every motion | none |
| 8.2(b) | `z = C(a)`, `‖a‖ > 1` | `−a + a^(1−p)a^p = 0`, `‖a^(1−p)‖ < 1` | holds | none |
| 9.1(c) | uniqueness; inverse for a motion | `F(f) − φ^(f) = T^n(F(f_n) − φ^(f_n))` for every `n`; `f = τ(b_0) + T·f_1 = …`, `‖f_(n+1)‖ ≤ max(‖f_n‖, ‖b_n‖)` | holds | none |
| 9.1(d) | tube step; non-integral `x`; trivially normed `L` | `f(x^p) = w^p + ε^p`, `‖ε^p‖ ≤ s^((n+1)p) ≤ s^(n+2)`; `f(x) = f(C(d))·f(C(d⁻¹)x)`; every series integral | holds without scales | none |
| 9.3 steps 3–5 | `y + f(x − y)` | within `s·‖x − y‖` of `x`; `γ(P) ⊆ P`, then `γ(τ(x)) = C(x)` | closes | C03 |
| 10.1 route | hypotheses of 9.1(a), 9.3 and of ResolutionInPositiveCharacteristicPartIV §7.3 | `β(C(d)) = χ(d)` constant for `d ∈ k`; `dist(β, ι_*) = dist(β∘C, C∘ι)`; `‖α_A(χ(x)) − C(x^q)‖ = ‖χ(x) − C(x)‖^q` | closes once said | C02 |
| 10.2 route | `(A′, τ, vh)` | `(vh)⁻¹τ(g) = h⁻¹·(v⁻¹τ(g))` over `T_A′`; `red(vh) = e(y_Ā′)` | holds | none |
| 10.3, 10.4 | `(identity, C, h)`; constant motion | `h⁻¹C(g)` polynomial; `deg c_B = 1 ≤ Λ` | hold; one `B` for all `d`, as OAI26lib (FrameRatioCriterion.lean) lines 498–516 | none |
| unit AdicSpacesPartII §R0.23 | step of (a); (b) | `‖v_i − λ(v_i)λ(v_j)⁻¹v_j‖ ≤ max(‖v_i‖, |λ(v_i)|·‖v_j‖/|λ(v_j)|) = ‖v_i‖` by the choice of `j`; `w = Σ c_iw_i`, `|c_i|·‖v‖ ≤ ‖v_i‖` | holds | none |
| unit TropicalAndBerkovichArithmetic §0.33 | `A = B = C = ℤ`; `A = B = C` ultrametric | `|n|_π = 1` for `n ≠ 0` (a nonzero term has `|b|·|c| ≥ 1`); `|z|_π = |z|` | holds; (c) needs the ultrametric points | none |
| unit SchemeAndStackFoundations §0.32 | `ℚ(i) ⊗ ℚ(i)`; `S = K[x]` | `(i ⊗ i)² = 1 ⊗ 1`, `e² = (2 − 2 i ⊗ i)/4 = e`; idempotents of `T[x]` are those of `T`, `S_s = K` | holds | none |
| unit DefectOfValuedFields §4.2 | `ℚ ⊆ ℚ_p`; Krasner step | `p² < 1 + p² < (p + 1)²`; `[K̄(β) : K̄] ≤ deg g = [K̄(x) : K̄]` | holds; converse of the fourth bullet of §4.1 on main | none |
| unit DerivedDeRhamCohomology §0.27 | kernel killed by Frobenius; tower; `K × K → K` | `(ĉ + j)^p = ĉ^p`; `j ∈ J^(p^k)` gives `j^p ∈ J^(p^(k+1))`; no lift with second component killing `t` | holds | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII Layer 1 (its added section, §1.7) | unit; Layer 1 on main ends at 1.6 | yes | product clause; §§1.2 and 1.3 on main read for the indexing |
| 2.1 | TropicalAndBerkovichArithmetic §§0.1, 0.12, 0.13, 0.14 and 0.15 | main | yes | §0.14 asks a complete ring, the route passes to the separated completion of §0.12 |
| 2.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes | nontrivially valued there; the route treats the trivial case apart |
| 2.2 | SchemeAndStackFoundations Layer 0 (its added section, §0.32) | unit; Layer 0 on main ends at 0.31 | yes | (b) |
| 2.3 | AdicSpacesPartII §R0.5 | main | yes | the formula `inf max` over presentations is there; the wider base is the Tau Ceti definition named beside it |
| 2.3 | AdicSpacesPartII Layer R0 (its added section, §R0.23) | unit; Layer R0 on main ends at R0.22 | yes | (d) |
| 2.3 | PadicFunctionalAnalysis §§2.2 and 2.4 | main | headings read | the pinned `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` opened: `[NormedField K] [CompleteSpace K]` |
| 3.2 | TropicalAndBerkovichArithmetic §§0.7, 0.8, 0.9, 0.11, 0.15, 0.15a and 0.16 | main | yes | §0.9 by its heading; the others opened |
| 3.2 | TropicalAndBerkovichArithmetic Layer 0 (its added section, §0.33) | unit; Layer 0 on main ends at 0.32 | yes | (c), `M(C)` a point by §0.11 |
| 3.2 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes | |
| 3.2 | RestrictedPowerSeries §§0.1, 0.2 and 1.1 | main | yes | several variables, coefficient maps, Gauss norm; opening paragraphs read |
| 3.3 | TropicalAndBerkovichArithmetic §0.25 | main | yes | separated complete ring with `‖1‖ ≤ 1`, value-one convention |
| 3.3 | TropicalAndBerkovichArithmetic Layer 0 (§0.33) | unit | yes | (b) |
| 4.1 | MetricUltraproductsOfNormedRings §§1.5, 2.4, 2.5, 3.1, 3.4 and 5.5 | head of its open pull request | headings found | bodies not reopened this round |
| 4.1 | RestrictedPowerSeries §§0.1 and 1.1 | main | yes | |
| 4.2, 4.3 | TropicalAndBerkovichArithmetic Layer 0 (§0.33) | unit | yes | (a) |
| 4.2, 4.3 | DerivedDeRhamCohomology Layer 0 (its added section, §0.27) | unit; Layer 0 on main ends at 0.26 | yes | (a), power series |
| 5.1 | PadicFunctionalAnalysis §1.3 | main | heading read | the two pinned declarations opened |
| 5.3 | AdicSpacesPartII §R0.5 and Layer R0 (§R0.23) | main; unit | yes | (a), (b) |
| 5.4 | DefectOfValuedFields §4.1 | main | yes | fourth bullet, Krasner, continuity of roots |
| 5.4 | DefectOfValuedFields Layer 4 (its added section, §4.2) | unit; Layer 4 on main has 4.1 only | yes | |
| 5.4 | DerivedDeRhamCohomology Layer 0 (§0.27) | unit | yes | (c) |
| 5.4 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes | |
| 6.1 | AdditivePolynomialsAndWoundUnipotentGroups §§1.1 and 1.5 | main | headings read | |
| 7.1, 7.3 | DerivedDeRhamCohomology §0.23 | main | yes | p-bases, finite or not |
| 9.2 | DerivedDeRhamCohomology Layer 0 (§0.27) | unit | yes | (a) |
| Dependencies of Layers 1–10 | ResolutionInPositiveCharacteristicPartIV §§1.1–1.3, 2.1, 2.2, 3.1, 3.2, 3.4, 3.5, 5.1, 5.2, 5.4, 5.5, 5.6, 7.1, 7.3, 8.1, 8.3 | accepted design on the board | yes | §§1.1–1.3, 2.1, 2.2, 3.1, 3.2, 3.5, 5.1, 5.2, 5.4–5.6, 7.1, 7.3 and 8.3 read; C01 |
| TropicalAndBerkovichArithmetic 0.33 | AdicSpacesPartII §R0.5 | main | yes | needs line of the added unit; the formula only |
| DefectOfValuedFields 4.2 | LocalFieldsRamificationPartII §4.1 | main | yes | needs line of the added unit; continuity of roots, as §4.1 of DefectOfValuedFields uses it |

Other points checked. The six unit ids (1.7, R0.23, 0.33, 0.32, 4.2, 0.27) are the next free ones of
their layers on main, and each unit has the form of the last unit of its layer (a heading, the
statement, a needs line, Checks; no record line, no gap). ResolutionInPositiveCharacteristicPartIV
and MetricUltraproductsOfNormedRings precede this roadmap in the merge order; the other suppliers
are on main; DivisorClassesOnSurfacesOverFiniteFields and
ResolutionInPositiveCharacteristicPartVII are named as end goal and consumer only, and every part
the ownership paragraph names is a package on the board or an open pull request. Ownership: main
and the open heads were searched for additive substitutions, separated branches, polynomial
translation ratios, Tate subrings at `p`, separably closed subfields of henselian fields and
idempotents of tensor products; no second owner. The other open additions under the ids R0.23, 0.32
and 0.27 are different statements (for instance "p-bases of local rings and regularity over a
perfect field" in DerivedDeRhamCohomology), so the overlap is of ids only: the second to merge
renumbers its addition and its citations. No process words, pull-request numbers or machine paths
in the README, the Lean file or the units.

Filed text: 16 sections compared, with their statuses and the five filed additions; departures: none.

## Not verifiable

- The proofs behind the T2 routes (3.2, 4.1, 5.1(b), 5.2, 7.3, 7.4, 8.3, 9.1(a), 9.2, 10.1): their
  statements were compared with the source and their boundary cases computed; the proofs of the
  formal library were not followed line by line, and no Lean was run.
- The bodies of PadicFunctionalAnalysis §§1.3, 2.2, 2.4,
  AdditivePolynomialsAndWoundUnipotentGroups §§1.1, 1.5, 1.6 and of the six sections of
  MetricUltraproductsOfNormedRings: found under their ids, not reread.
- ResolutionInPositiveCharacteristicPartIV exists on the board as an accepted design only; its
  section ids may move when its package is written.

## Source issues

- none

Source independence: the README, the Lean file and the six units compared with the comment text of 99 cached files of OAI26lib (longest shared run nine words, all formulas or fixed terms) and about 50 definitions and statements set beside their declarations in 17 of those files; Stacks 10.48.2, 10.48.3, 10.48.6 beside the SchemeAndStackFoundations unit; none shared; largest share OAI26lib, 133 of 137 locators; contents compared with OAI26lib's folders: independent (Layers 2, 5, 7, 8 and 9 each draw on several folders; the order is forced by the needs 4.2 → 3.x, 5.4 → 4.2, 8.4 → 5.4 and 7.x, 10.x → 9.x).

Research link: 4.3, 5.4, 8.4, 10.3 and 10.4 are the inputs, in the formal library of OpenAI (2026), of the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in characteristic `p`, the named input for finiteness of Ш over global function fields; this rests on the README's Summary and on OAI26lib.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": it meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), the only source of the headlines. Field: mathematics (valued fields in characteristic `p`). The pull request's author matches no author of the source. Contact with the pins through p-bases, unitriangular groups, bounded series.

## For the human reviewers

- Licence: the four theorem names of `Suggested.lean`, the structure `FrameAction` with its six field names, and several binder names (`hy`, `hb`, `hbC`, `hz`, `hΔ`) agree with openai/math, `lean/OAI/AlgebraicGeometry/Resolution/Arcs/{FrameAction, FrameRatios, AlgebraicFrames}.lean`; the manifest records Apache-2.0.
- Licence: `sources.toml` records OAI26lib with the class "author-page" for a file of a GitHub repository, by a recorded human resolution; the repository's licence file has an unfilled copyright placeholder (filed text, board issue 40830).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7a8022a35129e01479f4e3a60c1a2e41062e21e1", "job": "RT-ResolutionInPositiveCharacteristicPartVI~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
