<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27355#issuecomment-7505878027 -->
Red team round 2 pass b (claude) of 16b3f51

Verdict: accepted

**Source independence:** 36 passages compared with 11 sources (T24, NS14, KK05, KK09, K00, C22, HS06, stacks, JM12, MN15, T08), none shared beyond hypothesis lists and formulas the mathematics forces (longest common run about nine words, the hypotheses of T24 Lemma 2.2.6 in §7.2); largest share KK05, 17 of 116 locators; contents compared with KK05 (its §§1–5 against Layers 0–7): independent, only §§4.2–4.4 and 5.1–5.2 draw on its §§4–5, and Layers 0–3, 6 and 7 have no counterpart there.

**Research link:** Layers 5 and 7 state the theorems of Knaf–Kuhlmann 2005, Cutkosky 2022, Novacoski–Spivakovsky 2014 and Temkin 2024 on local uniformization of Abhyankar valuations and its reduction to height one, open in general (T24 Conjecture 2.1.10); Layer 1 is the monomial valuation of Jonsson–Mustaţă 2012 and Mustaţă–Nicaise 2015. Rests on the README's sources, read at their locators.

Accepted; three small corrections and one format note, none blocking. Both findings of round 1 are
repaired at this head and no repair introduced an error. The full pass was run again on every
declaration and every target; the values are in the two tables below.

Source independence: 36 passages compared with 11 sources (T24, NS14, KK05, KK09, K00, C22, HS06, stacks, JM12, MN15, T08), none shared beyond hypothesis lists and formulas the mathematics forces (longest common run about nine words, the hypotheses of T24 Lemma 2.2.6 in §7.2); largest share KK05, 17 of 116 locators; contents compared with KK05 (its §§1–5 against Layers 0–7): independent, only §§4.2–4.4 and 5.1–5.2 draw on its §§4–5, and Layers 0–3, 6 and 7 have no counterpart there.

Research link: Layers 5 and 7 state the theorems of Knaf–Kuhlmann 2005, Cutkosky 2022, Novacoski–Spivakovsky 2014 and Temkin 2024 on local uniformization of Abhyankar valuations and its reduction to height one, open in general (T24 Conjecture 2.1.10); Layer 1 is the monomial valuation of Jonsson–Mustaţă 2012 and Mustaţă–Nicaise 2015. Rests on the README's sources, read at their locators.

## Round 1 findings at this head

| Earlier remark | State | Witness at this head |
|---|---|---|
| 1a/F01 (P1): integrality, the modification property and composites of blow-ups were used in routes and owned nowhere | repaired | §3.2 now has the target "Prove that `X′` is integral (stacks, Tag 02ND); that if `I` is of finite type, `b` is a modification …; … the composite … is isomorphic over `X` to the blow-up of `X` along a nonzero ideal sheaf of finite type whose zero locus is `V(I) ∪ b(V(I′))`" (README lines 566–584), with a route, two Checks (lines 615–622) and the scope paragraph (lines 1256–1258, 1270–1273). Read against stacks lines 3792–3793 (02ND) and 3847–3880 (080B): the statement and the centre `V(I·J)` agree with the source. §§3.3, 6.2, 7.3 cite §3.2. |
| 1b/F01 (P2): separatedness in §6.4 and in `hasLocalUniformization_of_dim_le_three` was not needed | repaired | §6.4 (lines 1090–1099) has no separatedness hypothesis and passes to an affine open neighbourhood of the centre point; the Lean statement (line 250) has `[IsIntegral X] [IsNoetherian X]`, `hX`, `hdim`, and no `hsep`. The new Check (lines 1107–1112) recomputed: in the chart `y = x·y′, z = x·z′, w = x·w′` of the vertex blow-up of `xy = zw` the equation becomes `x²(y′ − z′w′) = 0`, strict transform `y′ = z′w′`, a copy of `A³`. |
| 1a/C01 | applied | Docstring of `isUniformizable_of_charZero` reads "Remark 2.1.11 (iii)–(iv)"; T24 lines 213–225. |
| 1a/C02 | applied | §3.2 route and *Needs* name `AlgebraicGeometry.Scheme.IdealSheafData.exists_blowup_extension`; the declaration is in `TauCeti/AlgebraicGeometry/Blowup/Extension.lean` at the pin, with `[IsLocallyNoetherian Y]`, which the Noetherian `X` of §3.2 satisfies. |
| 1a/C03 | applied | §5.6 opens "KK09 Theorem 1.6, as stated in arXiv v1, without its assertion on residue fields" (line 982); KK09 lines 231–233. |
| 1a/N01 | settled as not actionable in the repair report; not re-raised | — |
| 1b/C01 | applied | §5.2, second Check (lines 908–910): the valuation `min(v_p(aᵢ) + i/2)`; recomputed `Γ_V = ½ℤ`, residue of `x²/p` transcendental, `0 + 1 = 1 = trdeg`, quotient `ℤ/2`. |
| 1b/C02 | applied | §7.2 (lines 1171–1172): "`a ∉ (t₁, …, t_n)`; so when `X` is integral the ideal of `Z` is nonzero". Checked: `c` lifts `bˡ ≠ 0` in `C/J`, so `c ≠ 0` in `C = A/(t)`. |
| 1b/N01 | applied | §7.2 names `Z = V(t₁, …, t_n, a)` and `V(t₁, …, t_n, a²)` (line 1170). |

