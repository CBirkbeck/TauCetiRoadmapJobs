<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48443#issuecomment-8151495689 -->
Red team round 1 pass a (claude) of 04bfb83

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources, none shared; largest share OAI26lib, 43 of 46 mentions; contents compared with the file list of OAI26lib (46 files in 9 folders against 9 sections in 3 layers, the order forced by the needs 1.1 → 2.2 → 2.3 → 3.4 → 3.5 → 3.6 → 3.7): independent.

**Research link:** the deep tails are the tail hypothesis of the syntomic window comparison in the formal proof (OpenAI, 2026, OAI26lib `TailPackage` and its closed term in Assembly/BirchSwinnertonDyer) that the Birch and Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of Ш; README Summary and the files read. Lang (1956) is the classical antecedent of 2.3(e) and 2.8.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published- and personal-mathematics tests for 1.1–3.7, carried by the OpenAI development (class, instance, closed term read). Field: arithmetic geometry. 2.8, 3.9 and §2.11 are derived here with complete routes; their antecedent is Lang, Amer. J. Math. 78 (1956), venue read from OAI26TCD's reference list. Lowest rung: pinned schemes, power series, complete filtrations.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding (P1 or P2) survived verification; four small corrections and two format
notes, none blocking. The whole README (1451 lines), the whole `Suggested.lean` (4 declarations) and
the supplier unit `additions/congruence-filtration-smooth-group.md` were read line by line. Every
statement the package adds beyond the formal library (1.10, the uniqueness clause of 1.1(c), 2.8, 3.9,
clause (v) of the supplier unit) was recomputed on instances; every supplier section cited on a
`*Needs:*` line was opened; both sources were opened at their locators.

## C01 — The docstring of `Suggested.lean` says the tangent module "with its transports is absent", but the pinned Tau Ceti has one for functors of points

A reader who takes the sentence at its word ("that tangent module with its transports is absent",
module docstring, the bullet on cells and levels, and the same claim in the README's Conventions under
"Acceptance test") will not look for the library's notion, and a later implementer may build a second
one. At the pin, `TauCeti.FunctorOfPoints.tangentSpace`
(`TauCeti/AlgebraicGeometry/FunctorOfPoints/Infinitesimal/TangentSpace.lean`) is the tangent space of a
functor on `CommAlgCat R` at an `A`-point, with its `A`-module structure for a functor satisfying
`IsInfinitesimallyLinear` (`.../Infinitesimal/InfinitesimallyLinear.lean`, `instModule`) and with the
semilinear base-change map along a map of algebras (`.../Infinitesimal/BaseChange.lean`,
`baseChangeSemilinearMap_apply`). What is absent is narrower: the only instance of
`IsInfinitesimallyLinear` is the corepresentable one (`isInfinitesimallyLinear_yoneda`), so the module
exists for affine groups only, and nothing links it to a group object of `CategoryTheory.Over S`. The
headline 2.2(f) is for a smooth group over a separated base that need not be affine (a Néron model), so
"not statable" stands. The smallest change: replace "that tangent module with its transports is
absent" by a sentence naming `TauCeti.FunctorOfPoints.tangentSpace` and saying what lacks (infinitesimal
linearity of the functor of points of a non-affine scheme, and the bridge from `Over S`), in the
docstring and in the Conventions bullet. AbelianDualityAndLifting §1.1(g) already names that
declaration as the library's form of `Tan`.

## C02 — Section 2.8, the one statement `Suggested.lean` carries, has no source locator

