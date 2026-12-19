# Review of WindingQuotientsAndUniformTorsionBounds (pull request #7206 at dd126cf)
**Verdict:** needs changes

**Summary.** Every finding and correction of the previous review is repaired, and the stated results again hold up under computation and against Derickx–Kamienny–Stein–Stoll, Parent, Abramovich and Kamienny–Mazur at their locators. One finding remains, a false sentence outside the stated results: the last Check of §4.4 says that in the corollary with `a = b = 1` the two sets are all of `{1, …, p − 1}`, but no interval of `{1, …, p − 1}` has `p` elements, so no sets satisfy the hypothesis. There is one small correction and one format note, neither blocking, and two facts for the human reviewers.

## R01 (P2) — The last Check of §4.4 is false: with `a = b = 1` no intervals satisfy the hypothesis of the corollary

A reader who uses this Check as the degenerate case of the corollary gets a case that does not exist. The Check (line 992) reads: "In the corollary with `a = b = 1` the sets are all of `{1, …, p − 1}`." The corollary (lines 920–922) asks for intervals `A`, `B` of `{1, …, p − 1}` with `|A| ≥ p/a` and `|B| ≥ p/b`. With `a = 1` this is `|A| ≥ p`, and an interval of `{1, …, p − 1}` has at most `p − 1` elements. So the corollary is empty at `a = b = 1`; it is not the case `A = B = {1, …, p − 1}`.

The smallest change is to replace the bullet by a true one, for instance: "With `a = b = 1` the corollary is empty, since `|A| ≥ p` is impossible. The whole set `A = B = {1, …, p − 1}` is the case `a = b = p/(p − 1)`, where `k = 1`, `k_* = p − 1` is a solution for every `p`."

## C01 — In §4.4, "for `p = 3` its hypothesis cannot hold" is true only of the hypotheses taken together

The sentence closing the proof (lines 965–966) says that for `5 ≤ p ≤ 13` and for `p = 3` the hypothesis of the corollary cannot hold. For `5 ≤ p ≤ 13` the inequality `p > a²b² log⁴ p` itself fails, since `log⁴ p` is `6.71`, `14.34`, `33.06`, `43.28` at `p = 5, 7, 11, 13`. At `p = 3` it can hold: `log⁴ 3 = 1.457 < 3`, so it holds whenever `ab < 1.435`. What fails there is the size condition: `a ≤ ab < 1.435` gives `|A| ≥ 3/a > 2.09`, and `A ⊂ {1, 2}`. The corollary stays true; the reason given for `p = 3` is not the one that applies. Saying "for `p = 3` the inequality forces `ab < 1.44`, hence `|A| ≥ 3`, which is impossible" would fix it.

## N01 — §1.5 has no *Source:* line

Every other section gives a locator. §1.5 follows in a few lines from the sections its *Needs:* line cites (a prime of `K′` above `𝔮` has a residue field of `Q^f` elements with `f ≤ D`), so a clause saying that it is derived from them, or a locator (Kamienny–Mazur state a lemma of this kind in their §1, with another proof), would close the gap.

## Earlier findings

