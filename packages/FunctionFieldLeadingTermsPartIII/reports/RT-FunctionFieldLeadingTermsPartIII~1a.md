<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48656#issuecomment-8169449765 -->
Red team round 1 pass a (claude) of 3d2d4ec

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (OAI26TCD, Dwo62, four files of OAI26lib), none shared beyond forced formulas and names; largest share OAI26lib, 11 of 16 locator groups (one per section); contents compared with the folder layout of OAI26lib (two folders, LeadingCoefficient and DworkTrace, against three layers): independent, the order being forced by the lines of needs of 2.5–2.8, 3.9 and 3.10.

**Research link:** 3.10 is the torus case, for the incomplete L-function, of the conditional leading-term theorem of Kato and Trihan (2003) as OAI26TCD §§1.1 and 13.2 cite it; 2.6(a) is a finite form of Dwork's trace formula (Dwork 1962, §2). Rests on the README's Provenance section and on OAI26TCD and Dwo62, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, not refereed), which carries all four headlines. Field: number theory. No cited author matches the pull request's author. Fit: Kato–Trihan, Invent. Math. 153 (2003) (venue read in OAI26TCD's bibliography); lowest rung is Mathlib's abelian groups and `p`-adic numbers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). One small correction, not blocking. Every statement of the README
and both Lean theorems were recomputed on instances (tables below); all 45 lettered targets, the
supplier unit and 42 Checks came out as stated. Every supplier section cited on a line of needs was
opened at its current head and states what is used. Two points of an earlier round that were settled
as not actionable before the port were checked again and their reasons hold (see Verified sound).

Source independence: 9 passages compared with 3 sources (OAI26TCD, Dwo62, four files of OAI26lib), none shared beyond forced formulas and names; largest share OAI26lib, 11 of 16 locator groups (one per section); contents compared with the folder layout of OAI26lib (two folders, LeadingCoefficient and DworkTrace, against three layers): independent, the order being forced by the lines of needs of 2.5–2.8, 3.9 and 3.10.

Research link: 3.10 is the torus case, for the incomplete L-function, of the conditional leading-term theorem of Kato and Trihan (2003) as OAI26TCD §§1.1 and 13.2 cite it; 2.6(a) is a finite form of Dwork's trace formula (Dwork 1962, §2). Rests on the README's Provenance section and on OAI26TCD and Dwo62, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, not refereed), which carries all four headlines. Field: number theory. No cited author matches the pull request's author. Fit: Kato–Trihan, Invent. Math. 153 (2003) (venue read in OAI26TCD's bibliography); lowest rung is Mathlib's abelian groups and `p`-adic numbers.

## C01 — In the Layer 2 Examples, "Both bounds are needed" does not say which bounds

A reader meets this sentence after two different lower bounds in the same example (the window size
`M ≥ 1` for matching, and `m ≥ 1` for the valuation `−1 − m`) and cannot tell whether "both" means
these two, or the two matching hypotheses of 2.8(a), or the Gauss bounds of 2.4. The two sentences
that follow it (line 815: the empty window `M = 0`, discrepancy `1 − p^d` of valuation `0`; and
`m = 0`, `p = 2`, where the numerator vanishes) show that the first reading is meant, and both
computations are correct. Would read clearly as "Both lower bounds, `M ≥ 1` and `m ≥ 1`, are needed."

## Verified sound

**Counts.** Declarations read: 4 of 4 (`Suggested.lean`, every line). README targets read: 45
lettered statements in 11 sections, every line of the README; the supplier unit (§RD.6.100, clauses
(a) and (b)). Checks tested: 42 (38 in the README, 4 in the unit), and the 6 Examples. Source
locators verified: 12 (OAI26TCD 4, Dwo62 1, OAI26lib 7 declarations in 4 files). Library
declarations opened at the pins: 24 Mathlib, 6 Tau Ceti. Sibling citations checked: 61 section
citations in 14 roadmaps (table below).

