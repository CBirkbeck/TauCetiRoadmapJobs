<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48656#issuecomment-8171860075 -->
Red team round 2 pass a (claude) of 3c46cda

Verdict: accepted

**Source independence:** 8 passages compared with 3 sources (OAI26TCD, Dwo62, one file of OAI26lib), none shared beyond a standard name of six words; largest share OAI26lib, 11 of 16 locator groups (one per section); contents compared with the file list of OAI26lib as the README's References give it (two folders, LeadingCoefficient and DworkTrace, against three layers): independent, the order being forced by the lines of needs of 2.5–2.8, 3.9 and 3.10; of OAI26lib only `LeadingCoefficient/KatoTrihan.lean` could be read.

**Research link:** 3.10 is the torus case, for the incomplete L-function, of the conditional leading-term theorem of Kato and Trihan (2003) as OAI26TCD §§1.1 and 13.2 cite it; 2.6(a) is a finite form of Dwork's trace formula (Dwork 1962, §2). Rests on the README's Provenance section and on OAI26TCD and Dwo62, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, not refereed), which carries all four headlines. Field: number theory. No cited author matches the pull request's author. Fit: Kato–Trihan, Invent. Math. 153 (2003) (venue read in OAI26TCD's bibliography); lowest rung is Mathlib's abelian groups and `p`-adic numbers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (no P1, no P2). One small correction, not blocking. The six remarks of round 1
(four small corrections and two format notes; that round had no finding) are all repaired at this
head, and no repair introduced an error: the one repair that added mathematics, the comparison with
Tau Ceti's Bockstein, was recomputed and is right. The full pass was then run again: every statement
of the README, both Lean theorems and the supplier unit were recomputed on instances (tables below),
every supplier section on a line of needs was opened at its current head (four heads have moved since
round 1), and the three sources with a text were opened at their locators.

Source independence: 8 passages compared with 3 sources (OAI26TCD, Dwo62, one file of OAI26lib), none shared beyond a standard name of six words; largest share OAI26lib, 11 of 16 locator groups (one per section); contents compared with the file list of OAI26lib as the README's References give it (two folders, LeadingCoefficient and DworkTrace, against three layers): independent, the order being forced by the lines of needs of 2.5–2.8, 3.9 and 3.10; of OAI26lib only `LeadingCoefficient/KatoTrihan.lean` could be read.

Research link: 3.10 is the torus case, for the incomplete L-function, of the conditional leading-term theorem of Kato and Trihan (2003) as OAI26TCD §§1.1 and 13.2 cite it; 2.6(a) is a finite form of Dwork's trace formula (Dwork 1962, §2). Rests on the README's Provenance section and on OAI26TCD and Dwo62, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, not refereed), which carries all four headlines. Field: number theory. No cited author matches the pull request's author. Fit: Kato–Trihan, Invent. Math. 153 (2003) (venue read in OAI26TCD's bibliography); lowest rung is Mathlib's abelian groups and `p`-adic numbers.

## Earlier remarks, checked at this head

Round 1 raised no finding. Its small corrections and format notes, one by one:

| remark of round 1 | repaired passage at this head | status |
|---|---|---|
| pass a, C01: "Both bounds are needed" did not say which | Layer 2, Examples (line 817): "Both lower bounds, `M ≥ 1` and `m ≥ 1`, are needed." The two sentences after it show each failing: `M = 0` gives discrepancy `1 − p^d` of valuation `0`; `m = 0`, `p = 2` gives `L(2) = 0` | repaired |
| pass b, C01: three supplier ids matched no family number | Conventions (lines 81–83): "FunctionFieldLeadingTerms §4.23, CrystalsAndSyntomicWindowsPartVI §0.8 and AbelianDualityAndLiftingPartII §3.9 are cited by this roadmap itself, and no family citation names them." True of the filed text, which cites Part I §§1–3, 5, 10, 15, 16, 20, CSW VI §§1, 3, 6, 7 and AbelianDualityAndLiftingPartII §§2(e), 5(e) only | repaired |
| pass b, C02: the comparison with `CochainComplex.bockstein` held in one degree only | Scope and ownership (lines 1261–1265): the library's map "in every degree `n`"; "`(x, y) ↦ y mod p` identifies `M ⫽ p` with `M/p` shifted by one, so `H¹(M[n] ⫽ p) ≅ Hⁿ(M/p)`, and its degree-`n` map is `β_p` of 1.1(d) for the shifted complex `M[n]`, up to the sign" | repaired (applied differently); recomputed below |
| pass b, C03: the first "consumer" was a supplier | Downstream consumers (lines 1152–1161): the first bullet now names the proof of the transfer class that TransferToTheTorus plans; the second calls FunctionFieldLeadingTermsPartIV "a supplier of this roadmap" that names 3.10 "only in the provenance of its assembly (its §5.14), which is no prerequisite" | repaired |
| pass b, N01: two sections named in 3.12 off its line of needs | 3.12, Route (line 1101): "(FunctionFieldLeadingTerms §2.25, not used here)"; Status (line 1107): "FunctionFieldLeadingTermsPartIV §3.9(c) (not used here)" | repaired |
| pass b, N02: "an integer `q`" for a natural number | `Suggested.lean`, docstring of `windowMatrix` (line 43): "a natural number `q`" | repaired |