- R01 of the previous review (the §6.5 Check on `[E.IsElliptic]`): repaired. The Check now reads "Dropping `[E.IsElliptic]` keeps the statement true … torsion points correspond to roots of unity of orders `m` with `φ(m) ≤ 2d`". Its two examples are right: on `y² = x³ + x²` the point `(−1, 0)` has order `2`, and `(−2, 2i)` maps to `−i` under `(x, y) ↦ (y − x)/(y + x)`, so it has order `4`.
- R02, three arithmetic claims: all repaired. §4.4 now says "only for `p ≥ 71`: the statement is empty for `p ≤ 67`" (`66² = 4356 < 4387.3`, `70² = 4900 > 4786.1`). §4.5 now says "The hypothesis `p ≥ 65D⁶` gives `D < 2g + 1`, because `2g + 1 ≥ (p − 7)/6`" (true: `g ≥ (p − 13)/12`). §6.3 now says "of order `ℓ^f − 1 ≤ ℓ^d − 1`".
- C01 (the §3.2 Check on `ℓ = 2`): repaired; the Check separates the bound `e < ℓ − 1` from connectedness of the kernel.
- C02 ("two halves of `A`"): repaired; the intervals of `⌈|A|/2⌉` integers from `0` and `⌊|A|/2⌋ + 1` integers from the least element of `A` have sumset `A` and product of lengths at least `|A|²/4`.
- C03 (`merel_uniform_boundedness` follows from `torsion_card_le`): repaired in the docstring, which now names the route through §§5.5 and 6.2.
- C04 (the description's list of suppliers): repaired; all sixteen suppliers are named.
- N01–N03: repaired (the six Lean names appear in §§4.6 and 6.4; the Check that each `M_d` is the least admissible prime is added and true; the stray semicolons are gone).
- The question on the case `p ∣ r` in §4.5: answered. The new text is Parent §5.2, case b): the points `(1 − kr : r)` are not of the form `(a : 1)`, and the path continues from `(1 : r)στ²σ = (r : r − 1)` by the steps `τσ`. I recomputed `(c : d)στ² = (c − d : d)` and `(a : 1)τσ = (a + 1 : 1)` from the matrices of §4.1.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.4 fibre formula | `K = ℚ(i)`, `ℓ = 2, 3, 5`; `K ⊋ ℚ(x)` | `Σ e_𝔏 f_𝔏 = 2` in each case; divisor is `[K:ℚ(x)]` times the closed point | holds | none |
| §1.2 reduction bounds | `ℓ = 3, f = 1`; `ℓ = 2, f = 1` | `7`, `4`, `∣ 8`, `∣ 2`; `(1+√2)² = 5.83 > max(5, 3)`; each case `≤ 2(1+ℓ^f)` | holds; Parent Prop. 1.3 | none |
| §1.3 closed fibre | `ℓ = 3`, `d = 3,4,5`; `ℓ = 2`, `d = 3`; `p = 7` | `38.39→41`, `100→101`, `275.18→277`, `14.66→17`; widths `p(p−1)/2 + (p−1)/2 = (p²−1)/2`; `2³ ≡ 1 mod 7` | holds; DKSS 1.7, 1.9 | none |
| §2.1 winding element | sign; `N = 11`; `s = p = 11` | `∫₀¹(1+2q)dq = 2`; `2π∫f(iy)dy = L(f,1)`; `n₁₁ = 5`; `(U₁₁−12)e = −11e` not integral | holds; DKSS Def. 2.1 has `π(−{0,∞})` | none |
| §2.2 Check `N = 22` | `U₂` on oldforms of 11a | `X² − a₂X + 2 = X² + 2X + 2`, roots `−1 ± i` | holds | none |
| §2.3 finiteness of `J_e(ℚ)` | `N = 22, 37` | `σ₀(22/11) = 2`; Parent Thm. 3.9 gives `(J_f)^{σ₀(N/M)}` | holds | none |
| §2.4 torsion relation | transpose of `(T_l)_* = F + ⟨l⟩_*V` on an `F`-fixed point | `V x = l x`, `⟨l⟩^* = δ_l⁻¹`: `(T_l − δ_l⁻¹ − l)x = 0` | holds | none |
| §3.2 cotangent of `J_e` | Parent Thm. 4.9 over `ℤ[1/2N]`; multiplication by `ℓ` | image `ℓ·Cot`, not saturated, for every `ℓ`; `e = 1 < ℓ − 1` iff `ℓ` odd | holds | none |
| §3.3 condition 3 | coefficient of `T_{sk}{0,∞}` after multiplying by `T_s − s − 1` | only `i = k` contributes: `λ_k` | holds; Parent Thm. 1.6 | none |
| §3.4 residue classes | `N = 11`, `ℓ = 3`; third bullet | `#X₀(11)(𝔽₃) = 3 + 1 + 1 = 5`; `(1+√3)² = 7.46`, so `p ≥ 11` | holds | none |
| §3.5 criterion | pairing `a_r(δ_a tω; c₀) = a₁(T_r δ_a tω)` | surjectivity onto `𝔽_ℓ^d` iff the `d` operators are independent in `𝕋_H/ℓ` | holds; DKSS Prop. 5.3 | none |
| §4.1 Merel's formula | `r = 2`, matrices enumerated | rows `(0:2), (0:1), (0:1), (1:2)`; `ξ(1:2) = {1/2, 1}` | holds | none |
| §4.2 chord formula | `p = 11` | `k_* = 10,5,7,8,2,9,3,4,6,1`; `(k:1)σ = (k_*:1)` | holds; DKSS Lemma 6.10 identical | none |
| §4.4 statement (`exists_mul_eq_neg_one_of_intervals`) | all interval pairs for 11 moduli | largest `|A||B|/q^{3/2}` without solution: `1.056` (`q = 25`); others `≤ 0.95` | holds | none |
| §4.4 proof of record | each term of `q²N` recomputed | diagonal `φ(q)M`; one-zero terms `−q(Fδ_G + Gδ_F)`; rest `≤ c_pκφ(q)q^{3/2}√M`; `ε = p²/(32(p−1)q)` | holds | none |
| §4.4 corollary | `p = 2, 3, 5..13, ≥ 17` | `log⁴ 17 = 64.4 ≥ 64`; `p = 3`: `ab < 1.435` forces `|A| ≥ 3` | holds; reason at 3 imprecise | C01 |
| §4.4 last Check | `a = b = 1` | needs `|A| ≥ p`; maximum is `p − 1` | false | R01 |
| §4.5 constants | `D = 2`; `p = 2`, `D = 3` | `64(520/519)⁴ = 64.50 < 65`; `128·1.0007 < 129` | holds; Parent Prop. 1.7 | none |
| §4.6 criterion and table (`oesterleMatrix_rank`) | all 23 pairs, every `u`; primes below `M_d` | rank `d` over `𝔽₃` always; each `M_d` least; `M = 23`, `d = 3` fails only at `u = 3` (rank 2, rank 3 over `ℚ`) | holds; DKSS table identical | none |
| §5.1 large degrees | `d = 25, 26, …, 399` | `65·52⁶ = 1.285e12 < 2.542e12`; `65·50⁶ = 1.016e12 > 8.47e11`; implication true for `26 ≤ d < 400` | holds | none |
| §5.2 degrees 3–25 | `2dM_d` against `(3^{d/2}+1)²` | smaller for all `6 ≤ d ≤ 25`; `174, 296, 410` against `38.4, 100, 275.2` | holds; DKSS Cor. 6.8 | none |
| §5.3 pairs | prime counts | `28` (41–173), `37` (101–293), `22` (277–409), total `87`; `σ₁(sn) + sσ₁(n/s) = (s+1)σ₁(n)` | holds (ranks: previous round) | none |
| §5.4 data | genera, cosets | `2g−2 = 3·4+4` and `2·8`; `7 = 3³⁵` mod 43; `(5/73) = −1`; `−1` a fourth power mod 73 | holds (ranks not recomputed) | none |
| §5.5 `oesterle_bound`, `prime_le_thirtySeven`, `merel_prime_bound` | `d = 1..5`; `d = 3..199` | `38.39`, `100`, `275.2`; `37 < 2¹²`; `(3^{d/2}+1)² < d^{3d²}` | holds; DKSS Thm. 6.1 | none |
| §6.1 gonality of `X₁(N)` | `N = 11, 22, 23` | `0.525`, `1.575`, `2.31`; Abramovich Thm. 0.1 has `7/800` | holds | none |
| §6.2 `primePower_torsion_bounded` | proof steps | `m ≤ m_x < n₀` for `m ≥ n`; `κ(x) ⊂ K′` | holds | none |
| §6.3 `parent_bound` | `d = 1`; `d ≤ 99` | `8320`, `16640`, `188082`; `2(1+ℓ^d)` below each bound | holds; Parent Cor. 1.8 identical | none |
| §6.4 `torsion_card_le` | `d = 1` | 12 primes `≤ 37`; exponent `≤ Q_p(d)` gives order `≤ Q_p(d)²` | holds | none |
| §6.5 `merel_uniform_boundedness` | singular cubic `y² = x³ + x²` | `(−2, 2i) ↦ −i`, order 4; `φ(m) ≤ 2d` | holds | none |
| Lean binders | 14 declarations, no `variable` in the file | every hypothesis is in its own signature; `d = 0` is vacuous (`finrank ≥ 1`) | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2, 0.4 | RelativeJacobiansAndIntegralCurveModels §1.6 | yes | yes | read: `Sym^r_S`, `Div^r ≅ Sym^r`, categorical quotient, étale-local charts by elementary symmetric functions, base change |
| 0.3 | RelativeJacobiansAndIntegralCurveModels §§1.7, 2.2 | yes | yes | Abel maps read |
| 0.3, 3.1, 3.5 | JacobianChallengePartII §§1.2, 2.2 | yes | yes | |
| 0.4 | ModularCurvesPartII §13.2 | yes | yes | |
| 1.1 | ModularCurves Layer 10; AdelicImagesAndModularCurves §6.3 | yes | yes | §6.3 read |
| 1.2, 1.3, 1.5 | EllipticCurves Layers 3, 4 | yes | yes | |
| 1.2, 1.5 | NeronModelsAndSemistableAbelianVarieties §§2.2, 6.5–6.6 | yes | yes | main changed §6.5 only in its needs line |
| 1.2, 1.5, 2.4, 3.4, 3.5 | RelativeJacobiansAndIntegralCurveModels §4.2 | yes | yes | read: both named theorems |
| 1.3 | ModularCurves §§10.1–10.3, 10.5; ModularCurvesPartII §6.3 | yes | yes | |
| 1.4 | ModularCurvesPartII §§2.1–2.7, 3.1–3.7, 4.1, 5.2–5.3; ModularCurves §0.10 | yes | yes | |
| 1.4 | EisensteinIdealAndRationalTorsion §7.1 | yes | yes | read: prime level |
| 1.4 | NeronModelsAndSemistableAbelianVarieties §§1.2–1.3, 2.2 | yes | yes | |
| 2.1 | ModularSymbolsPadicLFunctions §§0.2, 0.6–0.8, 1.1, 1.2 | yes | yes | §1.2 read: `2πi∫_{i∞}^0 f z^j dz = j!/(−2πi)^j L(f, j+1)` at `m = 1` |
| 2.1 | ModularCurvesPartII §§6.1, 7.2, 13.2, 14.12 | yes | yes | |
| 2.1 | EisensteinIdealAndRationalTorsion §§1.4, 4.1 | yes | yes | §4.1 read: path from `∞` to `0` |
| 2.2 | ModularCurvesPartII §§7.5–7.6, 9.4, 13.3, 13.6, 16.2 | yes | yes | |
| 2.2, 2.3 | HeightsRationalPointsAndObstructions §§1.0, 1.7 | yes | yes | |
| 2.2, 2.3 | EllipticCurveModularityPartII §§6.0d, 6.0e | yes | yes | §6.0e read: any level, trivial character, `L(f,1) ≠ 0` |
| 2.2 | ModularForms Layers 3, 5 | yes | yes | |
| 2.3 | ModularCurvesPartII §§16.2, 16.5–16.6 | yes | yes | |
| 2.4 | ModularCurves Layer 10; ModularCurvesPartII §§6.1, 13.2–13.4, 13.6, 16.2, 17.2 | yes | yes | §17.2 read: `(T_p)_* = F + ⟨p⟩_*V` |
| 2.4 | KatoEulerSystems §7.9; ModularIwasawaMainConjecturesPartII §8.7a | yes | yes | main's changes to KatoEulerSystems lie outside §7.9 |
| 2.4 | ModularSymbolsPadicLFunctions §§0.5–0.8 | yes | yes | |
| 3.1, 3.5 | ModularCurvesPartII §§4.8, 5.2–5.3, 6.1, 7.2, 7.5–7.6, 13.2–13.3, 13.6, 13.7 | yes | yes | |
| 3.2 | NeronModelsAndSemistableAbelianVarieties §§1.2–1.3, 6.4d | yes | yes | §6.4d read: finite `K/ℚ_p`, `e < p − 1`, connected kernel |
| 3.4 | ModularCurvesPartII §9.8 | yes | yes | |
| 3.5 | ModularCurves §§10.1–10.5 | yes | yes | |
| 4.1 | ModularSymbolsPadicLFunctions §§0.2–0.3; ModularCurvesPartII §14.12 | yes | yes | |
| 4.2 | ModularCurvesPartII §§6.1, 14.11 | yes | yes | |
| 4.4 | CharacterSumsOverFiniteFields §§5.5, 7.3, 7.5 | yes | yes | §7.5 read at this head: dyadic bound `2^{(k+3)/2}`, `k ≥ 1`, `mn` odd |
| 5.4 | ModularSymbolsPadicLFunctions §§0.2, 0.3, 0.5 | yes | yes | |
| 6.1 | CanonicalModelsAndGonality §§1.7, 7.4, 8.6–8.7 | yes | yes | §7.4 read: number field, `gonality ≤ 2d` |
| 6.1 | ModularCurvesPartII §§5.2–5.3, 6.1; AdelicImagesAndModularCurves §6.3 | yes | yes | |
| 6.4, 6.5 | EllipticCurves Layer 2 | yes | yes | |

