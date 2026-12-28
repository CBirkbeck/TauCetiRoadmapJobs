# DESIGN-NeronModelsAndHeights

Design of `packages/NeronModelsAndHeights/design/README.md` and `design/plan.json`, with
`packages/NeronModelsAndHeights/sources.toml`. Read against content main 1a92c4f48867, the pins Mathlib
9a422c5b432b and Tau Ceti f98bd9c3c208, and the open supplier heads DivisorClassesOnSurfacesOverFiniteFields
(#8015 at a9f7fc6), DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce),
DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3) and ResolutionInPositiveCharacteristic
(#7690 at 02752b8).

## What the design covers

Part I of the two-part roadmap NeronModelsAndHeights (Part II is the board target
NeronModelsAndHeightsPartII). Three layers, four sections, numbered as the filed sections (filed §N is
section `k.N`, clause letters kept, so the consumers' citations `§1(a)`, `§2(b)`, `§3(c)`, `§4(c)` stay
readable as §1.1(a), §2.2(b), §2.3(c), §3.4(c)):

- **Layer 1, §1.1** (filed §1): Laurent rings `G_p`, `L_p`, signs and end maps (a); the line `Line_p`
  with torus inclusion `j` (coordinate `T = X₀/X₁`), ends `0 = [0:1]`, `∞ = [1:0]` and its window (b);
  over-covers (c); the tools on bases (d): (i) covers étale over the torus inside every nonempty open,
  (ii) places of large degree, the added general form (ii′) for every scheme of finite type over a
  finite field, and the Artin–Schreier lemma. Two routes for (i): Kedlaya's projections
  (PadicDifferentialEquationsAndRigidCohomology §RD.5.6, the filed instance) and the formal library's
  (étale coordinate, Artin–Schreier map, extension from a dense open).
- **Layer 2, §2.2** (filed §2): the Néron mapping property, Néron models over a base, `c_v` (a), with
  API (agreement with NeronModelsAndSemistableAbelianVarieties §§1.1–1.5 and Tau Ceti's
  `TauCeti.AlgebraicGeometry.Neron.NeronModel`, uniqueness, extension of homomorphisms, sections,
  component counts); the headline (b) with its four clauses; status and routes (c): filed status T2
  with the formal library's construction for clause (2), plus complete tree routes for (1), (3), (4);
  comparisons (d). **§2.3** (filed §3): evaluation, identity models, existence (T1), with uniqueness of
  identity models added.
- **Layer 3, §3.4** (filed §4): `Ω¹` of a smooth morphism (a), `ω_G` and `Lie G` with API (b), `χ(G)`,
  `vol_v(G)`, `volume(G, E)` (c).
- **Three additions to NeronModelsAndSemistableAbelianVarieties**, the filed (A1)–(A3), written in full
  under "Exact supplier contracts" and recorded as plan gaps: (A1) base change along regular maps of
  discrete valuation rings (end of NM Layer 1), (A2) finite index of the sections of the identity
  component (end of NM Layer 2), (A3) the Lie bundle of a smooth group scheme (end of NM Layer 1).
  Needs lines cite them in the title form `NeronModelsAndSemistableAbelianVarieties Layer N (its
  section on …, which this roadmap adds)`. No open pull request adds a section to NM Layers 1 or 2
  (checked at the heads of #6719, #6810, #8589, #8864: Layer 1 ends at §1.11, Layer 2 at §2.9), so the
  package can give them §1.12, §1.13 and §2.10 unless that changes.

Validator: `design.validate_plan` returns `[]`; `design_summary`: design of NeronModelsAndHeights: 3
layers, 4 targets, 30 tests, 3 gaps (3 for suppliers).

## Decisions

- **AbelianDualityAndLifting (ADL)** is a board target with a triage only: no design, not on main, no
  roadmap pull request, not in the merge order. It is therefore no supplier. Its filed citations
  (§1(a) groups over a base and cartesian arrows, §1(g) tangent modules, §4 the class of the dual,
  Addition 8 of §1) are carried in prose (Conventions, §2.2(c), §3.4 comparisons), and the Needs lines
  cite the tree owners instead: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 and
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 (groups), Mathlib `CategoryTheory.IsPullback`
  (cartesian arrows), FunctorOfPoints §5.1 (dual numbers). The class of the dual enters only the
  formal library's route of §2.2(b)(2).
- **General forms proposed by the triage.** G1 (base change along every extension of index one with
  separable residue extension, BLR §7.2 Theorem 1) and G2 (quasi-projectivity of Néron models over every
  Dedekind scheme, BLR §6.4 Theorem 1) rest on a text that cannot be read here (BLR90, uncertified);
  their exact hypotheses could not be confirmed, so neither is planned (proposed Part II below). (A1)
  is kept as filed, at the generality of regular maps, with its complete Néron–Popescu route. G3 (the
  classes over every Dedekind scheme) needs G1 and G2 and is not planned. G4 is adopted as §1.1(d)(ii′):
  the same route works for every scheme of finite type over a finite field.
- **Route of §2.2(b)(3).** The filed tree route cites NM §1.9 for the abelian scheme over an open set,
  which gives no H-projectivity; the design spreads out the closure of `A ⊆ ℙⁿ_K` in `ℙⁿ_X` instead
  (SchemeAndStackFoundations §§0.8, 0.9), so clause (3) (good and H-projective) has a complete route.
- **Route of §2.2(b)(4).** The regularity of `φ` is written out: `[K : K^p] = p` from
  `dim Ω¹_(K/𝔽_p) = 1` and DerivedDeRhamCohomology §0.23, then the Eisenstein argument, then (A1).
- **§2.3 route** uses GroupSchemesOverABase §0.2 directly (it needs no finiteness of the set of
  disconnected fibres), with NM §2.1 named as the same object.
- **`Ω¹` of a morphism over a non-affine base** is StableReduction §0.1 (Tau Ceti has only the affine
  base).
- **Convention witness for the ends.** Tau Ceti's `projectiveLine.torusInclusion` uses the chart of
  index `1` with coordinate `T = X₀/X₁`, and Tau Ceti's `projectiveLine.infinity` is `[0:1]`, where
  `T = 0`: it is this roadmap's end `0`. Recorded as a Check in §1.1(b).
- **OAI26lib names** appear in the README only unbackticked, in the provenance section; every
  backticked Lean name is a Mathlib or Tau Ceti declaration checked at the pin (list below).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) end maps | `ι_∞(T + T⁻²)`; `ι_e(T·T⁻¹)`; reduction `ℤ → 𝔽_3` of `2T − T⁻¹` | `T⁻¹ + T²` (coefficient of `T²` = coefficient of `T⁻²` in the source = 1); `1 = ι_e(T)ι_e(T⁻¹)`; both sides `2T⁻¹ + 2T` | holds; `ι_∞ = ι_0` would put `T` in `𝔽_p[[T]]` at `∞` | two Checks; naturality API |
| 1.1(a) sign involution | `e = ∞`, `i = 3`; `e = 0`, `i = −2` | `(−1)(−3) = 3`; `1·(1·(−2)) = −2` | holds | API bullet |
| 1.1(b) line, ends | `p = 2`; Tau Ceti carriers | degree-one places `T = 0, 1, ∞`; ends `{0, ∞}`; `T = 1` and `T² + T + 1` in the torus; Tau Ceti `infinity = [0:1]`, `T = X₀/X₁ = 0` there | holds; naming trap found | Check pinning `infinity` = end `0` |
| 1.1(c) over-covers | identity cover with window torus minus `{T = 1}`; cover `[X₀:X₁] ↦ [X₀^p:X₁^p]` | square commutes, pull-back of torus is the whole torus, so not cartesian; preimage of torus = torus, derivative `pT^(p−1) = 0` | definition separates cartesian from commutative; over-covers need not be étale | existence criterion and uniqueness API; two Checks |
| 1.1(d)(i) | `B = Line_p`, `U` torus or `X`; `E : y² = x³ − x` over `𝔽_3` with `x`; projectivity of `X` over `𝔽_p` | identity data work; `x` ramifies at `(1,0)`, `(2,0)` over `x = 1, 2` in the torus; `X → Spec k → Spec 𝔽_p` H-projective by Stacks 01WE | holds; naive coordinate fails | PDERC instance written: pure dim 1, geometrically reduced, `D` finite, `S` a place, `H = {∞}` |
| 1.1(d) lemma | `X = ℙ¹`, `x = T`, `n = 1`; `n = 0` | `a ∈ 𝔽_p ↦ a^p − a = 0` (end 0); `α ∈ 𝔽_(p²)∖𝔽_p ↦ α^p − α ≠ 0` (torus, deg 2 not dividing 1); `AS_0 = 0` not étale | both hypotheses `deg v` divides `n`, `n > 0` needed | Checks |
| 1.1(d)(ii), (ii′) | `Line_2`, torus, `n = 1`; `Y = Spec 𝔽_q`, `V = Y` | `T² + T + 1`, degree 2 > 1; only closed point has `#κ = q`, fails for `pⁿ ≥ q` | holds; non-closed point needed in (ii′) | (ii′) added; Check |
| 2.2(a) mapping property, Néron model | `𝔾_(m,X)`; `A = Spec K` | nonconstant `t ∈ K^×` would extend to a unit of `Γ(X,O) = k`: no; `N = X` | smoothness and generic fibre do not suffice; degenerate case fine | Checks |
| 2.2(a) `c_v` | nonsplit `I₅`; `(ℤ/2)_X`; `𝔾_a` | 5 geometric components, Frobenius orbits `{0}`, `{1,4}`, `{2,3}`: `c_v = 1`, 3 components over `κ(v)`; `c_v = 2`; `c_v = 1` | definition distinguishes fixed geometric components from components over `κ(v)` | Checks; `c_v = #π₀(G_v)(κ(v))` API (`κ(v)` finite, so perfect) |
| 2.2(b)(1) | `A = 0`; `A = E₀ × K` | `N = X`; `N = E₀ × X` | holds; `X` connected Dedekind by DIV-III §1.1(a) | tree route via NM §§1.9, 1.5 |
| 2.2(b)(2) | `A = E₀ × K`; general `A` | `E₀ × X` H-projective, so quasi-projective; general case only by the formal library's outline, through (R₀) | status T2 as filed; no complete tree route | Doubt recorded; proposed Part II |
| 2.2(b)(3) | `A = E₀ × K`; `A = 0`; general | `U = X`; `U = X`; closure of `A` in `ℙⁿ_X`, spread out | holds with H-projectivity, which the NM §1.9 abelian scheme alone does not give | route via closure |
| 2.2(b)(4) | `R = Ô_v`; `R = O_v`, `φ = id`; `R` = valuation ring of `K_v(√ϖ)`; `φ(ϖ) = 0`; `K = 𝔽_p(T)`, `ϖ = T` | `φ(m_v)R = m_R` in the first two; `m_v R = m_R²` in the third, Tate point `√ϖ` of `R`-valuation 1, odd, against `v_R(q) = 2`: non-identity component, bijectivity fails; `φ(ϖ) = 0` impossible as `m_R ≠ 0`; `[K : K^p] = p` with basis `1, T, …, T^(p−1)`, `F ⊗ K(T^(1/p)) = F[x]/(x^p − T)` Eisenstein | hypothesis of index one needed; regularity holds | regularity route; Checks |
| 2.2(d) comparisons | DIV §10.4 Néron model; `A = Spec K` | quasi-compact + smooth = finite type; both give `X`, `c_v = 1` | agree | — |
| 2.3(b) identity model | `N` with a disconnected fibre; subgroup inside `N⁰` | `N` not good; an open subgroup of a connected group is closed, hence everything | identity model unique (`ι(G) = N⁰`) | uniqueness bullet; Check |
| 2.3(c) | constant `A`; curve with only `I₁` and nonsplit `I₅`; split `I_n` at one place | `G = N`, coker 0; `∏ c_v = 1`, coker 0; coker at most `n` | holds, bound by (A2) | Checks; Example |
| 3.4(a) | `𝔸¹_S`; étale `V → 𝔸^r_S`; `μ_p` | `Ω` free on `dz`; rank `r`; `e^*Ω¹(μ_p)` rank 1 against relative dimension 0 | smoothness needed | Check |
| 3.4(b) `ω`, `Lie` | `𝔾_m`; vector group of sections of `O(1)` on `ℙ¹`; finite étale | `ω = O·dt/t`, `Lie = O`; `Lie = O(1)`, `ω = O(−1)`; `Lie = 0` | direction of the dual pinned | Checks |
| 3.4(c) `χ`, `vol_v`, volume | `𝔾_m` on `ℙ¹` and genus `g`; vector group of `O(1)`; `E₀ : y² = x³ − x` over `𝔽_3`; `(ℤ/2)_X`; trivial group, `E = ∅`; `μ_p` | `χ = 1`, `1 − g`, `vol_v = (q_v − 1)/q_v`; `χ(Lie) = 2` vs `χ(ω) = 0`, volume `q²` vs `1`; `#E₀(𝔽_3) = 4`, `vol_v = 4/3`, volume over two degree-one places `3·16/9 = 16/3`; `vol_v = 2` vs `1` for the identity component; all `1`; `vol_v = 1/q_v` | consistent with DIV §4.5's `q^χ` in the numerator (its constant-curve Check, `χ = 1`) | Checks |
| (A1) | `R = O_(S,s)`, identity; index two | regular; `R/m_s R = R/m_R²` not reduced, so not regular, and the Tate curve shows the conclusion fails | hypothesis needed | Checks in the unit |
| (A2) | good reduction everywhere; split Tate curve over a complete discrete valuation ring, `ord(q) = n` | `T = ∅`, `N⁰(S) = N(S)`; quotient embeds into `ℤ/n` | holds | Checks in the unit |
| (A3) | `𝔾_m`; finite étale; vector group of `L`; `μ_p` | rank 1; rank 0; `Lie = L`, `ω = L^∨`; rank 1 against relative dimension 0 | smoothness needed | Checks in the unit |
| Conventions, quasi-projective | OAI26lib `IsQuasiProjective` (Geo/Proj/Defs.lean): `f` quasi-compact and `(f, g) : X → S × ℙⁿ` an immersion | `ℙⁿ_S → S` separated, so the immersion is quasi-compact iff `f` is: Stacks 01VW (2) | same notion | Convention bullet |
| Conventions, abelian variety over a field | good + H-projective vs Tau Ceti `AbelianVariety` | ⇐ JacobianChallenge §E.2, Mathlib commutativity; ⇒ SSF §0.8 `rational_point_component` | same objects | Convention bullet |

No `Suggested.lean` is written at the design stage, so no Lean context was checked.

## Notions moved down from later roadmaps

None from roadmaps in the merge order. The vocabulary of groups over a base and cartesian arrows of
groups, which the family's AbelianDualityAndLifting plans, is stated in this roadmap's Conventions,
because that roadmap has no design and is not in the merge order; the Conventions say whose notions
they are.

## Proposed Part IIs

- *NeronModelsAndSemistableAbelianVarieties, Part II (base change of index one).* For a connected
  Dedekind scheme, a closed point `s` and a local map `O_(S,s) → R` to a discrete valuation ring with
  `m_s R = m_R` and separable residue extension, `N ×_S Spec R` is the Néron model of `A_F`
  (Bosch–Lütkebohmert–Raynaud §7.2, Theorem 1, as the triage reads it; the text was not read). It would
  contain (A1) for every non-excellent case, e.g. the completion of a non-excellent discrete valuation
  ring.
- *NeronModelsAndSemistableAbelianVarieties, Part II (quasi-projectivity).* Néron models of abelian
  varieties over every connected Dedekind scheme are quasi-projective (Raynaud;
  Bosch–Lütkebohmert–Raynaud §6.4, Theorem 1, as the triage reads it; text not read). It would give
  §2.2(b)(2) a complete route without (R₀), and with the previous item the classes of §§2.2(b) and
  2.3(c) over every Dedekind scheme with perfect residue fields.

## Gaps (planned supplier additions)

| slug | supplier | section | needed by |
| --- | --- | --- | --- |
| neron-regular-base-change (A1) | NeronModelsAndSemistableAbelianVarieties | Layer 1: Néron models and their uniqueness (new section at its end, after §1.11) | 2.2(b)(4) |
| neron-identity-finite-index (A2) | NeronModelsAndSemistableAbelianVarieties | Layer 2: special fibres and component groups (new section at its end, after §2.9) | 2.3(c) |
| lie-bundle-smooth-group (A3) | NeronModelsAndSemistableAbelianVarieties | Layer 1: Néron models and their uniqueness (new section at its end, after §1.11) | 3.4(b) |

Each was searched by object: (A1) is stated nowhere beyond étale and smooth base change (NM §1.10,
Tau Ceti `NeronModel.baseChange`) and the completion (NM §1.7); (A2) is NM §6.4b only over opens of
`Spec 𝒪_F`; (A3) is stated for abelian schemes (AbelianSchemesAndArithmeticModuli §A1.3), semi-abelian
schemes (ShimuraCompactifications §6.1) and Néron models (NM §1.11), which the unit names.

## Sources

- **OAI26lib** (certified, author page, one key): every file the filed Source lines name was read at
  commit 25d68c0. 19 files not yet cached were fetched into scratch manifests (one `sources fetch` per
  file; two first refused with HTTP 503 and succeeded on a second try). Every filed line locator
  matched (file line = extraction line − 4): LaurentSeries/Defs 31–74; GlobalFunctionFields Line 32,
  40, 77, 98, 106, 113, Window 36, Spec 15–21, Tools 27–43, 47, 65, 76–123, 130–184, Finite 44, 56;
  NeronModels Definition 31, 37, 45–70, Spec 16–34, Existence 182–259, Construction (Reduction 23–143,
  Initial 64–86 with the resolution call at 72, Weak 22, 29, TestExists 103, Gauge 57, Encoding 161,
  Cube 57, Packet 84, GlobalAdapt 27, RegDesc 150, Extend 68), Group 63, 76, 88, Identity 28–50,
  ConnectedComponents/Identity 23–107, Core 24–97, Volume 21–29; Heights/SecEval 49;
  LieAlgebras/Bundle 34–68; CoherentSheaves/Euler 28; Transcendence MixedTate/AV/Cart 39, AV/Lie 32,
  Geo/Log/Diff 43–50 and 356, DiffSh 88, Kaehler 107; Assembly/BirchSwinnertonDyer 116–120, 153–156,
  185–187. No `sorry`, `admit`, `axiom` or `native_decide` in Assembly, Existence,
  ConnectedComponents/Identity, Tools or Finite. The manifest keeps one key; its locator lists the files.
- **OAI26TCD** (certified): §1.2 p. 2 (`OAI26TCD` line 70), §13.2.1 p. 64 (line 3170), Definition 13.6
  p. 65 (line 3215), the proof of Lemma 13.7 p. 65 (lines 3240 and 3247). Page markers equal printed
  pages here.
- **Stacks** (certified): Morphisms Definitions 29.41.1 (01VW), 29.44.1 (01W8), Lemmas 29.35.12 (02G1),
  29.44.7 (01WE) (`Stacks` lines 4233–4240, 4637–4642, 3148–3151, 4697); Groupoids Lemma 39.6.3 (047I).
- **BLR90** (uncertified, settled): cited at §2.2(a) for the Néron mapping property by the locator
  NeronModelsAndSemistableAbelianVarieties §1.1 gives (§1.2, Definition 1, p. 12). Not requested.
- No `needs-references.toml` was written: no text was missing. `sources check`: 0 problems.

## Ownership and overlaps

- Ownership was checked by object in the roadmaps on main, the board packages and the open roadmap
  pull requests (`roadmaps grep` on base change along regular maps, finite index of identity
  components, the Lie bundle as the dual of invariant differentials; the board filings citing this
  roadmap). Every general object has an owner that is cited: Néron models and identity components
  (NM), the identity component over a base (GroupSchemesOverABase §0.2), Lie bundles of abelian and
  semi-abelian schemes (AbelianSchemesAndArithmeticModuli §A1.3, ShimuraCompactifications §6.1),
  `Ω¹` of a morphism (StableReduction §0.1). This roadmap owns the objects of the filed text that are
  special to bases and to the line over `𝔽_p` (windows of the line, over-covers, base tools, Néron and
  identity models in the shape of groups over a base, volumes), and `χ(G)` for every smooth commutative
  `G` over a base, of which DivisorClassesOnSurfacesOverFiniteFields §4.5's `χ(B, Lie 𝒜)` is the case of
  the Néron model (cited as such). No declaration of this roadmap has a name of another roadmap.
- `roadmaps overlaps` on the main suppliers (NeronModelsAndSemistableAbelianVarieties,
  GroupSchemesOverABase, SchemeAndStackFoundations): no open pull request drops an id this README
  cites, and no cited id is defined only by an open revision. Four open pull requests change NM
  (#6719, #6810, #8589, #8864); none renumbers NM Layers 1–2. `roadmaps overlaps` cannot run on a
  design-stage name.
- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere (it did not check names
  outside TauCetiRoadmap on this host). The 51 backticked Mathlib and Tau Ceti names were checked at the
  pins by grep, among them `TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion`
  (ProjectiveLine/Scaling.lean:281), `…projectiveLine.infinity` (Basic.lean:640),
  `TauCeti.AlgebraicGeometry.Neron.NeronModel` (Neron/Model.lean:107) and its API,
  `TauCeti.Excellence.RegularAlgebraMap` (RegularAlgebraMap/Basic.lean:63),
  `Derivation.cotangentDualBaseChangeEquiv` (Tangent/Lie/BaseChange.lean:347),
  `AlgebraicGeometry.Scheme.Modules.eulerCharBelow` (Cohomology/EulerCharacteristic.lean:114),
  `TauCeti.AlgebraicGeometry.relativeDifferentialsGenericStalkEquiv` (Differentials/Rational.lean:61),
  `TauCeti.geometricallyConnected_of_section` (Geometrically/Connected.lean:130),
  `TauCeti.ext_of_genericFiberι_eq` (Fibers/SchematicDensity.lean:62), Mathlib
  `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral` (Group/Abelian.lean:131),
  `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale` (Etale/Kaehler.lean:37),
  `KaehlerDifferential.exact_mapBaseChange_map` (Kaehler/Basic.lean:782),
  `IsDedekindDomain.flat_iff_torsion_eq_bot` (Flat/TorsionFree.lean:141),
  `FiniteField.nonempty_algHom_of_finrank_dvd` (Finite/GaloisField.lean:284).

## Checks

Dependency check:

```
candidate: NeronModelsAndHeights is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 1033 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against 1a92c4f48867 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Negative control on a scratch copy (one Needs id of §1.1 changed to
`DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.97`): exactly one line,
`UNRESOLVED: … DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.97: not in the README`, so the signed
citations of the open-PR suppliers are read.

Other checks: the worker's `gates.scan_*` on the README all clean (the Lean-file scan `scan_no_imports`
reports its expected line-1 hit); `board.file_problems` 0 on the README, plan.json and sources.toml;
`depgraph.sign_problems` `[]`; `design.validate_plan` `[]`; `sources check` 0 problems.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Statement, "Scope" paragraph | Summary, Layer guide, Scope and ownership | reworded; the three classes of the headline: §2.2(b) here, the other two are Part II's |
| "What the statuses mean" (T1, T2, closed terms) | Conventions, "Statuses" | reworded |
| "Conventions and notation" | Conventions (universes, bases, groups over a base, cartesian arrows) | reworded; universe 0 kept as the formal library's case of a statement in any universe; "DIV-III §1" → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1, "DIV-III §2(b)" → its Conventions "Group schemes" (no §2(b) at the head), "DIV-II §1(a)" → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1, "ADL §1(a)" carried in prose (ADL has no design) |
| "Owned elsewhere" | Scope and ownership; contracts | reworded; "the top §3(e)" → DivisorClassesOnSurfacesOverFiniteFields §10.4, "the top §5" → §10.6, "RPC §3" → ResolutionInPositiveCharacteristic §8.1, "RPC §4(d)" → §9.2 (c); ADL §§1(g), 4 and Addition 8 carried in prose, tree owners on the Needs lines |
| §1 (a) Laurent rings, signs, end maps | §1.1(a) | reworded |
| §1 (b) the line | §1.1(b) | reworded; the chart made explicit as `T = X₀/X₁` |
| §1 (c) over-covers | §1.1(c) | same |
| §1 (d) base tools, routes of (i), (ii), the lemma | §1.1(d) | reworded; status T1 and closed term as filed; (ii′) added beside (ii) |
| §1 Needs | §1.1 Needs line | same (DIV-III §1.1, PDERC §RD.5.6, SSF §0.8, AlgebraicCurves §12G, Mathlib) |
| §1 addition (A1) | Exact supplier contracts, NM Addition (A1) | moved: end of NM Layer 1 (after §1.11) instead of "after §1.10", since an addition is a new section at the end of a layer; statement and route as filed |
| §1 addition (A2) | Exact supplier contracts, NM Addition (A2) | moved: end of NM Layer 2 (after §2.9) instead of "after §2.2"; statement and route as filed |
| §1 addition (A3) | Exact supplier contracts, NM Addition (A3) | same home (after §1.11); statement and route as filed; the comparison with dual numbers carried in §3.4(b) and its Comparisons |
| §2 (a) definitions | §2.2(a) | reworded |
| §2 (b) the class of Néron models | §2.2(b) | reworded (each clause as filed) |
| §2 (c) status and route | §2.2(c) | same status (T2, proved in the formal library given the class of the dual and (R₀)); complete tree routes for (1), (3), (4) added beside |
| §2 (d) comparisons | §2.2(d) | reworded |
| §3 (a)–(c), route, comparisons | §2.3(a)–(c) | reworded; status T1 as filed; route through GroupSchemesOverABase §0.2 without the finiteness step |
| §4 (a)–(c), route, comparisons | §3.4(a)–(c) | reworded; statuses as filed; the comparison with FunctionFieldLeadingTermsPartIV §12(h) is under Downstream consumers |
| "Not in this entry" | Scope and ownership; Downstream consumers (CrystalsAndSyntomicWindowsPartVII) | reworded |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References; sources.toml | same keys (OAI26lib, OAI26TCD); Stacks and BLR90 added |

## Beyond the filed text

- §1.1(d)(ii′): places of large degree on every scheme of finite type over a finite field.
- The explicit chart convention (`T = X₀/X₁`, ends `[0:1]` and `[1:0]`) and the Tau Ceti carriers of
  §1.1(b), with the Check on Tau Ceti's name `infinity`.
- API bullets: the existence criterion and composition of over-covers; agreement of Néron models with
  NM's marked models and Tau Ceti's `NeronModel`; sections `N(X) ≅ A(K)`; `c_v` as rational points of
  the component group; uniqueness of identity models; rank, invariance, functoriality, affine charts
  and dual numbers for `ω_G` and `Lie G`; `χ(G)` as Tau Ceti's `eulerCharBelow` at degree 2.
- Complete tree routes for §2.2(b)(1), (3) (closure in `ℙⁿ_X`, giving H-projectivity) and (4) (the
  regularity argument with DerivedDeRhamCohomology §0.23), beside the filed T2 route.
- Every Check (30 in plan.json), the Examples, Downstream consumers and the provenance section.
- Citations: Stacks (01VW, 01W8, 02G1, 01WE, 047I), BLR90 §1.2 Definition 1 (through NM §1.1),
  StableReduction §0.1, FunctorOfPoints §5.1, DerivedDeRhamCohomology §0.23, JacobianChallenge §E.2,
  AbelianSchemesAndArithmeticModuli §A1.3, ShimuraCompactifications §6.1, Tau Ceti and Mathlib
  declarations named above.

## Doubts about the filed text

- **§2(b)(2) has no complete route through the tree.** The formal library's route builds `Y` from the
  model over a curve of ResolutionInPositiveCharacteristic §9.2 (c), which takes (R₀); in the tree (R₀)
  is a named input (DivisorClassesOnSurfacesOverFiniteFields §10.6: "no statement here asserts" it), and
  steps (ii)–(iv) are outlines. The filed status (T2, proved in the formal library by a closed term)
  is carried; Raynaud's theorem (proposed Part II) would give a route.
- **"(R₀) (RPC §3, a closed term there)".** At its head ResolutionInPositiveCharacteristic derives
  (R₀)_k from (R)_k (§8.1) and (R)_k from the named input GAR_k; the closed term is the formal
  library's (`Resolution.Available.functionBSD`). Carried as filed, in the wording "its resolution
  statement (R₀)".
- **Stale ids (plain slips, corrected):** "DIV-III §1" (now §1.1), "DIV-III §2(b)" (no such section;
  groups over a base are in the DIV-III Conventions), "DIV-II §1(a)" (now §1.1), "RPC §3" (now §8.1),
  "RPC §4(d)" (now §9.2 (c)), "the top §3(e)" (DIV §10.4), "the top §5" (DIV §10.6). The ADL ids
  (§1(a), §1(g), §4, Addition 8) cannot be checked: ADL has a triage only (its triage maps them to
  1.1(a), 1.1(g), 2.4 and "Addition 8").
- The filed (A2) and (A3) remarks on NM §6.4b (the exact sequence over opens of `Spec 𝒪_F`) and §6.4d
  (`Lie(M⁰)` for connected Néron models) were checked on main and are accurate.
