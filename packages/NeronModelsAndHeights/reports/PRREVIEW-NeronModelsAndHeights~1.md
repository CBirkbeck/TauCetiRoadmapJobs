# Review of NeronModelsAndHeights (pull request #9780 at 9bc9937)
**Verdict:** accepted

**Summary.** Accepted with no finding: every statement held on the instances I computed, including the three sections added to NeronModelsAndSemistableAbelianVarieties, `Suggested.lean` elaborates with `sorry` as its only warning, and every supplier citation resolves. There are three small corrections (an unfinished sentence in the description, the Euler characteristic of the Lie bundle claimed by two sections, and `*Needs:*` lines that leave out suppliers now on main) and one format note, none of them blocking. One question goes to the author, whether (R₀)_k is needed for quasi-projectivity, and one licence question goes to the human reviewers.

## C01 — A sentence of the description stops at a colon

The prose of the description says "Over a base (a smooth projective geometrically connected curve `X` over a finite field with function field `K`), the roadmap builds:". Nothing follows the colon: the next paragraph is the list of files in the folder. A reader therefore never learns from the prose what the roadmap builds. The repair is to finish the sentence: "the projective line over `𝔽_p` with its torus and ends, covers of the line étale over the torus and places of large degree, Néron models over the base with their identity models, and the Lie bundle and volumes of smooth commutative groups". The other option is to drop the clause.

## C02 — The Euler characteristic of the Lie bundle has two owners in the text

Scope and ownership (lines 946–949) leaves "the Lie bundle of a smooth group scheme with its rank, base change and Euler characteristic" to NeronModelsAndSemistableAbelianVarieties §1.13. Lines 937–938 of the same section list "the Euler characteristic `χ(G)`" among what this roadmap owns. §3.4(c) (lines 776–778) then defines `χ(G)` without citing §1.13, the section this pull request adds, which already defines `χ(S, Lie(G/S))` as an integer for `S` proper over a field.

For a base the two numbers agree. `Hⁱ(X, Lie G)` is finite-dimensional and vanishes for `i ≥ 2`, so the truncated sum of `eulerCharBelow` with `n = 2` is the full sum, and no stated result is wrong. A reader still sees one object with two owners. The repair is one sentence in §3.4(c): `χ(G)` is `χ(X, Lie(G/X))` of NeronModelsAndSemistableAbelianVarieties §1.13, computed by `eulerCharBelow`, with that declaration's junk value. The Scope list would then say that this roadmap owns only its use in the volumes.

## C03 — Two `*Needs:*` lines leave out suppliers their routes and statements use

The route of §1.1(d)(i) uses StableReduction §2.9 (b), for composites of H-projective morphisms. The route of §2.2(b)(3) uses StableReduction §2.9 (c). Clause (2) of §2.2(b) is stated with (R₀)_k of ResolutionInPositiveCharacteristic §8.1, and its route takes §9.2 (c) of that roadmap. Yet the `*Needs:*` lines of §1.1 (line 314) and §2.2 (line 581) name neither roadmap; they appear only in prose and in the Dependencies paragraphs. §2.3 (line 696) has the same gap for §8.1, which the last sentence of 2.3(c) uses.

The cause is the branch's age: at its merge base neither StableReduction §2.9 nor ResolutionInPositiveCharacteristic existed, so these citations could not stand on a `*Needs:*` line, and both are on main now. Work is scheduled from these lines, so after a rebase they should carry the edges: StableReduction §2.9 on the lines of §1.1 and §2.2, ResolutionInPositiveCharacteristic §§8.1 and 9.2 on the line of §2.2, and §8.1 on the line of §2.3.

## N01 — The supplier's own lists are not extended for its three new sections

In NeronModelsAndSemistableAbelianVarieties, the Layer 1 Dependencies paragraph (line 668) does not name SchemeAndStackFoundations §§0.8, 0.9, 0.15, 2.5, 2.6 and 3.8 or StableReduction §0.1, which §§1.12–1.13 use. Its supplier contracts do not name them either. Its Downstream consumers list has no entry for NeronModelsAndHeights as the user of §§1.12, 1.13 and 2.10. One line in each list would fix this.

## Questions for the author

