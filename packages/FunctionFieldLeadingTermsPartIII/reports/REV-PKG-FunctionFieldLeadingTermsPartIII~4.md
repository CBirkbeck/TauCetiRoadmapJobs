<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48656#issuecomment-8163492833 -->
Review (claude) of 3d10023

Verdict: needs_changes

**Source independence:** 16 passages compared with 3 sources (OAI26lib, OAI26TCD, Dwo62), none shared; largest share OAI26lib, 12 of 13 source-locator blocks in Layers 1–3; contents compared with OAI26lib's folders and with OAI26TCD's sections: independent. KT03 was not read (settled as uncertified).

**Research link:** The README and OpenAI (2026), OAI26lib's `KatoTrihan.lean` and BSD assembly, connect the torus input to function-field Birch–Swinnerton-Dyer. OAI26TCD §§1.1, 13.2 names Kato–Trihan's conditional theorem (2003). Dwork (1962), §2, supplies the characteristic-series background for the finite-window determinant argument.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's non-refereed source and fit. The field is arithmetic geometry, linked to function-field BSD. Dwork's Publications Mathématiques IHÉS 12 (1962) venue was read; Kato–Trihan's Inventiones Mathematicae 153 (2003) citation was checked in OAI26TCD. Native finite-group, matrix and p-adic algebra supplies the lowest layer.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) 3.12(b), 3.12(c) and the fourth headline count the class of cells among the classes "proved at their homes", but its owner states that the instance is not a target and that no section states it.

   A reader who takes 3.12 at its word, and FunctionFieldLeadingTermsPartIV in particular (the Downstream consumers, lines 1136–1137, say that 3.12 "lets it take the input with only the crystalline trace identity and the class of the sign"), would assemble the torus input from two hypotheses and find that a third is owned by nobody. In 3.12(b) (lines 1059–1068) the hypothesis for the twisted length test is "FunctionFieldLeadingTerms §5.20(c) with the instance of the class of cells that FunctionFieldLeadingTerms §2.7 proves through FunctionFieldLeadingTerms §2.25", and the route (lines 1083–1086) repeats that §2.7 "proves" the instance "in the route of its clause (e)". The same claim is in the Summary (lines 35–38: "only the crystalline trace identity … and the class of the sign remain as hypotheses"), in the guide to the layers (lines 58–59: "under the two that remain once their homes have proved the others"), in Scope ("the class of cells and its instance (§§2.7, 2.25)", line 1197) and in the contract from FunctionFieldLeadingTerms (lines 1288–1291).

   I opened `TauCetiRoadmap/FunctionFieldLeadingTerms/README.md` at the head of its open pull request (content PR 9842 at `8ed44a0`). Its §2.7(e) states the class of cells as a class ("for all primes `p`, `ℓ` with `ℓ ≠ p`, cells for `(p, ℓ)` exist", line 575); §5.20(c) (line 1498) derives the twisted length test from that class, as a hypothesis; and the Status paragraph of §2.7 (lines 647–649) now reads that the instance is "a known theorem, by the route above through 2.25, and not a target of this roadmap: no section states that the cells of a cut are cells for `(p, ℓ)`". Its Scope (line 1725) says the same: "The class of cells is stated and applied". The copy of that roadmap's design on the board, which the earlier rounds of this package read, has the sentence without the clause "and not a target of this roadmap …", so the repairs of those rounds were right for the text they had; the supplier has since narrowed what it claims. The nine other homes do state their theorems, and I re-read each: CrystalsAndSyntomicWindowsPartIII §1.1 and PartIV §3.4(h); PartVI §3.7(g); PartVII §3.7(e) ("takes no class argument"); AbelianDualityAndLiftingPartII §1.2(e) ("no class argument is used") and §3.9; FunctionFieldLeadingTermsPartII §§3.12(b) and 4.21(b); FunctionFieldLeadingTerms §4.23(d); DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(a).

   The smallest change that makes the text true: count the class of cells (FunctionFieldLeadingTerms §2.7(e)) as a hypothesis that remains. In 3.12(b) replace "with the instance of the class of cells that … §2.7 proves through … §2.25" by "given the class of cells (FunctionFieldLeadingTerms §2.7(e))", and state (b) and (c) as holding given the crystalline trace identity, the class of cells and, for (c), the class of the sign; say in the route that FunctionFieldLeadingTerms gives a route to the instance through §2.25 and states no section for it; and make the Summary, the guide to the layers, the Downstream consumers, Scope and the contract say "three" (or name the three) and "the route of its instance". Tested on the instance that refutes the present wording: with the class of cells as a hypothesis, §5.20(c) as its owner states it gives the class of the twisted length test, and steps (1)–(7) of 3.10 go through unchanged. The other repair, stating in this roadmap a section "the cells of a cut of the torus are cells for `(p, ℓ)`" with its route (FunctionFieldLeadingTerms is still a pull request, so the statement cannot be added there), is larger and is the author's choice. 3.12 is not in the filed text, so no filed statement or status changes.

**Summary.** The package needs one change: 3.12 and the fourth headline of the Summary say that only the crystalline trace identity and the class of the sign remain as hypotheses, but the roadmap that owns the class of cells now says that the instance of that class is not one of its targets and that no section states it, so a third hypothesis remains. Everything else withstood the review: the eleven sampled targets agree with their declarations in the formal library, every Check and the supplier addition were recomputed, the supplier sections were re-read at their current heads, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one finding (P2), two small corrections addressed to the port, and no format note.

## C01 — The Needs line of 2.6 cites the whole of Layer RD.6 where 2.6(a) uses one section, §RD.6.100.