**Declarations of `Suggested.lean`** (no section variables; every binder is in each signature).

| declaration | context | instances tried, values on each side | result |
|---|---|---|---|
| `windowMatrix` | `S R I`, `[CommRing S] [CommRing R]`, `f q M V` | `q = 2`, `M = 2`, `V = T`: entry `1` exactly at `(a, b) = (1, 0)` and `(−1, −1)` (`a − 2b = 1`), as README 2.5 Check | a definition with a real body; needed by the theorem |
| `dwork_trace_formula_window` | `[Fintype I] [DecidableEq I] [Fintype ι]`, `1 < q`, `c < M`, `0 < d` | `q = 2, d = 2, V = T, t = (1, ω, ω²)`: left `Σ t³ = 3`, right `(4 − 1)·tr(A²) = 3·1`. `q = 2, d = 1, t = (1)`: left `Σ_k V(k)`, right `Σ_{|a|<M} V(−a)`, equal as `c < M`. `ι = ∅`: `k = 0` gives `0 = q^d − 1` in `R`, both sides `0`. Zero ring: `0 = 0`. General: with `k_r = a_r − q·a_(r+1)`, `Σ_r k_r q^r = (1 − q^d)a_0`, and `|a_r| ≤ c/(q − 1) < M`. Product order `r = 0, …, d − 1` equals the README's. (For `q ≤ 1` the identity also holds, by a separate degenerate computation; `1 < q` is the filed hypothesis and the supplier unit needs it.) | true as typed; equals README 2.6(a) |
| `Readout` | `S`, `[AddCommGroup S]`, `ℓ r m : ℕ`, `x y reg u : ℤ` | `m = 1`: premise `1 < m` fails, holds for every `u`. `m = 2`: no `t` with `12t < 2` and `1 ≤ t`. Infinite primary part: first disjunct false through `Finite`, not through `Nat.card = 0` | equals README 3.9(b); `primaryComponent` takes no `Fact` at the pin |
| `readouts_at_every_prime` | `[AddGroup.FG X] [AddGroup.FG Y]`, `IsAddTorsion S`, `ℓ₀` prime with finite part, `a d ν > 0`, `r : ℕ`, `R : ℤ` | `X = Y = S = 0`: readouts give `v_ℓ a − v_ℓ ν + m(R − r) = v_ℓ d` for large `m`, so `R = r`, `a = dν`; conclusion `a = d·1·ν/1`. Non-vacuous: for every `r, reg, y` and large `m` some `t` meets all premises (`t ≈ m/13`). `S = ⊕_ℓ ℤ/ℓ`: would need `v_ℓ(q) = 1` for all `ℓ`, so the hypothesis cannot hold | true as typed; equals README 3.9(e) |

**Adversarial pass on the README** (one row per statement; values computed here).

