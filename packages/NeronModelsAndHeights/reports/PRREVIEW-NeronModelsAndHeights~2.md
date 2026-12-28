# Review of NeronModelsAndHeights (pull request #9780 at 9bc9937)
**Verdict:** accepted

**Summary.** Accepted with no finding: every statement held on the instances I computed, the three sections added to NeronModelsAndSemistableAbelianVarieties included, `Suggested.lean` elaborates with `sorry` as its only warning, and every supplier citation resolves on main or at the open head that adds the roadmap. The head is the one the previous review read, so its three small corrections (an unfinished sentence in the description, the Euler characteristic of the Lie bundle claimed by two sections, and `*Needs:*` lines that leave out suppliers now on main) and its format note stand unchanged; none blocks. One question goes to the author, whether (R₀)_k is needed for quasi-projectivity, and one licence question to the human reviewers.

## C01 — A sentence of the description stops at a colon

The prose of the description says "Over a base (a smooth projective geometrically connected curve `X` over a finite field with function field `K`), the roadmap builds:" and nothing follows the colon: the next paragraph lists the files of the folder. A reader of the prose never learns what is built. Finish the sentence, for instance "the projective line over `𝔽_p` with its torus and ends, covers of the line étale over the torus and places of large degree, Néron models over the base with their identity models, and the Lie bundle and volumes of smooth commutative groups", or drop the clause.

## C02 — The Euler characteristic of the Lie bundle has two owners in the text

Scope and ownership (lines 946–949) leaves "the Lie bundle of a smooth group scheme with its rank, base change and Euler characteristic" to NeronModelsAndSemistableAbelianVarieties §1.13, and the same section (lines 937–938) lists "the Euler characteristic `χ(G)`" among what this roadmap owns. §3.4(c) (lines 776–778) then defines `χ(G)` without citing §1.13, which this pull request adds and which already defines `χ(S, Lie(G/S))` for `S` proper over a field.

The two numbers agree on a base: `Hⁱ(X, Lie G)` is finite-dimensional and vanishes for `i ≥ 2`, so the sum truncated at degree 2 is the full sum and no junk value occurs. No stated result is wrong, but a reader sees one object owned twice. One sentence in §3.4(c) would settle it: `χ(G)` is `χ(X, Lie(G/X))` of NeronModelsAndSemistableAbelianVarieties §1.13. The Scope list would then claim only its use in the volumes.

## C03 — Three `*Needs:*` lines leave out suppliers their statements and routes use

Clause (2) of §2.2(b) is stated with (R₀)_k of ResolutionInPositiveCharacteristic §8.1 and its route takes §9.2 (c) of that roadmap; the routes of §1.1(d)(i) and §2.2(b)(3) use StableReduction §2.9 (b) and (c); the last sentence of §2.3(c) uses ResolutionInPositiveCharacteristic §8.1. The `*Needs:*` lines of §1.1 (line 314), §2.2 (line 581) and §2.3 (line 696) name neither roadmap; they appear in the prose, the Dependencies paragraphs and the supplier contracts only.

Both sections exist on main now (StableReduction §2.9 at its line 565, ResolutionInPositiveCharacteristic §§8.1 and 9.2 at its lines 627 and 706) but not at the commit this branch started from, which is why the lines could not carry them. Work is scheduled from these lines, so after main is merged into the branch they should read: StableReduction §2.9 on the lines of §1.1 and §2.2, ResolutionInPositiveCharacteristic §§8.1 and 9.2 on the line of §2.2, and ResolutionInPositiveCharacteristic §8.1 on the line of §2.3.

## N01 — The supplier's own lists are not extended for its three new sections

In NeronModelsAndSemistableAbelianVarieties the change adds §§1.12, 1.13 and 2.10 and nothing else. Its Layer 1 Dependencies and its supplier contracts do not name StableReduction §0.1 or SchemeAndStackFoundations §§0.8, 0.9, 0.15, 2.5, 2.6 and 3.8 for the new sections, and its Downstream consumers have no entry for NeronModelsAndHeights. One line in each list would do.

## Questions for the author