Downstream use: Merel's theorem (§6.5, `merel_uniform_boundedness`), 7 clauses: number field of degree `≤ d` → Mathlib `NumberField`, `Module.finrank`; elliptic curve → `WeierstrassCurve`, `IsElliptic`; torsion points → `Affine.Point`, `IsOfFinAddOrder`; finiteness → Tau Ceti `MordellWeil/FinitelyGenerated` (Mathlib `WeierstrassCurve.Affine.finite_torsion`); primes bounded → §5.5; `p`-power exponents bounded → §6.2 (or §6.3); two cyclic factors → EllipticCurves Layer 2. Stated in `Suggested.lean`.

Downstream use: Oesterlé's theorem as `C(d, p)` (§5.5), 8 clauses: `X₁(p)` over `ℤ[1/p]` with cusps → ModularCurves Layer 10 and §1.3; `X₁(p)^{(d)}(ℚ)` → RelativeJacobiansAndIntegralCurveModels §1.6 and §0.4; `C(d, p)` → §1.1; rigidity → §0.1; finite winding quotient → §§2.2–2.3; criterion at `ℓ = 3` → §§3.3–3.4; independence → §§4.5–4.6; remaining pairs → §§5.3–5.4. Not statable at the pins (no integral modular curve carrier); the module docstring says so, and its consequence for elliptic curves is stated as `oesterle_bound`.