- Is the hypothesis (R₀)_k needed in §2.2(b)(2)? As I recall Bosch–Lütkebohmert–Raynaud, Chapter 6 (§6.4), Raynaud's theorem makes smooth separated group schemes of finite type over a Dedekind base quasi-projective, Néron models included. That would give H-quasi-projectivity over the base curve unconditionally, since `X` has an ample line bundle, by a complete route. The present route is the T2 outline, whose steps (ii)–(iv) no section owns. The filed form, given (R₀)_k, would then follow from the unconditional statement. I could not check this: BLR90 is behind a paywall and recorded as uncertified, and the publisher's page did not load. I therefore cannot confirm the locator or its exact hypotheses.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) end maps | `ι_∞(T+T⁻²)`; `ℤ→𝔽₃` on `2T−T⁻¹`; wrong model `ι_∞=ι₀` | `T⁻¹+T²`; `2T⁻¹+2T` in both orders; wrong model gives `T+T⁻²` | holds; the Check excludes the wrong model | none |
| 1.1(b) ends against Tau Ceti `infinity` | `infinitySection` = evaluation at 0 in chart 1; `torusInclusion` = `toLaurent` into chart 1 | `infinity=[0:1]`, i.e. `T=0`, the end 0; `p=2`: degree-one places `{0,1,∞}`, ends `{0,∞}` | holds | none |
| 1.1(c) over-covers | identity cover, window torus∖{T=1}; Frobenius `[X₀ᵖ:X₁ᵖ]` | pullback of the torus is the whole torus, so commutative but not cartesian; Frobenius: preimage = torus, `d(Tᵖ)=0` | holds | none |
| 1.1(d)(i) `exists_cover_etale_over_torus` | `Line_p`, `U`=torus, `f=id`; `y²=x³−x` over `𝔽₃` with `f=x`; Kedlaya with `D=X∖U` | identity: range = torus ⊆ U, `snd=id` étale; `x(x−1)(x+1)` ramifies at `x=1,2` in the torus; `f(D)⊆{∞}` | holds | none |
| 1.1(d) lemma (`deg v ∣ n`) | `ℙ¹`, `x=T`, `n=1`; `α∈𝔽_{p²}∖𝔽_p`; `n=0` | `aᵖ−a=0` (end 0); `αᵖ−α≠0` lies in the torus and `2∤1`; `AS₀=0` is not étale | holds | none |
| 1.1(d)(ii′) `exists_closedPoint_card_residueField_gt` | `Y=Spec 𝔽_q, V=Y`; `n=0`; `Line₂`, torus, `n=1` | no non-closed point, so it fails for `pⁿ≥q`; `1<#κ(y)` at a Jacobson closed point; `T²+T+1`: `4>2` | holds; not closed by `simp`/`rfl`/`trivial`/`infer_instance` | none |
| 1.1(d)(ii) `exists_place_card_residueField_gt` | from (ii′) with `y₀` the generic point | generic point lies in every nonempty open and is not closed (dimension one) | holds; one tactic does not close it | none |
| 2.2(a) `c_v` | nonsplit `I₅`; `(ℤ/2)_X`; `𝔾_a` | Frobenius `−1` on `ℤ/5`: orbits `{0},{1,4},{2,3}`, so `c_v=1` (3 components over `κ(v)`, 5 geometric); 2; 1 | holds | none |
| 2.2(a) mapping property is not smoothness | `𝔾_{m,X}`, `T=X`, nonconstant `t∈K^×` | an extension would lie in `Γ(X,O)^×=k^×`, but `t∉k` | holds | none |
| 2.2(b)(1) existence (cited) | NeronModelsAndSemistableAbelianVarieties `DedekindExistence` | same generic map `fromSpecStalk (genericPoint)`; base integral, Noetherian, regular, dimension one | holds | none |
| 2.2(b)(2) `neronModel_isHQuasiProjective` | `E₀×ℙ¹`; `A=Spec K` | `E₀×X` closed in `ℙ²_X`, and H-projective implies H-quasi-projective; `N=X=ℙ⁰_X` | holds | question above |
| 2.2(b)(3) `neronModel_exists_open_abelian` | `E₀×ℙ¹`; `A=Spec K` | `U=X` with fibres `E₀` geometrically connected; `U=X`, `N=X` | holds | none |
| 2.2(b)(4) `neronModel_existsUnique_extend_dvr` | `R=O_v, φ=id`; `R=Ô_v`; `p` odd, `I₁`, `R` the valuation ring of `K_v(√ϖ)` | identity: mapping property; `e=1` holds; `e=2`: `ord_R q=2`, `ord √ϖ=1`, point on a non-identity component, so bijectivity fails | holds; hypothesis needed | none |
| 2.2(c) regularity of `φ` | `F⊗_K K(ϖ^{1/pᵐ})` | equals `F[x]/(x^{pᵐ}−ϖ)`, Eisenstein over `R`, hence a field; `ϖ∉K^p`, so `K=K^p(ϖ)` | holds | none |
| 2.2(c) cube clause | cube identity at `(x,y,−y)` | `x−(x+y)−(x−y)−0+x+y+(−y)=0` gives `(x+y)+(x−y)=2x+y+(−y)`, matching OAI `DualTheory.cube` | holds | none |
| 2.3(c) `exists_identityModel` | `E₀×ℙ¹`; split `I_n` at one place; `H=𝔾_{a,X}` | `G=N`, `s={0}`; coset bound `K^×/(R^×q^ℤ)=ℤ/n`; `Hom(𝔾_a,A)=0`, so `h=0` is unique | holds | none |
| 2.3 uniqueness | open subgroup strictly inside `N⁰` | open fibre subgroup ⇒ closed ⇒ the whole connected fibre | holds | none |
| 3.4(b) Lie, not `ω` | `V(O(1))` on `ℙ¹`; `μ_p` | `Lie=O(1)`, `χ=2`, volume `q²`; with `ω=O(−1)`: `χ=0`, volume 1; `μ_p`: rank of `ω` is 1, relative dimension 0 | holds; smoothness needed | none |
| 3.4(c) volumes | `y²=x³−x` over `𝔽₃`; `𝔾_m`; `μ_p`; `(ℤ/2)_X`; trivial `G` | `x³=x` gives 4 points, `vol=4/3`, `3·(4/3)²=16/3`; `(q_v−1)/q_v`; `1/q_v`; 2 vs 1; 1 | holds | none |
| 3.4(c) `χ(G)` against §1.13 | `X` a proper curve over `k` | `Σ_{i<2}(−1)ⁱ dim Hⁱ` equals `χ(X,Lie)` of §1.13, since `Hⁱ=0` for `i≥2` | values agree; two owners | C02 |
| `IsHProjective`, `IsHQuasiProjective`, `ResolutionByProjectiveModifications` | Stacks 01W8(2), 01VW(2); ResolutionInPositiveCharacteristic `Suggested.lean` | closed and quasi-compact immersions into `Y×Proj ℤ[x₀..xₙ]`; bodies identical to that file's | holds | none |
| NeronModelsAndSemistableAbelianVarieties §1.12 (added) | `R=O_{S,s}`; `e=2` Tate curve; `φ(ϖ)=0` | localisation; `ℤ/2n≠ℤ/n` and `R/m_R²` not reduced; `ϖ` kills `R`, so not flat, so regularity forces `m_sR=m_R` | holds | none |
| §1.13 (added) | `𝔾_m`; finite étale group; `μ_p` over `𝔽_p` | `Lie=O`, rank 1; `0`; `e^*Ω` of rank 1 against dimension 0 | holds | none |
| §2.10 (added) | good reduction everywhere; split Tate curve over a complete `R` | `T=∅`, `M⁰(S)=M(S)`; `K^×/(R^×q^ℤ)≅ℤ/n=Φ(κ)` | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (its open head) | yes: bases integral, Jacobson, dimension one; covers; finite `R`-points | |
| 1.1 | PadicDifferentialEquationsAndRigidCohomology §RD.5.6 | yes (main) | yes: finite to `ℙⁿ`, étale off `H`, `f(D)⊆H`, `f(S)∩H=∅` | |
| 1.1 | SchemeAndStackFoundations §0.8 | yes (main) | yes: `etale_coordinates` | |
| 1.1 | AlgebraicCurves §12G | yes (main) | yes: (i), extension from a dense open into a proper target | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes: the base is a connected Dedekind scheme | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes (its open head) | yes: groups over a field | |
| 2.2 | JacobianChallenge §E.2 | yes (main) | yes: abelian varieties are projective | |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§1.1–1.5, 1.8–1.10, 1.12, 2.2 | yes (§1.12 added here) | yes | |
| 2.2 | SchemeAndStackFoundations §§0.8, 0.9, 0.21, 4.13 | yes (main) | yes: flatness, spreading out, regular maps, `regularLocus_eq_smoothLocus` | |
| 2.2 | DerivedDeRhamCohomology §0.23 | yes (main) | yes: `[k:k^p]=p^(dim Ω¹)` | |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A1.5, A3.2 | yes (main) | yes: cube; `[n]` finite locally free of rank `|n|^{2g}` over any base | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 10.4, 10.6 | yes (its open head) | yes | comparisons and (R₀) |
| 2.3 | GroupSchemesOverABase §0.2 | yes (main) | yes: open `G⁰`, smooth, quasi-compact, connected fibres | |
| 2.3 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.10 | yes (§2.10 added here) | yes | |
| 2.3 | SchemeAndStackFoundations §0.8 | yes | yes: `rational_point_component` | |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | |
| 3.4 | StableReduction §0.1 | yes (main) | yes: `Ω_{X/S}` glued over a non-affine base, with base change | |
| 3.4 | SchemeAndStackFoundations §§0.8, 2.5, 2.6, 3.8 | yes | yes | |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §§1.11, 1.13 | yes | yes | |
| 3.4 | FunctorOfPoints §5.1 | yes (main) | yes: comparison with the sheaf of differentials for every `Spec A`-point | |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 10.4; AbelianSchemesAndArithmeticModuli §A1.3 | yes | yes | comparisons only |
| NMSAV 1.12 | SchemeAndStackFoundations §§0.9, 0.15, 0.21 | yes (main) | yes: Popescu for regular maps of Noetherian rings | |
| NMSAV 1.13 | SchemeAndStackFoundations §§0.8, 2.5, 2.6, 3.8; StableReduction §0.1 | yes (main) | yes | |

