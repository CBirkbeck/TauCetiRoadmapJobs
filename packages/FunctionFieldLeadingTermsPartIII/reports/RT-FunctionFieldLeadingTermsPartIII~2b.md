<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48656#issuecomment-8171961992 -->
Red team round 2 pass b (claude) of 3c46cda

Verdict: accepted

**Source independence:** 7 passages compared with 3 sources (OAI26lib, OAI26TCD, Dwo62), none shared; largest share OAI26lib, 11 of 16 locator groups; contents compared with OAI26lib's folder layout as the References give it: independent; three of its files were read, the others were not.

**Research link:** 3.10 is the form over the torus, for the incomplete L-function, of the conditional leading-term theorem of Kato and Trihan (2003), as OpenAI's 2026 preprint on the Tate conjecture for divisors cites it (§§1.1, 13.2); 2.6(a) is a finite form of Dwork's trace formula (Dwork 1962, §2). Rests on the README's Provenance and on OAI26TCD and Dwo62, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): all four headlines are carried by the OpenAI collection's Lean library (github.com/openai/math, unrefereed), which meets the tests of published mathematics, personal mathematics and fit. Field: number theory. No cited author matches the pull request's author. Background: Kato–Trihan, Invent. Math. 153 (2003), not opened; Dwork, Publ. Math. IHÉS 12 (1962), read on Numdam.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second pass. No finding (no P1, no P2), no small correction and no format note. The six
remarks of round 1 (four small corrections, two format notes) are repaired at this head and no repair
introduced an error. The full pass was run again: every line of the README, of `Suggested.lean` and
of the added supplier unit was read; every statement was recomputed; the cited sections were opened
at the current heads (two heads have moved since round 1, the cited sections are unchanged in both);
the library names were opened at the pins; and three files of the formal library were read, two of
them for the first time, against the two Lean statements.

## Earlier remarks, one by one

Round 1 had no finding. Its small corrections and format notes:

| remark of round 1 | repaired passage at this head | state | checked how |
| --- | --- | --- | --- |
| pass a, C01: "Both bounds are needed" does not say which | Layer 2, Examples, first bullet: "Both lower bounds, `M ≥ 1` and `m ≥ 1`, are needed." | repaired | at `M = 0` the discrepancy is `−p^d(1 − p^(−d)) = 1 − p^d`, valuation `0`; at `m = 0`, `p = 2`, `L(2) = (1 − 1)/(1 − 2) = 0`. Each bound fails as the next two sentences say |
| pass b, C01: three supplier ids match no family number | Conventions, "The family's suppliers": "FunctionFieldLeadingTerms §4.23, CrystalsAndSyntomicWindowsPartVI §0.8 and AbelianDualityAndLiftingPartII §3.9 are cited by this roadmap itself, and no family citation names them." | repaired | the filed text (board issue 45412) cites Part I by `§§1, 2, 3, 5, 10, 15, 16, 20`, CSW VI by `§§1, 3, 6, 7`, AbelianDualityAndLiftingPartII by `§§2(e), 5(e)`: minor ids 23, 8 and 9 occur for none of the three |
| pass b, C02: the comparison with Tau Ceti's Bockstein holds in one degree only | Scope and ownership, last sentences: the library's map "in every degree `n`"; "`(x, y) ↦ y mod p` identifies `M ⫽ p` with `M/p` shifted by one, so `H¹(M[n] ⫽ p) ≅ Hⁿ(M/p)`, and its degree-`n` map is `β_p` of 1.1(d) for the shifted complex `M[n]`, up to the sign" | repaired, and the new sentence is true | `CochainComplex.bockstein` at the pin (`TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.lean`): hypothesis `∀ n, IsSMulRegular (M.X n) p`, a map from the `n`-th to the `(n+1)`-st homology of `M/p` for every `n : ℤ`, sending the class of `x̄` to that of `ȳ` when `dx = p·y`. Recomputed: `d(x, y) = (dx, px − dy) ↦ −d ȳ`, so `(x, y) ↦ ȳ` is a chain map onto `(M/p)[−1]` with kernel `{(x, py′)}`, the fibre of the identity (acyclic). In degree `0`: a cocycle `(x, y)` of `(M ⫽ p)¹` has `dy = px`; `β_p(x, y) = −δ_p[x] = [(0, x)] ↦ x̄`, and the library sends `ȳ` to `x̄`: same map |
| pass b, C03: the first downstream consumer consumes nothing | Downstream consumers, first two bullets: the consumer is "the proof of the transfer class (FunctionFieldLeadingTermsPartIV §4.17(b)) that TransferToTheTorus plans"; FunctionFieldLeadingTermsPartIV is "a supplier of this roadmap" that "names 3.10 only in the provenance of its assembly (its §5.14)" | repaired | FunctionFieldLeadingTermsPartIV §4.17, Status: the torus class "is not used by any statement of this roadmap"; its §4.10 assumes the transfer class |
| pass b, N01: two sections named in 3.12 off its line of needs | 3.12, Route: "(FunctionFieldLeadingTerms §2.25, not used here)"; Status: "FunctionFieldLeadingTermsPartIV §3.9(c) (not used here)" | repaired | both headings exist at the current heads |
| pass b, N02: "an integer `q`" for a natural number | `Suggested.lean`, docstring of `windowMatrix`: "a natural number `q`" | repaired | the binder is `(q M : ℕ)` |