No new error from the repairs: the three blow-up facts were recomputed (table below, rows §3.2), the
new §6.4 route was checked step by step (an open of `Spec V` containing the closed point is all of
`Spec V`; `O_{U,x} = O_{X,x}`; form (a) of §3.2 mentions the stalk only), and the two `*Needs:*` lines
changed by the repair (§§6.2, 7.3) list §3.2.

## C01 — The second Check of §5.5 illustrates "perfectness is used" with a valuation that is nevertheless strongly `k`-uniformizable

A reader takes the Check (README lines 977–978) as an example where the conclusion of §5.5 is lost
over an imperfect field. It is not one: for `k = 𝔽_p(t)` and `V` the local ring of `k[x]` at
`x^p − t`, `V` is itself the local ring of `A¹_k` at a regular point and contains every finite
`Z ⊂ V`, so `V` is strongly `k`-uniformizable, in the sense §5.5 uses, and belongs to the dense set;
§3.4 (second Check) and §5.6 (first Check) say the same of this valuation. What the example shows is
only that the route through §5.1 does not reach it. The sentences of the Check are true as written;
adding "although `V` is strongly `k`-uniformizable on `A¹_k`; the example marks where the route uses
perfectness, not a failure of density" removes the wrong reading.

## C02 — The route of §7.1 removes the superfluous generators of `p` "by the blow-ups of §2.3", but the third assertion of §2.3 holds for every `a ∈ m ∖ p` and only a particular `a` removes a generator

An implementer who applies the third assertion of §2.3 (README lines 450–453) with an arbitrary
`a ∈ m ∖ p` does not reach a regular ring. On `R = (k[x, y, z]/(z² − xy²))_{(x, y, z)}` with
`p = (x, z)` (`R_p` a discrete valuation ring with parameter `z`, `R/p = k[y]_{(y)}`), the local
blow-up along `(y, z, x)` is `z′² = x′y`, again a quadric cone, while the one along `(y², z, x)` is
`x′ = z′²`, regular. The choice is made in the source's proof of Theorem 1.1 (NS14 lines 751–790):
for each further generator `y_{r+k}` one takes `a_k ∈ R ∖ p` with
`a_k·y_{r+k} + Σ b_{ik}yᵢ ∈ (y₁, …, y_r)²`, which exists because `y₁, …, y_r` generate `pR_p`, and
blows up along `(a_k, y₁, …, y_r)`; then `y_{r+k}` lies in the ideal of the `yᵢ/a_k`. Adding that
choice of `a` to the route of §7.1 (line 1141), or to the third assertion of §2.3, makes the step
usable; the statement of §2.3 is correct as it stands (it is NS14 Lemma 2.19, lines 580–592).

## C03 — The `*Needs:*` lines of §6.4 and §7.3 omit the section that defines the quasi-excellence their statements assume