- Is (R₀)_k needed in §2.2(b)(2)? As I recall Bosch–Lütkebohmert–Raynaud, §6.4, Theorem 1, a smooth group scheme of finite type with connected fibres over a normal Noetherian base is quasi-projective, which would give the identity model `N⁰` H-quasi-projective over `X` with no hypothesis (the curve `X` has an ample line bundle) and perhaps `N` as well. The filed form, given (R₀)_k, would then follow from an unconditional statement with a complete route, where the present route is an outline whose steps (ii)–(iv) no section owns. I could not check the locator or its hypotheses: the book is behind a paywall.

## Verified sound

Earlier review of this head: no finding to repair. C01, C02, C03 and N01 of that review are unrepaired (the folder, the supplier addition and the description are unchanged) and are restated above.

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) end maps | `ι_∞(T+T⁻²)`; `ℤ→𝔽₃` on `2T−T⁻¹`; wrong model `ι_∞=ι₀` | `T⁻¹+T²`; `2T⁻¹+2T` by both orders; wrong model gives `T+T⁻²`, `T` regular at `∞` | holds; Check separates | none |
| 1.1(b) end `0` vs Tau Ceti `infinity` | `infinitySection` = evaluation at `0` in chart 1; `torusInclusion` = `toLaurent` into chart 1 | `infinity=[0:1]` is `T=0`; `p=2`: degree-one places `{0,1,∞}`, ends `{0,∞}` | holds | none |
| 1.1(c) over-covers | identity cover, torus∖{T=1}; Frobenius `[X₀ᵖ:X₁ᵖ]` | pull-back of torus is whole torus ≠ window, commutative not cartesian; preimage of torus = torus, `d(Tᵖ)=0` | holds | none |
| 1.1(d)(i) `exists_cover_etale_over_torus` | `Line_p`, `f=id`; `y²=x³−x` over `𝔽₃`, `f=x`; `U=X` (`D=∅`) | range of `fst` = torus, `snd=id` étale; roots `0,1,2`, ramified at `x=1,2` in the torus; Kedlaya with empty `D` still gives `f` | holds | none |
| 1.1(d) lemma | `x=T`, `n=1`, `a∈𝔽_p`; `α∈𝔽_{p²}∖𝔽_p`; `n=0`; `Z=∅` | `aᵖ−a=0`, end `0`; `αᵖ−α≠0`, in torus, `2∤1`; `AS₀=0`; empty product `n=1>0` | holds | none |
| 1.1(d)(ii′) `exists_closedPoint_card_residueField_gt` | `Y=Spec 𝔽_q`; `Line₂`, torus, `n=1` | no non-closed point, conclusion false for `pⁿ≥q`; `T²+T+1`: `4>2` | holds; hypothesis needed | none |
| 1.1(d)(ii) `exists_place_card_residueField_gt` | from (ii′), `y₀` generic | generic point in every nonempty open, not closed (dimension one) | holds | none |
| 2.2(a) `c_v` | nonsplit `I₅`; `(ℤ/2)_X`; `𝔾_a` | orbits `{0},{1,4},{2,3}`: `c_v=1`, 3 components over `κ(v)`, 5 geometric; 2; 1 | holds | none |
| 2.2(a) mapping property ≠ smooth | `𝔾_{m,X}`, `T=X`, `t∈K^×∖k` | extension would lie in `Γ(X,O)^×=k^×` | holds | none |
| 2.2(b)(1) existence (cited) | NeronModelsAndSemistableAbelianVarieties `DedekindExistence` | same `fromSpecStalk (genericPoint)`; base integral, Noetherian, normal, dimension one | holds | none |
| 2.2(b)(2) `neronModel_isHQuasiProjective` | `E₀×ℙ¹`; `A=Spec K` | closed in `ℙ²_X`; `N=X=ℙ⁰_X` | holds | question |
| 2.2(b)(3) `neronModel_exists_open_abelian` | `E₀×ℙ¹`; `A=Spec K` | `U=X`, fibres `E₀`; `U=X`, `N=X` | holds | none |
| 2.2(b)(4) `neronModel_existsUnique_extend_dvr` | `φ=id`; `R=Ô_v`; `I₁`, `R` of `K_v(√ϖ)`, `p` odd; `v` generic | mapping property; `e=1`; `ord_R q=2`, `ord √ϖ=1`: non-identity component, not in image; `m=0≠m_R`, no such `φ` | holds; index one needed | none |
| 2.2(c) regularity | `F⊗_K K(ϖ^{1/pᵐ})` | `F[x]/(x^{pᵐ}−ϖ)`, Eisenstein, a field; `ϖ∉K^p`, `[K:K^p]=p` gives `K=K^p(ϖ)` | holds | none |
| 2.3(c) `exists_identityModel` | `E₀×ℙ¹`; split `I_n` at one place; `T=∅`; `j` onto a bad place | `G=N`, `s={0}`; index `≤ #ℤ/n`; vacuous; no good `H≅j^*N` exists | holds | none |
| 2.3 uniqueness | open subgroup inside `N⁰` | open ⇒ closed in connected fibre ⇒ whole fibre | holds | none |
| 3.4(b) Lie, not `ω` | `V(O(1))` on `ℙ¹`; `μ_p` | `χ(O(1))=2`, volume `q²`; `χ(O(−1))=0`, volume `1`; rank of `ω` is 1, dimension 0 | holds | none |
| 3.4(c) volumes | `y²=x³−x` over `𝔽₃`; `𝔾_m`; `μ_p`; `(ℤ/2)_X`; trivial `G`, `E=∅` | 4 points, `4/3`, `3·16/9=16/3`; `(q_v−1)/q_v`; `1/q_v`; 2 vs 1; 1 | holds | none |
| 3.4(c) `χ(G)` vs §1.13 | `X` a proper curve | truncated sum at 2 = full sum, `Hⁱ=0` for `i≥2` | agree; two owners | C02 |
| `IsHProjective`, `IsHQuasiProjective`, `ResolutionByProjectiveModifications` | Stacks 29.44.1 (2), 29.41.1 (2); ResolutionInPositiveCharacteristic `Suggested.lean` | closed and quasi-compact immersions into `ℙⁿ_S`; bodies identical, namespaces differ | holds | none |
| Supplier §1.12 (added) | `R=O_{S,s}`; `e=2` Tate curve; non-injective `φ` | localisation; `R/m_R²` not reduced, `ℤ/2n≠ℤ/n`; flat local ⇒ injective | holds | none |
| Supplier §1.13 (added) | `𝔾_m`; finite étale; `μ_p/𝔽_p`; `O(1)` on `ℙ¹` | `Lie=O`; `0`; rank 1 vs dimension 0; `χ=2` vs `0` | holds | none |
| Supplier §2.10 (added) | good reduction everywhere; split Tate curve over complete `R` | `T=∅`, equality; `K^×/(R^×q^ℤ)≅ℤ/n=Φ(κ)` | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (open head) | yes: integral, Jacobson, dimension one; windows, covers, finite `R`-points | |
| 1.1 | PadicDifferentialEquationsAndRigidCohomology §RD.5.6 | yes (main) | yes: finite to `ℙⁿ`, étale off `H`, `f(D)⊆H`, `f(S)∩H=∅`, finite fields allowed | |
| 1.1 | SchemeAndStackFoundations §0.8 | yes (main) | yes: étale coordinates | |
| 1.1 | AlgebraicCurves §12G | yes (main) | yes: (i), extension from a dense open into a proper target | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes (open head) | yes: groups over a field, good, abelian variety | |
| 2.2 | JacobianChallenge §E.2 | yes (main) | yes | |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§1.1–1.5, 1.8–1.10, 1.12, 2.2 | yes (§1.12 added here) | yes | |
| 2.2 | SchemeAndStackFoundations §§0.8, 0.9, 0.21, 4.13 | yes (main) | yes | |
| 2.2 | DerivedDeRhamCohomology §0.23 | yes (main) | yes: `[k:k^p]=p^(dim Ω¹)` | |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A1.5, A3.2 | yes (main) | yes | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 10.4, 10.6 | yes (open head) | yes: `c_v`, `Lie 𝒜`; notions of the statement file; (R₀) over perfect fields in `Type` | |
| 2.3 | GroupSchemesOverABase §0.2 | yes (main) | yes: open `G⁰`, smooth, quasi-compact, connected fibres, base change | |
| 2.3 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.10 | yes (§2.10 added here) | yes | |
| 2.3 | SchemeAndStackFoundations §0.8 | yes | yes | |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | |
| 3.4 | StableReduction §0.1 | yes (main) | yes | |
| 3.4 | SchemeAndStackFoundations §§0.8, 2.5, 2.6, 3.8 | yes | yes | |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §§1.11, 1.13 | yes | yes | |
| 3.4 | FunctorOfPoints §5.1 | yes (main) | yes: tangent space by dual numbers, affine case as derivations | |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 10.4; AbelianSchemesAndArithmeticModuli §A1.3 | yes | yes | comparisons only |
| NeronModelsAndSemistableAbelianVarieties 1.12 | SchemeAndStackFoundations §§0.9, 0.15, 0.21 | yes (main) | yes | |
| NeronModelsAndSemistableAbelianVarieties 1.13 | SchemeAndStackFoundations §§0.8, 2.5, 2.6, 3.8; StableReduction §0.1 | yes (main) | yes | |

