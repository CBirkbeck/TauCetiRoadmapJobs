# Review of FunctionFieldLeadingTermsPartIII (pull request #9939 at a19e192)
**Verdict:** accepted

**Summary.** Accepted, with no findings. The four headlines survive the computed checks: Dwork's trace formula on windows (and the n-variable supplier addition PadicDifferentialEquationsAndRigidCohomology §RD.6.100 it rests on), the readouts at every prime, the determinant theorem at `p` and the input over the torus. Both Lean statements match theorems of the cited formal library, and every supplier citation holds at the supplier's head. There are two small corrections: the description's merge order leaves out AbelianDualityAndLiftingPartII, and one sentence misdescribes where FunctionFieldLeadingTermsPartIV names 3.10. There is one format note. One licence question is left for the human reviewers.

## C01 — The description's merge order leaves out AbelianDualityAndLiftingPartII, a supplier whose pull request must merge first

The description's Dependencies paragraph says that "the open pull requests that must merge first are in the merge order below". That order does not list #9941, which adds AbelianDualityAndLiftingPartII. The lines of needs of 3.10 and 3.12 (README lines 1046 and 1113) cite that roadmap's §§1.2, 3.5 and 3.9. I opened all three at #9941's head (e1bce95): §1.2(e) is (UV), §3.5(e) is (Mod), and §3.9 gives models over henselian pairs `(R, pR)`. #9941 was opened after this pull request, and it is by the same author. The fix is to add `#9941 (AbelianDualityAndLiftingPartII)` to the merge order, anywhere before this pull request, or to name it in the Dependencies paragraph.

## C02 — FunctionFieldLeadingTermsPartIV names 3.10 in two places, not one

The Downstream consumers paragraph (lines 1155–1157) says that FunctionFieldLeadingTermsPartIV "names 3.10 only in the provenance of its assembly (its §5.14), which is no prerequisite". At #9893's head (622e470) it also names "its §3.10" in its own list of downstream consumers, the entry that opens "FunctionFieldLeadingTermsPartIII derives the torus class". Neither mention is on a line of needs, so the point about prerequisites still stands. A wording that would be accurate: "names 3.10 only in prose (its §5.14 and its list of consumers), on no line of needs".

## N01 — The AbelianDualityAndLiftingPartII citations carry no section sign