Every other section ends with a locator, and the Conventions say 2.8 is "written here". A reader
cannot tell from 2.8 which published theorem it is a form of; the README gives that only in the remark
after 2.3(e). 2.8(a) is the level form of Lang's theorem, as 2.3(e) is its disk form; its route is
complete (the Lang property of the additive group on the graded pieces, plus completeness), and I
recomputed it (table below). The smallest change: one line at the end of 2.8 naming the classical
statement it is a form of, with the locator the README already gives for 2.3 (S. Lang, *Algebraic
groups over finite fields*, Amer. J. Math. 78 (1956), Theorem 1, as OAI26TCD §13.2.2 cites it; recorded
as uncertified, the text being behind a paywall), and ReductiveGroupsPartII §RG2.3.7 for the affine
inverse-limit form, which the "Relation to 2.3" paragraph already mentions. This also gives the
maintainers the refereed antecedent of the headline that the formal library does not carry.

## C03 — The `*Needs:*` lines of 3.6 and 3.7 omit 1.1, whose objects their statements use

3.7(e) is stated for `deep_b(j)` (1.1(h)) and 3.6(a) for `slack_v` and `disk_(geo_v)` (1.1(g)), but
the two lines read "2.3, 3.4, 3.5; …" and "1.10, 2.2, 2.3, 3.4, 3.5, 3.6; …", and the Dependencies
paragraph of Layer 3 repeats them. The edge exists only through 2.2 and 2.3; 3.9, which uses the same
objects, lists 1.1. Add 1.1 to both lines and to the two sentences of the Dependencies paragraph.

## C04 — The clause of 2.3(b) on returning series restates the supplier's definition of `ℓ` as a result

2.3(b) asks to prove that "a series over `k̄` returns under coefficientwise `φ` if and only if it is a
periodic series (an element of `ℓ`)". In CrystalsAndSyntomicWindows §1.1(a), `ℓ` is defined as the
subfield of series returning under `a`, and returning under `a` and under `φ = a⁻¹` are the same, so
the clause holds by the definition and asks an implementer for nothing; that section also keeps the
word "periodic" for the `p`-adic notion of its clause (g), so "periodic series" here is this roadmap's
word for the supplier's "returning series". Either mark the clause as the supplier's definition (with
its characterisation by coefficients in one finite subfield, which §1.1(a) proves), or say once in the
Conventions that "periodic series" means returning under `a` in the sense of §1.1(a).

## N01 — Supplier ids are written in two forms

On the `*Needs:*` lines and in the Dependencies the family's roadmaps are cited without a section sign
(`CrystalsAndSyntomicWindows 1.1; CrystalsAndSyntomicWindows 2.3`), in prose with one (`§1.1(a)`), and
the open sibling CrystalsAndSyntomicWindowsPartIV writes the sign on its `*Needs:*` lines
(`CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c)`). Every such id here stands directly after its
roadmap's name, one id per name, so no list after a bare opener occurs; but this roadmap has sections
1.1, 2.2, 2.3, 3.4, 3.5, 3.6 and 3.7, the same numbers as most of the ids cited. Writing the sign
(`CrystalsAndSyntomicWindows §1.1`) once the cited roadmaps are in the tree would remove any doubt.

## N02 — The section this roadmap adds is cited by its id in prose and by its layer on the `*Needs:*` lines

2.2 and 2.8 cite "NeronModelsAndSemistableAbelianVarieties Layer 2 (its section on the congruence
filtration of a smooth group scheme)" on their `*Needs:*` lines, while the text, the Scope section and
the contracts cite `NeronModelsAndSemistableAbelianVarieties §2.11`. The id form on the `*Needs:*`
lines too would make the edge one to the section, not to the layer.

## Verified sound

**Declarations of `Suggested.lean` (4 read).**

