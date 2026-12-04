Verdict: design
Name: BreuilKisinModules
Base: none
Owner: none

# Breuil–Kisin modules: lattices in crystalline and semistable representations, their Galois refinements, and recognition inside period modules

## Scope

**Why a new roadmap.** The Breuil–Kisin theory the library has is a layer of a roadmap on another
subject. FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.4 (41 sections) follows Kisin
(2006, 2009), Breuil, Savitt and Bhatt–Morrow–Scholze §4. PrismaticCohomologyPartIII §§7.12,
7.21–7.25 owns the prismatic description of crystalline lattices and its comparison with Kisin's
modules. On main, at the heads of the 14 open roadmap pull requests, in the board packages and in
the pinned Mathlib and Tau Ceti, nothing states any of the following:

- Liu's `(φ, Ĝ)`-modules;
- Gao's Breuil–Kisin `G_K`-modules;
- the logarithmic prismatic description of semistable lattices (Du–Liu);
- the dependence of the Breuil–Kisin module of a semistable lattice on the uniformiser (Liu 2018);
- any statement recognising a submodule of `W(C♭) ⊗ T` or of `A_inf ⊗ T[1/μ]` as the
  Breuil–Kisin module or the Breuil–Kisin–Fargues module of `T`.

The target is not a duplicate. It is not a Part II either:

- FiniteFlatGroupsAndIntegralPadicHodgeTheory's direction is finite flat group schemes and
  `p`-divisible groups. Its Part II exists already and is about tensor frames and hyperspecial
  comparisons.
- The new roadmap draws on two supplier chains: R07.4 for Kisin's theory, PrismaticCohomology
  Parts III–IV for the prismatic and log-prismatic side. It continues neither in that roadmap's own
  direction.

The board has no other open target or design, so there is no merge.

**Ownership rule.** This brief applies the rule set by the repository's owner. A section that
exists and is general enough is imported as it is. A section that is not general enough is
generalised where it stands, by the edits E1–E4 below. This roadmap holds only what no roadmap
owns, and no statement may end up in two roadmaps.

**Setting and standing notation.**

- `K` is a complete discretely valued field of characteristic `0` with perfect residue field `k`
  of characteristic `p`, and `K₀ = W(k)[1/p]`. Every prime `p` is allowed unless a target says
  otherwise. `K` is finite and totally ramified over `K₀`, as R07.4.1 assumes.
- `π` is a uniformiser with Eisenstein polynomial `E(u)`; `𝔖 = W(k)⟦u⟧` with `φ(u) = u^p`.
- `π♭ = (π_n)` is a compatible system of `p`-power roots of `π`, `K_∞ = ⋃ K(π_n)` and
  `G_∞ = Gal(K̄/K_∞)`.
- `C` is the completion of `K̄`, `A_inf = W(O_C♭)`, and `μ = [ε] − 1` for a compatible system `ε`
  of `p`-power roots of unity.
- Lattices are finite free `ℤ_p`-modules `T` with a continuous `G_K`-action, or `O`-lattices for a
  finite extension `E/ℚ_p` with ring of integers `O`.

**Conventions the roadmap makes explicit.** The literature uses three normalisations, and the
consumer uses a fourth name for one of them. The roadmap fixes them once (T1) and states every
target in one of them, saying which.

1. *The embedding.* `ι₀ : 𝔖 → A_inf, u ↦ [π♭]`, linear on `W(k)`. It is used by Kisin 2006 and Gao
   2023 (Notation 1.1.4) and by the ShortGRH Kummer charts. `ι₁ = φ ∘ ι₀, u ↦ [π♭]^p`, Frobenius on
   `W(k)`, is used by BMS 2018 Theorem 4.4 and by Bhatt–Scholze, where it is the map of prisms of
   PrismaticCohomologyPartIII §7.12. FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16
   (`kisinPeriodScalarMaps`) already names both maps.
2. *Variance.* Kisin's functors are contravariant: `V_𝔖(𝔐) = Hom_{𝔖,φ}(𝔐, 𝔖^ur)` (R07.4.5,
   R07.4.12–R07.4.14). BMS, Bhatt–Scholze and Gao are covariant.
3. *The sign of Hodge–Tate weights.*
   - FiniteFlatGroupsAndIntegralPadicHodgeTheory (*Conventions*) and PrismaticCohomologyPartIII
     §7.25 use `HT(χ) = +1`.
   - Gao 2023 §1.4 (p. 6) uses `HT(χ) = −1` with covariant functors, so "non-negative weights"
     goes with "non-negative `E`-height".
   - The ShortGRH "Hodge–Tate jumps" (CrystallineRepresentationsAndKisinModules, *Conventions*:
     `ℤ_p(1)` has the single jump `−1`) are Gao's weights, that is, minus the weights of
     FiniteFlatGroupsAndIntegralPadicHodgeTheory.
4. *The Breuil–Kisin twist.* `𝔖{1}` is the image of `ℤ_p(1)` under the covariant functor (BMS
   Corollary 4.33, p. 44). Its Frobenius has a simple pole along `E`, by three statements:
   - BMS Example 4.24 (p. 41): `A_inf{1} = μ^{-1}(A_inf ⊗ ℤ_p(1))`, with `φ(e) = ξ̃^{-1} e`;
   - the construction in BMS Example 4.2 (p. 31): the map called `Eφ_{𝔖{1}}` there sends a
     generator to a unit multiple of itself;
   - PrismaticCohomologyPartII §3.9 (`φ(e_A) = [p]_q^{-1} e_A`) and PrismaticCohomologyPartIII §7.25
     (*Checks*, `negative_height`).

   The first sentence of BMS Example 4.2 says that the Frobenius is `uEφ(x)`. That contradicts the
   construction which follows it, and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.15
   repeats it (edit E1). With `HT(χ) = +1` and the covariant module: Hodge–Tate weights in `[−a, b]`
   give `E^b φ(𝔐) ⊆ 𝔐` and `E^a 𝔐 ⊆ 𝔖·φ(𝔐)`. The module is effective exactly when all weights are
   `≤ 0`, as PrismaticCohomologyPartIII §7.25 (3) also states.

**Division of ownership, item by item.** The items are those of the filed target.