- Source locators checked: Stacks 5 (01VW, 01W8, 01WE, 02G1, 047I); OAI26TCD 4 (§1.2, p. 2; §13.2.1, p. 64; Definition 13.6 and the proof of Lemma 13.7, p. 65, "quasi-projective product" at OAI26TCD line 3247); OAI26lib 6 files (NeronModels/Spec, Identity, Volume; GlobalFunctionFields/Spec; AbelianVarieties/DualSpec; Assembly/BirchSwinnertonDyer, where `BaseTools.functionBSD`, `Neron.functionBSD` and `NeronIdentity.functionBSD` take what the README says).
- Tau Ceti declarations opened at the pin: `projectiveLine.infinitySection`, `infinity` (ProjectiveLine/Basic.lean), `torusInclusion` (Scaling.lean), `IsProjective` (Morphisms/Projective.lean), `Neron.Model`, `NeronModel`, `existsUnique_iso` (Neron/Model.lean), `grpObj`, `existsUnique_grpObj_isMonHom`, `isCommMonObj`, `homMulEquiv` (Neron/GroupLaw.lean), `baseChange`, `restrict` (Neron/BaseChange.lean), `finite_setOf_natCard_residueField_eq` (ArithmeticZeta.lean, universe 0), `Scheme.Modules.eulerCharBelow`, `Derivation.cotangentDualBaseChangeEquiv`, `AbelianVariety`.
- Mathlib declarations opened at the pin: 7 (`nonempty_algHom_of_finrank_dvd`, `FiniteField.pow_card_pow`, `IsDedekindDomain.flat_iff_torsion_eq_bot`, `exact_mapBaseChange_map`, `tensorKaehlerEquivOfFormallyEtale`, `LaurentPolynomial.invert`, `isCommMonObj_of_isProper_of_geometricallyIntegral`).
- Cross-roadmap citations resolved: about 40 sections of 14 roadmaps, on main or at the open heads of the DivisorClassesOnSurfacesOverFiniteFields family; the supplier's new ids 1.12, 1.13 and 2.10 were unused in its README on main.
- Automatic checks: all passed at this head (the targeted build, the dependency check, the section check, the supplier-gap check, the text checks); rerun here: `depcheck: 160 roadmaps, 1035 edges, 0 problem(s)` and `sections: 0 finding(s) against bdc3f5060f12`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `sorry` warnings and nothing else; `#check @` on all 11 declarations shows every binder in place; the one-tactic probe closed 0 of 7.
- Filed text: one target, four numbered sections with additions (A1)–(A3), plus Conventions, Owned elsewhere and Why it matters, compared; departures: none. §§2(b), 2(c) and 3(c) are corrected: F01 of the design review ((1), (3), (4) unconditional; (2) given (R₀)_k). The AbelianDualityAndLifting citations (a board package with no content pull request) are carried in prose or as notions stated here, as the package report records. (A1)–(A3) stand as the supplier's §§1.12, 2.10 and 1.13.