On the lines of needs and in the Dependencies paragraphs of 3.10 and 3.12, the citations read `AbelianDualityAndLiftingPartII 1.2; AbelianDualityAndLiftingPartII 3.5`, with no section sign. The Conventions (lines 88–91) adopt this form for that roadmap alone. The content repository's parser does resolve them to that roadmap's §§1.2, 3.5 and 3.9 once #9941 is in the tree. Still, now that the roadmap has an open pull request, `AbelianDualityAndLiftingPartII §§1.2 and 3.5` (and `§§1.2 and 3.9` in 3.12) would match every other supplier citation. The convention sentence could then go.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 1.1(b) probe length | `m = 5`, `t = 1`, `G = ℤ/ℓ⁶`, `A = ℓG`, `β = ℓ·`, `κ = ev = id` | `len ker M = 1 ≤ t`; `len G = 6 = 5 + 1`; `(ι, id)` fails: `ι(ℓ⁴a) ∈ ℓ⁵G`, `id(ℓ⁴a) ≠ 0` | holds; matches `Probes.length` |
| 1.1(b) side conditions | `(m, t) = (3, 1)`, `(2, 1)` | `5 < 6`, `5 ≥ 5` hold; `4 < 4`, `3 ≥ 4` fail | Check true |
| 1.1(c) reduction | `G = ℤ/ℓ³`, `m = 2`, reduction onto `ℤ/ℓ²` | `len A = 2 = m`, `len G = 3 ≠ 2`, so `len A < m` is needed | holds |
| 1.1(d)–(e) Kummer levels | `X = ℤ` in degree 0; `a = b = 2`; `n = m + 1` | `H¹(X ⫽ k) = ℤ/k`; `0 → ℤ/a → ℤ/c → ℤ/b → 0` exact; degreewise `ℤ →id ℤ →2 ℤ` not exact; `ι(1) = ℓ ∉ ℓ^m·ℤ/ℓ^(m+1)` | holds |
| 1.1(g) shear | second components after the shear | `n(x₂ − Φy₁) − g′y₁ + dy₂ = nx₂ − gy₁ + dy₂`; first: `gx₁ − nΦx₁ = g′x₁` | holds |
| 1.2(c) tame score | `ar = 0`, `geo = ℤ` in degree 0, `Φ = id` | twist `−ℓ^m` on `ℤ/ℓ^k`: `H¹`, `H²` of length `min(m, k)`, `H³ = 0`; net at `k = m²` is `m`, the test value | holds; matches `tame_score` |
| 1.3(a) stabilisation | `X = Q = 0`, `T = S = ℤ/ℓ^a`; `ℓ = 2`, `Q = T = ℤ/3` | `len T[ℓ^m] = a = 0 − 0 + a`; `len₂ T[2] = 0 = 0 − 0 + 0` | holds; matches `stabilize` |
| 1.3(c), (d) bases | `X = ℤ ⊕ ℤ/2`, `h = 2ac`; `X = ℤ`, `B = ℓℤ`, `Q = ℤ/ℓ` | `D = 2` for both bases; `δ = 1 ≤ c·r = 1`, `D(h, (ℓ), (1)) = ℓ`, `v_ℓ = 0 + 1` | holds; matches `deep_basis` |
| 2.4(b) Gauss bound | `p = 2`, `P = 4(X − 1)`; `Q = 4X² − 2X` | `P` has bound 1, not 2; `P(1) = 0` has precision 1; `Q(y/2) = y(y − 1)` even, best bound 0 | holds |
| 2.4(c) integration | `(1 − p⁵X, 1)`, `d = 2`; `(1 − pX, 1)` | `gh_j = −p^(5j)` of precision `≥ 6 − j`; `−p⁵` of precision `5 ≥ 2`; second: `gh₁` precision `1 < 5`, value precision `1 < 2` | holds; matches `integrate` |
| 2.4(d), (e) weighted bounds | `A = (0)`, `w = 1`; `A = (p²)`, `w = 2`, `r = 2` | `det(1 − XA) = 1` has bound 0, not 1; cost 2 with `B = (1)`, no cost 1 | holds; matches `char_bound`, `weighted_inv` |
| 2.5(b), (c) Fredholm bound | `p = 2`, `V = T`, `M = 2`, `u = 1`, `1/2` | window `{−1, 0, 1}`; entries at `(1, 0)`, `(−1, −1)`; `fred = 1 − X`, `1 − X/2`, bounds `−1`, `−2 ≥ −60` | holds; matches `fred_bound` |
| 2.5(c) route | potential and discount | `p·b′ − a > b(2π(b′) − π(a) − 1)` (absolute values); `π(b′) − 3 ≥ δ(b′)` for `b′` inside and outside `4b` | holds |
| 2.5(d), (e) columns, horizontal cost | `P = 1`, `V = P·diag(1, p)`, `u = p⁻¹`; `u = 1` | `e = (1, 0)`, `diag = (p, 1)`; `u = 1` needs `1 = p^(e₂+1)`, impossible; `H = (1 − z·fro)·diag(p^e)` | holds; matches `hor_cost` |
| 2.6(a) Dwork on windows (headline, in Lean) | `q = 2`, `d = 2`, `V = T`, `M = 2`, `R = ℤ[ω]`, `t = (1, ω, ω²)` | `tr(A²) = 1`; `Σ t³ = 3 = (4 − 1)·1`; in general `N = −(q^d − 1)a₀` and the bound on `a_r` is `c/(q − 1) < M` | holds; matches OAI26lib `trace_formula` |
| 2.6(a) degenerate | `I = ∅`; empty family; zero ring | both sides `0`; an empty family forces `q^d − 1 = 0` in `R` (`k = 0`), so RHS is `0` | holds |
| 2.6(b), (c) moments, matching | `I` a point, `V = 1`, `L = (1 − X/p, 1 − X)` | Teichmüller trace `p^d − 1`; `gh_d(L) = 1 − p^(−d)`; `tr W^d = 1`; discrepancy `0`; at `M = 0`: `1 − p^d` | holds; matches `match_teich` |
| 2.6(d) cross estimate | ghost identity | `p^d(p^d − 1)gh_d(ρ)` expanded, both sides agree; `v₃(9·8) = 2 = d` | holds; matches `cross` |
| 2.7(b) square | `ι = ι′` a point, `A = (p)`, `C = (1)`, `u = p·`, `v = id`, `k ≥ 2` | net `1 − 0 = v_p(p) − v_p(1)` | holds |
| 2.7(c) slot rule | `x = α·c`, `a_W(α) = z_m·α` | top sends `α·c` to `α·(diag·c − z_m·W_P·c) = α·(A·c)`; with `φ_W` one gets `z_m⁻¹` | holds; matches `win_score` |
| 2.8(a), (b) determinant theorem (headline, not statable) | `m = 8`, `β = 1`; `H = m = g = 1`; `p = 2`, `m = 1` | `21 > 5`, `32 ≥ 7`; weight `(2 − 1)·1 = 1`; `L(3) = 1/4`, `v = −2 = −1 − m` | holds; matches `horizon`, `dwork` |
| 2.8 Examples | `m = 0`, `p = 2` | `z₀ = 2`: `num(2) = 0`, so `L(2) = 0`, valuation `0`, not `−1` | true |
| 3.9(a) single level | exponent `c + 2t` | `4(c + 2t) ≤ 12t < m`; colength `len E − len A ≤ t` | holds; matches `level` |
| 3.9(b) readout | `m = 1`; `m = 2` | `1 < m` fails, so it holds for every `u`; `12t < 2` forces `t = 0 < ⌊√2⌋` | Checks true |
| 3.9(e) readouts (headline, in Lean) | `X = Y = S = 0`; `S = ⊕_ℓ ℤ/ℓ`; `m = n²`, `t = n + nr`, `r = 1`, `n = 25` | `a = dν`; no positive rational with all `v_ℓ = 1`; `600 < 625` | holds; matches OAI26lib `conclude`, `Readout` verbatim |
| 3.10 input over the torus (headline, not statable) | constant `y² = x³ − x` over `𝔽₃`; zero family | `#E = 4`, `vol = 3·(4/3)² = 16/3`, lead `(0, 1/3)`, `L(1) = (4/3)/4`; zero family `1 = 1·1·1/1` | holds; the twelve classes are those of the OAI26lib instance of `GmKT` |
| 3.10 step (6) | exponent identity, `E = (2Hm² − 1)g` | `(v_ℓa + Rm + [ℓ=p]E) + len torY − (v_ℓvol + [ℓ=p]E) − mr = v_ℓa − v_ℓvol + len torY + m(R − r)` | holds |
| 3.12(a) without the sign | leads `(0, −1/p)` and `(0, 1/p)` | same `v_ℓ` at every `ℓ`; only the sign class separates them | holds |
| RD.6.100 (supplier addition) | `n = 1`, `q = 2`, `d = 1`, `U = T`, `M = 1`; `n = 2`, `U = 1` | `c = (q − 1)M`: LHS `0`, RHS `1`, so the window condition is sharp; `tr(ψ on W_M) = 1 = tr U(1, 1)` | holds |
| Conventions witnesses | `X = ℤ`; `gh_d(1, 1 − aX)` | `H¹(ℤ ⫽ n) = ℤ/n`, `δ(1) = −1`; `gh_d = a^d` | true |