This is the small correction of the previous round, which the repair answered as not actionable in the package; the reason holds and I do not reopen it. The route of 2.6 (line 625), the Layer 2 Dependencies (line 823), Scope and the contract all cite PadicDifferentialEquationsAndRigidCohomology §RD.6.100, the unit this package adds; the Needs line (lines 656–657) says "Layer RD.6 (its section on Dwork's trace formula for Laurent polynomials on windows)". On main the supplier's last unit of that layer is §RD.6.99 (README line 13364) and no text of it mentions RD.6.100, so the id cannot resolve before the unit is applied. For the port: once the unit is in the supplier, write `PadicDifferentialEquationsAndRigidCohomology §RD.6.100` on that line.

## C02 — Four citations of AbelianDualityAndLiftingPartII on the Needs lines of 3.10 and 3.12 and in the Layer 3 Dependencies carry no sign, and two of their ids (1.2 and 3.9) are also section numbers of this roadmap.

The previous finding asked for signs on three suppliers; two are signed now, and the third cannot be yet. I reproduced the repair's claim on a copy of the README with `§` before the four ids: the section check answers "AbelianDualityAndLiftingPartII §1.2: no roadmap has that name" and three more such lines, because that roadmap is still a package on the board (board pull request 48255, head `01471a9`) with no pull request in the roadmap repository. With the bare form the roadmap-level edge to AbelianDualityAndLiftingPartII is kept (it is read from lines 1027, 1093, 1114 and 1337), so the merge order is not affected, and I read its §§1.2(e), 3.5(e) and 3.9 at that head: they state what 3.10 and 3.12 use. What is at risk is the section-level reading once that roadmap is in the tree: `AbelianDualityAndLiftingPartII 1.2` and `AbelianDualityAndLiftingPartII 3.9` may then be read as this roadmap's own 1.2 and 3.9. For the port: as soon as AbelianDualityAndLiftingPartII has a pull request in the roadmap repository, write `AbelianDualityAndLiftingPartII §§1.2 and 3.5` and `AbelianDualityAndLiftingPartII §§1.2 and 3.9` on lines 1033, 1097–1098, 1121 and 1126, and delete the second sentence of the Conventions bullet "Citations on the lines of needs" (lines 84–86). I grade this a small correction and not a finding because the requested form is refused today and no supplier edge is lost; a maintainer who weighs it otherwise has the evidence here.

## Questions for the author

- FunctionFieldLeadingTerms' Scope says that its §§4.23 and 5.24 "give rationality and the length identity without" the class of cells. Could the class of the twisted length test (its §5.20(a), a statement about the frame of a condition) be derived from §5.24 (a statement about `Hⁱ_c(U_k̄, A[ℓ^n])`) without the class of cells? I did not find a section that makes that link, so R01 asks for the hypothesis; if such a section exists, citing it is the better repair.
- The merge order lists FunctionFieldLeadingTermsPartIV before this roadmap, while this README names it as a consumer of 3.10 and 3.12. Nothing here cites Part IV on a Needs line, so this package is not affected; the question is for whoever orders Part IV.

## Verified sound

### Previous findings and repairs

| earlier remark | repaired passage | status |
|---|---|---|
| F01, unsigned ids of three suppliers | 3.10 Needs now reads "FunctionFieldLeadingTermsPartII §§3.9 and 4.13; CrystalsAndSyntomicWindowsPartVII §§1.1 and 3.7"; 3.12 Needs "FunctionFieldLeadingTermsPartII §§3.12 and 4.21; CrystalsAndSyntomicWindowsPartVII §3.7"; the Layer 3 Dependencies have the same forms; the Conventions bullet names AbelianDualityAndLiftingPartII alone. The section check now reads both signed suppliers at their heads (output below). | partly repaired; the rest is C02, with the reason reproduced |
| C01, Layer RD.6 on the Needs line of 2.6 | unchanged: "PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (its section on Dwork's trace formula for Laurent polynomials on windows)" | not repaired; settled as not actionable in the package, the reason holds; carried as C01 for the port |

The repair changed only the two Needs lines, the Layer 3 Dependencies and one Conventions bullet (whitespace and signs). The pattern was searched in every Needs line and Dependencies paragraph: no other unsigned id of another roadmap, no id list broken across a line after a roadmap's name. No maintainer notes were supplied.

### Principles

No route-specific shortcut (the characteristic prime, arbitrary commutative rings in 2.6(a), torsion groups not assumed finite in 3.9(e) are all kept); no re-planned roadmap (families, L-fractions, leads, frames, squares and the window comparison are cited, not restated); supply runs downward only; statements in the roadmap's own words; proof routes are mathematics, not procedures; no admitted data, no `set_option`, no machine path, no pull-request number in the README, the Lean file, the manifest or the addition. `metadata.toml` has `topic = "math.NT"` and `core = true`.

### Source sample

All eleven sampled targets were compared with the formal library at commit `25d68c0` (files under `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`, fetched from the publisher's repository; line numbers are those of each file's extraction).

