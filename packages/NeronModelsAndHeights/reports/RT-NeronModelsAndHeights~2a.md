<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48244#issuecomment-8141814826 -->
Red team round 2 pass a (claude) of d60dcf2

Verdict: accepted

**Source independence:** 16 passages compared with 3 sources (OAI26TCD 5, Stacks 5, OAI26lib 6 files of docstrings), none shared beyond forced phrases of at most eight words; largest share OAI26lib, 43 of 55 locators (file names); contents compared with OAI26lib (a folder tree, no table of contents: Layer 1 draws on two folders, Layer 2 on two, Layer 3 on four): independent. BLR90 was not readable.

**Research link:** Layers 2 and 3 supply the Néron model, the numbers `c_v` and the exponent `χ(B, Lie 𝒜)` of the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields as OpenAI (2026) state it (OAI26TCD §1.2, Theorem 1.2), whose Lemma 13.7 rests on the Weil-étale computation of Geisser and Suzuki cited there; rests on the README Summary and OAI26TCD §§1.2 and 13, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: the three headline classes are carried by the OpenAI collection, read at GlobalFunctionFields/Spec.lean, NeronModels/Spec.lean and NeronModels/Identity.lean. Field: arithmetic geometry, mathematics. Background: Bosch–Lütkebohmert–Raynaud, Springer 1990 (not opened); Stacks project (read).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second round. The fourteen remarks of the two first-round passes (nine small corrections,
five format notes, no finding) are each repaired at this head, and no repair introduced an error. The
full pass was run again on every line of the README, the Lean file and the three supplier units: no
finding (P1 or P2). One small correction and two format notes, none blocking.

Source independence: 16 passages compared with 3 sources (OAI26TCD 5, Stacks 5, OAI26lib 6 files of docstrings), none shared beyond forced phrases of at most eight words; largest share OAI26lib, 43 of 55 locators (file names); contents compared with OAI26lib (a folder tree, no table of contents: Layer 1 draws on two folders, Layer 2 on two, Layer 3 on four): independent. BLR90 was not readable.

Research link: Layers 2 and 3 supply the Néron model, the numbers `c_v` and the exponent `χ(B, Lie 𝒜)` of the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields as OpenAI (2026) state it (OAI26TCD §1.2, Theorem 1.2), whose Lemma 13.7 rests on the Weil-étale computation of Geisser and Suzuki cited there; rests on the README Summary and OAI26TCD §§1.2 and 13, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: the three headline classes are carried by the OpenAI collection, read at GlobalFunctionFields/Spec.lean, NeronModels/Spec.lean and NeronModels/Identity.lean. Field: arithmetic geometry, mathematics. Background: Bosch–Lütkebohmert–Raynaud, Springer 1990 (not opened); Stacks project (read).

## Earlier remarks, one by one

Round 1 had no finding. Its small corrections and format notes, with the repaired passage:

- **Pass a, C01 (owner of H-projective morphisms): repaired.** Conventions: "These notions are
  StableReduction §2.9, which ResolutionInPositiveCharacteristic §8.1 takes"; the routes of §1.1(d)(i)
  and §2.2(b)(3), both Dependencies paragraphs, Scope and the StableReduction contract name §2.9. I
  opened §2.9 at the head that adds ResolutionInPositiveCharacteristic: it defines both notions and has
  the clauses (a)–(e) quoted. See C01 below for one clause cited for a step it does not state.
- **Pass a, C02 (the statement on a base is a case of the general one): repaired (applied
  differently).** The module docstring and the docstring of `exists_place_card_residueField_gt` now say
  "it follows from `exists_closedPoint_card_residueField_gt`, applied to `π` … and to the generic point
  of `X`". The derivation needs three facts (finite type of `π`, the generic point in `U`, not closed),
  so it is not a one-step consequence.
- **Pass a, C03 (pinned finiteness theorem): repaired.** Route of (ii′): "For schemes of universe `0`
  this finiteness is in Tau Ceti: `AlgebraicGeometry.Scheme.Hom.finite_setOf_natCard_residueField_eq`".
  Opened at the pin (`TauCeti/AlgebraicGeometry/ArithmeticZeta.lean`): `X : Scheme.{0}`,
  `a : X ⟶ Spec ℤ`, `[QuasiCompact a] [LocallyOfFiniteType a]`, `q ≠ 0`; as described.
