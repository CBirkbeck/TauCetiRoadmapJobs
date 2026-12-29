<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48656#issuecomment-8169861343 -->
Red team round 1 pass b (claude) of 3d2d4ec

Verdict: accepted

**Source independence:** 8 passages compared with 3 sources (OAI26lib, OAI26TCD, Dwo62), none shared; largest share OAI26lib, 16 of 24 locators; contents compared with OAI26lib's file list as the README gives it: independent; of OAI26lib only `LeadingCoefficient/KatoTrihan.lean` could be read.

**Research link:** 3.10 is the form over the torus of the theorem of Kato and Trihan (2003): one finite primary part of `Ш` gives the Birch and Swinnerton-Dyer formula over function fields, as OpenAI's 2026 preprint on the Tate conjecture for divisors cites it; 2.6(a) is a finite form of Dwork's trace formula (1962). Rests on README's Provenance and OAI26TCD §§1.1, 13.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are carried by the OpenAI collection's Lean library (unrefereed, GitHub), which meets the tests of published and personal mathematics and of fit. Field: number theory. Background: Kato–Trihan, Invent. Math. 153 (2003), not opened; Dwork, Publ. Math. IHÉS 12 (1962), verified on Numdam.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (no P1, no P2). Three small corrections and two format notes, none blocking.
Every statement of the README, both Lean theorems, the supplier addition and every Check were
recomputed (tables below); every cross-roadmap citation was opened at the cited roadmap's current text;
the four sources with a text in the cache were opened at their locators. What could not be opened is
listed under `## Not verifiable`: above all, the files of the formal library other than
`LeadingCoefficient/KatoTrihan.lean`.

No finding of an earlier round is re-raised. Two small corrections that the last repair marked for the
port (the form of the citation of the added section on the line of needs of 2.6, and the unsigned ids
of AbelianDualityAndLiftingPartII) were checked again: their reasons still hold, and they stay with the
port.

## Findings

None.

## C01 — The correspondence between the family's section numbers and the supplier ids does not match for three ids

A reader who uses the Conventions bullet "The family's suppliers" (README lines 71–86) to translate a
family citation is given lists of different lengths. FunctionFieldLeadingTerms has nine ids
(`§§1.1–1.3, 1.5, 2.7, 3.10, 4.23, 5.16, 5.20`) against eight family numbers (`§§1–3, 5, 7, 10, 16,
20`): `4.23` has minor id 23, which no family citation carries (the filed text cites the proof of
rationality as Part I §15). CrystalsAndSyntomicWindowsPartVI has five ids (`0.8, 1.1, 2.3, 3.6, 3.7`)
against four numbers (`§§1, 3, 6, 7`), and AbelianDualityAndLiftingPartII three (`1.2, 3.5, 3.9`)
against two (`§§2, 5`). By the bullet's own rule ("the section with minor id `N`") the three extra ids
(`4.23`, `0.8`, `3.9`) translate nothing.

The three are citations this roadmap makes itself (3.12 and the Conventions), not family citations.
The smallest change is one clause saying so, for example "…; this roadmap also cites
FunctionFieldLeadingTerms §4.23, CrystalsAndSyntomicWindowsPartVI §0.8 and
AbelianDualityAndLiftingPartII §3.9, which no family citation names".

## C02 — The comparison with Tau Ceti's Bockstein holds in one degree only

The last sentence of "Already in the library" (README lines 1256–1259) calls Tau Ceti's
`CochainComplex.bockstein` "a special case of `β_a` of 1.1(d) up to the shift and the sign". The
library's map is defined in every degree: `bockstein (n : ℤ)` goes from the `n`-th to the `(n+1)`-st
homology of `M/p` (`TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.lean`,
declaration `CochainComplex.bockstein`). `β_a` of 1.1(d) is defined only from `H¹(X ⫽ a)` to
`H²(X ⫽ a)`. So only the library's map in degree `n = 0` is a case of `β_a`, and in the other degrees
the library has a map that 1.1(d) does not define. An implementer who reads the sentence as "1.1(d)
generalises the library's Bockstein" will look for the other degrees in 1.1(d) and not find them.

Smallest change: "…, whose degree-`0` map is a special case of `β_a` of 1.1(d) up to the shift and the
sign"; or define `β_a` in 1.1(d) in every degree, if that is meant (no statement of the roadmap uses
another degree).

## C03 — The first entry of "Downstream consumers" is a supplier that uses nothing of this roadmap