Both statements are about Noetherian quasi-excellent schemes, which the Conventions take from
SchemeAndStackFoundations §0.21, and §7.3 also assumes closure under modifications
(`TauCeti.AlgebraicGeometry.IsModification`); the `*Needs:*` lines (README lines 1101–1102 and 1213)
and the Layer 7 *Dependencies* list neither, while §6.2 lists §0.21. SchemeAndStackFoundations is on
main, so no cycle arises; adding "SchemeAndStackFoundations §0.21" to both lines, and the modification
class to that of §7.3, lets the build order be read from the lines alone.

## N01 — Two entries of the References lack a volume or pages

dMN20 is given as "J. Algebra (2020)" and ELS03 as "Amer. J. Math. 125 (2003)" (README lines
1473–1474 and 1480–1482), where the other journal entries carry volume and page range; both have
their arXiv numbers, so nothing is unlocatable.

## The pass: `Suggested.lean` declarations

Context: no file-level `variable` except `{K : Type*} [Field K]` in the section holding the three
local definitions, each of which mentions `K` in its type; `universe u` for the scheme statements.
The elaborated types supplied with the brief (17 declarations) were compared one by one with the
README statements; no binder is lost and nothing was changed by this pass (it edits no file, and no
Lean was run).

| Declaration (README §) | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| `rationalRank_add_trdeg_le_ringKrullDim` (§0.3) | order valuation of `k[x,y]_{(x,y)}`; weights `(1,√2)`; arc `y ↦ s(t)`; `R = K`; order valuation composed with the `(y/x)`-adic one; non-Noetherian `R = V` with values `(1,√2)` | `1+1 = 2`; `2+0 = 2`; `1+0 < 2`; `0+0 = 0`; `2+0 = 2` with `v(x) = (1,0)`, `v(y) = (1,1)`; `2 > 1` (excluded by `[IsNoetherianRing R]`) | true; hypotheses equal HS06 Theorem 6.6.7 (1) (HS06 lines 5937–5945) |
| `free_and_fg_of_rationalRank_add_trdeg_eq` (§0.3) | `(1,√2)`; order valuation; arc valuation | `Γ = ℤ+ℤ√2 ≅ ℤ²`, `κ_V = k`; `Γ = ℤ`, `κ_V = k(y/x)`; hypothesis false (`1 ≠ 2`) | true; HS06 6.6.7 (2). An infinite sum has `toENat = ⊤ ≠ dim R`, so the hypothesis forces finiteness |
| `existsUnique_monomialValuation` (§1.2) | `d = 0`; `α = 0`; `α = (1,√2)` on `y² − x³`; `α = (1,1)`; `α = (1,0)` on `x + y` and on `1 − y`; `α = (1,0,0)` on `y + z`; `(p,y)`, `α = (1,½)` on `p − y²` | empty product, value `0 = inf'` of the empty sum; trivial valuation, sums of unit multiples of distinct monomials are nonzero, value `0`; `min(2√2, 3) = 2√2`; `2`; `0` and `0`; `0`; `1` | true. Minimality with zero weights checked: the valuation `w` monomial in `(x, y, y+z)` with weights `(1, 0, 5)` has `w(x) = 1`, `w(y) = w(z) = 0`, `w ≥ 0` on `R`, and `w(y+z) = 5 ≥ 0 = val(y+z)`. Uniqueness: two minimal ones agree on `R`, hence on `K` |
| `Dominates` (§0.1) | `V = K` on a non-field `R`; `V = k[t]_{(t)}` on the cusp ring | centre `0 ≠ m`: false; centre `(t², t³) = m`: true | the definition is the README's; body on `Valuation.centerIdeal` (Tau Ceti, `RingTheory/Valuation/Center.lean`) |
| `IsLocalBlowup` (§2.1) | `s = ∅`; cusp with `s = {t}`; `R[y/x]` at `(x, y/x − 1)` for the order valuation | `R` itself; `k[t]_{(t)}`; not of the form (the centre is `(x)`) | the definition is `R[s]_V`; `LocalSubring.ofPrime` exists at the pin |
| `HasLocalUniformization` (§3.1) | regular `R`; cusp | true with `s = ∅`; true with `s = {t}` | as README |
| `IsCentre` (Conventions) | `X = Spec K`; doubled line | only `V = K` has a centre; two centres for `k[t]_{(t)}` | as README |
| `hasLocalUniformization_tfae` (§3.2) | `X = Spec K`; cusp; line with doubled origin; a modification `Y` not assumed integral | all three hold (`s = ∅`, `I = ⊤`, identity); all hold with `I = (t², t³)`; all hold at either centre; a regular stalk at the lifted point makes `Y` integral near it, and the generic point of `X` has one preimage, so (d) ⇒ (a) still holds | true as typed |
| `IsUniformizable` (§3.3) | trivial valuation; `A¹_ℚ`, `V = ℚ[t]_{(t)}`; admitting `I = ⊥` | `J = I` works (stalk `K`); every blow-up is an isomorphism; blow-up empty, no lift (excluded by `I ≠ ⊥`) | as README; `⊥` is the zero ideal sheaf (Mathlib `IdealSheafData`, `ideal_bot`) |
| `exists_smooth_model_of_abhyankar` (§5.1) | `F = k`; `F = k(x)`, trivial `V`; `F = k(x,y)`, `(1,√2)`; `F/k` finite purely inseparable; `k = 𝔽_p(t)`, `V` at `x^p − t` | `S = k`, `n = 0`; `S = F`, `n = 0`, formally smooth since `κ_V = F` is separably generated; `S = k[x,y]_{(x,y)}`, `n = 2`; excluded (not separably generated: Mathlib `isSeparable_iff_isSeparablyGenerated_and_isAlgebraic`); excluded by the instance | true; equals KK05 Theorem 1.1 (KK05 printed p. 835) with "nonzero" added |
| `exists_smooth_model_of_charZero` (§6.1) | cusp over `ℚ`, `Z = {y/x}` | `S = ℚ[y/x]_{(y/x)}` | true; K00 Theorem 15.1 (K00 lines 2160–2162) |
| `IsQuasiExcellentRing`, `IsQuasiExcellentScheme` (Conventions) | compared with SchemeAndStackFoundations §0.21 and its `Suggested.lean` | G-ring and J-2 there and here; different namespaces, no shared fully qualified name; the pinned Tau Ceti has no quasi-excellence declaration | as README |
| `isUniformizable_of_charZero` (§6.2) | `A¹_ℚ`; regular `X` with `I = (x², y²)` | uniformizable; needs a further blow-up, which resolution of the blow-up gives | true; supplier §7.5 read: finite sequence of blow-ups in closed regular centres, for generically reduced Noetherian quasi-excellent `ℚ`-schemes |
| `hasLocalUniformization_of_dim_le_three` (§6.4) | cone `z² = xy`; doubled-vertex cone `xy = zw`; `X = Spec K` | vertex blow-up regular; regular on the copy containing the centre; `s = ∅` | true; supplier §PA.0.12 read (separated, dimension at most three, proper sense), applied to an affine open |
| `hasLocalUniformization_of_height_one` (§7.1) | `𝒩` = fields; `𝒩` = fields and discrete valuation rings; height `0`; infinite height | conclusion holds (`s = ∅`) in both classes; only on fields; impossible by §0.3 | true; hypotheses at least those of NS14 Theorem 1.1 (NS14 lines 55–63) |
| `isUniformizable_of_height_one` (§7.3) | height `0`; class of Noetherian quasi-excellent `ℚ`-schemes | trivial valuation uniformizable with `J = I`; hypothesis and conclusion both hold (§6.2) | true; T24 Theorem 2.3.1 (T24 lines 392–395) with the Noetherian restriction the README states |