Two small corrections of an earlier package round were marked not actionable before the port (the
citation of the added section by its layer on the line of needs of 2.6, and the unsigned ids of
AbelianDualityAndLiftingPartII). Their reasons still hold: the supplier on main has no §RD.6.100
until the unit is applied (its last unit of Layer RD.6 is §RD.6.99), and
AbelianDualityAndLiftingPartII is a design on the board with no pull request. Neither is raised.

## Findings

None.

## Verified sound

Counts: 4 declarations of `Suggested.lean` read (2 definitions, 2 theorems); 45 lettered README
targets in 11 sections and the added unit §RD.6.100 read; 38 Checks and 6 Examples of the README and
4 Checks of the unit recomputed; 9 source locators verified (OAI26TCD §1.1 p. 2, §13.2, §13.4,
reference [39]; Dwo62 §2 pp. 19–20; OAI26lib `LeadingCoefficient/KatoTrihan.lean`, the instance of
GmKT with its three private steps, `LeadingCoefficient/BirchSwinnertonDyer.lean` `single_prime` and
`conclude`, `DworkTrace/Affine.lean` `trace_formula`); 62 rows of sibling citations checked (table below); 26
library declarations opened at the pins.

### Declarations of Suggested.lean

The file has no `variable` line; every binder is in each declaration's own signature. I ran no Lean
(this pass is read-only); the types below are read from the file.

| declaration | context | README statement | values computed | result |
| --- | --- | --- | --- | --- |
| `windowMatrix` | `{S R I} [CommRing S] [CommRing R] (f : S →+* R) (q M : ℕ) (V)`; index `I × Finset.Ioo (−M) M` | 2.6(a): entry `f(coefficient of T^(a − q·b) in V_ij)` at `((i, a), (j, b))` | `q = 2`, `M = 2`, `V = T`: entry `1` exactly at `(a, b) = (1, 0)` and `(−1, −1)`; `M = 0`: empty index | agrees; real body |
| `dwork_trace_formula_window` | `[Fintype I] [DecidableEq I] [Fintype ι]`, `1 < q`, `c < M`, `0 < d`, `hV`, `ht` | 2.6(a) | `d = 1`, `I` a point, `V = Σ v_k T^k`: left `(q − 1)·Σ_{(q−1) ∣ k} f(v_k)`, right `(q − 1)·Σ_{|a| < M} f(v_((1−q)a))`; equal because `|k| ≤ c` forces `|a| ≤ c/(q − 1) < M`. `q = 2, d = 2, V = T, t = (1, ω, ω²)`: `3 = 3·1`. General: `k_r = a_r − q·a_(r+1)` gives `Σ k_r q^r = (1 − q^d)a_0`. Product order `r = 0, …, d − 1` as in the README | true as typed; equals the README |
| `Readout` | `(S) [AddCommGroup S] (ℓ r m : ℕ) (x y reg u : ℤ)` | 3.9(b) | six premises in the README's order; `m = 1`: premise `1 < m` fails; `m = 2`: no `t` with `12t < 2` and `1 ≤ t`; an infinite primary part fails the first disjunct through `Finite`, not through `Nat.card = 0` | agrees |
| `readouts_at_every_prime` | `[AddGroup.FG X] [AddGroup.FG Y]`, `IsAddTorsion S`, a prime `ℓ₀` with finite part, `0 < a, d, ν`, `r : ℕ`, `R : ℤ` | 3.9(e) | at `ℓ₀`, `m = n²`, `t = n + nr`: all premises hold for large `n`, so `u + n²(R − r)` is constant and `R = r`; then at each `ℓ` the second disjunct `u + x ≤ n` holds, `len_ℓ S[ℓ^∞] = v_ℓ(a·#tor X·#tor Y/(dν)) ≥ 0`, so that rational is a positive integer and `S` has that order. `X = Y = S = 0`, `a = d = ν = 1`, `r = R = 0`: `1 = 1`. `tor X` is finite because `X` is finitely generated, so no junk `Nat.card = 0` in the denominator | true as typed; equals the README |