| target | declarations opened | result |
|---|---|---|
| 1.1 | `LeadingCoefficient/Probe.lean`: `Probes` (27–31), `Probes.length` (63–73), `length_reduction` (126–130); `ProbeLES.lean`: `kill` (53), `β` (58–59), `probes` (77–79), `reduction` (90–93); `Shear.lean`: `Wt` (26), `shear` (32–36), `compare` (51–54) | four fields of a probe pair; `4*t < m`, `ℓ^t • a ∈ k.range`, `len ℓ M.ker ≤ t`; `len ℓ A < m`; Bockstein with the minus sign; `0 < m`, `2*m ≤ n`; shear `x₂ − Φy₁`; `NeZero n`. Agree. |
| 1.2 | `Score.lean`: `Profile` (23–27), `net` (29), `runCx` (31), `Score` (34–36); `ScoreFiber.lean`: `run_shift` (50–53), `tame_score` (103–104) | profile fields `H⁰`, `H⁴`, Euler relation; range `0 < k ≤ m²`; shift is a bijection of sets (`Nonempty (… ≃ …)`); `0 < m`. Agree. |
| 1.3 | `Layer.lean`: `stabilize` (30–40); `Bases.lean`: `len_layer_tor` (35–36), `rawDet` (167), `deep_basis` (175–183) | `c + t < m`, the two-case hypothesis, the three conclusions; bound `c·r` and the valuation identity. Agree. |
| 2.4 | `DworkTrace/Val.lean`: `Prec` (19) and lemmas to `coe_dvd` (91); `Poly.lean`: `Bound` (23), `exists_bound` (75), `eval` (84), `integrate` (96–100); `Weighted.lean`: `char_bound` (34–37), `weighted_inv` (55–61) | `x ≠ 0 → n ≤ v(x)`; coefficient bound `n + j`; precision `3d − j`, conclusion `C + d`; `w j ≤ 0`, `+1`; cap `≤ r`, `0 ≤ r`, `det ≠ 0`. Agree. |
| 2.5 | `Matrix.lean`: `Coefs`, `winMat` (26–27), `hor` (29–30); `Window.lean`: `Dagger` (30–31), `fro`, `floorCost` (81–82), `fred`, `fred_bound` (100–101), `Columns` (106–108), `weight` (110), `hor_cost` (127–134) | entry `a − p·b`; `c*n < |k|`; `−4·#(I × win 4b)`; `floorCost I (c+1)`; `e i ≤ 1`, `diag i = p^e i`; `floorCost I b − 1 − M/b + n`. Agree. Dwo62 §2 (printed pp. 19–20, extraction lines 602–615) defines the characteristic series as the common limit of determinants of truncations: as the Counterparts paragraph says. |
| 2.6 | `Affine.lean`: `trace_formula` (161–172); `Teich.lean`: `Rate`, `Rate.dagger` (100–103), `TeichMoment` (151–154), `match_teich` (156–158); `Compare.lean`: `Match` (24–26), `cross` (59–64) | `c < M`, `1 < q`, `0 < d`, power sums for every `k : ℤ`, product over `List.range d`; `c*n < M`; loss `n/3`. Agree. |
| 2.7 | `Square.lean`: `LangSES` (88), `profile_square` (141–152); `WinScore.lean`: `Horizon` (81–85), `win_score` (87–89) | costs `k/2`; `B` at `M/2` with weights `1`; costs `m²/2`; `0 < m`. Agree. |
| 2.8 | `Horizon.lean`: `horizon` (120–125); `Determinants.lean`: `weight_tags` (26), `dwork` (42–49) | `∀ᶠ m, ∀ M ≤ H·m²`, both matchings; `∀ᶠ H, ∀ᶠ m, ∀ F`; weights `(p, 1)`; `(2(Hm²) − 1)·g`. Agree. |
| 3.9 | `Level.lean`: `level` (170–198); `ReadScore.lean`: `Readout` (82–87), `readScore` (89–103); `BirchSwinnertonDyer.lean`: `single_prime` (28–31), `conclude` (61–69) | every hypothesis of (a) including `c ≤ t`, `12*t < m`; the six premises of the readout; `Module.Finite ℤ Y`, `Splits`; `Finite … ∨ R = r`; the product formula. Agree. |
| 3.10 | `KatoTrihan.lean`: the instance (89–133), `wild` (41–60), `allPrimes` (64–84); `LFunctions/KT.lean`: `Family.leading` (25–27), `Family.KT` (29–35), `GmKT` (37–38); `LFunctions/L.lean`: `traceSum`, `IsL` (28–32) | twelve class arguments, counted; `H > max C T`; goodness from `Depth.Package.eventual`; volume positivity from `gd.card`; `conclude` applied with `ShaOpen.torsion`. Agree. |
| 3.12 | the same instance and `conclude`; the ten homes re-read (R01) | (a) uses `val_abs` (`Bases.lean` 170–173): `v_ℓ|q| = v_ℓ(q)`. (b), (c): see R01. |

OAI26TCD: §1.1, printed p. 2 (line 50); §13.2, p. 63 (lines 3134–3136, "[39, pp. 537, 541]"); §13.4, pp. 69–70 (lines 3447, 3467–3468); reference [39], p. 77 (line 3845). All as the Provenance section says. The author flagged no locator as unverified.