| declaration | context | README | values computed | result |
| --- | --- | --- | --- | --- |
| `pointOver` (abbrev) | no section variables; `O R : Type u`, `[Algebra O R]` | Conventions, 2.8 | `Spec R → Spec O` as an object of `Over (Spec O)` | definition with a real body; needed by `level_lang` |
| `transport` (def) | binders explicit | 2.8 | `x ↦ Spec f ≫ x`; identity for `f = id` | real body; needed |
| `congruenceLevel` (def) | `[GrpObj G]` explicit | 2.8 | `I = ⊥`: only the unit when `R → R/⊥` is injective on points; `I = ⊤`: all points | real body; needed |
| `level_lang` (theorem) | all hypotheses in the signature; elaborated type compared | 2.8(a) | `𝔾_m`, `j = 1`: `x/τ(x) ≡ 1 + u(z − z^(1/p^d))`, onto `k` by `y^(p^d) − y = c`; `ℤ/2`, `j = 0`: map is `0`, excluded by `hj`; `d = 0`: `τ = id`, map trivial, excluded by `hd`; `e ∤ d`: no `K[[u]]`-algebra `τ` satisfies `hτ` (it would not fix `K`), vacuous; `hτ` determines `τ` since `x ↦ x^(p^d)` is injective on `k` | true as typed; same generality as 2.8(a) (`Smooth`, `IsSeparated`, `QuasiCompact` give smooth separated of finite type) |