Against the formal library: `conclude` has the hypotheses of `readouts_at_every_prime` (finite
generation as `Module.Finite ℤ`, the prime `ℓ₀` as an existential) and the same conclusion;
`trace_formula` has `c < M`, `1 < q`, a positive `d`, the coefficient bound and the power-sum
hypothesis, with the window matrix given by a hypothesis on its entries where `Suggested.lean`
defines it. Neither takes a class argument beyond the ring, finiteness and decidability instances.

### Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) probe length | route steps (i)–(vi) rederived; `m = 5, t = 1, G = ℤ/ℓ⁶` | `2t + m < 2m`, `2m − t ≥ m + 2t`; `x ∈ ker M` with `ℓ^t x = 0` lies in `ℓ^(m−t)(ℤ/ℓ^m)^I ⊆ ℓ^t(…)`; `5 + 1 = 6` | true | none |
| 1.1(c) | `G = ℤ/ℓ³`, `m = 2` | `len A = 2 = m`, `len G = 3` | hypothesis needed, as stated | none |
| 1.1(d) | chain maps `up`, `down`; `b = 1` | `d_c(x, by) = (dx, cx − b·dy)`; `d_b(ax, y) = (a·dx, cx − dy)`; `up′∘down = (ax, ay)` | true | none |
| 1.1(e) | `X = ℤ/ℓ^s` in degree `1` (a case with `β ≠ 0`, not among the README's Checks) | `H¹(X ⫽ ℓ^k) = X[ℓ^k]`, `H² = X/ℓ^k`, `H⁰ = 0`; `ι` the inclusion `X[ℓ^m] ⊂ X[ℓ^n]`; `β(a) = a mod ℓ^m`; `a = ℓ^m y` with `ℓ^m a = 0` gives `y ∈ X[ℓ^(2m)] ⊆ X[ℓ^n]` exactly when `2m ≤ n` | probe pair; `2m ≤ n` needed | none |
| 1.1(g) shear | second component of the differential | `n(x₂ − Φy₁) − (1 − (1+n)Φ)y₁ + dy₂ = nx₂ − (1 − Φ)y₁ + dy₂` | true | none |
| 1.2 scores | frame `ar = 0`, `geo = ℤ`, `Φ = id` | twist `−ℓ^m` on `ℤ/ℓ^k`; `H¹`, `H²` of length `min(m, k)`, `H³ = 0`; net `m` at `k = m²` | true | none |
| 1.3(a) | route rederived; `ℓ = 2`, `Q = T = ℤ/3` | kernel of `down` on `T[ℓ^m]` is `image(bd)[ℓ^∞]`, of length `len Q − len image(loc)`; lift of an `ℓ`-primary `s`: multiply a lift by the prime-to-`ℓ` part of its order and an inverse modulo `ℓ^k`; `0 = 0 − 0 + 0` | true | none |
| 1.3(b)–(d) | `X = ℤ`, `B = ℓℤ`; `X = ℤ ⊕ ℤ/2` | `δ = 1`, `v_ℓ(ℓ) = 0 + 1`; `D = 2` for both bases; `tor X` finite since `f` is injective on it; `Z/ℓ^c Z ≅ Z[ℓ^∞]` is a quotient of `(X/tor)/ℓ^c`, order `ℓ^(cr)` | true | none |
| 2.4(a)–(e) | `p = 2`: `4(X − 1)`, `4X² − 2X`; `(1 − p⁵X, 1)`, `d = 2`; `A = (0)`, `w = 1`; `A = (p²)` | bounds `1` and `0`; `s_j` has precision `2d − v(j) ≥ d`; `−p⁵` has precision `5 ≥ 2`; bound `0 ≠ 1`; cost `2`, not `1`; cofactor row entry `1` needs `0 ≥ w_i − r + t_i − t_j`, the cap; Gauss norm `‖a_j‖p^j ≤ p^(−n)` iff `v(a_j) ≥ n + j`, and `0 ≤ p^(−n)` for `P = 0` | true | none |
| 2.5(a)–(e) | `p = 2`, `V = T`, `M = 2`; `M = 0`; entrywise check of `H = (1 − z·fro)·diag(p^e)` | `fred = 1 − X`, `1 − X/2`, bounds `−1`, `−2 ≥ −60`; `δ_xy p^(e_j) − z·u·V·p^(e_j) = δ_xy p^(e_i) − z·P`; `θ(T^b e_j) = Σ U_ij(pa − b)T^a e_i`, the transpose; cap `δ + e + π(y) − π(x) ≤ 1 + ⌊M/b⌋` | true | none |
| 2.6(a)–(d) | `q = 2, d = 2, V = T, M = 2`; `V = 1`, `L = (1 − X/p, 1 − X)`; `p = 3, d = 2` | `A e_0 = e_1`, `A e_(−1) = e_(−1)`, `A e_1 = 0`, `tr A² = 1`, `3 = 3·1`; `gh_d(L) = 1 − p^(−d)`, discrepancy `0`; `p^d(p^d − 1)gh_d(ρ)` equal on both sides term by term; `v_3(72) = 2` | true | none |
| 2.7(b), (c) | `A = (p)`, `C = (1)`, `u = p`, `v = id`; `I = ∅`; the rule of CrystalsAndSyntomicWindowsPartVI §3.6(d) on `α·c` | `v∘A = C∘u`; net `1 − 0`; score `0`; `α·(diag·c − z_m·W_P c)` | true | none |
| 2.8(a) | `V = P = 1`, `diag = p`, `L = (1 − X/p, 1 − X)`; `m = 8`; `M = 0` | `det(p − zW) = p^(2M−2)(p − z)`, `det(1 − zW) = −p^m`: horizon `2M − 2 − m = (−1 − m) + (2M − 1)`; `21 > 5`, `32 ≥ 7`; `⌊M/b⌋ ≤ β` from `64H < b`; growth bound of FunctionFieldLeadingTerms §1.3(c) is over `ℚ_ℓ` with a nonzero constant | true | none |
| 2.8(b) | column relation on both blocks; `g = 0` | `p⁻¹·P·p = P`, `p⁻¹·pP·1 = P`; `c·m² < ⌊Hm²/2⌋` for `H ≥ 2(c + 1)`; score `0` (also when `den` vanishes at the point, as `v(0) = 0`) | true | none |
| 3.9(a) | `r = 0`, `X = Q = 0`, `T = S = ℤ/ℓ^s`, `s ≤ t` | `A = T[ℓ^m] = T`, `G[ℓ^m] ≅ A` forces `G = ℤ/ℓ^s`; `s − 0 − 0 = s − 0 + 0` | true | none |
| 3.9(c) | each hypothesis of (a) from those of (c) | `Hom(Y, ℚ/ℤ)/ℓ^m ≅ Hom(Y[ℓ^m], ℚ/ℤ)`; `d` onto on `ℓ^m`-torsion since its kernel is divisible; `len E = len A + len H³(R_m)`; `len G = w + len tor Y` | true given the cited sections | none |
| 3.9(d), (e) | `r = 1`, `n = 25`; trivial groups; `⊕_ℓ ℤ/ℓ` | `600 < 625`; `a = dν`; no rational with `v_ℓ = 1` for all `ℓ` | true | none |
| 3.10 | constant elliptic curve; zero family; step (6); the instance in the formal library | `gh_n = (p^n − 1)(α^n + β^n)/p^n`, `L(1) = ((p + 1 − a)/p)/(p + 1 − a) = 1/p = (N²/p)/N²`; `1 = 1`; `(2Hm² − 1)g` cancels at `p`; twelve class arguments, `H > max(C, T)`, (kills) of FunctionFieldLeadingTermsPartII §4.13(b) holds for every constant `C > 0`, here `H` | true; the account of the library is accurate | none |
| 3.12 | `(0, −1/p)` against `(0, 1/p)`; count of classes | equal `v_ℓ` at every `ℓ`; `12 = 1 + 1 + 10` | true | none |
| §RD.6.100 | `n = 1, q = 2, d = 2, U = T, M = 2`; `M = 1 = c`; `n = 2, U = 1`; `c = (q − 1)M − 1` in (a) | `3 = 3·1`; `0 ≠ 1` (sharp); `1 = 1`; `q·|a| ≤ c + M − 1 ≤ qM − 2`; `N = (q^d − 1)a_0`, `|a_r| ≤ c/(q − 1) < M`; `θ(σ(a)w) = a·θ(w)` is the defining identity of the supplier's §RD.6.6 | true | none |

### Supplier citations

Every section of the package is new, so every citation on a line of needs has a row. Read at the
current heads; FunctionFieldLeadingTerms, its parts II and IV and the other suppliers are open pull
requests; PadicDifferentialEquationsAndRigidCohomology is on main; AbelianDualityAndLiftingPartII is
a design on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | fibres in relative coordinates, maps of fibres |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | frames, goodness, `cupMod`, `cup` |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | exchange of the two fibres |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | frames |
| 1.2 | FunctionFieldLeadingTerms §5.16 | yes | yes | tame frames, the test at level `ℓ^(m²)` |
| 1.3 | NeronModelsAndHeightsPartII §3.3 | yes | yes | bases modulo torsion |
| 2.4 | FunctionFieldLeadingTerms §1.1 | yes | yes | Newton's recurrence |
| 2.4 | FunctionFieldLeadingTerms §3.10 | yes | yes | inversion cost |
| 2.5 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clause (k): the integers `−j < i < j` |
| 2.5 | FunctionFieldLeadingTerms §3.10 | yes | yes | inversion cost |
| 2.6 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clauses (c), (d), (e), (j) reread: reductions `(ℤ/pⁿ)[T, T⁻¹]`, `c_i` and its reduction, `ev_u` into `W(R)` for a perfect ring and its reduction, support `c` with `pⁿ ∣ c_i` when `c·n < |i|` |
| 2.6 | FunctionFieldLeadingTerms §1.1 | yes | yes | ghost components |
| 2.6 | FunctionFieldLeadingTerms §1.2 | yes | yes | ghost calculus |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (the section this package adds) | the layer, yes; §RD.6.100 is the added unit, next free id after §RD.6.99 | yes | the unit states (a), (b) in `n` variables; form of the layer's last unit |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | fibres |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §2.3 | yes | yes | squares |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | clause (d) reread: top with `P` and weights on `(−m, m)`, bottom with `V` and weights `1` on `(−⌊m/2⌋, ⌊m/2⌋)`, endomorphism `a_W⁻¹`, isomorphisms `Hⁱ(X) → H^(i−1)` |
| 2.7 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clause (f)(iv), (v), (vi) reread; (vi) for `m ≥ 1` |
| 2.7 | FunctionFieldLeadingTerms §3.10 | yes | yes | clause (b) |
| 2.8 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clauses (j), (l): common support of a matrix; `E` with `1` then `p` |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | clause (d) |
| 2.8 | FunctionFieldLeadingTerms §1.3 | yes | yes | clause (c) reread: `P ∈ ℚ_ℓ[X]` nonzero, `c ≠ 0`, bound `C·m` for large `m` |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | frames, cups |
| 3.9 | AbelianDualityOnTori §2.6 | yes | yes | `Splits` |
| 3.9 | FunctionFieldLeadingTerms §3.10 | yes | yes | clause (a) |
| 3.10 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clause (b): `K[T, T⁻¹]` is a principal ideal domain |
| 3.10 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | crystal theories |
| 3.10 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | the crystalline trace identity |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | the frame of a condition |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | clause (d) |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | the syntomic window comparison |
| 3.10 | AbelianDualityOnTori §2.6 | yes | yes | `Splits` |
| 3.10 | NeronModelsAndHeights §1.1 | yes | yes | the line and its ends |
| 3.10 | NeronModelsAndHeights §3.4 | yes | yes | volumes |
| 3.10 | NeronModelsAndHeightsPartII §1.1 | yes | yes | trace of a fibre |
| 3.10 | NeronModelsAndHeightsPartII §3.3 | yes | yes | heights, regulators |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | `Ш` |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | clause (a) reread: `Ш(A/K)` is torsion |
| 3.10 | FunctionFieldLeadingTerms §1.1 | yes | yes | fractions |
| 3.10 | FunctionFieldLeadingTerms §1.3 | yes | yes | leads |
| 3.10 | FunctionFieldLeadingTerms §1.5 | yes | yes | the two classes |
| 3.10 | FunctionFieldLeadingTerms §1.26 | yes | yes | L-fractions |
| 3.10 | FunctionFieldLeadingTerms §1.27 | yes | yes | clause (a) reread: families over a window, over the window of the line with open `𝕋_p` |
| 3.10 | FunctionFieldLeadingTerms §3.10 | yes | yes | through 3.9 |
| 3.10 | FunctionFieldLeadingTerms §5.16 | yes | yes | tame, passing |
| 3.10 | FunctionFieldLeadingTerms §5.20 | yes | yes | the class of the twisted length test |
| 3.10 | FunctionFieldLeadingTermsPartII §3.9 | yes | yes | the arithmetic package |
| 3.10 | FunctionFieldLeadingTermsPartII §4.13 | yes | yes | reread: `#Q = volume·p^((2j−1)d)`; bijectivity of `n` prime to `p` at each end; (eventual); (kills) for every prime `ℓ` and every `C > 0` at depth `C·m²` |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | clause (h): `deep_b(j)` |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §3.7 | yes | yes | clause (e) reread: a constant `C`, all `n > 0`, all `j ≥ C·n`; no class argument |
| 3.10 | FunctionFieldLeadingTermsPartIV §4.16 | yes | yes | `KT(f)` |
| 3.10 | FunctionFieldLeadingTermsPartIV §4.17 | yes | yes | reread: (a) the torus class over the window of the line, (b) the transfer class |
| 3.10 | AbelianDualityAndLiftingPartII 1.2 | yes (design) | yes | (UV) in clause (e), for a principal ideal domain |
| 3.10 | AbelianDualityAndLiftingPartII 3.5 | yes (design) | yes | (Mod) in clause (e) |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | weak universality |
| 3.12 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | clause (h) |
| 3.12 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | clause (e) |
| 3.12 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | clause (g) |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | clause (a) |
| 3.12 | FunctionFieldLeadingTerms §§1.3, 2.7, 4.23 and 5.20 | yes (four) | yes | leads; the class of cells; rationality; the test from the class of cells |
| 3.12 | FunctionFieldLeadingTermsPartII §§3.12 and 4.21 | yes (two) | yes | both classes hold |
| 3.12 | CrystalsAndSyntomicWindowsPartVII §3.7; FunctionFieldLeadingTermsPartIV §§4.16 and 4.17; AbelianDualityAndLiftingPartII 1.2 and 3.9 | yes | yes | 3.9 of the design: models over henselian pairs |

The rows without "reread" were confirmed by their heading at the current head; the text under them
is at the commit that both passes of round 1 read (the heads of those roadmaps have not moved), and
I rely on their reading for the clause-level content. The two heads that moved
(CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVII) were reread in the clauses cited:
the new commits touch other folders.

### The supplier addition

§RD.6.100 stands after §RD.6.99, the last unit of Layer RD.6 on main, in that unit's form (a `###`
heading, **Theorem.**, *Hypotheses.*, *Proof sketch.*, *Needs:* in the supplier's style, **Checks.**).
The supplier's README does not mention the id. Its `Suggested.lean` has no signatures for Layer RD.6,
so no declaration is owed. The statement is general (any commutative ring, `n` variables), has no
source line and is derived in its sketch; no record line, no gap. `additions.json` names the layer
as the supplier writes it. No roadmap on main or at an open head, and neither pinned library, states
a finite trace formula of this kind.

### Library names at the pins

Mathlib: `LaurentPolynomial.eval₂` (a ring map and a unit), `AddCommGroup.primaryComponent` (a
natural number, no primality asked), `AddCommGroup.torsion`, `Polynomial.gaussNorm`,
`Polynomial.isNonarchimedean_gaussNorm` (`0 ≤ c`), `Polynomial.gaussNorm_mul` (`0 < c`, a
nonarchimedean absolute value), `Padic.valuation`, `Padic.addValuation`, `Padic.valuation_ratCast`,
`FiniteField.sum_pow_units` (`−1` or `0`), `Submodule.natAbs_det_basis_change`,
`AddSubgroup.index_range_nsmul`, `HomotopyCategory.mappingConeCompTriangleh_distinguished`, the
homological instance of `HomotopyCategory.homologyFunctor`, `CochainComplex.mappingCocone`,
`WittVector.instIsDomain`, `Matrix.adjugate_apply`, `Matrix.mul_adjugate`, `Matrix.charpolyRev`
(`det(1 − X·M)`), `PadicInt.toZModPow`. Tau Ceti: `CochainComplex.mappingCocone.relativeCoordinates`
(for `ModuleCat R`), `CochainComplex.mappingCocone.mapOfHomotopy`,
`CochainComplex.mappingCocone.acyclic_mappingCocone_id`,
`Matrix.eval_charpolyRev_eq_det_one_sub_smul`, `TauCeti.Dagger.weakCompletion`,
`CochainComplex.bockstein`. All exist and say what the README says of them.

### Headline theorems and padding

Four headlines in the Summary. Two are stated (2.6(a), 3.9(e)), each with one definition with a real
body. Two are named in the module docstring as not statable, each with the carriers it lacks
(2.8(b); 3.10 with 3.12); I agree for both. Nothing is padding: neither theorem follows from one
library lemma, and there is no boundary case, example or restated definition. No `set_option`, no
`lemma`, no sorry'd data, no pull-request number, no process word, no machine path in the README,
the Lean file or the unit.

### Dependency and section checks

    depcheck: 168 roadmaps, 1162 edges, 0 problem(s)
    sections: 0 finding(s)

No UPWARD, CYCLE or `moved:` line; no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

### Copyright, licences and scope

Wording. Compared: the Summary and the route of 3.10 with `LeadingCoefficient/KatoTrihan.lean`
(OAI26lib lines 20–26 and 89–133); 3.9(e) and the docstring of `readouts_at_every_prime` with
`conclude`; 2.6(a) and the docstring of `dwork_trace_formula_window` with `trace_formula`; the
Provenance paragraph with OAI26TCD lines 50–51, 3134–3136 and 3460–3468; the Counterparts of 2.5
with Dwo62 lines 602–616. No sentence is shared; the longest common run is the name "the rank and
leading coefficient formulas".

Arrangement. The source cited most is the formal library, which has folders and no table of
contents. Its folder `LeadingCoefficient` is divided between Layers 1 and 3 and `DworkTrace` is
Layer 2; the order of the sections is forced by the lines of needs (2.4 → 2.5 → 2.6 → 2.8; 1.1 →
1.2 → 2.7 → 2.8 → 3.9 → 3.10).

Reuse. No table, figure or list is taken over. The two Lean theorems restate declarations of the
formal library, as the README says; see the last section.

Source independence: 7 passages compared with 3 sources (OAI26lib, OAI26TCD, Dwo62), none shared; largest share OAI26lib, 11 of 16 locator groups; contents compared with OAI26lib's folder layout as the References give it: independent; three of its files were read, the others were not.

Research link: 3.10 is the form over the torus, for the incomplete L-function, of the conditional leading-term theorem of Kato and Trihan (2003), as OpenAI's 2026 preprint on the Tate conjecture for divisors cites it (§§1.1, 13.2); 2.6(a) is a finite form of Dwork's trace formula (Dwork 1962, §2). Rests on the README's Provenance and on OAI26TCD and Dwo62, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): all four headlines are carried by the OpenAI collection's Lean library (github.com/openai/math, unrefereed), which meets the tests of published mathematics, personal mathematics and fit. Field: number theory. No cited author matches the pull request's author. Background: Kato–Trihan, Invent. Math. 153 (2003), not opened; Dwork, Publ. Math. IHÉS 12 (1962), read on Numdam.

Filed text: 11 sections compared (§§1–11 of board issue 45412, with its Scope, Conventions, Classes and "Why it matters"); departures: none. §4(b) and the opening of Layer 2 are carried as corrected (rows `corrected: F01` of the third design review, in the report of the package) and §10 as corrected (rows `corrected: F01, F02` of the second package repair); each agrees with its finding. The filed citations of TransferToTheTorus §1 follow that text to FunctionFieldLeadingTerms §§1.26, 1.27 and FunctionFieldLeadingTermsPartIV §§4.16, 4.17, which state it. The filed addition of §6 is §RD.6.100; its hypothesis `c < (q − 1)·M` contains the filed `M > c`. The filed status "proved in the collection's Lean development" of §§1–9 is carried by the Conventions; for §6(a), §9(d), (e) and §10 I opened the declarations and they bear it out.

## Beyond the filed text

3.12; the Checks and Examples; the two Lean statements; the comparison with Tau Ceti's Bockstein and
with Mathlib's Gauss norm. All are true by the tables above.

## Not verifiable

- The files of OAI26lib other than `LeadingCoefficient/KatoTrihan.lean`,
  `LeadingCoefficient/BirchSwinnertonDyer.lean` and `DworkTrace/Affine.lean` were not opened. So the
  declaration names in the source lines of the other sections, the sentence that every declaration
  behind Layers 1, 2 and 3.9 is a closed term without class arguments, and what the Provenance says
  of `Assembly/BirchSwinnertonDyer.lean` rest on the README. The names the three files use (`dwork`,
  `conclude`, `single_prime`, `readScore`, `tame_score`, `rawDet`, `val_abs`, `Score`, `TeichMoment`,
  `Readout`, `GmKT`) agree with the README's.
- KT03 is paywalled and recorded as uncertified; it is cited by its locator as OAI26TCD prints it.
- The printed page numbers 63 and 69–70 of OAI26TCD were not read from the pages; the section
  numbers and titles were.
- AbelianDualityAndLiftingPartII is a design on the board and may still change.
- TransferToTheTorus is a filed text on the board with no roadmap text yet; the README says only
  that it plans the proof of the transfer class.
- The Lean file was not elaborated in this pass.
- Ownership against open pull requests was checked for the heads given and against main, not beyond.

## Source issues

- none

## For the human reviewers

- **Licence.** `readouts_at_every_prime`, `Readout` and `dwork_trace_formula_window` restate `conclude`, `Readout` and `trace_formula` of github.com/openai/math (`LeadingCoefficient/BirchSwinnertonDyer.lean`, `ReadScore.lean`, `DworkTrace/Affine.lean`; Apache-2.0): same hypotheses and conclusions, different names and binders.
- **Licence.** `sources.toml` records the two OpenAI sources, read from the repository's raw files, under the licence class `author-page`; the repository states the Apache License 2.0.
- **Not tested.** OAI26lib carries 11 of 16 locator groups; three of its files were read, so wording and arrangement were checked against those and the README's file list alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3c46cda22f6b849cc0dacbdd8cc577f802bdc0ce", "job": "RT-FunctionFieldLeadingTermsPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
