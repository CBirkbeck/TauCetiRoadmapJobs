<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26655#issuecomment-7482399288 -->
Review (claude) of 9bb12e3

Verdict: accepted

**Source independence:** 12 passages compared with 8 sources (Brown–Kuan, Proposition 1 and the proof of Theorem 6; Seidenberg 1966, §3 corollaries and §5; Martinet, §1.1 and Proposition 1; Druel, Definition 3.1 and §3.1; Cascini–Spicer 2021, §§2.1 and 2.4; McQuillan, §I.1; Saito, (1.5) and (1.8); Cano, §1.1), none shared beyond formulas and phrases the mathematics forces (the longest common run is eight words, on the zero locus of a twisted form in 8.3 beside Druel §3.1; the characteristic-`p` Check of 2.2 shares Seidenberg's two formulas and no sentence); largest share druel2021, about 15 of about 120 locators; contents compared with druel2021: independent.

**Research link:** Layers 7–11 state the definitions and first properties used in the minimal model programme for foliations (McQuillan 2008; Araujo–Druel 2013; Druel 2021; Cascini–Spicer 2021 and 2025); Layers 1–3 are Brown–Kuan 1972 and Seidenberg 1966; Layers 4–5 are Martinet 1981 after Brjuno. Rests on the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Both findings of the second round are repaired, and the repaired passages hold on every instance I computed; the pattern of the second finding (an Examples sentence or Check without its characteristic) no longer occurs anywhere in the text. I reread all twelve layers, recomputed every Check and Examples sentence, and opened the sources of the fifteen sampled targets at their locators: no stated result is false, unsupported or unowned. The design is accepted with one small correction (the ownership sentence on saturation overlooks a special case on main) and three format notes, none blocking.

## Repair of the second round, finding by finding

- **F01 (the canonical divisor on a scheme that is only locally of finite type): repaired.** 7.5 now reads "Let `X` moreover be of finite type over `k` (equivalently quasi-compact), so that `X` is Noetherian" before the definition, and proves finiteness by "on a nonempty open `U` the coherent sheaf `∧^r F` (6.1) modulo torsion is free on `θ`, so `ord_D(θ) = 0` for every `D` meeting `U`, and the closed complement of `U` in the Noetherian `X` contains only finitely many prime divisors". The Conventions item reads "on a normal integral `X` of finite type over `k`", and the plan's entry for 7.5 carries "`X` of finite type over `k` (quasi-compact) for `K_F`, Gorenstein and `ℚ`-Gorenstein". The discrete-valuation-ring statement keeps "locally of finite type", correctly: it uses no sum. I recomputed the new Check: for the cone on `(1, n)`, `(1, n + 1)` the dual basis is `(n + 1, −1)`, `(−n, 1)`, so `u = x^{n+1}y⁻¹`, `v = x⁻ⁿy`, `uv = x`, `uⁿv^{n+1} = y`, and the Jacobian determinant is `(n + 1)uⁿv^{n+1} − n·uⁿv^{n+1} = uⁿv^{n+1}`; hence `ord_{V(u)}(∂_x ∧ ∂_y) = −n`, nonzero for every `n ≠ 0`. Every later use of `K_F` (9.5, 9.6, 10.4, Layer 11) already assumes finite type.
- **F02 (four Examples sentences without a characteristic): repaired.** Layer 0: "in characteristic zero, on `k(t)` the derivation `d/dt` is `3t²·∂/∂y` … (in characteristic `3`, `d(t³) = 0` and there is no `∂/∂y`)". Layer 2: "In characteristic zero, for the cusp `k[t², t³]`, every derivation extends to `k[t]` … In characteristic `2` the derivation of `k(t)` with `D(t) = t⁻²` preserves `k[t², t³]` (`D(t²) = 0`, `D(t³) = 1`) but neither `k[t]` nor the maximal ideal". Layer 9: "when char `k ≠ 2`, `(x − y)` is not (`∂(x − y) = x + y`; in characteristic `2`, `x + y = x − y`)". Layer 10: "In characteristic zero, along the cusp, `T(−log D)` is free on the Euler field and the Hamiltonian field … in characteristic `2`, `T(−log D)` is free on `h∂_x` and `∂_y`". Values recomputed: `D(t^m) = m·t^{m−3}` in characteristic 2 (zero for even `m`, in the ring for odd `m ≥ 3`); `∂(y² + x³) = a·x²` in characteristic 2, and `x²` is prime to `h`, so the logarithmic fields are those with `a ∈ (h)`; `det(E, H) = 6x³ − 6y² = −6h`. The repair also added "char `k = 0`" to the Check of 3.2 (`y^p ∈ ker (1 + x)∂_y` in characteristic `p`), which is right.
- **N01–N02: applied.** The Dependencies of Layers 1, 4 and 8 now agree with the `*Needs:*` lines of their targets (I compared them with the plan's prerequisites). In 6.2 the composite is now `G^{∨∨} → E^{∨∨} = E → E/G`; tested on `G = m·(1, 0) ⊂ O²` on `𝔸²` (not saturated): `G^{∨∨} = O·(1, 0)` and the image of `(1, 0)` in `E/G` is a nonzero torsion class, so the argument does use that `E/G` is torsion free. **N03** concerns the text of the eventual pull request; it is repeated as N02 below.

**Pattern search.** I looked for the two repaired patterns in the whole text. Finite sums over prime divisors: only 7.5 and Layer 11, both now of finite type. Characteristic: every Check and Examples sentence was evaluated in characteristics 0, 2, 3 and `p` where its section allows them (table below); none fails.

## C01 — The ownership sentence on saturation says no roadmap on main defines it, and one does, in a special case.

Scope and ownership says that the saturation of subsheaves (Layer 6) is something "which no roadmap on main or in open work defines". VectorBundlesAndIsocrystals, on main, has a subsection "Saturation and torsion degree on the geometric curve": for a coherent subsheaf `F` of a bundle `V` on its regular one-dimensional curve it defines `F^sat` as the inverse image of the torsion of `V/F` and proves that it is the smallest saturated subsheaf containing `F`. That is 6.1 on one scheme with `E` locally free, so an implementer of Layer 6 who relies on the sentence will build beside an existing instance without knowing it. The two definitions agree (a section maps to torsion in `E/F` exactly when its germ at `η` lies in `F_η`; on `𝔸¹` with `F = O·(x, 0) ⊂ O²` both give `O·(1, 0)`), and the general notion on an integral scheme with a quasi-coherent torsion-free `E` has no other owner, so Layer 6 stays where it is.

The smallest change: replace the clause by one that names the instance, for example "VectorBundlesAndIsocrystals defines the saturation of a coherent subsheaf of a bundle on its curve, the case of 6.1 with `X` that curve and `E` locally free; no roadmap defines it on a general integral scheme". A Check in 6.1 that `F^sat` is the inverse image of the torsion of `E/F` would record the agreement.

## N01 — In the route of 3.1 the expansion is written as if it were a Taylor series.

"iterate `y = τ_x(y) + τ_x(δ_1 y)x + ⋯`" has its two displayed terms right, but the continuation is not `τ_x(δ_i y)xⁱ` unless `δ` is iterative: on `k⟦x, y⟧` with `τ_δ(x) = x + t`, `τ_δ(y) = y + t²` one finds `τ_x(a) = a(0, y + x²)`, `O_1 = k⟦y + x²⟧` and `y = (y + x²) − x²`, so the coefficient of `x²` is `−1`, while `τ_x(δ_2 y) = 1` (Brown–Kuan's own third coefficient is `δ_1²(y) − δ_2(y)`, which is `−1` here). Wording such as "write `y − τ_x(y) = x·y_1` and repeat with `y_1`" would say what is iterated.

## N02 — Three suppliers are roadmaps still in open pull requests.

JetSchemesAndArcSpaces (§0.2), FormalLagrangeInversion (§§3.1–3.2) and LogCalabiYauPairs (§1.2) are neither on main nor in the merge order; all three citations resolve at their heads today. The merge-order paragraph of the pull request for this roadmap should name all three (the dependency check names only the first). The phrase "or in open work" in Scope and ownership is a process word and goes with the clause of C01.

## N03 — The last item of 10.1 asks for characteristic zero where generic smoothness of the components suffices.

The determinant of `n` logarithmic fields lies in `(h)` as soon as each `h_i` is part of a system of coordinates at the generic point of `D_i`, the hypothesis the fourth item already uses (it fails without it: on `𝔸¹` over `𝔽_p(s)` with `h = x^p − s`, `d/dx` is logarithmic and its determinant is `1`). The author may prefer to state the item under that hypothesis; as written it is true.

## Verified sound

**Dependency check** (the design README against the merge order and main):

```
candidate: AlgebraicFoliations is not in the merge order yet; checked as if placed after GlNLinkHomologyFunctoriality (the intake inserts it when its design is accepted)
note: supplier JetSchemesAndArcSpaces of AlgebraicFoliations is not in the merge order; it must be inserted before AlgebraicFoliations
depcheck: 51 roadmaps, 256 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The plan declares no gaps. No maintainer notes were left for this roadmap.

**Elaboration.** Not available: this lane does not elaborate, and a design has no `Suggested.lean`; the one-tactic probe and the `#check` comparison do not apply at this stage. The headline theorems are the four of the Summary (1.4; 2.1 with 2.2; 4.4 with 5.2; 7.3 with 8.1–8.2); whether each is statable at the pins is for the package stage.

**Sampled source locators** (text opened at each this round):

- 0.3: Cano–Roche–Spivakovsky 2014, §0: `Der_k K` is an `n`-dimensional `K`-space, a foliation by lines is a line in it, and `L ∩ Der_k O_{M,P}` is free of rank one at a regular point (canoRocheSpivakovsky2014 lines 69–78). Correct.
- 1.2: Brown–Kuan, Proposition 1: the kernel of `O → O_p` is differential under a higher derivation, by induction on the component (brownKuan1972 lines 146–159); Lemma 1 and Theorem 1 (lines 105–125). Correct; the README's saturation statement is the same induction for any multiplicative set, as it says.
- 1.3, 4.2: no literature locator; the arguments are complete in the text and recomputed (table).
- 2.2: Seidenberg 1966, §3, the corollaries on the conductor and on differentiably simple domains with nonzero conductor (seidenberg1966 lines 107–131); §4, the rank-two valuation ring (lines 221–227); §5, the curve `Y^p − X^p − X^{p+1}` and the Hasse–Schmidt form (lines 233–261). Correct.
- 4.3: Martinet 1981, §1.1: the Jordan parts of the derivation induced on `k`-jets are commuting derivations (martinet1981 lines 37–44). Correct.
- 5.1: Martinet 1981, §1.2, Proposition 1, with the eigenfunction construction by induction on the order (lines 63–69). Correct. (The README cites "Proposition 1"; the plan adds "§1.2".)
- 7.2: Druel 2021, Definition 3.1 (druel2021 lines 340–344, over a field `k`); Cascini–Spicer 2021, §2.1 (cascSpicer2021 lines 281–284); McQuillan 2008, §I.1 (mcquillan2008 lines 479–482). Correct.
- 7.5: McQuillan 2008, §I.1: the maximal free submodule of `Der_k(R)` with the given generic fibre (lines 538–541) and Definition I.1.1 (lines 488–490); Druel 2021, §2.5 (`det`, line 212) and Definition 3.1 (`O_X(−K_G) ≅ det G`, line 344); Araujo–Druel 2013, Definition 2.2 (araujoDruel2013 lines 159–160). Correct.
- 8.2: Cascini–Spicer 2021, §2.1: `N_F = (T_X/F)^{**}` and the conormal sheaf its dual (lines 297–298). Correct.
- 8.3: Druel 2021, §3.1 (lines 363–373): the twisted `q`-form, zeros of codimension at least two, local decomposability, integrability, the kernel of contraction as inverse. Correct; the isomorphism classes are the README's own precision.
- 10.2: Saito 1980, (1.6) (saito1980 lines 130–135), (1.7) (lines 182–183), (1.8) (lines 188–202); (1.3) and (1.5) for 10.1 (lines 97–129). Correct, as far as the recognised text shows (see Not verifiable).
- 10.3, 10.4: Cano 2004, §1.1, printed p. 918: the local basis `dx_i/x_i`, `dx_i` of the logarithmic 1-forms, the saturation bijection `F(X, D′) ↔ F(X, D)`, and on p. 919 the basis of the tangent fields and the perfect pairing (cano2004 lines 519–599). Correct.
- 11.1: Cascini–Spicer 2021, Definition 2.1 (real coefficients, negative ones allowed) and the identity `K_F̃ + π_*⁻¹Δ = π^*(K_F + Δ) + Σ a(E, F, Δ)E` over exceptional divisors (lines 334–347); Definition 2.2 and Lemma 2.6 for 11.2 and 11.3 (lines 350–364, 406–409); Druel 2021, Definition 4.1 and Lemma 4.2 (lines 499–514); McQuillan 2008, §I.1, the extension by zero (lines 510–511), and the `ε`-weighted boundary before Definition I.1.5 (lines 589–604). Correct.

**Adversarial table** (sampled targets, headline theorems, repaired passages, and the targets of the remarks).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.3 dual basis; Layer 0 Examples (repaired) | `k(t)`, `x = t²`, `y = t³`; `y = t³` in char 0, 2, 3 | `2y dy = 3x² dx`, `∂/∂x(y) = 3t⁴/2t³ = 3t/2`; `d/dt(t³) = 3t²`: nonzero in char 0 and 2, `0` in char 3 | holds as stated | none |
| 1.1 twist, inverse | composite; `𝔽_p[x]` Taylor | coefficient of `t^n`: `Σ_{i+j=n} δ_iδ′_j`; `Σ_{i=0}^n δ_iδ⁻¹_{n−i} = 0`; `(x + t)^p = x^p + t^p` | holds | none |
| 1.2 colon, saturation, radical | induction step; `(x^p) ⊂ 𝔽_p[x]`; `x²d/dx` | `s·δ_n(a) = δ_n(sa) − Σ_{j<n} δ_{n−j}(s)δ_j(a)`, so `s^{n+1}δ_n(a) ∈ J`; `τ(a)ⁿ ∈ P⟦t⟧` and `(A/P)⟦t⟧` a domain; `D(x³) = 3x⁴` | holds in every characteristic | none |
| 1.3 primary ideals of `A⟦t⟧` | `(4) ⊂ ℤ`; `Nᵐ = 0` | `f = f′ + t^r u`: `2 + t`, `r = 1`, `u = 1`; products of `m` series over `N` vanish | holds | none |
| 1.4 stable decomposition (headline) | `I = (x², xy)`, `D = x∂_x + (x + y)∂_y`; `(x^p)`, `d/dx` | `D(x²) = 2x²`, `D(xy) = 2xy + x²`, `D(y²) = 2xy + 2y²`, `D(y) = x + y ∉ (x², y)`; `Q_i ⊆ q_i` because `q_i` is `A∖P_i`-saturated | holds | none |
| 2.1 Seidenberg (headline) | lowest coefficient | `d·E(d)·(E(α) − α)^p` has `d²(Dα)^p` at `t^p`; `d·α^{p−i} ∈ A`, `E(dα^i) ∈ A⟦t⟧` | holds | none |
| 2.2 conductor, corollaries; Layer 2 Examples (repaired) | cusp in char 0, 2; `y^p = x^p + x^{p+1}` | `(Dc)a = D(ca) − cD(a)`; char 0: `D(t²) = 2t²`, conductor `t²k[t]`; char 2: `D(t²) = 0`, `D(t³) = 1`; `(y/x)^p = 1 + x`, `D(y/x) = 1/x`; Eisenstein at `1 + x` | holds | none |
| 2.3 higher derivations | step `i` | lowest term of `(τ(α) − α − … − δ_{i−1}(α)t^{i−1})^p` is `(δ_iα)^p t^{ip}`, times `d′²` | holds | none |
| 3.1 splitting (headline) | idempotence; zero-divisor; `τ_δ(x) = x + t`, `τ_δ(y) = y + t²` | `τ_δ(τ_x a)` at `t = −x` leaves only `i = 0`: `τ_x² = τ_x`; `xδ_n(z) + δ_{n−1}(z) = 0`; `O_1 = k⟦y + x²⟧`, `y = (y + x²) − x²` | holds; route wording | N01 |
| 3.2 Check (repaired) | `(1 + x)∂_y`, char 0 and `p` | `D(Σ a_i yⁱ) = (1 + x)Σ i·a_i y^{i−1}`; `D(y^p) = 0` | holds with char 0 | none |
| 4.2 linear part | `y∂_x`; `x∂_x + (2y + x²)∂_y` | `x̄ ↦ ȳ`, `ȳ ↦ 0`: matrix `[[0,0],[1,0]]`, Jacobian `[[0,1],[0,0]]`, transposes; `diag(1, 2)` | holds | none |
| 4.3 Jordan parts are derivations | `x·d/dx`, `(x + x²)d/dx` on `k[x]/(x³)`; char 2 | `D²(x²) = 4x²` vs `2x·D²(x) = 2x²`; `D(x) = x + x²`, `D(x²) = 2x²`, eigenvalues `0, 1, 2`, distinct iff char ≠ 2 | holds | none |
| 4.4 formal Jordan (headline); Layer 4 Examples | `(x + y)∂_x + y∂_y`; `x∂_x + (2y + x²)∂_y`; `x∂_x + (3y + x²)∂_y` in char 0, 2, 3, 5, 7 | `[D_S, x²∂_y] = (2 − 2)x²∂_y`; `D(y + x²) = 3(y + x²)`; degree-two values `2, 4, 6` against `1, 3`: char 3 `4 = 1`, `6 = 3`; char 5 `6 = 1`; none in 2, 7 | holds | none |
| 5.1 diagonalisation | `x∂_x + (3y + x²)∂_y`; `−y∂_x + x∂_y` over `ℝ` | `y_2 = y + x²`, `D = y_1∂_{y_1} + 3y_2∂_{y_2}`; eigenvalues `±i` | holds; eigenvalue hypothesis used | none |
| 5.2 Poincaré–Dulac (headline) | `λ = (1, 2)`, `(1, −1)`, `(1, 1)` | `a + 2b = 1`: `(1,0)`; `= 2`: `(2,0)`, `(0,1)`; `a − b = ±1`: `(xy)^m x∂_x`, `(xy)^m y∂_y`; char `p`: `p + 1 = 1` | holds | none |
| 6.1, 6.2 saturation, reflexivity (repaired) | `O·(x, 0) ⊂ O²` on `𝔸¹`; `O·(x, y)`, `m·(1, 0)` on `𝔸²` | `F^sat = O·(1, 0)`; `O²/O(x, y) ≅ (x, y)` by `(a, b) ↦ ay − bx`; `G^{∨∨} = O·(1, 0) ⊄ G` | holds | C01 (ownership sentence only) |
| 7.2 foliations | `∂_x, ∂_y + x∂_z`; rank one | bracket `∂_z ∉ F_η`; `[aD, bD] = (aD(b) − bD(a))D` | holds in every characteristic | none |
| 7.3 birational form (headline) | `K·(x∂_x + y∂_y)` | `[aD, bE] = ab[D, E] + aD(b)E − bE(a)D`; `O·(x∂_x + y∂_y)` | holds | none |
| 7.5 canonical divisor (repaired) | `ℙ¹`; toric surface; `F = 0`; DVR of the toric surface | `∂_x = −u²∂_u`, `K_F = −2[∞]`; `ord_{D_n}θ = −n`; `r = 0`, `θ = 1`, `div = 0`; `F_R = R∂_u ⊕ R∂_v` | holds with finite type | none |
| 8.1 integrability (headline) | `x dy`; `dz − y dx` | `dω(∂_x, ∂_y) = 1`; `ω ∧ dω = dz ∧ dx ∧ dy`, `[∂_y, ∂_x + y∂_z] = ∂_z` | holds | none |
| 8.2 conormal description | `O·∂_x` on `𝔸²` | `(F_η)^⊥ = K·dy`, `(T/F)^∨ = O·dy` | holds | none |
| 8.3 twisted forms | radial foliation; `x(y dx − x dy)`; `q = n` | kernel of `y dx − x dy` is `O·(x∂_x + y∂_y)`, zero locus the origin; second form vanishes on `x = 0`; `F = 0`: `L = O(−K_X)`, `ω` the unit section | holds | none |
| 8.4 pullback | `(x, y) ↦ x`, `F = 0`; `t ↦ t^p` | conormal `K·dx`, `φ⁻¹F = O·∂_y`; `d(t^p) = 0` | holds in char 0 | none |
| 9.1 third item | `π, y_2, …, y_n` at a DVR; cusp; `x^p − s` | `n` generators of a module of rank `n` over a DVR: free; `∂/∂π(π) = 1`; `t·g·(t²f)′ = t²(2gf + tgf′)`; `d/dx(x^p − s) = 0` | holds | none |
| 9.3 Fitting ideals | cusp in char 0, 2, 3 | char 0: `Fitt_1 = (2y, 3x²)`, `∂(x²) = 4x²`, `∂(y) = 3y`; char 2: `Fitt_1 = (x²)`, derivations `b∂_y`, `∂(x²) = 0`; char 3: `Fitt_1 = (y)`, derivations `a∂_x`, `∂(y) = 0` | stable in every characteristic | none |
| 9.5 (c), (d) | closed point, `κ(x)/k` separable; `x²∂_x + y∂_y` | induced derivation of `κ(x)` is `0`; `∂f ∈ (∂(A)) ⊆ √(∂(A))`; `Sing F = V(x², y)` | holds | none |
| 9.6; Layer 9 Examples (repaired) | ratios `1`, `−1`, `0`, `2/3`; `(x − y)` | scaling by a unit `u` multiplies the linear part by `u(x)`; `x + y ∈ (x − y)` iff `2y ∈ (x − y)` iff char 2 | holds | none |
| 10.1 | `V(xy)`; `𝔽_p(s)`, `x^p − s` | `xy·d(dx/y) = (x/y)dx ∧ dy`; `∂(h) ≡ ∂(h_i)Π_{j≠i}h_j mod h_i`; `d/dx` logarithmic with determinant `1` | holds | N03 |
| 10.2 Saito's criterion; Layer 10 Examples (repaired) | cusp in char 0, 2 | `E(h) = 6h`, `H(h) = 0`, `det = −6h`; char 2: `∂(h) = a·x²`, basis `h∂_x, ∂_y` | holds | none |
| 10.3 | `V(xy) ⊂ 𝔸³` | `x∂_x, y∂_y, ∂_z`, determinant `xy` | holds | none |
| 10.4 | `O∂_x`, `V(xy)` | `f·∂_x(xy) = fy ∈ (xy)` iff `x ∣ f`; `ε(V(x)) = 1`, `ε(V(y)) = 0` | holds | none |
| 11.1 discrepancies | blow-up of `0 ∈ 𝔸²`: `T_X`, radial, saddle; `Δ = ½V(x)`, `p = id` | `∂_x ∧ ∂_y = x⁻¹∂_x ∧ ∂_t`, `a = 1`; lift `x∂_x`, `a = −1`, `ε = 1`; `∂(y/x) = −2t`, lift `x∂_x − 2t∂_t`, `a = 0`, `ε = 0`; `−½` | holds | none |
| 11.2, 11.3 | radial, `Γ = E`; `T_X` | `K_G̃ − q^*(K_G + Γ) = K_G̃ − q^*p^*(K_F + Δ)`; `−coeff_E Γ = −1`; `ε ≡ 1` | holds | none |

**Supplier citations resolved this round** (each opened where it is cited). On main: NashBlowups §§4.2, 4.3, 4.4; DiophantineApproximationAndTranscendence §5.4 (the differentials of a transcendence basis) and §5.6 (`lieDerivativeOneForm_eq_cartan`, `lieDerivativeOneForm_evaluate`); SchemeAndStackFoundations §§0.6 (the four names of the contract are there), 0.30, 3.4, 4.17; PurityForFlatCohomology §7.4; DynamicalDegreesOfRationalMaps §1.1; AlgebraicModuliForArithmeticGeometry §9.10 (SNC relative to `k`, `logDeRhamComplex`); AlgebraicModuliForArithmeticGeometryPartII §0.7; CrystallineCohomology §CR.5.1; K3Surfaces §0.2; PCurvature §§0.2, 0.3; FormalLaurentPuiseux §§1.4, 1.6; MultiplierIdealsOfPairsAndPointSeparation §9.10a (under RiemannHypothesisForDirichletLFunctions; a normal integral variety over a field of characteristic zero, the coefficient of `E` in `K_Y − f^*(K_X + Δ)`, and `−coeff_E Δ` on non-exceptional `E`, as 11.1 uses them). At open heads: JetSchemesAndArcSpaces §0.2, FormalLagrangeInversion §§3.1–3.2 (`existsUnique_subst_inverse_iff`), LogCalabiYauPairs §1.2. All found; none is on the list never to be cited as a supplier. No id this roadmap cites is dropped by an open pull request.

**Library declarations opened at the pins.** Tau Ceti: `TauCeti.stableDerivations`, `TauCeti.derivationEquivDerivationLieAlgebra` (`TauCeti/Algebra/Lie/Derivation/Basic.lean`); `TauCeti.mem_stableDerivations_mul`, `TauCeti.mem_stableDerivations_pow` (`TauCeti/Algebra/Lie/Derivation/Ideal.lean`); `Derivation.liftQuotient` (`TauCeti/RingTheory/Derivation/Quotient.lean`); `Derivation.extendOfIsLocalization` (`TauCeti/RingTheory/Derivation/Localization.lean`); `Derivation.continuous_adic` (`TauCeti/RingTheory/Derivation/AdicTopology.lean`: any ideal, no Noetherian hypothesis); `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ`, `Derivation.apply_eq_zero_of_isAlgebraic`; `MvPowerSeries.pderiv_subst`; `LieDerivation.exists_isNilpotent_isSemisimple` (`TauCeti/Algebra/Lie/Derivation/JordanChevalley.lean`, with `[IsAlgClosed K]`, as 4.3 says); `AlgebraicGeometry.Scheme.relativeDifferentialsHomEquiv`, `AlgebraicGeometry.Scheme.relativeDifferentialsStalkEquiv`, `relativeDifferentialsSectionsEquiv`, `relativeDifferentialsGenericStalkEquiv` (`TauCeti/AlgebraicGeometry/Modules/Differentials/`); `SheafOfModules.dual` (`TauCeti/Algebra/Category/ModuleCat/Sheaf/TensorProduct/Closed.lean`); `SchemeWeilDivisor`, `toWeilDivisorHom`, `conductor_ideal`, `mem_conductor_iff`, `fittingIdeal_eq_minorsIdeal_ker`, `IsRegularLocalRing.free_of_isReflexive`, `IsNormalScheme`. Mathlib: `LieRinehartSubalgebra`, `Derivation.commutator_apply`, `Module.End.exists_isNilpotent_isSemisimple` and `isNilpotent_isSemisimple_unique` (both `[PerfectField K]`), `IsAlmostIntegral`, `completeIntegralClosure`. All present.

**Duplication by object.** The pinned libraries have no higher-derivation structure, no saturation of subsheaves and no foliation on schemes, and no Jordan decomposition of derivations of associative algebras (only the Lie one, cited). On main, a search of every README for the Poincaré–Dulac form, foliated pairs, Saito's criterion, logarithmic vector fields, differentiably simple rings, foliations on schemes and their canonical class finds nothing; saturation of subsheaves occurs once, in VectorBundlesAndIsocrystals (C01); Hasse–Schmidt derivations occur in AlgebraicCurves only as something outside that roadmap. At the open heads I read JetSchemesAndArcSpaces, FormalLagrangeInversion and LogCalabiYauPairs: none states a foliation or logarithmic vector fields.

Overlap check: read LogCalabiYauPairs, JetSchemesAndArcSpaces, MultiplierIdealsOfPairsAndPointSeparation, NashBlowups (this round); for AdoIwasawa and PCurvature I rely on the earlier rounds' reading (nothing shared). Logarithmic forms along a normal crossing divisor and their comparison with `logDeRhamComplex`: LogCalabiYauPairs (cited in 10.3). Hasse–Schmidt derivations: JetSchemesAndArcSpaces (cited). Discrepancies of pairs: MultiplierIdealsOfPairsAndPointSeparation (cited; the foliated discrepancy is this roadmap's). Radical and minimal primes of a derivation-stable ideal over `ℚ`, the Lie derivative on differentials: NashBlowups (cited). Saturation on the curve of VectorBundlesAndIsocrystals: that roadmap's; saturation on a general integral scheme: this roadmap (C01 asks the text to say so).

**Downstream use.** The statements are those the Summary and Downstream consumers name; the plan's only consumer is the proposed second part, described as a later roadmap and not as an owner.

- Downstream use: a foliation on an integral scheme and its birational form (7.2, 7.3), 6 clauses: integral scheme locally of finite type over `k` → Mathlib; `T_X` → Tau Ceti `SheafOfModules.dual` of `Scheme.relativeDifferentials`; saturated → 6.1; closed under the bracket on affines → 7.1 with `relativeDifferentialsSectionsEquiv` and Mathlib `LieRinehartSubalgebra`; generic fibre in `Der_k(K)` → 7.1 with `relativeDifferentialsGenericStalkEquiv`; the bijection → 6.2.
- Downstream use: `(F, Δ)` is canonical or log canonical (11.1, 11.2), 8 clauses: normal integral separated of finite type, characteristic zero → Tau Ceti `IsNormalScheme`; `K_F` → 7.5 (finite type, now stated there); `ℚ`-Cartier → AlgebraicModuliForArithmeticGeometryPartII §0.7; transform on a proper birational model → 8.4; pullback `p^*` → MultiplierIdealsOfPairsAndPointSeparation §9.10a (a); `ε(E)` → 9.1; exceptional `E` → Tau Ceti `SchemeWeilDivisor`; the number `a(E, F, Δ)` → 11.1.
- Downstream use: the formal Jordan decomposition (4.4), 5 clauses: perfect `k` → Mathlib `PerfectField`; complete local `k`-algebra with residue field `k` → Mathlib `IsAdicComplete`, `IsLocalRing`; `D(m) ⊆ m` and the induced maps on `O/mʲ` → 4.2; the parts are derivations → 4.3 with Mathlib `Module.End.exists_isNilpotent_isSemisimple`; uniqueness and the limit → 4.4 with `Module.End.isNilpotent_isSemisimple_unique`.

**Organisation, house style, policy.** Twelve layers, 42 targets, each layer named by its mathematics; no sentence says the roadmap follows a source. The source cited most is Druel 2021; its §§2.5–2.6, 3.1, 3.2, 3.4, Definition 4.1 and Definition 5.4 fall in 7.5 and 10.1, 8.2–8.3, 8.4, 9.1, 11.1 and 9.5: six layers, not in its order (its §5 lands in Layer 9, before its §4 in Layer 11), and Layers 0–6 have no counterpart there. The order 6 → 7 → 8 → 9 → 11 is forced by the `*Needs:*` lines (7.2 needs 6.1; 8.2 needs 7.3; 9.1 needs 7.5; 11.1 needs 7.5, 8.4, 9.1). No LaTeX delimiters, machine paths or pull-request numbers in the README, the plan or the manifest. The plan and the README agree on the ten targets I compared (0.3, 2.2, 4.3, 5.1, 7.5, 8.2, 8.3, 10.2, 10.4, 11.1). Every cited work is in the manifest (20 entries: 14 certified, 5 uncertified, 1 waived); this review did not change it.

Source independence: 12 passages compared with 8 sources (Brown–Kuan, Proposition 1 and the proof of Theorem 6; Seidenberg 1966, §3 corollaries and §5; Martinet, §1.1 and Proposition 1; Druel, Definition 3.1 and §3.1; Cascini–Spicer 2021, §§2.1 and 2.4; McQuillan, §I.1; Saito, (1.5) and (1.8); Cano, §1.1), none shared beyond formulas and phrases the mathematics forces (the longest common run is eight words, on the zero locus of a twisted form in 8.3 beside Druel §3.1; the characteristic-`p` Check of 2.2 shares Seidenberg's two formulas and no sentence); largest share druel2021, about 15 of about 120 locators; contents compared with druel2021: independent.

Research link: Layers 7–11 state the definitions and first properties used in the minimal model programme for foliations (McQuillan 2008; Araujo–Druel 2013; Druel 2021; Cascini–Spicer 2021 and 2025); Layers 1–3 are Brown–Kuan 1972 and Seidenberg 1966; Layers 4–5 are Martinet 1981 after Brjuno. Rests on the sources read.

## Not verifiable

- Seidenberg 1967 (Theorems 1, 5), Seidenberg 1968, Zariski 1965 (Lemma 4), Matsumura 1986 (Theorem 30.1), Bogomolov–McQuillan 2016: uncertified, cited by locator alone; not read. Each is an attribution beside an opened source or part of the motivation for the second part.
- McQuillan–Panazzolo 2013: waived; cited only in the motivation for the second part.
- Saito 1980: the text is a recognised scan; the numbering (1.1)–(1.8) and the statements are legible, the displayed formulas of (1.1) and (1.8) are not, symbol by symbol.
- Mattei–Moussu, p. 498: not reopened this round; the second round read the two conditions with the symbols of the first garbled by the recognition.
- The locators of the paragraph "Motivation for a second part" support no target of this roadmap and were not checked for content.
- Elaboration: not available in this lane.
- Ownership against open pull requests: checked by reading the three open suppliers at their heads and the earlier rounds' search over all open heads; this round's search by object covered every roadmap on main.

## Source issues

- none

## For the human reviewers

- **Licence.** All fourteen certified sources except the Stacks project are recorded in `packages/AlgebraicFoliations/sources.toml` as texts the operator holds locally (`licence_class = "operator-local"`); I read them from that cache and did not classify their origin.
- **Scope.** `rebeloReis` is cited as an arXiv preprint (arXiv:1712.10286) with no journal reference in the References; it supports only the terms "nilpotent" and "degenerate" in 9.6.
- **Scope.** The second part named in "Motivation for a second part" exists neither on main, nor as an open pull request, nor as a package; the README presents it as a later roadmap, not as an owner of anything used here.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9bb12e331fe9ebd2b224e2926c1035ac98fffc44", "job": "REV-DESIGN-AlgebraicFoliations~3", "model": "fable", "worker": "chris-x52"} -->
