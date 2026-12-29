# Review of AbelianVarietiesOverFiniteFields (pull request #9835 at 6b51b47)
**Verdict:** accepted

**Summary.** Accepted: the revised torus argument supplies the character/cocharacter comparison and the Tate-module identification without changing the theorem. There are no blocking findings, two small corrections and no format notes: the PR summary overstates the allowed groups, and the earlier dependency-summary omission remains in inherited text. The dependency and section checks pass, and Lean elaborates with only the four expected `sorry` warnings. No additional question is left for human reviewers.

## C01 — The PR summary says “every commutative group” although §1.9 requires geometric connectedness

The `roadmap-summary` block's **Approach and generality** says: “Point counts define the Frobenius polynomial for every commutative group, tori and unipotent groups included”. This promises more than `TauCetiRoadmap/AbelianVarietiesOverFiniteFields/README.md`, §1.9, lines 344–345. Its own non-example, lines 407–409, rules out the constant group `ℤ/2`: its normalized counts are always `2`, whereas the required products tend to `1`. Replace the sentence with: “Point counts define the Frobenius polynomial for smooth, geometrically connected, separated commutative groups of finite type over finite fields, including tori and smooth connected unipotent groups.”

## C02 — Untouched text: README.md, Layer 1 Dependencies, still omits §1.9's inputs

The dependency summary in `TauCetiRoadmap/AbelianVarietiesOverFiniteFields/README.md`, line 417, still lists none of §1.9's five supplier roadmaps, although its Needs paragraph, lines 393–398, and the new supplier entries, lines 2662–2671, name them. This is the remaining part of the preceding C02; the scheduling edges are present. The paragraph is unchanged from the merge base: leave it alone in this repair and record a separate follow-up to append a sentence summarizing §1.9's inputs.

## Previous findings

- No R-numbered finding remained in the review of `ec8eeec`.
- C01 — repaired: §1.9, lines 380–398, names the cocharacter representation and diagonalizable-group points equivalence, derives the torsion comparison, and reconciles the two determinant formulas.
- C02 — partly repaired: the consumer appears at lines 2091–2093 and the supplier entries at lines 2467–2475 and 2662–2671; the inherited Layer 1 Dependencies paragraph remains unchanged (C02 above).

## Filed text

Filed text: none found.

## Verified sound

For the rank-two torus below, `M = [[0,−1],[1,−1]]` acts on cocharacters; `M³ = I`, `θ = Mᵀ`, and arithmetic Frobenius on characters is `(M⁻¹)ᵀ`.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.9 route: geometric character action is transpose of arithmetic cocharacter action | `φ=M`, `f=e₁`, `x=e₂` | `⟨Mf,x⟩=1=⟨f,Mᵀx⟩`; using arithmetic character action instead gives `−1` | correct variance | none |
| 1.9 route: determinant comparison | Split and norm-one rank-one tori over `𝔽₃` | Split: `3−1=abs(3−1)=2`; norm-one: `3+1=abs(−3−1)=4`; degree-two extension: `9−1=8` | absolute value and signs agree | none |
| 1.9 route: determinant comparison beyond involutions | `φ=M`, `q=2`, `r=1,2,3` | `det(2ʳI−Mʳ)` and `abs(det(2ʳθʳ−I))` both give `7,21,49` | agrees for nonsymmetric order-three action | none |
| 1.9 route and library contract: evaluation of cocharacters | Split `𝔾_m²` over `𝔽₅`; `χ=(a,b)` | `Hom(ℤ²,𝔽₅ˣ)` and `𝔾_m²(𝔽₅)` each have `16` elements; `(u,v)` evaluates as `uᵃvᵇ` on both sides | points equivalence has intended meaning | none |
| 1.9 route: torsion and Tate twist | Split rank two, `p=3`, `ℓ=2`, `m=2`; then `φ=M`, `q=2` | Torsion: `16=4²`; geometric Tate polynomial: `X²+X/2+1/4`; normalized products: `7/4,21/16,49/64` on both sides | identification and inverse spectra agree | none |
| New Chevalley contract | `𝔾_m × 𝔾_a × E/𝔽₅`, elliptic trace `2` | `(t,u,a)=(1,1,1)`; `d=3`; count `4·5·4=80`; normalized `80/125=16/25` | toric and unipotent terms both retained | none |
| New Lang contract | Projection `𝔾_m × 𝔾_a → 𝔾_a` over `𝔽₃`; disconnected-kernel control | `6=2·3`, all three target points lift; squaring on `𝔾_m(𝔽₃)` has image `{1}`, missing `−1` | connected-kernel hypothesis matters | none |
| New unipotent contract | `𝔾_a²/𝔽₂`, `ℓ=3` | Count `4=2²`; normalized `1`; geometric prime-to-2 torsion trivial, Tate rank `0`, polynomial `1` | scheme and point-count assertions agree | none |
| New weight contract and consumer entry | Elliptic trace `2` over `𝔽₅` | Inverse roots `(1±2i)/5`; polynomial `X²−2X/5+1/5`; degree `2`, constant `1/5`, value `4/5=#E/5` | NeronModelsAndHeightsPartII §1.6 uses exactly these clauses | none |
| PR summary's unrestricted group claim | Constant `ℤ/2`, any finite base field | Normalized counts `2`; any permitted root product tends to `1` | universal claim fails | C01 |