- **Pass a, C04 (H-quasi-projective): repaired.** Summary: "every Néron model of `A` is
  H-quasi-projective over `X` (it embeds in some `ℙⁿ_X` by a quasi-compact immersion)"; §2.2(b)(2),
  §2.3(b)–(c) and both docstrings agree. The three remaining bare uses are part (1) of the Stacks
  definition, the manuscript's own word, and the scope sentence on general Dedekind bases.
- **Pass a, N01 and pass b, C05 (ids of the added sections on the needs lines): repaired.** "its
  section 1.12 on base change of Néron models along regular maps of discrete valuation rings, which this
  roadmap adds at the end of that layer", and likewise 1.13 and 2.10.
- **Pass a, N02: repaired.** The needs line of §3.4 ends "DivisorClassesOnSurfacesOverFiniteFields
  §§4.5 and 10.4; AbelianSchemesAndArithmeticModuli §A1.3".
- **Pass a, N03: no change asked, none made.** `hv` follows from `hφ` (at the generic point the stalk is
  a field and the image of the zero ideal cannot generate `m_R ≠ 0`).
- **Pass b, C01 (dual numbers for every ring): repaired, and true.** "for `G` smooth, every ring `R` and
  every point `s : Spec R → S`"; FunctorOfPoints §5.1 states the comparison with the sheaf of
  differentials for every `x : Spec A ⟶ X`, with no locality. Recomputed on `𝔾_m` over `R = k × k`:
  kernel `{1 + bε} ≅ R = Hom_R(R·dt/t, R)`.
- **Pass b, C02: repaired.** Scope: "the local freeness, rank and base change being taken from
  NeronModelsAndSemistableAbelianVarieties §1.13".
- **Pass b, C03: repaired.** Route of (3): "`A` is projective over `K` (JacobianChallenge §E.2)"; §E.2
  is on the needs line of §2.2.
- **Pass b, C04: repaired.** "`TauCeti.AlgebraicGeometry.Neron.Model.extend`, the extension from any
  smooth test object, with `TauCeti.AlgebraicGeometry.Neron.Model.hom_ext` for the additivity". Both
  are in `TauCeti/AlgebraicGeometry/Neron/Model.lean`, and `NeronModel.extendHom` there is
  `N.extend M.model M.smooth (M.genericIso.hom ≫ φ)`.
- **Pass b, N01: repaired.** "This is the only place where the route of (2) uses (R₀)_k". In the
  library, `Neron.existence` takes `[AGp.DualTheory] [Resolution.Available]` (NeronModels/Existence.lean).
- **Pass b, N02: repaired.** The provenance paragraph reads "machine-written and not refereed".

## C01 — The route of §1.1(d)(i) cites StableReduction §2.9 (c) for a step that clause does not state

An implementer following "`π` is projective over the field `k`, hence H-projective (StableReduction
§2.9 (c))" (route of (i), line 278) finds that clause (c) compares H-projectivity over `Spec R` with
Tau Ceti's `AlgebraicGeometry.Scheme.IsProjectiveOver`, while the base carries
`TauCeti.AlgebraicGeometry.IsProjective π` (Conventions, line 69). Clause (a) gives only H-projective ⇒
`IsProjective`, and the pinned Tau Ceti has no declaration from `IsProjective (X ↘ Spec R)` to
`IsProjectiveOver R` (I searched `TauCeti/AlgebraicGeometry/Morphisms/Projective.lean` and the
`ProjectiveOver` files). The step is true, and the README's own Conventions give the argument (a
finite-type module on `Spec k` is free of finite rank, so its projective bundle is `ℙⁿ_k`, by the
identification in the route of §2.9 (a)). The smallest change: in line 278 cite that sentence of the
Conventions with §2.9 (a) in place of "(c)". The route of §2.2(b)(2) uses the same step silently when
it applies ResolutionInPositiveCharacteristic §9.2 (c), which asks the base curve H-projective.

## N01 — Two routes use StableReduction §2.9 and one names a Tau Ceti theorem that their needs lines omit

