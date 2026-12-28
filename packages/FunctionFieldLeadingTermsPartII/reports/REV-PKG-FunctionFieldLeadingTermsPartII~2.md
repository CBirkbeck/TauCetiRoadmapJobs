<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48502#issuecomment-8152280902 -->
Review (claude) of a6e2542

Verdict: accepted

**Source independence:** 19 passages compared with 3 sources (16 with OAI26lib, among them all 15 sampled targets; 3 with MilneADT; the page locators of OAI26TCD were also read), none shared: the main source is Lean code and the README is prose, so only identifiers and formulas coincide. Largest share OAI26lib, 21 of the 23 places that give a source locator. Contents compared with OAI26lib's folder structure (Heights, SelmerComplexes, LaurentSeries, SelmerFiltrations, EtaleCohomology, Assembly): independent. Layers 1 to 3 each draw on several folders (Layer 1 on Heights, SelmerComplexes, LaurentSeries and EtaleCohomology; Layer 2 on Heights and SelmerComplexes), and only Layer 4 coincides with one folder. The order of Layers 1, 2, 3 is forced by 2.8 needing 1.3 and 1.5, and 3.12 needing 2.8 and 2.24.

**Research link:** the two packages and the height calibration are the arithmetic inputs of the function-field Birch and Swinnerton-Dyer argument of OpenAI (2026), OAI26TCD §13 with OAI26lib's assembly file; Milne (2006), *Arithmetic Duality Theorems* III.9, is the published background of the Néron localization addition. Rests on the sources read and on the README's opening.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib, which carries all four headline targets (declarations `Arithmetic`, `HeightCalibration`, `Depth.Package`, `units_sound`, read at commit 25d68c0). Field: arithmetic geometry. The one book cited, Milne (BookSurge, 2006), carries no headline. No cited author matches the pull request's author.

**Summary.** The package is accepted. The one finding of the earlier round (two supplier sections that could not be found) is settled: both sections exist, as additions written by two packages earlier in the merge order, and I read each and checked that it states what 2.24 and 4.14 use. All seven supplier texts the earlier round could not open were read this round, the Lean file elaborates with `sorry` as its only warning, and the two mechanical checks report nothing. There are two small corrections and one format note, none blocking.

Source independence: 19 passages compared with 3 sources (16 with OAI26lib, among them all 15 sampled targets; 3 with MilneADT; the page locators of OAI26TCD were also read), none shared: the main source is Lean code and the README is prose, so only identifiers and formulas coincide. Largest share OAI26lib, 21 of the 23 places that give a source locator. Contents compared with OAI26lib's folder structure (Heights, SelmerComplexes, LaurentSeries, SelmerFiltrations, EtaleCohomology, Assembly): independent. Layers 1 to 3 each draw on several folders (Layer 1 on Heights, SelmerComplexes, LaurentSeries and EtaleCohomology; Layer 2 on Heights and SelmerComplexes), and only Layer 4 coincides with one folder. The order of Layers 1, 2, 3 is forced by 2.8 needing 1.3 and 1.5, and 3.12 needing 2.8 and 2.24.

Research link: the two packages and the height calibration are the arithmetic inputs of the function-field Birch and Swinnerton-Dyer argument of OpenAI (2026), OAI26TCD §13 with OAI26lib's assembly file; Milne (2006), *Arithmetic Duality Theorems* III.9, is the published background of the Néron localization addition. Rests on the sources read and on the README's opening.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib, which carries all four headline targets (declarations `Arithmetic`, `HeightCalibration`, `Depth.Package`, `units_sound`, read at commit 25d68c0). Field: arithmetic geometry. The one book cited, Milne (BookSurge, 2006), carries no headline. No cited author matches the pull request's author.

## Earlier finding

**F01 (the height and depth routes cite supplier sections missing from the reviewed heads): repaired.** The earlier round asked either for the sections or, "if this is an omitted-head problem", for the existing additions to be made available and their clauses verified. It is the second case. Both were read this round:

- HeightsRationalPointsAndObstructions §1.20, *The Néron–Tate pairing over a global function field by Néron models*, is an addition of the package NeronModelsAndHeightsPartII (its `additions.json` gives Layer 1, id 1.20; board head b8c6103; Layer 1 on main ends at §1.19, so 1.20 is the next id). Its clause (a) states that `P` extends to a class on `N⁰ ×_X M⁰`, unique once rigidified along the zero section, and its clause (e) that the row `P_y` extends to exactly one rigidified class on `N⁰` with `⟨x, y⟩ = λ(s_x^*𝒫_y)`. That is what 2.24 uses.
- NeronModelsAndSemistableAbelianVarieties §2.11, *The congruence filtration of a smooth group scheme*, is an addition of the package CrystalsAndSyntomicWindowsPartVII (Layer 2, id 2.11; board head 04bfb83). Its clauses (i) and (iii) give the surjectivity of reduction and `G_j/G_(j+i) ≅ Lie(G) ⊗ (w^j)/(w^(j+i))` for `1 ≤ i ≤ j`. 4.14 uses them through CrystalsAndSyntomicWindowsPartVII §2.2, clauses (c) and (f), which I also read.

NeronModelsAndHeightsPartII is line 555 and CrystalsAndSyntomicWindowsPartVII line 562 of the merge order, this roadmap line 566: both supply downwards.