Downstream use: the torus class 3.10 (as FunctionFieldLeadingTermsPartIV §4.17(a)), 12 clauses: family over the window of the line → FunctionFieldLeadingTerms §1.27(a), NeronModelsAndHeights §1.1(b); generic triple → FunctionFieldLeadingTerms §1.27(b); `Ш` → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; primary part → Mathlib `AddCommGroup.primaryComponent`; finite generation → Mathlib `Module.Finite`; height and regulator → NeronModelsAndHeightsPartII §3.3(b), (d); `IsL` → FunctionFieldLeadingTerms §1.26(a); lead → FunctionFieldLeadingTerms §1.3(a); rank → Mathlib `Module.finrank`; `vol` → NeronModelsAndHeights §3.4(c); the twelve classes → the sections listed in 3.10; `KT(f)` → FunctionFieldLeadingTermsPartIV §4.16(b).

Downstream use: Dwork's trace formula on windows 2.6(a), 8 clauses: ring map → Mathlib `RingHom`; finite `I`, `ι` → `Fintype`; Laurent matrix and coefficients → Mathlib `LaurentPolynomial`; degree bound `c < M` → the hypothesis `hV`; window matrix → `windowMatrix`; units with power sums → `Rˣ`; `V(t)` → `LaurentPolynomial.eval₂`; trace → `Matrix.trace`.