## The pass: README targets

| Target | Instances tried | Values computed | Result |
|---|---|---|---|
| §0.1 composites | lexicographic `ℤ²` on `k[x,y]_{(x,y)}`; trivial `V` | `p = (x)`, `V̄` the `y`-adic valuation of `k(y)`; centre `0` | true |
| §0.2 | `ℤ+ℤ√2`; lexicographic `ℤ²` | height `1`, rank `2`; `2`, `2` | true |
| §0.3 route | first reduction; `p = m` case; real case | `dim R[x]_V ≤ dim R − 1` by Cohen's inequality with `trdeg_R = 0`; `rr(V̄) + trdeg(κ_V/κ_R) ≤ trdeg(κ_W/κ_R)` then the first reduction for `W`; `c·γʳ` values against `C·n^d` lengths | sound; third clause is HS06 6.6.7 (3) |
| §0.4 | `k[x,y]_{(x)}`; `k[x,y]_{(x,y)}` | `1+1 = 2`; `2+0 = 2` | true |
| §1.1 | `y = (1+x)y − xy`; `x² = x·x` | lowest part `Y`; not admissible | true; MN15 Lemma 2.4.3 read |
| §1.2 bullets | `α = (1,0)`, `(0,1)` on `ℤ_{(p)}[y]_{(p,y)}`, `(1,1)` | centre `(x)`, residue field `k(y)`; centre `(y)`, residue field `ℚ`; residue field `k(y/x)`, `2 − 1 = 1` | true; JM12 Proposition 3.1 read |
| §1.3 | `k[x,y]_{(x,y)} ⊊ k[x,y/x]_{(x,y/x)}`; `k[x,y]_{(x)}` | `mS = xS`, spread `1 < 2`; dimension `1`, not dominating | true; HS06 6.7.9, 8.8.1 read |
| §2.1 | order valuation with `u₀ = x` and `u₀ = y`; cusp | both `k[x,y/x]_{(x)}`; `k[t]_{(t)}` | true |
| §2.2 | `(1,√2)`; order valuation; centre `(x², y²)` | parameters `x, y/x`, dimension `2`; dimension `1`; chart `R[w]/(x²w − y²)` at `(x,y)`, one-dimensional and not normal (`y/x` is a root of `T² − w`) | true |
| §2.3 third assertion | cone `z² = xy`, `a = y`; `z² = xy²`, `a = y` and `a = y²` | regular; cone again; regular | true as stated; see C02 |
| §2.4 | `T = k[x, y/x²]_{(x, y/x²)}`; `(1,√2)`; order valuation | chain of length two; infinite; stops at `V` | true; A56v Lemma 12 not read |
| §2.5, §5.4 | order valuation; `(1,√2)`; arc; trivial `v` | `1+1 = 2`; `2+0 = 2`; `1 < 2`, not quasi-monomial; `R = F`, `0 = 0` | true |
| §3.1 | `x, y` with `(1,√2)`; `x+y` with the order valuation | `x ∤ y` in `R`, `y = x·(y/x)` after one transform; `x(1 + y/x)` | true |
| §3.2 blow-up facts | `A²`: origin then the point `x = y/x = 0`; `xy = 0` with `I = (x)`; `I = 0` | `(x,y)(x²,y) = (x³, xy, y²)`, in the chart `y = xy₁` the ideal `(x²,y)` is `x·(x,y₁)`, in the other `(y)`; blow-up `Spec k[x]`, no dense open with isomorphic preimage; empty | true |
| §3.3 | `(x², y²)` on `A²`; `D = V(xy)`; inclusion `f₁⁻¹(f₁(Z₂)) ⊆ Z₂ ∪ f₁⁻¹(Z₁)` | not regular at the centre (§2.2); `V(xy) ∪ E` is `E` at its generic point; holds since `f₁` is injective off `f₁⁻¹(Z₁)` | true; T24 Definitions 2.1.6, 2.1.9, Remark 2.1.11 (ii) read |
| §3.4 | `k(x)`; `𝔽_p(t)(x)` at `x^p − t`; `R = V_E` with values `(1,√2)`; first bullet | `x(1+x)`; smooth centre, inseparable residue field; `O_{X,x} = V_E`; `A ⊆ O_{X,x}` gives `O_{Y,y} ⊆ O_{X,x}`, essentially of finite type | true |
| §3.5 | `ℚ(t)(√(1+t))`; `ℚ(t)(√t)`; converse | étale at `s = ±1`; `e = 2`; an essentially étale local `V_E`-algebra with fraction field `F` is a localization of the integral closure, a valuation ring dominated by `V_F` | true |
| §4.1 | `M₁ = z₂`, `M₂ = z₁²`, values `(1,√2)`; equal values | `z₁z₂′`, then `z₁′z₂′²` divides `z₁′²z₂′²`; no division, blow-up one-dimensional | true |
| §4.2 | `√2 − 1` in `ℤ+ℤ√2`; `(1,−5)` lexicographic | `(0,1)` in the basis `(1, √2−1)`; `(1,0)` in `((1,−5),(0,1))` | true |
| §4.3 | `k(x)`, `v(x) = 1`; trivial valuation; `R` two-dimensional with `F = K(x)`, `v(x)` independent | dimension `1 = ρ`, `x²(1+x)⁻¹`; dimension `0`; `(s,t,x)`, dimension `3 = 2 + 1` | true; KK05 Theorem 4.1 and cases (1)–(3) read; the restriction of case (2) to dimension two is stated |
| §4.4 | order valuation; `(1,√2)` with `y² − x³` | one transform; `y²(1 − x³/y²)`, `v(x³/y²) = 3 − 2√2 > 0` | true; A65 not read |
| §5.1–5.2 | `k(x,y)` with `(1,√2)`; trivial valuation; Gauss over `ℤ_{(p)}`; `v(x) = ½` | dimension `2`; `0`; `0 + 1 = 1`; excluded, quotient `ℤ/2` | true; KK05 Theorems 1.1, 1.2, 5.3, Corollary 5.2 read |
| §5.3 | `(1,√2)`; order valuation | `x, y` very good; `R = k[x,y/x]_{(x)}`, residue field `k(y/x) = κ_V` | true; C22 Theorems 1.1–1.3 read (clause on `f ∈ V` is 1.2 3)) |
| §5.5 | membership of the Rees valuation in the basic open set; `k(x)` over perfect `k` | `bⱼ ∈ p₀ ⊆ q ⊆ m_V`; units of `A` stay units; `aᵢ⁻¹ ∈ q` gives `aᵢ ∉ V`; `1 + (n−1) + 0 = n` | true; see C01 |
| §5.6 | `𝔽_p(t)(x)` at `x^p − t`; `ℚ(√x)`; equal residue fields | `T = {x}`, `κ_V` inseparable; `T = {√x}`; residue degree one, so `Fʰ = K(T)ʰ` | true |
| §6.1–6.3 | cusp; `D = V(xy(x−y))`; `D = ∅` with centre `V(y² − x³)`; `(1,√2)`; arc | `A¹`; `E` alone at its generic point; the cusp is not a strict normal crossings divisor; `2+0 = 2`; `1 < 2` | true, with the declared gap for the logarithmic form |
| §6.4 | see the Lean row | | true |
| §7.1 | algebraic local rings; `R_p` for the lexicographic valuation | closed under both operations; `R_p` does not dominate `R` | true |
| §7.2 | `A²`, `Y = V(y)`; cone with `Y = V(x,z)`; centres `(x,z)` and `V(z)` | `a = 1`; `a = y`, chart `Spec k[y,z′]`, strict transform `V(z′)`; strict transform empty; identity, singular | true; T24 Lemma 2.2.6 read |
| §7.3 | `ℚ`-schemes; lexicographic valuation on `A²` | both hold; constituents of height one | true |