### Adversarial computations

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, ghost sign | `L = (1, 1 − aX)`; `det(1 − X·A)`, `A = (a)` | `X·L′/L = aX/(1 − aX)`, so `gh_d = a^d`; for the determinant `gh_d = −a^d = −tr(A^d)` | consistent with FunctionFieldLeadingTerms §§1.1(b), 1.2 | none |
| 1.1(b) probe length | `m = 5`, `t = 1`, `G = ℤ/ℓ⁶`, `β = ℓ·`; control `β = id` | `ker β = ℓ⁴A = A ∩ ℓ⁵G` (order `ℓ`); `len ker M = 1`; `6 = 5 + 1`. Control: `5 ≠ 6` and the kernel condition fails | holds; control excluded | none |
| 1.1(b) side conditions | `(m, t) = (3, 1)` and `(2, 1)` | `2t + m < 2m`: `5 < 6`, `4 < 4`; `2m − t ≥ m + 2t`: `5 ≥ 5`, `3 ≥ 4` | as the Check says | none |
| 1.1(c) reduction | `G = ℤ/ℓ³`, `m = 2` | `len A = 2 = m`, `len G = 3` | strict inequality needed | none |
| 1.1(d) maps | `up(x, y) = (x, by)`, `down(x, y) = (ax, y)`, `up′(x, y) = (x, ay)` | `d∘up = up∘d`: second components `cx − b·dy` both sides; `d∘down`: `(a·dx, cx − dy)` both sides; `up′∘down = (ax, ay)` | chain maps; composite is `a` | none |
| 1.1(d) on `X = ℤ`, `a = b = 2` | degree 0 | `up = id`, `down = 2·`: image `ℤ`, kernel `0` | not degreewise exact, as the Check says | none |
| 1.1(e) on `ℤ` | `n = m + 1`, `m ≥ 2`; `n = 2m` | `ι(1) = ℓ ∉ ℓ^m·ℤ/ℓ^n`; at `n = 2m`, `ι(a) = ℓ^m a` | `2m ≤ n` needed | none |
| 1.1(g) shear | general `((x₁, x₂), (y₁, y₂))` | second component after the shear: `n(x₂ − Φy₁) − (1 − (1+n)Φ)y₁ + dy₂ = nx₂ − (1 − Φ)y₁ + dy₂`; first: `(1 − Φ)x₁ − dx₂ − Φ(nx₁ − dy₁) = (1 − (1+n)Φ)x₁ − d(x₂ − Φy₁)`; class of `δa`: `((0, res x), (−res x, 0))`, then `((0, 0), (0, res x))` | intertwines; signs agree | none |
| 1.2(c) twisted unit frame | `geo = ℤ`, `Φ = id`, level `k` | `H¹(R_k) = (ℤ/ℓ^m)[ℓ^k]`, `H² = (ℤ/ℓ^m)/ℓ^k`, both of length `min(m, k)`, `H³ = 0`; net `min(m, k)`; at `k = m²`: `m` | profile and score `m` | none |
| 1.3(a) | `T = S = ℤ/ℓ^a`, `Q = 0`; Prüfer group; `ℓ = 2`, `Q = T = ℤ/3` | `a = 0 − 0 + a`; Prüfer: `len T[ℓ^m] = m > t` and `S[ℓ^∞]` infinite; second prime: `0 = 0 − 0 + 0` | holds; trigger excludes the infinite case | none |
| 1.3(c), (d) | `X = ℤ ⊕ ℤ/2`, `h = 2ac`; `B = ℓℤ ⊂ ℤ` | `D = 2` for both bases; `δ = 1 ≤ c·r = 1`, `v_ℓ(ℓ) = 0 + 1` | holds | none |
| 2.4(b) | `p = 2`, `P = 4(X − 1)`; `Q = 4X² − 2X` | best bound of `P`: `min(2, 2 − 1) = 1`; `P(1) = 0`; best bound of `Q`: `min(1 − 1, 2 − 2) = 0`, values `y(y − 1)` even on `x = y/2` | zero branch needed; no converse | none |
| 2.4(b) and the Gauss norm | radius `p` | `‖a_j‖·p^j ≤ p^(−n)` iff `v(a_j) ≥ n + j` | the Compatibility bullet holds | none |
| 2.4(c) | `R = (1 − p⁵X, 1)`, `d = 2`; `R = (1 − pX, 1)` | `gh_j = −p^(5j)`, `5j ≥ 6 − j`; value `−p⁵`, `5 ≥ 2`. Control: precision `1 < 2`, and `1 < 5` at `j = 1` | holds; control violates the hypothesis | none |
| 2.4(d), (e) | `A = (0)`, `w = 1`; `A = (p²)`, `w = 2`, `r = 2`; general cofactor | bound of `1` is `0 ≠ 1`; cost `2`, not `1`; cofactor precision `Σw − (w_i + t_i − t_j) ≥ Σw − r` | hypotheses needed; telescoping correct | none |
| 2.5(c) | `p = 2`, `V = T`, `M = 2` | window `{−1, 0, 1}`, entries at `(1, 0)`, `(−1, −1)`; `fred = 1 − X`, `1 − X/2`; bounds `−1`, `−2 ≥ −60`; in general `2π(b′) − π(a) − 2 ≥ δ(b′) + π(b′) − π(a) + 1` iff `π(b′) − 3 ≥ δ(b′)`: `−3 ≥ −4` or `1 ≥ 0` | holds | none |
| 2.5(d), (e) | `P = id`, `V = P·diag(1, p)`, `u = p⁻¹`; `u = 1` | `e = (1, 0)`, `diag = (p, 1)`; with `u = 1`: `1 = p^(e₂+1)` impossible; cap `0 + 1 + ⌊M/b⌋ − 0 = r` | the weights of 2.8(b) and of CrystalsAndSyntomicWindowsPartVI §3.7(e) | none |
| 2.6(a), headline | `q = 2`, `d = 2`, `V = T`, `M = 2`; `q = 3`, `V = T + T⁻¹`, `M = 2`, `d = 1, 2`; `q = 3`, `V = T²`, `M = 3`, `d = 1`; empty family | `tr(A²) = 1`, sum `3 = 3·1`; `tr A = 0 = Σ(t + t⁻¹)` over `±1`; `tr(A²) = 0 = Σ(t⁴ + t² + t⁻² + t⁻⁴)` over eighth roots of unity; `tr A = 1`, `Σ t² = 2 = 2·1`; empty family forces `q^d − 1 = 0` in `R`, both sides `0` | holds | none |
| 2.6(b), (c) | `V = 1`, `L = (1 − X/p, 1 − X)`; `M = 0` | trace `p^d − 1`; `gh_d = 1 − p^(−d)`; `tr(W^d) = 1`; discrepancy `0` for `M ≥ 1`, `1 − p^d` (valuation `0`) at `M = 0` | matching needs `c·n < M` | none |
| 2.6(d) | coefficient of `g` | `p^d − p^(2d) = −p^d(p^d − 1)`; `v₃(72) = 2 = d` | identity correct | none |
| 2.7(b) | `A = (p)`, `C = (1)`, `u = p·`, `v = id`; `A = diag(p, 1)`, `C = diag(1, p)` with `vA = Cu` | net `1 − 0 = 1`; in the `2 × 2` case `H⁰` and `H²` both have length `1` or both `0` according as `p` divides `c ≡ v₂₁`, net `0 = 1 − 1` | agrees with FunctionFieldLeadingTerms §3.10(b) | none |
| 2.8(a) | scalar `P = V = 1`, `e = 1`, `M ≥ 2`; `m = 8` | `det A = (p − z)p^(2M−2)`, `det B = 1 − z`: difference `2M − 2 − m`; horizon `(−1 − m) + (2M − 1)`, equal; `β = 1`, `5 < 21`, `7 ≤ 32` | identity and inequalities hold | none |
| 2.8(b), headline | `H ≥ 2(c + 1)`; `g = 0` | `c·m² < (c + 1)m² ≤ ⌊Hm²/2⌋`; weight `(2Hm² − 1)g`; `g = 0`: score `0` | quantifiers eventual in `H`, then `m` | none |
| 3.9(d) | `m = n²`, `t = n(1 + r)`; `r = 1`, `n = 25`; `m = 1, 2` | `12t < m` iff `n > 12(1 + r)`: `600 < 625`; no `t` at `m = 2` | content is in all large `m` | none |
| 3.9(e), headline | `X = ℤ/4`, `Y = 0`, `S = ℤ/9`, `d = 1`, `ν = 2`, `r = R = 0` | `a = 9/2`; at `2`: `u = −1 − 1 = −2 = 0 − 2 + 0`; at `3`: `2 = 2`; elsewhere `0 = 0`. `S = ⊕_ℓ ℤ/ℓ`: no rational has `v_ℓ = 1` for all `ℓ` | holds; infinite torsion excluded | none |
| 3.10, step (6) | `[ℓ = p]` term | `(v(a) + Rm + (2Hm² − 1)g) + len tor Y − (v(vol) + (2Hm² − 1)g) − mr` | cancels; agrees with `#Q = vol·p^((2j−1)d)` of FunctionFieldLeadingTermsPartII §4.13(a) | none |
| 3.10, constant curve | `E` over `𝔽_p`, `#E = p + 1 − a` | numerator and denominator at `1`: `#E/p`, `#E`; lead `(0, 1/p)`; predicted `1·1·(#E²/p)/#E² = 1/p`; `16/3` for `y² = x³ − x` over `𝔽₃` | agree | none |
| 3.12(a) | `a = ±1/p` | same `v_ℓ` at every prime | only the sign class separates them | none |
| 3.12(b), (c) | the ten homes | nine state theorems; FunctionFieldLeadingTerms §2.7 says the instance of the class of cells is not a target | overclaim | R01 |
| Addition §RD.6.100 | `n = 1`, `q = 2`, `U = T`, `d = 2`, `M = 2`; `M = c = 1`, `d = 1`; `n = 2`, `U = 1` | `θ`: `T ↦ T`, `T⁻¹ ↦ 1`, `1 ↦ 0`, `tr θ² = 1`, right side `3`; boundary: `0 ≠ 1`; two variables: `1 = 1`; in general `q|a| ≤ c + M − 1 < qM`, `N = (q^d − 1)a₀`, `|a_r| ≤ c/(q − 1) < M` | holds; strictness sharp | none |
| Addition against 2.6(a) | `U_ij(T) = f(V_ji)(T⁻¹)`, `u = t⁻¹` | `Θ[(i,a),(j,b)] = U_ij(qa − b) = f V_ji(b − qa) = A[(j,b),(i,a)]`; products are transposes | 2.6(a) is the case `n = 1` | none |

