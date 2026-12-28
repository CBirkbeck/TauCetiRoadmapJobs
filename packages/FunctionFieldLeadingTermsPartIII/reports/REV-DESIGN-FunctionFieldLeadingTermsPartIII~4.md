<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48360#issuecomment-8151373371 -->
Review (claude) of adf19b1

Verdict: accepted

**Source independence:** 21 passages compared with 3 sources (the eleven sampled sections and six docstrings of OAI26lib, one passage of Dwo62, three of OAI26TCD), none shared beyond forced terms (longest shared run six words, "the rank and leading coefficient formulas"); largest share OAI26lib, 12 of 13 locator blocks; contents compared with OAI26lib's module list: independent (LeadingCoefficient is split between Layers 1 and 3, DworkTrace is Layer 2, and the Needs lines 1.2→1.1, 2.5→2.4, 2.6→2.5, 2.7→1.2 and 2.5, 2.8→2.4–2.7, 3.9→Layer 1, 3.10→1.2, 2.6, 2.8, 3.9 force the order). KT03 was not read (uncertified in the manifest).

**Research link:** 3.10 is the torus input to the function-field Birch–Swinnerton-Dyer formula of OpenAI (2026), OAI26TCD §§1.1, 13.2, 13.4, carried by OAI26lib's assembly; Kato–Trihan (2003) is the published conditional theorem named there; Dwork (1962), §2, is the background of the window Fredholm polynomials. Rests on the texts opened and on the README's provenance section.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry, feeding BSD. Dwork's venue, Publications Mathématiques IHÉS 12 (1962), was read; Kato–Trihan's Inventiones Mathematicae 153 (2003) citation was verified in OAI26TCD. The lowest ingredients are native finite-group, matrix and p-adic algebra.

**Summary.** The design is accepted: the one finding of round 3 (the Gauss-bound gloss that applied the ordinary valuation to zero) is repaired in all four places where the pattern stood, and I found no new finding. Every statement of the eleven sampled sections was recomputed on instances and checked against the formal library's text at its locator, and the family suppliers' cited clauses were opened in their design texts. There are three small corrections and two format notes, none blocking.

Source independence: 21 passages compared with 3 sources (the eleven sampled sections and six docstrings of OAI26lib, one passage of Dwo62, three of OAI26TCD), none shared beyond forced terms (longest shared run six words, "the rank and leading coefficient formulas"); largest share OAI26lib, 12 of 13 locator blocks; contents compared with OAI26lib's module list: independent (LeadingCoefficient is split between Layers 1 and 3, DworkTrace is Layer 2, and the Needs lines 1.2→1.1, 2.5→2.4, 2.6→2.5, 2.7→1.2 and 2.5, 2.8→2.4–2.7, 3.9→Layer 1, 3.10→1.2, 2.6, 2.8, 3.9 force the order). KT03 was not read (uncertified in the manifest).

Research link: 3.10 is the torus input to the function-field Birch–Swinnerton-Dyer formula of OpenAI (2026), OAI26TCD §§1.1, 13.2, 13.4, carried by OAI26lib's assembly; Kato–Trihan (2003) is the published conditional theorem named there; Dwork (1962), §2, is the background of the window Fredholm polynomials. Rests on the texts opened and on the README's provenance section.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry, feeding BSD. Dwork's venue, Publications Mathématiques IHÉS 12 (1962), was read; Kato–Trihan's Inventiones Mathematicae 153 (2003) citation was verified in OAI26TCD. The lowest ingredients are native finite-group, matrix and p-adic algebra.

## Earlier findings and repairs

| Earlier item | Disposition | Repaired passage and what I recomputed |
| --- | --- | --- |
| Round 3 F01, the gloss of 2.4(b) | Repaired | 2.4(b) now reads “every value of `P` on the disc `v(x) ≥ −1` … has precision `n`; equivalently, every nonzero value there has valuation at least `n`”. At `p = 2`, `P = 4(X − 1)`, `n = 1`: `P(1) = 0` (every precision), `P(1/2) = −2` (`v = 1`), `P(0) = −4` (`v = 2`). At the edge, `P = X`, `n = −1`, `x = 1/p`: `v = −1 ≥ −1`. |
| Round 3 F01, the route of 2.4(b) | Repaired | “for `P ≠ 0` a bound is the minimum of `v(a_j) − j` over the support of `P` … and for `P = 0` every integer is a bound”; “each term `a_j x^j` has precision `n + j ≥ n`”. Support minima: `1 ↦ 0`, `X ↦ −1`, `4(X − 1) ↦ min(2, 1) = 1`. The term `a_1 x` of `P = 1` at `x = 1` is `0`, of precision `1`. |
| Same pattern, Conventions and the opening of Layer 2 | Repaired | Both now say “a lower bound in the sense of precision (2.4(a)): it bounds the valuations of nonzero elements from below, and `0` meets every bound”. See N01 for the one word that is still too wide. |
| New Check *Zero values* (added by the repair) | True | `Q = 4X² − 2X` at `p = 2`: `Q(y/2) = y(y − 1)` is even for `y ∈ ℤ_2` (values `0, 0, 2, 6` at `y = 0, 1, 2, 3`), so every value on the disc has precision `1`; its coefficients ask `v(−2) = 1 ≥ n + 1` and `v(4) = 2 ≥ n + 2`, so the best Gauss bound is `0`. Gauss norms at radius `2`: `P ↦ max(1/4, 1/4·2) = 1/2`, `Q ↦ max(1/2·2, 1/4·4) = 1`, agreeing with the Compatibility bullet. |
| Round 2 F01, F02, C01, C02 and the earlier primary-image repair | Still intact | 2.5 Check on zero columns, the `M ≥ 1` and `m ≥ 1` bounds of the 2.8 example, `Matrix.eval_charpolyRev_eq_det_one_sub_smul`, `TauCeti.Dagger.weakCompletion` and `image(bd) ∩ T[ℓ^m] = image(bd)[ℓ^∞]` read as the round-3 table quotes them. |
| Earliest finding on supplier admission | Settled, not raised again | The family suppliers that are not yet roadmaps of the repository are the board's to admit; the reason given stands. What has changed since round 3: the design texts of FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, CrystalsAndSyntomicWindowsPartV and CrystalsAndSyntomicWindowsPartVII can now be read on the board, and I opened every clause this design cites in them (table below). TransferToTheTorus still has no design text. |