Rows for untouched statements stand as in the previous review of `ec8eeec`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.9 | NeronModelsAndSemistableAbelianVarieties §2.3 | yes, on main, lines 733–745 | yes | explicitly includes every smooth connected commutative group over a perfect field |
| 1.9 | ReductiveGroupsPartII §RG2.3.7 | yes, on main, lines 4873–4879 | yes | (b) trivial torsors; (c) surjectivity on finite-field points with connected smooth kernel |
| 1.9 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | yes, on main, lines 811–812 and 832–836 | yes | split unipotent groups are affine spaces; perfect fields supply splitting |
| 1.9 | AdelicAlgebraicGroups §2.4 | yes, on main, lines 1912–1922 | yes | take the connected reductive group to be the torus; determinant uses characters |
| 1.9 | WeightsInEtaleCohomology §2.1 | yes, on main, lines 225–233 | yes | geometric Tate Frobenius is inverse to the abelian Frobenius endomorphism |

- Change checked: 39 lines since `ec8eeec`; no new target, source or layer; all changes here are repairs and list entries. Against the merge base: 91 insertions, no removal or renumbering; no changed fingerprint requiring classification in this folder. `core = true` is present.
- Source locators checked: 0 newly introduced; the changed route derives its claims from the pinned declarations and five supplier citations above. No seeded target is changed; their earlier assessment is retained.
- Six cited library declarations reopened: `cocharacterLattice` and `cocharacterGaloisRepresentation` in `TauCeti/Algebra/AlgebraicGroup/MultiplicativeType/Cocharacter.lean`, lines 187 and 362; `schemePointsMulEquiv` in `TauCeti/Algebra/AlgebraicGroup/DiagonalizableGroup/Scheme/Points.lean`, line 305; `surjective_langMap` in `TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.lean`, line 105; `TateModule` in `TauCeti/Algebra/Module/Torsion/TateModule.lean`, line 137; `FiniteField.algEquivExtension` in `Mathlib/FieldTheory/Finite/Extension.lean`, line 129. Duality comparisons at Cocharacter lines 333 and 371 also agree.
- Cross-roadmap citations: five supplier citations resolved on main, and the new consumer entry checked against NeronModelsAndHeightsPartII §1.6, lines 241–262. None uses the altered sections of another supplier addition.
- Automatic checks at this head all passed, including the targeted build and supplier-gap check; none set aside. Independent output: `depcheck: 168 roadmaps, 1162 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Direct elaboration passed with four `declaration uses sorry` warnings only. All 15 `#check @name` probes elaborated; finite-field, characteristic, positive-degree, finite-dimensionality, reducedness and full-lattice hypotheses remain in the intended theorem signatures. No Lean statement changed; padding probes were not repeated.
- PR description checked against the complete folder diff: it identifies the supplier addition and added lists correctly, with no removed headline or supplier to disclose; C01 is the sole description correction for this folder. The outside-folder diff is empty after excluding the explicitly authorized folders and fingerprint record.
- Filed text: none found.

Overlap check: read CurvesOverFiniteFields, FaltingsFinitenessAndIsogenyTheorems and AbelianSchemesAndArithmeticModuli on main and at open heads #4629, #6810 and #9838 respectively. CurvesOverFiniteFields owns polynomial-level Weil data; AbelianSchemesAndArithmeticModuli owns abelian Tate modules and endomorphism polynomials; neither owns §1.9's general commutative-group polynomial. FaltingsFinitenessAndIsogenyTheorems shares no changed construction. The object search finds consumers citing §1.9, not a second owner. No cited id is dropped; the reported other change to this folder merges cleanly. Collisions in other supplier folders are outside this folder's review and already have a stated rebase order.

Source independence: changed passages only; 0 new source passages or locators, hence 0 source-text comparisons. The route and added contracts were compared with their library and roadmap suppliers; no copied exposition or reused data found. Arrangement comparison is unchanged from the preceding review: no layer was added, removed or reordered.

Research link: The headlines are Waterhouse's elliptic list (Waterhouse 1969), the classification of isomorphism classes in an isogeny class by ideals of orders (Deligne 1969, Centeleghe–Stix 2015, Marseglia 2018) and polarizations (Howe 1995). §1.9 is the Frobenius-polynomial input of the local Euler factors in the Birch–Swinnerton-Dyer formula over global function fields (NeronModelsAndHeightsPartII §1.6, used in its §2.2). Rests on the README's Summary and References and on that roadmap.

Scope: mainstream mathematics — headline sources Waterhouse (Ann. Sci. ÉNS (4) 2, 1969), Deligne (Invent. Math., 1969), Howe (Trans. AMS 347, 1995), venues read from the cached texts. No cited author matches the pull request's author. §1.9 is the standard point-count theorem from Chevalley's and Lang's theorems.

## Not verifiable

- No new verification obstacle. As in the preceding review, sources behind the supplier sections were not reopened; the changed passage cites those sections and pinned declarations directly.

## Source issues

- none

## For the human reviewers

- none
