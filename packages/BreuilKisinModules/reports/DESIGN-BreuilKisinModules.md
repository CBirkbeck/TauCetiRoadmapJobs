# Design report: DESIGN-BreuilKisinModules

**Deliverables.** `packages/BreuilKisinModules/design/README.md` (seven layers, 27 targets, README
shape), `packages/BreuilKisinModules/design/plan.json` (the same plan as data, one gap),
`packages/BreuilKisinModules/sources.toml` (17 sources, `sources check`: 0 problems). No
`needs-references.toml` request: every text the design relies on was read, except two papers cited by
their locators as `uncertified` (below).

**State of the inputs.** Roadmap repository main at `2626fb2`; the 14 open roadmap pull requests of
the brief; pinned Mathlib `1b1ccf4`, Tau Ceti `2fd255d`; the board index lists no package under
review.

## What the design covers

| Layer | Content | Targets |
|---|---|---|
| 1 | Breuil–Kisin modules of lattices of finite `E`-height and of semistable lattices, covariant, every weight, exact pole and zero orders; the embedded modules `𝔐₀`, `𝔐₁` and their period comparisons; the dictionary of normalisations | 1.1–1.4 |
| 2 | Recognition over `𝔖` (T7 of the target) and over `A_inf` by de Rham lattices, crystalline lattices (T6) | 2.1–2.2 |
| 3 | Breuil modules over `S`, Breuil's theorem, Kisin modules give Breuil modules, the monodromy formula for `G_K` on `A_cris ⊗ 𝒟` | 3.1–3.3 |
| 4 | `A^{(2)}_max`, `A^{(2)}_st`, embeddings into `A_inf`, Liu's `R_{K₀}` and `R̂`, étale descent with evaluations, the strict absolute log prismatic site, `A^{(2)}_st` as log self-product | 4.1–4.7 |
| 5 | `(φ, Ĝ)`-modules over `A^{(2)}_st`: Galois orbit theorem, semistability of realisations, classification (T3), crystalline criterion | 5.1–5.5 |
| 6 | Independence of the uniformiser for semistable lattices (T2 (a)–(b)) | 6.1–6.3 |
| 7 | Log prismatic F-crystals and the classification of semistable lattices (T5) | 7.1–7.3 |

### How the target's items were settled

- **T1** (normalisations, `ι₀`-module, heights, dictionary): Conventions, 1.2–1.4. The witness table in
  *Conventions* pins sign, twist and normalisation.
- **E2** (extend §R07.4.16 to semistable lattices): not proposed as an edit. The covariant all-weight
  module of a semistable lattice is this roadmap's 1.2, built on §§R07.4.12–R07.4.13 (Kisin's
  contravariant effective lattice) with the twist; on crystalline lattices it is §R07.4.16's module
  (1.2 (a), through PrismaticCohomologyPartIII §7.25 (3)). Reason: §R07.4.16 states a crystalline
  functor (Bhatt–Morrow–Scholze, Theorem 4.4); the semistable module is needed only by this roadmap
  (Layers 3, 5, 6, 7), it is the central object of a roadmap titled by it, and placing it here avoids a
  gap that would block every later layer. Nothing on main or in the open pull requests states it.
- **E1** (the Frobenius of `𝔖{1}` in §R07.4.15): checked. §R07.4.15 says `x ↦ c_E Eφ(x)`; its own
  construction divides `Eφ_{𝔖{1}}` by `E` (BMS2018 lines 1517–1523), BMS Example 4.24 gives
  `φ(e) = ξ̃^{−1}e` on `A_inf{1}` (BMS2018 lines 1985–1988), and FiniteFlatGroupsAndIntegralPadicHodgeTheory
  §R07.4.16 (*Checks*), AInfCohomology §AI.7 ("localized Frobenius a unit multiple of `1/E`") and
  PrismaticCohomologyPartIII §7.25 (*Checks*, `negative_height`) all use the pole. The first sentence of
  BMS Example 4.2 (BMS2018 line 1492) is the misprint the section copied. The design does not rely on the
  sentence: *Conventions* pins the pole by the witness `φ(μ) = ξ̃μ`. It is recorded as the gap
  `bk-twist-frobenius-pole`, supplier FiniteFlatGroupsAndIntegralPadicHodgeTheory, section §R07.4.15.
- **E3** (log prismatic site): no edit needed. Du–Liu's site (Definition 5.0.6, DuLiu2026 lines
  1779–1795) is the strict variant of PrismaticCohomologyPartIV §8.20's integral absolute log prismatic
  site (§8.20 itself names a strict variant), with the strict flat topology; 4.6 defines it from §8.7's
  log prisms and §8.20's data. Nothing else uses this variant, so this roadmap owns it.
