<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48178#issuecomment-8138676235 -->
Review (claude) of df65349

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources (shell, response, initial shell, lifting, relations, retract data, `Q`, the matrix lemmas, comparisons and the display docstring against OAI26lib; the display paragraph against Lau14 Section 2.1 and Lemma 2.3; 3.4(i) against OAI26TCD Section 13.3.1), none shared beyond formulas; largest share OAI26lib, 22 of 25 locator groups; contents compared with the module list of OAI26lib and the contents of Lau14: independent (three layers over about thirty modules, order forced by the needs).

**Research link:** The crystal is the step at the characteristic in the formal proof (OpenAI, 2026) that the Birch–Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of Ш (README Summary; assembly file of OAI26lib). Its display over the frame of a Frobenius lift is a window in the sense of Lau (2014), read in Lau14 Section 2.1.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematics collection carrying the initial-shell and crystal-theory construction. It meets the non-refereed-source/personal-mathematics and fit exceptions. The field is algebraic arithmetic geometry; the assembly supplies the BSD connection. Lau's background comparison is in Algebra & Number Theory 8(9), 2014. Native matrices and frames provide the lowest interfaces.

**Summary.** The design is accepted: both findings of the second round are repaired, the repaired passages hold under recomputation, and I found no false statement, missing hypothesis or unresolved supplier citation in the rest. All seven sections were read against the formal library, Lau's article and the four family designs they cite, and the transport and functoriality formulas of 3.6 and 3.7 were recomputed on explicit matrices. There are two small corrections and five format notes, none blocking.

## C01 — In the first Check of 3.4(b) the block shapes give `VΦ ≡ 0` modulo `p` but not `ΦV ≡ 0`

The Check (lines 633–635) writes `Φ ≡ [[0, 0], [∗, M]]` and `V ≡ [[Tan V, 0], [∗, 0]]` and says that both products "then vanish modulo `p`". An implementer who turns this into a computation from (iii) and (iv) gets one product only. With `V ≡ [[t, 0], [a, 0]]` and `Φ ≡ [[0, 0], [b, M]]` one has `VΦ ≡ [[0, 0], [0, 0]]`, but `ΦV ≡ [[0, 0], [b·t + M·a, 0]]`; for `n = 1`, `t = 1`, `b = 1`, `a = 0`, `M = 0` the shapes hold and `ΦV ≡ [[0, 0], [1, 0]]`. The products of the actual `Φ` and `V` do vanish (`ΦV = p`), so nothing stated is false; what the shapes leave is one relation, `b·Tan V + M·a ≡ 0`, which is the tangent map of `F̃r∘Ṽ = p` on the vector block.

The smallest change: "`VΦ` then vanishes modulo `p` by the shapes alone, and `ΦV ≡ 0` is the one further relation `b·Tan V + M·a ≡ 0` between the two starred blocks".

## C02 — The first Example of Layer 3 writes the display as `(M(ℤ_p), D·M(ℤ_p), V, P)`, but `P` is not its map `F₁`

In 3.4(d) the display is `(M, M₁, F, F₁)` with `F(x) = V(σ∘x)` and `F₁(Dx) = P(σ∘x)`; for `σ = id` the fourth entry is `y ↦ P·D⁻¹y` on `D·M`, and `P` is the matrix of the normal representation `Ψ`. With `n = 1`, `p = 3`, `P = [[0, 1], [1, 0]]`: `F₁(3, 1) = P(1, 1) = (1, 1)`, while `P(3, 1) = (1, 3)`. A reader who takes the quadruple of the Example (line 1011) literally gets a map that fails `F = p·F₁` on `M₁`. Write "a display on `(M(ℤ_p), D·M(ℤ_p))` with `F = V` and normal representation `P`".

## N01 — The Check "the swapped formula fails" of 3.6 uses `T` for the test ring and for the coordinate of `GW`