The needs lines of §1.1(d) and §2.2 do not list StableReduction §2.9, which their routes cite, nor
`AlgebraicGeometry.Scheme.Hom.finite_setOf_natCard_residueField_eq`, which the route of (ii′) names
(the contracts list both). §2.9 exists only at the head that adds ResolutionInPositiveCharacteristic,
so it can join the needs lines once that section is on main.

## N02 — The Dependencies paragraph of Layer 2 omits SchemeAndStackFoundations §0.21

The needs line of §2.2 lists §0.21 (regular ring maps, used in the route of (4)); the Dependencies
paragraph names §§0.8, 0.9 and 4.13 only.

## Questions for the author

- Clause (2) of §2.2(b) keeps the hypothesis (R₀)_k, as both first-round passes noted. Quasi-projectivity
  of smooth separated group schemes of finite type over a Dedekind scheme is, to my memory, a theorem of
  Bosch–Lütkebohmert–Raynaud §6.4; I could not open the book (paywalled, recorded as uncertified), so
  this is a question, not a remark. The statement with the hypothesis is not false either way.

## Declarations of `Suggested.lean`

All in `namespace TauCetiRoadmap.NeronModelsAndHeights`, no `variable` block; every binder is in the
declaration's own signature. Each elaborated type was compared with the README statement.

| declaration | README | context read | instance computed | result |
| --- | --- | --- | --- | --- |
| `genericSpec` | Conventions | `[IsIntegral X]` | `X.fromSpecStalk (genericPoint X)`; real body | definition kept: makes `A` over `K` statable |
| `IsHProjective` | Conventions | none | closed immersion `i : X ⟶ Y ⨯ Proj ℤ[x₀..xₙ]`, `i ≫ fst = f`; `n = 0`: closed immersions | same body as ResolutionInPositiveCharacteristic's, other namespace |
| `IsHQuasiProjective` | Conventions | none | `𝔸¹_X ⊂ ℙ¹_X`: immersion, quasi-compact | same |
| `ResolutionByProjectiveModifications` | Conventions, §2.2(b)(2) | `[Field k]` | curve case: normalisation is a witness | hypothesis only; never asserted |
| `exists_cover_etale_over_torus` | §1.1(d)(i) | `p` prime, `k` finite of char `p`, base, `hU` | `X = ℙ¹_(𝔽_p)`, `U` = torus: `f = id`, range = torus ⊆ `U`, generic point in it, `snd` iso. `U = ∅` would fail: `hU` needed and present | true |
| `exists_place_card_residueField_gt` | §1.1(d)(ii) | same | `ℙ¹_(𝔽_2)`, torus, `n = 1`: `T² + T + 1`, card `4 > 2` | true |
| `exists_closedPoint_card_residueField_gt` | §1.1(d)(ii′) | `Y` loc. finite type, quasi-compact over finite `F` | `Y = Spec 𝔽_q`: no non-closed point, hypothesis `hnc` unsatisfiable; `𝔸¹`: infinitely many closed points | true |
| `neronModel_isHQuasiProjective` | §2.2(b)(2) | base, `hR`, `A`, `N` | constant `E₀ × X`: closed in `ℙ²_X` | true given `hR` |
| `neronModel_exists_open_abelian` | §2.2(b)(3) | base, `A`, `N` | constant case `U = X`; `A = 0`: `N = X`, `U = X` | true |
| `neronModel_existsUnique_extend_dvr` | §2.2(b)(4) | `hv`, DVR `R`, `F = Frac R`, `hφ`, `hg` | `R = O_v`, `φ = id`: the local sections statement; `e = 2`: `hφ` fails, and the README's Tate example shows bijectivity fails | true |
| `exists_identityModel` | §2.3(c) | base, `A`, `N`, group law by the instance `NeronModel.grpObj` | constant case: `G = N`, `s = {0}`; `I_n` split at one place: `s` of size ≤ `n`; lifting with `T` over a place with disconnected fibre: no `e` exists | true |