| statement | instances tried | values on each side | result |
|---|---|---|---|
| Conventions, `δ` and `X ⫽ n` | `X = ℤ` in degree 0; `fib(0 → ℤ)` | `H¹(ℤ ⫽ n) = ℤ/n`; `δ(1) = (0, −1)` | as stated |
| 1.1(b) probe length | `m = 5, t = 1, G = ℤ/ℓ⁶`; pair `(ι, id)` | `5 + 1 = 6`; `(ι, id)` fails the kernel law | as stated; route steps (i)–(vi) rechecked, `2t + m < 2m`, `2m − t ≥ m + 2t` |
| 1.1(c) reduction | `G = ℤ/ℓ³, m = 2` | `len A = 2 = m`, `3 ≠ 2` | hypothesis `len A < m` needed, as stated |
| 1.1(d) levels | `X = ℤ`; `a = b = 2`; `b = 1`; `a = 0` | `0 → ℤ/a → ℤ/c → ℤ/b → 0`; `up′∘down(x, y) = (ax, ay)`; degreewise `ℤ → ℤ → ℤ` not exact | as stated |
| 1.1(e) probes from levels | `X = ℤ`, `n = m + 1 < 2m`; `n = 2m` (`up″ = id`) | `ι(1) = ℓ ∉ ℓ^m·ℤ/ℓ^n` while `β = 0` | `2m ≤ n` needed, as stated |
| 1.1(f) top degree | maps `down₁`, `up₁`, `down₂` | `up₁∘down₂ = ℓ^m`, kernel of `down₁` is `ℓ^m·H³` | as stated |
| 1.1(g) shear | differential of `W(F) ⫽ n` in coordinates; sign `+Φy₁` | last component `n x₂ − g y₁ + d y₂` on both sides; `+Φy₁` would need twist `1 − n` | as stated; `cupMod` read at its owner: `δ(δ(res x)) = ((0,0),(0,res x))` |
| 1.2(a)–(c) scores | frame `ar = 0, geo = ℤ, Φ = id` | twist `−ℓ^m` on `ℤ/ℓ^k`; `H¹, H²` of length `min(m, k)`, `H³ = 0`; score `m` | as stated |
| 1.3(a) stabilisation | `T = S = ℤ/ℓ^a`; `ℚ_ℓ/ℤ_ℓ`; `ℓ = 2, Q = T = ℤ/3` | `a = 0 − 0 + a`; trigger fails (`m > t`); `0 = 0` | as stated; lift of an `ℓ`-primary `s` rechecked for non-torsion `T` |
| 1.3(b), (c) | `X = ℤ ⊕ ℤ/2`, bases `(1,0)`, `(1,1)` | `D = 2` both | as stated |
| 1.3(d) deep basis | `X = ℤ, B = ℓℤ`; `r = 0` | `δ = 1`, `v_ℓ(ℓ) = 0 + 1`; `r = 0`: `δ = 0`, `D = 1` | as stated |
| 2.4(a), (b) | `p = 2`: `4(X − 1)`, `4X² − 2X`; `X`, `1` | bounds `1`, `0`; `Q(y/2) = y(y − 1)` even; `X` has bound `−1` | as stated; Gauss-norm reading: `‖a_j‖p^j ≤ p^(−n)` iff `v(a_j) ≥ n + j` |
| 2.4(c) integration | `(1 − p⁵X, 1)`, `d = 2`; `(1 − pX, 1)` | `−p⁵`, precision `5 ≥ 2`; `−p` fails with the hypothesis at `j = 1` | as stated |
| 2.4(d), (e) | `A = (0), w = 1`; `A = (p²)` | bound `0 ≠ 1`; cost `2`, no cost `1` | as stated; `r ≥ 0` is used for the unchanged rows |
| 2.5(a)–(c) | `p = 2, V = T, M = 2`; `M = 0` | `fred = 1 − X`, `1 − X/2`, bounds `−1`, `−2 ≥ −60`; empty determinant `1` | as stated; `π(b′) − 3 ≥ δ(b′)` in both cases |
| 2.5(d), (e) | identity `P`, `u = p⁻¹`, `V = P·diag(1, p)`; `u = 1` | `e = (1, 0)`, `diag = (p, 1)`; no `e₂` | as stated; `H = (1 − z·fro)·diag(p^e)` entrywise |
| 2.6(a) | as the Lean row; transpose against the unit | `U_ij(qa − b) = f V_ji(b − qa) = A_((j,b),(i,a))` | case `n = 1` of the unit, as stated |
| 2.6(b), (c) | `𝔽₄`; `V = 1`, `L = (1 − X/p, 1 − X)` | power sums `3`, `0`; `(p^d − 1)·1 − p^d(1 − p^(−d)) = 0` | as stated |
| 2.6(d) cross | the identity for `p^d(p^d − 1)·gh_d(ρ)`; `p = 3, d = 2` | both sides `−(p^d − 1)T_M + p^d(p^d − 1)T_N − (p^(2d) − p^d)g`; `v₃(72) = 2` | as stated |
| 2.7(b) | `A = (p), C = (1), u = p, v = 1`; `A = C = (p), u = v = 0`; `A = (1), C = (p)` | nets `1`, `0`, `−1`, each `v(det A) − v(det C)` | as stated |
| 2.7(c) | slot rule on `α·c`; `I = ∅` | `α·(diag·c − z_m·W(P)c)`; horizon `0`, score `0` | as stated |
| 2.8(a) horizon | `V = 1`, `P = 1`, `diag = p`, `L = (1 − X/p, 1 − X)` | `det(p − zW) = p^(2M−2)(p − z)`, `det(1 − zW) = 1 − z`: `2M − 2 − m`; right side `(−1 − m) + (2M − 1)` | equal; inequalities at `m = 8`: `21 > 5`, `32 ≥ 7` |
| 2.8(b) | `H ≥ 2(c + 1)`; `g = 0` | `c·m² < ⌊Hm²/2⌋`; score `0` | as stated |
| 3.9(a) single level | `r = 0`: `T = S = ℤ/ℓ^s`; `r = 1`: `X = Y = B = ℤ`, `h = D·xy`, `G = ℤ/ℓ^g` | `len G = s`; probe law forces `g = m + v_ℓ(D)`, so `g − m = v_ℓ D` | as stated |
| 3.9(c), (d) | hypotheses of (a) from those of (c); `n = 25, r = 1` | `len E = len A + len tor Y ≤ len A + t`; `600 < 625` | as stated |
| 3.10, step (6) | `ℓ = p` and `ℓ ≠ p` | `(2Hm² − 1)g` cancels; `u = v_ℓ a − v_ℓ vol + len tor Y + m(R − r)` | as stated |
| 3.10 Check, constant curve | `E` over `𝔽_p`, roots `α, β` | trace sum `(p^n − 1)(α^n + β^n)/p^n`; `L(1) = ((p + 1 − a)/p)/(p + 1 − a) = 1/p`; predicted `1·1·(N²/p)/N² = 1/p` | equal |
| 3.12 | count of classes | `12 = 1 (trace) + 1 (sign) + 10`; readouts see only `v_ℓ(a)` | as stated |
| §RD.6.100 (a), (b) | `n = 1, q = 2, d = 2, U = T, M = 2`; `M = 1 = c`; `n = 2, U = 1` | `3 = 3·1`; `0 ≠ 1` (sharp); `1 = 1` | as stated; `N = (q^d − 1)a_0`, `|a_r| ≤ c/(q − 1)` |