Downstream use: Parent's bound (§6.3, `parent_bound`), 5 clauses: reduction types → §1.2; quotient lemma → §1.4; criterion at level `p^{n′}` → §§3.3–3.4; independence → §4.5; inverses in intervals → §4.4 (CharacterSumsOverFiniteFields §§5.5, 7.3, 7.5). Stated in `Suggested.lean`.

- Source locators checked against the text this round: 27 in DKSS (arXiv v2), 20 in Parent 1999 (arXiv v1), Abramovich Theorem 0.1 (arXiv), Kamienny–Mazur §1 (Numdam).
- Library declarations opened at the pins: 8 Tau Ceti declarations and 2 further files named in the supplier contracts (all present); Mathlib `MvPolynomial.esymmAlgEquiv`, `Ideal.sum_ramification_inertia`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `IsLocalRing.CotangentSpace`, `ZMod.dft`, `WeierstrassCurve.Affine.finite_torsion`.
- Cross-roadmap citations: 16 supplier roadmaps, all on main; every cited section heading resolved on main today (80 ids). Thirteen supplier READMEs are unchanged on main since the pull request branched; in the other three the cited sections are untouched (CharacterSumsOverFiniteFields §7.5 is changed by this pull request itself).
- Dependency check: `depcheck: 49 roadmaps, 182 edges, 0 problem(s)`. No change outside the two folders.
- `Suggested.lean` elaborates with 9 `sorry` warnings and nothing else. The file has no `variable` line, so no binder can be lost; each signature was compared with its README statement. Padding was decided by reading: the Lean statements are unchanged since the previous round's one-term probe, whose one hit (`merel_uniform_boundedness` from `torsion_card_le`) the docstring now records.
- Computations this round: the table of §4.6 (23 pairs, every `u`, minimality over all odd primes above `d`), the new §4.6 Check at `M ≤ 23`, the thresholds of §§1.3, 4.4, 5.1–5.3, 5.5 and 6.1, the interval search of §4.4 for 11 moduli, every term of the proof of record of §4.4 by hand.
- Overlap check: read EisensteinIdealAndRationalTorsion, EllipticCurveModularityPartII, EllipticCurvePeriodsAndModularParametrizations, AdelicImagesAndModularCurves, EllipticCurveModularity; shared objects: the winding element at prime level (owner EisensteinIdealAndRationalTorsion §4.1, cited), the winding quotient of the new part and rank zero for `A_f` (owner EllipticCurveModularityPartII §§6.0d–6.0e, cited), Mazur's theorem over `ℚ` (owner AdelicImagesAndModularCurves §6.4, cited). No roadmap on main or open states Merel's theorem, Oesterlé's or Parent's bounds, or formal immersions of symmetric powers; ArithmeticDynamics names Merel's theorem as outside its scope.