The first bullet of "Downstream consumers" (README lines 1149–1156) is
FunctionFieldLeadingTermsPartIV. That roadmap is earlier in the merge order and is cited on the lines
of needs of 3.10 and 3.12 (its §§4.16 and 4.17). Its own text says that the torus class "is not used
by any statement of this roadmap" (its §4.17, Status) and that its assembly section is provenance
through which "none of the roadmaps it names is a prerequisite" (its §5.14, whose line of needs is
"nothing beyond the libraries"). So the bullet names a roadmap that consumes no section of this one,
and the roadmap that will consume 3.10, TransferToTheTorus, appears only in a subordinate clause.

The bullet's sentences are each true; what misleads is the heading they stand under. It would read
correctly as: "FunctionFieldLeadingTermsPartIV supplies `KT(f)` and the two classes and names 3.10
only in the provenance of its assembly; the consumer of the torus class proved here is the proof of
the transfer class that TransferToTheTorus plans."

## N01 — Two sections named in the route and status of 3.12 are not on its line of needs

The route of 3.12(b) names FunctionFieldLeadingTerms §2.25 (line 1098) and its status names
FunctionFieldLeadingTermsPartIV §3.9(c) (line 1104). Neither is used by 3.12 (they say where two
hypotheses are treated), and neither is on its line of needs. Say "(not used here)" beside them, or
list them as used by the remark only.

## N02 — The docstring of `windowMatrix` says "an integer `q`" for a natural number

`Suggested.lean` line 43: `q` is of type `ℕ`. Write "a natural number `q`".

## Questions for the author

- 2.8(a), the horizon, is stated on coefficient families `I × I × ℤ → ℤ_p`, window matrices,
  `Matrix.charpolyRev`, inversion costs and `Padic.valuation`: every carrier is in Mathlib. Is it meant
  as supporting material only, as the README's list of headlines says, so that its absence from
  `Suggested.lean` is intended? I raise no remark: the README does not list it as a headline, and the
  determinant theorem 2.8(b), which is one, does need carriers the pins lack (frames with scores, the
  window comparison relation on Witt slots, Teichmüller evaluation on the weak completion).

## Verified sound

Counts: 4 declarations of `Suggested.lean` read (2 definitions, 2 theorems); 45 README targets read
(1.1(a)–(g), 1.2(a)–(c), 1.3(a)–(d), 2.4(a)–(e), 2.5(a)–(e), 2.6(a)–(d), 2.7(a)–(c), 2.8(a)–(b),
3.9(a)–(e), 3.10(a)–(c) with its Theorem, 3.12(a)–(c)) and the added unit §RD.6.100; 38 Checks and 6
Examples of the README and 4 Checks of the addition recomputed; 6 source locators verified (OAI26TCD
§1.1 p. 2, §13.2 p. 63, §13.4 pp. 69–70, reference [39]; Dwo62 §2 pp. 19–20; OAI26lib
`LeadingCoefficient/KatoTrihan.lean`, the instance of GmKT); 62 rows of sibling citations checked (table
below); 25 library declarations opened at the pins.

### Declarations of Suggested.lean