The repair also changed the route of 2.24, which now reads: "the excision clause of SchemeAndStackFoundations §3.4, applied to the fibres over `0` and `∞`, extends `r_y` to a line `r̃` on `N⁰`; … so `r̃ ⊗ π^*ℓ⁻¹` … is rigidified, restricts to `r_y` over `𝕋_p` and has generic fibre the row of `P_η`, and it is `𝒫_y` by that uniqueness." I checked the added step (rows 2.24 of the table below): SchemeAndStackFoundations §3.4 on main states the surjectivity of `Pic(X) → Pic(U)` for `X` integral, locally Noetherian and locally factorial and `U` the complement of an integral closed subscheme of codimension one, and the two Tau Ceti declarations exist at the pin. The repaired pattern (a section of a roadmap on main that another package adds) occurs seven more times in the README; each is cited by its title and each addition was found (table of citations below).

**C01 of the earlier round (two additions take §6.16 of the Néron roadmap):** stands, restated as C01 below.

## C01 — Two additions take the id §6.16 of NeronModelsAndSemistableAbelianVarieties; the second to merge renumbers its addition and its citations.

The unit of this package (connected Néron localization over an open of a curve over a finite field) and the unit DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds (the localization description over a Dedekind scheme of finite type over `ℤ`; content pull request 8864 at f01f9a3) both carry §6.16, the next free id of Layer 6 on main, which ends at §6.15. They are different statements: the second treats `H¹(B, η_*A)` for the full model and is cited by title on the route of the first. Since this package's unit needs the other one, the other merges first and this unit takes the next id, with the eight places of the README that write §6.16 (Conventions, 3.10, Layer 3 Dependencies, Provenance, Scope, the contracts, References). Until then a reader of 3.10 who opens §6.16 at that pull request's head finds the other statement; the README's citations by title beside the id keep this unambiguous.

## C02 — In 2.24 the sentence "By uniqueness the partial composition law of `B` at `y` extends to an isomorphism … on `N⁰ ×_(ℙ¹) N⁰`" does not say which uniqueness, and neither cited clause is stated on `N⁰ × N⁰`.

An implementer who looks for this in HeightsRationalPointsAndObstructions §1.20 finds uniqueness on `N⁰ ×_X M⁰` (clause (a)) and on `N⁰` (clause (e)) only. The step is true, and I checked that it follows from what 2.24 cites. `N × N` is the Néron model of `A_η × A_η` by the mapping property (NeronModelsAndHeights §2.2, clause (a)), with identity component `N⁰ × N⁰`; `m^*𝒫_y` and `pr₁^*𝒫_y ⊗ pr₂^*𝒫_y` are two rigidified extensions of the row of the Poincaré class of `A_η × A_η` at `(y, y)`, so clause (e) for `A_η × A_η` identifies them. The isomorphism is then unique up to a unit of `N⁰ × N⁰`, which is a constant of `𝔽_p` (the generic fibre is proper and geometrically integral, and a unit of `ℙ¹` is constant), and is fixed by its value at the origin. Its restriction to `A ×_(𝕋_p) A` differs from the law of `B` by a unit `cT^i` of `G_p` equal to `1` at the origin, hence by nothing, since both are normalised there (AbelianDualityAndLifting §3.6, clause (a)). This last point matters: a discrepancy `T^i` would add `±i` in (add). One sentence saying this (clause (e) applied to `A_η × A_η`, and the normalisation at the origin) would close the outline; the status T2 already says the route is an outline.

## N01 — In 4.14 the letter `v` is a rational number ("For `v ∈ ℚ` … `Cost(v, H, K)`", and "`v = p/p = 1`" in its Check), while `v` is an end everywhere else in Layer 4, including 4.17(b), which applies 4.14 at the end `v`. Another letter for the cost would avoid the clash.

## Verified sound

