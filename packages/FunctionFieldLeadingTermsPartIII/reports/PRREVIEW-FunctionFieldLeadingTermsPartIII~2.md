# Review of FunctionFieldLeadingTermsPartIII (pull request #9939 at a19e192)
**Verdict:** accepted

**Summary.** Accepted, with no findings. The four headlines (Dwork's trace formula on windows with the supplier addition PadicDifferentialEquationsAndRigidCohomology §RD.6.100 behind it, the readouts at every prime, the determinant theorem at `p`, the input over the torus) hold up under recomputation, the two Lean statements agree with the formal library's theorems, and every supplier section cited exists at its head and states what is used. The head is the one the previous review read, so its two small corrections stand; this review restates them as two small corrections, one of them now with its cause (the sign-free citations of AbelianDualityAndLiftingPartII are not read as a supplier while that roadmap is off main). No format note. One licence question is left for the human reviewers.

## C01 — The citations of AbelianDualityAndLiftingPartII without a section sign are not read as a supplier while that roadmap is off main, which is why the merge order omits it

The lines of needs of 3.10 and 3.12 (lines 1046 and 1113) and the Dependencies paragraph of Layer 3 (lines 1136 and 1143) write `AbelianDualityAndLiftingPartII 1.2; AbelianDualityAndLiftingPartII 3.5` and `… 3.9`, and the Conventions (lines 88–91) adopt that form for this one roadmap. The citations themselves hold: at the head of #9941 (f94006c) §1.2(e) states (UV) with "no class argument is used", §3.5(e) states (Mod), and §3.9 gives models over henselian pairs "with no named class".

What a reader loses is the dependency. I ran the content repository's check of the sections' needs on a copy of the README. With the text as it stands, the check reads no citation of AbelianDualityAndLiftingPartII while that roadmap is absent from the tree, and reports nothing; with `AbelianDualityAndLiftingPartII §§1.2 and 3.5` and `§§1.2 and 3.9` it reads that roadmap at #9941 and resolves all three sections. (With the roadmap present in the tree, both forms resolve to the same sections, so no edge is lost after it merges.) The description's merge order, built from those lines, accordingly lists every other supplier's pull request and not #9941, though its Dependencies paragraph says "the open pull requests that must merge first are in the merge order below".

The roadmap now has an open pull request, so the reason for the unsigned form is gone. Writing `AbelianDualityAndLiftingPartII §§1.2 and 3.5` in 3.10, `AbelianDualityAndLiftingPartII §§1.2 and 3.9` in 3.12, the same in the Dependencies paragraph, and dropping the second sentence of the Conventions bullet "Citations on the lines of needs", makes the supplier visible; the merge-order block of the description then gains `#9941 (AbelianDualityAndLiftingPartII)` before this pull request.

## C02 — FunctionFieldLeadingTermsPartIV names 3.10 in two places, not one

The Downstream consumers paragraph (lines 1155–1157) says that FunctionFieldLeadingTermsPartIV "names 3.10 only in the provenance of its assembly (its §5.14), which is no prerequisite". At the head of #9893 (622e470) that roadmap names "FunctionFieldLeadingTermsPartIII §3.10" in its §5.14 and again in its own list of downstream consumers, in the entry that opens "FunctionFieldLeadingTermsPartIII derives the torus class of 4.17 (a)". Neither is on a line of needs, so the point about prerequisites is right; only "only in the provenance" is not. A wording that is accurate: "names 3.10 only in prose (its §5.14 and its list of consumers), on no line of needs".

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 1.1(b) probe length | `m = 5`, `t = 1`, `G = ℤ/ℓ⁶`, `A = ℓG`, `β = ℓ·`, `κ = ev = id` | `ker β = ℓ⁴A = ℓ⁵G`; `len ker M = 1`; `6 = 5 + 1`; with `β = id`: `5 ≠ 6` | holds; `Probes.length` has the same hypotheses |
| 1.1(c), (d) | `G = ℤ/ℓ³`, `m = 2`; `up`, `down`, `up′` in coordinates | `len A = 2 = m`, `len G = 3`; `up′∘down(x, y) = (ax, ay)`; both are chain maps (`cx − b·dy`, `bax − dy`) | holds |
| 1.1(e), (f) Kummer levels | `X = ℤ`, `n = 2m` and `n = m + 1` | `ι = ℓ^(n−m)·`, image `= G[ℓ^m]`; multiple of `ℓ^m` iff `n ≥ 2m`; `ι(1) = ℓ` fails for `m ≥ 2` | holds |
| 1.1(g) shear | differentials on `W(F) ⫽ n` and `W_(1+n)(F) ⫽ n` | last component `n(x₂ − Φy₁) − g′y₁ + dy₂ = nx₂ − gy₁ + dy₂`; first `gx₁ − nΦx₁ = g′x₁` | holds |
| 1.2 scores | `ar = 0`, `geo = ℤ` in degree 0, `Φ = id` | twist `−ℓ^m` on `ℤ/ℓ^k`: `len H¹ = len H² = min(m, k)`, `H³ = 0`; net `m` at `k = m²` | holds; agrees with the Check of FunctionFieldLeadingTerms §5.16 |
| 1.3 layers and bases | `T = S = ℤ/ℓ^a`; `ℓ = 2`, `Q = T = ℤ/3`; `X = ℤ ⊕ ℤ/2`; `B = ℓℤ ⊂ ℤ` | `a = 0 − 0 + a`; `0 = 0 − 0 + 0`; `D = 2` for both bases; `δ = 1 ≤ 1`, `v_ℓ(ℓ) = 0 + 1` | holds; `stabilize`, `deep_basis` match |
| 2.4 precision and Gauss bounds | `p = 2`: `4X − 4`, `4X² − 2X`; `(1 − p⁵X, 1)`, `d = 2`; `A = (0)`, `w = 1`; `A = (p²)` | bounds `1`, `0`; `y(y − 1)` even; `gh_j = −p^(5j)`, `5j ≥ 6 − j`, value `−p⁵`; bound `0 ≠ 1`; cost `2`, not `1` | holds; `integrate` matches |
| 2.4(c) route | Newton step for `0 < j ≤ d` | right side precision `≥ 2d`, `v(j) ≤ d`, so `s_j` has `d`; coefficient `j < d` of `(s − 1)·den`: `d + C + b` | holds |
| 2.5 windows and Fredholm polynomials | `p = 2`, `V = T`, `M = 2`; potentials | entries at `(1, 0)`, `(−1, −1)`; `1 − X`, `1 − X/2`, bounds `−1`, `−2 ≥ −60`; `π(b′) − 3 ≥ δ(b′)` in both ranges | holds; `hor_cost` matches |
| 2.6(a) Dwork on windows (headline, in Lean) | `q = 2`, `d = 2`, `V = T`, `M = 2`; `q = 2`, `d = 1`, `ι` one point; `I = ∅`; `ι = ∅` | `tr A² = 1`, `Σt³ = 3 = 3·1`; `ΣV_ii(k) = ΣV_ii(−a)`; `0 = 0`; `q^d − 1 = 0` in `R`, `0 = 0` | holds; `trace_formula` matches |
| 2.6(a) general | `k_r = a_r − q·a_(r+1)` | `Σk_r q^r = (1 − q^d)a₀`; rotated sums divisible since `q` is a unit mod `q^d − 1`; `|a_r| ≤ c/(q − 1) < M` | holds |
| 2.6(b)–(d) | `V = 1`, `L = (1 − X/p, 1 − X)`; ghost identity | trace `p^d − 1`, `gh_d = 1 − p^(−d)`, `tr W^d = 1`, discrepancy `0`; both sides `−(p^d−1)T_M + p^d(p^d−1)T_N − (p^(2d) − p^d)g` | holds |
| 2.7 squares and window scores | `A = (p)`, `C = (1)`, `u = p·`, `v = id`, `k ≥ 2`; `x = α·c` | `v∘A = C∘u = p`; net `1 − 0 = v_p(p) − v_p(1)`; top gives `α·(diag − z_m·W_P)c` | holds; `win_score` matches |
| 2.8 horizon and determinant theorem (headline, not statable) | `m = 8`; `H = m = g = 1`; `L = (1 − X/p, 1 − X)`, `p = 2`, `m = 1` and `m = 0` | `β = 1`: `3 < 20`, `5 < 21`, `7 ≤ 32`; weight `1`; `L(3) = 1/4`, `v = −2 = −1 − m`; `L(2) = 0` | holds; `horizon`, `dwork` match |
| 3.9(a)–(c) single levels | exponents; `m = 1`, `m = 2` | `4(c + 2t) ≤ 12t < m`; `v_ℓD + δ ≤ t ≤ m`; `1 < 1` fails; no `t` with `12t < 2`, `1 ≤ t` | holds; `level`, `readScore` match |
| 3.9(e) readouts (headline, in Lean) | `X = Y = S = 0`; `S = ⊕_ℓ ℤ/ℓ`; `m = n²`, `t = n + nr`, `r = 1`, `n = 25` | `a = dν`; no rational with every `v_ℓ = 1`; `600 < 625`; `v_ℓa = len S − len tor X − len tor Y + v_ℓd + v_ℓν` | holds; `conclude`, `Readout` match |
| 3.10 input over the torus (headline, not statable) | constant `y² = x³ − x` over `𝔽₃`; zero family; step (6) | `#E = 4`, `vol = 16/3`, `L(1) = (4/3)/4 = 1/3`, predicted `1·1·(16/3)/16 = 1/3`; `1 = 1`; `(2Hm² − 1)g` cancels at `p` | holds; the instance of `GmKT` takes the twelve classes listed |
| 3.10 against its suppliers | level `k ≤ m²`, depth `j = Hm²`, `H > max(C, T)` | `C·k ≤ Cm² ≤ Hm²`; weights `p` on Lie, `1` on vector block as §3.7(e) of Part VI; `#Q = vol·p^((2j−1)g)` | holds |
| 3.12 forms | leads `(0, 1/p)` and `(0, −1/p)`; count of classes | same `v_ℓ` at every `ℓ`; `12 − 1 − 1 = 10` classes replaced by theorems, each opened at its home | holds |
| RD.6.100 (supplier addition) | `n = 1`, `q = 2`, `d = 2`, `U = T`, `M = 2`; `M = c = 1`, `d = 1`; `n = 2`, `U = 1` | `tr θ² = 1`, `Σu³ = 3`; `0 ≠ 1` at `c = (q − 1)M`; `1 = 1`; `N = q^d a₀ − a_d`; `q|a| ≤ qM − 2` | holds; transpose to 2.6(a) checked entrywise |
| Conventions witnesses | `X = ℤ`; `ℤ/12`; `gh_d(1, 1 − aX)` | `H¹(ℤ ⫽ n) = ℤ/n`, `δ(1) = −1`; `len₂ = 2`, `len₃ = 1`; `a^d` | true |
| C02 | FunctionFieldLeadingTermsPartIV at 622e470 | two mentions of "FunctionFieldLeadingTermsPartIII §3.10": in §5.14 and in its list of consumers | sentence inexact |

Downstream use: the torus class 3.10 (FunctionFieldLeadingTermsPartIV §4.17(a)), 12 clauses: family over the window of the line → FunctionFieldLeadingTerms §1.27(a), NeronModelsAndHeights §1.1(b); generic triple → FunctionFieldLeadingTerms §1.27(b); `Ш` → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; primary part → Mathlib `AddCommGroup.primaryComponent`; finite generation → Mathlib `Module.Finite`; height, regulator → NeronModelsAndHeightsPartII §3.3(b), (d); `IsL` → FunctionFieldLeadingTerms §1.26(a); lead → FunctionFieldLeadingTerms §1.3(a); rank → Mathlib `Module.finrank`; `vol` → NeronModelsAndHeights §3.4(c); the twelve classes → the sections 3.10 lists; `KT(f)` → FunctionFieldLeadingTermsPartIV §4.16(b).

Downstream use: Dwork's trace formula on windows 2.6(a), 8 clauses: ring map → Mathlib `RingHom`; finite `I`, `ι` → `Fintype`; Laurent matrix → Mathlib `LaurentPolynomial`; degree bound → hypothesis `hV` with `c < M`; window matrix → `windowMatrix`; units with power sums → `Rˣ` and `ht`; `V(t)` → `LaurentPolynomial.eval₂`; trace → `Matrix.trace`.

Downstream use: the determinant theorem 2.8(b), 9 clauses: `GW` → CrystalsAndSyntomicWindows §1.1(c); `V = P·E` → CrystalsAndSyntomicWindows §1.1(l); moments → 2.6(b) with CrystalsAndSyntomicWindows §1.1(e); frame → CrystalsAndSyntomicWindowsPartVI §1.1(a); `T(F, p^k)` → FunctionFieldLeadingTerms §5.16; WinCmp → CrystalsAndSyntomicWindowsPartVI §3.6(d), coefficients from CrystalsAndSyntomicWindows §1.1(d); score → 1.2(a); `v_p` → Mathlib `padicValRat`; weight → 2.5(d).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes (#9837 bf1adea) | yes | relative coordinates, `δ(y) = (0, −y)`, maps of fibres `(x, y) ↦ (ax, by)` |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (a) frames, (b) cupMod |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1 | yes | yes | exchange of fibres; frames |
| 1.2 | FunctionFieldLeadingTerms §5.16 | yes (#9842 8ed44a0) | yes | tame, twist, probe, test at level `ℓ^(m²)` |
| 1.3 | NeronModelsAndHeightsPartII §3.3 | yes (#9835 0cb9f20) | yes | (d) bases modulo torsion |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 3.10 | yes | yes | Newton's recurrence in 1.1(b); inversion cost |
| 2.5 | CrystalsAndSyntomicWindows §1.1 | yes (#9840 cb7d38b) | yes | (k) window `−j < i < j` |
| 2.5 | FunctionFieldLeadingTerms §3.10 | yes | yes | inversion cost |
| 2.6 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (c) `GW`, (d), (e), (j) supports |
| 2.6 | FunctionFieldLeadingTerms §§1.1 and 1.2 | yes | yes | ghost calculus; `gh_n Det(A) = −tr(A^n)` |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology §RD.6.100 | yes (this pull request) | yes | case `n = 1`, `c < M ≤ (q − 1)M` |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §§0.8, 2.3 and 3.6 | yes | yes | 2.3(b) squares; 3.6(d) WinCmp on slots |
| 2.7 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (f)(iv)–(vi), (vi) for `m ≥ 1` |
| 2.7 | FunctionFieldLeadingTerms §3.10 | yes | yes | (b) length of a square, cost `⌊n/2⌋` |
| 2.8 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (j), (l) |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | (d) |
| 2.8 | FunctionFieldLeadingTerms §1.3 | yes | yes | (c) growth bound at `c(1 + ℓ^m)`, `c = 1, p` |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | cup, goodness |
| 3.9 | AbelianDualityOnTori §2.6 | yes (#9832 63da615) | yes | (b) Splits, torsion and cokernel clauses |
| 3.9 | FunctionFieldLeadingTerms §3.10 | yes | yes | (a) kernel length at cost `n` |
| 3.10 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (b) principal ideal domain |
| 3.10 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes (#9807 50f0c0d) | yes | (g) class, (h) construction |
| 3.10 | CrystalsAndSyntomicWindowsPartV §2.2 | yes (#9838 61c392d) | yes | (e) |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §§1.1, 3.6 and 3.7 | yes | yes | 1.1(h); 3.7(e) for `j ≥ C·n` |
| 3.10 | AbelianDualityOnTori §2.6 | yes | yes | Splits |
| 3.10 | NeronModelsAndHeights §§1.1 and 3.4 | yes (#9780 5ba7b08) | yes | line and ends; volume, Check `16/3` |
| 3.10 | NeronModelsAndHeightsPartII §§1.1 and 3.3 | yes | yes | trace of a fibre; regulator `|det|` |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 | yes (#8864 f01f9a3) | yes | 2.3(a) `Ш` torsion |
| 3.10 | FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16 and 5.20 | yes | yes | 1.5 Check gives the fraction of the constant curve; 5.20(a) tame and length clauses |
| 3.10 | FunctionFieldLeadingTermsPartII §§3.9 and 4.13 | yes (#9869 88534f5) | yes | package fields match 3.9(c); (eventual), (kills) at depth `C·m²` |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §§1.1 and 3.7 | yes (#9849 435acd9) | yes | 1.1(h) `deep_b(j)`; 3.7(e) |
| 3.10 | FunctionFieldLeadingTermsPartIV §§4.16 and 4.17 | yes (#9893 622e470) | yes | `KT(f)`, torus class |
| 3.10 | AbelianDualityAndLiftingPartII 1.2; AbelianDualityAndLiftingPartII 3.5 | yes (#9941 f94006c) | yes | (UV), (Mod); see C01 |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes (#9802 4dbecf5) | yes | weak universality, no class argument |
| 3.12 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | (h) |
| 3.12 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | (e) "given the six inputs", kept as a hypothesis |
| 3.12 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | (g), `C = a + 2b + 2` |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | (a) |
| 3.12 | FunctionFieldLeadingTerms §§1.3, 2.7, 4.23 and 5.20 | yes | yes | 2.7(e) a class; 4.23(d) no hypothesis; 5.20(c) |
| 3.12 | FunctionFieldLeadingTermsPartII §§3.12 and 4.21 | yes | yes | (b) of each |
| 3.12 | CrystalsAndSyntomicWindowsPartVII §3.7 | yes | yes | no class argument |
| 3.12 | FunctionFieldLeadingTermsPartIV §§4.16 and 4.17 | yes | yes | |
| 3.12 | AbelianDualityAndLiftingPartII 1.2; AbelianDualityAndLiftingPartII 3.9 | yes (#9941 f94006c) | yes | 1.2(e) no class argument; 3.9 no named class; see C01 |

- Previous review (same head): it had no findings; its C01 and N01 are C01 here, its C02 is C02 here; none is repaired, the head being unchanged.
- Source locators checked: all 11 sampled sections against OAI26lib, 91 declaration names in 34 files found, 17 statements read against the README (among them `Probes`, `Probes.length`, `stabilize`, `deep_basis`, `integrate`, `hor_cost`, `trace_formula`, `match_teich`, `horizon`, `dwork`, `level`, `Readout`, `conclude`, `Family.KT`, `IsL`, the instance of `GmKT`, `GmKT.functionBSD`); OAI26TCD §1.1 p. 2 (line 50), §13.2 p. 63 (line 3134), §13.4 pp. 69–70 (lines 3447, 3468), [39] (line 3845); Dwo62 §2, printed pp. 19–20 (lines 602–615).
- Library declarations: 29 Mathlib names of the README elaborated with `#check` at the pin, no error; 7 Tau Ceti names read in their files (`relativeCoordinates`, `mapOfHomotopy`, `acyclic_mappingCocone_id`, `Matrix.eval_charpolyRev_eq_det_one_sub_smul`, `TauCeti.Dagger.weakCompletion`, `CochainComplex.bockstein` with its hypothesis `IsSMulRegular`, `Matrix.length_quotient_span_range_eq_addVal_det`). No window form of Dwork's trace formula in either library or in another roadmap.
- Cross-roadmap citations resolved: the 43 rows above at the heads named, and DivisorClassesOnSurfacesOverFiniteFields §5.3 at #8015 a9f7fc6; TransferToTheTorus is a package on the board, named in prose only.
- Automatic checks: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`; `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED); no check failed at this head.
- Elaboration: Suggested.lean gives two `sorry` warnings and nothing else; the four elaborated types carry every binder of 2.6(a) and 3.9(b), (e); `simp`, `rfl`, `simp_all`, `aesop`, `exact?`, `infer_instance`, `omega` close neither theorem. `core = true` is set.
- Overlap check: read FunctionFieldLeadingTerms, CrystalsAndSyntomicWindowsPartVI, FunctionFieldLeadingTermsPartII, FunctionFieldLeadingTermsPartIV, CrystalsAndSyntomicWindowsPartVII (the two other lists are empty); nothing shared: none of them defines probe pairs, run complexes, scores, Gauss bounds, window or horizontal matrices, or readouts, and what this roadmap takes from them (frames, tests, packages, `KT(f)`, deep conditions) it cites.
- Filed text: 11 sections compared (board issue 45412, §§1–11, with the end goal); departures: none. The citations of TransferToTheTorus §1(a), (c)–(e) follow that text to FunctionFieldLeadingTerms §§1.26, 1.27 and FunctionFieldLeadingTermsPartIV §§4.16(b), 4.17(a), which state it. The addition of §6 is §RD.6.100, stated with `c < (q − 1)M`, which contains the filed `M > c`. Added beyond it: 3.12, the Gauss-norm compatibility of 2.4(b), the Checks, the two Lean statements.

Source independence: README and Lean file compared by shared 7-word runs with 40 files (38 of OAI26lib, OAI26TCD, Dwo62) and the 11 sampled sections read beside their declarations; no prose shared: the longest runs are Lean code of `Readout`, `conclude` and `trace_formula` (see the human reviewers) and a title in the bibliography; largest share OAI26lib, 12 of 17 locator groups; contents compared with OAI26lib's folders: independent (its LeadingCoefficient folder is split between Layers 1 and 3, and the order is forced by 2.5 → 2.4, 2.6 → 2.5, 2.7 → 1.2, 2.8 → 2.7, 3.9 → Layer 1, 3.10 → 2.8).

Research link: 3.10 is the form over the torus of the one-primary-part theorem of Kato–Trihan (2003), as OpenAI (2026, OAI26TCD §§1.1, 13.2) attributes it; the formal development OAI26lib proves it from twelve classes. Layer 2 keeps Dwork's truncations (1962, §2) finite. Rests on the README's Provenance and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and fit tests for OAI26lib (github.com/openai/math at 25d68c0, not refereed), which carries all four headlines (`trace_formula`, `conclude`, `dwork`, the instance of `GmKT`). Field: arithmetic geometry. No cited author (OpenAI, Dwork, Kato–Trihan) matches CBirkbeck. Lowest rung: Mathlib `LaurentPolynomial`.

## Not verifiable

- KT03 (Invent. Math. 153): paywalled, recorded as uncertified; the README names it only as OAI26TCD prints it and no statement rests on its text.
- That the declarations behind Layers 1–2 and 3.9 are closed terms without class arguments: OAI26lib was read as text, not built.

## Source issues

- none

## For the human reviewers

- Licence: `Readout` in Suggested.lean has the name, binders and body of OAI26lib's `Readout` (LeadingCoefficient/ReadScore.lean); `readouts_at_every_prime` and `dwork_trace_formula_window` restate `conclude` (LeadingCoefficient/BirchSwinnertonDyer.lean) and `trace_formula` (DworkTrace/Affine.lean). The repository is under Apache 2.0.