- **E4** and **T9** (strongly divisible lattices, Breuil's conjecture): not planned here; proposed for
  Part II (below). Reading Liu 2008 shows that the proof needs much more than §R07.4.18 and Breuil's
  equivalence: Breuil's torsion categories and `T_cris` on them (Liu 2008, Lemma 3.3.4, citing Breuil
  1999a Lemma 2.3.1.3 and Breuil 1999b Proposition 4.2.1; Liu2008 lines 583–592), Proposition 2.3.4
  (Breuil 1999a, 2002), the height-`r` extension of the functor `M_S`, whose proof Liu only sketches
  ("the idea of proof can be easily extended", Liu2008 lines 569–572), and Caruso's duality (§4.2).
  None of that is needed by Layers 1–7, so E4 is not proposed either.
- **T4** (Gao's Breuil–Kisin `G_K`-modules): not planned here; proposed for Part II. Gao's main theorem
  (Theorem 7.1.7) needs Theorem 7.1.5, hence Theorem 6.2.4 (Gao2023 lines 1305–1313, 1382–1386), whose
  proof uses overconvergent `(φ, τ)`-modules and locally analytic vectors (Gao §§2–6); even the
  crystalline and de Rham criteria (Propositions 7.1.10–7.1.11) use §§2 and 5 (lines 1403–1427). This is
  Risk 1 of the target, resolved by the split the target offered.
- **T2 (c)** (Gee's theorem): Part II, for the same reason (it is proved from Theorem 6.2.4, Gao2023
  lines 1515–1525).
- **T8** (ShortGRH's `N(L)`): not a target here. It is a statement about ShortGRH's objects, so stating
  it here would make ShortGRH a supplier of this roadmap while ShortGRH consumes it (a cycle). The
  *Downstream consumers* section records exactly which targets ShortGRH needs: 2.2 (c) (the `ι₀` form,
  matching its condition `λ(φ^{n+1}x) ∈ B⁺_dR`, ShortGRH CrystallineRepresentationsAndKisinModules §5.6)
  and 2.1 (a), with 1.2 for its §5.8 (h) and the reverse inclusion.
- **Item 5** (relative bases, imperfect residue fields, other Frobenius lifts): Part III (below), as
  the target recommended.

### Correctness points found while reading the sources

- **Liu 2010 version.** The manifest's `Liu2010` is the author's fourth draft (latticesnew2), not
  arXiv v1. Its printed pages differ from the target's (Theorem 2.1.1 is on printed p. 4, Definition
  2.2.3 on pp. 5–6, Theorem 2.3.1 on p. 6: Liu2010 lines 128–137, 222–246), and it proves the main
  theorem for every `p`, including `p = 2` (§4.3, lines 830–888). The README cites theorem numbers
  only; the manifest's `version_note` records this.
- **Du–Liu's two conventions.** Du–Liu's `(φ, Ĝ)`-modules use the non-twisted `A^{(2)}_st ⊗_A 𝔐`
  (DuLiu2026 lines 1129–1137), i.e. `ι₀`, while Liu's use `R̂ ⊗_{φ,𝔖} 𝔐`, i.e. `ι₁`; the comparison is
  `φ(A^{(2)}_st) ⊆ R̂` (Lemma 3.3.1 (4)). Du–Liu's Theorem 3.3.3 relies on Liu 2010 for semistability
  and full faithfulness (lines 1143–1148), and their Proposition 3.2.2 relies on Proposition 4.3.1, which
  uses the log-prismatic Lemma 5.0.13 (lines 1649–1653). This forced the build order: the log site and
  its self-products (4.6–4.7) come before the classification (Layer 5).
- **Monodromy normalisation.** Liu and Breuil use `N(u) = −u` on `S`, `N(X) = 1 + X` on `Â_st`, hence
  `N(log[π♭]) = 1` on `B_st`; PadicHodgeTheory §0.5 uses the absolute monodromy with
  `N(log[π♭]) = −1/e` (§0.6 records `N = −N_π/e`). The monodromy formula `g(a ⊗ x) = Σ g(a)γ_i(−log[ε(g)]) ⊗ N^i(x)`
  (Liu2008 lines 1047–1053; Liu2018 lines 298–302) holds only in Breuil's normalisation; the 3.3 Check
  computes both (adversarial table below). Du–Liu write the same formula with `N_S = +u d/du` and
  `γ_i(+log ε(g))` (DuLiu2026 lines 932–933, 977–980), which is the same action.
- **Recognition over `𝔖`.** The target's T7 already carried the freeness hypothesis (iii). The design
  adds a Check that hypothesis (ii) (Frobenius-stability up to `E`) is also needed: `N = ι₀(𝔖)(1 + [π♭]^{1/p})`
  for `T = ℤ_p` (computation in the table).
- **The crystalline criterion.** Du–Liu prove sufficiency in Corollary 3.3.4 by referring to Ozeki's or
  Du's criteria (DuLiu2026 lines 1156–1159), which are not among the sources. The design's route (5.5)
  uses only the monodromy formula of 3.3 and Liu's unique expansion of `R_{K₀}` in `K₀⟦u, t⟧` (4.4 (c)); the
  argument is written out in 5.5 and checked in the table.

## Ownership

- **Main.** `roadmaps grep` over main and the open heads for `Ĝ`, `A^{(2)}_st`, `(φ, τ)`, Du–Liu, Liu 2008,
  "strongly divisible", "Breuil's conjecture", "log prismatic F-crystal", "semistable lattice",
  "Breuil–Kisin module": no roadmap states `(φ, Ĝ)`-modules, `A^{(2)}_st`, Breuil modules over `S` for
  Kisin modules, the monodromy formula, log-prismatic F-crystals of semistable lattices, recognition
  statements or semistable uniformiser independence. CohomologyComparisons uses log prismatic
  cohomology for comparison maps only (its §4.6). FiniteFlatGroupsAndIntegralPadicHodgeTheory's
  "Not built here" paragraph (its line 8690) mentions semistable lattices only to disclaim them.
- **Open pull requests.** The 14 open pull requests of the brief carry no folder for these objects; the
  "Breuil–Kisin module" hits at open heads are in the ShortGRH revision (CrystallineRepresentationsAndKisinModules,
  the consumer) and in a multi-roadmap revision of existing roadmaps. `roadmaps overlaps BreuilKisinModules`:
  "no roadmap BreuilKisinModules on main or in an open roadmap pull request".
- **Board.** The board index lists no package under review; no other package names these objects.
- **Libraries.** The pinned Tau Ceti has no file mentioning Kisin or Breuil. Mathlib supplies
  `PreTilt` (`RingTheory/Perfection.lean:623`), `WittVector.fontaineTheta`
  (`RingTheory/Perfectoid/FontaineTheta.lean:166`), `BDeRhamPlus`, `BDeRham`
  (`RingTheory/Perfectoid/BDeRham.lean:75, 88`; defined for a general perfectoid ring, the classical
  ring for `𝒪_C`, and the zero ring if `p = 0` in `R`), `Polynomial.IsEisensteinAt`
  (`RingTheory/Polynomial/Eisenstein/Basic.lean:57`, inside `namespace Polynomial`).
- **Imported, not restated.** Kisin's theory (§§R07.4.1–R07.4.16), `S`, `Fil^{k−1}S`, `φ_{k−1}`, `Â_st`
  (§§R07.4.1, R07.4.31), `A^{(2)} = 𝔖^{(1)}` and `A^{(3)}` (PrismaticCohomologyPartIII §7.12 (3)), the
  crystalline prismatic equivalence and crystalline uniformiser independence over `A_inf`
  (PrismaticCohomologyPartIII §§7.22, 7.24 (4)), Fargues' theorem and Lemma 3.23 of BMS (AInfCohomology
  §§AI.0.2, AI.2.2–AI.2.3), `B̂⁺_st` (PadicHodgeTheory §0.6).