"`R = T = GW` … `σ(T) = T^p` … `U = (1 + pT)·1`" (lines 952–956): elsewhere `pT` is the ideal of the ring `T`. The supplier calls the coordinate `T`; here the test ring could be named `GW` throughout the Check, and likewise in the third Example of Layer 3.

## N02 — The route of 3.7 cites 1.1(b) and 1.1(e), and its needs line lists 3.4 only

Nothing is lost for scheduling, since 3.4 needs 1.1; the needs line would read "1.1, 3.4".

## N03 — The Summary's crystal headline uses `θ` and `G` before any definition

"`∇(d q) = θ(q) − V(σ∘θ(q))`" (line 32) is unreadable cold; a clause such as "`θ` the first-order variation of a point along `δ`" would do.

## N04 — The Check "`κ` need not be injective" of 2.2(b) is conditional and names no point

For odd `p` over an unramified ring there is no nonzero `p`-torsion point trivial modulo `p`; a witness would make the Check test something. One exists for `p = 2`: over `ℤ_2`, for an elliptic curve with ordinary reduction, the point of order `2` of the formal group (its `2`-torsion is `μ_2`, with the point `−1 ≡ 1` modulo `2`) lifts to a point `x` of `E` trivial modulo `2` with `2x = 0`.

## N05 — In 1.5(a), "carries `jet(v)` to `jet′(U_s v)`" is said of `u_s`, and the map meant is `u_(c∘s)`

`jet(v)` lies in `H(c∘s)`; 1.1(e) says it correctly (`f[ε]_*`).

## Verified sound

**Earlier findings, one by one.**