Dependency check, run on this head:

    depcheck: 45 roadmaps, 197 edges, 0 problem(s)

No UPWARD or CYCLE line. DefectOfValuedFields and IntegralClosureOfIdealsAndReductionsPartII are open
pull requests that add new roadmap folders and stand before this roadmap in the merge order; the
other suppliers are on main.

Headline theorems (README Summary 1–4): the Abhyankar inequality with its equality case, monomial
valuations, Knaf–Kuhlmann and Zariski, the two reductions to height one; each is stated in
`Suggested.lean`, together with the equivalence of §3.2 and the two Layer 6 statements. The
logarithmic forms are named in the module docstring as not statable (no strict normal crossings
divisors on schemes at the pins). No declaration is padding: none follows from one tactic or one
library lemma, none restates a definition, none mirrors a Check.

## Verified sound

- Declarations read: 17 of 17 (10 theorems, 7 definitions), every line of `Suggested.lean`; form:
  one `import Mathlib` and five `TauCeti.*` modules, no `set_option`, no `lemma`, no sorry'd data, no
  `True` placeholder, a docstring on each declaration.
- Targets read: all 34 sections of Layers 0–7, with Conventions, scope, supplier contracts and
  References; every line of the README.
- Locators verified in the cached texts: every theorem, lemma, definition and tag number the README
  gives for T24, NS14, KK05, KK09, K00, C22, HS06, stacks, JM12, MN15, T08, T13, NS16, Te14, ELS03 and
  CP19 was located in the text (16 sources), and 36 of the statements were read in full and support
  the claim they are cited for (the passages of the source independence line); printed pages 132–133
  for HS06 Theorem 6.6.7 and 835 for KK05 Theorem 1.1 agree with the running heads.