Source independence: 16 passages compared with 4 sources (DKSS, Parent 1999, Abramovich, Kamienny–Mazur), none shared beyond formulas and forced statements; largest share DKSS, on 22 of the 33 Source lines; contents compared with DKSS §§1–8 and Parent §§1–5: independent (Layer 0 has no counterpart section in DKSS, Layers 3 and 4 each draw on two sections of each source, and the order is forced by §3.4 needing §§1.3–1.4, §3.3 needing §2.2, §4.5 needing §3.3). The table of §4.6 has the values of the DKSS table; they are the least admissible primes, which the README now says and which I recomputed.

Research link: the headline targets are Merel's uniform boundedness theorem (Merel 1996), Oesterlé's bound as proved by Derickx–Kamienny–Stein–Stoll (2023), Parent's effective bounds (1999) and the Kamienny–Mazur reduction (1995); this rests on the README's sources, read at their locators.

Scope: mainstream mathematics — Merel, Invent. Math. 124 (1996); Parent, J. reine angew. Math. 506 (1999); Derickx–Kamienny–Stein–Stoll, Algebra Number Theory 17 (2023); Kamienny–Mazur, Astérisque 228 (1995, read on Numdam). Other venues as the previous round verified them from publisher records; no author matches the pull request's.

## Not verifiable