- Source locators checked against the text: Stacks 5 (Definitions 29.41.1 and 29.44.1, Lemmas 29.35.12 and 29.44.7 at Stacks lines 4233, 4637, 3148, 4697; Lemma 39.6.3 (047I) in the Groupoids chapter); OAI26TCD 5 (§1.2 at lines 71–84, p. 2; §13.2.1 at line 3170, p. 64; Definition 13.6 and the proof of Lemma 13.7 at lines 3215–3247, p. 65); OAI26lib 5 files (NeronModels/Spec, GlobalFunctionFields/Spec, NeronModels/Identity, NeronModels/Volume, Assembly/BirchSwinnertonDyer with the three closed terms and their arguments as the README says).
- Tau Ceti declarations opened at the pin: `Neron.Model` (smooth, separated, quasi-compact, marked, mapping property), `Model.extend`, `Model.hom_ext`, `NeronModel.extendHom` (Neron/Model.lean); `grpObj`, `existsUnique_grpObj_isMonHom`, `isCommMonObj`, `homMulEquiv` (Neron/GroupLaw.lean); `projectiveLine.infinitySection`, `infinity`, `torusInclusion`; `IsProjective`; `AbelianVariety`; `finite_setOf_natCard_residueField_eq`; `relativeDifferentialsGenericStalkEquiv`.
- Cross-roadmap citations resolved: every section of the table above, on main or at the open heads of the three DivisorClassesOnSurfacesOverFiniteFields roadmaps; the supplier's ids 1.12, 1.13 and 2.10 are unused on main and at the other open heads that change that folder.
- Dependency check: `depcheck: 160 roadmaps, 1038 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against bdc3f5060f12`, with the citations of the three roadmaps not on main read at their open heads. All automatic checks passed at this head.
- Elaboration: `Suggested.lean` gives 7 `sorry` warnings and nothing else; the one-tactic probe (`simp`, `rfl`, `infer_instance`, `trivial` on a copy of the file) closed 0 of 7; the elaborated types keep every binder, and each agrees with its README statement.
- Headlines: three in the Summary; all stated in Lean except existence, clause (1), which NeronModelsAndSemistableAbelianVarieties states as `DedekindExistence` and the module docstring names.
- Filed text: 4 sections compared, with the additions (A1)–(A3), the conventions and the end goal; departures: none. §§2(b), 2(c) and 3(c) of board issue 45398 are carried as `corrected: F01` of the first design review, checked against it ((1), (3), (4) unconditional, (2) given (R₀)_k, the filed form said to follow). The filed AbelianDualityAndLifting citations, a roadmap with no content pull request, are carried as notions stated here and in prose; (A1)–(A3) stand as the supplier's §§1.12, 2.10 and 1.13; the filed ResolutionInPositiveCharacteristic §§3 and 4(d) are that roadmap's §§8.1 and 9.2 (c).