### Library, ownership and the addition

Declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): `CochainComplex.mappingCocone.relativeCoordinates` (TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/Relative.lean:55), `mapOfHomotopy` (…/Homotopy.lean:47), `acyclic_mappingCocone_id` (…/Basic.lean:238), `Matrix.eval_charpolyRev_eq_det_one_sub_smul` (TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean:172), `TauCeti.Dagger.weakCompletion` (TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean:222, a subalgebra, with no Laurent coefficients or evaluation), `CochainComplex.bockstein` (TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.lean:77); `HomotopyCategory.mappingConeCompTriangleh_distinguished` (Mathlib/Algebra/Homology/HomotopyCategory/Triangulated.lean:179), `CochainComplex.mappingCocone` (…/MappingCocone.lean:36), `Polynomial.gaussNorm_mul` and `isNonarchimedean_gaussNorm` (Mathlib/RingTheory/Polynomial/GaussNorm.lean:281, 175), `Padic.valuation_ratCast` (Mathlib/NumberTheory/Padics/PadicNumbers.lean:1077), `AddSubgroup.index_range_nsmul` (Mathlib/GroupTheory/IndexNSmul.lean:39), `Submodule.natAbs_det_basis_change` (Mathlib/LinearAlgebra/FreeModule/Finite/CardQuotient.lean:85), `FiniteField.sum_pow_units` (Mathlib/FieldTheory/Finite/Basic.lean:290), `WittVector.instIsDomain` (Mathlib/RingTheory/WittVector/Domain.lean:113), `LaurentPolynomial.eval₂` (Mathlib/Algebra/Polynomial/Laurent.lean:532), `Matrix.adjugate_apply`, `Matrix.mul_adjugate` (Mathlib/LinearAlgebra/Matrix/Adjugate.lean:193, 263), `Matrix.charpolyRev` (Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean:290), `Module.Basis.det` (Mathlib/LinearAlgebra/Determinant.lean:592). None of them states either headline; no pinned declaration gives a finite trace identity on a Laurent window or a readout. The four names the README gives as its own (`windowMatrix`, `dwork_trace_formula_window`, `Readout`, `readouts_at_every_prime`) are declared in `Suggested.lean`.