**What was read.** The whole README (Conventions, 24 numbered sections, Provenance, Scope, contracts, References), `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and the addition, the earlier review and the repair report, and the filed text of board issue 45411. No maintainer note was left for this roadmap. No second copy of this roadmap exists on main. No file of the package was changed by this review.

**Principles.** No route-specific shortcut (families are arbitrary families over the torus window, bad reduction at the ends included; the addition is for an arbitrary dense open and an arbitrary abelian variety), no re-planned roadmap, no upward or cyclic supply, no copied passage, no algorithm, no sorry'd data, no `set_option`, no machine path, no pull-request number or date in the roadmap text beyond the edition date of the preprint in References.

**Sources: the seeded sample.** OAI26lib was read at commit 25d68c0, file by file through the sources service (paths relative to `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`). No locator is flagged as unverified in the manifest.

| target | declaration opened | agreement |
|---|---|---|
| 1.1 | Heights/NearZero.lean, `NearZero` | for every end and `x ∈ D.geo v`: a `k[[u]]`-point `b` of the line restricting to `tipg_v` through the window, `z` over `b` restricting to the image of `x`, with constant-coefficient reduction `0`. As the README. |
| 1.2 | SelmerComplexes/Sequence.lean, `globalClass`, `globalClass_res`, `globalClass_natural`, `endClass_natural`, `diffMap`, `q`, `inc_inj`, `inc_exact`, `q_res`, `low` | all ten names exist; `low : Low D.diffMap D.loc`. |
| 1.4 | LaurentSeries/Tensor.lean, `pushout_G`, `finite_coeff_L`, `pushout_L`; SelmerComplexes/Compact.lean, `compact_good [HS]`; EtaleCohomology/HS.lean, `IsFrob`, `Data`, `HS` | goodness of the compact frame takes the class `HS`, as 1.4(b) says ("given (HS)"). |
| 1.5 | SelmerComplexes/Periodic.lean, `coinv`; UnitLang.lean, `artin`, `solve`, `unit_lang`; UnitSound.lean, `units_sound` | `coinv`: `i` injective, returning elements are the image, `y ↦ y − φ^[d] y` onto for `d > 0`, conclusion bijectivity of `n` on `X/(1 − f)X` for `n > 0`. `artin`: `1 < q`, `a ≠ 0`, a nonzero root of `x^q = xa + b`. `unit_lang`: `z ≠ 0`, order `0`, `z = φ^[n] z · x`. |
| 2.7 | Heights/CalibrationSpec.lean, `Calibration`, `HeightCalibration`; CalibrationProof.lean, `locVal`, `toric`, `adds`, `frob`, `height`, `calibrate`, `heightCalibration` | the four laws with the same side conditions ((add) and (frob) only over `C.geo v`; (height) for `C.loc (E.p e) = 0`); `exists_calibration` takes `IsHeight`, `NearZero`, `B.pic = f.P`; `surjective` is for arbitrary `A`, `D`. The instance takes `[NeronIdentity] [RigidTheory]`, as 2.7(c) says. |
| 2.24 | no counterpart in the library (the README says so); its two supplier clauses are in the table of citations | — |
| 3.9 | SelmerComplexes/Package.lean, `Package`; Arithmetic.lean, `Arithmetic` | fields `good`, `negative`, `high` (`2 < i`), `tf`, `inc`, `loc`, `delta`, `out`, `inj`, three exactness fields, `surj`, `dual`, `splits`, `pairing` (one `z` for all `n`). `Arithmetic`: `IsHeight`, `Module.Finite ℤ f.Dη.ratPt`, `D.Sound`, `NearZero f D`, torsion-free `D.loc.ker`. |
| 3.11 | SelmerComplexes/Assembler.lean, `post`, `Low.tf`, `Low.assemble`, `Condition.assemble` | hypotheses `good`, `high` for `3 ≤ i`, `tf`, bijections `a`, `e`, `sha`, `Splits d`, and the form with `-(d x y) = Circ.frac n z`: the minus sign is the library's. |
| 3.12 | SelmerComplexes/Proof.lean, the instance of `Arithmetic` | takes exactly `[HeightCalibration] [ShaOpen] [HS] [AGp.RigidTheory] [Flat.Theory]`; its proof follows steps (1) to (5) of the README's route in order. |
| 4.13 | SelmerFiltrations/Package.lean, `Good`, `Package` | `card` with exponent `(2*j - 1) * d` in `ℕ`; `geo_bij` for `n.Coprime p`; `eventual` takes `Module.Finite ℤ f.Aη.ratPt`, `kills` does not; `ℓ ^ m.sqrt`. |
| 4.15 | SelmerFiltrations/MVCut.lean, `Cut`, `Cut.count`, `diff`, `cut_cart`, `mv_cut` | `Cut` has the five clauses of 4.15(a); `mv_cut` has `I ≤ U`, `I ≤ V`, `⊤ ≤ U ⊔ V`, `U ⊓ V ≤ I`, three affine opens, a finite field. |
| 4.18 | SelmerFiltrations/Sound.lean, `deep_sound`, `deep_geo_bij` | `∀ v, 3 * slack < j`; `n.Coprime p`. |
| 4.19 | SelmerFiltrations/Global.lean, `deep_near`, `eventual_sep`, `eventual_deep_loc`, `deep_torsFree` | (b) takes finite generation of `f.Aη.ratPt`; the separation is read at the end `false`, the end `0`. |
| 4.21 | SelmerFiltrations/SelmerFiltrations.lean, `room`, `kill`, `killed_end`, the instance `[Neron] : Package` | `room`: `3*c < C*m^2 ∧ ∃ r, r + N ≤ m.sqrt ∧ C*m^2 + c ≤ 2^r`. |
| 4.25 | no counterpart in the library (the README says so); CrystalsAndSyntomicWindowsPartVII §3.9 read | — |

MilneADT, for the addition: III, Proposition 9.2 (MilneADT line 10583, printed p. 295, the proof running onto p. 296) is the five-term sequence for the connected model over the whole curve; II, Lemma 5.5 and (5.5.1) (lines 7365 to 7379, pp. 201–202); I, Proposition 3.8 (line 1767, p. 46). OAI26TCD: Definition 13.3 on p. 63, Definition 13.5 on p. 64, Definition 13.6 and Lemma 13.7 on p. 65, as the Provenance section gives them.

**Adversarial pass.** Values I computed this round. The earlier round's table carries computed values for the remaining sections, on which I rely where no row stands here.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, Frobenius | `p = 2`, `α³ = α + 1` | `α⁴ = α² + α`; `a(φ(α)) = α⁸ = α` since `α⁷ = 1` | `φ = a⁻¹` | none |
| Conventions, fibre sign | `0 → ℤ` in degree `0` | fibre is `ℤ` in degree `1`; `δ(1) = (0, −1) = −1` | as stated | none |
| 1.1 | zero condition; constant `P ≠ 0` on `E₀ × ℙ¹` | `z = 0` reduces to `0`; the only `z` over `P` is constant, reduction `P ≠ 0` | near zero is stronger than integral | none |
| 1.2 | unit condition on `𝔾_m` | `loc(cT^i) = (i, −i)`; kernel `𝔽_p^×`; cokernel `ℤ` by `a + b`; `Pic G_p = 0`; so `H¹ ≅ ℤ` | sequence exact with these values | none |
| 1.3, negative control | `A₁ = 0`, `A₂ = A₃ = 𝔾_m`, units against all points | `H⁰(D₂) = 𝔽_p^×`, `H⁰(D₃) = G_p^×`, `H¹(D₁) = 0`; `𝔽_p^× → G_p^×` not onto | exactness at the ends needed | none |
| 1.4 | `1 − a` against `1 − φ` | `−a(1 − φ) = −a + 1` | same kernel and image | none |
| 1.5(a) | `X = M = ℤ`, identities | `1 − φ^d = 0` not onto; `2` not onto on `ℤ` | Lang hypothesis needed | none |
| 1.5(b) | `p = 2`, `x = α ∈ 𝔽_4`; the Tau Ceti statement `A·σ(B) = B` with `A = x⁻¹` | `φ(α²) = α`, `φ(z)x = α² = z`; `σ(y) = yx`, `z = σ(y)`, `φ^n(z)x = yx = z` | direction right | none |
| 1.5(c), `unitCondition_sound` | coinvariants of `∪_m 𝔽_(p^m)[[u]]^×` under `φ`; `n = p` | at level `m` the norm identifies the coinvariants with `𝔽_p[[u]]^×` (Lang: the norm is onto, `Ĥ⁻¹ = 0`); the inclusion of level `m` in level `m′` becomes `x ↦ x^(m′/m)`; the colimit is `𝔽_p[[u]]^× ⊗ ℚ` | uniquely divisible, `p` included; with all of `(L_p^g)^×` the order gives a quotient `ℤ` | none |
| 2.7 | zero family, `e = cT^i`, `h = 0` | `ord ι_0 + ord ι_∞ = i − i = 0`; with `ι_∞ = ι_0`, `2i` | orientation fixed | none |
| 2.8 | `Y = ℤ²`, `t(a, b) = a + 2b`, `v = id`; then `v = 2`, `t = 2a + b` | strip `ℤ(−2, 1)` onto `ℤ`; second strip onto `2ℤ` only | `v` onto needed | none |
| 2.24, repaired step | zero family: `N⁰ = ℙ¹`, `r_y = O`, extension `r̃ = O(a[0] + b[∞])` | `ℓ = r̃`, so `r̃ ⊗ π^*ℓ⁻¹ = O`; `div(cT^i) = i[0] − i[∞]`, degree `0 = h`. Without the twist: `(i + a)[0] + (b − i)[∞]`, degree `a + b` | the twist is needed and present | none |
| 2.24, excision | fibres of `N⁰` over `0`, `∞` | smooth connected groups over `𝔽_p`, integral of codimension one; complement is `A` (connected fibres) | hypotheses of the excision clause hold | none |
| 2.24, (height) | `n·y` extending to `M⁰` | `IsHeight` at `(s_x, s_(ny))`: `h(x, ny) = deg s_x^*𝒫_(ny) = n·deg s_x^*𝒫_y`; divide by `n` in `ℚ` | `IsHeight` (NeronModelsAndHeightsPartII §3.3(b)) quantifies over all good `G`, `H`, `L`, so `N⁰`, `M⁰`, `𝒫` are allowed | none |
| 2.24, product rule | discrepancy `T^i` between the law of `B` and the extended isomorphism | would give `val(a + b′) = val(a) + val(b′) ± i`; excluded by the normalisation at the origin | true; the route does not say it | C02 |
| 3.9 | zero frame; `h(inc b, y) = 1/2` | all groups `0`, `Splits` of `0 → 0`; no integer `z` | boundary case consistent; integrality is asked | none |
| 3.11 | `z = 1`, `n = 3` | `frac_3(1) = 1/3`, `frac_3(−1) = 2/3` | the sign of `−d` is detected | none |
| 3.12 | `u = (T, 1)`; global `cT^i`; a trace against `ord_0 − ord_∞` | `1`; `i − i = 0`; `frac_4(2) = 1/2 ≠ 0` | sum of orders | none |
| 4.13, 4.17 | `E₀ : y² = x³ − x` over `𝔽_3` | `x³ − x = 0` for all three `x`, so `4` points; `vol_v = 4/3`; `χ(O) = 1`; `volume = 3·(4/3)² = 16/3`; index per end `(4/3)·3^j = 4·3^(j−1)`; product `16·3^(2j−2) = (16/3)·3^(2j−1)` | equal | none |
| 4.13, zero family | `d = 0` | `χ = 0`, `vol_v = 1`, exponent `0`, `#Q = 1` | consistent | none |
| 4.14 | `𝔾_a`, grid `e = u⁻¹` | `t` at depth `1` with vector `a` is `u²a`; matching at `u^(j−1)`: `x ∈ u^(j+1)a + u^(2j−2)O`; `j = 2`: `u²O` against `lattice(2) = u³O`; `j ≥ 3`: both `u^(j+1)O` | (d) holds for `3c < j`, fails at `j = 2` | none |
| 4.14(d), lattices | gap `c`, `j ≥ c` | `t ∈ lattice(j)` has `coord = u^j a`; the gap gives `t′` with `coord = u^c a`; `coord` injective, so `t = u^(j−c)t′` | `lattice(j) = u^(j−c)·lattice(c)` | none |
| 4.15 | `2 : ℤ → ℤ`; `O` on `ℙ¹_κ` | `1·2 = 2·1`; cut through the constant term, `#κ^χ = #κ`, `χ = 1`; with `P = 0` the map is not injective | as stated | none |
| 4.16 | `Lie N = O(a)` on `ℙ¹`, `b = T^m g_0`, `g_0 = T^(−a) g_∞` | `#Q_0(j) = p^(j+m)`, `#Q_∞(j) = p^(j−m+a)`, product `p^(2j+a) = p^(a+1)·p^(2j−1)`, and `χ(O(a)) = a + 1` | formula holds for a twisted Lie bundle and any basis on the torus | none |
| 4.18 | `𝔾_m`, `p = 3`: `n = 3` and `n = 2` | `(1 + u^l y)³ = 1 + u^(3l)y³`, in `level(3l) ⊂ level(2l)`; `(1 + u)² = 1 + 2u + u²`, `2` invertible | prime to `p` needed | none |
| 4.19 | constant family over `𝔽_3` | `A(𝕋_3) = E₀(𝔽_3)`, four points, a nonzero one is not trivial modulo `u` | `ker loc = 0` | none |
| 4.20, room | `C = 1`, `c = 0`, `N₁ = 1`: `K₀ = 4` | `4n⁴ ≤ 2^n` first at `n = 19` (`521284 ≤ 524288`; at `18`, `419904 > 262144`); `m = 400`, `s₀ = 20`, `r = 19`, `160000 ≤ 2^19` | the inequality `K₀(s₀ + 1)⁴ ≤ 2^(s₀+1)` is the one used | none |
| 4.20, (iii) | `ℓ = 2`, `p = 3`, `N₁ = 12`, `r = 5`; `ℓ = p = 2`, `N₁ = 3`, `r = 3` | `v_2(3⁵·12) = 2`; `v_2(24) = 3` | both cases | none |
| 4.21 | which clause of the class of Néron models is used | only the clause on points over discrete valuation rings; NeronModelsAndHeights §2.2 says its clauses (1), (3), (4) take no hypothesis | (b) holds | none |
| 4.25 | `𝔾_a` with `e = 1`, any `γ` with `3γ < j` | `cell_γ(j) = u^j a + u^(2(j−γ))O = u^jO` as `2(j − γ) ≥ j` | index independent of `γ` | none |
| addition §6.16, (a), (b) | route | `H¹(O^h_v, G) = 0`; `H¹(O^h_v, M) ↪ H¹(κ(v), Φ_v)`; a class of `H¹(U, M)` is trivial at every `κ(v)` iff its image in `⊕ H¹(κ(v), Φ_v)` vanishes iff it comes from `H¹(U, G)`; for `U = B` this is Milne's sequence | sound | none |
| addition §6.16, (d) | `E₀/𝔽_3`, `U = ℙ¹ ∖ {0, ∞}`, the torsor `z² = T` | Kummer class of `T` has valuation `1`; classes from `(E₀/H)(O_0)` are unramified; `Ш = 0` | the restriction to classes trivial outside `U` is needed | none |