- Checks tested: all 83 bullets under the 34 Checks blocks read and, where they compute a value,
  recomputed; none false, none vacuous (see C01 for one whose heading says more than its example).
- Sibling citations checked at main or at the open head: LocalFieldsRamificationPartII Conventions,
  §§2.1, 2.3, 5.1, 5.2, 5.3; DefectOfValuedFields Conventions, §§2.1, 2.3, 8.1, 8.4;
  IntegralClosureOfIdealsAndReductionsPartII Conventions, §§8.1 (a)–(c), 9.6, 12.2, 12.5, 12.7, 12.9;
  ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; AdicCoefficientsAndComparisonsPartII
  §§PA.0.8, PA.0.10–PA.0.12, PA.1.3, Layers PA.1, PA.4, PA.6; SchemeAndStackFoundations §§0.21, 4.11,
  4.13, 4.16–4.20; ArcTopologyAndDescent §0.7; EllipticKTheory §6.4;
  LogicAndDefinabilityInNumberTheoryPartII §1.3b; EtaleDualityAndPerverseSheavesPartII Layer 2;
  ClassicalAdicEtaleCohomology §2.4; LogCalabiYauPairs §3.2 (at its open head). All exist with the
  content cited.
- Library declarations checked at the pins: 41 names (18 Mathlib, 23 Tau Ceti), each found with the
  namespace the README gives; `IsModification`, `IsGRing`, `regularLocus`, `IsSmoothAt`,
  `IsSeparablyGenerated` and `IsTranscendentalSeparable` read in full.