The addition: the supplier's layer heading is "Layer RD.6: Traces, conductors, Fourier transform and weights" (README line 11013 on main), its last unit is `### RD.6.99` (line 13364), followed by `### Examples`; the id RD.6.100 is free and mentioned nowhere in the supplier. The unit has the supplier's form (Theorem, Hypotheses, Proof sketch, Needs, Checks), cites no source, and its proof sketch derives the statement from the definitions; it is general (any commutative ring, `n` variables) and is not shaped by this consumer. §§RD.6.23 and RD.6.26 are cohomological statements on dagger algebras and do not contain it; a search of the roadmaps on main and at the open heads for a trace formula on windows of Laurent polynomials found no other owner. The supplier's `Suggested.lean` carries no signatures for RD.6, so no declaration is owed. It carries no record line and no gap.

Overlap check: read FunctionFieldLeadingTerms (PR 9842), CrystalsAndSyntomicWindowsPartVI (PR 9837), FunctionFieldLeadingTermsPartII (PR 9869), CrystalsAndSyntomicWindowsPartV (PR 9838), CrystalsAndSyntomicWindowsPartVII (PR 9849); the other two lists are empty. Shared objects and owners: fractions, leads, L-fractions, families, inversion cost, the twisted length test — FunctionFieldLeadingTerms; frames, squares, slots and the window comparison — CrystalsAndSyntomicWindowsPartVI; the arithmetic and depth packages — FunctionFieldLeadingTermsPartII; the crystalline trace identity — CrystalsAndSyntomicWindowsPartV; deep conditions and tails — CrystalsAndSyntomicWindowsPartVII. This roadmap cites each and owns probe pairs, scores, the window estimates, readouts and the torus statement for the window of the line. No open pull request changes this roadmap, drops an id it cites, or adds RD.6.100.

### Supplier citations