**Lean.** `lake env lean` on `packages/FunctionFieldLeadingTermsPartII/Suggested.lean`, from the content checkout, prints one message: `Suggested.lean:78:8: warning: declaration uses 'sorry'`. The file has two definitions with real bodies and one theorem. The one-tactic probe on a copy of the file tried `simp`, `rfl`, `infer_instance`, `simp [geoUnits, geomFrob]`, `exact?` and `aesop` on `unitCondition_sound`: none closes it, so there is no padding. The elaborated types of `geomFrob`, `geoUnits` and `unitCondition_sound` each carry `(p : ℕ) [Fact (Nat.Prime p)]`; no binder is lost, and the theorem reads `∀ x ∈ geoUnits p, (geomFrob p x = x ↔ …)` as the README states it. Imports are five Mathlib modules.

**Headline theorems.** The opening names four: the arithmetic package (3.9(b), 3.12), heights as local orders (2.7(b), 2.24), the depth package (4.13(b), 4.21, 4.25) and the soundness of the unit condition (1.5(c)). The fourth is stated in Lean. The module docstring names the other three as not statable, each with its missing carriers (frames and Selmer conditions, biextensions, grids and deep conditions). I checked that reason against the suppliers as they are now: those carriers are stated by CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartVII, AbelianDualityAndLifting and FunctionFieldLeadingTerms, none of which is on main or in the pinned Tau Ceti, so the docstring is right.