## Bold README targets and Checks recomputed

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| §1.1(a) end maps | `ι_∞(T + T⁻²)`; reduction `ℤ → 𝔽_3` of `2T − T⁻¹` | `T⁻¹ + T²`; `2T⁻¹ + 2T` on both sides | holds |
| §1.1(b) ends | `p = 2` | degree-one places `0, 1, ∞`; Tau Ceti `infinity` is `infinitySection` = zero of the chart of index `1` = `[0 : 1]`, and `torusInclusion` uses `polynomialChartι R 1` | the Check on the end `0` holds at the pin |
| §1.1(c) over-covers | torus minus `T = 1`; Frobenius | pull-back along `id` is the whole torus; `T ↦ T^p`, derivative `0` | holds |
| §1.1(d) lemma | `n = 1`, `x = T` | `a^p − a = 0` for `a ∈ 𝔽_p`; `α^p − α ≠ 0` for `α ∈ 𝔽_(p²) ∖ 𝔽_p`, `2 ∤ 1` | holds; `n = 0` excluded |
| §1.1(d)(i) first route | `k = 𝔽_4` over `𝔽_2`; `D = ∅` | `Spec 𝔽_4` a closed point of `ℙ¹_(𝔽_2)`; Kedlaya's statement allows empty `D` and finite fields | holds (see C01 for one citation) |
| §1.1(d)(i) second route | `Z = ∅` | `n = 1` (empty product), `AS_1` étale | holds |
| §2.2(a) `c_v` | nonsplit `I₅`; `(ℤ/2)_X`; `𝔾_a` | orbits `{0},{1,4},{2,3}`: `1`; `2`; `1` | holds |
| §2.2(a) no Néron model of `𝔾_m` | `T = X`, `t ∈ K^× ∖ k^×` | `Γ(X, O_X)^× = k^×` | holds |
| §2.2(b)(4) regularity | uniformiser `ϖ`, `[K : K^p] = p` | `K = K^p(ϖ)`, `K^(1/p^m) = K(ϖ^(1/p^m))` of degree `p^m`; `F[x]/(x^(p^m) − ϖ)` Eisenstein | holds |
| §2.2(c) cube clause | pull back the seven-term cube along `(x, y, −y)` | `x^*L − (x+y)^*L − (x−y)^*L − 0^*L + x^*L + y^*L + (−y)^*L = 0`, `0^*L` trivial | the stated identity |
| §2.2 Check, index one | `I₁`, `R = O(K_v(√ϖ))` | `ord_R q = 2`, `ord_R √ϖ = 1`, not in `R^× q^ℤ` | holds |
| §2.3 lifting | `T → X` hitting a disconnected fibre | no good `H` is cartesian over `N` there; otherwise `G ×_X T = N ×_X T` | holds |
| §2.3 Check, cokernel bound | all bad fibres `I₁` or nonsplit `I₅` | every `c_v = 1`, product `1` | holds |
| §3.4 Checks | `𝔾_m`; vector group of `O(1)` on `ℙ¹`; `E₀ : y² = x³ − x` over `𝔽_3`; `μ_p`; `(ℤ/2)_X`; trivial group | `1 − g`, `(q_v − 1)/q_v`; `χ = 2`, `χ(O(−1)) = 0`, volume `q²`; `#E₀(𝔽_3) = 4`, `3·(4/3)² = 16/3`; `1/q_v`; `χ = 0`, `vol = 2`; `1` | all hold |
| Unit 1.12 | identity map; `e = 2` | regular; `R/m_R²` not reduced, component group `ℤ/2n` | holds |
| Unit 2.10 | good reduction; split Tate curve over a complete DVR | `T = ∅`; `K^×/(R^× q^ℤ) ≅ ℤ/n` | holds |
| Unit 1.13 | `𝔾_m`; vector group of `L`; `μ_p` over `𝔽_p` | `O_S`; `ω = L^∨`, `Lie = L`; rank `1 ≠ 0` | holds |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (open head) | yes | (a) integral, Jacobson, dimension one, finite closed sets; (c) windows, covers, proper surjective maps are covers, finitely many points in a finite local ring |
| 1.1 | PadicDifferentialEquationsAndRigidCohomology §RD.5.6 | yes (main) | yes | finite fields allowed; `f(D) ⊆ H`, étale off `H` |
| 1.1 | SchemeAndStackFoundations §0.8 | yes (main) | yes | `etale_coordinates` |
| 1.1 | AlgebraicCurves §12G | yes (main) | yes | (i) extension from a dense open |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | Dedekind properties of a base |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes (open head) | yes | good groups and abelian varieties over a field |
| 2.2 | JacobianChallenge §E.2 | yes (main) | yes | projectivity of abelian varieties |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§1.1–1.5, 1.8–1.10 and 2.2 | yes (main) | yes | mapping property, marked models, uniqueness, group law, abelian schemes, existence, restriction, component group |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 1 (its section 1.12) | the unit this package adds | yes | 1.12 is the next free id after 1.11 and 1.13 after it; the supplier's mentions of 1.13 follow another roadmap's name or a source's |
| 2.2 | SchemeAndStackFoundations §§0.8, 0.9, 0.21 and 4.13 | yes | yes | flatness over Dedekind, spreading out, regular maps, regular against smooth |
| 2.2 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | `[k : k^p] = p^(dim Ω¹)` when finite |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 10.4 and 10.6 | yes (open head) | yes | `c_v`; Néron models and `c_v(M)` of the statement file; (R₀) over fields in `Type` |
| 2.2 | ResolutionInPositiveCharacteristic §§8.1 and 9.2 | yes (open head) | yes | (R₀)_k; 9.2 (c) "given (R₀)_k" |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A1.5 and A3.2 | yes (main) | yes | cube; `[n]` an isogeny over any base |
| 2.3 | GroupSchemesOverABase §0.2 | yes (main) | yes | open `G⁰`, smooth, quasi-compact, base change |
| 2.3 | NeronModelsAndSemistableAbelianVarieties §2.1 | yes | yes | open identity model over a connected Dedekind scheme |
| 2.3 | NeronModelsAndSemistableAbelianVarieties Layer 2 (its section 2.10) | the unit this package adds | yes | 2.10 next free id after 2.9; the supplier's two mentions of "§2.10" follow another roadmap's name |
| 2.3 | SchemeAndStackFoundations §0.8; ResolutionInPositiveCharacteristic §8.1 | yes | yes | `rational_point_component`; (R₀)_k |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (open head) | yes | bases |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes (open head) | yes | groups over a field; `Lie(G)` as the tangent space of the functor of points through dual numbers |
| 3.4 | StableReduction §0.1 | yes (main) | yes | `Ω` over a non-affine base, base change |
| 3.4 | SchemeAndStackFoundations §§0.8, 2.5, 2.6 and 3.8 | yes | yes | `noetherianSpace_vanishing`, finiteness, `invariant_differentials` |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes | yes | the lattice `ω_M` |
| 3.4 | NeronModelsAndSemistableAbelianVarieties Layer 1 (its section 1.13) | the unit this package adds | yes | |
| 3.4 | FunctorOfPoints §5.1 | yes (main) | yes | comparison with the sheaf of differentials for every `Spec A`-point |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §§4.5 and 10.4 | yes | yes | `Lie 𝒜`, `χ`; volume data |
| 3.4 | AbelianSchemesAndArithmeticModuli §A1.3 | yes (main) | yes | `Lie(A/S) = ω_A^∨` |
| unit 1.12 | SchemeAndStackFoundations §§0.9, 0.15 and 0.21 | yes (main) | yes | limits, `popescu_desingularization` for regular maps of Noetherian rings, regular maps |
| unit 1.13 | SchemeAndStackFoundations §§0.8, 2.5, 2.6 and 3.8; StableReduction §0.1 | yes (main) | yes | |
| unit 2.10 | its own 1.1, 1.4, 1.8, 1.9, 1.10, 2.1, 2.2 | yes | yes | `Φ_t` finite étale in 2.2 |