The repair of pass b's C02 is new mathematics, so I recomputed it. For `M` with `p`-torsion-free
terms, `M ⫽ p` has differential `d(x, y) = (dx, p·x − dy)`; `(x, y) ↦ y mod p` is onto `(M/p)` one
degree down, a chain map up to the sign of the shift, with kernel `{(x, p·y′)}`, isomorphic to the
fibre of the identity, which is acyclic. A class of `H¹(M[n] ⫽ p)` is `(x, y)` with `dx = 0`,
`dy = p·x` (up to the sign of the shift); `β_p = −δ∘H¹(π)` sends it to the class of `(0, x)`, that is
to `x mod p`. The library's lemma `CochainComplex.bockstein_homologyπ` says the same: for `d y = p·x`
the class of `y mod p` goes to the class of `x mod p`. Instance `M = (ℤ → ℤ, ·p)` in degrees `0`, `1`:
the cocycle `(1, 1)` goes to `1̄ ∈ H¹(M/p)` on both sides. The repaired sentence is true.

The repair of pass b's C03 was checked at the head of FunctionFieldLeadingTermsPartIV (ba41abd): it
names this roadmap twice, in the provenance of its §5.14 and in its own list of consumers, and on no
line of needs.

Two small corrections of an earlier package round were marked "not actionable in this package" by the
last repair report of the package, with reasons: the line of needs of 2.6 names the added unit by its
layer because §RD.6.100 enters the supplier only when the unit is applied; and
AbelianDualityAndLiftingPartII is written without the section sign on the lines of needs because it
has no roadmap pull request. Both reasons hold today (no `RD.6.100` on main, whose Layer RD.6 ends at
§RD.6.99; no roadmap AbelianDualityAndLiftingPartII on main or at an open head), so neither is raised
again.

## C01 — The reference entry for Kato and Trihan says "the main theorem of Chapter I … as OAI26TCD cites it", and OAI26TCD does not say that

A reader of the References (line 1423) is told that the manuscript cites "the main theorem of
Chapter I, p. 541" of the article. The manuscript gives pages only: its introduction cites
"[39, p. 541]" (OAI26TCD line 50) and its §13.2 cites "[39, pp. 537, 541]" (OAI26TCD line 3135); the
words "main theorem" and "Chapter I" occur nowhere in it in connection with [39]. The article itself
is recorded as not read, and the Provenance section says that it "is named only as the manuscript
prints it". So the description of what stands on p. 541 rests on no text that was opened, and it is
attributed to a source that does not use it.