**Names at the pins.** Mathlib (every name of the contracts elaborated with `#check`): `IsAlgClosed.exists_root`, `IsAlgClosed.exists_pow_nat_eq` (`0 < n`), `frobeniusEquiv`, `Function.periodicPts`, `HahnSeries.order`, `HahnSeries.map` (used by the file), `AddSubgroup.index`, `AddCommGroup.primaryComponent`, `CategoryTheory.ShortComplex.SnakeInput`, `CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact`, `Opens.mayerVietorisSquare`, `CategoryTheory.Sheaf.H`, `AlgebraicGeometry.Scheme.smallEtaleTopology`, `LaurentPolynomial`, `AddCircle`. Tau Ceti, opened in the files the README names: `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq` (RingTheory/PowerSeries/Matrix/Frobenius.lean; `f ≠ 0`, `IsUnit A`, conclusion `A * B.map (map (iterateFrobenius k p f)) = B`, with `[Fact p.Prime] [CharP k p] [IsAlgClosed k]`); `mayerVietorisSequence_exact` and `subsingleton_cohomology_of_two_le_of_isAffineOpen` (AlgebraicGeometry/Cohomology/MayerVietoris.lean); `subsingleton_cohomology_succ_of_isAffine` (Cohomology/Affine.lean); `eulerCharBelow` (Cohomology/EulerCharacteristic.lean; the alternating sum of `finrank` below degree `n`, with no finiteness built in, which is why 4.15(b) proves finiteness first); `TauCeti.AlgebraicGeometry.IsRegular.of_smooth` (AlgebraicGeometry/Scheme/Regular/Scheme.lean); `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid` (RingTheory/RegularLocalRing/UniqueFactorization.lean). The three backticked names the README gives as this roadmap's own (`geomFrob`, `geoUnits`, `unitCondition_sound`) are declared.