No padding: the three definitions are what the one theorem needs. No `set_option`, no `lemma`, no
sorry'd data. Headlines: deep tails 3.7(e) and 3.9 (not statable: Selmer conditions, the lift torsor,
packages and models are in neither library), Lang on disks 2.3(e) (not statable: families, tangent
bases, grids), cells and levels 2.2(f) (not statable at the README's generality; see C01), Lang on
levels 2.8(a) (stated). Each absent one is named in the module docstring.

**Adversarial pass (README targets and the supplier unit).**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, direction of `φ` | `p = 2`, `α³ = α + 1` | `α⁴ = α² + α`, `a(α² + α) = α⁴ + α² = α` | agrees | none |
| Conventions, `ι_∞` | `T + T⁻²` | `T⁻¹ + T²` | agrees | none |
| 1.1(a) | `v = ∞` | `ι_∞(toLaur_∞ X) = T^((−1)(−1)) = T`; `ι_0(T⁻¹) = T⁻¹ ∉ R[[X]]` for `R ≠ 0` | agrees; pinned `torusInclusion` is `Spec(toLaurent)` then chart `1` | none |
| 1.1(b) criterion | `t ↦ X²`; `𝔞 = 0` | image `k[[X²]]`, not onto; completion is `R` | hypothesis needed, as stated | none |
| 1.1(c) uniqueness | two isomorphisms | agree on `O_v`, hence modulo every `(Xⁿ)` | holds | none |
| 1.1(d) Check | `ℤ/4`, `w = 2` | `start(2ω) = 0`, `stop(2ω) = 4 = 0` | joint iff `w` regular | none |
| 1.1(e) `Matches` | `𝔾_a`, `𝔾_m`; `w = 0`; `w` a unit; `R = ℤ/4` | `x − wt ∈ w²R` (also with zero divisors: `β = t + wc`); `1 + βω` a unit iff `1 + wβ` is; `w = 0` forces `x = 0` | agrees | none |
| 1.1(f) Check | `e = u⁻¹`, `j = 0…5` | `t` at depth `j` iff `t = u^(j+1)a`; gap `1`, not `0`; cell `u^(j+1)O + u^(2j−2)O` = `O, O, u²O, u⁴O, u⁵O, u⁶O` | agrees | none |
| 1.10 | zero family; `a_U = 0` | `a_η = η_w`; no factorisation when `a_U` is not Cartesian | agrees | none |
| 2.2(a) | `3ⁿℤ`; `·3` on `ℤ_3`; non-additive `f` | `2a + 1 ∈ 3ⁿℤ` impossible; `3ⁿ − 3x ∉ 3^(n+1)ℤ_3`; polynomial with all coefficients `1` | Checks hold; dictionary to `TauCeti.IsCompleteFiltration.surjOn` read at the pin (target only separated) | none |
| 2.2(b) | local domain; `k[s,t]_(s,t)/(st)` | `x ∈ waR` iff `t ∈ aR`; counterexample `0 − s·t = 0` | agrees | none |
| 2.2(c), (d) | `𝔽_p[t]_(t)`, `x² = 1 + t`; `w = 0` | no lift; `Pair(0) = R[ε]`, kernel `0` | agrees | none |
| 2.2(f) lattices, cells | `γ = 1`, `j = 3, 4, 5` | `uⁿt ∈ L_j` for `n ≥ j + γ`; `t − t′ = u^(j−γ)t″ ∈ L_γ` needs `j ≥ 3γ`; next step needs `j ≥ 3γ + 1` | each inequality of the route holds under `3γ < j` | none |
| 2.2(f) `n·level(l) ≤ level(2l)` | `𝔾_m`, char `p` | `(1 + u^l y)^p = 1 + u^(pl)y^p` | agrees | none |
| 2.3(a), (b) | `𝔽_4`; coefficients generating `𝔽_(p^(2^i))` | `φ(α) = α + 1`; no common finite field | agrees | none |
| 2.3(e) | arithmetic path | `1 − φ^d = 0` on `𝔽_p((T))`, disk nonzero for `I ≠ ∅` | fails there, as the Check says | none |
| 2.8(a), (b) | `𝔾_m`; `ℤ/2`, `j = 0`; `d = 0`; `K = 𝔽_4`, `d = 1`; twist by `α` | as in the table above; `α·φ(α⁻¹z) = α²φ(z)` | agrees | none |
| 3.4(c) | `C′ = a(C + b)`, `2C` | `a(Cn + b) ≤ a(C + b)n ≤ j`; `2ⁿ ≤ Cn` fails | agrees | none |
| 3.4(d) | `σ(ω) = w^(p−1)ω`, `δ(ω) = λω` | `σ(ω)² = w^(2p−1)ω = σ(w)σ(ω)`; `δσ(ω) = pλw^(p−1)ω = pσδ(ω)` given `σ(λ) = λ`, which `δσ(w) = pσδ(w)` and regularity of `p`, `w` force | consistent | none |
| 3.5(b) | `j = 16…19`; `p = 3`, `W_2` | `2⌊3j/4⌋ ≥ j + 1 + ⌊j/4⌋` for `j ≥ 10`; `(3 + u)² = 6u + u²`; `3r = 0 ⇒ r ∈ 3W_2` | agrees | none |
| 3.6(c) | generic | `b′ + Cn ≤ j/4`; `2j − 2b′ − Cn ≥ j + 1` | agrees | none |
| 3.7(d) | `ℤ²`, `f(x, y) = (x, x + y)` | `f^d(1, 0) = (1, d)`; with `N`: `F = f^(de)`, `F^N(x′) = x′ + Nz′ = x′` | lemma and Check hold | none |
| 3.9 Check | lattice `M·𝔽_p[[u]]^I` | `M·k̄[[u]]^I ∩ 𝔽_p((u))^I = M·𝔽_p[[u]]^I` (apply `M⁻¹`); gaps are monotone | agrees | none |
| §2.11 (ii) | `μ_p/ℤ_p`; `w = 0` | gluing on one affine open; `G_j = 1` | holds without smoothness | none |
| §2.11 (iii) | `𝔾_m/ℤ_p`; `p = 2`, `j = 1`, `i = 2`; `w = 0` | `1 + p^j a ↦ a`; `(ℤ/8)^× ≅ (ℤ/2)²` against `2ℤ/8ℤ ≅ ℤ/4`: `i ≤ j` is needed for the statement, not only for the route; both sides `0` for `w = 0` | as stated | none |
| §2.11 (iv), (v) | `𝔾_m/ℤ_2`, `n = 2`; `f = φ^d` on `k[[u]]` | `(−1)² = 1`; action `1 ⊗ φ^d` | as stated | none |

Counts: 4 declarations read; 14 README targets (1.1(a)–(h), 1.10, 2.2(a)–(f), 2.3(a)–(e), 2.8,
3.4–3.7, 3.9) and the 5 clauses of the supplier unit read; 64 locators verified (below); 48 Checks
read and evaluated (43 of the README, 5 of the unit); 44 supplier citations checked.

**Locators.** OAI26TCD: §13.2.2, proof of Lemma 13.7, printed p. 67, reference [45, Theorem 1]
(OAI26TCD lines 3197, 3226, 3309, 3321, 3857). OAI26lib at commit 25d68c0, read as text:
OverconvergentLifts/Package.lean (`TailPackage`, the statement of 3.7(e) with `C*n ≤ j` and
`f.deep c.aBasis j`), SelmerFiltrations/Disk.lean (all 18 names of 2.3(c)–(e); `disk_lang` with
`3*c < j`, `0 < d`), SelmerFiltrations/Depth.lean (all 20 names of 2.2(f)), SelmerFiltrations/Defs.lean
(`ProbeEnd`, `along`, `BothGaps`, `slack` by `Classical.epsilon`, `disk`, `expandDisk`, `deep`),
SelmerFiltrations/Complete.lean (`cofinal`, `mono`, `solve`, `onto_subgroup`, `onto`, `map`,
`extension`), DualAbelianFamily.lean (`Family`, `aη`, `dη`, `aη_comp`, `dη_comp`, `Pη`, `isDual`),
OverconvergentLifts/ExactResolution.lean (`side`, the instance), Assembly/BirchSwinnertonDyer.lean
(`Depth.TailPackage.functionBSD`).

**Library declarations at the pins.** Mathlib: `IsAdicComplete.liftRingHom`, `AdicCompletion.evalₐ`,
`surjective_of_mk_map_comp_surjective` (precomplete source, Hausdorff target),
`Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`,
`AdicCompletion.ofTensorProductEquivOfFiniteNoetherian`,
`Module.FinitePresentation.exists_lift_of_isLocalizedModule`,
`LaurentSeries.ratfuncAdicComplRingEquiv`, `Function.IsPeriodicPt.mul_const`, `ZMod.pow_card`,
`KaehlerDifferential.exact_kerCotangentToTensor_mapBaseChange`,
`Algebra.FormallySmooth.iff_split_injection`, `KaehlerDifferential.tensorKaehlerEquiv`. Tau Ceti:
`TauCeti.IsCompleteFiltration` (decreasing, separated, complete), `.comp_add_right`, `.surjOn`,
`TauCeti.isCompleteFiltration_pow_smul_top`, `TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion`
(open immersion, scheme-theoretically dominant), `polynomialChartι`, `kerReduction`, the congruence
subgroup declarations of `Algebra/AlgebraicGroup/CongruenceSubgroup`. None of the roadmap's own
statements is already proved at the pins (the affine congruence quotients are cited as comparisons).

**Supplier citations.** The family's roadmaps that are packages on the board were read in their
accepted texts there; NeronModelsAndHeights, CrystalsAndSyntomicWindowsPartIII and PartIV and
DivisorClassesOnSurfacesOverFiniteFieldsPartIII at their open heads; the others on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | clauses (a)–(c): bases, `Ô_v`, windows |
| 1.1 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes (main) | yes | `ω_M` locally free |
| 1.1 | NeronModelsAndHeights 1.1 | yes | yes | (a) Laurent rings, `ι_e`; (b) `Line_p`, torus window |
| 1.1 | AbelianDualityAndLifting 1.1 | yes | yes | (a), (g): `Tan(G, s)`, `Hom_R(s^*ω_G, R)` |
| 1.1 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (a): `ℓ`, `φ = a⁻¹` |
| 1.1 | CrystalsAndSyntomicWindows 2.3 | yes | yes | (g): tangent bases |
| 1.1 | CrystalsAndSyntomicWindowsPartVI 1.1 | yes | yes | (g): conditions |
| 1.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | (a), (c) |
| 1.10 | AbelianDualityAndLifting 1.1 | yes | yes | (b): dual pairs |
| 1.10 | NeronModelsAndHeights 1.1 | yes | yes | (b) |
| 1.10 | NeronModelsAndHeights 2.2 | yes | yes | (a): Néron models over a base |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 2 (congruence filtration) | added by this package as §2.11 | yes | clause (ii) |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle) | added by the NeronModelsAndHeights package as §1.13 | yes | finite locally free, every base change |
| 2.2 | CrystalsAndSyntomicWindowsPartIII 2.2 | yes | yes | (c): trivial modulo `a` |
| 2.2 | AbelianDualityAndLifting 1.1 | yes | yes | (g) |
| 2.3 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (a), (f)(ii) |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 2 (congruence filtration) | added by this package | yes | (ii), (iii), (v) |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle) | as above | yes | base change |
| 2.8 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (f)(ii), for `k = k̄` |
| 3.4 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (c), (h), (j), (l) |
| 3.4 | CrystalsAndSyntomicWindows 1.2 | yes | yes | (a): finite projective algebras, dual numbers |
| 3.4 | CrystalsAndSyntomicWindowsPartIV 3.4 | yes | yes | (e): packages, (L4), (L5), (N) |
| 3.4 | CrystalsAndSyntomicWindowsPartVI 2.2 | yes | yes | (a), (f) |
| 3.4 | CrystalsAndSyntomicWindowsPartVI 2.3 | yes | yes | `Q̄`, `point̄`, `liftP` |
| 3.4 | AbelianDualityAndLiftingPartII 1.1 | yes | yes | (a): weak completion relative to a subring |
| 3.4 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | (c) |
| 3.4 | AbelianDualityAndLiftingPartII 3.5 | yes | yes | (e): models |
| 3.5 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (f), (h), (j) |
| 3.5 | CrystalsAndSyntomicWindowsPartVI 2.3 | yes | yes | (c): `bot̄ = x − V·σ(x)`, `top = Dx − Pσ(x)` |
| 3.6 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (h) |
| 3.6 | CrystalsAndSyntomicWindowsPartIV 3.4 | yes | yes | (e) |
| 3.6 | CrystalsAndSyntomicWindowsPartVI 2.3 | yes | yes | |
| 3.7 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (i), (k) |
| 3.7 | CrystalsAndSyntomicWindowsPartIV 3.4 | yes | yes | (e) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI 1.1 | yes | yes | (g) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI 2.2 | yes | yes | (f): local probes |
| 3.7 | CrystalsAndSyntomicWindowsPartVI 2.3 | yes | yes | `liftP∘point̄ = pⁿ` |
| 3.7 | CrystalsAndSyntomicWindowsPartVI 3.6 | yes | yes | `tail(n, j)` |
| 3.7 | CrystalsAndSyntomicWindowsPartVI 3.7 | yes | yes | (a): tail sides read only `geoᵥ`; "tail vectors of depth `j`" there |
| 3.7 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | (c) |
| 3.7 | AbelianDualityAndLiftingPartII 3.5 | yes | yes | (e) |
| 3.9 | CrystalsAndSyntomicWindowsPartVI 1.1 | yes | yes | (g) |
| 3.9 | CrystalsAndSyntomicWindowsPartVI 3.7 | yes | yes | (a) |
| §2.11 (the unit) | SchemeAndStackFoundations §3.8 | yes (main) | yes | `Ω¹_{G/S} ≅ f^*e^*Ω¹_{G/S}` |