Smallest change: "[KT03] … Invent. Math. 153 (2003), 537–592: p. 541, as OAI26TCD cites it." The
`locator` of KT03 in `sources.toml` has the same words ("the main theorem of Chapter I, stated in the
introduction (p. 541)") and would change with it. No statement of the roadmap depends on this.

## Verified sound

**Counts.** Declarations read: 4 of 4 (every line of `Suggested.lean`). README targets read: 45
lettered statements in 11 sections (every line of the README) and the supplier unit §RD.6.100,
clauses (a), (b). Checks tested: 42 (38 in the README, 4 in the unit) and the 6 Examples. Source
locators verified: 6 (OAI26TCD §1.1 p. 2, §13.2 p. 63, §13.4 pp. 69–70, reference [39]; Dwo62 §2,
pp. 19–20; OAI26lib `LeadingCoefficient/KatoTrihan.lean`, the instance of `GmKT`). Library
declarations opened at the pins: 13 Mathlib, 6 Tau Ceti. Sibling citations checked: 44 rows of the
table below, in 14 roadmaps.

**Declarations of `Suggested.lean`** (no section variables: every binder stands in each signature;
the elaborated types recorded for this head were compared with the README; I ran no Lean).

| declaration | context | instances tried, values on each side | result |
|---|---|---|---|
| `windowMatrix` | `{S R I}`, `[CommRing S] [CommRing R]`, `f q M V`; index `I × Finset.Ioo (−M) M` | `q = 2`, `M = 2`, `V = T`: entry `1` exactly where `a − 2b = 1`, at `(1, 0)` and `(−1, −1)`, as the Check of 2.5 | real body; equals the matrix `A` of 2.6(a) |
| `dwork_trace_formula_window` | `[Fintype I] [DecidableEq I] [Fintype ι]`, `1 < q`, `c < M`, `0 < d`, `hV`, `ht` | Left side: cycles `(i_r)` and exponents `(k_r)` give `∏ f V_(i_r i_(r+1))(k_r)·Σ_s t_s^N`, `N = Σ k_r q^r`. Right side: `k_r = a_r − q·a_(r+1)` gives `N = (1 − q^d)·a_0`; conversely `a_0 = −N/(q^d − 1)`, `a_(r+1) = (a_r − k_r)/q` is integral and `|a_r| ≤ c/(q − 1) ≤ c < M`. `q = 2, d = 2, V = T, t = (1, ω, ω²)`: `Σ t³ = 3 = (4 − 1)·tr(A²) = 3·1`. `k = 0` in `ht`: the family has `q^d − 1` members in `R`. `I = ∅`: `0 = 0` | true as typed; equals 2.6(a) |
| `Readout` | `(S) [AddCommGroup S] (ℓ r m : ℕ) (x y reg u : ℤ)` | six premises in the README's order; `m = 1`: `1 < m` fails, holds for every `u`; `m = 2`: no `t` with `12t < 2`, `1 ≤ t`; an infinite primary part fails the first disjunct through `Finite`, not through `Nat.card = 0` | equals 3.9(b) |
| `readouts_at_every_prime` | `[AddGroup.FG X] [AddGroup.FG Y]`, `IsAddTorsion S`, `ℓ₀` prime with finite part, `0 < a, d, ν`, `r : ℕ`, `R : ℤ` | At `ℓ₀`, `t = ⌊(m − 1)/12⌋` meets every premise for large `m` with the first disjunct, so `u_m = len − x + reg` is constant and `m(R − r)` is constant: `R = r`. Then at each `ℓ` the second disjunct holds for large `m` and `len_ℓ S[ℓ^∞] = v_ℓ(a·#tor X·#tor Y/(d·ν))`, all `≥ 0`, of finite support. `X = Y = S = 0`: `a = d·ν`, conclusion `a = d·1·ν/1`. `FG` makes both torsion orders nonzero | true as typed; equals 3.9(e) |

**Adversarial pass on the README** (one row per statement; values computed in this pass).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, `X ⫽ n` and `δ` | `X = ℤ` in degree `0`; `fib(0 → ℤ)` | `H¹(ℤ ⫽ n) = ℤ/n`; `δ(1) = (0, −1) = −1` | as stated | none |
| Conventions, inversion cost | `A = (ℓ)`, `n = 1`; `A = (ℓ²)`, `n = 2` | kernel lengths `1 = v(ℓ)`, `2 = v(ℓ²)` | as stated | none |
| Conventions, ghosts | `(1, 1 − aX)` | `X·L′/L = Σ a^d X^d` | as stated | none |
| 1.1(b) probe length | `m = 5, t = 1, G = ℤ/ℓ⁶`, `β = ℓ·`; pair `(ι, id)` | `ker β = ℓ⁴A = A ∩ ℓ⁵G`; `5 + 1 = 6`; `(ι, id)` fails the kernel law | as stated | none |
| 1.1(c) reduction | `G = ⊕ℤ/ℓ^(a_i)`; `G = ℤ/ℓ³, m = 2` | `len G/ℓ^m G = Σ min(a_i, m) < m` forces every `a_i < m`; `2 = m`, `3 ≠ 2` | as stated | none |
| 1.1(d) levels | chain-map identities of `up`, `down`; `b = 1` | `d_c(x, by) = (dx, cx − b·dy)`; `d_b(ax, y) = (a·dx, bax − dy)`; `up′∘down = a` through `X ⫽ 1` | as stated | none |
| 1.1(e), (f) | ranges of `k`; `X = ℤ`, `n = m + 1` | `0 < n − m ≤ n` and `0 < m ≤ n` both in range; `ι(1) = ℓ ∉ ℓ^m·ℤ/ℓ^(m+1)` for `m ≥ 2` | `2m ≤ n` needed, as stated | none |
| 1.1(g) shear | differential after the shear | `n(x₂ − Φy₁) − g′y₁ + dy₂ = n x₂ − g y₁ + dy₂` with `g′ = g − nΦ` | as stated | none |
| 1.2(c) scores | frame `ar = 0`, `geo = ℤ`, `Φ = id` | `W_z = fib(−ℓ^m)`, `H¹(R_k) = (ℤ/ℓ^m)[ℓ^k]`, `H² = (ℤ/ℓ^m)/ℓ^k`, both of length `min(m, k)`, `H³ = 0`; score `m`; agrees with the Check of FunctionFieldLeadingTerms §5.16 | as stated | none |
| 1.3(a) | `T = S = ℤ/ℓ^a`; `ℚ_ℓ/ℤ_ℓ`; `ℓ = 2`, `Q = T = ℤ/3` | `a = 0 − 0 + a`; both triggers fail; `0 = 0`; lift of an `ℓ`-primary `s`: `ℓ^N τ` lies in the finite `image(bd)`, so `τ` is torsion and its `ℓ`-part maps to `s` | as stated | none |
| 1.3(b)–(d) | `X = ℤ`, `B = ℓℤ`; `X = ℤ ⊕ ℤ/2`; `r = 0` | `δ = 1`, `v_ℓ(ℓ) = 0 + 1`; `D = 2` for both bases; empty determinant `1`, `δ = 0`; `tor X` finite because `f` is injective on it | as stated | none |
| 2.4(a), (b) | `p = 2`: `4(X − 1)`, `4X² − 2X`; `X` | bounds `1` and `0`; `Q(y/2) = y(y − 1)` even; `X` has bound `−1`, not `0`; Gauss norm: `‖a_j‖p^j ≤ p^(−n)` iff `v(a_j) ≥ n + j` | as stated | none |
| 2.4(c) | `(1 − p⁵X, 1)`, `d = 2`; `(1 − pX, 1)`; induction step | `−p⁵`, precision `5 ≥ 2`; hypothesis fails at `j = 1`; `gh_a s_b` has precision `≥ 2d`, `v(j) ≤ d` | as stated | none |
| 2.4(d), (e) | `A = (0)`, `w = 1`; `A = (p²)`, `w = r = 2`; the row replaced by a unit vector | bound `0 ≠ 1`; cost `2`, no cost `1`; entry `1` needs `w_i − r + t_i − t_j ≤ 0`, the cap | as stated | none |
| 2.5(a)–(c) | `p = 2`, `V = T`, `M = 2`; both cases of `π(b′) − 3 ≥ δ(b′)` | `fred = 1 − X`, `1 − X/2`, bounds `−1`, `−2 ≥ −60`; `−3 ≥ −4` and `π ≥ 4 ⇒ 1 ≥ 0` | as stated | none |
| 2.5(d), (e) | `P = 1`, `u = p⁻¹`, `V = P·diag(1, p)`; `u = 1`; cap | `e = (1, 0)`, `diag = (p, 1)`; `1 = p^(e₂+1)` unsolvable; `δ + e + π(y) − π(x) ≤ 1 + ⌊M/b⌋` as `π(y) ≤ ⌊(M − 1)/b⌋` | as stated | none |
| 2.6(a) against the unit | transposition | `U_ij(qa − b) = f V_ji(b − qa) = A_((j,b),(i,a))`; `U(u^(q^(d−1)))⋯U(u) = (V(t)⋯V(t^(q^(d−1))))ᵀ` | case `n = 1` of the unit, `c < M ≤ (q − 1)M` | none |
| 2.6(b), (c) | `𝔽_4`; `V = 1`, `L = (1 − X/p, 1 − X)`; `n = 0` | sums `3` or `0`; `(p^d − 1)·1 − p^d(1 − p^(−d)) = 0`; at `n = 0` the difference lies in `W(k)`, precision `0` | as stated | none |
| 2.6(d) | the identity for `p^d(p^d − 1)·gh_d(ρ)` | both sides `−(p^d − 1)T_M + p^d(p^d − 1)T_N − (p^(2d) − p^d)g`; `v₃(72) = 2` | as stated | none |
| 2.7(b), (c) | `A = (p), C = (1), u = p, v = id`; the rule on `α·c` | `H⁰(D) = ker p`, `H²(D) = 0`, net `1 = v(p) − v(1)`; `α·(diag·c − z_m·W(P)·c)`, the rule being that of CrystalsAndSyntomicWindowsPartVI §3.6(d) with weights `w`, `P` on top and `1`, `V`, window `⌊m/2⌋` below | as stated | none |
| 2.8(a) | `V = 1`, `P = 1`, `diag = p`, `L = (1 − X/p, 1 − X)`; the Step | `det(p − zW) = p^(2M−2)(p − z)`, `det(1 − zW) = 1 − z`: horizon `2M − 2 − m = (−1 − m) + (2M − 1)`; `den(x) ≠ 0` follows from the equal valuations; `m = 8`: `21 > 5`, `32 ≥ 7` | as stated | none |
| 2.8(b) | `H ≥ 2(c + 1)`; `g = 0` | `c·m² < (c + 1)m² ≤ ⌊Hm²/2⌋`; `L` cross-equal to `1`, value of valuation `0` whether or not `den` vanishes; score `0` | as stated | none |
| 3.9(a) | exponents; second trigger; colength | `4(c + 2t) ≤ 12t < m`; `len T[ℓ^m] − len Q + len image(loc) ≤ (len G − m r − len Q) + c r + len tor X ≤ t`; `len ker ev − len j(T[ℓ^m]) = len E − len A` | as stated | none |
| 3.9(c), (d) | hypotheses of (a) from (c); `n = 25, r = 1` | `c = ⌊√m⌋ ≤ t`, `2m ≤ m²`, `H²(ar)/ℓ^m ≅ Hom(Y[ℓ^m], ℚ/ℤ)` of length `len tor Y ≤ t < m`; `600 < 625` | as stated | none |
| 3.10, step (6) and Checks | `ℓ = p`, `ℓ ≠ p`; a constant elliptic curve | `(2Hm² − 1)g` cancels; `gh_n = (p^n − 1)(α^n + β^n)/p^n`, fraction `(1 − (a/p)X + X²/p, 1 − aX + pX²)`, `L(1) = ((p + 1 − a)/p)/(p + 1 − a) = 1/p`; predicted `(N²/p)/N² = 1/p` | equal | none |
| 3.10 against the formal library | the instance of `GmKT` (OAI26lib lines 89–133) | twelve class arguments, those of the README; `H` beyond `max C T` and large for the determinant theorem (line 56); volume positive from the order of `Q` (lines 106–109) | the account is accurate | none |
| 3.12 | `(0, −1/p)` against `(0, 1/p)` | equal `v_ℓ` at every `ℓ` | as stated | none |
| §RD.6.100 (a), (b) | `n = 1, q = 2, d = 2, U = T, M = 2`; `M = 1 = c`; `n = 2, U = 1` | `θ`: `T ↦ T`, `T⁻¹ ↦ 1`, `1 ↦ 0`, `tr θ² = 1`, `3 = 3·1`; `0 ≠ 1` (sharp); `1 = 1`; `q|a_l| ≤ c + M − 1 < qM`; `N = (q^d − 1)a_0`, `|a_r| ≤ c/(q − 1) < M` | as stated | none |

**Headline theorems.** Four, in the README's Summary. Dwork's trace formula on windows and the
readouts at every prime are stated in `Suggested.lean`, each with one definition with a real body.
The determinant theorem at `p` and the input over the torus (with 3.12) are named in the module
docstring as not statable, with the missing carriers, and that is right: frames with scores, the
window comparison relation, Laurent coefficients and Teichmüller evaluation on the weak completion,
families, `Ш`, heights and volumes are not in the pinned libraries. Nothing in the file is padding.
No `set_option`, no `lemma`, no sorry'd data, no machine path, no process words in the README, the
Lean file or the unit.

**Supplier citations.** Every section is new, so every citation on a line of needs is listed. Heads
read: FunctionFieldLeadingTerms 8ed44a0, PartII 26b8165, PartIV ba41abd; CrystalsAndSyntomicWindows
d3b83dd, PartIII 5628443, PartIV 50f0c0d, PartV 123463e, PartVI bf1adea, PartVII 435acd9;
AbelianDualityOnTori 63da615; NeronModelsAndHeights 5ba7b08, PartII 6b51b47;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII f01f9a3;
PadicDifferentialEquationsAndRigidCohomology on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | fibres as mapping cocones in relative coordinates, `π`, the sign |
| 1.1(g) | CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1 | yes | yes | §1.1(a) frames, `hs`, goodness; (b) `cupMod` and `cup` |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1 | yes | yes | exchange of the two fibres; frames |
| 1.2 | FunctionFieldLeadingTerms §5.16 | yes | yes | tame (finite, zero off degrees 1, 2), the twist, passing at level `ℓ^(m²)` |
| 1.3 | NeronModelsAndHeightsPartII §3.3 | yes | yes | clause (d), `M/tors` and regulators |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 3.10 | yes | yes | §1.1(b) Newton's recurrence; §3.10 inversion cost |
| 2.5 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clause (k), the window `−j < i < j` |
| 2.5 | FunctionFieldLeadingTerms §3.10 | yes | yes | inversion cost |
| 2.6 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (c) `GW`; (d) coefficients and reductions; (e) Teichmüller evaluation "and likewise modulo `pⁿ`"; (j) supports, `pⁿ` divides `c_i(x)` for `c·n < |i|` |
| 2.6 | FunctionFieldLeadingTerms §§1.1 and 1.2 | yes | yes | ghost calculus; `gh_n(Det(A)) = −tr(Aⁿ)` |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (the unit this package adds) | the unit, id RD.6.100, the next free after §RD.6.99 on main | yes | written by layer until the unit is applied, as settled |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §§0.8, 2.3 and 3.6 | yes | yes | §2.3(b) squares and their complex; §3.6(d) the relation and its rule |
| 2.7 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (f)(iv) fixed points, (v) the exact sequence, (vi) the unit with `a_W(x) = (1 + p^m)x`, `m ≥ 1` |
| 2.7 | FunctionFieldLeadingTerms §3.10 | yes | yes | clause (b), cost `⌊n/2⌋`, no lift of `u`, `v` assumed |
| 2.8 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (j) common support of a matrix; (l) |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | clause (d) |
| 2.8 | FunctionFieldLeadingTerms §1.3 | yes | yes | clause (c): nonzero `P` over `ℚ_ℓ`, nonzero `c`, bound `C·m` for large `m` |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | frames and cups |
| 3.9 | AbelianDualityOnTori §2.6 | yes | yes | clause (b): `Splits`, the map onto `Hom(Y, ℤ/n)`, `L ≅ Hom(Y[n], ℚ/ℤ)` |
| 3.9 | FunctionFieldLeadingTerms §3.10 | yes | yes | clause (a) |
| 3.10 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clause (b), `K[T, T⁻¹]` a principal ideal domain |
| 3.10 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | clauses (g), (h) |
| 3.10 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | clause (e), "given the six inputs", `p^d·Σ tr(A_x)` against the ordered products |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §§1.1, 3.6 and 3.7 | yes | yes | §1.1(h); §3.7(e) with `C·n ≤ j` and the tail hypothesis |
| 3.10 | AbelianDualityOnTori §2.6 | yes | yes | |
| 3.10 | NeronModelsAndHeights §§1.1 and 3.4 | yes | yes | §1.1(b) the line and the torus; §3.4(c) volumes |
| 3.10 | NeronModelsAndHeightsPartII §§1.1 and 3.3 | yes | yes | trace of a monic polynomial with roots `|α|² ≤ 1/q`; heights, regulators |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 | yes | yes | §2.3(a): `Ш(A/K)` is torsion |
| 3.10 | FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16 and 5.20 | yes | yes | §1.5(b): every lead has `a > 0`; §5.20(a): tame and passing with value `v_ℓ(L(1 + ℓ^m))`, given `ℓ` bijective at both ends |
| 3.10 | FunctionFieldLeadingTermsPartII §§3.9 and 4.13 | yes | yes | §4.13(a) `#Q = vol·p^((2j−1)d)`, bijectivity of `n` prime to `p`; (b) (eventual), (kills) at depth `C·m²`, `ℓ = p` allowed |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §§1.1 and 3.7 | yes | yes | §1.1(h); the headline of §3.7(e), `j ≥ C·n` |
| 3.10 | FunctionFieldLeadingTermsPartIV §§4.16 and 4.17 | yes | yes | `lead(f, d)`, `KT(f)`; the torus class (a) |
| 3.10 | AbelianDualityAndLiftingPartII 1.2; AbelianDualityAndLiftingPartII 3.5 | design text on the board only | yes there | (UV) in 1.2(e), (Mod) in 3.5(e); see Not verifiable |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | weak universality on test rings |
| 3.12 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | clause (h), given weak universality |
| 3.12 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | |
| 3.12 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | clause (g), `C = a + 2b + 2` |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | |
| 3.12 | FunctionFieldLeadingTerms §§1.3, 2.7, 4.23 and 5.20 | yes | yes | §2.7(e) the class of cells; §4.23(d) "with no hypothesis"; §5.20(c) from the class of cells alone |
| 3.12 | FunctionFieldLeadingTermsPartII §§3.12 and 4.21 | yes | yes | clause (b) of each: the class holds |
| 3.12 | CrystalsAndSyntomicWindowsPartVII §3.7 | yes | yes | "takes no class argument" |
| 3.12 | FunctionFieldLeadingTermsPartIV §§4.16 and 4.17 | yes | yes | |
| 3.12 | AbelianDualityAndLiftingPartII 1.2; AbelianDualityAndLiftingPartII 3.9 | design text on the board only | yes there | 3.9 gives (Mod) "with no named class" |
| RD.6.100 | (the supplier's own) §RD.6.6 | yes, on main | yes | the identity `θ(σ(a)·v) = a·θ(v)` that defines a Dwork operator |

Off the lines of needs I also opened FunctionFieldLeadingTermsPartIV §§2.3(c), 3.9(c), 4.10(e), (f)
and 5.14: each exists and says what the README says of it.

**The supplier addition.** One unit, §RD.6.100, for Layer RD.6 of
PadicDifferentialEquationsAndRigidCohomology. On main that layer's last unit is §RD.6.99 and the
supplier's README names no RD.6.100, so the id is the next free one; the heading level and the parts
(Theorem, Hypotheses, Proof sketch, Needs, Checks) are those of §RD.6.99, and the line of needs is
written as the layer writes it. The statement is in the supplier's generality (any commutative ring,
`n` variables); it carries no source line, no record line and no gap, and its proof sketch derives
it from the definitions (recomputed above). The record of the addition names the layer as the
supplier's heading writes it. The supplier's Lean file states no declaration for Layer RD.6 (its two
mentions of RD.6 are in its docstring), so none is owed. No roadmap on main or at an open head, and
neither pinned library, states a finite trace formula of this kind, and no other open pull request
adds that id to the supplier.

**Library declarations**, opened at the pins: Mathlib `AddCommGroup.primaryComponent` and
`AddCommGroup.torsion` (subgroups, no primality instance), `LaurentPolynomial.eval₂` (a ring map and a
unit), `FiniteField.sum_pow_units`, `Submodule.natAbs_det_basis_change`, `AddSubgroup.index_range_nsmul`, `Padic.addValuation`,
`Padic.valuation_ratCast`,
`Polynomial.isNonarchimedean_gaussNorm`, `Polynomial.gaussNorm_mul`, `Matrix.adjugate_apply`,
`WittVector.instIsDomain`, `HomotopyCategory.mappingConeCompTriangleh_distinguished`; Tau Ceti
`CochainComplex.mappingCocone.relativeCoordinates`, `CochainComplex.mappingCocone.mapOfHomotopy`,
`CochainComplex.mappingCocone.acyclic_mappingCocone_id`,
`Matrix.eval_charpolyRev_eq_det_one_sub_smul` (`A.charpolyRev.eval t = (1 − t • A).det`),
`TauCeti.Dagger.weakCompletion`, `CochainComplex.bockstein` (for every `n : ℤ`, under
`IsSMulRegular (M.X n) p`). Neither pinned library has a declaration that states either theorem (searched by the constants of
each conclusion).

**Sources.** OAI26TCD: the sentence on Kato and Trihan is on printed p. 2 (OAI26TCD line 50); §13.2
"The leading coefficient" on p. 63 with [39, pp. 537, 541] (line 3134); §13.4 "The Frobenius
polynomial" begins on p. 69 (line 3447) and the sentence on deriving the identity directly is on
p. 70 (line 3467); [39] is Kato–Trihan, Invent. Math. 153 (2003), 537–592 (line 3845). Dwo62: §2
"Spectral Theory" (line 516); the characteristic series as the common limit of the determinants of
two truncations, printed pp. 19–20 (lines 602–615; the printed numbers were read from the running
heads). OAI26lib, `LeadingCoefficient/KatoTrihan.lean`: as in the table above.

**Wording, arrangement, reuse.** Compared: the three sentences of the Provenance section beside
OAI26TCD lines 50–51, 3134–3136 and 3467–3468; the Counterparts of 2.5 beside Dwo62 lines 607–615;
the proof sketch of the unit beside Dwo62 lines 528–545; the Route of 3.10, its closing paragraph and
the docstring of `readouts_at_every_prime` beside OAI26lib lines 20–26 and 89–133. The longest shared
run is six words ("the rank and leading coefficient formulas"), a standard name. The source cited
most is a set of Lean files without a table of contents; against its file list the folder
LeadingCoefficient is split between Layers 1 and 3 and DworkTrace is Layer 2. No table, figure or
list is taken over.

**Dependency check.**

    depcheck: 168 roadmaps, 1162 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); FunctionFieldLeadingTerms (#9842 at 8ed44a0); NeronModelsAndHeightsPartII (#9835 at 6b51b47); CrystalsAndSyntomicWindows (#9840 at d3b83dd); AbelianDualityOnTori (#9832 at 63da615); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 123463e); NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartVII (#9849 at 435acd9); FunctionFieldLeadingTermsPartII (#9869 at 26b8165); FunctionFieldLeadingTermsPartIV (#9893 at ba41abd); CrystalsAndSyntomicWindowsPartIII (#9802 at 5628443)
    sections: 0 finding(s) against 04979471e136 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Policy.** The pull request changes only the package folder (the README, the Lean file, the record
and the unit of the addition, the metadata) and its reports.

Filed text: 11 sections compared (§§1–11 of board issue 45412, with its Scope, Statuses, Conventions and Classes paragraphs); departures: none

Notes on that comparison. §4(b) and the opening of Layer 2 are carried as corrected by an earlier
design review (rows `corrected: F01` in the reports of the package), which I checked on `P = 4(X − 1)`,
`P(1) = 0`: the filed gloss "a lower bound for the valuations" fails at a root, the carried one does
not. §10 is carried as corrected by an earlier repair (rows `corrected: F01, F02`). The filed
citations of TransferToTheTorus §1(a), (c)–(e) follow that text to where the board placed it
(FunctionFieldLeadingTerms §§1.26, 1.27; FunctionFieldLeadingTermsPartIV §§4.16, 4.17), and I
confirmed that those sections state it. The filed addition of §6 is §RD.6.100, with the filed case
`M > c` named inside the weaker `c < (q − 1)·M` that the filed Check itself records. The filed
statuses are carried: "proved in the collection's Lean development" for Layers 1, 2 and 3.9, and for
3.10 from its twelve classes, T1 and T2 as filed. The filed line numbers of library files became
declaration names. 3.12, the Checks, the Examples and the two Lean statements are beyond the filed
text and are true by the tables above.

## Not verifiable

- The files of OAI26lib other than `LeadingCoefficient/KatoTrihan.lean`: only that file's text was
  available to me. So the declaration names in the source lines of 1.1–2.8 and 3.9, and the sentence
  of the Conventions that every declaration behind Layers 1, 2 and 3.9 is a closed term without class
  arguments, were not opened. The names the read file uses (`dwork`, `conclude`, `readScore`,
  `tame_score`, `rawDet`, `val_abs`, `Score`, `TeichMoment`, `GmKT`, `IsL`) agree with the README's.
- KT03: recorded as not read (behind a paywall); cited only as OAI26TCD prints it (C01 is about the
  one place where the README says more).
- AbelianDualityAndLiftingPartII has no roadmap pull request and no package text in the checkout I
  was given; its 1.2(e), 3.5(e) and 3.9 were read in its design text on the board, which may still
  change.
- TransferToTheTorus exists only as a filed text on the board; "plans the proof of the transfer class
  from the torus class and further classes" was checked against that alone.
- The Lean file was not elaborated in this pass (read-only); the types compared are those recorded
  for this head.
- Ownership against open pull requests was checked, by object, for the heads given to me and against
  main; not beyond.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean`'s `Readout`, `readouts_at_every_prime` and `dwork_trace_formula_window` restate declarations of github.com/openai/math (`LeadingCoefficient/ReadScore.lean`, `LeadingCoefficient/BirchSwinnertonDyer.lean`, `DworkTrace/Affine.lean`; Apache-2.0, per the README's References); those three files were not readable here.
- **Not tested.** OAI26lib carries 11 of 16 locator groups; only `LeadingCoefficient/KatoTrihan.lean` of it was readable, so wording and arrangement were checked against that file and the README's file list alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3c46cda22f6b849cc0dacbdd8cc577f802bdc0ce", "job": "RT-FunctionFieldLeadingTermsPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