**Supplier order.** The dependency check printed:

```text
depcheck: 158 roadmaps, 1047 edges, 0 problem(s)
```

The section check printed:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Supplier citations, resolved now. "Main" is main at 8c4420f. "Board head" is the latest board commit of the package's README that I could read: FunctionFieldLeadingTerms 5469cc1; CrystalsAndSyntomicWindows 5b99b0e; CrystalsAndSyntomicWindowsPartVI bd81586; CrystalsAndSyntomicWindowsPartVII 04bfb83; AbelianDualityOnTori 0456e2b; NeronModelsAndHeightsPartII b8c6103. AbelianDualityOnToriPartII and AbelianDualityAndLifting were read at their board commits (37dc171, e1699f4) and the cited sections confirmed at the heads of their content pull requests 9800 and 9810. NeronModelsAndHeights and DivisorClassesOnSurfacesOverFiniteFieldsPartIII were read at the heads of content pull requests 9780 and 8864. All are earlier than this roadmap in the merge order (lines 550 to 565 against 566; RankGapsOnThickCrosses line 174).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.24 | HeightsRationalPointsAndObstructions Layer 1 (its section on the Néron–Tate pairing over a global function field by Néron models) | §1.20, addition of NeronModelsAndHeightsPartII | yes: (a), (e) | F01 |
| 2.24 | SchemeAndStackFoundations §3.4 | main | yes: excision, `Pic(X) → Pic(U)` onto for `X` locally factorial | added by the repair |
| 2.24 | NeronModelsAndHeights §§2.2 and 2.3 | pull request 9780 | yes: mapping property; `N⁰` good with unique extension, finite index and lifting, with no hypothesis (§2.3(c)) | |
| 2.24 | NeronModelsAndHeightsPartII (its section §3.3, clause (b)) | board head | yes: `IsHeight`, for all good `G`, `H` and rigidified `L` | |
| 2.24 | AbelianDualityAndLifting (its section §3.6, clause (d)) | board head | yes: row extensions and the lifting criterion | |
| 2.24 | AbelianDualityOnTori (its sections §1.5, clauses (b) and (c), and §3.9, clause (a)) | board head | yes: `K[T, T⁻¹]` principal, trivial Picard group; extensions at a point | |
| 2.24 | CrystalsAndSyntomicWindowsPartVII (its section §1.1, clause (g)) | board head | yes: base paths, the geometric path at an end | |
| 1.1, 2.6, 2.7, 3.9, 3.10, 4.16–4.18 | FunctionFieldLeadingTerms (its section §1.27) | board head | yes: (a) families over a window with projective dual pair, Néron models over the curve, cartesian arrows; (b) unique generic arrows and the generic triple; Checks: zero and constant families | |
| 1.2, 1.3, 1.4, 1.23, 3.11, 3.12 | FunctionFieldLeadingTerms (its sections §5.17, clause (b), and §5.18, clauses (b)–(d)) | board head | yes: fibre and product of good frames good; wide map; sound and compact good gives good; wide bijective on `Hⁱ`, `i ≥ 2` | |
| 1.1–1.5, 1.23, 2.8, 3.9, 4.13, 4.18 | CrystalsAndSyntomicWindowsPartVI (its sections §0.8, clauses (a) and (c), and §1.1, clauses (a)–(j)) | board head | yes: fibre `d(x, y) = (dx, fx − dy)`, `δ(y) = (0, −y)`; frames, cup, sign-free `∂(cup x) = cup(∂x)`; cospans; conditions and soundness; frame of a condition; end classes, `Q`, `loc`; low degrees with the boundary clause `−∂b = δz` and the cospan form | the boundary clause is exactly 1.3(b) with `y = (x, res x − f u)` |
| 1.1, 3.10, Layer 4 | CrystalsAndSyntomicWindowsPartVII (its sections §1.1, §1.10, §2.2, §2.3, §3.9) | board head | yes: §1.1 (a) charts, (c) completed local fields with `ι_v`, (d)(i) separatedness, (e) matching, (f) grids, gaps, cells, (g) ends, slack, disks, (h) deep condition; §2.2 (c) smooth lifting, (e) base change, (f) lattices, levels, `n·level(l) ≤ level(2l)`, cells and the sandwich for `3γ < j`; §2.3 (a)–(e); §3.9 | its Check of §1.1(f) gives `cell_1(j) = u^(j+1)k[[u]] + u^(2j−2)k[[u]]`, agreeing with 4.14's Checks |
| Conventions, 1.4, Layer 4 | CrystalsAndSyntomicWindows (its sections §1.1, clause (a), and §2.3, clause (g)) | board head | yes: returning elements, the field `ℓ` of periodic series; tangent bases | |
| 1.2, 1.5, 2.7, 2.8, 3.9, 3.11, 3.12 | AbelianDualityOnTori (its sections §1.5, §2.6, §2.8, §2.14, §3.9) | board head | yes: unit condition as kernels of `ord_v`; `Splits`; extensions onto on local points, `endPair = 0` iff global; top class; extensions at a point, calibrated trace with `ord_0 + ord_∞`, duality, the duality class | |
| 3.12 | AbelianDualityOnToriPartII (its section §3.12, clause (b)) | board head | yes: the duality class given (RE), and with no hypothesis | |
| Conventions, 2.7, 3.12, 4.14, 4.16 | AbelianDualityAndLifting (its sections §1.1, clauses (a), (b), (g), and §3.6, clauses (a)–(d)) | board head | yes | |
| Conventions, 1.1, 2.6, 3.10, 4.13, 4.15–4.17, 4.21 | NeronModelsAndHeights §§1.1, 2.2, 2.3, 3.4 | pull request 9780 | yes: `volume(G, E) = q^χ(G)·∏ vol_v(G)`, `vol_v = #G(κ(v))/#Lie_v(G)`; clause (4) of §2.2(b) with no hypothesis | |
| 1.2, 1.4, 3.9, 3.10, 3.12, 4.14 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1, 1.2 and 2.3 | pull request 8864 | yes: §2.3(b) for a window and an abelian scheme, with a route and no class hypothesis | |
| 1.2, 1.23, 3.10 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | addition of RankGapsOnThickCrosses | yes | cited by title |
| 1.23 | GaloisActionOnEtaleCohomology Layer 2 (its section on the Frobenius fibre sequence over a finite field) | addition of DivisorClassesOnSurfacesOverFiniteFieldsPartIII | yes: (a), for torsion stalks and after reduction modulo every `m` | cited by title |
| 3.12 | SchemeAndStackFoundations Layer 2 (its section on torsion of cohomology above the non-torsion locus) | addition of DivisorClassesOnSurfacesOverFiniteFieldsPartIII | yes | cited by title |
| 4.14 | NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on the Lie bundle of a smooth group scheme) | addition of NeronModelsAndHeights, §1.13 | yes | |
| 4.14, route | NeronModelsAndSemistableAbelianVarieties §2.11 | addition of CrystalsAndSyntomicWindowsPartVII | yes: (i), (iii) | F01 |
| 3.10 | NeronModelsAndSemistableAbelianVarieties Layer 6 (its section on connected Néron localization over an open of a curve over a finite field) | this package's addition | yes: clause (d) | C01 |
| 1.5; 2.6; 3.12; 4.15 | ReductiveGroupsPartII §RG2.3.7; NeronModelsAndSemistableAbelianVarieties §1.8; AbelianSchemesAndArithmeticModuli §A0.3; SchemeAndStackFoundations §2.6 | main | yes | |
| addition §6.16 | NeronModelsAndSemistableAbelianVarieties §§1.2, 1.8, 1.9, 1.10, 2.1, 2.2, 6.4b; ReductiveGroupsPartII §RG2.3.7; AbelianSchemesAndArithmeticModuliPartII §F5.1; SchemeAndStackFoundations §§0.14 and 1.15 | main | yes | |
| addition §6.16 | Layer 6 (its section on the localization description over a Dedekind scheme of finite type over `ℤ`); SchemeAndStackFoundations Layer 2 (its section on cohomology of henselian local rings with arbitrary coefficients) | additions of DivisorClassesOnSurfacesOverFiniteFieldsPartIII | yes: injectivity of `H¹(B, η_*A) → H¹(K, A)` and the classes trivial at every `κ(v)` | that package merges first |