| declaration | context | README statement | compared | result |
| --- | --- | --- | --- | --- |
| `windowMatrix` | no section variables; `{S R I} [CommRing S] [CommRing R] (f : S →+* R) (q M : ℕ) (V)` | 2.6(a): entry `f(coefficient of T^(a − q·b) in V_ij)` at `((i, a), (j, b))` on `I × Finset.Ioo (−M) M` | body `f ((V x.1 y.1).coeff (x.2 − q * y.2))`; for `q = 2`, `V = T`, `M = 2`: entries `1` at `(1, 0)` and `(−1, −1)`, as the README's Check | agrees |
| `dwork_trace_formula_window` | `[Fintype I] [DecidableEq I] [Fintype ι]`, `hq : 1 < q`, `hcM : c < M`, `hd : 0 < d`, `hV`, `ht` all in the signature | 2.6(a) | left side: cycles `(i_r)` and exponents `(k_r)` give `∏ V_(i_r i_(r+1))(k_r)·Σ_s t_s^N`, `N = Σ k_r q^r`; right side: `k_r = a_r − q·a_(r+1)` gives `N = (1 − q^d)·a_0`; conversely `a_r = k_r + q·a_(r+1)` closes up with `a_0 = −N/(q^d − 1)` and `|a_r| ≤ c/(q − 1) < M`. Instances: `q = 2, d = 2, V = T, M = 2`: `3 = 3·1`; `I = ∅`: `0 = 0`; zero ring: trivial; `k = 0` in `ht`: the family has `q^d − 1` members in `R`. The divisibility `↑(q^d) − 1 ∣ k` parses as `(q^d − 1) ∣ k` (elaborated type) | true as typed; equals the README |
| `Readout` | `(S) [AddCommGroup S] (ℓ r m : ℕ) (x y reg u : ℤ)`; no primality asked (none needed for the definition) | 3.9(b) | premises `12t < m`, `⌊√m⌋ ≤ t`, `1 < m`, `reg + ⌊√m⌋·r ≤ t`, `y ≤ t`, trigger; conclusion `Finite ∧ u = len − x + reg`: the same six premises in the same order. `m = 1`: vacuous; `m = 2`: no `t` | agrees |
| `readouts_at_every_prime` | `[AddGroup.FG X] [AddGroup.FG Y]`, `IsAddTorsion S`, `ℓ₀` prime with finite primary part, `0 < a, d, ν` | 3.9(e) | proof recomputed: at `ℓ₀`, `m = n²`, `t = n + n·r` gives `u + n²(R − r)` constant, so `R = r`; then at each `ℓ` the second trigger holds and `len_ℓ S[ℓ^∞] = v_ℓ(a·#tor X·#tor Y/(d·ν))`. `X = Y = S = 0`, `a = d = ν = 1`, `r = R = 0`: hypothesis holds, conclusion `1 = 1`. Without `ℓ₀`: for `S[ℓ^∞]` infinite and `R > r` both triggers fail for large `m` and the readouts are vacuous, so the hypothesis is needed and present. Without `FG`: `Nat.card (tor X) = 0` would give a junk quotient; `FG` is present | true as typed; equals the README |

The elaborated types recorded for the four declarations were compared with the README statements; no
binder is lost (the two `def`s have no section variable to lose). I ran no Lean (this pass is
read-only).

### Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, fibre and `δ` | `X = ℤ` in degree 0 | `H¹(X ⫽ n) = ℤ/n`; `δ(1) = [(0, −1)] = −1`; Tau Ceti `relativeCoordinates`: `d(a, b) = (da, f a − db)`, `inr` is `b ↦ (0, −b)` | agrees with the pin | none |
| Conventions, inversion cost | `A = (ℓ)`, `n = 1` | `ker(A mod ℓ) = ℤ/ℓ`, length `1 = v_ℓ(det A)` | true | none |
| Conventions, ghosts | `(1, 1 − aX)`; `(1 − aX, 1)` | `a^d`; `−a^d`; `gh_d det(1 − XA) = −tr(A^d)` | true | none |
| 1.1(b) probe length | `m = 5, t = 1, G = ℤ/ℓ⁶`; `I = ∅`; `(ι, id)` | `5 + 1 = 6`; `I = ∅` forces `ℓ^t A = 0`, `G ≅ A`; `(ι, id)` fails the kernel condition | true | none |
| 1.1(b) side conditions | `(m, t) = (3, 1)`, `(2, 1)` | `5 < 6`, `5 ≥ 5`; `4 < 4` false, `3 ≥ 4` false | Check true | none |
| 1.1(c) reduction | `G = ℤ/ℓ³, m = 2` | `len A = 2 = m`, `len G = 3` | negative control true | none |
| 1.1(d) Kummer levels | chain-map identities for `up`, `down`, `up′`; `X = ℤ`, `a = b = 2` | `d_c(x, by) = (dx, cx − b·dy)`; `d_b(ax, y) = (a·dx, bax − dy)`; `up′∘down = (ax, ay)`; degreewise `ℤ → ℤ → ℤ` has image `ℤ`, kernel `0` | true | none |
| 1.1(e) probes from levels | `X = ℤ`, `n = 2m` and `n = m + 1 < 2m` | `ι = ℓ^(n−m)·`, `β = 0`; `ι(1) = ℓ` not in `ℓ^m·ℤ/ℓ^(m+1)` for `m ≥ 2` | true; `2m ≤ n` needed | none |
| 1.1(f) top degree | exactness used at `H⁴(X ⫽ ℓ^(n−m))` and `H⁴(X ⫽ ℓ^m)`, both in the range `0 < k ≤ n` | image of `up₁` is `ℓ^m·H³` | true | none |
| 1.1(g) shear | both components of the differential | second: `n(x₂ − Φy₁) − g′y₁ + dy₂ = nx₂ − gy₁ + dy₂`; first: `gx₁ − nΦx₁ − dx₂ + Φdy₁ = g′x₁ − d(x₂ − Φy₁)`; cocycle: `((0, res x), (−res x, 0))` | true; a shear with `+Φy₁` gives twist `1 − n` | none |
| 1.2(b), (c) scores | twisted unit frame | `H¹(R_k)`, `H²(R_k)` of length `min(m, k)`, `H³ = 0`; direct: `W_z = fib(−ℓ^m)`, `H¹(W_z) = ℤ/ℓ^m`, `R_k` has `H¹ = (ℤ/ℓ^m)[ℓ^k]`, `H² = (ℤ/ℓ^m)/ℓ^k` | score `m`; agrees with FunctionFieldLeadingTerms §5.16, Checks | none |
| 1.3(a) stabilisation | `T = S = ℤ/ℓ^a`; `ℚ_ℓ/ℤ_ℓ`; `ℓ = 2`, `Q = T = ℤ/3` | `a = 0 − 0 + a`; both triggers fail (`m > t`); `0 = 0 − 0 + 0` | true | none |
| 1.3(b), (c), (d) | `X = ℤ, B = ℓℤ`; `X = ℤ ⊕ ℤ/2`; `r = 0` | `δ = 1`, `D = ℓ`; `D = 2` for both bases; `r = 0`: `B = 0`, `X` finite, `δ = 0`. `tor X` is finite in (d) because `f` is injective on it | true | none |
| 2.4(a), (b) | `p = 2`, `4(X − 1)`, `4X² − 2X` | bounds `1` (not `2`) and `0`; values of the second on the disc are `y(y − 1)`, even; Gauss norm at radius `p`: `‖a_j‖p^j ≤ p^(−n)` iff `v(a_j) ≥ n + j` | true | none |
| 2.4(c) integration | `(1 − p⁵X, 1)`, `(1 − pX, 1)`, `d = 2`; `d = 0` | `gh_j = −p^(5j)`, precision `5j ≥ 6 − j`; `−p⁵` has precision `5 ≥ 2`; second fails hypothesis at `j = 1` (`1 < 5`) and conclusion (`1 < 2`) | true | none |
| 2.4(d), (e) | `A = (0)`, `w = 1`; `A = (p²)`, `w = r = 2` | `det = 1`, bound `0 ≠ 1`; cost `2`, not `1`; cofactor row: `w_i − r + t_i − t_j ≤ 0` by the cap | true | none |
| 2.5(a)–(c) | `p = 2`, `V = T`, `M = 2` | entries at `(1, 0)`, `(−1, −1)`; `fred = 1 − X`, `1 − X/2`; bounds `−1`, `−2 ≥ −60`; transpose is the matrix of `ψ∘U`; `π(b′) − 3 ≥ δ(b′)` in both cases | true | none |
| 2.5(d), (e) | `P = 1` with `V = P·diag(1, p)`, `P·diag(p, 1)`, `u = 1`; `M = 0` | `e = (1, 0)`; `e = (0, 1)`; `1 = p^(e₂+1)` unsolvable; weight `0`; cap `δ + e + π(y) − π(x) ≤ 1 + ⌊M/b⌋` | true | none |
| 2.6(a) and §RD.6.100 | `q = 2, d = 2, U = T, M = 2`; `q = 2, d = 1, U = T, M = 1`; `n = 2, U = 1`; transposition | `3 = 3·1`; `0 ≠ 1` at `c = (q − 1)M` (sharpness); `1 = 1`; `U_ij(qa − b) = V_ji(b − qa) = A_((j,b),(i,a))`, `U(u^(q^r)) = V(t^(q^r))ᵀ` | true | none |
| 2.6(b), (c) | `𝔽_4`; `V = 1`, `L = (1 − X/p, 1 − X)`; `M = 0` | sums `3` or `0`; `tr(W^d) = 1`; discrepancy `0`; at `M = 0` discrepancy `1 − p^d`, valuation `0`; order of factors as in CrystalsAndSyntomicWindowsPartV §2.2(d) | true | none |
| 2.6(d) cross estimate | the identity for `p^d(p^d − 1)·gh_d(ρ)`; `p = 3, d = 2` | both sides `−(p^d − 1)T_M + p^d(p^d − 1)T_N − p^d(p^d − 1)g`; `v_3(72) = 2` | true | none |
| 2.7(b), (c) | `A = (p), C = (1), u = p, v = id`; `I = ∅`; slot rule on `α·c` | net `1 − 0 = 1`; score `0`; `α·(diag·c − z_m·W_P·c)`; Euler characteristic of `D` is `0` | true | none |
| 2.8(a), (b) | `m = 8`; `g = 0`; `L = (1 − X/p, 1 − X)` at `p = 2, m = 1` and `m = 0` | `β = 1`, `21 > 5`, `32 ≥ 7`; score `0`; `L(3) = 1/4`, `L(2) = 0`; column relation for both blocks; `c·m² < ⌊Hm²/2⌋` for `H ≥ 2(c + 1)` | true | none |
| 3.9(a) single level | exponents; second trigger; `ker ev` | `4(c + 2t) ≤ 12t < m`; `len T[ℓ^m] ≤ len G − m·r`; colength `len E − len A ≤ t` | consistent with 1.1(b), 1.3(a), 1.3(d) | none |
| 3.9(c) reading a score | hypotheses of (a) from those of (c) | `2m ≤ m²` for `m ≥ 2`; `len tor Y ≤ t < m`; `W_(1+ℓ^m) ⫽ ℓ^m = R_m`; `len G − len Q − m·r = u` | true given the cited sections | none |
| 3.9(d), (e) | `r = 1, n = 25`; trivial groups; `⊕_ℓ ℤ/ℓ` | `600 < 625`; `a = d·ν`; no rational with `v_ℓ = 1` for all `ℓ` | true | none |
| 3.10 | constant elliptic curve; zero family; step (6) | L-fraction `(1 − (a/p)X + X²/p, 1 − aX + pX²)` from `gh_n = (p^n − 1)(α^n + β^n)/p^n`; value at `1`: `(#E/p)/#E = 1/p`; predicted `(#E²/p)/#E² = 1/p`; `1 = 1`; the terms `(2Hm² − 1)g` cancel at `p` | true; agrees with FunctionFieldLeadingTermsPartIV §4.16, Checks | none |
| 3.10 against the formal library | the instance in `LeadingCoefficient/KatoTrihan.lean` | twelve class arguments, the twelve of the README; steps (1)–(7) in the order of the file; score `v_p(L(1 + p^m)) + (2Hm² − 1)g` | the README's account is accurate | none |
| 3.12 | `(0, −1/p)` against `(0, 1/p)` | equal `v_ℓ` at every `ℓ` | true | none |