The three units: each is in the supplier's form (a `###` heading, statement, route, a needs line,
Checks), states no gap, carries no record line and no source line, and derives its statement from the
sections it cites. None is stated already: the supplier has étale base change (1.10), the lattice for
Néron models (1.11) and the embedding over rings of integers (6.4b) only; no roadmap on main states the
Lie bundle of a general smooth group scheme over a base (searched by object: `e^*Ω`, `ω_G`). The
supplier's `Suggested.lean` states four headline theorems, not one signature per section, so the units
owe no declaration.

## Verified sound

- Declarations read: 11 of 11. Bold targets and API bullets read: every line of §§1.1, 2.2, 2.3, 3.4.
  Checks recomputed: 28 (README) and 7 (units).
- Library names: the 65 dotted names in code font of the README and the units were searched at the
  pins and all found; opened one by one, among them `TauCeti.AlgebraicGeometry.projectiveLine.infinity`,
  `Derivation.cotangentDualBaseChangeEquiv`, `TauCeti.ext_of_genericFiberι_eq`,
  `IsDedekindDomain.flat_iff_torsion_eq_bot`, `HahnSeries.map`, `LaurentPolynomial.invert`. No pinned
  declaration states a target of the Lean file; none of its four definitions exists at the pins.
- Locators verified: Stacks 5 of 5 (Definitions 29.41.1 and 29.44.1, Lemmas 29.35.12 and 29.44.7 at
  Stacks lines 4233, 4637, 3148, 4697 of the Morphisms text; Lemma 39.6.3 in the Groupoids text);
  OAI26TCD 4 of 4 (§1.2 on printed p. 2, §13.2.1 on p. 64, Definition 13.6 and the proof of Lemma 13.7
  on p. 65; OAI26TCD lines 70–71, 3170, 3215, 3240, 3247); OAI26lib 11 files opened at the commit
  (Spec, Identity, Definition, Volume, Existence of NeronModels; Spec, Line, Tools of
  GlobalFunctionFields; LaurentSeries/Defs; AbelianVarieties/DualSpec; Assembly/BirchSwinnertonDyer):
  the classes, the fields `belyi`, `high`, `mul`, `cube`, the lemma `misses`, and the three closed terms
  with the arguments the README names.