The repaired pattern (an ordinary valuation applied to a quantity that can vanish) was searched in the whole text. Every remaining `v(·)` is applied to a quantity the text makes nonzero: `det A` under an inversion cost (Conventions, 2.4(e), 2.7(b), (c)); `fred(V, M, u)(z) ≠ 0` (2.5(e)); `num(x)`, `fred(V, N, 1)(x)` in the step of 2.8(a), which also proves `L(z_m) ≠ 0`; `D(h, x, y) ≠ 0` (1.3, 3.9); `a, d, ν > 0` (3.9(e)); and the two places that do evaluate at a zero say so (`L(2) = 0` at `p = 2`, `m = 0` in the Examples of Layer 2; `g = 0` in 2.8).

## C01 — The status phrase “Proved in the collection's Lean development” is defined in the Conventions and then applied to no statement

A reader who wants to know which sections the formal library proves finds the definition of the phrase (Conventions, *Statuses*) and then never meets the phrase again; the filed text (board issue 45412) puts it on each of its §§1–9. The substance is there: the same bullet says that every declaration behind Layers 1 and 2 and 3.9 is a closed term without class arguments, and I confirmed that for the sampled declarations (for example `Probes.length`, `Bound.eval`, `trace_formula`, `horizon`, `dwork`, `level`, `conclude` are theorems with proof terms in the library's text). So no status is weakened; the sentence only fails to say what it is for.

The smallest change: end that sentence with “so Layers 1 and 2 and 3.9 are proved in the collection's Lean development in this sense, and 3.10 is proved there from its twelve classes”.

## C02 — “`A[ℓ^∞]` is finite if and only if it has finite length” reads falsely beside the convention `len_ℓ = 0` for infinite groups

The bullet *Lengths and primary parts* defines `len_ℓ(H) = 0` for infinite `H` two lines earlier, so “has finite length” read with that `len_ℓ` holds for every group: `ℚ_ℓ/ℤ_ℓ` is `ℓ`-primary and infinite and has `len_ℓ = 0`. The sentence is true for the length of a `ℤ`-module (an `ℓ`-primary group of finite length is finitely generated and torsion, hence finite), and no route uses it with the other reading; 1.3's Check on `ℚ_ℓ/ℤ_ℓ` already treats that group correctly.

The smallest change: “finite if and only if it has finite length as a `ℤ`-module (not: `len_ℓ` finite, which every group has)”.

## C03 — In the Summary, “for all large `H` and `m`” hides that the threshold for `m` depends on `H`

The third headline bullet can be read as a joint statement (one `H₀` and one `m₀`), which is stronger than 2.8(b) and than the library's theorem (`∀ᶠ H, ∀ᶠ m`), and which the route does not give. In the route of 2.8(a) the level must satisfy `⌊m²/64⌋ ≥ −floorCost(I, c + 1 + 64H) = 4·#I·(8(c + 1 + 64H) − 1)`; for `g = 1` (`#I = 2`), `c = 0` this is `m² ≥ 265 728` (`m ≥ 516`) at `H = 1` and `m² ≥ 1 052 160` (`m ≥ 1026`) at `H = 4`. Statement 2.8(b) itself has the right order.

The smallest change: “for all large `H`, and then for all large `m` (how large depending on `H`)”.

## N01 — “Every bound of Layer 2 is a lower bound” is too wide by one word

Layer 2 also uses upper bounds for valuations of nonzero elements (`v(det A) ≤ Σ w − r + n` in 2.4(e), the hypothesis of 2.5(e), the growth bound and “valuation at most `β`” in 2.8). “Every Gauss bound and every precision of Layer 2 …” would say what is meant, in the Conventions and in the opening line of Layer 2.

## N02 — The first two headline bullets of the Summary use `R`, `r` and `d` without introducing them

“… `+ m(R − r)`, then `R = r`” and “`q^d − 1`” would read cold with “for integers `r ≥ 0` and `R`” and “for `d > 0`”, as 3.9(e) and 2.6(a) have them.

## Verified sound

The design has three layers, eleven numbered sections, 42 plan targets, 45 plan tests and one planned supplier addition. I read every statement, route, Check and `*Needs:*` line, recomputed the routes of Layer 2 and of 3.9(d), (e) in full, and checked the eleven sampled sections against the formal library. I found no route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no copied passage, no computational algorithm, no machine path and no process residue in the README. This lane does not elaborate, and a design has no `Suggested.lean`: no build, one-tactic probe or `#check` comparison is claimed. The *Acceptance test* bullet names the headlines statable on native carriers (1.1(b), (c), 1.3, 2.4, 2.5(c), (e), 2.6(a), (b), 3.9(b), (d), (e)) and says which are not and why; I checked the carriers it names at the pins (below).

### Adversarial computations

Ordinary valuation of `0` is `0`; precision holds at `0` for every bound. Rows marked (machine) were computed with exact integer or rational arithmetic.

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| 1.1(b) probe length | `G = ℤ/ℓ^6`, `m = 5`, `t = 1`, `β = ℓ·`; then `β = id` | `ker β = ℓ^4 A = A ∩ ℓ^5 G`; `M = ℓ·`, `len ker M = 1`; `6 = 5 + 1`. With `β = id`: `ker = 0 ≠ ℓ^4 A`, and the formula would give `5` | holds; the kernel law excludes the wrong `β` |
| 1.1(c) reduction | `G = ⊕ ℤ/ℓ^(a_i)`; `G = ℤ/ℓ^3`, `m = 2` | `len(G/ℓ^m G) = Σ min(a_i, m) < m` forces every `a_i < m`, so `G/ℓ^m G = G`; second case `len A = 2 = m`, `len G = 3` | holds; `<` is needed |
| 1.1(d) levels | `X = ℤ[0]`, `a = b = 2` | `H¹`: `0 → ℤ/2 → ℤ/4 → ℤ/2 → 0` (`y ↦ 2y`, reduction), exact; degree 0 of the complexes: `ℤ → ℤ → ℤ` (`id`, `×2`), image `ℤ`, kernel `0` | holds; not a short exact sequence of complexes |
| 1.1(e) | `X = ℤ[0]`, `(m, n) = (2, 4)` and `(2, 3)` | `ι(1) = ℓ^2 ∈ ℓ^2·ℤ/ℓ^4`; `ι(1) = ℓ ∉ ℓ^2·ℤ/ℓ^3` with `β = 0` | `2m ≤ n` separates |
| 1.1(g) shear | general degree `i` | second coordinate of `d′∘shear`: `n(x₂ − Φy₁) − (1 − (1+n)Φ)y₁ + dy₂ = n x₂ − (1 − Φ)y₁ + dy₂`; first: `(1 − Φ)x₁ − dx₂ − Φ(n x₁ − dy₁) = (1 − (1+n)Φ)x₁ − d(x₂ − Φy₁)` | intertwines; `+Φy₁` would need twist `1 − n` |
| 1.2(a), (c) | `ar = 0`, `geo = ℤ[0]`, `Φ = id`, levels `k` | `H¹(W_z) = ℤ/ℓ^m`; `len H¹(R_k) = len H²(R_k) = min(m, k)`, `H³ = 0`; net `min(m, k)`; score `m` at `k = m²` | holds |
| 1.3(a) | `T = S = ℤ/ℓ^a`, `Q = 0`; `ℓ = 2`, `Q = T = ℤ/3` | `a = 0 − 0 + a`; second: `len_2 T[2] = 0 = 0 − 0 + 0` | holds |
| 1.3(c), (d) | `X = ℤ ⊕ ℤ/2`, `h = 2ac`; `B = ℓℤ ⊂ ℤ`, `Q = ℤ/ℓ` | `D = 2` for `(1, 0)` and `(1, 1)`; `δ = 1 ≤ c·r = 1`, `v_ℓ(ℓ) = v_ℓ(1) + 1` | holds |
| 2.4(a) | `x − y` of precision `n`, `v(y) < n` | `x = y + (x − y)` has `v(x) = v(y)` by the ultrametric equality; `x^0 = 1` has precision `0·n` | holds |
| 2.4(b) | rows of the repair table above | as there | holds |
| 2.4(c) integration | induction; `R = (1 − p⁵X, 1)`, `d = 2`; `R = (1 − pX, 1)` | `j·s_j = Σ gh_a s_(j−a)`: right side precision `≥ 3d − a ≥ 2d`, `v(j) ≤ d`, so `s_j` has precision `d`; coefficient `j ≤ d` of `(s − 1)·den`: `d + C + b`. Example: `gh_j = −p^(5j)`, `5j ≥ 6 − j`; `−p⁵` has precision `5 ≥ 2`. Second: `gh_1 = −p`, `1 < 5`, and `−p` has precision `1 < 2` | holds; hypothesis separates |
| 2.4(d) | Leibniz term for `σ`; `A = (0)`, `w = 1` | `Σ_i (w_σ(i) + t_σ(i) − t_i) = Σ w`; `det = 1` has bound `0`, not `1` | holds; `w ≤ 0` needed |
| 2.4(e) | adjugate entry `(i, j)`; `A = (p²)`, `w = r = 2` | row `j` replaced by `e_i`: the entry `1` needs `w′_i + t_i − t_j ≤ 0`, i.e. the cap; precision `Σw − r`; `B = pⁿ adj/det` has precision `n + Σw − r − v(det) ≥ 0`. Example: cost `2` with `B = (1)`; cost `1` would need `B = 1/p` | holds; bound sharp |
| 2.5(a)–(c) | `p = 2`, `V = T`, `M = 2`; (machine) `V(k) = 2^|k|`, `M = 3` | entries at `(1, 0)`, `(−1, −1)`; `fred = 1 − X`, `1 − X/2`, bounds `−1`, `−2`. Second: `fred(·, 3, 1/2) = 1 − 13X/2 − 1320X² − 1089X³/2`, best bound `−4`; `u = 1`: best bound `−1`; both `≥ floorCost = −60`. Entry estimate: `|a − pb′| > b(2π(b′) − π(a) − 1)` and `π(b′) − 3 ≥ δ(b′)` in both cases | holds |
| 2.5(d), (e) | `I` a point, `P = V = 1`, `e = 1`, `u = 1/p`, `diag = p` | `H = p − zW = (1 − (z/p)W)·p`; `det H = p^(2M−1)(1 − z/p)`; `weight = 2M − 1`; cap: `δ + e + π(y) − π(x) ≤ 0 + 1 + ⌊M/b⌋` | holds |
| 2.6(a) | (machine) `q = 3`, `d = 2`, `M = 2`, `c = 1`, random `2 × 2` coefficients over `𝔽_17`, the 8 eighth roots of unity; `q = 2`, `d = 3` over `𝔽_29`, 7 seventh roots; the same with `M = 1 = c` | `15 = 15`; `5 = 5`; with `c = M`: left `5`, right `0` | holds, product order as stated; `c < M` is needed |
| planned addition (RD.6) | (machine) `n = 2`, `q = 2`, `d = 2`, `c = 1`, `M = 2`, random scalar `U` over `𝔽_7`, 9 pairs of cube roots; by hand `n = 1`, `U = T` | `(q^d − 1)^n·tr(θ²) = 6 = Σ_s U(u_s²)U(u_s)`; by hand `θ`: `T ↦ T`, `T⁻¹ ↦ 1`, `1 ↦ 0`, `tr(θ²) = 1`, right side `3` | holds; transpose and `u_s = t_s⁻¹` give 2.6(a) |
| 2.6(b) | `k = 𝔽_4` | power sums `3, 0, 0` for `j ≡ 0, 1, 2 (mod 3)` | holds |
| 2.6(c) | `V = 1`, `L = (1 − X/p, 1 − X)` | `tr(W^d) = 1` for `M ≥ 1`; `(p^d − 1) − p^d(1 − p^(−d)) = 0`; `M = 0`: `1 − p^d`, valuation `0` | holds; `M ≥ 1` needed |
| 2.6(d) | identity for `ρ`; the constant example | `p^d(p^d − 1)gh_d(ρ) = −[(p^d − 1)T_M − p^d g] + p^d[(p^d − 1)T_N − p^d g]` (the `g` terms sum to `−p^d(p^d − 1)g`); example: `(1 − x/p)(1 − x) − (1 − x)(1 − x/p) = 0` | holds |
| 2.7(b) | `A = (p)`, `C = (1)`, `u = p·`, `v = id`; `A = (1)`, `C = (p)`, `u = id`, `v = p·`; `A = C = (p)`, `u = v = 0` | nets `1 − 0`, `0 − 1`, `1 − 1`, equal to `v(det A) − v(det C) = 1, −1, 0` | holds |
| 2.7(c) | slot rule on `α·c`, `a_W(α) = z_m α` | `α·(diag_i c − z_m Σ P(l − p l′) c)`; with `φ_W` in the rule: `z_m⁻¹` | holds; matches the supplier's rule |
| 2.8(a) | step inequalities; `I` a point, `P = V = 1`, `L = (1 − X/p, 1 − X)`, `m ≥ 1`, `M ≥ 2` | `3β < ⌊m²/3⌋`, `5β < ⌊m²/3⌋`, `6β + 1 ≤ ⌊m²/2⌋` from `64β ≤ m²`. Example: `det A = p^(2M−2)(p − z_m)`, `det B = 1 − z_m = −p^m`, so `v(det A) − v(det B) = 2M − 2 − m`; formula: `v(L(z_m)) + weight = (−1 − m) + (2M − 1)` | equal |
| 2.8(b) | column relation; `H ≥ 2(c + 1)` | first block `p⁻¹·P·p = P`, second `p⁻¹·pP·1 = P`; `c m² < (c + 1)m² ≤ ⌊Hm²/2⌋`; threshold in `m` grows with `H` (C03) | holds as stated in 2.8(b) |
| 3.9(a) | `r = 0`, `X = Y = B = Q = 0`, `T = S = A = E = G = ℤ/ℓ`, `c = 0`, `t = 1`, `m = 13`; `G = ℤ/ℓ²` | `1 − 0 − 0 = 1 − 0 + 0`; the second `G` would force `A = G[ℓ^m] = ℤ/ℓ² ≠ T` | holds |
| 3.9(b), (d) | `m = n²`, `t = n + nr`; `r = 1`, `n = 25`; `m = 1, 2` | `12t = 600 < 625`; `u + n²(R − r)` constant in `n` forces `R = r`; no admissible `t` at `m ≤ 2` | holds |
| 3.9(e) | `X = Y = S = 0`; general | `v_ℓ(a) − v_ℓ(ν) + m(R − r) = v_ℓ(d)`; in general `len S[ℓ^∞] = v_ℓ(a·#tor X·#tor Y/(dν))` | holds |
| 3.10 | constant `E: y² = x³ − x` over `𝔽_3`; exponent identity | `#E = 4`, `vol = 16/3`, predicted `1·1·(16/3)/16 = 1/3`; `L(1) = ((p + 1 − a)/p)/(p + 1 − a) = 1/3`; `gh_n(L) = (α^n + ᾱ^n)(1 − p^(−n))`; the `(2Hm² − 1)g` terms cancel at `p` | holds |
| 3.12(a) | `a = ±1/p` | same `v_ℓ` at every `ℓ`; only the sign class separates | holds |

### Sources: the seeded sample

OAI26lib was read as text at commit 25d68c0 (nothing built). For each sampled section I opened the named declarations and compared hypotheses and conclusion with the README.

| Section | Declarations opened (file under `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`) | Agreement |
| --- | --- | --- |
| 1.1 | `LeadingCoefficient/Probe.lean`: `Probes`, `Probes.length`, `length_reduction`; `ProbeLES.lean`: `kill`, `β` (minus sign), `probes` (`0 < m`, `2m ≤ n`, `H⁰` vanishing), `reduction`; `Shear.lean`: `Wt`, `shear` (`− Φ`), `compare` (`n ≠ 0`) | statement for statement |
| 1.2 | `Score.lean`: `Profile`, `net`, `runCx`, `Score`; `ScoreFiber.lean`: `run_shift`, `tame_score` (`0 < m`) | same |
| 1.3 | `Layer.lean`: `stabilize`; `Bases.lean`: `len_layer_tor`, `rawDet`, `val_abs`, `deep_basis` | same, both cases of the trigger |
| 2.4 | `DworkTrace/Val.lean`: `Prec` (`x ≠ 0 → n ≤ v(x)`); `Poly.lean`: `Bound`, `exists_bound` (minimum over the support), `eval`, `integrate`; `Weighted.lean`: `char_bound`, `weighted_inv` | same; the repaired gloss is the library's form |
| 2.5 | `Matrix.lean`: `Coefs`, `winMat` (`a − p·b`), `hor`; `Window.lean`: `Dagger`, `fro`, `floorCost`, `fred_bound`, `Columns`, `weight`, `hor_cost` | same |
| 2.6 | `Affine.lean`: `trace_formula` (`c < M`, `1 < q`, `0 < d`, any commutative rings); `Teich.lean`: `orth`, `Rate`, `Rate.dagger`, `teichTrace`, `TeichMoment`, `match_teich` (`c·n < M`); `Compare.lean`: `Match`, `cross` | same; the several-variable form is the planned addition, not attributed to the library |
| 2.7 | `Square.lean`: `LangSES`, `profile_square`; `WinScore.lean`: `Horizon`, `win_score` | same |
| 2.8 | `Horizon.lean`: `horizon` (`b = c + 1 + 64H`); `Determinants.lean`: `Tags`, `dwork` (`∀ᶠ H, ∀ᶠ m`) | same |
| 3.9 | `Level.lean`: `level`; `ReadScore.lean`: `Readout`, `readScore`; `BirchSwinnertonDyer.lean`: `single_prime`, `conclude`; `CompactSupportDuality/Splits.lean`: `Splits` | same |
| 3.10 | `KatoTrihan.lean`: the instance of `GmKT` with twelve class arguments; `LFunctions/KT.lean`: `Family.leading`, `Family.KT`, `GmKT`; `LFunctions/L.lean`: `traceSum`, `IsL` | same twelve, same value |
| 3.12 | the same instance; (a)–(c) are the README's own consequences of 3.10 and are not attributed to a library theorem | consistent |

Dwo62, §2, printed pp. 19–20 (Dwo62 lines 602–616): the characteristic series of `ψ∘F` as the common limit of the determinants of two families of truncations; the README's sentence in 2.5 is accurate and in its own words. OAI26TCD: §1.1, p. 2 (line 50); §13.2, p. 63 (lines 3134–3136); §13.4, pp. 69–70 (lines 3447–3468); reference [39] (line 3845) all read as the provenance section describes. The manifest records the four cited works; I added nothing. No author-flagged unverified locator remains other than KT03.

### Pinned declarations opened

Mathlib (pin of the content repository): `AddCommGroup.primaryComponent` and `AddCommGroup.torsion` (`Mathlib/GroupTheory/Torsion.lean`); `HomotopyCategory.mappingConeCompTriangleh_distinguished` (`Mathlib/Algebra/Homology/HomotopyCategory/Triangulated.lean`); `HomotopyCategory.homologyFunctor` (`Mathlib/Algebra/Homology/HomotopyCategory.lean`, homological by the instance of `HomologicalFunctor.lean`); `CochainComplex.mappingCocone` (`MappingCocone.lean`); `Submodule.natAbs_det_basis_change` (`LinearAlgebra/FreeModule/Finite/CardQuotient.lean`); `AddSubgroup.index_range_nsmul` (`GroupTheory/IndexNSmul.lean`, for a free finite `ℤ`-module); `Padic.valuation`, `Padic.valuation_zero`, `Padic.valuation_ratCast`, `Padic.addValuation` (`NumberTheory/Padics/PadicNumbers.lean`); `Polynomial.gaussNorm` (the supremum over the support of `v(a_i)·c^i`, `0` for the zero polynomial), `Polynomial.isNonarchimedean_gaussNorm`, `Polynomial.gaussNorm_mul` (`RingTheory/Polynomial/GaussNorm.lean`); `Matrix.det_apply`, `Matrix.adjugate_apply`, `Matrix.mul_adjugate`; `Matrix.charpolyRev` (`LinearAlgebra/Matrix/Charpoly/Coeff.lean`); `WittVector.teichmuller`, `WittVector.instIsDomain` (for a domain of characteristic `p`); `FiniteField.sum_pow_units`; `PadicInt.toZModPow`; `GaloisField`; `Module.Basis.det`. Tau Ceti: `CochainComplex.mappingCocone.relativeCoordinates`, `.mapOfHomotopy`, `.acyclic_mappingCocone_id` (`TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/`); `Matrix.eval_charpolyRev_eq_det_one_sub_smul` (`TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean`); `TauCeti.Dagger.weakCompletion` (`TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean`); `CochainComplex.bockstein` (`TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.lean`). All exist under the names the README gives. No backticked name is presented as this roadmap's own declaration (the *Names* bullet says which symbols are notation).

### Duplication and ownership

By object: the pinned libraries have the Gauss norm, the reversed characteristic polynomial and its evaluation, Teichmüller lifts and the power sums modulo `p`, and the README cites each and restates none. Neither the pinned Tau Ceti nor any roadmap on main states a finite trace identity for `ψ∘U` on windows of Laurent polynomials: PadicDifferentialEquationsAndRigidCohomology has nuclear determinants (§RD.6.5), Dwork operators over a dagger algebra with a Frobenius lift (§RD.6.6) and the cohomological formulas (§§RD.6.23, RD.6.26), which I opened on main; “Gauss bounds” there (its analytic layer) are estimates of Gauss norms of series, not this definition. Probe pairs, scores, window matrices and readouts occur in no other roadmap on main or open head I could search.

The planned addition (`gap:dwork-trace-laurent-windows`, needed by 2.6(a), (c)): its supplier is on main under `TauCetiRoadmap/`; Layer RD.6 “Traces, conductors, Fourier transform and weights” exists there and is the layer of the trace formulas; the statement is general (any commutative ring, `n` variables, `c < (q − 1)M`, of which the filed `M > c` is the stated special case) and I verified it (rows above, and the telescoping `N = (q^d − 1)a_0`, `|a_r| ≤ c/(q − 1)`); nothing states it already; the README lists it under that supplier as a section the roadmap adds; `*Needs:*` of 2.6 cites it by layer and description. It is a planned addition and no gap.

Overlap check: read CrystalsAndSyntomicWindowsPartIV, AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartIII, NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFields (the open list; the two lists for main and for results are empty); nothing shared: crystal theories and weak universality are owned by the two Crystals parts, volumes by NeronModelsAndHeights §3.4, the theorem of Kato and Trihan by DivisorClassesOnSurfacesOverFiniteFields §5.3, and this design cites each. No dropped id, no open revision dependency, no second copy.

### Supplier order and citations

Dependency check:

```text
candidate: FunctionFieldLeadingTermsPartIII is not in the merge order yet; checked as if placed after AbelianDualityOnTori (the intake inserts it when its design is accepted)
depcheck: 157 roadmaps, 1034 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. Section check: 61 lines, all of the form `UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIII/README.md:<line>: <supplier> §<id>: no roadmap has that name`; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Footer:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartIV (#9807 at c26df87); NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartIII (#9802 at bf267df)
sections: 61 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

| Supplier | README line: ids | Lines |
| --- | --- | ---: |
| CrystalsAndSyntomicWindowsPartVI | 252: 0.8; 287: 0.8, 1.1; 325: 0.8, 1.1; 704: 2.3, 3.6; 705: 0.8; 763: 3.6; 888: 1.1; 985: 1.1, 3.6, 3.7; 1048: 3.7 | 14 |
| FunctionFieldLeadingTerms | 325: 5.16; 473: 1.1, 3.10; 541: 3.10; 627: 1.1, 1.2; 704: 3.10; 762: 1.3; 888: 3.10; 983: 1.3, 1.5, 3.10, 5.16, 5.20; 1050: 1.3, 2.7, 2.25, 4.23, 5.20 | 19 |
| CrystalsAndSyntomicWindows | 541, 627, 705, 762, 984: 1.1 | 5 |
| TransferToTheTorus | 982: 1.1, 1.2, 1.3, 1.4, 1.5 | 5 |
| FunctionFieldLeadingTermsPartII | 983: 3.9, 4.13; 1049: 3.12, 4.21 | 4 |
| AbelianDualityAndLiftingPartII | 986: 1.2, 3.5; 1049: 1.2, 3.9 | 4 |
| NeronModelsAndHeightsPartII | 382: 3.3; 987: 1.1, 3.3 | 3 |
| CrystalsAndSyntomicWindowsPartVII | 985: 1.1, 3.7; 1049: 3.7 | 3 |
| CrystalsAndSyntomicWindowsPartV | 984: 2.2; 1048: 2.2 | 2 |
| AbelianDualityOnTori | 889: 2.6; 986: 2.6 | 2 |

These are family suppliers that are designs on the board and not yet folders of the repository: the settled matter of the earliest round. What I could do, and did, is open the cited clauses in the design texts and check that each states what is used:

| Supplier (text read) | Clauses opened | States what this design uses |
| --- | --- | --- |
| FunctionFieldLeadingTerms (`packages/FunctionFieldLeadingTerms/design/README.md` as submitted on the board) | 1.1(b), (c); 1.2; 1.3(a)–(c); 1.5(a), (b); 2.7(e) with its status; 2.25; 3.10(a), (b); 4.23(d); 5.16; 5.20(a), (c) | Newton's recurrence `(n+1)s_(n+1) = Σ gh_(i+1)s_j`; `gh_n det(1 − XA) = −tr(Aⁿ)`; leads, `v_ℓ(L(1 + ℓ^m)) = v_ℓ(a) + rm` for large `m`, growth bound `≤ C·m` for nonzero `c` (used at `c = 1, p`); the two classes; cost `n` gives `len ker(A mod ℓ^n) = v_ℓ(det A)`, and the square identity with costs `⌊n/2⌋` and unlifted `u`, `v`; tame, twist, probe, passing with value; the test class with value `padicValRat_ℓ(L(1 + ℓ^m))`, and its form from the class of cells alone; rationality with no hypothesis. Yes. |
| FunctionFieldLeadingTermsPartII (its design as submitted) | 3.9(a), (b); 3.12(b); 4.13(a), (b); 4.21(b) | The package (goodness, `Hⁱ(ar) = 0` for `i > 2`, `H⁰` torsion-free, the four maps with exactness, `dual` with Splits, the pairing identity) is exactly the data of 3.9(c); `#Q = vol·p^((2j−1)d)`; (eventual) under finite generation of `A_η(K)`; (kills) by `ℓ^⌊√m⌋` at depth `C·m²`, `ℓ = p` allowed. Yes. |
| CrystalsAndSyntomicWindows (`packages/CrystalsAndSyntomicWindows/design/README.md`) | 1.1(c), (d), (e), (f)(iv)–(vi), (j), (k), (l) | `GW` on `TauCeti.Dagger.weakCompletion`; `c_i` and its reductions; `ev_u` and its reduction modulo `pⁿ`; fixed points, the exact sequence for `x − φ_W(x)`, a unit with `a_W(x) = (1 + p^m)x` for `m ≥ 1`; supports with `pⁿ | c_i(x)` for `c·n < |i|` and a common support of a matrix; the window `−j < i < j`; `E = diag(1, p)`, `D = diag(p, 1)`. Yes. |
| CrystalsAndSyntomicWindowsPartV (its design as submitted) | 2.2(d), (e) | `O(V, d, a) = e_a(V)·e_(a^p)(V)⋯`, in the order of 2.6(b); the identity `p^d·Σ tr(A_x) = Σ_a tr O(V_m, d, a)`, given six inputs. Yes. |
| CrystalsAndSyntomicWindowsPartVI (`packages/…PartVI/design/README.md`) | 0.8(a), (b); 1.1(a), (b), (h); 2.3(b); 3.6(d); 3.7(e), (g) | fibre `Xⁱ ⊞ Y^(i−1)`, `δ[y] = [(0, −y)]`, maps of fibres, the exchange of `fibre(u ⫽ n)` and `(fibre u) ⫽ n`; frames, `hs`, goodness, cupMod as `res`, `δ`, `δ`, inverse of `hs ⫽ n`; the square complex `x ↦ (top x, left x)`, `(y, z) ↦ right y − bot z`; the WinCmp rule with `a_W`, bottom on `⌊m/2⌋` with weights `1`; weights `p` on the Lie block; `C = a + 2b + 2`. Yes. |
| CrystalsAndSyntomicWindowsPartVII (its design as submitted) | 1.1(h); 3.7(e) and its headline | the deep condition `deep_b(j)`; tail sides and the class of deep tails. Yes. |
| AbelianDualityAndLiftingPartII, AbelianDualityOnTori, NeronModelsAndHeightsPartII, NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII (texts in `packages/`) | 1.2(e), 3.5(e), 3.9; 2.6(b); 1.1, 3.3; 3.4(c) and its Check; 1.2, 2.3(a)–(c) and its Check | existence of universal vector extensions, (Mod) “with no named class”; Splits (onto, kernel divisible within itself) with its torsion and cokernel clauses; heights, bases modulo torsion, regulators; `volume = q^χ·∏ vol_v`, `16/3` for `y² = x³ − x` over `𝔽_3`; `Ш` torsion in clause (a), value `0` for the constant curve. Yes. |
| PadicDifferentialEquationsAndRigidCohomology (main) | RD.6.5, RD.6.6, RD.6.23, RD.6.26, Layer RD.6 | as the README says; the Check of RD.6.5 already identifies the finite-dimensional Fredholm determinant with `Matrix.charpolyRev`. Yes. |

### Headlines and downstream use

The statements the roadmap is for, taken from the Summary and the plan's consumer (FunctionFieldLeadingTermsPartIV): the input over the torus, with the readout theorem and the determinant theorem at `p` that carry it. The Summary opens with the end goal (finiteness of `Ш` and the formula of Birch and Swinnerton-Dyer over global function fields, stated in DivisorClassesOnSurfacesOverFiniteFields) and the chain to it, as the filed text gives them.

Downstream use: the input over the torus (3.10; 3.12(c)), 8 clauses: family, `KT(f)`, torus class → TransferToTheTorus §§1.1, 1.4, 1.5 (filed text only, see Not verifiable); L-fraction and lead → TransferToTheTorus §§1.2, 1.3 and FunctionFieldLeadingTerms §§1.3, 1.5; height and regulator → NeronModelsAndHeightsPartII §3.3; `vol` → NeronModelsAndHeights §3.4(c); `Ш` torsion → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2, 2.3(a); score at `p` → 2.8(b) with CrystalsAndSyntomicWindowsPartV §2.2(e), PartVI §3.7, PartVII §3.7; score at `ℓ ≠ p` → 1.2(c) with FunctionFieldLeadingTerms §5.20; data of the readout and conclusion → FunctionFieldLeadingTermsPartII §§3.9, 4.13 and 3.9(c), (e).

Downstream use: readouts at every prime (3.9(e)), 5 clauses: `X`, `Y` finitely generated → hypotheses, 1.3(b); `S` torsion with one finite primary part → hypothesis; `a, d, ν > 0` → hypotheses; readout at each `ℓ` for all large `m` → 3.9(b), supplied by 3.9(c); `R = r`, `S` finite, the formula → 3.9(d) and the finite support of a rational's valuations (Conventions).

Downstream use: the determinant theorem at `p` (2.8(b)), 6 clauses: `P`, `V` over `GW` with `V = P·E` → CrystalsAndSyntomicWindows §1.1(c), (l); Teichmüller moments → 2.6(b); rate and slope → §1.1(j), 2.6(b); matching → 2.6(c) through 2.6(a) and the planned RD.6 section; horizon → 2.8(a) with 2.4, 2.5, 2.6(d) and FunctionFieldLeadingTerms §1.3(c); window comparison to score → CrystalsAndSyntomicWindowsPartVI §3.6(d), 2.7(c).

### Filed text

Compared with the filed text, board issue 45412, section by section (hypotheses, quantifier order, constants, statuses, citations).

| Filed section (board issue 45412) | In the design | Row |
| --- | --- | --- |
| Conventions, Classes, statuses | Conventions | reworded; see C01 and C02 for two sentences carried from it |
| §1 Probes and Bocksteins | 1.1 | reworded, same |
| §2 Scores | 1.2 | reworded, same |
| §3 Layers and bases | 1.3 | same, with the earlier corrected route of (a) |
| §4 Precision and Gauss bounds | 2.4 | corrected: F01 (the gloss of (b); the filed opening of its Layer 2 likewise) |
| §5 Windows and Fredholm polynomials | 2.5 | reworded, same |
| §6 Trace formula and matching, with the addition | 2.6 and the planned section of Layer RD.6 | same; the addition is placed at the end of the layer and stated for `c < (q − 1)M`, the filed `M > c` kept as its special case |
| §7 Squares and window scores | 2.7 | reworded, same |
| §8 Horizon and determinant theorem | 2.8 | reworded, same quantifier order |
| §9 Single levels and the readout | 3.9 | reworded, same |
| §10 The input over the torus | 3.10 | same twelve classes, same conclusion, status T2; citations follow the family's texts to their section ids (the class on `Ш` to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3, where it is) |
| §11 The manuscript | Provenance | moved, same |

Filed text: 11 sections compared; departures: none.

Beyond the filed text: 3.12 (the forms without the sign and from the suppliers' theorems), the compatibility with Mathlib's Gauss norm, the Checks (among them *Zero values*), the acceptance-test bullet and the supplier contracts. All were reviewed above.

## Not verifiable

- TransferToTheTorus has no design text on the board or in the repository, only its filed text, whose §1 has clauses (a) families, (b) fractions, (c) trace sums and L-fractions, (d) the leading value and statement, (e) the classes, (f) the headline: the ids §§1.1–1.6 this design uses are the expected ones and could not be resolved to headings.
- The family suppliers' designs were read as texts on the board; whether each is accepted and admitted to the merge order is the board's matter, and whether their own T2 statements are proved is theirs.
- KT03 is uncertified in the manifest and was not read; nothing in the design depends on its text.
- OAI26lib was read, not built; that its assembly's closed terms pass through further classes of the library is the README's statement (Provenance), which I did not trace.
- Elaboration is not available in this lane, and a design has no Lean file.

Automatic checks set aside as false positives: the 56 unresolved-citation lines for the nine family suppliers whose design texts I opened (for example `UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIII/README.md:473: FunctionFieldLeadingTerms §1.1: no roadmap has that name`, where that design's 1.1(b) states Newton's recurrence). The five lines for TransferToTheTorus are not set aside; they are the first item above.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "adf19b1295862835d1a6e2787f6a4e7976749bb4", "job": "REV-DESIGN-FunctionFieldLeadingTermsPartIII~4", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