Comparisons opened: ReductiveGroupsPartII §§RG2.0.3 and RG2.3.7 (Lang's theorem and its form for
inverse limits), HeightsRationalPointsAndObstructions §§1.15a and 1.15b,
NeronModelsAndSemistableAbelianVarieties §2.6, AlgebraicCurves §5.7,
NeronModelsAndSemistableAbelianVarietiesPartII §1.1: each exists and says what is attributed to it.

**The supplier unit.** It belongs to Layer 2 of NeronModelsAndSemistableAbelianVarieties, whose last
unit on main is 2.9; 2.10 is taken by the NeronModelsAndHeights package (earlier in the merge order),
so 2.11 is the next id. It is in the layer's form (heading, inline needs, Checks), has no record line
and no source line, states no gap, and derives each clause from §3.8 and Mathlib. It is not shaped by
this consumer (any local noetherian ring complete for a nonunit, any smooth separated group). Nothing
on main states it: §1.15b of HeightsRationalPointsAndObstructions covers commutative groups over a
complete discrete valuation ring and has no naturality clause.

**Ownership.** Families over a window (1.10): no roadmap on main, open pull request or accepted
package states them; TransferToTheTorus is a filed target with no text and is not in the merge order,
so the statement stands here, as the README says.

**Dependency check.**