- F01 (ids of CrystalsAndSyntomicWindowsPartIII): repaired. The opening of 2.2 now reads "those of CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c) and 2.2(f) … §§4.4(a) and 4.4(c)–(g)", 2.3(c) cites "§3.3(c)", and the Dependencies of Layer 2, the scope paragraph, the supplier contract and the plan's prerequisites follow. I opened that design as accepted on the board: its sections are 1.1, 1.5, 2.2, 3.3, 3.6, 4.4, 4.7, and each cited clause states what is used (list below). No citation with the old ids remains in the README or the plan.
- F02 (the package determined by the base): repaired. After 3.6(e): "So at every test ring the data of the package `c_H` … are determined by the base `X_m` up to this transport and the bijections `u_s` of 1.5(a) … At a ring that is not a test ring, `Q(s) = H(s)` is not constrained by the base". The same qualifier stands in 3.4(f), 2.3(c), the guide to the layers, the scope paragraph and the plan. The pattern is nowhere else: every other statement on `Q`, `u_s` or packages is under "for a test ring" or "for a good test ring" (1.1(g), 1.5, 3.4(e) Checks, Examples of Layers 2 and 3).
- C01 (the letter `F₁` for the frame's map): repaired as `σ_div`, a better choice than the one suggested, since `σ₁` is the Frobenius lift of `T[ε]` in 3.4(d)(xii).
- C02 (the Lean plan stated 1.1(f)): repaired, "The Lean file states no theorem".
- C03 (`n ≥ 1` in the Check of 3.6): repaired.
- N01 (needs lines without ids): settled as not actionable; the family's suppliers are still designs on the board and not roadmaps on main, so the reason stands. N02: applied.

**Adversarial table.** Values are mine.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 3.6 closing sentence (repaired) | rank-zero model, `H = H_m`, `H′` zero with `ℤ/2` off test rings; `R → R[1/p]`; `R → k`; a good test ring | `R[1/p]`: `⋂ pⁿ = R[1/p] ≠ 0`, not weakly complete; `Q = 0`, `Q′ = ℤ/2`. `k`: both `0`, all other data `0`. Good ring: `P′ = UPW`, `d′u = Ud`, `θ′u = Uθ`, `u∘ins = ins′∘D⁻¹UD`, `red′∘u = red` | true as restricted | none |
| New Check of 3.6 (off test rings) | zero shell with `ℤ/2`, `n = 0` | shell axioms and (R1)–(R4) quantify over test rings only; response `0 → H″`, `lin : 0 → M_Y`, (R3) at `x = 0`: `sp(f̃(0)) = 0`; unique | `H′` initial; orders `1`, `2` | none |
| 3.6(c), `W` | `n = 1`, `p = 3`, `N = [[0, 1], [0, 0]]` | `END = [[0, 1], [0, 0]]`, `W = [[1, 1], [0, 1]]`, `DW = [[3, 3], [0, 1]] = (1 + 3N)D` | holds | none |
| 3.6(a)–(d), scalar case | `p = 5`, `u = 1 + 5t`, `σ(t) = t⁵`, at `t = 2`: `u = 11`, `σ(u) = 161` | `N = −32/161`, `W = 1/161`; `P′ = (11/161)P`, `Φ′ = (161/11)Φ`, `V′ = (11/161)V`; `V′Φ′ = 5`, `Φ′P′ = D`, `P′E = V′`; swapped `(11/161)²·5 ≠ 5`; `δ = t·d/dt`: `G′ = G − 10/11` | holds for `n ≥ 1`; `n = 0` empty | N01 |
| 3.4(d), frame and display (repaired letter) | `p = 3`, `σ = id`, `P = [[0, 1], [1, 0]]` | `V = PE = [[0, 3], [1, 0]] = Φ`, `ΦP = D`; `F(Dx) = V(3x₁, x₂) = (3x₂, 3x₁) = 3·Px`; `F₁(6x) = P(2x₁, 6x₂) = 2·Vx = σ_div(6)·F(x)`; `Φ(F₁(Dx)) = Dx` | laws hold; `Φ = V♯` | C02 |
| 3.4(d), Check `p = 2` | `ℤ_2`, `σ = id` | `σ(2a) = 2a = 2·σ_div(2a)`; constant `2` | holds | none |
| 3.4(b), first Check | `n = 1`, `t = b = 1`, `a = M = 0` | `VΦ ≡ 0`; `ΦV ≡ [[0, 0], [1, 0]]` | shapes give one product | C01 |
| 3.4(b)(i), (vi); 3.4(d)(i)–(iii) | `ΦP = D`, `V = PE` | `ΦV = DE = p`; `p·Φu = ΦV·Dv = p·Dv`; `Φv = Du′ = ΦPu′` | consistent | none |
| 3.4(d)(x) | `q = ins(v)` | `∇(Dv − Pσv) = ∇(Dv) − Vσ∇(Dv)`, so `∇(Pσv) = Vσ∇(Dv)` | second identity follows | none |
| 3.4(e), complex | composite at `x`; `(d, θ)` | `−∇(Pσx) + Vσ∇(Dx) = 0` by (L7); `∇(dq) − θ(q) + Vσθ(q) = 0` by (L6) | holds | none |
| 3.4(g) (C4), 3.4(h) | direction | `Ver_s : (X, σ∘s) → (X, s)`, `c_(y,x)(V) = L(Ver_s) = PE`; library: `map y x (versch …) = V x.s σ` | same direction | none |
| 3.7(a) | `p = 3`, `Φ = V = [[0, 3], [1, 0]]`, `P` the swap, `C = a + bΦ = [[a, 3b], [b, a]]` | `D⁻¹CD = [[a, b], [3b, a]]`; `CP = [[3b, a], [a, b]] = P·D⁻¹CD`; `CV = VC`, `ΦC = CΦ` | morphism of displays | N02 |
| 1.1(a), (b) | `ℤ → ℤ/p²`; `ℤ[x] → ℤ`; `p = 0`, `p = 1` | `p²ℤ ⊆ pℤ`; `x ∉ pℤ[x]`; `p = 0`: `π` injective; `p = 1`: only the zero ring is a test ring | as stated | none |
| 1.1(c), Check on (S5) | `T = 𝔽_p`, `n = 1` | `ker H(id) = 0`, `vec(M)` of order `p²`, `vec(pM) = 0` | inclusion strict | none |
| 1.1(f)(ii) | `e = [[1, 0], [c, 0]]` over `ℤ_p` | `i₀ = (1, c)ᵀ`, `j₀ = (1, 0)`, `j₀i₀ = 1`, `i₀j₀ = e`; route: `ug = g`, `ue = g` | holds | none |
| 1.1(g), `D` not `E` | `vec(v) ∈ Q(s)` | iff `v₁ ∈ pT`; `E(1, 0) = (1, 0)` fails | holds | none |
| 1.5, rescaled shell | `p = 5`, `N₀ = 2` | `s(1 + pN₀) = 11`, `U_s = 1/11 ≡ 1` mod `5`; (S12): `jet′(5v) = vec(ε·55v) = vec′(ε·5v)`; `lin′ = lin·11` | initial, `U_s ≠ 1` | N05 |
| 2.2(b) (lifted case) | (S3): `x = i(−u)`; `p = 0`; `n = 0` | `v = (0, −u)` by uniqueness, `w = 0`; `Rel = {(i(u), −(0, u))}`; `H_Λ = 0` | holds | N04 |
| 2.2(d), Step 5 | arc `(S, i₁, left, right, δ, ℓ)` | `p·ℓ(δ w(y)) = right∘w(y) − left∘w(y) = p·w(x) − 0`, and `δ(w(y)) = 0` | `p·w(x) = 0` | none |
| 2.3(a), (b) | `n_X = 1`, `n_Y = 2`, `I` the inclusion of coordinates 1, 3 | `JI = 1`, `e = IJ = diag(1, 0, 1, 0)`, `tr = 2`; (S7): `vec(s(I)(0, w)) = vec(0, L_ι w)`; (S12) restricts | holds | none |
| 2.3(c) (models) | `A = Spec k`, `B = Spec R` | `ker π = pR`; lifting by the class with `K = R` dagger-finite; `[r]∘[j] = [id]` | holds | none |

**Sampled targets against the sources** (all seven sections). OAI26lib, read as text at the commit of the manifest: Shell.lean (`Shell`: fields are (S1)–(S13), `red_ker` an implication); Response.lean (`Response` with `nat`, `val_vec`, `val_sp`, `val_jet`; `Initial` with `answer` and `unique` over every base, shell and test ring); Q.lean (`Q`, quantified over test-ring witnesses); MatrixLift.lean (`matrix_unit`, `lift_matrix_factorization`, for a weakly complete ring and a reduction); LiftQuot.lean (`Lifting` with `prime` and `univ` on test rings; `relations` the pairs `(i(u) + x, −(rightV u + v))`); Summand.lean (`Summand`, `Fits`); ModelInitial.lean (`base`, `lifting`, `summand` under `[WeakUniversality]`); Display.lean (all 26 names of the locator, and its docstring); Theory.lean (`Model.Pt`, `FamilyData`, `Comparison` with `map_id`, `map_comp`, `reduction`, `map_versch`, and the class `Theory` with two fields); Assembly/BirchSwinnertonDyer.lean (`WeakUniversality.functionBSD` and `Crystal.Theory.functionBSD`, the second `theoryInst` applied to the first, neither with a hypothesis). 1.5, 3.6 and 3.7 are written in the README; recomputed above. Lau14 (arXiv v4), Section 2.1, printed p. 11, and Lemma 2.3, p. 12 (Lau14 lines 508–537 and 558–563): frames with `I + pS ⊆ Rad S`, windows, normal representations, `V♯(F₁(x)) = 1 ⊗ x`, `F♯V♯ = V♯F♯ = θ`; they support the display paragraph of 3.4(d) and 3.7. OAI26TCD, Section 13.3.1: Definition 13.10 on printed p. 68, (13.2) and (13.4) on p. 69 (OAI26TCD lines 3399–3445), as 3.4(i) says. No locator is flagged unverified by the author.

**Suppliers, resolved now.** CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 1.2(i), 2.3(a), (b), (d), (e), (g), (h), (i); CrystalsAndSyntomicWindowsPartII §§1.1(c)–(e) and the paragraph on dual numbers of 1.2; CrystalsAndSyntomicWindowsPartIII §§1.1, 2.2(b), (c), (f), 3.3(c), 4.4(a), (c)–(g); AbelianDualityAndLiftingPartII §§1.1(a)–(c), 1.2(b), (c), 3.5(e): the four designs are accepted on the board; each clause exists and states what is used (for instance Part III §2.2(f) asks `δ∘s = 0`, which Step 4 of 2.2(d) supplies; §4.4(g)(ii), (iii) give the values `ε·pv` and `(0, v)`; §4.4(c) gives `p·L(δx) = ρ(x) − λ(x)`). On main: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.11, 0.13 and AbelianSchemesAndArithmeticModuli §§A4.2, A4.6 (with its Check on `(2) ⊂ ℤ/4`), A4.7, A4.CR.7.2. Pinned Mathlib: `RingHom.map_det` (Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean), `Ring.mem_jacobson_iff` (Mathlib/RingTheory/Jacobson/Ideal.lean), `Matrix.isUnit_iff_isUnit_det`, `Matrix.mulVec_surjective_iff_isUnit` (Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean). Pinned Tau Ceti: `TauCeti.DeltaRing.IsFrobeniusLift` (RingTheory/DeltaRing/Basic.lean), `TauCeti.DisplayFrame.ofFrobeniusLift`, `isPFrame_ofFrobeniusLift`, `Hom.ofFrobeniusLift` (RingTheory/DisplayFrame/FrobeniusLift.lean; hypotheses `p` regular and in the Jacobson radical), `Submodule.NormalDecomposition`, `TauCeti.NormalPair` (RingTheory/DisplayFrame/NormalPair.lean). No structure of a display over a frame and no carrier for universal vector extensions exists at the pins, as the Conventions say.

**Order of supply.** Dependency check:

```text
candidate: CrystalsAndSyntomicWindowsPartIV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1067 edges, 0 problem(s)
```

Section check:

```text
sections: 0 finding(s) against 6633c62f72ce (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The plan declares no supplier addition and none is needed. No later part is cited as a supplier.

**Duplication.** Searched main, the open roadmaps and the pins by object (initial shell, crystal theory, universal vector extension, weakly complete, display over a frame): no second owner of shells, initial shells, packages or crystal theories. Frames, normal pairs and display laws are imported from FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and Tau Ceti.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, TwistedBundlesAndHermitianPencilsPartV, SimultaneousNearMinimizers, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and ShimuraVarietiesPartII; frames, normal pairs and displays: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII; the function-field statement and its inputs: DivisorClassesOnSurfacesOverFiniteFields; nothing else shared.

**Headlines and downstream use.** Four headlines (Summary): the lifted case (2.2(d)), models (2.3(c)), the crystal (3.4(b)–(d)), crystal theories (3.4(g), (h)); none statable at the pins. Elaboration: not available (this lane does not elaborate); a design has no Lean file, so no probe was run.

- Downstream use: a crystal theory exists given weak universality (3.4(h); the consumers named in the README), 6 clauses: model → AbelianDualityAndLiftingPartII §3.5(e); class of weak universality → CrystalsAndSyntomicWindowsPartIII §1.1; initial shell of a model → 2.3(c) through 2.2(d), 2.3(b); package → 3.4(e), (f); comparison (C1)–(C3) → 3.4(a), 1.1(e); (C4) → 3.4(b)(v), 3.4(d)(iii).
- Downstream use: the package of a model with its complex (3.4(e), (f)), 6 clauses: `Q`, `ins`, `red`, `pt`, exactness → 1.1(g); `θ`, `G`, `∇` → 3.4(c); `P`, `d` → 3.4(d); laws modulo `p` → 3.4(d)(v), (ix), (xi) with CrystalsAndSyntomicWindows §§2.3(h), 2.3(i) and CrystalsAndSyntomicWindowsPartII §1.1(e); law (N) → 3.4(d)(xii); the `p`-frame → Tau Ceti `TauCeti.DisplayFrame.ofFrobeniusLift`.
- Downstream use: the initial shell of a lifting (2.2(d)), 5 clauses: universality on test rings → field of the lifting, AbelianDualityAndLiftingPartII §1.2(c); the lifting problem → CrystalsAndSyntomicWindows §2.3(d); trivial points and Step 4 → CrystalsAndSyntomicWindowsPartIII §§2.2(c), 2.2(f); weak logarithm → its §§4.4(a), (f), (g); arcs and interpolation → its §§4.4(c)–(e).

**Completeness and form.** Every theorem has its hypotheses and a locator or a route written in the README; each layer has Examples and Dependencies; the Checks I evaluated are true and separate a wrong variant, except as C01 and N04 say. The layers are worked back from 3.4(g), (h), and the needs force their order (2.2 needs 1.1, 2.3 needs 2.2, 3.4(h) needs 2.3). No algorithm, no machine path, no pull-request number, no process narrative.

**Filed text.** Board issue 45404, four numbered sections: §1 ↔ 1.1, §2 ↔ 2.2, §3 ↔ 2.3 (`P_s` written `pr_s`), §4 ↔ 3.4, each clause, label and status carried; citations of the family follow the ids the accepted designs give the filed sections; the display of a `p`-divisible group is cited at §0.13, where main has it, for the filed §0.11. The closed term of §4(h) is in the assembly file as filed. The Summary opens with the filed end goal.

Filed text: 4 sections compared; departures: none.

**Beyond the filed text.** 1.5, 3.6, 3.7; Checks and Examples; the Jacobson-radical form of 1.1(f) stated first; the comparison with Lau14; the acceptance-test paragraph. C01, C02 and the notes concern these additions.

Source independence: 12 passages compared with 3 sources (shell, response, initial shell, lifting, relations, retract data, `Q`, the matrix lemmas, comparisons and the display docstring against OAI26lib; the display paragraph against Lau14 Section 2.1 and Lemma 2.3; 3.4(i) against OAI26TCD Section 13.3.1), none shared beyond formulas; largest share OAI26lib, 22 of 25 locator groups; contents compared with the module list of OAI26lib and the contents of Lau14: independent (three layers over about thirty modules, order forced by the needs).

Research link: The crystal is the step at the characteristic in the formal proof (OpenAI, 2026) that the Birch–Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of Ш (README Summary; assembly file of OAI26lib). Its display over the frame of a Frobenius lift is a window in the sense of Lau (2014), read in Lau14 Section 2.1.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematics collection carrying the initial-shell and crystal-theory construction. It meets the non-refereed-source/personal-mathematics and fit exceptions. The field is algebraic arithmetic geometry; the assembly supplies the BSD connection. Lau's background comparison is in Algebra & Number Theory 8(9), 2014. Native matrices and frames provide the lowest interfaces.

## Not verifiable

- Elaboration: not available in this lane, and the design has no Lean file.
- OAI26lib was read as text, not built. I read the statements of the ten files named above and located the declarations of FAction.lean, Theta.lean, Point.lean and Package.lean by name without reading their bodies; the remaining files of the manifest's locator were not opened this round.
- The published pagination of Lau14 (Section 2A) was not opened; the README cites by section and lemma, with the arXiv numbering named.
- The witness proposed in N04 rests on the classification of group schemes of order 2 over `ℤ_2`, recalled and not read in a source; it is offered, not required.

Automatic checks set aside as false positives: the four "found nowhere" leads for CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIII and AbelianDualityAndLiftingPartII (they are accepted designs on the board, not yet roadmaps on main or open roadmap pull requests; every citation of them resolves there).

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "df6534947d1132da6fc5066b8266bc404930f33f", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartIV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
