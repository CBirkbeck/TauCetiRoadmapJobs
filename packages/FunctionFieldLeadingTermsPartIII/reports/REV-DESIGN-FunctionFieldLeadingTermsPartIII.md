<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48360#issuecomment-8143459182 -->
Review (claude) of 592a3da

Verdict: needs_changes

**Source independence:** 10 passages compared with 3 sources (six docstrings and comments of OAI26lib, three passages of OAI26TCD, one of Dwo62), none shared beyond a forced run of six words ("the rank and leading coefficient formulas"); largest share OAI26lib, 11 of the 12 locator groups of the numbered sections (the twelfth is Dwo62 in 2.5); contents compared with the module list of OAI26lib's folder `FunctionFieldBSD` (LeadingCoefficient, DworkTrace, LFunctions, Assembly): independent, Layer 1 and Layer 3 both draw on LeadingCoefficient and Layer 2 on DworkTrace, and the order 1, 2 → 3 is forced by the needs of 3.9 and 3.10.

**Research link:** 3.10 is the torus case, for a family and the incomplete L-function, of the conditional theorem of Kato and Trihan (2003) that one finite primary part of `Ш` gives the Birch–Swinnerton-Dyer formula over function fields, as OAI26TCD §1.1 and §13.2 cite it; 2.6(a) is a finite form of Dwork's trace formula (Dwork, 1962, §2). Rests on the README's provenance section and on OAI26TCD and Dwo62 as read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics and of fit for the OpenAI collection, whose LeadingCoefficient/KatoTrihan.lean and DworkTrace/Determinants.lean carry the headlines (opened). Field: arithmetic geometry. Dwork, Publ. Math. IHÉS 12 (1962), read on Numdam; Kato–Trihan, Invent. Math. 153 (2003), not opened (paywalled). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Five supplier roadmaps have no accepted text, so the sections 3.10 and 3.12 take their objects and classes from cannot be opened

   An implementer of 3.10 cannot obtain a family over `𝕋_p`, an L-fraction, `KT(f)`, the arithmetic and depth packages or the deep conditions from the owners the README names, and nobody can check that the cited clauses say what the routes use. FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, TransferToTheTorus, CrystalsAndSyntomicWindowsPartV and CrystalsAndSyntomicWindowsPartVII are not on the roadmap repository's main branch, not in `merge-order/ORDER.txt`, and not among the open roadmap pull requests; on the board each has a filed text and a triage, and no accepted design (TransferToTheTorus has no design at all; the other four have designs under review whose last verdict is "needs changes"). The other ten suppliers resolve (the table under Verified sound).

   What is used from the five, and what I could read of it:

   | Supplier | Cited | Used in | What I could open |
   | --- | --- | --- | --- |
   | TransferToTheTorus | §§1.1–1.5 (and §1.6 in prose) | the statement of 3.10: families, fractions and leads, L-fractions, `KT(f)`, the torus class | nothing: only its filed text (board issue 45400, §1(a)–(f)), which has these six clauses; the ids `§1.1`–`§1.6` are an expectation |
   | FunctionFieldLeadingTerms | §§1.1, 1.2, 1.3, 1.5, 2.7, 3.10, 4.23, 5.16, 5.20 | Conventions, 1.2(c), 2.4(c), 2.6(d), 2.7(b), 2.8(a), 3.9(a), 3.10, 3.12 | a draft in the board's history, not accepted; all nine headings exist there and §§1.1(b), 1.2, 1.3(a)–(c), 1.5(a), (b), 3.10(a), (b), 5.16, 5.20(a), (c) state what is used |
   | FunctionFieldLeadingTermsPartII | §§3.9, 3.12, 4.13, 4.21 | steps (4) and (6) of 3.10; 3.12(b) | nothing |
   | CrystalsAndSyntomicWindowsPartV | §2.2(e) | step (3) of 3.10; 3.12 | a draft in the board's history, not accepted; §2.2(e) there is the crystalline trace identity "given the six inputs" |
   | CrystalsAndSyntomicWindowsPartVII | §§1.1(h), 3.7(e) | step (3) of 3.10; 3.12(b) | nothing |

   The sharpest instance is 3.12(b) and the last sentence of the fourth headline of the Summary ("only the crystalline trace identity and the class of the sign remain", lines 33–34). The route of 3.12(b) (lines 985–996) says the ten other classes "are theorems of their homes" and cites FunctionFieldLeadingTermsPartII §3.12(b) and §4.21(b), CrystalsAndSyntomicWindowsPartVII §3.7(e) and FunctionFieldLeadingTerms §5.20(c) "with the class of cells". None of these four can be confirmed: the filed text of FunctionFieldLeadingTermsPartII (board issue 45411) gives its §12 "given" five further classes and its §21 "given the class of Néron models", and the draft of FunctionFieldLeadingTerms derives the twisted length test from the class of cells, which its §2.7 calls "a class". Whether the accepted texts will discharge those is exactly what cannot be read today.

   No rewording of this README repairs this: the design is sound only once the five designs are accepted and stand before it in the merge order, and each citation above is then resolved clause by clause (ids included; the Conventions' table of filed-to-README ids for these five, lines 62–72, is a forecast until then). Until that holds, 3.12(b), (c) and the Summary sentence should say what they rest on: state 3.12(b) as "given the crystalline trace identity and the cited general forms of the ten other classes", so that a class one of the homes turns out to leave open becomes a visible hypothesis of 3.12 and not a hidden one.

2. **F02** (P2) The route of 1.3(a) says that `image(bd) ∩ T[ℓ^m] = image(bd)` and that `image(bd)` is killed by `ℓ^c`; both fail when `#Q` is divisible by a prime other than `ℓ`

   An implementer who follows the route literally tries to prove a false equality. In the route of 1.3(a), lines 353–355: "The restriction `f` of `down` to `T[ℓ^m]` has kernel `image(bd) ∩ T[ℓ^m] = image(bd)` (killed by `ℓ^c`, `c < m`)". Take `ℓ = 2`, `X = 0`, `Q = T = ℤ/3`, `bd = id`, `S = 0`, `c = t = 0`, `m = 1`: every hypothesis of (a) holds (`Q[2^∞] = 0`, `T[2] = 0`, `len S[2^∞] = 0 ≤ t`), `image(bd) = ℤ/3` is not killed by `2⁰`, and `image(bd) ∩ T[2] = 0 ≠ ℤ/3`. The statement (a) is true on this instance (`len_2 T[2] = 0 = 0 − 0 + 0`), and the formal library's `stabilize` (OAI26lib, LeadingCoefficient/Layer.lean) asks only `ℓ^c·Q[ℓ^∞] = 0`; only the sentence is wrong.

   Smallest change: "has kernel `image(bd) ∩ T[ℓ^m] = image(bd)[ℓ^∞]` (the image of `Q[ℓ^∞]`, killed by `ℓ^c`, `c < m`), whose `ℓ`-length is `len_ℓ image(bd) = len Q − len image(loc)` by exactness". On the instance this reads `0 = (ℤ/3)[2^∞]`, of length `0 = 0 − 0`.

**Summary.** The design needs changes, for two reasons. Five of the roadmaps it takes its objects and ten of its twelve classes from (FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, TransferToTheTorus, CrystalsAndSyntomicWindowsPartV, CrystalsAndSyntomicWindowsPartVII) have no accepted text anywhere, so 1.2(c), 2.4, 2.6–2.8, 3.9, 3.10 and 3.12 rest on sections nobody can open yet (R01, P1); and one sentence of the route of 1.3(a) asserts an equality that fails as soon as `Q` has order divisible by a second prime (R02, P2). Everything this roadmap states itself (Layers 1 and 2, 3.9, the planned section on Dwork's trace formula) was recomputed and compared with the formal library's declarations and holds. There are three small corrections and one format note, none blocking.

Source independence: 10 passages compared with 3 sources (six docstrings and comments of OAI26lib, three passages of OAI26TCD, one of Dwo62), none shared beyond a forced run of six words ("the rank and leading coefficient formulas"); largest share OAI26lib, 11 of the 12 locator groups of the numbered sections (the twelfth is Dwo62 in 2.5); contents compared with the module list of OAI26lib's folder `FunctionFieldBSD` (LeadingCoefficient, DworkTrace, LFunctions, Assembly): independent, Layer 1 and Layer 3 both draw on LeadingCoefficient and Layer 2 on DworkTrace, and the order 1, 2 → 3 is forced by the needs of 3.9 and 3.10.

Research link: 3.10 is the torus case, for a family and the incomplete L-function, of the conditional theorem of Kato and Trihan (2003) that one finite primary part of `Ш` gives the Birch–Swinnerton-Dyer formula over function fields, as OAI26TCD §1.1 and §13.2 cite it; 2.6(a) is a finite form of Dwork's trace formula (Dwork, 1962, §2). Rests on the README's provenance section and on OAI26TCD and Dwo62 as read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics and of fit for the OpenAI collection, whose LeadingCoefficient/KatoTrihan.lean and DworkTrace/Determinants.lean carry the headlines (opened). Field: arithmetic geometry. Dwork, Publ. Math. IHÉS 12 (1962), read on Numdam; Kato–Trihan, Invent. Math. 153 (2003), not opened (paywalled). No cited author matches the pull request's author.

## C01 — The planned section calls `θ` "a Dwork operator in the sense of §RD.6.6 when `R` is a dagger algebra", but the ring `θ` is semilinear over is `R[T, T⁻¹]`, which is not one

In the section planned for PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (Exact supplier contracts, line 1264–1265), the parenthesis misplaces the comparison: §RD.6.6 on main defines a Dwork operator on a finitely generated module over a dagger algebra `A` with a Frobenius lift `σ`, and here `σ : T_l ↦ T_l^q` acts on Laurent polynomials over `R`, a ring that is not weakly complete whatever `R` is. A reader of the supplier would look for a dagger structure that is not there. Would read correctly as: "the identity that defines a Dwork operator in §RD.6.6, there over a dagger algebra with a Frobenius lift". The same care applies to the remark in 2.5(a) (line 480–482), where the operator meant is the extension of `θ` to overconvergent Laurent series over `ℚ_p`.

## C02 — The Conventions give "frames, window comparisons, the weak completion, families, heights and `Ш`" as the reason 3.9(a) stays out of the Lean file, and 3.9(a) uses none of them

In the paragraph on the acceptance test (lines 145–147), 3.9(a) is listed with 1.2, 2.7 and 3.10 among the statements the pinned libraries cannot carry. Its statement is about abelian groups, a biadditive map to `ℚ`, a probe pair and `ℤ/ℓ^m`: the same carriers as 1.1(b) and 1.3(d), which the paragraph says the file states. The paragraph is also silent on 2.6(d) and 2.8(a), which need only coefficient families over `ℤ_p`, window matrices and fractions over `ℚ_p`. The package stage decides what the file states; the paragraph should give each of the three its real reason (not a headline, say) or list it with the statable ones.

## C03 — The line of needs of 2.5 does not list FunctionFieldLeadingTerms §3.10, although 2.5(e) concludes an inversion cost

The statement of 2.5(e) (lines 499–502) concludes that the horizontal matrix "has inversion cost `n`", a notion the Conventions take from FunctionFieldLeadingTerms §3.10; the `*Needs:*` line of 2.5 (line 515) names §2.4, CrystalsAndSyntomicWindows §1.1 and Mathlib only. The need is reached through 2.4 today, so nothing is scheduled wrongly, but a reader of 2.5 alone does not see it. Add FunctionFieldLeadingTerms §3.10 to that line (and to the paragraph on 2.5 in the layer's Dependencies).

## N01 — Notation in code font reads as declared names

`fro`, `fred`, `floorCost`, `weight`, `win M`, `cupMod_n`, `KT(f)` and `Splits(d)` stand in code font as mathematical notation; at the package stage each is either declared in the Lean file or introduced in prose ("a polynomial we write fred"), so that a reader can tell notation from a declaration.

## Questions for the author

- Does the accepted text of FunctionFieldLeadingTermsPartII prove its §3.12(b) and §4.21(b) with no class left, or given the classes its filed §12 and §21 name (five and one)? I could not open any text of that roadmap; 3.12(b) depends on the answer.
- In 3.12(b), is the class of cells meant as a theorem of FunctionFieldLeadingTerms (then the section that proves it should be cited beside §2.7 and §5.20) or as a hypothesis that remains? The draft I read calls it a class whose instance is "a known theorem" by a route through its §2.25.

## Verified sound

**Adversarial table** (the sampled targets, the headlines, and the targets the findings touch).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a), (b) probe length | `G = ℤ/ℓ⁶`, `m = 5`, `t = 1`, `β = ℓ·`; wrong pair `(ι, id)`; `t = 0`, `m = 1` | `len G = 6 = 5 + 1`; `(ι, id)`: `ι(ℓ⁴a) ∈ ℓ⁵G` with `id(ℓ⁴a) ≠ 0`, and `5 ≠ 6`; `t = 0` forces `G[ℓ] ∩ ℓG = 0`, `G = G[ℓ]`, `len G = len A` | true | none |
| 1.1(b) side conditions | `(m, t) = (3, 1)`, `(2, 1)` | `5 < 6` and `5 ≥ 5`; `4 < 4` and `3 ≥ 4` both false | Check true | none |
| 1.1(c) reduction | `G = ℤ/ℓ³`, `m = 2`; `m = 0` | `len A = 2 = m`, `len G = 3`; `len A < 0` impossible | true, hypothesis needed | none |
| 1.1(d) Kummer levels | `X = ℤ`, `a·b = c`; `a = b = 2` in degree 0; `b = 1`; `a = 0` | `up(x, y) = (x, by)`, `down(x, y) = (ax, y)` commute with `d(x, y) = (dx, ax − dy)`; `0 → ℤ/a → ℤ/c → ℤ/b → 0` exact; degree 0: image `ℤ`, kernel `0`; `up′∘down = (ax, ay)`; `0·H = 0` | true | none |
| 1.1(e) probes from levels | `X = ℤ`, `2m ≤ n`; `n = m + 1`, `m ≥ 2` | `ι = ℓ^(n−m)·`, image `(ℤ/ℓⁿ)[ℓ^m]`, `β = 0` and `ℓ^(n−m)a ∈ ℓ^m(ℤ/ℓⁿ)`; for `n = m + 1`, `ι(1) = ℓ ∉ ℓ^m G` | true, `2m ≤ n` needed | none |
| 1.1(g) shear | differentials on `W ⫽ n` and `W_(1+n) ⫽ n`; the cocycle `(0, −x)`; the sign `+Φy₁` | both sides `n x₂ − (y₁ − Φy₁) + d y₂`; `x₂`-part `g′x₁ − dx₂ + dΦy₁` on both sides; both sides of the identity `((0, 0), (0, res x))`; `+Φy₁` needs twist `1 − n` | true; matches `compare`, `[NeZero n]` | none |
| 1.2(a), (c) scores | `ar = 0`, `geo = ℤ`, `Φ = id`; `m = 0` | `H¹(R_k)`, `H²(R_k)` of length `min(m, k)`, `H³ = 0`, net `min(m, k)`, score `m` at `k = m²`; `m = 0`: `R_0` acyclic, net 0 | true | none |
| 1.3(a) stabilisation | `Q = 0`, `T = S = ℤ/ℓ^a`; `T = S = ℚ_ℓ/ℤ_ℓ`; `ℓ = 2`, `Q = T = ℤ/3`, `S = 0` | `a = 0 − 0 + a`; neither trigger (`len T[ℓ^m] = m > t`); statement `0 = 0`, route's equality `0 = ℤ/3` false | statement true, route sentence false | R02 |
| 1.3(c), (d) bases | `X = ℤ ⊕ ℤ/2`, `h = 2ac`; `X = ℤ`, `B = ℓℤ`; `r = 0` | `D = 2` for both bases; `δ = 1`, `v_ℓ(ℓ) = 0 + 1`; `B = 0`, `f` injective, `δ = 0 ≤ 0`, `D = 1` | true | none |
| 2.4(a), (b) | `1`, `X`, radius `p` | `v(a_j) ≥ n + j` iff `‖a_j‖p^j ≤ p^(−n)`; bounds `0`, `−1` | true; `Polynomial.gaussNorm` is `sup v(coeff i)·c^i` | none |
| 2.4(c) integration | `(1 − p⁵X, 1)`, `d = 2`; `(1 − pX, 1)`; `d = 0` | `gh_j = −p^(5j)`, `5j ≥ 6 − j`; value `−p⁵`, `5 ≥ 2`; second: `1 < 2` and `1 < 5`; `d = 0` trivial | true | none |
| 2.4(d), (e) | `A = (0)`, `w = 1`; `A = (p²)`, `w = r = 2`; empty matrix | `det = 1` has bound 0, not 1; `2 ≤ 2 − 2 + n` iff `n ≥ 2`, `B = (1)`; empty: needs `n ≥ r`, cost trivial | true, `w ≤ 0` needed | none |
| 2.5(a)–(c) | `p = 2`, `V = T`, `M = 2` | entries at `(1, 0)`, `(−1, −1)`; `fred = 1 − X`, `1 − X/2`, bounds `−1`, `−2 ≥ −60`; `π(b′) − 3 ≥ δ(b′)` in both cases | true | none |
| 2.5(d), (e) | `V = P·diag(1, p)`, `u = p⁻¹`; `u = 1` | `e = (1, 0)`, `diag = (p, 1)`; `u = 1` needs `e = (0, −1)`; `H = (1 − z·fro)·diag(p^(e_j))`, cap `0 + 1 + ⌊M/b⌋ − 0 = r` | true | none |
| 2.6(a) Dwork on windows | `q = 2`, `d = 2`, `V = T`, `M = 2`, cube roots of unity; zero ring; `I = ∅` | `tr(A²) = 1`, left side `Σ t³ = 3 = (4 − 1)·1`; exponent `Σ k_r q^r = (1 − q^d)a_0`, `|a_r| ≤ c/(q − 1) < M` | true; matches `trace_formula` | none |
| planned section (PDERC, RD.6) | `n = 1`, `q = 2`, `d = 2`, `U = T`, `M = 2`; `c = (q − 1)M` | `θ`: `T ↦ T`, `T⁻¹ ↦ 1`, `1 ↦ 0`, `tr(θ²) = 1`, right side 3; `q|a| ≤ c + M − 1 < qM`; at `c = (q − 1)M`, `a_r = M` | true, bound sharp | C01 |
| 2.6(b)–(d) | `𝔽_4`; `V = 1`, `L = (1 − X/p, 1 − X)`; `p = 3`, `d = 2`; `n = 0` | power sums `3` or `0`; trace `p^d − 1`, `tr(W^d) = 1`, `(p^d − 1) − p^d(1 − p^(−d)) = 0`; `v_3(72) = 2`; both expansions of `p^d(p^d − 1)gh_d(ρ)` agree | true | none |
| 2.7(b), (c) | `A = (p)`, `C = (1)`, `u = p·`, `v = id`, `k ≥ 2`; `I = ∅` | net `1 − 0 = v_p(p) − v_p(1)`; alternating sum of term lengths 0; `a_W(αc) = z_m αc` gives the horizontal matrix | true | none |
| 2.8(a), (b) | `m = 8`; `g = 0`; `V = 1` | `β = 1`, `21 > 5`, `32 ≥ 7`; `⌊M/b⌋ ≤ β` from `64H < b`; `g = 0`: score 0; `L(1 + p^m)` of valuation `−1 − m` | true; matches `horizon`, `dwork` | none |
| 3.9(a) single level | exponent bookkeeping | `4(c + 2t) ≤ 12t < m`; colength `len E − len A ≤ t`; `len ker M = v_ℓ D + δ ≤ t` | consistent with `level` | none |
| 3.9(b), (d), (e) | `m = 1`, `m = 2`; `X = Y = S = 0`; `S = ⊕ ℤ/ℓ`; `r = 1`, `n = 25` | readout vacuous for `m ≤ 2`; `a = dν`, `R = r`; no rational with all `v_ℓ = 1`; `600 < 625` | true; matches `Readout`, `single_prime`, `conclude` | none |
| 3.10 Checks | constant `E` over `𝔽_p`; zero family | `gh_n = (p^n − 1)a_n/p^n`, `L = (1 − (a/p)X + X²/p, 1 − aX + pX²)`, `L(1) = 1/p`; `vol = #E²/p` (`16/3` for `#E = 4`, `p = 3`); predicted `1/p` | consistent with NeronModelsAndHeights §3.4 and the trace of NeronModelsAndHeightsPartII §1.1 | none |

**Formal library.** For each sampled target I opened the declaration the README names and compared hypotheses and conclusion: `Probes`, `Probes.length`, `length_reduction`; `Kummer.kill`, `Kummer.β`, `Kummer.probes`, `Kummer.reduction`; `Wt`, `compare`; `Profile`, `net`, `runCx`, `Score`, `run_shift`, `tame_score`, `T`, `TΦ`, `twist`, `probe`, `Tame`, `pass`; `stabilize`, `len_layer_tor`, `rawDet`, `deep_basis`; `Bound`, `integrate`, `char_bound`, `weighted_inv`; `Coefs`, `winMat`, `hor`, `Dagger`, `fro`, `floorCost`, `fred`, `fred_bound`, `Columns`, `weight`, `hor_cost`; `trace_formula`, `Rate`, `teichTrace`, `TeichMoment`, `match_teich`, `Match`, `cross`; `LangSES`, `profile_square`, `Horizon`, `win_score`; `horizon`, `Tags`, `dwork`; `level`, `Readout`, `readScore`, `single_prime`, `conclude`, `Splits`; `Family.leading`, `Family.KT`, `GmKT`, `traceSum`, `IsL`; the instance of `GmKT` with its twelve class arguments (OAI26lib lines 89–92) and the route of 3.10 step by step (OAI26lib lines 36–133); the closed term `GmKT.functionBSD` in the assembly file applying that instance to twelve terms. All 11 sampled targets agree with the library's statements.

**Other sources.** OAI26TCD: the attribution at §1.1 (OAI26TCD line 50, printed p. 2), §13.2 (line 3135, p. 63), §13.4 (lines 3447–3468, pp. 69–70), reference [39] (line 3845, p. 77): correct. Dwo62: the characteristic series defined as the common limit of determinants of truncations, printed p. 20 (Dwo62 lines 607–615), with Lemma 2.3 on p. 18: the locator "§2, pp. 19–20" holds.

**Pinned libraries** (all exist): Mathlib `AddCommGroup.primaryComponent` and `AddCommGroup.torsion` (GroupTheory/Torsion.lean), `HomotopyCategory.mappingConeCompTriangleh_distinguished` (Algebra/Homology/HomotopyCategory/Triangulated.lean), the homological instance of `HomotopyCategory.homologyFunctor` (HomologicalFunctor.lean), `CochainComplex.mappingCocone`, `Module.Basis.det`, `Submodule.natAbs_det_basis_change`, `AddSubgroup.index_range_nsmul`, `Padic.addValuation`, `Padic.valuation`, `Padic.valuation_ratCast`, `Polynomial.gaussNorm`, `Polynomial.isNonarchimedean_gaussNorm`, `Polynomial.gaussNorm_mul` (which asks a nonarchimedean absolute value and `0 < c`), `Matrix.charpolyRev`, `Matrix.eval_charpolyRev`, `Matrix.det_apply`, `Matrix.adjugate_apply`, `Matrix.mul_adjugate`, `WittVector.teichmuller`, `WittVector.instIsDomain` (which asks `CharP R p` and a domain), `FiniteField.sum_pow_units` (value `−1` or `0`, as the Check of 2.6 says), `GaloisField`, `PadicInt.toZModPow`; Tau Ceti `CochainComplex.mappingCocone.relativeCoordinates`, `CochainComplex.mappingCocone.mapOfHomotopy`, `CochainComplex.mappingCocone.acyclic_mappingCocone_id`, `CochainComplex.bockstein` (the connecting map of `0 → M/p → M/p² → M/p → 0`, for `p`-torsion-free terms, as the README says).

**Suppliers that resolve** (accepted designs in the merge order, a package, or main):

| Supplier | Sections | States what is used? |
| --- | --- | --- |
| CrystalsAndSyntomicWindows | §1.1(b), (c), (d), (e), (f)(iv)–(vi), (j), (k), (l) | yes: PID, `GW`, coefficients and their reductions, `ev_u` and its reduction, fixed points, the exact sequence, the unit with `a_W(x) = (1 + p^m)x` for `m ≥ 1`, supports with a common support of a matrix, the window `−j < i < j`, `E = diag(1, p)` |
| CrystalsAndSyntomicWindowsPartIII | §1.1 | yes: weak universality |
| CrystalsAndSyntomicWindowsPartIV | §3.4(g), (h) | yes: the class of crystal theories; a crystal theory given weak universality |
| CrystalsAndSyntomicWindowsPartVI | §§0.8(a), (b), 1.1(a), (b), (h), 2.2, 2.3(b), 3.6(b), (d), 3.7(e), (g) | yes: fibres with `δ(y) = (0, −y)`, maps of fibres, the exchange of fibres, frames, `cupMod` as `res`, `δ`, `δ`, inverse; squares with the complex used in 2.7; WinCmp with the rule of the Check of 2.7; the comparison and its general form with `C = a + 2b + 2` |
| AbelianDualityAndLiftingPartII | §§1.2(e), 3.5(e), 3.9 | yes; 3.9 gives (Mod) "with no named class" |
| NeronModelsAndHeights | §3.4(c) and its Check | yes: `16/3` |
| NeronModelsAndHeightsPartII | §§1.1, 3.3(b), (d) | yes: the trace is the sum of the roots, `a_n/p^n` for an elliptic curve; heights; bases modulo torsion and regulators |
| AbelianDualityOnTori | §2.6(b) | yes: Splits with its torsion and cokernel clauses |
| DivisorClassesOnSurfacesOverFiniteFieldsPartIII | §§1.2, 2.3(a)–(c) and its Check | yes: `Ш` torsion; `Ш = 0` for the constant curve over the line |
| DivisorClassesOnSurfacesOverFiniteFields | §5.3(a), (b) | yes (provenance only) |
| PadicDifferentialEquationsAndRigidCohomology (main) | §§RD.6.5, RD.6.6, RD.6.23, RD.6.26; Layer RD.6 exists as "Traces, conductors, Fourier transform and weights" | yes, with C01 |

**The planned addition.** One `gaps` entry, `dwork-trace-laurent-windows`, declared in the plan, named as a prerequisite of 2.6(a) and 2.6(c), and listed under its supplier in the README as a section the package adds. It is general (any commutative ring, `n` variables), its supplier is on main, Layer RD.6 is where Dwork operators and the trace formulas stand, and no roadmap on main or open, nor Mathlib or Tau Ceti, states it (searched for the formula and for the operator `ψ∘U` on Laurent polynomials). Its statement and route were recomputed (table above).

**Duplication.** Probe pairs, window matrices, Gauss bounds in this sense, Teichmüller traces and scores are stated nowhere else on main or in the open roadmaps. What Mathlib has (`charpolyRev`, `gaussNorm`, the Teichmüller lifts, the power sums) is cited, not restated.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, ActivationOfProjectedProductsPartIV, PressureLawsAndTaggedPacketsPartIII, PadicDifferentialEquationsAndRigidCohomology; the theorem of Kato and Trihan and the joint are owned by DivisorClassesOnSurfacesOverFiniteFields (§5.3) and cited here; Fredholm determinants, Dwork operators and the cohomological trace formulas are owned by PadicDifferentialEquationsAndRigidCohomology and cited here; nothing else shared.

**Direction of supply.** The dependency check printed: "candidate: FunctionFieldLeadingTermsPartIII is not in the merge order yet; checked as if placed after AbelianDualityOnTori (the intake inserts it when its design is accepted)" and "depcheck: 178 roadmaps, 1066 edges, 0 problem(s)". No upward edge and no cycle. The check of the sections' needs printed 63 lines, all of the form "UNRESOLVED: … `<Roadmap>` §x.y: no roadmap has that name" (17 for FunctionFieldLeadingTerms, 14 for CrystalsAndSyntomicWindowsPartVI, 5 each for CrystalsAndSyntomicWindows and TransferToTheTorus, 4 each for AbelianDualityAndLiftingPartII and FunctionFieldLeadingTermsPartII, 3 each for CrystalsAndSyntomicWindowsPartVII and NeronModelsAndHeightsPartII, 2 each for AbelianDualityOnTori, CrystalsAndSyntomicWindowsPartIV and CrystalsAndSyntomicWindowsPartV, 1 each for CrystalsAndSyntomicWindowsPartIII and NeronModelsAndHeights), then "sections: 63 finding(s)", with no cycle and no section without needs: they concern the thirteen supplier roadmaps that are not on main; for the eight with accepted designs in the merge order this follows from the order of the stages, and for the five of R01 it is the finding. It read the citations of DivisorClassesOnSurfacesOverFiniteFieldsPartIII against that roadmap's open pull request and raised none.

**Completeness and organisation.** Every section has a `*Needs:*` line and a layer paragraph of Dependencies; every theorem has its hypotheses and a locator; all 36 Check bullets were evaluated and are true, and each fails for a named wrong variant. The layers are named by their mathematics; no sentence says the roadmap follows a source. No machine path, pull-request number or process word in the README.

**Elaboration.** Not available (this lane does not elaborate); a design has no Lean file.

Downstream use: the input over the torus (3.10; from the filed "Why it matters" and the plan's consumer), 12 clauses: prime `p` → Mathlib; family over `𝕋_p` → TransferToTheTorus §1.1 (R01); `Ш(A_η)` → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; a finite primary part → Mathlib `AddCommGroup.primaryComponent`; finite generation of `A_η(K)`, `D_η(K)` → Mathlib `Module.Finite`; height → NeronModelsAndHeightsPartII §3.3(b); regulator → NeronModelsAndHeightsPartII §3.3(d); L-fraction → TransferToTheTorus §1.3 (R01) with NeronModelsAndHeightsPartII §1.1; lead → TransferToTheTorus §1.2 (R01); `vol` → NeronModelsAndHeights §3.4(c); torsion orders → Mathlib; the twelve classes → their homes, four of them among the roadmaps of R01.

Downstream use: the determinant theorem at `p` (2.8(b)), 6 clauses: `P`, `V` over `GW` → CrystalsAndSyntomicWindows §1.1(c); `V = P·E` → §1.1(l) there; Teichmüller moments → 2.6(b) with §1.1(e) there and Mathlib `GaloisField`, `WittVector`; frame and `T(F, p^k)` → CrystalsAndSyntomicWindowsPartVI §1.1 and the Conventions; window comparison → CrystalsAndSyntomicWindowsPartVI §3.6(d); score → 1.2(a).

Downstream use: the readouts at every prime (3.9(e)), 5 clauses: finitely generated `X`, `Y` → Mathlib; torsion `S` with a finite primary part → Mathlib; positive rationals and `v_ℓ` → Mathlib `padicValRat`; readout → 3.9(b); conclusion → Mathlib `Nat.card`.

Filed text: 11 sections compared (§§1–11 of board issue 45412, with its scope, statuses, conventions and classes paragraphs); departures: none. Every filed statement, status and Check is carried under the id with the same minor number; the filed citations follow their texts to the ids of the board's designs (the class on `Ш`, filed as §3(b) of DivisorClassesOnSurfacesOverFiniteFieldsPartIII, is its §2.3, whose clause (a) is the torsion statement); the filed addition is planned at the end of Layer RD.6 and its clause on windows is carried as the case `M > c` of clause (i); the filed pointers to sections of FunctionFieldLeadingTermsPartIV in §11 are given as that roadmap's name, which has no text. Beyond the filed text: 3.12, the Checks, the comparison with `Polynomial.gaussNorm`, the counterpart in Dwo62, the paragraph on the acceptance test, the Checks and the sharper window bound of the planned section.

## Not verifiable

- FunctionFieldLeadingTermsPartII, CrystalsAndSyntomicWindowsPartVII: no text of either design could be opened here; TransferToTheTorus has no design. Their cited sections (R01) were compared with nothing but the filed texts.
- FunctionFieldLeadingTerms, CrystalsAndSyntomicWindowsPartV: read only as drafts from the board's history, each under review with the verdict "needs changes"; what I confirmed there may change.
- KT03: paywalled, cited by its locator as OAI26TCD prints it; not opened.
- The claim that every declaration behind Layers 1, 2 and 3.9 is a closed term: I read the statements and the openings of the proofs as text; nothing was built.

## Source issues

- none

## For the human reviewers

- **Licence.** `packages/FunctionFieldLeadingTermsPartIII/sources.toml` records OAI26lib and OAI26TCD (files of github.com/openai/math, Apache License 2.0 by the repository's LICENSE) with `licence_class = "author-page"`; whether that class fits a repository of an organisation is yours to settle.
- **Licence.** OAI26lib is recorded under one file (LeadingCoefficient/KatoTrihan.lean) while the README cites about forty files of the same commit; all were read from the same repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "592a3da356231580389bca2ab2d4ffb8966b5d3e", "job": "REV-DESIGN-FunctionFieldLeadingTermsPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