```text
depcheck: 158 roadmaps, 1040 edges, 0 problem(s)
```

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Policy.** The pull request changes only the package folder (README, `Suggested.lean`, the unit,
`additions.json`, `metadata.toml`, `sources.toml`, reports). No pull-request number, machine path or
`set_option` in the README, the unit or the Lean file.

**Fidelity.** The citation of TransferToTheTorus §1(a) for families, in the filed text of board issue
45407 ("Owned elsewhere"), is carried as section 1.10 because that roadmap is not in the merge order;
the two corrected routes and the corrected (extension) clause of §2(a) carry rows `corrected:` in the
package's report and agree with what I computed. Statuses (T1, T2) are as filed in every section.

Filed text: 7 sections compared; departures: none

## Beyond the filed text

Section 1.10 with the uniqueness of `a_η`, `d_η`; the uniqueness clause of 1.1(c); 2.8; 3.9; clause
(v) of the supplier unit; `level_lang` with its three definitions; the Checks and comparisons. Each was
recomputed above and is true.

## Not verifiable

- S. Lang, Amer. J. Math. 78 (1956), Theorem 1: behind a paywall; cited through OAI26TCD's reference
  list only, and no stated result rests on it.
- The remaining 38 files of OAI26lib named in the locators were not reopened in this pass; the
  declaration names of 3.4–3.6 are unchecked here beyond the eight files listed.