- Sibling citations checked: 29 rows above, each section opened. Ownership against open work: checked
  against main, the board's packages and the open heads given; the H-projective notions and (R₀)_k are
  cited to their owners, and the Lean file reuses no fully qualified name of another roadmap.
- Policy: `theorem` only, no `set_option`, no sorry'd data, no pull-request number or process word in
  the README or docstrings, no machine path; the change is the package folder and its three units.
- Headlines: covers étale over the torus, places of large degree, clauses (2)–(4) and identity models
  are stated; clause (1) is cited to NeronModelsAndSemistableAbelianVarieties §1.9, whose Lean file
  states it over connected Dedekind schemes, and the docstring says so. Layer 3 has no headline.
- Dependency check:

  ```
  depcheck: 178 roadmaps, 1074 edges, 0 problem(s)
  ```

- Section check:

  ```
  sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

  It read the four roadmaps that are still open against their heads.
- Filed text: 4 sections compared, with the three additions and the two opening paragraphs; departures: none. §2(b)–(c) and §3(c) of board issue 45398 are carried as `corrected: F01` of the first design review, which I read: the filed form (given the class of the dual and (R₀)) is said to follow. The filed citations of AbelianDualityAndLifting, a board package without a text, are carried in prose.

## Not verifiable

- BLR90 (§1.2, Definition 1, p. 12): paywalled, recorded as uncertified; the locator is the one the
  supplier's §1.1 and the pinned `Neron/Model.lean` give.
- The other files of OAI26lib named in the provenance section (about 30) were not opened this round.
- Elaboration was not run in this read-only pass; the types compared are the elaborated ones of the
  file as it stands, which only docstrings separate from the first round's.
- NeronModelsAndHeightsPartII, TransferToTheTorus and the other consumers are board packages; what
  they take from this roadmap was not checked against their texts.

## Source issues

- none

## For the human reviewers

- Licence: the headline classes come from the formal library of github.com/openai/math (Apache 2.0, machine-written, not refereed). `Suggested.lean` states them on Tau Ceti carriers; names, binders and statements differ from the library's files I opened.
- Dependency: StableReduction §2.9 is defined only at the head of the pull request adding ResolutionInPositiveCharacteristic (README Conventions, line 100); that pull request merges first.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d60dcf2f135bc45dc8a8a1ff8fec7c7709c90254", "job": "RT-NeronModelsAndHeights~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