Comparisons in the Scope section, on main: SelmerIwasawaCohomology §2.21, ArithmeticGaloisDuality §D7.7, GrossZagierAndArithmeticHeights §1.1, HeightsRationalPointsAndObstructions §§0.10, 1.11 and 5.13b (the last states that `A(E)` is finitely generated for `E` finitely generated over its prime field, as the README says), ResolutionInPositiveCharacteristic §8.1: all exist.

**The addition.** `additions.json` has one record, for the one planned statement, with the supplier, layer and id (6.16, the next free id of Layer 6 on main) of the unit. The unit is a `###` heading like the layer's last unit, carries a needs line and no record line, states no gap, and cites Milne only with the locators the README's References give. It is general (any dense open, any abelian variety), belongs to the layer that holds §6.4b, its number-ring analogue, and is stated nowhere else: on main and at the open heads "connected Néron localization" occurs only as §6.4b over number rings, and the unit of DivisorClassesOnSurfacesOverFiniteFieldsPartIII is the full-model statement it builds on. Its three Checks are true (last two rows of the adversarial table).

**Duplication and ownership.** Searched by object over main and the open roadmap pull requests: "height calibration" and "depth package" occur nowhere else; "arithmetic package" occurs on main only as an ordinary phrase (ArakelovGeometryAndAbelianHeights, for data of a polarizing line bundle), not as this object. The README's own list of homonyms was checked against CrystalsAndSyntomicWindowsPartVII §3.5 and AbelianDualityOnTori §3.9. Lang for power-series units and Mayer–Vietoris with affine vanishing are in Tau Ceti and are cited, not restated; `unitCondition_sound` is not in the pinned libraries (the Tau Ceti theorem gives the Lang equation, not periodic descent or unique divisibility of the coinvariants). No id this README cites is dropped by an open pull request, and no open pull request changes this roadmap.

Overlap check: read AbelianDualityOnToriPartII, NeronModelsAndHeights, CrystalsAndSyntomicWindowsPartIV (its scope: shells, crystals of initial shells and the packages of a model of its §3.4, none of them an object of this roadmap), DivisorClassesOnSurfacesOverFiniteFieldsPartIII and AbelianDualityAndLifting; no roadmap on main is listed as close. Shared objects and owners: the duality class, AbelianDualityOnTori with its Part II; Néron models, identity models, the Lie bundle and volumes, NeronModelsAndHeights; `Ш` and its description over a window, DivisorClassesOnSurfacesOverFiniteFieldsPartIII; biextensions and row extensions, AbelianDualityAndLifting. This roadmap cites each and owns none.