Downstream use: `volume(G, E)` of §3.4(c) (FunctionFieldLeadingTermsPartII §§16–17), 9 clauses: `k`, `q`, places → Conventions and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; `G` → Conventions (`GrpObj`, `IsCommMonObj`, `Smooth`); `Lie G` → §3.4(b) and NeronModelsAndSemistableAbelianVarieties §1.13; `Hⁱ`, `dim_k` → SchemeAndStackFoundations §2.6, Tau Ceti `Scheme.Modules.Cohomology`; `χ(G)` → §3.4(c), `eulerCharBelow`; `G(κ(v))` → Conventions; `Lie_v(G)` → §3.4(c) and FunctorOfPoints §5.1; `#` → `Nat.card`; `E` → a finite set of places.

Downstream use: identity models, §2.3(c) (`exists_identityModel`), 12 clauses: base → `SmoothOfRelativeDimension`, `IsProjective`, `GeometricallyConnected`; `A` → `AbelianVariety`; `N` → `NeronModel (genericSpec X)`; group law → `NeronModel.grpObj`; `G` → GroupSchemesOverABase §0.2; open immersion homomorphism → `IsOpenImmersion`, `IsMonHom`; good → `Smooth`, `GeometricallyConnected`; H-quasi-projective → `IsHQuasiProjective`, §2.2(b)(2); arrow `c` → `Over.pullback` isomorphism; finite index → NeronModelsAndSemistableAbelianVarieties §2.10; unique extension → §§1.3 and 1.5 there, `Model.extend`; lifting → base change in GroupSchemesOverABase §0.2.