| Item | Existing owner | General enough? | Action |
|---|---|---|---|
| 1. Rings `𝔖, 𝒪_ℰ, 𝔖^ur`, the embedding `u ↦ [π♭]` | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1; maps `ι₀, ι₁, ε₀, ε₁` in §R07.4.16; flatness and faithful flatness of `𝔖 → A_inf` in AInfCohomology §AI.7.1 | yes | import |
| 1. Modules of finite `E`-height, the torsion categories `(Mod/𝔖)` | §R07.4.2 | yes | import |
| 1. Breuil–Kisin modules after BMS (finitely generated, `φ` invertible after inverting `E`), the structure sequence, `𝔖{1}` | §R07.4.15; F-crystals over one prism, `Vect^φ(𝔖)`, in PrismaticCohomologyPartIII §7.4; twists `A{n}` of every prism in PrismaticCohomologyPartII §§3.8–3.9 | the twist's Frobenius is misstated | edit E1 |
| 1. Rational versions (isogeny category, modules over the open disc `𝒪`) | §§R07.4.2, R07.4.6, R07.4.10 | yes | import |
| 1. Conventions for arbitrary Hodge–Tate weights; the `ι₀` (non-`φ`-twisted) normalisation | §R07.4.16 (`ι₁`, covariant; the scalar adapters `bkPeriodScalarAdapter` between `ι₀`- and `ι₁`-base changes; the `ι₀` Tate lattice as a Check); PrismaticCohomologyPartIII §7.25 (1) (linearised Frobenius between the two base changes) and (3) (effective exactly when all weights are `≤ 0`; dictionary with Kisin's contravariant modules) | the adapters and the effectivity criterion are general enough and are imported; the `ι₀`-normalised module as a named submodule of `W(C♭) ⊗ T`, its identification with Gao's module, the exact heights for weights in `[−a, b]` and the dictionary with ShortGRH's jumps are stated nowhere | new: T1 (only these) |
| 2. Breuil–Kisin module of a crystalline lattice: existence, uniqueness, functoriality | §R07.4.16 (BMS Theorem 4.4, all weights); §R07.4.12 (uniqueness of the finite-height lattice); PrismaticCohomologyPartIII §7.24 (1)–(2) | yes | import |
| 2. The same for a semistable lattice | §R07.4.13 (effective weights, contravariant, Kisin's finite height) | not covariant, not for all weights, no characterisation | edit E2 |
| 2. Dependence on the uniformiser and on the roots | PrismaticCohomologyPartIII §7.24 (4), crystalline only | the semistable case needs the `G_K`-structure of item 3 | new: T2 (semistable); crystalline imported |
| 3. Liu's `(φ, Ĝ)`-modules | none | — | new: T3 |
| 3. Gao's Breuil–Kisin `G_K`-modules | none | — | new: T4 |
| 3. Prismatic description, crystalline | PrismaticCohomologyPartIII §§7.21–7.25 (Bhatt–Scholze) | yes | import |
| 3. Prismatic description, semistable (log-prismatic F-crystals) | none; PrismaticCohomologyPartIV §8.20 owns the absolute log prismatic site, §§8.73–8.75 the Laurent F-crystals | the site may differ from Du–Liu's Definition 5.0.6 | new: T5; edit E3 if the sites differ |
| 3. Breuil's strongly divisible `S`-lattices in all weights `≤ p − 2` (Liu 2008) | §R07.4.18 (i) has the functor `𝔐 ↦ S ⊗_{φ,𝔖} 𝔐` in height `≤ 1` only; §§R07.4.31–R07.4.34 weight two with descent data; §R07.3.13 is Fontaine–Laffaille's `W(k)` theory. The *Scope and ownership* paragraph "Not built here" of FiniteFlatGroupsAndIntegralPadicHodgeTheory sends semistable strongly divisible modules in higher weights to LocalGaloisDeformationRings and EllipticCurveModularity (and its Part II), and none of them states them | the functor in height `≤ r` is a generalisation of §R07.4.18 (i); the classification is owned nowhere | edit E4; new: T9 |
| 4. Recognition statements | none | — | new: T6, T7, T8 |
| 5. Imperfect residue fields, relative bases, other Frobenius lifts and coefficient fields | none | — | recommended for a Part II (below) |

**Edits to existing roadmaps.** Each edit is made in the roadmap that owns the section, and this
roadmap cites the edited section. The design proposes them as edits to those roadmaps.

- **E1. FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.15.** The section says that in a basis
  the Frobenius of `𝔖{1}` is `x ↦ c_E E φ(x)`. It should say `x ↦ c_E E^{-1} φ(x)`, a simple pole,
  for a unit `c_E`. The section's own construction (dividing `Eφ_{𝔖{1}}` by `E`), §R07.4.16's
  Check `𝔖{1} ⊗ A_inf = A_inf{1} = μ^{-1}(ℤ_p(1) ⊗ A_inf)`, BMS Example 4.24 and Corollary 4.33
  all give the pole. Add a Check: `𝔖{1}` is not effective, and `𝔖{−1}` is effective of height
  exactly one.
- **E2. FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16.**
  - Extend the functor `T ↦ 𝔐(T)` from crystalline lattices to lattices in semistable
    representations of any Hodge–Tate weights: a finite free Breuil–Kisin module, unique, with a
    `φ`- and `G_∞`-equivariant identification `𝔐(T) ⊗_{𝔖,ι₁} W(C♭) ≅ T ⊗ W(C♭)`. The functor is
    compatible with `⊗` and sends `ℤ_p(1)` to `𝔖{1}`, with the height bounds of Convention 4.
  - Keep full faithfulness, the `B⁺_cris` comparison and the `D_cris` specialisations as clauses on
    crystalline lattices.
  - The sources give this generality: Kisin 2006, Proposition 2.1.5 and Lemma 2.1.15 (already in
    §§R07.4.12–R07.4.13); Liu 2010, Theorem 2.1.1 (p. 3); Gao 2023, Proposition 7.1.4 and
    Theorem 7.1.5 (p. 23), in covariant form.
  - The edit asserts no full faithfulness beyond the crystalline case. Restriction to `G_∞` is not
    full on semistable representations: the Kummer extension of `ℚ_p` by `ℚ_p(1)` attached to `π`
    is semistable and non-split, and it splits on `G_∞` because `π` has compatible `p`-power roots
    in `K_∞`. This is why item 3's refinements exist (Liu 2010, introduction, on the extra data a
    classification of `G_K`-stable lattices needs). The design adds this as a Check of E2.
- **E3. PrismaticCohomologyPartIV §8.20, conditional.** Du–Liu (Definition 5.0.6, p. 39) use
  bounded log prisms with integral log structure and an exact closed immersion. Covers are
  `(p, I)`-completely faithfully flat maps that induce an isomorphism on log structures, and Du–Liu
  Remark 5.0.7 records that this site is not Koshikawa's. §8.20 owns an integral absolute log
  prismatic site with the flat topology. The design compares the two definitions. If they differ,
  it adds Du–Liu's variant to §8.20, or a comparison of the two categories of F-crystals, so that T5
  is stated on a site the library owns.
- **E4. FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.18, R07.4.31 and *Scope and
  ownership*.** Strongly divisible lattices in weights `≤ p − 2` are partly owned already.
  §R07.4.31 constructs `Â_st` and the categories `′Mod^{k−1}`, `Mod^{k−1}_tor` and `Mod^{k−1}_0`
  (strongly divisible modules of weight `k ≤ p − 1`). It also has `Mod^{k−1}_cris`, whose
  monodromy satisfies `N(M) ⊆ I_N M`. §R07.4.33 has `T_st` with tame descent data. The edits:
  - (a) §R07.4.18 (i) states the functor `𝔐 ↦ S ⊗_{φ,𝔖} 𝔐` from height `≤ 1` to `BT^φ_{/S}`.
    Generalise it where it stands: for `0 ≤ r ≤ p − 2` the same construction, with `Fil^r` and
    `φ_r = p^{−r}φ`, is an exact, fully faithful functor from Kisin modules of height `≤ r` to
    §R07.4.31's `Mod^r_0`. Sources: Liu 2008, Proposition 3.3.1 and Corollary 3.3.2. Proposition
    3.3.1 records that Breuil and Kisin proved the case `r = 1`.
  - (b) §R07.4.31: beside `Mod^{k−1}_cris`, add the semistable variant. Its monodromy only
    satisfies `N(M) ⊆ M`, and `T_st(M) = Hom(M, Â_st)` is a `G_K`-stable lattice in `V_st`.
    Sources: Liu 2008, Definition 2.3.3 and Proposition 2.3.4, after Breuil.
  - (c) The paragraph "Not built here" sends "semistable strongly divisible modules in higher
    weights" to LocalGaloisDeformationRings and EllipticCurveModularity with its Part II. None of
    them states them (searched on main). Change the clause so the classification goes to this
    roadmap's T9.

No other section needs to change. In particular §§R07.4.36–R07.4.40 (coefficients, after Kisin
2009, with `k` finite and `p ≠ 2`) are not needed here: an `O`-lattice is a `ℤ_p`-lattice with an
`O`-action, and the functor carries the action.

**What this roadmap owns.** T1–T9 below, with their definitions:

- the `ι₀`-normalised covariant Breuil–Kisin module;
- `(φ, Ĝ)`-modules over Du–Liu's prismatic ring `A^{(2)}_st` and over Liu's ring `R̂`;
- Breuil–Kisin `G_K`-modules;
- log-prismatic F-crystals of finite height on `(O_K)_{Δ,log}` as a category;
- the classification of lattices by strongly divisible `S`-lattices in weights `≤ p − 2` (the
  categories themselves are §R07.4.31's, after E4);
- the recognition criteria.

**Boundaries.** These are imported, never restated:

- Breuil–Kisin–Fargues modules and Fargues' classification: AInfCohomology §§AI.2.1–AI.2.3.
- Kisin's construction, finite height and the full faithfulness theorems: R07.4.10–R07.4.14.
- `p`-divisible groups, finite flat group schemes and descent data: R07.4.17–R07.4.35.
- The crystalline prismatic equivalence: PrismaticCohomologyPartIII §7.22.
- Wach and Kisin–Ren modules: R07.4.26. Liu 2018, Theorem 1.0.2, recovers the Wach module from the
  `(φ, Ĝ)`-module when `K = K₀`; the design may state it as a Check of T3 citing R07.4.26.
- `(φ, Γ)`-modules and their overconvergence: PhiGammaModulesAndIwasawaCohomology §1.3.
- Deformation rings: LocalGaloisDeformationRings.

Torsion `(φ, Ĝ)`-modules (Caruso–Liu) and limits of torsion representations (Gao 2023,
Appendix B) are out of scope.

**Item 5: recommended for a Part II, `BreuilKisinModulesPartII`.** The design decides. The
reasons:

- The relative and imperfect-residue-field theory needs suppliers that nothing here needs: Brinon's
  relative crystalline period rings and relative crystalline representations, Kim's relative
  Breuil `S`-modules with connection, and completed prismatic F-crystals on smooth formal schemes.
- Cais–Liu changes the frame itself, with `φ(u) = f(u)` and coefficients in `O_F`. Uniqueness of
  the Kisin module fails in that generality (Cais–Liu Example 3.3.7), and full faithfulness needs
  extra hypotheses (Cais–Liu Theorem 1.0.2), so FiniteFlatGroupsAndIntegralPadicHodgeTheory's
  classical sections are not literally special cases of uniform general statements.
- No consumer needs item 5.

The deferred statements, with locators:

- Brinon–Trihan 2008, for a residue field with a finite `p`-basis: Definition 4.16 (p. 156), Kisin
  modules whose reduction modulo `u` carries a connection; Corollary 4.18 (p. 157), Kisin's fully
  faithful functor on crystalline representations with non-negative weights; Theorem 5.10
  (p. 161), `p`-divisible groups (`p > 2`); Theorem 6.10 (p. 169), crystalline representations of
  weights `{0, 1}` come from `p`-divisible groups.
- Gao, *Integral p-adic Hodge theory in the imperfect residue field case*: Theorem 1.1.3
  (= Theorem 4.4.4, p. 2), a fully faithful functor from integral semistable representations to
  Breuil–Kisin `G_K`-modules; Theorem 1.1.5 (= Theorem 6.3.3, p. 2), `p`-divisible groups and
  minuscule Breuil–Kisin modules with connection.
- Kim 2015: Theorem 1 (= Theorem 3.5) and Corollary 3 (= Corollary 6.3.1, p. 2), the relative
  classification of `p`-divisible groups, `p > 2`.
- Liu–Moon 2020: Theorem 1.2 (p. 2), crystalline representations of weights `[0, 1]` over relative
  bases come from `p`-divisible groups when `e < p − 1`.
- Du–Liu–Moon–Shimizu 2024: Definition 1.1 (= Definition 3.16), Theorem 1.2 (= Theorem 3.29, p. 2)
  and Theorem 1.3 (= Theorem 3.46, p. 3), completed prismatic F-crystals and crystalline local
  systems; Definition 4.1 (p. 32), quasi-Kisin modules.
- Cais–Liu 2016: Theorems 1.0.1–1.0.2 (p. 2) and Theorem 1.0.3 (p. 3), F-crystalline
  representations and other lifts of Frobenius.

## Final targets

T1–T9 are this roadmap's. E1–E4 above are statements of other roadmaps and are not repeated here.
Locators are to the versions read (see Sources): arXiv versions, the authors' own versions of
Kisin 2006 and Liu 2008, and the published Brinon–Trihan. Theorem numbers are the papers' own.
Pages are printed pages; none is given for Kisin 2006 or Liu 2008, whose published pagination
differs from the authors' versions.

**T1. The `ι₀` normalisation and the height–weight dictionary (conventions).**

- *Imported, not restated.* The maps `ι₀, ι₁` and the scalar adapters between `ι₀`- and
  `ι₁`-base changes are §R07.4.16 (`kisinPeriodScalarMaps`, `bkPeriodScalarAdapter`); its Checks
  already compute the `ι₀` Tate lattice and `θ(ι₀(E)) = 0 ≠ θ(ι₁(E))`. The linearised Frobenius
  between the two base changes and the criterion "effective exactly when all weights are `≤ 0`"
  are PrismaticCohomologyPartIII §7.25 (1) and (3).
- *Definition.* For a lattice `T` in a crystalline representation, and in a semistable one after
  E2, `𝔐₀(T) ⊂ W(C♭) ⊗ T` is the image of `𝔐(T)` under the identification of §R07.4.16 followed by
  `φ_{W(C♭)}^{-1} ⊗ 1`, that is, the `ι₀`-side of the scalar adapter. It is an
  `ι₀(𝔖)`-submodule.

Prove:

- (a) `𝔐₀(T)` is fixed by `G_∞` and finite free of rank `rk T`. That it spans `W(C♭) ⊗ T`, and
  that `A_inf ⊗_{ι₀} 𝔐₀(T)` and `A_inf ⊗ T` agree after inverting `φ^{-1}(μ)`, are §R07.4.16's
  comparisons carried across by its scalar adapter. T1 cites them from there and does not restate
  them.
- (b) It is Gao's Breuil–Kisin module of `T`: Gao 2023, Definition 1.1.5 (p. 2) and
  Proposition 7.1.4 (p. 23), where `T = (𝔐̂ ⊗ W(Fr R))^{φ=1}`.
- (c) Exact heights, with `HT(χ) = +1`: weights in `[−a, b]` (`a, b ≥ 0`) give
  `E^b φ(𝔐₀) ⊆ 𝔐₀` and `E^a 𝔐₀ ⊆ 𝔖·φ(𝔐₀)`. `𝔐₀(T^∨)` is the `𝔖`-dual of `𝔐₀(T)` with the
  inverse transpose Frobenius. The case `b = 0` is the imported effectivity criterion.
- (d) The dictionary in one place, for crystalline and semistable lattices:
  - `𝔐₀(T)` against Kisin's contravariant module of §R07.4.13, the module whose `V_𝔖` is `T^∨`;
  - `𝔐₀(T)` against BMS's `ι₁` module `𝔐(T)`;
  - ShortGRH's jumps against Hodge–Tate weights: a jump is minus a weight.

  PrismaticCohomologyPartIII §7.25 (3) gives the first item for crystalline lattices of weights
  `≤ 0`, and T1 cites it there.

Sources: BMS Theorem 4.4 (p. 33), Lemma 4.26 (p. 41), Example 4.24 (p. 41), Corollary 4.33
(p. 44); Gao 2023 §1.4 (p. 6) and Remark 1.1.6 (p. 2) on the twisted and untwisted forms.

*Checks.*

- `T = ℤ_p(−1)`: `φ(e) = c E e`, so `(a, b) = (1, 0)`: effective, height one.
- `T = ℤ_p(1)`: `φ(e) = c E^{-1} e`, so `(a, b) = (0, 1)`.
- `T = ℤ_p(1) ⊕ ℤ_p(−1)`: both bounds of (c) are attained, with `a = b = 1`.
- `ℤ_p(1)` has weight `+1` and ShortGRH jump `−1`.

**T2. Dependence on the uniformiser and on the roots, semistable lattices.** Let `T` be a lattice
in a semistable representation, and let `(π, π♭)`, `(π′, π′♭)` be two choices. Prove:

- (a) There is a `φ`- and `G_K`-equivariant isomorphism
  `W(R) ⊗_{φ,𝔖_π} 𝔐_π(T) ≅ W(R) ⊗_{φ,𝔖_{π′}} 𝔐_{π′}(T)`. The `G_K`-actions are those of T3 or T4.
  It descends to the smaller rings of Liu's refinement, `S̃_{π,π′}` in general and `S_{π,π′}` for
  crystalline `T`. Liu 2018, Theorem 1.0.1 (p. 2) and Theorem 2.2.1.
- (b) The lattices built from `𝔐_π(T)` inside `D_st(V)` and inside `D_dR(V)` do not depend on the
  choice. Liu 2018 §§4.1–4.2; for the lattice `φ*𝔐/Eφ*𝔐 ⊂ D_dR`, Gao 2023, Proposition 7.1.11
  (p. 26) and Theorem 7.3.4.
- (c) (Gee) `T` is a lattice in a semistable representation with non-negative weights in Gao's
  convention if and only if `T` has finite `E`-height for every choice `(π, π♭)`. Gao 2023,
  Theorem 7.3.1 (p. 27).

The crystalline case of (a) after base change to `A_inf` is PrismaticCohomologyPartIII §7.24 (4)
and is imported.

*Checks.* For `T = ℤ_p(1)` both sides are `A_inf{1}`. The choice of roots alone (`π′ = π`,
`π′♭ = ε^a π♭`) is the case `g ∈ G_K` of the `G_K`-action.

**T3. Liu's `(φ, Ĝ)`-modules.**

- *Definitions.*
  - Du–Liu (Definition 3.3.2, p. 23): a Kisin module of height `h`, with a semilinear
    `Ĝ = Gal(K_{∞,p^∞}/K)`-action on `A^{(2)}_st ⊗ 𝔐` that commutes with `φ`, fixes `𝔐` under
    `H_K` and is trivial modulo `I₊`.
  - Liu (Definition 2.2.3, p. 5): the same over `R̂ ⊂ W(R)`.
  - The comparison `φ(A^{(2)}_st) ⊆ R̂` makes every prismatic `(φ, Ĝ)`-module a classical one
    (Du–Liu §3.3).
- *Theorem.* `𝔐̂ ↦ T̂(𝔐̂) = Hom_{A^{(2)}_st, φ}(A^{(2)}_st ⊗ 𝔐, A_inf)` is an anti-equivalence from
  `(φ, Ĝ)`-modules of height `h` to `G_K`-stable lattices in semistable representations with
  Hodge–Tate weights in `[0, h]`, in the source's convention. Du–Liu Theorem 3.3.3 (p. 23); Liu
  2010, Theorem 2.3.1 (p. 5), for `p ≥ 3` over `R̂`.
- *Crystalline criterion.* `T̂(𝔐̂)` is crystalline if and only if `τ(𝔐) ⊆ A^{(2)} ⊗ 𝔐` for the
  chosen generator `τ`. Du–Liu Corollary 3.3.4 (p. 24).
- *All weights.* State all Hodge–Tate weights by twisting, in the T1 conventions.

**T4. Gao's Breuil–Kisin `G_K`-modules.**

- *Definition.* A finite free Breuil–Kisin module `𝔐` with a continuous `W(R)`-semilinear
  `G_K`-action on `𝔐̂ = W(R) ⊗_{ι₀} 𝔐` that commutes with `φ`, such that `𝔐 ⊆ 𝔐̂^{G_∞}` and
  `𝔐/u𝔐 ⊆ (𝔐̂/W(𝔪_R)𝔐̂)^{G_K}`. Gao 2023, Definition 1.1.8 (p. 2) and Definition 7.1.1 (p. 23);
  the equivalent condition of Lemma 7.1.2.
- *Theorems.*
  - (a) `T_{W(R)}(𝔐̂) = (𝔐̂ ⊗ W(Fr R))^{φ=1}` is rank-preserving, exact and fully faithful on the
    weak category of Definition 7.1.3: Proposition 7.1.4 (p. 23).
  - (b) It is an equivalence onto `G_K`-stable lattices in semistable representations:
    Theorem 7.1.7 (p. 24) for non-negative weights; Theorem 1.1.11 (p. 3) for all weights, by
    twisting.
  - (c) The crystalline criterion `(τ − 1)(𝔐) ⊆ t·W(𝔪_R) ⊗ 𝔐`: Proposition 7.1.10 (p. 25).
  - (d) The de Rham lattice `φ*𝔐/Eφ*𝔐 ⊆ (φ*𝔐̂/Eφ*𝔐̂)^{G_K}`: Proposition 7.1.11 (p. 26).
- *Classification of finite `E`-height representations.* `T` has finite `E`-height if and only if
  `V|_{G_{K_m}}` extends to a semistable `G_K`-representation with non-negative weights:
  Theorem 1.1.16 (= Theorem 6.2.4, p. 4). Theorem 7.1.5 (p. 23) uses it; see Risk 1.
- *Comparison with T3.* The design states which comparison it can prove: both categories are
  equivalent to the same lattices, so there is a composite equivalence. Gao §7.2 announces a direct
  specialisation in a separate paper and does not prove it.

**T5. Semistable lattices as log-prismatic F-crystals.**

- *Theorem.* The category of prismatic F-crystals of height `h` in finite locally free
  `O_Δ`-modules on the absolute logarithmic prismatic site of `(Spf O_K, O_K ∖ {0})` is equivalent
  to the category of lattices in semistable representations with Hodge–Tate weights in `[0, h]`
  (source convention). Du–Liu Theorem 5.0.18 (p. 44), on the site of Definition 5.0.6 (p. 39); see
  E3.
- *Evaluations.*
  - At the Breuil–Kisin log prism (PrismaticCohomologyPartIV §8.20, *Checks*) the crystal gives the
    Breuil–Kisin module of E2.
  - On `(𝔖, (E)) → (A^{(2)}_st, (E))` it gives the `(φ, Ĝ)`-module of T3 (Du–Liu §§3.3 and 5).
- *Restriction.* On crystalline lattices T5 restricts to PrismaticCohomologyPartIII §7.22, which is
  imported.

**T6. Recognition at the level of `A_inf`.** Let `T` be a lattice in a crystalline representation
`V`. Let `M(T) = 𝔐(T) ⊗_{𝔖,ι₁} A_inf ⊆ T ⊗ A_inf[1/μ]`, embedded by BMS Lemma 4.26 (p. 41). Prove
that `M(T)` is the set of `x ∈ T ⊗ A_inf[1/μ]` such that `(1 ⊗ φ^n)(x)` lies in
`D_dR(V) ⊗_K B⁺_dR ⊂ T ⊗ B_dR` (through `θ`) for every `n ≥ 0`.

- *Equivalent form.* `x` lies in `M(T)` if and only if `⟨(1 ⊗ φ^n)(x), λ⟩ ∈ B⁺_dR` for every
  `G_K`-equivariant `λ : T → B_dR` and every `n ≥ 0`.
- *The `ι₀` form.* For `A_inf ⊗_{ι₀} 𝔐₀(T)` (T1) the same holds with `φ^{-1}(μ)` in place of `μ`
  and `n ≥ 1`.

Sources:

- BMS Proposition 4.34 (p. 44): under Fargues' equivalence `M(T)` corresponds to
  `(T, D_dR(V) ⊗ B⁺_dR)`.
- BMS Theorem 4.28 (p. 42) and its proof (p. 43), which shows `N = ⋂_{r≥0} φ^{-r}(μ)^{-1} N`.
- BMS Lemma 3.23 (p. 27): `⋂_r (μ/φ^{-r}(μ)) A_inf = μ A_inf`.
- Bhatt–Scholze Proposition 5.3 (p. 16), imported as PrismaticCohomologyPartIII §7.14 (2)–(3).

The semistable case is a design question. The de Rham lattice is the same, and Gao 2023
Proposition 7.1.11 is the relevant input. The design states it only if a source or a proof
supports it.

*Checks.*

- For `T = ℤ_p(1)`: `x = μ^{-1}ε` satisfies all the conditions, and `(μφ^{-1}(μ))^{-1}ε` fails at
  `n = 1`.
- For `T = ℤ_p` the set is `A_inf`, by Lemma 3.23.

**T7. Recognition at the level of `𝔖`.** Let `T` be a lattice in a crystalline representation, or
a semistable one after E2. Let `ι ∈ {ι₀, ι₁}`, and let `𝔐_ι(T)` be `𝔐₀(T)` or `𝔐(T)` accordingly.
Let `N ⊂ W(C♭) ⊗ T` be an `ι(𝔖)`-submodule such that:

- (i) `N` is fixed by `G_∞`;
- (ii) `(φ ⊗ 1)(N) ⊆ 𝔖[1/E]·N`;
- (iii) `N` is free of rank `rk T` over `𝔖`.

Then the following hold.

- (a) If `A_inf·N = A_inf·𝔐_ι(T)`, then `N = 𝔐_ι(T)`.
- (b) If `W(C♭)·N = W(C♭) ⊗ T` and `E^m N ⊆ 𝔖·φ(N)` for some `m` (finite height in both
  directions), then `N = 𝔐_ι(T)`.

Proof ingredients:

- By (iii) and spanning, `𝒪_ℰ ⊗ N` is an étale `φ`-module whose realisation maps isomorphically
  onto `T|G_∞`. By Fontaine's equivalence (§R07.4.5) it is the étale module of `T|G_∞`, so
  `N ⊂ 𝒪_ℰ ⊗ 𝔐_ι(T)`.
- For (a): `𝒪_ℰ ∩ A_inf = 𝔖` (§R07.4.1, where `𝔖^ur = 𝒪̂_{ℰ^ur} ∩ W(R)`) gives `N ⊆ 𝔐_ι(T)`.
  The inclusion matrix is invertible over `A_inf`, so its determinant is a unit of `𝔖`, since
  `𝔖 → A_inf` is local.
- For (b): uniqueness of the finite-height lattice in an étale module, after a common twist that
  makes both lattices effective. This is §R07.4.12 (1), from the identity case of Kisin 2006,
  Proposition 2.1.12, together with Lemma 2.1.15. Only the identity case is needed. §R07.4.11
  records that the printed proof of the general case has a gap, repaired later by Kisin, and
  uses the repaired argument. Further sources: the proof of BMS Theorem 4.4 (p. 33); Gao 2023,
  Definition 7.1.1 (4) and Proposition 7.1.4.

*Checks.*

- `u^k 𝔐_ι(T)` satisfies (i)–(iii) and `W(C♭)`-spanning, but not the hypothesis of (a), and not
  that of (b) for `k ≥ 1`: the cokernel of its linearised Frobenius contains `𝔖/u^{(p−1)k}`, which
  no power of `E` kills. So `φ`-stability up to `E` does not recognise the Breuil–Kisin module.
- (iii) is needed. Let `v ∈ A_inf` be a `G_∞`-fixed `p`-th root of `ι(u)`: `[π♭^{1/p}]` for
  `ι₀`, `[π♭]` for `ι₁`. Then `φ(v) = ι(u)`, and `N = 𝔐_ι(T) + v·𝔐_ι(T)` satisfies (i), (ii) and
  `A_inf·N = A_inf·𝔐_ι(T)`. But `N` has rank `2·rk T` over `𝔖`, so `N ≠ 𝔐_ι(T)`.

**T8. The ShortGRH quasi-Kisin modules on a uniformiser chart.** This uses the objects of
ShortGRH/CrystallineRepresentationsAndKisinModules (open PR #3533, head `0310cfa`; the sections
are numbered the same on main).

- *Setting.*
  - `K/ℚ_p` finite, and the Kummer chart of a uniformiser of §7.6, with `Γ = Γ′ = G_K`.
  - `O` the coefficients of §5.6, and `L` a `G_K`-stable `O`-lattice with a continuous crystalline
    action.
  - `M(L)` and `N(L)` as in §5.6: `N(L)` consists of the elements of `M(L)` on which every form
    takes values in the value field `𝒦₀`.
- *Statement.*
  - `N(L) = 𝔐₀(L)`, the T1 module of `L` viewed as a `ℤ_p`-lattice, with the `O`-action carried by
    functoriality. `M(L) = A_inf·𝔐₀(L)`.
  - The identification is covariant in `L`, with no Tate twist and no dual. The chart ring `S` is
    `ι₀(𝔖)`, and the chart's `E` is a unit multiple of `ι₀(E(u))` (§7.6 (b)).
  - The inclusion `E^{a(L)} φ(N(L)) ⊆ N(L)` of §5.8 (h) is T1 (c) for weights in `[−a, a]`. The
    reverse inclusion `E^{a(L)} N(L) ⊆ 𝔖·φ(N(L))`, which §5.8 does not state, follows.
- *Proof route.*
  - (α) `N(L)` is fixed by `G_∞`. `𝒦₀` is generated over `K` by `S` and `S_B`, which `G_∞` fixes,
    so `gx − x` is killed by every form. §5.8 (e) with `δ = 0` and the `G_K`-stability of `M(L)`
    (§5.9 (c)) then give `gx = x`.
  - (β) The forms are the `G_K`-equivariant maps `L → B_dR` (§5.9 (a)). These are the elements of
    `D_dR(V^∨)`, so the conditions defining `M(L)` are those of T6 in its `ι₀` form, and
    `M(L) = A_inf·𝔐₀(L)`.
  - (γ) T7 (a), with §5.8 (c) and (i).
- *What ShortGRH lacks for this identification.* (β), that is, T6, and the lemma (α). Nothing in
  its statements contradicts the identification. It concerns the uniformiser chart only; a general
  Kummer chart of §2.1 (`Γ′ ≠ G_K`, `θ(z)` a uniformiser of `K_Γ`) is not covered.

*Checks.*

- `L = ℤ_p(1)`: `N(L) = 𝔖{1}`, and `φ(N(L)) ⊄ N(L)`, as §5.6 observes.
- `L = ℤ_p`: `N(L) = S`.
- The localised module `𝒩(L)` of ShortGRH/SelmerBoundsForAnticyclotomicTwists §3.3a should be
  `𝔐₀(L) ⊗_𝔖 𝔖[φ^a(E)^{-1} : a ≥ 0]`. The design checks this against that section's definition
  before stating it.

**T9. Strongly divisible `S`-lattices in weights `≤ p − 2` (Breuil's conjecture).** Let
`p > 2` and `0 ≤ r ≤ p − 2`. Use Liu's conventions, which are R07.4's: contravariant functors
(Liu 2008, Convention 2.1.1), and filtrations with `Fil⁰ = D`, which give Hodge–Tate weights in
`{0, …, r}` with `HT(χ) = +1`.

- *Imported.* `S`, `Fil^i S`, `φ_i` and `N` on `S` from §R07.4.1. `Â_st` and the categories of
  weight `r + 1` from §R07.4.31, with the semistable variant of E4 (b). The functor
  `𝔐 ↦ S ⊗_{φ,𝔖} 𝔐` in height `≤ r` from §R07.4.18 after E4 (a). Kisin's contravariant
  finite-height module of a lattice from §§R07.4.12–R07.4.13.
- *Bridge to Breuil–Kisin modules.* Inside `S ⊗_{W(k)} D`, a quasi-strongly divisible lattice of
  weight `r` is a finite free `φ`-stable `S`-lattice `𝓜` with `φ(Fil^r 𝓜) ⊆ p^r 𝓜`. Liu 2008,
  Definition 2.3.3, calls it strongly divisible when moreover `N(𝓜) ⊆ 𝓜`. Let `T` be a
  `G_∞`-stable lattice in a semistable representation with weights in `{0, …, r}`, and `𝔐` its
  Kisin module.
  - `S ⊗_{φ,𝔖} 𝔐` is the unique quasi-strongly divisible lattice realising `T`. This gives an
    anti-equivalence between quasi-strongly divisible lattices of weight `r` and `G_∞`-stable
    lattices in such representations.
  - The lattice is strongly divisible exactly when `T` is `G_K`-stable.
  - Sources: Liu 2008, Lemma 3.3.4, Proposition 3.4.6, Lemma 3.4.7 and Theorem 3.5.4.
- *Theorem (Breuil's conjecture).* `𝓜 ↦ T_st(𝓜)` is an anti-equivalence from strongly divisible
  lattices of weight `r` to `G_K`-stable lattices in semistable representations with Hodge–Tate
  weights in `{0, …, r}`. Liu 2008, Theorem 2.3.5 (the main theorem); full faithfulness is
  Corollary 3.5.2.
- *Further input.* Breuil's equivalence between weakly admissible filtered `(φ, N)`-modules over
  `K` and filtered `(φ, N)`-modules over `S`, compatible with `V_st` (Liu 2008, Theorem 2.2.1,
  after Breuil). A search on main found no owner. T9 states it unless the design finds one.

*Checks.*

- `r = 0` is Breuil's case (Liu 2008, Remark 2.3.2 (1)). All weights are `0`, so the
  representations are unramified.
- `r = 1`, `T = T_p(G)` for a `p`-divisible group `G` over `O_K`: the strongly divisible lattice
  is the Dieudonné crystal `𝔻(G)(S)` of §R07.4.18 (ii), with Breuil's `N`. Its `T_cris` is `T_p(G)`
  by §R07.4.19, consistently with the contravariance.
- `p = 2` and `r = p − 1` are outside the theorem. `φ_r = p^{−r}φ` is defined on `Fil^r S` only
  for `r ≤ p − 1`, and the theorem assumes `r ≤ p − 2`.

The version read is the author's (Sources); the design checks the Compositio numbering.

## Suppliers

All are on main and earlier in the merge order (`merge-order/ORDER.txt` position in brackets).

- **FiniteFlatGroupsAndIntegralPadicHodgeTheory** [73]:
  - *Conventions* (Breuil–Kisin and Hodge–Tate);
  - §§R07.4.1–R07.4.5 (rings, finite-height modules, field of norms, Fontaine's equivalence);
  - §§R07.4.6, R07.4.10–R07.4.14 (Kisin's construction, full faithfulness, finite-height
    lattices, semistable finite height, Breuil's conjecture of full faithfulness);
  - §R07.4.15 (after E1), §R07.4.16 (after E2), §R07.4.18 (Breuil's `S`-modules, after E4 (a)),
    §R07.4.19 (`T_cris` of a Breuil module), §R07.4.31 (`Â_st` and the strongly divisible
    categories, after E4 (b)), §R07.4.33 (`T_st`); §§R07.P2, R07.P5.
- **AInfCohomology** [89]: §§AI.2.1–AI.2.3 (Breuil–Kisin–Fargues modules, Fargues'
  classification); §AI.7.1 (flatness and faithful flatness of `𝔖 → A_inf`, `φ_𝔖` finite free).
- **PrismaticCohomology** [90] §§0.73–0.76 (Breuil–Kisin prism) and **PrismaticCohomologyPartII**
  [91] §§3.8–3.9 (Breuil–Kisin twists).
- **PrismaticCohomologyPartIII** [92]: §§7.4 (F-crystals over a prism), 7.12 (Breuil–Kisin and
  `A_inf` prisms, `u ↦ [π♭]^p`), 7.13–7.14, 7.21–7.25.
- **PrismaticCohomologyPartIV** [144]: §8.7 (log prisms); §8.20 (absolute log prismatic site, after
  E3; its *Checks* give the Breuil–Kisin log prism as a cover); §8.58 (Breuil–Kisin cohomology over
  the Breuil–Kisin prelog prism).
- **PadicPeriodRings** [24]: §§1, 3, 4.1–4.3 (`A_inf`, `A_cris`, `B_cris`, `B_st`, `B_dR`, the
  period functors and the crystalline and semistable predicates).
- **PadicHodgeTheory** [133]: §0.5 (semistable periods), §0.6 (Breuil's completed semistable ring),
  §3.5 (crystalline and semistable classification).
- **PadicLocalLanglandsForGL2Qp** [35] §0.2 (Colmez–Fontaine, through R07.3.3).
- **NoncommutativeAndEquivariantIwasawa** [32] §F.6 stages 1–2 (Cohen-ring étale equivalence).
- **PhiGammaModulesAndIwasawaCohomology** [34] §1.3 (overconvergence), and
  **LocallyAnalyticRepresentationsOfLocalGroups** [274] (locally analytic vectors). Both are needed
  only if T4's classification of finite `E`-height representations is planned here (Risk 1).
- **Mathlib**: `PreTilt`, `WittVector.fontaineTheta`, `BDeRhamPlus`, `BDeRham`, `PowerSeries`,
  `Polynomial.IsEisensteinAt`.

The roadmap goes after PrismaticCohomologyPartIV [144], or after
LocallyAnalyticRepresentationsOfLocalGroups [274] if Theorem 6.2.4 of Gao is planned here.

## Consumers

- **ShortGRH/CrystallineRepresentationsAndKisinModules** (main; PR #3533). It would take its
  definition from T8 and T1:
  - §5.6 and the overview would say that `N(L)` is the Breuil–Kisin module on a uniformiser chart;
  - §7.6 would cite T8;
  - "Not owned here" would cite this roadmap instead of R07.4.2 and R07.4.16.
- **ShortGRH/SelmerBoundsForAnticyclotomicTwists** (main; PR #3533), §3.3a: the localised module
  `𝒩(L)` (T8 *Checks*).
- Candidate later consumers: HilbertModularVarietiesAndShimuraCurves [174],
  AutomorphicGaloisRepresentations [179], HeckeStacksAndLocalShtukas [201] and
  LocalGaloisDeformationRingsPartII [384]. Each cites §R07.4.13 for semistable lattices today and
  could take T2–T5 from here. LocalGaloisDeformationRings [94] and FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII [142]
  come before this roadmap and keep their R07.4 citations.
- The Part II recommended above.

## Sources

Keys are those of `packages/BreuilKisinModules/sources.toml`. Every text was read through the
sources service: the arXiv versions; the authors' versions of Kisin 2006 (a copy the operator
holds) and of Liu 2008 (the author's page); Brinon–Trihan from Numdam. The design checks numbering
against the published versions before citing those.

| Key | Work | Licence / status | Locators used |
|---|---|---|---|
| `BMS2018` | Bhatt–Morrow–Scholze, *Integral p-adic Hodge theory*, Publ. Math. IHÉS 128 (2018); arXiv:1602.03148v3 | open repository; read | Lemma 3.23 (p. 27); Definition 4.1, Example 4.2 (p. 31); Proposition 4.3 (p. 32); Theorem 4.4 (p. 33); Example 4.24, Lemma 4.26 (p. 41); Theorem 4.28 (p. 42; proof p. 43); Corollary 4.33, Proposition 4.34 (p. 44) |
| `BhattScholze2023` | Bhatt–Scholze, *Prismatic F-crystals and crystalline Galois representations*, arXiv:2106.14735v2 | open repository; read | Theorem 1.2 (= 5.6); Theorem 1.3 (= 7.9, p. 3); Proposition 5.3 (p. 16); Remark 7.12 |
| `Liu2010` | T. Liu, *A note on lattices in semi-stable representations*, Math. Ann. 346 (2010), 117–138; arXiv:0709.4523v1 | open repository; read (arXiv v1; published numbering unchecked) | Theorem 2.1.1 (p. 3); Lemma 2.2.1 (p. 4); Definition 2.2.3, Theorem 2.3.1 (p. 5) |
| `Liu2018` | T. Liu, *Compatibility of Kisin modules for different uniformizers*, J. reine angew. Math. 740 (2018), 1–24; arXiv:1302.1888v1 | open repository; read | Theorems 1.0.1, 1.0.2 (p. 2); Theorem 2.2.1; §§4.1–4.2 |
| `Gao2023` | H. Gao, *Breuil–Kisin modules and integral p-adic Hodge theory* (appendices by Ozeki, and with Liu), arXiv:1905.08555v6 | open repository; read | Definition 1.1.5 (p. 2); Theorem 1.1.11 (p. 3); Theorem 1.1.16 (= 6.2.4, p. 4); §1.4 (p. 6); Definition 7.1.1, Proposition 7.1.4, Theorem 7.1.5 (p. 23); Theorem 7.1.7 (p. 24); Proposition 7.1.10 (p. 25); Proposition 7.1.11 (p. 26); Theorem 7.3.1 (p. 27); Appendix B |
| `DuLiu2026` | H. Du, T. Liu, *A prismatic approach to (φ, Ĝ)-modules and F-crystals*, J. Eur. Math. Soc. 28 (2026); arXiv:2107.12240v3 | open repository; read | Definition 3.3.2, Theorem 3.3.3 (p. 23); Corollary 3.3.4 (p. 24); Definition 5.0.6 (p. 39); Theorem 5.0.18 (p. 44) |
| `CaisLiu2016` | B. Cais, T. Liu, *On F-crystalline representations*, Doc. Math. 21 (2016); arXiv:1502.01604v1 | open repository; read | Theorems 1.0.1, 1.0.2 (p. 2); Theorem 1.0.3 (p. 3) |
| `LiuMoon2020` | T. Liu, Y. S. Moon, Algebra Number Theory 14 (2020); arXiv:1902.06546v4 | open repository; read | Theorem 1.2 (p. 2) |
| `DuLiuMoonShimizu2024` | Du–Liu–Moon–Shimizu, *Completed prismatic F-crystals and crystalline ℤ_p-local systems*, Compositio; arXiv:2203.03444v2 | open repository; read | Definition 1.1 (= 3.16); Theorems 1.2 (= 3.29, p. 2), 1.3 (= 3.46, p. 3); Definition 4.1 (p. 32) |
| `Kim2015` | W. Kim, *The relative Breuil–Kisin classification of p-divisible groups and finite flat group schemes*, arXiv:1201.0121v4 | open repository; read | Theorem 1 (= 3.5); Corollary 3 (= 6.3.1, p. 2) |
| `GaoImperfect` | H. Gao, *Integral p-adic Hodge theory in the imperfect residue field case*, arXiv:2007.06879v2 | open repository; read | Theorems 1.1.3 (= 4.4.4), 1.1.5 (= 6.3.3) (p. 2) |
| `Liu2007` | T. Liu, *Torsion p-adic Galois representations and a conjecture of Fontaine*, Ann. Sci. ÉNS 40 (2007) | paywalled; `uncertified`, cited by locator | Theorem 3.2.2 (as cited by Liu 2010, proof of Lemma 3.1.2) |
| `Kisin2006` | M. Kisin, *Crystalline representations and F-crystals*, Progr. Math. 253 (2006) | operator-local copy of the author's version; read | Proposition 2.1.5, Proposition 2.1.12, Corollary 2.1.14, Lemma 2.1.15 (the numbering FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.11–R07.4.14 uses) |
| `Liu2008` | T. Liu, *On lattices in semi-stable representations: a proof of a conjecture of Breuil*, Compositio Math. 144 (2008), 61–88 | author's page; read (author's version; published numbering unchecked) | Convention 2.1.1; Theorem 2.2.1; Remark 2.3.2; Definition 2.3.3; Proposition 2.3.4; Theorem 2.3.5 (main theorem); Proposition 3.3.1; Corollary 3.3.2; Lemma 3.3.4; Proposition 3.4.6; Lemma 3.4.7; Corollary 3.5.2; Theorem 3.5.4 |
| `BrinonTrihan2008` | O. Brinon, F. Trihan, *Représentations cristallines et F-cristaux : le cas d'un corps résiduel imparfait*, Rend. Sem. Mat. Univ. Padova 119 (2008), 141–172 | open repository (Numdam); read | Definition 4.16 (p. 156); Corollary 4.18 (p. 157); Theorem 5.10 (p. 161); Theorem 6.10 (p. 169) (Part II) |

## Risks

1. **A foundation far above the library: Gao's Theorem 6.2.4.**
   - The theorem (finite `E`-height if and only if potentially semistable) is proved with
     overconvergent `(φ, τ)`-modules (Gao–Liu, Gao–Poyeton) and locally analytic vectors in period
     rings (Berger–Colmez). No roadmap owns `(φ, τ)`-modules.
   - Locally analytic vectors are owned by LocallyAnalyticRepresentationsOfLocalGroups, which is at
     position 274.
   - Gao's Theorem 7.1.7 uses 6.2.4 (through Theorem 7.1.5) for the semistability of
     `T_{W(R)}(𝔐̂)`.
   - The design either plans that foundation, places the roadmap after position 274, or proves T4
     (b) through T3 and moves Theorem 6.2.4 and Gee's T2 (c) to the Part II.
2. **Liu's `R̂` is not known to be `p`-adically complete** (Gao 2023, Remark 1.1.13 (2) and
   Appendix B). T3 should be stated over Du–Liu's `A^{(2)}_st`, with `R̂` as the comparison. Liu
   2010 assumes `p ≥ 3`. Du–Liu treat `p = 2` with separate rings in §2.2; the design confirms that
   Theorem 3.3.3 holds for every `p`.
3. **The logarithmic prismatic site** (E3). If PrismaticCohomologyPartIV §8.20's site and Du–Liu's
   Definition 5.0.6 differ, T5 needs an edit to Part IV or a comparison of categories of F-crystals.
   Du–Liu Remark 5.0.7 records that their site is not Koshikawa's.
4. **Conventions.**
   - The literature disagrees on the twist (BMS Example 4.2 against Example 4.24; R07.4.15), on the
     sign of Hodge–Tate weights (Gao's `HT(χ) = −1` against the library's `+1`), and on `ι₀`
     against `ι₁`.
   - T6–T8 are only as good as T1. The design writes T1 first and checks every Check against all
     the conventions.
   - E1 corrects a statement that consumers cite (§R07.4.15 is cited 7 times outside its roadmap),
     so the design reads those citations.
5. **Versions of the sources.** Every text the brief cites was read; none is missing.
   - Kisin 2006 and Liu 2008 were read in their authors' versions. Their theorem numbers are
     cited, and no page numbers, because the published pagination differs.
     FiniteFlatGroupsAndIntegralPadicHodgeTheory already cites Kisin 2006 with the author's pages.
     The design checks the Compositio numbering of Liu 2008.
   - Liu 2007 is paywalled and recorded `uncertified`. It is cited by its locator only.
   - The other works were read in their arXiv versions. The published numbering of Liu 2010,
     Liu 2018, Cais–Liu, Gao, Du–Liu and BMS §4 is unchecked.
6. **The ShortGRH identification (T8)** rests on T6 in its `ι₀` form and on the lemma (α). If
   either fails, T8 must say precisely which clause is missing rather than assert the
   identification. The design states T8 as a theorem only after checking (α) against §§5.8 (e) and
   5.9 (c) and the definition of `S_B` (§2.1, §2.3 (b)).
7. **Scale.** T3–T5 are three classification theories, and T4 alone needs Gao §§2–6. The design
   may split the roadmap. The coherent cut is T1, T2 (a)–(b), T3, T5 and T6–T9 here, with T4's
   finite-height classification and item 5 in the Part II. T9 needs only R07.4 (after E4) and
   Breuil's equivalence over `S`, so it can stay here.