### Supplier citations

Every section of the package is new, so every citation on a line of needs is listed. "Found" means the
heading exists in the cited roadmap's current text: on main for
PadicDifferentialEquationsAndRigidCohomology, at the head of its open pull request for the others, and
in the design on the board for AbelianDualityAndLiftingPartII (it has no pull request).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | fibres in relative coordinates, `δ`, maps of fibres of squares |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | frames, `hs`, goodness, `cupMod`, `cup` (clauses (a), (b)) |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | exchange of `fib(u ⫽ n)` and `fib(u) ⫽ n` |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | frames |
| 1.2 | FunctionFieldLeadingTerms §5.16 | yes | yes | `T(F, v)`, twist, probe, tame, passing with value `w`; same formula as 1.2(c) |
| 1.3 | NeronModelsAndHeightsPartII §3.3 | yes | yes | clause (d): bases modulo torsion and regulators |
| 2.4 | FunctionFieldLeadingTerms §1.1 | yes | yes | Newton's recurrence, clause (b) |
| 2.4 | FunctionFieldLeadingTerms §3.10 | yes | yes | inversion cost |
| 2.5 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clause (k): the window `−j < i < j` |
| 2.5 | FunctionFieldLeadingTerms §3.10 | yes | yes | inversion cost |
| 2.6 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clauses (c), (d), (e), (j): `GW`, coefficients and their reductions, Teichmüller evaluation, supports |
| 2.6 | FunctionFieldLeadingTerms §1.1 | yes | yes | ghosts of products and inverses |
| 2.6 | FunctionFieldLeadingTerms §1.2 | yes | yes | `gh_n` of `det(1 − X·A)` is `−tr(A^n)` |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (the added section) | the layer yes; §RD.6.100 is the unit this package adds | yes | the unit states (a) and (b) for `n` variables; `RD.6.100` is the next free id after `RD.6.99`; not reopened (settled for the port) |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | fibres |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §2.3 | yes | yes | clause (b): squares and their complexes |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | clause (d): the relation, with the rule the Check of 2.7 uses |
| 2.7 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clause (f)(iv), (v), (vi) |
| 2.7 | FunctionFieldLeadingTerms §3.10 | yes | yes | clause (b), the length of a square, costs `⌊n/2⌋` |
| 2.8 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clauses (j), (l) |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | clause (d) |
| 2.8 | FunctionFieldLeadingTerms §1.3 | yes | yes | clause (c), the growth bound, for nonzero `P` and nonzero `c` |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | frames and cups |
| 3.9 | AbelianDualityOnTori §2.6 | yes | yes | clause (b): `Splits`, its torsion clause and its cokernel clause |
| 3.9 | FunctionFieldLeadingTerms §3.10 | yes | yes | clause (a) |
| 3.10 | CrystalsAndSyntomicWindows §1.1 | yes | yes | clause (b), the principal ideal domain |
| 3.10 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | clauses (g), (h) |
| 3.10 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | clause (e), stated there given six inputs, as the README says |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | clause (h), the frame of a condition |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | clause (d) |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | clause (e), the class, with its constant `C` |
| 3.10 | AbelianDualityOnTori §2.6 | yes | yes | clause (b) |
| 3.10 | NeronModelsAndHeights §1.1 | yes | yes | clause (b), the line and its ends |
| 3.10 | NeronModelsAndHeights §3.4 | yes | yes | clause (c), volumes; Check `16/3` |
| 3.10 | NeronModelsAndHeightsPartII §1.1 | yes | yes | the trace of a fibre |
| 3.10 | NeronModelsAndHeightsPartII §3.3 | yes | yes | clauses (b), (d) |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | `Ш` |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | clauses (a)–(c); (a) is "torsion" |
| 3.10 | FunctionFieldLeadingTerms §1.1 | yes | yes | fractions |
| 3.10 | FunctionFieldLeadingTerms §1.3 | yes | yes | clauses (a), (b); (b) also over `ℚ` with `padicValRat` |
| 3.10 | FunctionFieldLeadingTerms §1.5 | yes | yes | clauses (a), (b) |
| 3.10 | FunctionFieldLeadingTerms §1.26 | yes | yes | `IsL(p, A, L)`, cross-equality |
| 3.10 | FunctionFieldLeadingTerms §1.27 | yes | yes | families over a window, the generic triple |
| 3.10 | FunctionFieldLeadingTerms §3.10 | yes | yes | through 3.9 |
| 3.10 | FunctionFieldLeadingTerms §5.16 | yes | yes | tame, passing |
| 3.10 | FunctionFieldLeadingTerms §5.20 | yes | yes | clause (a): `ℓ` bijective on the geometric groups at both ends |
| 3.10 | FunctionFieldLeadingTermsPartII §3.9 | yes | yes | the package has the data of 3.9(c); the class asks sound, near zero, torsion-free kernel |
| 3.10 | FunctionFieldLeadingTermsPartII §4.13 | yes | yes | `#Q = vol·p^((2j − 1)d)`; (eventual); (kills) at depth `C·m²` |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | clause (h), the deep condition |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §3.7 | yes | yes | clause (e), with its constant and "no class argument" |
| 3.10 | FunctionFieldLeadingTermsPartIV §4.16 | yes | yes | `lead(f, d)` and `KT(f)`, the statement 3.10(b) recalls |
| 3.10 | FunctionFieldLeadingTermsPartIV §4.17 | yes | yes | clauses (a), (b) |
| 3.10 | AbelianDualityAndLiftingPartII 1.2 | yes (design) | yes | clause (e), (UV) |
| 3.10 | AbelianDualityAndLiftingPartII 3.5 | yes (design) | yes | clause (e), (Mod) |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | weak universality |
| 3.12 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | clause (h), given weak universality |
| 3.12 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | clause (e) |
| 3.12 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | clause (g), `C = a + 2b + 2` |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | clause (a) |
| 3.12 | FunctionFieldLeadingTerms §§1.3, 2.7, 4.23 and 5.20 | yes (four) | yes | 1.3(a) `a ≠ 0`; 2.7(e) the class of cells; 4.23(d) with no hypothesis; 5.20(c) from the class of cells alone |
| 3.12 | FunctionFieldLeadingTermsPartII §§3.12 and 4.21 | yes (two) | yes | clause (b) of each: the class holds |
| 3.12 | CrystalsAndSyntomicWindowsPartVII §3.7; FunctionFieldLeadingTermsPartIV §§4.16 and 4.17; AbelianDualityAndLiftingPartII 1.2 and 3.9 | yes | yes | 3.9 of the last gives (Mod) "with no named class" |