Downstream use: the four clauses of §2.2(b) (FunctionFieldLeadingTermsPartII §§13, 21), 4 clauses: (1) → NeronModelsAndSemistableAbelianVarieties §1.9; (2) → ResolutionInPositiveCharacteristic §§8.1 and 9.2 (c), StableReduction §2.9; (3) → SchemeAndStackFoundations §§0.8–0.9, NeronModelsAndSemistableAbelianVarieties §§1.8, 1.10; (4) → NeronModelsAndSemistableAbelianVarieties §1.12, SchemeAndStackFoundations §0.21, DerivedDeRhamCohomology §0.23.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, TwistedBundlesAndHermitianPencilsPartII (vocabulary only), NeronModelsAndSemistableAbelianVarieties, ResolutionInPositiveCharacteristic, StableReduction; shared and cited, each with one owner: the Néron mapping property and marked models (NeronModelsAndSemistableAbelianVarieties §§1.1–1.2 and Tau Ceti; §2.2(a) keeps a group-shaped variant and states how it differs), the statement file's Néron models and `c_v` (DivisorClassesOnSurfacesOverFiniteFields §10.4, compared in §2.2(d)), H-projectivity (StableReduction §2.9), (R₀)_k (ResolutionInPositiveCharacteristic §8.1), bases and covers (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1); the Euler characteristic of the Lie bundle is C02.

Source independence: 14 passages compared with 3 sources (Stacks 5, OAI26TCD 4, OAI26lib 5), no shared wording beyond formulas and standard terms; largest share OAI26lib, 43 of about 64 locators (file names, mostly in the Provenance section); contents compared with OAI26lib's folder layout under FunctionFieldBSD and with OAI26TCD's sections: independent (Layer 1 joins two folders, Layer 3 draws on three, no layer maps onto a run of either).

Research link: Layers 2–3 supply the Néron model, its identity component, the Tamagawa numbers `c_v` and `q^χ(B, Lie 𝒜)` that enter the leading coefficient of the function-field Birch–Swinnerton-Dyer formula (OAI26TCD, Theorem 1.2 and (1.1), p. 2, citing Kato–Trihan); Néron models as in BLR90 §1.2. Rests on the README and OAI26TCD p. 2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics test. OAI26lib's classes `BaseTools`, `Neron` and `NeronIdentity` (FunctionFieldBSD), not refereed, carry the headline targets. Field: arithmetic geometry. The Néron model is BLR90 (Springer, Ergebnisse (3) 21, 1990; DOI, page unavailable). No cited author matches CBirkbeck. Fit: function-field BSD.

## Not verifiable

- BLR90, §1.2, Definition 1, p. 12: paywalled and recorded as uncertified; the Springer page returned 503.
- Whether the OAI26lib files below the assembly file are free of `sorry`, which the status "proved in the formal library" assumes: I opened the assembly file and five specification files only.

## Source issues

- none

## For the human reviewers

- Licence: in `TauCetiRoadmap/NeronModelsAndHeights/Suggested.lean`, `neronModel_existsUnique_extend_dvr` and `neronModel_exists_open_abelian` follow the fields `dvr` and `ab_var` of the class `Neron` in OAI26lib, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/NeronModels/Spec.lean. The binders `R`, `F`, `φ` and the maximal-ideal hypothesis are the same; the names and carriers differ. That repository is under Apache-2.0.