Downstream use: the determinant theorem 2.8(b), 9 clauses: `GW` → CrystalsAndSyntomicWindows §1.1(c) (Tau Ceti `TauCeti.Dagger.weakCompletion`); `V = P·E` → CrystalsAndSyntomicWindows §1.1(l); moments → 2.6(b), with CrystalsAndSyntomicWindows §1.1(e) and Mathlib `GaloisField`, `WittVector.teichmuller`; frame → CrystalsAndSyntomicWindowsPartVI §1.1(a); `T(F, p^k)` → FunctionFieldLeadingTerms §5.16; WinCmp → CrystalsAndSyntomicWindowsPartVI §3.6(d), with coefficients from CrystalsAndSyntomicWindows §1.1(d); score → 1.2(a); `v_p` → Mathlib `padicValRat`; weight → 2.5(d).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes (#9837 bf1adea) | yes | coordinates, `δ(y) = (0, −y)`, maps of fibres of squares |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (a) frames, goodness; (b) cupMod, cup |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | exchange `fib(u ⫽ n) ≅ fib(u) ⫽ n` |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | frames |
| 1.2 | FunctionFieldLeadingTerms §5.16 | yes (#9842 8ed44a0) | yes | tame, twist, probe `1 + ℓ^m`, test at level `ℓ^(m²)` |
| 1.3 | NeronModelsAndHeightsPartII §3.3 | yes (#9835 0cb9f20) | yes | (d) basis modulo torsion |
| 2.4 | FunctionFieldLeadingTerms §§1.1, 3.10 | yes | yes | Newton's recurrence 1.1(b); inversion cost |
| 2.5 | CrystalsAndSyntomicWindows §1.1 | yes (#9840 cb7d38b) | yes | (k) window `−j < i < j` |
| 2.5 | FunctionFieldLeadingTerms §3.10 | yes | yes | inversion cost |
| 2.6 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (c) `GW`, (d) coefficients mod `pⁿ`, (e) `ev_u` mod `pⁿ`, (j) supports |
| 2.6 | FunctionFieldLeadingTerms §§1.1, 1.2 | yes | yes | ghost calculus; `gh_n Det(A) = −tr(A^n)` |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology §RD.6.100 | yes (this pull request) | yes | case `n = 1`; `c < M ≤ (q − 1)M`; transpose and `t ↦ t⁻¹` checked |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §§0.8, 2.3, 3.6 | yes | yes | 2.3(b) squares; 3.6(d) top rule with `a_W`, endomorphism `φ_W` |
| 2.7 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (f)(iv)–(vi) fixed points, exact sequence, unit `α` |
| 2.7 | FunctionFieldLeadingTerms §3.10 | yes | yes | (b) length of a square, cost `⌊n/2⌋` |
| 2.8 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (j) common support; (l) `E` |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | (d) |
| 2.8 | FunctionFieldLeadingTerms §1.3 | yes | yes | (c) growth bound at `c = 1, p` |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | cup, goodness |
| 3.9 | AbelianDualityOnTori §2.6 | yes (#9832 63da615) | yes | (b) Splits; third clause (`q` onto `Hom(Y, ℤ/n)`) and last (`Hom(Y[n], ℚ/ℤ)`) |
| 3.9 | FunctionFieldLeadingTerms §3.10 | yes | yes | (a) cost `m` gives kernel length |
| 3.10 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (b) PID |
| 3.10 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes (#9807 50f0c0d) | yes | (g) class, (h) construction, `V = P·E` |
| 3.10 | CrystalsAndSyntomicWindowsPartV §2.2 | yes (#9838 61c392d) | yes | (e), same factor order as 2.6(b) |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §§1.1, 3.6, 3.7 | yes | yes | 1.1(h) frame of a condition; 3.7(e) for `j ≥ Cn`, weights `(p, 1)` |
| 3.10 | AbelianDualityOnTori §2.6 | yes | yes | Splits |
| 3.10 | NeronModelsAndHeights §§1.1, 3.4 | yes (#9780 5ba7b08) | yes | 1.1(b) line and ends; 3.4(c) volume |
| 3.10 | NeronModelsAndHeightsPartII §§1.1, 3.3 | yes | yes | trace of a fibre; `r = abs(det)` regulator |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2, 2.3 | yes (#8864 f01f9a3) | yes | 2.3(a) `Ш` torsion |
| 3.10 | FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16, 5.20 | yes | yes | 5.20(a) tame and length clauses; 1.5(a), (b) |
| 3.10 | FunctionFieldLeadingTermsPartII §§3.9, 4.13 | yes (#9869 88534f5) | yes | 3.9(b) from three clauses of `Good`; 4.13 (eventual), (kills) at `C = H` |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §§1.1, 3.7 | yes (#9849 435acd9) | yes | 1.1(h) `deep_b(j)`; deep-tails headline after 3.7(e) |
| 3.10 | FunctionFieldLeadingTermsPartIV §§4.16, 4.17 | yes (#9893 622e470) | yes | `KT(f)`, torus class |
| 3.10 | AbelianDualityAndLiftingPartII 1.2, 3.5 | yes (#9941 e1bce95) | yes | (UV) 1.2(e); (Mod) 3.5(e) |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes (#9802 4dbecf5) | yes | weak universality, no class argument |
| 3.12 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | (h) |
| 3.12 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | (e) given six inputs, kept as a hypothesis |
| 3.12 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | (g), `C = a + 2b + 2` |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | (a) |
| 3.12 | FunctionFieldLeadingTerms §§1.3, 2.7, 4.23, 5.20 | yes | yes | 2.7(e) cells (a class); 4.23(d); 5.20(c) |
| 3.12 | FunctionFieldLeadingTermsPartII §§3.12, 4.21 | yes | yes | (b) of each |
| 3.12 | CrystalsAndSyntomicWindowsPartVII §3.7 | yes | yes | deep tails, no class argument |
| 3.12 | FunctionFieldLeadingTermsPartIV §§4.16, 4.17 | yes | yes | |
| 3.12 | AbelianDualityAndLiftingPartII 1.2, 3.9 | yes (#9941) | yes | 1.2(e) no class argument; 3.9 gives (Mod) with no named class |

- Source locators checked: the 11 sampled sections' OAI26lib locators, about 45 declarations opened in 26 files (among them `Probes.length`, `Kummer.probes`, `stabilize`, `deep_basis`, `integrate`, `weighted_inv`, `hor_cost`, `trace_formula`, `match_teich`, `cross`, `win_score`, `horizon`, `dwork`, `level`, `Readout`, `conclude`, `Family.KT`, the `GmKT` instance with its twelve class arguments, `GmKT.functionBSD`). Also OAI26TCD §1.1 p. 2 (line 50), §13.2 p. 63 (line 3135), §13.4 pp. 69–70 (line 3467), reference [39], and Dwo62 §2, pp. 19–20 (lines 606–615).
- Library declarations opened at the pins: Mathlib 24 (e.g. `Polynomial.gaussNorm` and `gaussNorm_mul` in RingTheory/Polynomial/GaussNorm.lean, `LaurentPolynomial.eval₂`, `Padic.valuation_ratCast`, `FiniteField.sum_pow_units`, `HomotopyCategory.mappingConeCompTriangleh_distinguished`); Tau Ceti 6 (`relativeCoordinates`, `mapOfHomotopy`, `acyclic_mappingCocone_id`, `Matrix.eval_charpolyRev_eq_det_one_sub_smul`, `TauCeti.Dagger.weakCompletion`, `CochainComplex.bockstein`). I searched Tau Ceti for a Teichmüller evaluation or Laurent coefficients on `GW` over `ℤ` and found none; its `weakCompletion.lift` needs a coefficient ring `K°`.
- Cross-roadmap citations resolved: the 44 rows above, at the heads named. DivisorClassesOnSurfacesOverFiniteFields §5.3 (Provenance) at #8015 a9f7fc6. The repository parser reads every Needs-line citation, the sign-free AbelianDualityAndLiftingPartII ones included, as the intended section; the only unresolved hit is a prose "3.10" after a FunctionFieldLeadingTermsPartIV list in the Conventions (line 87).
- Automatic checks: dependency check `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`; section check `0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED); no remaining check failed.
- Elaboration: `lake env lean` on Suggested.lean gives only the two `sorry` warnings. The elaborated types of the four declarations keep every binder the README states. Copies with `simp`, `rfl`, `simp_all`, `infer_instance` and `aesop` in place of `sorry` close nothing, so there is no padding.
- Overlap check: read FunctionFieldLeadingTerms, CrystalsAndSyntomicWindowsPartVI, FunctionFieldLeadingTermsPartII, FunctionFieldLeadingTermsPartIV and CrystalsAndSyntomicWindowsPartVII; the closest-on-main and closest-by-results lists are empty. Shared objects, each with one owner cited here: frames and cup products (CrystalsAndSyntomicWindowsPartVI §1.1), tame frames and the test (FunctionFieldLeadingTerms §5.16), fractions and leads (FunctionFieldLeadingTerms §§1.1–1.3), the packages (FunctionFieldLeadingTermsPartII), `KT(f)` and the torus class (FunctionFieldLeadingTermsPartIV §§4.16–4.17), deep conditions and tails (CrystalsAndSyntomicWindowsPartVII). §RD.6.100 is added by this pull request only.
- Supplier addition §RD.6.100: placed after §RD.6.99 and before Layer RD.6's Examples. Its id is free and its old lines are untouched. It is stated over any commutative ring in `n` variables, with no record line and no added list lines. Its route is complete as written (telescoping `N = (q^d − 1)a₀`, closure `a_d = a₀`, bound `c/(q − 1)`). No roadmap, Mathlib or Tau Ceti states a window form of Dwork's trace formula. The supplier's Suggested.lean carries headlines only, so no declaration is owed.
- Filed text: 11 sections compared (board issue 45412, §§1–11 and the end goal); departures: none. The citations of TransferToTheTorus §1(a), (c)–(e) follow that text to FunctionFieldLeadingTerms §§1.26–1.27 and FunctionFieldLeadingTermsPartIV §§4.16(b), 4.17(a), which state it (TransferToTheTorus has filed text only). The §4 disc reading is carried as corrected by an earlier review. Beyond the filed text: the Gauss-norm compatibility in 2.4(b), 3.12, the Checks and the two Lean statements.

Source independence: the whole README compared by shared 8-word runs with 1,034 cached OAI26lib files, OAI26TCD and Dwo62, and the 11 sampled sections read against their declarations. Nothing is shared beyond titles, running heads and formula fragments; the longest prose run is 9 words, the standard phrase "of Birch and Swinnerton-Dyer for abelian varieties over" in OAI26TCD. Largest share: OAI26lib, 39 of about 45 locators. Contents compared with OAI26lib's folder layout: independent. Its files are grouped by dependency (Val, Poly and Weighted in 2.4; Matrix and Window in 2.5; Affine, Teich and Compare in 2.6), and the order is forced by 2.5 → 2.4, 2.6 → 2.4–2.5, 2.7 → 1.2, 2.5, 2.8 → 2.4–2.7, 3.9 → Layer 1 and 3.10 → 2.8, 3.9.

Research link: 3.10 is the one-primary-part form of Kato–Trihan's theorem (Invent. Math. 153, 2003) for families over the torus; OpenAI (2026, OAI26TCD §§1.1, 13.2) attributes that form to them, and its formal FunctionFieldBSD development proves it from twelve classes. Layer 2 keeps Dwork's truncations (1962, §2) finite. Rests on the README's Provenance and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and fit tests for OAI26lib (github.com/openai/math, 25d68c0, not refereed). OAI26lib carries all four headlines (`trace_formula`, `conclude`, `dwork`, the `GmKT` instance). Field: arithmetic geometry. No cited author (OpenAI, Dwork, Kato–Trihan) matches CBirkbeck. Lowest rung: Mathlib `LaurentPolynomial`.

## Not verifiable

- KT03 (Invent. Math. 153): paywalled and recorded as uncertified. The README names it only as OAI26TCD cites it, and no statement rests on its text.
- That every declaration behind Layers 1–2 and 3.9 is a closed term without class arguments: OAI26lib was read as text, not built.

## Source issues

- none

## For the human reviewers

- Licence: `Readout` in Suggested.lean repeats OAI26lib's `Readout` (LeadingCoefficient/ReadScore.lean) in name, binders and body. `readouts_at_every_prime` and `dwork_trace_formula_window` restate `conclude` (LeadingCoefficient/BirchSwinnertonDyer.lean) and `trace_formula` (DworkTrace/Affine.lean). The repository's licence is Apache 2.0 by the filed licence field; these files carry no headers.
