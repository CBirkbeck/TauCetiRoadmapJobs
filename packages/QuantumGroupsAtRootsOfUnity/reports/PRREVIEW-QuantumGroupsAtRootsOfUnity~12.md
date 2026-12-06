# Review of QuantumGroupsAtRootsOfUnity (pull request #3300 at a18e1c1)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review (the Demazure-module input of Kempf vanishing in 7.1 had no owner) is repaired, and the material added since (the comparison at `q = 1` in 1.8, the mixed case of 9.3–9.4, the classical corollaries 10.4–10.7 and their five Lean statements) was checked against the suppliers, the sources and the pinned library without finding a false statement. There are two small corrections and one format note, none blocking, one question for the author about the source of ampleness in 7.1, and three points for the human reviewers (the two open revisions this roadmap needs, the existential form of the headline, and the texts that could not be read).

## Previous findings

- R01 (7.1: Kashiwara's Demazure theorem attributed to KacMoody, Part II, which excludes it): repaired. 7.1 now has the item "Demazure modules (Kashiwara 1993, as restated over `A` by Ryom-Hansen, §§3.2–3.6; part of this target)" with the four properties and the route through Ryom-Hansen's Lemmas 3.1–3.3, and an item "Ampleness (part of this target)". Contract (W) no longer mentions Demazure filtrations; the KacMoody, Part II contract reads "Used in 7.1, which proves from them the Demazure-module theorem behind Kempf vanishing", and Scope says "KacMoody, Part II does not treat Demazure crystals". The inputs it names (KacMoody, Part II 2.2, 3.2, 5.5 with the string property and the extremal vectors, 6.3–6.4) are on main as cited.
- C01 (6.1, `ℤ[v⁻¹]`-span): repaired ("the `(ℚ[[v⁻¹]] ∩ ℚ(v))`-span of `B`", as Lan, §2, condition (4)).
- C02 (7.1, Grothendieck vanishing cited beyond Proposition 2.7): repaired ("For `N = k_μ` … Proposition 2.7; the general case follows by induction on `dim N`, since a nonzero vector of minimal weight spans a submodule `k_μ`"; the `Fᵢ^(n)` lower weights, so the step is correct).
- C03 (`GL_N` at `q = 1` not named in Scope): repaired; Scope cites IntegralWeylModulesOfGeneralLinearGroups §0.2 and §2.1 (d), both on main.

## C01 — The paragraph of "How to read the build" on `Suggested.lean` describes the file as it was before the classical corollaries and the linkage relation were added

A reader who uses that paragraph (lines 114–121) as the index of the Lean file will not learn that 7.2 and 10.4–10.5 have Lean forms. It lists the Layer 0 data, the Kac–Walton numbers, the facts of 0.3–0.4, 9.1, 10.1 and the existential headline of 9.3–9.5. The file at this head also defines the strong linkage relation of 7.2 and states that it stays in one `W_ℓ`-dot orbit, and states five corollaries of 10.4–10.5 (faithfulness and the commutant on the spin model, the Jones–Wenzl projection as symmetrizer, Clebsch–Gordan and the simple objects of `Rep(SL₂)`); 10.4 and 10.5 themselves name them. Add one clause for each to the paragraph.

## C02 — The pull request description does not say that 7.1 now owns the Demazure-module theorem and ampleness, and its fusion sentence omits the mixed case

The description's account of Layer 7 is "induction from the quantum Borel subalgebra with Kempf vanishing at every `q` (Ryom-Hansen)", and its list of "points a reviewer should know" takes the crystal inputs only for Layer 5. At this head 7.1 also states, as targets of this roadmap, Kashiwara's Demazure-module theorem over `ℤ[v, v⁻¹]` (from KacMoody, Part II 2.2, 3.2, 5.5, 6.3–6.4) and the ampleness of `H^•_q`, with Kashiwara 1993 and Kaneda 2000 cited through Ryom-Hansen and not read. Say so in that list. Separately, the sentence "In characteristic zero above Sawin's bound …, and at `q = ±1` in characteristic `p` …, `C(G, q, s)` is a fusion category exactly when `G` is semisimple" leaves out the mixed case, which the README's overview and 9.4 now include; add "and for `q² ≠ 1` in characteristic `p`".

## N01 — In the `B₂` Check of 0.3, "with `ω₁` long" should read "with `α₁` long"

A fundamental weight is not long or short, and the inequality depends on the reading: with `α₁` long, `θ_s^∨ = 2h₁ + h₂` and the alcove at `ℓ = 7` is `2a + b ≤ 3` (six weights, as stated); with `α₁` short it would be `a + 2b ≤ 3`.

## Questions for the author

- 7.1, ampleness: for which `q` does Kaneda 2000 (or Kaneda's paper over `ℤ[q, q⁻¹]`) prove `H^i_q(μ) = 0` for `μ` far inside the chamber, and does that proof avoid Kempf vanishing? The item is "part of this target" and cites Andersen–Wen (odd order, prime to `3` in `G₂`), Andersen–Paradowski (incorrect in its generality, by Ryom-Hansen §1.6) and Kaneda, but gives no route for even order. Ryom-Hansen §1.6 says only that Kaneda filled the gap; Kaneda's papers are behind a paywall and I could not read them. If no cited text covers every order, a route should be named (at `q = ±1` it is Serre vanishing through 1.8).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 0.3 alcove, `0 ∈ C_ℓ` (`zero_mem_alcove_iff_sawinBound`) | `m ∣ ℓ`; `m ∤ ℓ`; `B₂`, `ℓ = 7`; `F₄`, `ℓ = 26` | `h^∨ − 1 < ℓ/m ⟺ ℓ ≥ mh^∨`; `h − 1 < ℓ`; `2a + b + 3 < 7`, 6 weights; `k = 26/2 − 9 = 4` | holds; N01 |
| 0.4 quantum Weyl dimension (sample) | `SL₃`, `ℓ = 2`, `λ = (4, −2)`; `B₂`, `ℓ = 6`, translation by `3(e₁+e₂)` | `[5][−1][4]/[2]` at `i`: `1·(−1)·(−2) = 2 ≠ d_0 = 1`; signs `(+1)(−1)(−1) = +1 = ε` | holds; Sawin, Lemma 9 read |
| 1.1 `Rep_q(G)` (sample) | `q = 1`; torus `X = ℤ` | `K_y` acts by `1^⟨μ,y⟩ = 1`; QuantumEnvelopingAlgebras 3.3 Check: `ℤ[binom(H, n)]`, 7.1 weight laws as cited | holds; Lusztig not read |
| 1.3 Weyl modules (sample) | `SL₂`, `Δ(ℓ)` | `EFv = [ℓ]v = 0`: `Fv` primitive of weight `ℓ − 2`, a nonzero map `Δ(ℓ−2) → Δ(ℓ)`; `Δ(ℓ)_ℓ` one-dimensional, `End = k` | holds; APW, Jantzen not read |
| 1.5 highest-weight structure (sample) | Sawin Lemmas 5, 6; ASTT 2.3, 2.4, Assumption 2.1 | splitting needs "no weight above `λ`"; Donkin (a)⟺(c) stated under odd order, as the README says | holds |
| 1.8 comparison at `q = 1` | `SL₂` on `V ⊗ V`; `PGL₂`; `𝔾_m`, characteristic 2 | `Δ(E^(2)) ↦ E ⊗ E`, `v₁ ⊗ v₁ ↦ v₀ ⊗ v₀`; ReductiveGroups §10A.2 Checks state the same three | holds |
| 2.1 quasi-R-matrix (sample) | rank one; `q = ±1` | `Θ_α = (q − q⁻¹)F ⊗ E`; factor `(q−q⁻¹)ⁿ[n]!` is `0` at `q = ±1`; Bao–Wang §1 cites 24.1.6 | holds; Jantzen 1996 not read |
| 2.3 twist (sample) | `SL₂`, `Δ(ω)`; `GL₂` determinant | `(ω, ω + 2ρ) = 1/2 + 1`, `θ = s³`; `(ε₁+ε₂, ε₁+ε₂) = 2`, `θ = q²`; Rowell §3: `θ_λ = q^⟨λ,λ+2ρ⟩` | holds |
| 3.3 tensor multiplicities (sample) | `GL₂`, `(1,0) ⊗ (1,0)` | `(2,0) ⊕ (1,1)`, `(2,0) − (1,1) = α ∈ ℤΦ`; central parts `1 + 1 = 2` on both | holds |
| 4.1 reduction (sample) | `λ ≠ 0`, `⟨λ, hᵢ⟩ > 0` | `λ − ωᵢ` dominant and `<_ℚ λ`; ASTT notes, Claim 3.10.2 read | holds |
| 4.2 dimension count (sample) | `SL₂`, `λ = 0`, `V = Δ(1)` and `V = Δ(2)` | `−1 + ρ = 0` on a wall, `2 = 2`; `−2 + ρ = −1` neither, hypothesis fails as it must | holds |
| 4.3 type `A` (sample) | minuscule `ν`; `PGL₂`, `λ = nα` | `⟨λ + ν, hⱼ⟩ ≥ −1`; `nα ± α`, `nα` dominant for `n ≥ 1` | holds |
| 6.1 based modules (sample) | Lan §2, (1)–(4) | span over `ℚ[[v⁻¹]] ∩ ℚ(v)` on both sides; morphisms `f(B) ⊆ B' ∪ {0}` | holds |
| 7.1 induction and vanishing (sample) | `SL₂`, `λ = nω`; `q = 1`, characteristic `p`; Ryom-Hansen (3.5.1)–(3.5.4), 4.4, 5.5 | `E^(k)F^(n)v = F^(n−k)v`; `(F^(n))^p` has multinomial factor divisible by `p`; source states the four properties | holds; question on ampleness |
| 7.2 strong linkage | `SL₂`, `Δ(ℓ)` | `[ℓ choose k] = 0` makes the span of `F^(j)v`, `1 ≤ j ≤ ℓ−1`, a submodule; `s_(α,1)·ℓ = ℓ − 2`; quotient dimension 2 | holds |
| 8.1 classification (sample) | `SL₂`, `ℓ = 2`, `T(2) = V ⊗ V` | `(η∘ω)² = −2η∘ω = 0` in characteristic 2: `End` local of dimension 2; Sawin, Proposition 4 read | holds |
| 8.2 closure (sample) | `T(1) ⊗ T(1)` at `ℓ = 2` | `Δ(2)` then `Δ(0)`, ranks `3 + 1 = 4`; SheafTheoreticSmithTheory §§3.3–3.4, LanglandsParameterStacks §4.1 on main | holds; Jantzen not read |
| 9.3 alcove description (sample), mixed case | `[m]_(q_β)`, `0 < m < ℓ_β`; Andersen 2018 Remark 1, 3.3, §6, 6.1 | zero iff `q_β^(2m) = 1` iff `ℓ_β ∣ m`; source: arbitrary field, proof by reference to 3.3 | holds |
| 9.5 Kac–Walton | two forms of the sum | `Σ_(w∈W_ℓ) ε(w) Σ_(u∈W) ε(u) dim Δ(λ)_(uw·ν−μ)` regroups to `Σ_(W_ℓ) ε(w) dim Δ(λ)_(w·ν−μ)`; AS Corollary 2.2 | holds |
| `kacWalton_rankOne` | `ℓ = 3`, `a = b = 1`, `c = 0, 1` | `c = 0`: `w = 1`, `γ = 0` gives weight `−1`, value `1`; `c = 1`: weights `0`, `−4`, value `0`; right side `1`, `0` | holds |
| `exists_fusionCategory_alcove` | `level q = 0`, `1`; characteristic `p`, `q² ≠ 1` | bound false at `0` and `1` (vacuous); mixed case gives the first two clauses only, Kac–Walton under `CharZero` | holds |
| 10.2 Temperley–Lieb | cup, cap, `E`, `F` | loop `−q⁻¹ − q`; zigzag on `v₀`: `−q·(−q⁻¹) = 1`; `E·cup = q − q = 0`, `F·cup = q − q = 0` | holds |
| 10.4, `injective_spinRep_one`, `range_spinRep_one_eq_centralizer` | pinned `spinCup`, `spinCap` at `q = 1`; `n = m = 2`; `n = 0`, `m = 4` | generator `[[−1, 1], [1, −1]] = σ − 1 = η∘ω`; `dim End = 2 = catalan 2`; Plücker relation, `dim = 2` | holds |
| 10.5, `spinRep_one_jonesWenzl`, Clebsch–Gordan | `n = 0`, `n = 2`; `a = b = 2` | `1 = 1`; `f₂ = 1 + e/2 ↦ (1 + σ)/2`; `3·3 = 1 + 3 + 5`, `a + b − 2c ≥ 0` for `c ≤ min` | holds |
| 10.6, 10.7 | `A = i`; `PGL₂` in characteristic 2 | `(i − ie)² = −1 + 2e − 2e = −1`, not symmetric; image of `O(PGL₂)` is the even-degree part, `V ⊗ V` coefficients lie in it | holds |
| `semisimplification` (9.1) | `GL₂`: infinitely many simples | pinned `IsFiniteSemisimpleCategory` bounds no number of classes | holds |

- Source locators checked against the text this round: 50 in 14 sources (Sawin 8, Ryom-Hansen 10, Andersen 2018 4, Hodge–Karuppuchamy–Scott 4, Andersen–Stroppel–Tubbenhauer 5, Lan 2, Andersen–Stroppel 3, Etingof–Ostrik 3, Rowell 2, Bao–Wang 3, Ostrik 1, Kuperberg 2, Andersen 2017 2, McGerty 1); none wrong.
- Library declarations opened at the pin: `TauCeti.TemperleyLieb.spinRep`, `spinCup`, `spinCap`, `spinGenerator` (`TauCeti/Algebra/TemperleyLieb/MarkovTrace.lean`), `jonesWenzl`, `existsUnique_jonesWenzl` (`JonesWenzl.lean`), `qInt_neg_two_left`, `binaryForms`, `isAtom_binaryForms_of_charZero`, `isAtom_binaryForms_iff_of_charP`, `SpecialLinear.conjugationMap`, `injective_conjugationMap`, `FGComoduleCat.corestrict`, `FGComoduleCat.instSymmetricCategory`, `GeneralLinear.eq_of_forall_generalLinearToPoint_apply_eq`, `quantumOrder`, Mathlib `Polynomial.Chebyshev.S`. No pinned declaration states a statement of `Suggested.lean`; no linear Temperley–Lieb category and no `U_A` at the pins, as the module docstring says.
- Cross-roadmap citations resolved: QuantumEnvelopingAlgebras 3.3, 4.2, 5.3, 7.1; KacMoody, Part II 2.2, 3.2, 5.5, 6.3, 6.4 and its Scope; ReductiveGroups §10A.2 (items 1–3 and Checks) and §10B at #3917, §§9B, 9C on main; TemperleyLieb §§8.1–8.6 at #3796, 3.2, 3.4, 3.5, 4.2, 7.4, 7.5 on main; SchubertGeometry S3.2, S5.5, S5.6; LanglandsParameterStacks §4.1; SheafTheoreticSmithTheory §§3.3–3.4; ArtinAlgebras §0.2; ReflectionInvariantTheory 4.4; SchurWeyl §9.3; IntegralWeylModulesOfGeneralLinearGroups §0.2, §2.1 (d); QuantumGroups 8.5.
- Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 19 `sorry` warnings and nothing else; no `set_option`, no sorried data. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `decide`) on a scratch copy: none of the 19 closes. Elaborated types compared with the README: every theorem keeps its section binders (the rank-one theorem keeps `Fintype.card ι = 2` and `i ∈ b.support`); definitions drop only instance binders their bodies do not use; nothing to change.
- Downstream use: `exists_fusionCategory_alcove` (9.3–9.5 with 2.3; consumed by TensorProductAlgebrasAndKnotHomology and the planned modular-data roadmap), 8 clauses: field → Mathlib; Sawin's bound → Conventions, `SawinBound`; `s^L = q` → `formDenominator`; the category → 9.2 (8.2, 1.1; QuantumEnvelopingAlgebras 3.2); simple classes `≃ C_ℓ ∩ X` → 9.3–9.4, `alcoveIn`; `quantumDim = d_λ(q)` → 0.4, 2.3; twist → 2.3, `TauCeti.balancedOfBraidedPivotal`; fusion coefficients (characteristic 0) → 9.5, 3.3, `kacWalton`.
- Downstream use: `Karoubi (Mat_ TL(k, −[2]_q)) ≌ Tilt_q(SL₂)` (10.2; TemperleyLieb's Scope and SpidersAndWebs §2.4 cite it), 5 clauses: `TL(k, δ)` → TemperleyLieb Layer 3; `Karoubi`, `Mat_` → Mathlib; `Tilt_q(SL₂)` → Layer 8, 1.1, needing `U_k`; functor on cup and cap → 10.2; full, faithful, essentially surjective → 10.2 route, 8.1, 4.2. Not statable at the pins, as the docstring says.
- Downstream use: `TLKar k (−2) ≌ Rep(SL₂)` in characteristic 0 (10.4–10.5; TemperleyLieb Layer 8 at #3796 hands it here), 5 clauses: `TLKar` → Mathlib and TemperleyLieb Layer 3 (no linear category at the pins); `Rep(SL₂)` → `TauCeti.FGComoduleCat`; `Γ` and its extension → TemperleyLieb §§8.4, 8.1; fully faithful → 10.2, 1.8; essential surjectivity → 8.4, 3.2. Its algebra-level forms are stated in Lean on the spin model.
- Automatic checks: all passed.

Overlap check: read TemperleyLieb (main and #3796), SpidersAndWebs (#4036), KacMoodyPartII, QuantumEnvelopingAlgebras, ReductiveGroups (main and #3917); searched NonsymmetricTannakaReconstruction (#3786), PresentationsOfMonoidalCategories (#3307), TensorProductAlgebrasAndKnotHomology (#4041), TwoKacMoodyAlgebras (#4043), TannakianCategories (#3922) by object. Shared: the comparisons of the Temperley–Lieb envelopes with `Tilt_q(SL₂)`, `Rep(SL₂)`, `Rep(GL₂)`, `Rep(PGL₂)` and the Rumer–Teller–Weyl basis, owner here (TemperleyLieb at #3796 states that its Layer 8 proves none of them and supplies only the functors); type-1 modules at `q = 1` as `G`-modules, owner here from ReductiveGroups §10A.2, which says so; the integration equivalence, owner ReductiveGroups; `ψ`, `𝐁`, generic complete reducibility, owner KacMoodyPartII; based modules and the quasi-R-matrix, owner here (#4041, #4043 and KacMoodyPartII cite this roadmap); the classical statements for the algebraic group, owners SchubertGeometry, LanglandsParameterStacks, SheafTheoreticSmithTheory, IntegralWeylModulesOfGeneralLinearGroups (cited); `Ver_p` in TannakianCategories is defined there from `ℤ/p` and not built from tilting modules.

Source independence: 24 passages compared with 8 sources (Sawin Lemmas 5, 6, 9, Theorem 2, Proposition 3; Andersen 2018 Theorem 3.3 and §6.1; Ryom-Hansen §§1.6, 3.5, 4.4; Lan §2; Andersen–Stroppel Theorem 2.1; Ostrik §4.3.2; Etingof–Ostrik §6; ASTT 2.3–2.4; and the wording of 7.1, 9.2, 9.3, 6.1 and two docstrings), none shared beyond formulas, hypothesis lists and one attributed nine-word quotation in 9.3; largest share Sawin 2006, 30 of about 120 citations; contents compared with Sawin 2006: independent (its §2 is spread over Layer 0, its §3 over 1.5, Layer 4 and Layer 8, its §4 over 0.4, 7.3 and 9.3; Layers 2, 5, 6, 7 and 10 and 1.6–1.8 have no counterpart). Lusztig 1993, Jantzen 1987 and Andersen 2003 could not be read.

Research link: The headline targets are the fusion categories of Andersen (1992) and Andersen–Paradowski (1995) with Sawin's quantum Racah formula (2006), Andersen's strong linkage principle (2003), Ryom-Hansen's quantum Kempf vanishing (2003), and at `q = 1` the Verlinde categories of Georgiev–Mathieu (1994) used by Ostrik (2020) and Etingof–Ostrik. Rests on the README's references and the texts read.

## Not verifiable

- Lusztig 1993 (no legal open copy): the locators of 1.1, 1.2, 2.1, 5.1–5.3, 5.5, 6.1–6.3; the Chapter 27 statements were checked against Bao–Wang and Lan.
- Andersen 2003 and Kaneda 2000 (publisher pages paywalled): Theorems 2.1, 3.1, 3.9, 3.13, 4.3, Corollaries 4.4, 4.6, checked against Hodge–Karuppuchamy–Scott, Theorem 3 and Proposition 2.7; Kaneda's ampleness not checked at all (the question above).
- Jantzen 1987 (first edition): the Conventions at `q² = 1`, 1.3, 1.5, 7.2, 7.3, 8.2.
- Jantzen 1996, Chapter 8; Kashiwara 1993 (its statements taken from Ryom-Hansen §§3.2–3.5); Andersen–Polo–Wen 1991, Andersen–Wen 1992, Andersen 1992, Andersen–Paradowski 1995, Kaneda 1998, Paradowski 1994, Ringel 1991, Barrett–Westbury 1999, Georgiev–Mathieu 1992 and 1994, Lusztig 1990 and 1991, Saito 1994, Rumer–Teller–Weyl 1932: not read.
- Andersen 2018, §6.1, for even `ord(q)`: its alcove (`λ₁ ≤ ℓ' − n − 1` in type `C_n`) differs from the `C_ℓ` of 0.3; I could not settle its normalization of `q` on long roots, and the README claims agreement only for odd order.

## Source issues

- none

## For the human reviewers

- This README's 1.8, 7.3, 10.3 need ReductiveGroups §10A.2 and its 10.4–10.7 need TemperleyLieb §§8.1–8.6; only the open revisions #3917 and #3796 define them. The description lists both as merging first, while its generated merge-order paragraph says none must.
- `exists_fusionCategory_alcove` states 9.3–9.5 as the existence of a category, because `C(G, q, s)` cannot be built at the pins (`TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/Suggested.lean`, lines 311–337); whether an existential headline is wanted is a policy choice.
- Not tested: Lusztig 1993 (17 citations), Jantzen 1987 (9) and Andersen 2003 (8) could not be read; wording and arrangement were not compared with them. The source cited most, Sawin 2006, was read.