Downstream use: `volume(G, E)` of §3.4(c), 9 clauses: `k`, `q`, places → Conventions and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; `G` → Conventions; `Lie G` → §3.4(b), NeronModelsAndSemistableAbelianVarieties §1.13; `Hⁱ`, `dim_k` → SchemeAndStackFoundations §2.6, Tau Ceti `Scheme.Modules.Cohomology`; `χ(G)` → §3.4(c); `G(κ(v))` → Conventions; `Lie_v(G)` → §3.4(c), FunctorOfPoints §5.1; `#` → `Nat.card`; `E` → a finite set of places.

Downstream use: identity models, §2.3(c) (`exists_identityModel`), 12 clauses: base → `SmoothOfRelativeDimension`, `IsProjective`, `GeometricallyConnected`; `A` → `AbelianVariety`; `N` → `NeronModel (genericSpec X)`; group law → `NeronModel.grpObj`; `G` → GroupSchemesOverABase §0.2; open immersion homomorphism → `IsOpenImmersion`, `IsMonHom`; good → `Smooth`, `GeometricallyConnected`; H-quasi-projective → `IsHQuasiProjective`, §2.2(b)(2); arrow `c` → `Over.pullback` isomorphism; finite index → NeronModelsAndSemistableAbelianVarieties §2.10; unique extension → §§1.3 and 1.5 there, `Model.extend`; lifting → base change in GroupSchemesOverABase §0.2.