Also checked, off the lines of needs: FunctionFieldLeadingTermsPartIV §§2.3(c), 3.9(c), 4.10(e), (f) and
5.14; DivisorClassesOnSurfacesOverFiniteFields §5.3, parts (a) and (b);
PadicDifferentialEquationsAndRigidCohomology §§RD.6.5, RD.6.6, RD.6.23, RD.6.26;
CrystalsAndSyntomicWindowsPartVI §§2.2 and 3.6(b); FunctionFieldLeadingTerms §2.25. All exist and say
what the README says of them.

### The supplier addition

§RD.6.100 was read as a statement of PadicDifferentialEquationsAndRigidCohomology. It stands at the end
of Layer RD.6 after `RD.6.99`, in the form of that layer's units (heading, **Theorem.**, *Hypotheses.*,
*Proof sketch.*, *Needs:*, **Checks.**); the supplier's README names no `RD.6.100`; its `Suggested.lean`
carries no signature for Layer RD.6, so no declaration is owed. It is stated for every commutative
ring and `n` variables, not for this roadmap's case. The proof sketch derives it from the definition
(no source line is needed): the matrix of `θ`, the telescoping `N = (q^d − 1)·a_0`, the recursion
`a_(r+1) = q·a_r − k_r` (no division), the bound `c/(q − 1) < M`. The sharpness Check (`0 ≠ 1` at
`c = (q − 1)·M`) is right, and (a) is stated under the hypothesis under which (b) holds. Neither main,
nor an open roadmap, nor the pinned libraries state a finite trace formula of this kind (the supplier's
§§RD.6.23 and RD.6.26 are the cohomological forms). `additions.json` names the layer as the supplier
writes it.