**Headline theorems.** Four in the README's Summary. Dwork's trace formula on windows and the
readouts at every prime are stated in `Suggested.lean`. The determinant theorem at `p` and the input
over the torus (with 3.12) are named in the module docstring as not statable, each with the missing
carriers; that is right: the Laurent coefficients and the Teichmüller evaluation on the weak
completion are constructions whose existence is a theorem, and families, `Ш`, heights and volumes
are not in the pinned libraries. Nothing in the file is padding: the two definitions are the ones the
two theorems need, and neither theorem follows from one library lemma (near-match search: none).

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | fibres in relative coordinates, sign of `δ`, maps of fibres |
| 1.1(g) | CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1 | yes | yes | frames, goodness, `cupMod`, `cup` in §1.1(a), (b) |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1 | yes | yes | exchange of `fib(u ⫽ n)` and `fib(u) ⫽ n` |
| 1.2 | FunctionFieldLeadingTerms §5.16 | yes | yes | tame, twist, passing the test at level `ℓ^(m²)` |
| 1.3 | NeronModelsAndHeightsPartII §3.3 | yes | yes | clause (d), bases modulo torsion |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 3.10 | yes | yes | Newton's recurrence; inversion cost |
| 2.5 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clause (k), the window |
| 2.5 | FunctionFieldLeadingTerms §3.10 | yes | yes | inversion cost |
| 2.6 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clauses (c), (d), (e), (j) |
| 2.6 | FunctionFieldLeadingTerms §§1.1 and 1.2 | yes | yes | ghost calculus; `gh_n Det(A) = −tr(Aⁿ)` |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (the unit this package adds) | the unit, id RD.6.100, next free on main | yes | written by layer until the port, as settled |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §§0.8, 2.3 and 3.6 | yes | yes | squares §2.3(b); WinCmp §3.6(d), top with `P` and weights, bottom with `V` and `1` |
| 2.7 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clause (f)(iv)–(vi) |
| 2.7 | FunctionFieldLeadingTerms §3.10 | yes | yes | clause (b), no lift of `u`, `v` assumed |
| 2.8 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clauses (j), (l) |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | |
| 2.8 | FunctionFieldLeadingTerms §1.3 | yes | yes | clause (c), growth bound at `c(1 + ℓ^m)` |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | |
| 3.9 | AbelianDualityOnTori §2.6 | yes | yes | clause (b), with its third and last clauses |
| 3.9 | FunctionFieldLeadingTerms §3.10 | yes | yes | clause (a) |
| 3.10 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clause (b), principal ideal domain |
| 3.10 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | clauses (g), (h) |
| 3.10 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | clause (e); product order agrees with 2.6(b) |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §§1.1, 3.6 and 3.7 | yes | yes | §1.1(h); §3.7(e) with `C·n ≤ j` |
| 3.10 | AbelianDualityOnTori §2.6 | yes | yes | |
| 3.10 | NeronModelsAndHeights §§1.1 and 3.4 | yes | yes | line and ends; volume |
| 3.10 | NeronModelsAndHeightsPartII §§1.1 and 3.3 | yes | yes | trace with roots `|α|² ≤ 1/q`; heights, regulators |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 | yes | yes | §2.3(a), torsion |
| 3.10 | FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16 and 5.20 | yes | yes | §5.20(a) with bijectivity of `ℓ` at both ends |
| 3.10 | FunctionFieldLeadingTermsPartII §§3.9 and 4.13 | yes | yes | package gives `H³(ar) = 0`, `Splits`, pairing; (kills) at depth `C·m²`, `ℓ = p` allowed |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §§1.1 and 3.7 | yes | yes | §1.1(h); headline of §3.7(e), `j ≥ C·n` |
| 3.10 | FunctionFieldLeadingTermsPartIV §§4.16 and 4.17 | yes | yes | `lead(f, d)`, `KT(f)`, torus class |
| 3.10 | AbelianDualityAndLiftingPartII 1.2 and 3.5 | design text on the board only | yes there | (UV) in 1.2(e), (Mod) in 3.5(e); see Not verifiable |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | weak universality |
| 3.12 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | clause (h) |
| 3.12 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | given six inputs, as the README says |
| 3.12 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | clause (g), `C = a + 2b + 2` |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | |
| 3.12 | FunctionFieldLeadingTerms §§1.3, 2.7, 4.23 and 5.20 | yes | yes | §2.7(e) a class; §4.23(d); §5.20(c) |
| 3.12 | FunctionFieldLeadingTermsPartII §§3.12 and 4.21 | yes | yes | clauses (b), no hypothesis |
| 3.12 | CrystalsAndSyntomicWindowsPartVII §3.7 | yes | yes | |
| 3.12 | FunctionFieldLeadingTermsPartIV §§4.16 and 4.17 | yes | yes | |
| 3.12 | AbelianDualityAndLiftingPartII 1.2 and 3.9 | design text on the board only | yes there | 3.9 gives (Mod) with no named class |
| RD.6.100 | (the supplier's own) §RD.6.6 | yes, on main | yes | the identity `θ(σ(a)v) = a·θ(v)` |

Heads read: FunctionFieldLeadingTerms 8ed44a0, PartII 26b8165, PartIV ba41abd;
CrystalsAndSyntomicWindows aac8f86, PartIII 5628443, PartIV 50f0c0d, PartV 513efd4, PartVI bf1adea,
PartVII 8baeff7; AbelianDualityOnTori 63da615; NeronModelsAndHeights 5ba7b08, PartII 37595dd;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII f01f9a3, DivisorClassesOnSurfacesOverFiniteFields
a9f7fc6 (§5.3, parts (a), (b), for the Provenance);
PadicDifferentialEquationsAndRigidCohomology on main (§§RD.6.5, RD.6.6, RD.6.23, RD.6.26).
FunctionFieldLeadingTermsPartIV names 3.10 in its §5.14 as provenance only ("none of the roadmaps it
names is a prerequisite through it") and lists no contract from this roadmap, so there is no cycle.

**The supplier addition.** One unit, §RD.6.100, for Layer RD.6 of
PadicDifferentialEquationsAndRigidCohomology. The layer's last unit on main is §RD.6.99 and no
heading or sentence of that README names RD.6.100, so the id is the next free one; the form
(heading level, Theorem, Hypotheses, Proof sketch, Needs, Checks) is that of §RD.6.99. The statement
is in the supplier's generality (any commutative ring, `n` variables), not this roadmap's case; it
carries no source line, no record line and no gap, and its proof sketch derives it from the
definitions. No roadmap on main or at an open head states a finite Dwork trace formula for Laurent
polynomials (search for "Dwork" near "trace formula": only the nuclear form of Layer RD.6). The
supplier's `Suggested.lean` has no declarations for Layer RD.6, so none is owed.

**Library declarations.** All exist at the pins with the meaning used: Mathlib
`AddCommGroup.primaryComponent` (no primality instance), `AddCommGroup.torsion`, `IsAddTorsion`,
`HomotopyCategory.mappingConeCompTriangleh_distinguished`, `HomotopyCategory.homologyFunctor`,
`CochainComplex.mappingCocone`, `Submodule.natAbs_det_basis_change`,
`AddSubgroup.index_range_nsmul`, `Padic.addValuation`, `Padic.valuation_ratCast`,
`Polynomial.gaussNorm` (supremum of `v(a_i)·c^i`), `Polynomial.isNonarchimedean_gaussNorm`,
`Polynomial.gaussNorm_mul`, `Matrix.adjugate_apply`, `Matrix.charpolyRev`, `LaurentPolynomial.eval₂`
(a ring map and a unit), `PadicInt.toZModPow`, `WittVector.instIsDomain`,
`FiniteField.sum_pow_units`; Tau Ceti `CochainComplex.mappingCocone.relativeCoordinates`,
`mapOfHomotopy`, `acyclic_mappingCocone_id`, `Matrix.eval_charpolyRev_eq_det_one_sub_smul`,
`TauCeti.Dagger.weakCompletion`, `CochainComplex.bockstein`.

**Sources.** OAI26TCD: the sentence on Kato and Trihan is in §1.1 on printed p. 2 (OAI26TCD line
50); §13.2 "The leading coefficient" on p. 63 with [39, pp. 537, 541] (line 3135); §13.4 "The
Frobenius polynomial" on pp. 69–70, deriving its identity without the leading-coefficient formula
(lines 3447–3468); [39] is Kato–Trihan (line 3845). Dwo62: the characteristic series as a common
limit of determinants of truncations, §2, printed pp. 19–20 (Dwo62 lines 600–615). OAI26lib,
`LeadingCoefficient/KatoTrihan.lean`: the instance of `GmKT` takes exactly the twelve class
arguments of 3.10 and its steps are those of the Route (`H` beyond `max C T`, the score
`(2Hm² − 1)g`, positivity of the volume from the order of `Q`, the readout through `readScore` and
`conclude`). Three further files were read through the sources service: `DworkTrace/Affine.lean`
(`trace_formula`, hypotheses `c < M`, `1 < q`, `0 < d`, the same power sums and product order),
`LeadingCoefficient/ReadScore.lean` (`Readout`, `readScore`) and
`LeadingCoefficient/BirchSwinnertonDyer.lean` (`single_prime`, `conclude`): each agrees with 2.6(a),
3.9(b)–(e) as the README states them.

**Policy.** The pull request changes only the package folder and its reports; no process words,
pull-request numbers, machine paths, `lemma` or `set_option` in the README, the Lean file or the
unit. Every section has its line of needs and a locator.

**Settled points checked again.** The last repair report left two small corrections for the port,
with reasons: the line of needs of 2.6 names the added unit by its layer because §RD.6.100 is not in
the supplier until the unit is applied; and AbelianDualityAndLiftingPartII is written without the
section sign because it has no roadmap pull request yet. Both reasons hold today (no RD.6.100 on
main or at the two open revisions of that supplier; no roadmap of that name on main or at an open
head), so neither is raised again.

**Dependency check.**

    depcheck: 168 roadmaps, 1162 edges, 0 problem(s)

**Section check.**

    sections: 0 finding(s) against 019f53bf1d89 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

It read the citations of the thirteen sibling roadmaps that are open pull requests at the heads
listed above.

Filed text: 11 sections compared (§§1–11 of board issue 45412, with its Scope, Statuses, Conventions and Classes paragraphs); departures: none

Notes on that comparison: §4(b) and the opening of Layer 2 are carried as corrected by an earlier
design review (rows `corrected: F01` in the reports), which I checked against the instance
`P = 4(X − 1)`, `P(1) = 0`. The filed citations of TransferToTheTorus §1(a), (c)–(e) follow that
text to where the board placed it (FunctionFieldLeadingTerms §§1.26, 1.27;
FunctionFieldLeadingTermsPartIV §§4.16, 4.17), and those sections state it. The filed addition to
PadicDifferentialEquationsAndRigidCohomology is carried with its filed case `M > c` named inside the
more general `c < (q − 1)·M`, which the filed text itself records as what the route uses. 3.12 and
the Checks are beyond the filed text and are true as computed above.

## Not verifiable

- AbelianDualityAndLiftingPartII at its package head: no checkout of it was available to me (it is
  not among the open roadmap pull requests and the list of board packages given to me is empty). I
  read its design text on the board, which has (UV) in 1.2(e), (Mod) in 3.5(e) and 3.9 as cited.
- TransferToTheTorus: only its triage is on the board, so "plans the proof of the transfer class
  from the torus class and further classes" was checked against that triage alone.
- OAI26lib files other than the four opened: the declaration names in the locators of 1.1–2.8 and
  3.9(a) (for example `Kummer.probes`, `fred_bound`, `win_score`, `level`) and the sentence of the
  Conventions that every declaration behind Layers 1, 2 and 3.9 is a closed term without class
  arguments.
- KT03 is recorded as uncertified; it is cited only as OAI26TCD prints it, and I opened no text.
- The sentence of Scope and ownership that Tau Ceti's `CochainComplex.bockstein` is a special case
  of `β_a` up to shift and sign: I read the declaration's signature (quotient model, a
  torsion-freeness hypothesis), not a proof of the comparison.

## Source issues

- none

## For the human reviewers

- **Licence.** The two theorems and `Readout` of `Suggested.lean` restate `trace_formula`, `Readout` and `conclude` of github.com/openai/math (`DworkTrace/Affine.lean`, `LeadingCoefficient/ReadScore.lean`, `LeadingCoefficient/BirchSwinnertonDyer.lean`), with the same binder names; that library is Apache-2.0 and is named in the README's References.
- **Licence.** Every section of the README restates declarations of that library "in their own words" (README, Provenance); the wording I compared is not the library's, and the library is machine-written and not refereed, as the README says.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3d2d4ec205a4c334f4a815f4e0ba71ed03347cc5", "job": "RT-FunctionFieldLeadingTermsPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