Downstream use: the four clauses of §2.2(b), 4 clauses: (1) → NeronModelsAndSemistableAbelianVarieties §1.9; (2) → ResolutionInPositiveCharacteristic §§8.1 and 9.2 (c), StableReduction §2.9; (3) → SchemeAndStackFoundations §§0.8–0.9, NeronModelsAndSemistableAbelianVarieties §§1.8, 1.10; (4) → NeronModelsAndSemistableAbelianVarieties §1.12, SchemeAndStackFoundations §0.21, DerivedDeRhamCohomology §0.23.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, NeronModelsAndSemistableAbelianVarieties, ResolutionInPositiveCharacteristic, StableReduction (AbelianDualityOnToriPartII and TwistedBundlesAndHermitianPencilsPartII by vocabulary only: nothing shared); shared and cited, each with one owner: the mapping property and marked models (NeronModelsAndSemistableAbelianVarieties §§1.1–1.2 and Tau Ceti; §2.2(a) keeps a group-shaped variant and says how it differs), the statement file's Néron models and `c_v` (DivisorClassesOnSurfacesOverFiniteFields §10.4, compared in §2.2(d)), H-projectivity (StableReduction §2.9), (R₀)_k (ResolutionInPositiveCharacteristic §8.1), bases and covers (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1); the Euler characteristic of the Lie bundle is C02.

Source independence: 15 passages compared with 3 sources (Stacks 5, OAI26TCD 5, OAI26lib 5), no shared wording beyond formulas and standard terms (the longest run is seven words naming the open subgroup of fibrewise identity components); largest share OAI26lib, 37 of about 59 locators (file names of the Provenance section); contents compared with OAI26lib's folders under FunctionFieldBSD and with OAI26TCD's sections: independent (Layer 1 joins two folders, Layer 3 draws on three; no layer maps onto a run of either).

Research link: Layers 2–3 supply the Néron model, its identity component, the Tamagawa numbers `c_v` and `q^χ(B, Lie 𝒜)` of the leading coefficient in the function-field Birch–Swinnerton-Dyer formula (OAI26TCD, Theorem 1.2 and (1.1), p. 2); Néron models as in Bosch–Lütkebohmert–Raynaud 1990. Rests on the README and OAI26TCD p. 2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics test: OAI26lib's classes `BaseTools`, `Neron` and `NeronIdentity`, not refereed, carry the headline targets (files opened). Field: arithmetic geometry. Néron models: Bosch–Lütkebohmert–Raynaud, Springer, Ergebnisse (3) 21, 1990 (not opened). No cited author matches CBirkbeck. Fit: function-field BSD; the lowest rung is Tau Ceti's Néron models.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud, §1.2, Definition 1, p. 12: paywalled and settled as cited by locator alone; the definition itself was compared with Tau Ceti's mapping property instead.
- Whether the OAI26lib files below the assembly file are free of `sorry`, which the status "proved in the formal library" assumes: I opened the assembly file and four specification files only, and built nothing.

## Source issues

- none

## For the human reviewers

- Licence: in `TauCetiRoadmap/NeronModelsAndHeights/Suggested.lean`, `neronModel_existsUnique_extend_dvr` and `neronModel_exists_open_abelian` follow the fields `dvr` and `ab_var` of the class `Neron` in OAI26lib, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/NeronModels/Spec.lean: the binders `R`, `F`, `φ` and the maximal-ideal hypothesis agree; names and carriers differ. That repository is under Apache-2.0.