### Library names

Opened at the pins: `AddCommGroup.primaryComponent`, `AddCommGroup.torsion`, `IsAddTorsion`,
`AddGroup.FG`, `LaurentPolynomial.eval₂` (a ring map and a unit), `Matrix.charpolyRev`
(`det(1 − X·M)`), `Matrix.adjugate_apply`, `Polynomial.gaussNorm` with
`Polynomial.isNonarchimedean_gaussNorm` and `Polynomial.gaussNorm_mul`, `Padic.addValuation`,
`Padic.valuation_ratCast`, `FiniteField.sum_pow_units` (`−1` or `0`),
`WittVector.instIsDomain`, `Submodule.natAbs_det_basis_change`, `AddSubgroup.index_range_nsmul`,
`HomotopyCategory.mappingConeCompTriangleh_distinguished`, `HomotopyCategory.homologyFunctor`,
`CochainComplex.mappingCocone`; Tau Ceti `CochainComplex.mappingCocone.relativeCoordinates`,
`CochainComplex.mappingCocone.mapOfHomotopy`, `CochainComplex.mappingCocone.acyclic_mappingCocone_id`,
`Matrix.eval_charpolyRev_eq_det_one_sub_smul`, `TauCeti.Dagger.weakCompletion`,
`CochainComplex.bockstein` (C02). No declaration of `Suggested.lean` has the name of a declaration of
a roadmap on main or at an open head, and neither pinned library states either theorem.

### Headline theorems and padding

The README lists four headlines. Two are statable and stated (2.6(a), 3.9(e)), each with one
definition with a real body. Two are not statable and are named in the module docstring with what
they lack (2.8(b); 3.10 with 3.12). Nothing in the file is padding: no boundary case, no example, no
restated definition. No `set_option`, no `lemma`, no sorry'd data.

### Dependency and section checks

    depcheck: 168 roadmaps, 1162 edges, 0 problem(s)
    sections: 0 finding(s)

No UPWARD or CYCLE line. FunctionFieldLeadingTermsPartIV, AbelianDualityAndLiftingPartII and the other
suppliers are earlier in the merge order. FunctionFieldLeadingTermsPartIV names this roadmap only in
its provenance and among its consumers, on no line of needs.

### Copyright, licences and scope