- That the formal library's terms compile: nothing was built, as the README says.
- The unsigned supplier ids on the `*Needs:*` lines (N01): whether the repository's tools read each
  as an edge to the named roadmap could not be tested while those roadmaps are absent from the tree.

## Questions for the author

- N01: is the unsigned form kept only because the cited packages are not yet in the tree? If so, would
  the port restore the section signs?

## Source issues

- none

Source independence: 9 passages compared with 2 sources, none shared; largest share OAI26lib, 43 of 46 mentions; contents compared with the file list of OAI26lib (46 files in 9 folders against 9 sections in 3 layers, the order forced by the needs 1.1 → 2.2 → 2.3 → 3.4 → 3.5 → 3.6 → 3.7): independent.

Research link: the deep tails are the tail hypothesis of the syntomic window comparison in the formal proof (OpenAI, 2026, OAI26lib `TailPackage` and its closed term in Assembly/BirchSwinnertonDyer) that the Birch and Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of Ш; README Summary and the files read. Lang (1956) is the classical antecedent of 2.3(e) and 2.8.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published- and personal-mathematics tests for 1.1–3.7, carried by the OpenAI development (class, instance, closed term read). Field: arithmetic geometry. 2.8, 3.9 and §2.11 are derived here with complete routes; their antecedent is Lang, Amer. J. Math. 78 (1956), venue read from OAI26TCD's reference list. Lowest rung: pinned schemes, power series, complete filtrations.

## For the human reviewers

- **Licence.** OAI26lib and OAI26TCD are unrefereed, machine-written texts of github.com/openai/math at commit 25d68c0 under Apache-2.0 (`sources.toml`); no declaration of `Suggested.lean` shares a name or statement with that library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "04bfb8340f4ec2b0b61f97dd273e4a8f766e1732", "job": "RT-CrystalsAndSyntomicWindowsPartVII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