**Completeness.** Every numbered section has its hypotheses, a status, a locator where the library has a counterpart, and a `*Needs:*` line; every layer has Dependencies. Every Check I evaluated is true and tests something (each is a row above or in the earlier table). `metadata.toml` has `topic = "math.NT"` and `core = true`, right for number theory. The manifest records the three cited works.

Downstream use: the arithmetic package (3.9(b), which FunctionFieldLeadingTermsPartIII takes), 8 clauses: family → FunctionFieldLeadingTerms §1.27; height → NeronModelsAndHeightsPartII §3.3(b); sound, near zero, torsion-free kernel → CrystalsAndSyntomicWindowsPartVI §1.1(g), 1.1, 1.2; good frame → 1.23 with FunctionFieldLeadingTerms §5.18(c); vanishing and torsion-free `H⁰` → 3.11 with AbelianDualityOnToriPartII §3.12(b); exact sequence → 1.2(b); `Ш` → 3.10(b) with DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3; pairing with `Splits` and the height equation → 3.11, 3.12 with 2.8(c), 1.3(c), 2.24.

Downstream use: the depth package (4.13(b)), 7 clauses: tangent basis and deep condition → CrystalsAndSyntomicWindows §2.3(g), CrystalsAndSyntomicWindowsPartVII §1.1(h); sound → 4.18(a); near zero → 4.19(a); torsion-free kernel → 4.19(b) with 2.6; order of `Q` → 4.17(c) from 4.14, 4.16; bijectivity prime to `p` → 4.18(b); killing → 4.20; no class hypothesis → 4.21(b); every slack → 4.25.

Downstream use: heights as local orders (2.7(b)), 5 clauses: extension at `y` → AbelianDualityOnTori §3.9(a); valuations with (add), (toric), (frob) → 2.24 from HeightsRationalPointsAndObstructions §1.20 and 1.1; (height) → 2.24 with NeronModelsAndHeightsPartII §3.3(b) and NeronModelsAndHeights §2.3; (surjective) → AbelianDualityAndLifting §3.6(d), AbelianDualityOnTori §1.5; statable in Lean → no, the docstring says which carriers are missing.

**Filed text.** The 22 numbered sections of the filed text of board issue 45411 were compared with the package. §§1–9 and 11–21 are carried, reworded, as 1.1–1.5, 2.6–2.8, 3.9, 3.11, 3.12 and 4.13–4.21, each with its hypotheses, quantifiers and status (for example §13(b): finite generation in (eventual) only, `ℓ = p` allowed, `ℓ^⌊√m⌋`; §14(d): `3c < j`; §11: the form with `−d`; §12 and §21: "given" their classes, with the closed terms named). §10 is 3.10(a), and its addition is the unit for the Néron roadmap, with the same four statements. §22 is the Provenance section, with printed pages in place of line numbers. Statuses filed as "proved in the collection's Lean development" (§7 instance, §12, §21) are carried as filed, in 2.7(c), 3.12(a), 4.21(a). Three citations follow the filed text to the names it has now: the height pairing by Néron models, filed as a new §1.11a of HeightsRationalPointsAndObstructions, is its §1.20; the congruence filtration, filed as an addition at §2.6 of the Néron roadmap, is its §2.11; the resolution statement is ResolutionInPositiveCharacteristic §8.1. The family of the filed conventions, cited there from TransferToTheTorus §1(a), is cited from FunctionFieldLeadingTerms §1.27: TransferToTheTorus has no roadmap text and no line in the merge order, and §1.27 states the same data (dual pair, generic fibres with the pulled-back class, Néron models over the line, cartesian arrows), which I read. I count that as a citation following the statement to its owner earlier in the supply, not as a departure. The opening names the filed end goal and the chain through Parts III and IV.

Filed text: 22 sections compared; departures: none

## Beyond the filed text

1.23, 2.24, 3.10(b), 3.12(b), 4.21(b) and 4.25 (general forms beside the filed statements, which follow from them), the native Lean statement `unitCondition_sound`, the negative-control Checks, and the step of 2.24 added by the repair.

## Not verifiable

- OAI26lib was read as text and not built; "a closed term" was checked by reading the instance declarations and their class arguments, not by compiling them. Of the files the README names, the ones outside the seeded sample that I did not reopen this round (Heights/Rat and Mapping, SelmerComplexes/ConditionMap, Setup, Fixed, Units, Calibration, Sha, SelmerFiltrations/Depth, Grid, ROT, ChartGlue, Chart, Euler, Volume, LaurentSeries/Window, TateShafarevich/Spec, GlobalFunctionFields/LineLocal, Biextensions/Construct, CompactSupportDuality/Pic) rest on the earlier round's reading.
- The supplier packages still on the board (the eight heads listed above) can change before they are ported; the citations were resolved at those heads.
- Whether the description of the pull request that will carry this roadmap names the two content pull requests its additions rest on cannot be checked before it exists.

Automatic checks set aside as false positives: the report that seven roadmaps and HeightsRationalPointsAndObstructions §1.20 are "found nowhere" (they are board packages and an addition of one, read at their heads); the attribution of this package's §6.16 to content pull request 8864 (a different statement under the same number, C01).

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a6e25425551a4989b56df202179824af99fbfce7", "job": "REV-PKG-FunctionFieldLeadingTermsPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