- Ownership: the Abhyankar inequality for local rings, Sally's theorem, quadratic transforms and
  their factorization, Perron transforms and the three blow-up facts were searched by object in
  IntegralClosureOfIdealsAndReductions and its Part II, SchemeAndStackFoundations, NashBlowups and
  the roadmaps the search tool indexes; no other roadmap states them. Ownership against open work was
  checked against the 38 open heads supplied and the index of open roadmap pull requests.
- The declared gap `principalization-by-blowups` has the same slug and the same `needs` sentence in
  the plan and under the supplier's contract in the README; supplier §7.7 read: it states a
  projective birational modification, not blow-ups centred over `V(J)`, so the gap asks for nothing
  already provided.
- Policy: the pull request changes only the package folder; no pull-request number, process
  narrative, machine path or extraction line number in the README or in a docstring.

## Not verifiable

- A56v (Lemma 12, Theorems 1 and 3), A65 (§4, Theorem 2), Z40 (Theorem 2), Z44r (Theorem U1) and E79
  are cited by locator only and recorded as uncertified; the claims they support in §§2.4, 4.1, 4.2,
  4.4 and 6.2 were checked for consistency with HS06, KK05 and T24, which quote them, not against
  the texts.
- The proofs inside C22 §4 (Lemma 4.4, Theorems 4.9, 4.10, 4.14) and dMN20 Theorem 2.1 were located
  but not followed step by step; §§4.1 and 5.3 restate their conclusions.
- The semantic search of the library was not available for the 17 declarations; the name and
  constant searches and my own greps of the pinned sources found no existing statement of any of
  them.
- No Lean was elaborated in this pass; the signature comparison rests on the elaborated types
  supplied with the brief.

## Source issues

- **Error** in KK09 at Theorem 1.6 (arXiv v1): the source says smooth uniformizability over the valuation ring of the base makes the residue field extension separable; it should be claimed only for the function field extension, the place of `𝔽_p(t)(x)` at `x^p − t` being a counterexample; affects a stated result.
- **Gap** in T24 at Definition 2.1.9 with the conventions of §1.3: the source says desingularizations are cofinal among all blow-ups, the centre equal to the whole scheme included; it should exclude that centre, whose blow-up is empty; affects nothing.
- **Misprint** in KK05 at Theorem 1.1, printed p. 835: the source says every element of the finite set is a monomial; it should say every nonzero element, zero not being a unit times a product; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "16b3f5195e46ac3d33e387b972abb41789666ecc", "job": "RT-LocalUniformization~2b", "model": "fable", "worker": "chris-x29"} -->