- Rebolledo (Clay Math. Proc. 8): no legal copy found; its locators in §§0.1–0.4, 1.2, 3.3, 3.4, 4.2–4.5, 5.5, 6.2 and 6.5 were not checked. Each sampled target is also covered by a source that was read.
- Merel 1996: the author's page was refused by the sources service this round; its locators (§1, Lemmes 2–5) were checked only through DKSS, which quotes them at Lemmas 6.9 and 6.10 and Definition 2.1.
- Mazur 1977 and 1978, Frey 1994, Kato, Bosch–Lütkebohmert–Raynaud, Deligne–Rapoport, Manin 1972, Merel 1994, Kamienny 1992, Milne, Parent 2000: not read this round; where a sampled target cites one, the statement was checked through DKSS, Parent 1999 or Kamienny–Mazur, which cite the same places.
- The rank claims of §5.4 (six families of three `18 × 18` matrices, rank `3` over `𝔽₂`) and the characteristic polynomials of `T₃` and `T₅` on `X_H` were not recomputed: they need Manin symbols for `Γ_H`. The 87 rank claims of §5.3 were recomputed in the previous round and not again; their text is unchanged.

## Source issues

- **Misprint** in Parent1999 at Proposition 1.3 (arXiv v1, p. 2): the source says that one of three cases occurs and then lists four; it should say four; affects nothing.
- **Misprint** in Parent1999 at the remark after Proposition 1.3 (arXiv v1, p. 2): the source bounds the nonsplit case by `2(1 + 3^d)`; it should read `2(1 + l^d)`, since `l = 5` when `p = 3`; affects nothing.
- **Misprint** in Parent1999 at Proposition 1.7 (arXiv v1, pp. 4 and 24): the source states the hypothesis as `pⁿ ≥ C²(sd)⁶` in §1.2 and as `pⁿ > C²(sd)⁶` in §5; it should use one sign (equality cannot occur); affects nothing.
- **Misprint** in DKSS at Proposition 5.3 (arXiv v2, p. 19): the source says the tuples `(d₁ = 1, d₂, …, d_m)` represent pairwise distinct elements of `H`; it should say pairwise distinct cosets of `H`, as Lemma 5.5 uses them; affects nothing.
- **Gap** in DKSS at Lemma 6.7 (arXiv v2, p. 23): the source applies `ε_M`, defined on residues prime to `M`, to `na` and `nu/a` for every `n ≤ d` and every odd `M ≥ 3`; it should require `n` prime to `M`, which holds for the primes `M > d` of its table; affects nothing.

## For the human reviewers

- §§5.3 and 5.4 rest on finite rank computations whose data are in no cited source: 85 matrices of size `d × (p − 1)` over `𝔽₃` (README lines 1142–1147) and six `3 × 324` matrices over `𝔽₂` with the choices of `H` and `t₀` (lines 1180–1201). DKSS Lemma 5.6 covers the same pairs by another computation.
- The proof of §4.4 is the roadmap's own ("the proof of record", line 970): Parent's Lemme 5.3 states the constants `8` and `8√2` and attributes them to an unpublished computation of Oesterlé.