Wording: the README's route of 3.10 and its Summary beside `LeadingCoefficient/KatoTrihan.lean`
(OAI26lib lines 20–26 and 89–133); the Provenance paragraph beside OAI26TCD lines 50–51, 3134–3136 and
3460–3468; the Counterparts of 2.5 beside Dwo62 lines 602–615; the two theorem docstrings of
`Suggested.lean` beside the same library file. The longest run of shared words is six ("the rank and
leading coefficient formulas"), a standard name.

Arrangement: the source cited most is the formal library, a set of Lean files with no table of
contents. Against the file list the README's References give, the folder `LeadingCoefficient` is split
between Layers 1 and 3 and `DworkTrace` is Layer 2; the order of sections is forced by the lines of
needs (1.1 → 1.2 → 2.7 → 2.8 → 3.9 → 3.10, and 2.4 → 2.5 → 2.6 → 2.8).

Reuse: no table, figure or list is taken over. The Lean statements restate declarations of the formal
library by the README's own account; see the last section.

Source independence: 8 passages compared with 3 sources (OAI26lib, OAI26TCD, Dwo62), none shared; largest share OAI26lib, 16 of 24 locators; contents compared with OAI26lib's file list as the README gives it: independent; of OAI26lib only `LeadingCoefficient/KatoTrihan.lean` could be read.

Research link: 3.10 is the form over the torus of the theorem of Kato and Trihan (2003): one finite primary part of `Ш` gives the Birch and Swinnerton-Dyer formula over function fields, as OpenAI's 2026 preprint on the Tate conjecture for divisors cites it; 2.6(a) is a finite form of Dwork's trace formula (1962). Rests on README's Provenance and OAI26TCD §§1.1, 13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are carried by the OpenAI collection's Lean library (unrefereed, GitHub), which meets the tests of published and personal mathematics and of fit. Field: number theory. Background: Kato–Trihan, Invent. Math. 153 (2003), not opened; Dwork, Publ. Math. IHÉS 12 (1962), verified on Numdam.

Filed text: 11 sections compared (§§1–11 of board issue 45412, with its Scope, Conventions, Classes and "Why it matters"); departures: none. §4 and the opening of Layer 2 are carried as corrected (rows `corrected: REV-DESIGN-FunctionFieldLeadingTermsPartIII~3/F01` of the package's report), and §10 as corrected (rows `corrected: F01, F02` of the second repair's report): each was checked against its finding and is no departure. The citations of TransferToTheTorus §1 in §10 follow that text to FunctionFieldLeadingTerms §§1.26, 1.27 and FunctionFieldLeadingTermsPartIV §§4.16, 4.17, where the board placed it; I confirmed that those sections state it. The filed addition of §6 is §RD.6.100, with the weaker hypothesis `c < (q − 1)·M` that the filed Check names. 3.12, the Checks, the Examples and the two Lean statements are beyond the filed text; they are true by the tables above.

## Not verifiable

- The files of OAI26lib other than `LeadingCoefficient/KatoTrihan.lean`: the cache holds that file
  only, and the sources service does not read the repository's raw files. So the file and declaration
  names in the source lines of 1.1–3.9, the statement that every declaration behind Layers 1, 2 and
  3.9 is a closed term without class arguments, and `Assembly/BirchSwinnertonDyer.lean` were not
  opened. The names the cached file uses (`dwork`, `conclude`, `readScore`, `tame_score`, `rawDet`,
  `val_abs`, `Score`, `TeichMoment`, `GmKT`) agree with the README's.
- KT03: paywalled, recorded as uncertified; cited by its locator as OAI26TCD prints it.
- AbelianDualityAndLiftingPartII has no pull request and no package README; its §§1.2(e), 3.5(e) and
  3.9 were read in its design on the board, which may still change.
- TransferToTheTorus exists only as a filed text on the board; the README says only that it plans the
  proof of the transfer class, which its filed text bears out.
- The file was not elaborated in this pass (read-only); the types compared are those recorded for the
  head.
- Ownership against open pull requests was checked for the 167 heads given, by object, and against
  main; not beyond.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean`'s `Readout`, `readouts_at_every_prime` and `dwork_trace_formula_window` restate declarations of github.com/openai/math (`LeadingCoefficient/ReadScore.lean`, `LeadingCoefficient/BirchSwinnertonDyer.lean`, `DworkTrace/Affine.lean`; Apache-2.0); binder-level agreement was not compared, those files not being readable here.
- **Not tested.** OAI26lib carries 16 of 24 locators; only `LeadingCoefficient/KatoTrihan.lean` of it was readable, so wording and arrangement were checked against that file and the README's file list alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3d2d4ec205a4c334f4a815f4e0ba71ed03347cc5", "job": "RT-FunctionFieldLeadingTermsPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