## Notions moved down from later roadmaps

None. Every supplier is on main; the dependency check reports no upward edge.

## Proposed Part IIs

- **BreuilKisinModulesPartII — further classifications of semistable lattices.** Introduction: this
  roadmap stops at `(φ, Ĝ)`-modules and log-prismatic F-crystals. Part II would own (1) Gao's
  Breuil–Kisin `G_K`-modules (Gao 2023, Definitions 1.1.8, 7.1.1, 7.1.3), the realisation on the weak
  category (Proposition 7.1.4), the classification of representations of finite `E`-height
  (Theorem 6.2.4), the equivalence (Theorem 7.1.7), the crystalline and de Rham criteria
  (Propositions 7.1.10–7.1.11), Gee's theorem (Theorem 7.3.1) and the comparison with `(φ, Ĝ)`-modules
  through `A^{(2)}_st ⊂ A_inf`; suppliers: overconvergent `(φ, τ)`-modules (owned nowhere) and locally
  analytic vectors (LocallyAnalyticRepresentationsOfLocalGroups); (2) Breuil's strongly divisible
  `S`-lattices in weights `≤ p − 2` and Liu's proof of Breuil's conjecture (Liu 2008), with Breuil's
  torsion theory and Caruso's duality, extending FiniteFlatGroupsAndIntegralPadicHodgeTheory
  §§R07.4.18 and R07.4.31 (the target's E4 (a)–(b) would then be Part II targets, and E4 (c) the
  revision of that roadmap's "Not built here" paragraph to name Part II); (3) Liu's recovery of the Wach
  module from the `(φ, Ĝ)`-module (Liu 2018, Theorem 1.0.2), with FiniteFlatGroupsAndIntegralPadicHodgeTheory
  §R07.4.26.
- **BreuilKisinModulesPartIII — relative and imperfect bases.** Item 5 of the target with the
  locators the target lists (Brinon–Trihan 2008; Kim 2015; Gao, imperfect residue field; Liu–Moon 2020;
  Du–Liu–Moon–Shimizu 2024; Cais–Liu 2016). These works stay in the manifest, cited from *Scope and
  ownership* and *References*.

## Gaps

| Slug | Supplier | Section | Needed by | What is missing |
|---|---|---|---|---|
| `bk-twist-frobenius-pole` | FiniteFlatGroupsAndIntegralPadicHodgeTheory | §R07.4.15 | 1.2 | The section must state the Frobenius of `𝔖{1}` as `x ↦ c_E E^{−1}φ(x)`, a simple pole, as its construction gives |

The README lists it under *Exact supplier contracts* (From …FiniteFlatGroupsAndIntegralPadicHodgeTheory).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Twist `𝔖{1}` (Conventions) | `ℤ_p(1)` via `ι₁`; `ℤ_p(−1)` | `φ(μ^{−1}⊗ε) = φ(μ)^{−1}⊗ε`, `φ(μ) = μ·φ(ξ) = μξ̃` ⇒ coefficient `ξ̃^{−1}`; `ι₁(E) ∈ ξ̃·A_inf^×` ⇒ `φ(e) = cE^{−1}e`; dual `c^{−1}Ee`, zero order 1 | pole confirmed; §R07.4.15's sentence wrong | gap `bk-twist-frobenius-pole`; table row |
| Height–weight dictionary (Conventions, 1.2) | `ℤ_p`, `ℤ_p(±1)`, `ℤ_p(1)⊕ℤ_p(−1)` | weights `0, ±1`; orders `(0,0)`, `(0,1)`, `(1,0)`, `(1,1)` | consistent with HT(χ)=+1 covariant; effective ⇔ weights ≤ 0 matches PIII §7.25 (3) | none |
| `ι₀` vs `ι₁` (1.3) | `ℤ_p(1)` | `M₀ = φ^{−1}(μ)^{−1}(A_inf⊗T)`, `M₁ = μ^{−1}(A_inf⊗T)`; ratio `ξ`, `θ(ξ) = 0` so not a unit | distinct submodules | Check added |
| 1.1 full faithfulness | `u𝔖 ⊂ 𝒪_ℰ`; unramified rank one | `φ(u) = u^{p−1}·u`, cokernel `𝔖/u^{p−1}`, `E(0) = p·unit` ⇒ no `E^n` kills it | uniqueness needs the `E`-condition | Check |
| 1.2 orders and optimality | `ℤ_p(1)⊕ℤ_p(−1)`; rank 0; Tate curve | orders `(1,1)` attained; rank 0 `(0,0)`; Tate curve `(0,1)` like `ℤ_p⊕ℤ_p(1)` | true; optimality via cokernel `⊕(𝒪/E^i)^{h_i}`, jump `a+b` present iff weight `−a` occurs | none |
| 1.2 restriction to `G_∞` | Kummer `T_π` (class of `π`) | cocycle `g ↦ g(π_n)/π_n` trivial on `G_∞`; `Hom_{G_∞}(ℤ_p, ℤ_p(1)) = 0` (R07.4.14 Check) | `𝔐(T_π) ≅ 𝔖{1}⊕𝔖`, `T_π` non-split: not full | Check |
| 1.3 (c) sandwich | `ℤ_p(−1)`, `h = 1`; `ℤ_p`; `ℤ_p(1)` | `φ^{−1}(μ)(A_inf⊗T) ⊆ M₀ = φ^{−1}(μ)(A_inf⊗T) ⊆ A_inf⊗T`; for `ℤ_p(1)`, `M₀ ⊄ A_inf⊗T` | bound sharp; needs weights ≤ 0 | Checks |
| 1.3 dual-twist step | `T` weights `[−h,0]` | `𝔐(T^∨(−h)) = 𝔐(T)^∨⊗𝔖{−h}` effective; `M₀(ℤ_p(−h)) = φ^{−1}(μ)^h(A_inf⊗ℤ_p(−h))` ⇒ `M₀(T) ⊇ φ^{−1}(μ)^h(A_inf⊗T)` | valid | none |
| 2.1 (a) | `u^k𝔐`; `𝔐 + v𝔐`, `φ(v) = ι(u)`; `ι₀(𝔖)(1+[π♭]^{1/p})` | `u^k`: cokernel ⊇ `𝔐/u^{(p−1)k}φ(𝔐)`; `𝔐+v𝔐` rank `2d`; `(1+[π♭])/(1+[π♭]^{1/p}) ∉ 𝔖[1/E]` since otherwise `[π♭]^{1/p} ∈ 𝒪_ℰ ∩ A_inf = 𝔖`, false mod `p` | each hypothesis needed; statement true with (i)–(iii) | Check for (ii) added |
| 2.1 integrality `𝒪_ℰ ∩ A_inf = 𝔖` | mod `p`; `p`-torsion | `k((u)) ∩ 𝒪_C♭ = k⟦u⟧` as `v(π♭) > 0`; `p·(x_i) = (0, x_0^p, …)` in `W(C♭)` so `W(C♭)/A_inf` is `p`-torsion-free | true | in proof route |
| 2.2 (a) | `ℤ_p(1)`: `μ^{−1}⊗ε`, `(μφ^{−1}(μ))^{−1}⊗ε`; `ℤ_p` | `Ξ = ξ^{−1}(T⊗B⁺_dR)`; `v(φ^n(μ)) = 1` (factors `φ^j(ξ)`, `θ(φ^j(ξ)) = p`); `v(φ(μ)μ) = 2` at `n = 1`; `(μφ^{−1}(μ))^{−1} = ξ/μ² ∈ A_inf[1/μ]` | first in, second fails at `n = 1`; `ℤ_p` gives `A_inf` | Checks |
| 2.2 (c) `ι₀` form | `ℤ_p(−1)` | `Ξ = ξ(T⊗B⁺_dR)` (`D_dR = K·t⊗ε^∨`); `θ(φ^{−1}(μ)) = ζ_p − 1 ≠ 0` so `φ^{−1}(μ) ∉ ξB⁺_dR` at `n = 0`; `φ(φ^{−1}(μ)) = μ ∈ ξB⁺_dR` at `n = 1` | conditions start at `n = 1` | Check |
| 2.2 semistable analogue | Tate curve | not attempted: the source (BMS Prop. 4.34) is crystalline | stated for crystalline lattices only | scope |
| 3.1 filtration | `D = K₀`; jump at 1; `N(e₁) = e₀` | `Fil^i = Fil^iS_{K₀}`; `Fil¹ = 𝒟`, `Fil² = {x : f_π(x) = 0} = Fil¹S·e`; `N(u⊗e₁) = −u⊗e₁ + u⊗e₀` | true | Checks |
| 3.1 `φ(Fil^iS) ⊆ p^iS` | `i ≤ p−1`; `p = 2` | holds for `i ≤ 1` at `p = 2`; Layer 3 uses only `Fil^i` and `N`, not `φ_i` for `i ≥ 2` | true as scoped | none |
| 3.2 | `ℤ_p(−1)`, `𝔐 = 𝔖{−1}`; `ℤ_p` | `(1⊗φ)(1⊗e) = c^{−1}Ee ∈ Fil¹S⊗𝔐` ⇒ `Fil¹ = 𝒟`; `sE ∈ Fil²S ⇔ s ∈ Fil¹S` ⇒ `Fil² = Fil¹S·e`; `N_∇(1) = 0` | matches 3.1 | Checks |
| 3.2 disc inclusion | `𝒪_{[0,r)} ⊂ S_{K₀}` | `S_{K₀}` elements `Σ w_i u^i/q(i)!` converge for `|u| < p^{−1/(e(p−1))}`; a function on `|u| < r` with `r > p^{−1/(e(p−1))}` has `|a_i q(i)!| → 0` | inclusion for `p^{−1/((p−1)e)} < r` | wording fixed |
| 3.3 (a) sign | `y` with `N(y) ≠ 0 = N²(y)` | with `N(log[π♭]) = 1`: `g(y − log[π♭]N y) = (y − log[π♭]Ny) − log[ε(g)]Ny` = formula's `i = 1` term; with `N_abs = −N/e`: invariant vector `y + e log[π♭]N_abs y`, moves by `+e·log[ε(g)]N_abs(y)` | formula holds only in Breuil's normalisation | Convention + Check |
| 3.3 degenerate | `g ∈ G_∞`; `N = 0` | `log[ε(g)] = 0`; action `g(a)⊗x` | true | Checks |
| 4.1 | `A^{(2)}/E` | `≅ D_z`, `ℤ_p`-flat ⇒ `Fil^i = E^iA^{(2)}` (Cor. 2.2.9) | true | Check |
| 4.2 diagonal | `𝔶 ↦ 0`, `w ↦ 0` | `φ(𝔶) = (1+𝔶)^p − 1 ↦ 0`; `E·0 = 0` | δ-map exists | Check |
| 4.3 (a) | `ι_A(z)` vs `ι_st(xw)` | `([ε][π♭] − [π♭])/ι₀(E) = [π♭]μ/ι₀(E)` both; `μ ∈ ker θ` | compatible, integral | Check (the source writes `z′ = (u − v)/E`, opposite sign; the README fixes `z = (y − x)/E`) |
| 4.3 (d) | `c(g) ∈ ℤ_p^×`, `c(g) ∈ pℤ_p`, `c(g) = 0` | `([ε]^c − 1)/E = w·([ε]^c − 1)/μ`, `([ε]^c−1)/μ = Σ binom(c,k)μ^{k−1} ∈ ℤ_p⟦μ⟧` (unit only for `c` a unit, enough for membership); `E | g(E)`, both distinguished ⇒ unit (PrismaticCohomology §0.62) | true for all `c` | wording fixed |
| 4.4 | `t`, `μ`; divisibility | `t = t^{{1}}` (`p > 2`), `t ∉ A_inf`; `t^n/n! = t^{{n}}·p^{q}q!/n!`, `v ≥ v(q!) − 1 → ∞` ⇒ `μ ∈ R̂`; `x·K₀⟦x,y⟧ ∩ K₀⟦y⟧ = 0` | true | Checks |
| 4.4 (d) | `φ(w)` | `φ([ε] − 1) = Σ_{i=1}^p binom(p,i)μ^i`, `φ(E) = pν` ⇒ `φ(w) = ν^{−1}μΣ(binom(p,i)/p)μ^{i−1}`, `μ^p/p = (p−1)!γ_p(μ)` | in `R̂` | none |
| 4.5 | `γ ∈ H_K`; unit | `γ([π♭]) = [π♭]` ⇒ the two maps agree ⇒ base change of `c` is the identity (Du–Liu Lemma 4.3.3) | true | Check |
| 4.6 | BK prism with trivial log structure; `A_inf` | trivial structure restricts to trivial, not `f*M_X`; covering by `(A_inf, ker θ, ℕ)^a` not in the source | first excluded; `A_inf` claim dropped, perfection kept (Example 5.0.9 (3)) | statement narrowed |
| 4.7 (a) | `M₂` | generated by `(1,0),(0,1),(±1,∓1)`; `(1,−1) ↦ (1+𝔶)^{−1}`; `y/x = 1 + E z/x ∉ A^{(2)}` (`x ∤ E`, `E(0) = p·unit`) | true | Check |
| 5.1 axiom (3) | `K = ℚ_p(ζ_p)`, `π = ζ_p − 1`, `T = 𝒪_{K(π^{1/p})}` | `G_∞` trivial on `T`; `τ` acts on `W(k)⊗T` by a generator of `Gal(K₁/K)` of order `p` | (1),(2) hold, (3) fails, `T[1/p]` ramified | Check |
| 5.2 | `ℤ_p(−1)`; `g ∈ G_∞`; `T_π(−1)` | cocycle `χ(g)^{−1}g(𝔱)/𝔱`, `𝔱 = φ^{−1}(μ)λ₀`; `= 1` on `G_∞`; Kummer: not crystalline ⇒ fails the `A^{(2)}` refinement by 5.5 | consistent | Checks |
| 5.3 | weak module of 5.1 | `A(0)` of order `p`, `log A(t)` undefined; realisation semistable only over `K₁` (Liu 2010 Thm 4.2.2) | axiom (3) essential | Checks |
| 5.4 | `T_π` vs `ℤ_p(1)⊕ℤ_p`; rank 0 | same `𝔐 = 𝔖{1}⊕𝔖` with canonical decomposition (`Hom_{G_∞}(ℤ_p,ℤ_p(1)) = 0`, `T_π^{G_∞}` of rank 1); `τ` preserves it iff split | `(φ, Ĝ)` distinguishes them | Check |
| 5.5 sufficiency | `T_π(−1)` (`N y₁ = y₀`); crystalline | `(τ−1)s(y) = Σ_{i≥1}γ_i(−t)s(N^iy)`, `t`-coefficient `−s(Ny)`; `τ(f) − f = Σ_{i≥1}N^i(f)γ_i(−t) ∈ uR_{K₀}` (`N(f) = −uf′`, `f′ ∈ S` as `i·u^{i−1}/q(i)! = e·u^{i−1}/(q(i)−1)!` when `e | i`); unique expansion ⇒ `N = 0`; for `T_π(−1)` coefficient `−s(y₀) ≠ 0` | criterion proved without Ozeki's input | route written in 5.5 |
| 6.1 | change of roots `π′♭ = ε^aπ♭`; `π/π′ ∈ W(k)^×` | `ν = ε^{−a}`, `log[ν] = −at`; images in `T⊗B⁺_cris` equal, (a) is the identity, `g` with `g(π♭) = ε^aπ♭` carries one image onto the other | an earlier draft Check called (a) "the action of `g`": false | Check corrected |
| 6.1 (c) | `I^{[1]}A_inf` | `{x : φ^n(x) ∈ ker θ ∀n} = ⋂_j φ^{−j}(ξ)A_inf = ⋂_r ξ_rA_inf` (`ξ_r = μ/φ^{−r}(μ)`) `= μA_inf` (Lemma 3.23); `φ(𝔱) ∈ μA_inf^×` | true | none |
| 6.2 | `ℤ_p(1)` | both sides `μ^{−1}(A_inf⊗ℤ_p(1))` for any `(π,π♭)` | true | Check; a Check claiming the `g`-matrix lies in `S̃_{π,π′}` was dropped (`R̂ ⊄ S̃_{π,π′}`: `S̃` is not completed) |
| 6.3 | `ℤ_p`; `ℤ_p(−1)` | `M_st = W(k)`, `M_dR = 𝒪_K`; `D_st(ℚ_p(−1)) = K₀(t⊗ε^∨)`, jump 1, `M_dR = 𝒪_K·(1⊗e)` | true | Checks |
| 7.1–7.2 | unit, `O_Δ{1}`; diagonal `A^{(2)}_st → 𝔖` | unit height 0; `O_Δ{1}` value `𝔖{1}` not effective; any descent datum restricts to identity along the diagonal (Du–Liu Lemma 4.3.3) | true | Checks |
| 7.3 | `T_π`; ramified finite-order character | `T_π` semistable not crystalline ⇒ not a pullback (by (c) and PIII §7.22); finite-order ramified is not semistable (PadicHodgeTheory §3.5: finite inertia ⇒ semistable ⇔ unramified) | true | Checks |
| Context and generality | all targets | prose generality = plan generality: every prime `p` (Liu 2010 §4, Du–Liu §3.2 for `p = 2`); `K` with perfect, not necessarily finite, residue field; no "good prime" restriction; Layer 3 for weights `[−h, 0]` with all weights by twisting in 5.4 | consistent | `p = 2` choice of `τ` reworded in *Conventions* |
| Vacuity | 2.1, 5.1 | 2.1's `N` is tied to `T` by (i)–(iii) and the `A_inf`/`W(C♭)` hypotheses; 5.1's realisation is tied to `𝔐` by `T̂|_{G_∞} = T(𝔐)` | not vacuous | none |

## Sources

- **Read** (line references for this report only): BMS2018, BhattScholze2023, DuLiu2026, Gao2023,
  Kisin2006, Liu2008, Liu2010 (author's fourth draft), Liu2018; and Breuil1998, fetched through the
  sources service from Numdam (open repository) for this design.
- **Witnesses for the main locators:** Liu2010 lines 137–140 (Theorem 2.1.1), 196–200 (Lemma 2.2.1),
  222–246 (Definition 2.2.3, Theorem 2.3.1), 257–343 (Lemma 3.1.1, Lemma 3.1.2, Proposition 3.1.3),
  355–430 (§3.1 semistability), 505–521 (Lemma 3.2.2), 652–669 (Example 4.2.1, Theorem 4.2.2);
  DuLiu2026 lines 257–271 (Definition 2.2.1), 475–520 (Proposition 2.2.8, Corollary 2.2.9, Lemma 2.2.10),
  712–713 (Proposition 2.2.13), 778–796 (§2.3, Proposition 2.3.1), 823–845 (Lemma 2.3.2), 858–918 (§2.4),
  941–991 (§3.1), 998–1074 (§3.2), 1095–1159 (Lemma 3.3.1, Definition 3.3.2, Theorem 3.3.3, Corollary 3.3.4),
  1366–1376 (Definition 4.2.1), 1500–1509 (Theorem 4.2.11), 1649–1653 (Proposition 4.3.1), 1692–1693
  (Lemma 4.3.3), 1779–1796 (Definition 5.0.6, Remark 5.0.7), 1810–1832 (Example 5.0.9, Lemma 5.0.10),
  1865–1932 (Lemmas 5.0.12–5.0.13, Theorem 5.0.14, Proposition 5.0.16), 1970–1980 (Definition 5.0.17,
  Theorem 5.0.18); Liu2008 lines 209–279 (§2.2, Theorem 2.2.1), 445–513 (Proposition 3.2.1, Lemma 3.2.2,
  Corollary 3.2.3), 1045–1068 (Lemma 5.1.1), 1145–1191 (Lemma 5.2.1, Corollary 5.2.2); Liu2018 lines
  62–74 (Theorems 1.0.1–1.0.2), 214–222 (§2.2, Theorem 2.2.1), 297–338 ((2.3.1), Theorem 2.3.2), 346–426
  (Lemma 3.1.1, Corollary 3.1.2, Lemma 3.1.3), 573–600, 693–714 (§§4.1–4.2, Proposition 4.2.1); BMS2018
  lines 1320–1327 (Lemma 3.23), 1486–1523 (Definition 4.1, Example 4.2), 1591–1623 (Theorem 4.4 and
  proof), 2010–2017 (Lemma 4.26), 2064–2094 (Theorem 4.28, Remark 4.29), 2120–2156 (Proposition 4.32,
  Corollary 4.33, Proposition 4.34); BhattScholze2023 lines 613 (Proposition 5.3), 1122–1124
  (Theorem 7.2); Kisin2006 lines 265–269 (Lemma 1.2.2), 358–363 (Lemma 1.2.6), 951, 1020, 1042, 1095
  (Proposition 2.1.5, Lemma 2.1.10, Proposition 2.1.12, Lemma 2.1.15); Gao2023 lines 69–80
  (Definition 1.1.5), 216–225 (Definition 1.1.15, Theorem 1.1.16), 427–437 (§1.4), 1279–1386 (§7.1),
  1447–1453 (Proposition 7.1.11); Breuil1998 lines 1143–1209 (Definition 4.1.1.1, §4.1.1,
  Proposition 4.1.1.2).
- **Uncertified, cited by locator:** `Liu2007` (settled; Lemmas 7.1.2, 7.1.3, 7.3.1, as cited by
  Liu 2010, Remark 2.2.2 and §3.1, Liu2010 lines 216, 388–396). `Breuil1997` (Math. Ann. 307, §6),
  recorded by hand: three runs of `sources fetch` ended "network trouble: try again later" because the
  arXiv search returned HTTP 429 or timed out, after reporting each time that the DOI prefix `10.1007`
  belongs to a paywalled publisher. The design uses only the statement of Breuil's theorem as given in
  Liu 2008, Theorem 2.2.1, and the locator "§6" from Liu 2018, §2.3 (Liu2018 lines 281–286). The entry
  follows the pattern of `Liu2007`; the operator may prefer to rerun the fetch when arXiv answers.
- **Numbering not checked against published versions:** Liu 2010 (author's draft), Liu 2008 (author's
  version), Liu 2018, Gao 2023, Du–Liu, BMS §§3–4. The README cites theorem, lemma and section numbers
  only, no pages.
- **Manifest edits:** `cited_for` of every entry set to the design's target ids (or *Scope and
  ownership* for the works of the proposed Parts); authors, title, year, venue and a version note added to
  `Breuil1998`; version notes of `Liu2010` and `BMS2018` corrected (the latter no longer says that a
  later stage checks the numbering).

## Dependency check

```
candidate: BreuilKisinModules is not in the merge order yet; checked as if placed after HardSphereDynamicsAndKineticLimits (the intake inserts it when its design is accepted)
depcheck: 1 roadmaps, 9 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The nine supplier edges are FiniteFlatGroupsAndIntegralPadicHodgeTheory [73],
AInfCohomology [89], PrismaticCohomology [90], PrismaticCohomologyPartII [91],
PrismaticCohomologyPartIII [92], PrismaticCohomologyPartIV [144], PadicPeriodRings [24],
PadicHodgeTheory [133] and PadicLocalLanglandsForGL2Qp [35], all on main; the last is
PrismaticCohomologyPartIV [144], after which the intake can insert the roadmap.

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere (Lean names
outside TauCetiRoadmap are not checked on this host; the five Mathlib names were checked by hand at the
pin, above).

## Untrusted text

Nothing in the target, the reports, the roadmaps or the sources asked for an action outside this job.
The target's sentence "This brief applies the rule set by the repository's owner … generalised where it
stands, by the edits E1–E4" was treated as a claim: the design follows the brief's own ownership rules,
records E1 as a gap on the supplier, and explains above why E2–E4 are not needed as edits.