Read at: FunctionFieldLeadingTerms PR 9842 `8ed44a0`; FunctionFieldLeadingTermsPartII PR 9869 `ccd0601`; CrystalsAndSyntomicWindows PR 9840 `aac8f86`; PartIII PR 9802 `a0af173`; PartIV PR 9807 `50f0c0d`; PartV PR 9838 `513efd4`; PartVI PR 9837 `bf1adea`; PartVII PR 9849 `01b9836`; NeronModelsAndHeights PR 9780 `5ba7b08`; NeronModelsAndHeightsPartII PR 9835 `80f6899`; AbelianDualityOnTori PR 9832 `149600b`; DivisorClassesOnSurfacesOverFiniteFieldsPartIII PR 8864 `f01f9a3`; AbelianDualityAndLiftingPartII board PR 48255 `01471a9`; PadicDifferentialEquationsAndRigidCohomology on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1 | yes | yes | fibre coordinates `d(x, y) = (dx, fx − dy)`, `δ = −H(ι)`, maps of fibres, exchange of fibres; frames, goodness, cupMod |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1; FunctionFieldLeadingTerms §5.16 | yes | yes | tame, twist, probe `1 + ℓ^m`, passing with value at level `ℓ^(m²)` |
| 1.3 | NeronModelsAndHeightsPartII §3.3 | yes | yes | clause (d): `M/tors`, bases, regulators |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 3.10 | yes | yes | Newton: `(n+1)s_(n+1) = Σ gh_(i+1)s_j`; inversion cost |
| 2.5 | CrystalsAndSyntomicWindows §1.1; FunctionFieldLeadingTerms §3.10 | yes | yes | clause (k), window `−j < i < j` |
| 2.6 | CrystalsAndSyntomicWindows §1.1; FunctionFieldLeadingTerms §§1.1 and 1.2 | yes | yes | clauses (c), (d), (e), (j); `gh_n(Det A) = −tr(Aⁿ)` |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology Layer RD.6 | yes (layer); the section is the addition | yes | C01 |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §§0.8, 2.3 and 3.6; CrystalsAndSyntomicWindows §1.1; FunctionFieldLeadingTerms §3.10 | yes | yes | §3.6(d): top rule with `a_W`, bottom with `V`, weights `1`, size `⌊m/2⌋`; (f)(iv)–(vi) with `m ≥ 1`; §3.10(b) with costs `⌊n/2⌋`, no lift of `u`, `v` |
| 2.8 | CrystalsAndSyntomicWindows §1.1; CrystalsAndSyntomicWindowsPartVI §3.6; FunctionFieldLeadingTerms §1.3 | yes | yes | (j) common support of a matrix; (l) `E = diag(1, p)`; §1.3(c) for a nonzero `c`, used at `c = 1, p` |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1; AbelianDualityOnTori §2.6; FunctionFieldLeadingTerms §3.10 | yes | yes | Splits: onto, kernel `n`-divisible within itself |
| 3.10 | FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16 and 5.20 | yes | yes | `IsL` sums over morphisms `Spec 𝔽_(pⁿ) → U`; families over the window of the line; sign class for every abelian scheme over `𝕋_p`; §5.20(a) (tame) and (length) |
| 3.10 | FunctionFieldLeadingTermsPartII §§3.9 and 4.13 | yes | yes | package fields; `Good` with `#Q = volume·p^((2j−1)d)`; (eventual), (kills) at depth `C·m²` by `ℓ^⌊√m⌋` |
| 3.10 | CrystalsAndSyntomicWindows §1.1; PartIV §3.4; PartV §2.2; PartVI §§1.1, 3.6 and 3.7; PartVII §§1.1 and 3.7 | yes | yes | §3.7(e) of PartVI: one `C`, all `n > 0`, `j ≥ C·n`, weights `p` on `I_Lie`, `1` on `I_vec`; PartVII §3.7(e): one `C`, tails of `deep_b(j)` |
| 3.10 | AbelianDualityAndLiftingPartII 1.2; AbelianDualityAndLiftingPartII 3.5 | yes, board | yes | (UV) over a principal ideal domain; (Mod), clause (e); C02 |
| 3.10 | AbelianDualityOnTori §2.6; NeronModelsAndHeights §§1.1 and 3.4; NeronModelsAndHeightsPartII §§1.1 and 3.3; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 | yes | yes | `Line_p`; volumes with the Check `16/3`; fitted Frobenius polynomial; (a) `Ш` torsion |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1; PartIV §3.4; PartV §2.2; PartVI §3.7; PartVII §3.7 | yes | yes | §3.4(h) from weak universality; §3.7(g) with `C = a + 2b + 2`; trace identity "given the six inputs" |
| 3.12 | FunctionFieldLeadingTermsPartII §§3.12 and 4.21 | yes | yes | (b) of each: the class holds |
| 3.12 | AbelianDualityAndLiftingPartII 1.2; AbelianDualityAndLiftingPartII 3.9 | yes, board | yes | (Mod) "with no named class" |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | clause (a) |
| 3.12 | FunctionFieldLeadingTerms §§1.3, 2.7, 2.25, 4.23 and 5.20 | yes | no, for §2.7 | §4.23(d) and §5.20(c) as cited; §2.7 does not state the instance of the class of cells: R01 |
| Addition RD.6.100 | PadicDifferentialEquationsAndRigidCohomology §RD.6.6 | yes, main | yes | the identity `θ(σ(a)v) = a·θ(v)` that defines a Dwork operator |

The dependency check returned:

```text
depcheck: 163 roadmaps, 1103 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); FunctionFieldLeadingTerms (#9842 at 8ed44a0); NeronModelsAndHeightsPartII (#9835 at 80f6899); CrystalsAndSyntomicWindows (#9840 at aac8f86); AbelianDualityOnTori (#9832 at 149600b); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 513efd4); NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartVII (#9849 at 01b9836); FunctionFieldLeadingTermsPartII (#9869 at ccd0601); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173)
sections: 0 finding(s) against 40d2a395b487 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. Every section has a Needs line; no Needs paragraph holds a forward pointer or a remark; every layer ends with Examples and Dependencies. TransferToTheTorus and FunctionFieldLeadingTermsPartIV are named only as planned and as a consumer, never on a Needs line.

### Lean acceptance test, headlines and downstream use

`lake env lean` on `Suggested.lean` from the pinned checkout: two warnings, `declaration uses 'sorry'` at 59:8 and 90:8, nothing else; no Tau Ceti import. The elaborated types of the four declarations keep every binder (`[CommRing S]`, `[CommRing R]`, `[Fintype I]`, `[DecidableEq I]`, `[Fintype ι]`, `1 < q`, `c < M`, `0 < d`, the support and power-sum hypotheses; `[AddGroup.FG X]`, `[AddGroup.FG Y]`, `IsAddTorsion S`, the finite `ℓ₀`-part, the three positivities, the eventual readout) and agree with README 2.6(a), 3.9(b) and 3.9(e) in generality. The one-tactic probe was run on both admitted theorems with `rfl`, `simp`, `infer_instance` and `aesop`: all eight attempts fail (`rfl` and `infer_instance` do not apply, `simp` leaves the trace goal and makes no progress on the readout conclusion, `aesop` fails after exhaustive search). Neither restates a definition, mirrors a Check or treats a boundary case: no padding.

| headline (Summary) | treatment | assessment |
|---|---|---|
| Readouts at every prime, 3.9(e) | `readouts_at_every_prime`, with `Readout` | stated on native carriers |
| Dwork's trace formula on windows, 2.6(a) | `dwork_trace_formula_window`, with `windowMatrix` | stated on `LaurentPolynomial` over arbitrary commutative rings |
| Determinant theorem at `p`, 2.8(b) | named in the module docstring as not statable | frames, scores, the window comparison relation, coefficients and Teichmüller evaluation on the weak completion are in neither pinned library; the reason holds |
| Input over the torus, 3.10 and 3.12 | named in the module docstring as not statable | families, Néron models, `Ш`, heights, volumes and the twelve classes are in neither pinned library; the reason holds |

Downstream use: readouts at every prime, 7 clauses: `X`, `Y` finitely generated → Mathlib `AddGroup.FG`; `S` torsion → `IsAddTorsion`; one finite primary part → `AddCommGroup.primaryComponent`; positive `a`, `d`, `ν` → hypotheses of 3.9(e); the level readout → 3.9(b), `Readout`; eventually in `m` at each prime → `Filter.atTop`; conclusion → `readouts_at_every_prime`.

Downstream use: Dwork's trace formula on windows, 6 clauses: ring map and Laurent matrix → Mathlib `LaurentPolynomial`, `eval₂`; window matrix → `windowMatrix`; degree bound `c < M` → 2.6(a); units with the power sums → 2.6(a), instance 2.6(b); ordered product → 2.6(a); identity → `dwork_trace_formula_window`, proved from the addition §RD.6.100.

Downstream use: the input over the torus (the statement FunctionFieldLeadingTermsPartIV is to consume), 10 clauses: family → FunctionFieldLeadingTerms §1.27; L-fraction and lead → its §§1.26, 1.3; `Ш` and its torsion → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2, 2.3; height and regulator → NeronModelsAndHeightsPartII §3.3; volume → NeronModelsAndHeights §3.4; score at `p` → 2.8(b) with CrystalsAndSyntomicWindowsParts IV–VII; scores at `ℓ ≠ p` → 1.2(c) with FunctionFieldLeadingTerms §§5.16, 5.20(a); readout data → FunctionFieldLeadingTermsPartII §§3.9, 4.13 and 3.9(c); conclusion → 3.9(e); the reduced hypotheses of 3.12 → nine homes as cited, and for the class of cells no provider (R01).

### Filed text, independence, scope

All eleven numbered sections of board issue 45412 were set beside the package, statement by statement (hypotheses, constants `4t < m`, `12t < m`, `3d − j`, `⌊n/3⌋`, `⌊m²/64⌋`, `(2Hm² − 1)g`, quantifier order, statuses T1/T2, the twelve classes): §§1–9 are 1.1–3.9, reworded; §10 is 3.10, with the families and L-fractions cited at FunctionFieldLeadingTerms §§1.27 and 1.26 as an earlier repair recorded (`corrected: F01`, `corrected: F02`), which I checked against those findings; §11 is the Provenance section. The end goal of the filed "Why it matters" opens the Summary. Beyond the filed text the package has 3.12, the Dwo62 comparison, the Lean signatures and the Checks; R01 concerns 3.12 only.

Filed text: 11 sections compared; departures: none.

The wording of the eleven sampled targets and of five further passages (the two theorem docstrings of `Suggested.lean`, the Counterparts paragraph of 2.5 against Dwo62 §2, the Provenance paragraph against OAI26TCD §1.1 and against its §13.4) was put beside the sources: the source is Lean code with one-line comments, and no sentence of the roadmap follows a source sentence; the longest shared run is under ten words and is forced vocabulary. The layers do not follow a source's contents: Layer 1 and Layer 3 both draw on the library's `LeadingCoefficient` folder and Layer 2 on `DworkTrace`, and the order is forced by the Needs lines (1.2 needs 1.1(g); 2.5 needs 2.4; 2.6 needs 2.5; 2.7 needs 1.2 and 2.5; 2.8 needs 2.4–2.7; 3.9 needs Layer 1; 3.10 needs 2.8 and 3.9). No table, figure or data is taken over.

Source independence: 16 passages compared with 3 sources (OAI26lib, OAI26TCD, Dwo62), none shared; largest share OAI26lib, 12 of 13 source-locator blocks in Layers 1–3; contents compared with OAI26lib's folders and with OAI26TCD's sections: independent. KT03 was not read (settled as uncertified).

Research link: The README and OpenAI (2026), OAI26lib's `KatoTrihan.lean` and BSD assembly, connect the torus input to function-field Birch–Swinnerton-Dyer. OAI26TCD §§1.1, 13.2 names Kato–Trihan's conditional theorem (2003). Dwork (1962), §2, supplies the characteristic-series background for the finite-window determinant argument.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's non-refereed source and fit. The field is arithmetic geometry, linked to function-field BSD. Dwork's Publications Mathématiques IHÉS 12 (1962) venue was read; Kato–Trihan's Inventiones Mathematicae 153 (2003) citation was checked in OAI26TCD. Native finite-group, matrix and p-adic algebra supplies the lowest layer.

The sources' author is OpenAI; no cited manuscript or repository is the pull request author's own.

## Not verifiable

- KT03 was not read: the manifest settles it as uncertified, and the README names it only as OAI26TCD prints it.
- The formal library was read as text at the commit the manifest gives; it was not built, and its dependency closure was not audited. This does not change the filed statuses.
- The older heads of FunctionFieldLeadingTerms that the earlier rounds read could not be opened; for R01 I compared the current head with the copy of that roadmap's design on the board.
- How the roadmap repository's section reader will take the unsigned AbelianDualityAndLiftingPartII ids once that roadmap is in the tree was not run (C02); the roadmap-level edge and the refusal of the signed form were.

Automatic checks set aside as false positives: the report that AbelianDualityAndLiftingPartII exists nowhere (it is a board package, read at its head); the report that §RD.6.100 does not exist (it is the unit this package adds).

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` lines 59–67 and 76–82 follow OAI26lib's `DworkTrace/Affine.lean` `trace_formula` and `LeadingCoefficient/ReadScore.lean` `Readout` in statement shape, with other names (repository github.com/openai/math, commit `25d68c0`, Apache-2.0 per the manifest).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3d10023bfd1e31a7b1dd05e2b4369fc101fcf163", "job": "REV-PKG-FunctionFieldLeadingTermsPartIII~4", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
