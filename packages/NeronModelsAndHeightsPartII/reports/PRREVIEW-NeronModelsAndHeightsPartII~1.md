# Review of NeronModelsAndHeightsPartII (pull request #9835 at ec8eeec)
**Verdict:** accepted

**Summary.** Accepted: no findings. The roadmap's statements, its Checks and the six supplier sections it adds hold on every instance I computed, and every locator I opened supports what is cited. Two other things held as well: the Lean statements match the README in generality, and no supplier citation is upward or cyclic. There are five small corrections, none blocking: three are about the pull request's description, one notes that two of the added section ids are also added by other open pull requests, and one asks the HeightsRationalPointsAndObstructions addition to cite the section it uses rather than a whole layer. There is one format note. One question is left for the humans: a licence question on Lean definitions that follow the OpenAI formal library.

## C01 — The description's summary block says this part proves the function-field input, which the README does not claim

A reader of the description will take this roadmap to prove that finiteness of one primary part of Ш(A/K) implies the formula. Its paragraph "Why Tau Ceti wants it" says: "with NeronModelsAndHeights, this part proves the input that finiteness of one primary part of Ш(A/K) implies the formula". The README's Summary (lines 6–9) says only that this input "has a formal proof through three statements". One of them is on Néron models, in NeronModelsAndHeights; the other two, on local factors and heights, are stated here. The filed text puts it the same way: this part states what the formal proof of that input takes. The rest of that proof (Kato–Trihan, DivisorClassesOnSurfacesOverFiniteFields §5.3) is not here. Suggested wording: "with NeronModelsAndHeights, this part states the Néron-model, local-factor and height statements through which the formal proof of that input passes".

## C02 — "Finite generation comes from HeightsRationalPointsAndObstructions, bypassing Lang–Néron" is not what the cited section does

The paragraph "Approach and generality" of the description says this. But the section the README cites for finite generation (step (4) of §3.4, and §3.6) is HeightsRationalPointsAndObstructions §5.13b. That section derives finite generation from its §1.10, *Lang–Néron*, and cites Conrad, Corollary 7.2, p. 23, a corollary of the Lang–Néron theorem (Theorem 7.1). Only the formal library's own route avoids Lang–Néron, through descent with a Northcott bound. The README says so in §3.4: "The theorem of Lang and Néron is not on the library's route". Suggested wording: "finite generation is cited from HeightsRationalPointsAndObstructions §5.13b (Lang–Néron); the formal library's route reaches it by descent instead".

## C03 — The description announces lists that it does not contain

The prose ends "the roadmap builds four things:", and the next line is the folder line. The four items never appear. The "Dependencies (…)" sentence also has nothing after it. The supplier additions are named only by folder, so a reader learns neither the six new sections nor their ids:

- AbelianVarietiesOverFiniteFields §1.9;
- SchemeAndStackFoundations §3.9;
- NeronModelsAndSemistableAbelianVarieties §§5.8 and 5.9;
- AbelianSchemesAndArithmeticModuli §A4.15;
- HeightsRationalPointsAndObstructions §1.20.

Restore the four items, the list of six sections and the dependencies paragraph, as the port's draft of the body had them.

## C04 — Two of the added ids are also added by other open pull requests

SchemeAndStackFoundations §3.9 is also added, with other statements, by #8224, #8268, #8864 and #9800. AbelianSchemesAndArithmeticModuli §A4.15 is also added by #9836. In each case the second to merge renumbers its addition and its citations. In this README, SchemeAndStackFoundations §3.9 is cited in the Conventions, in §3.4 (route and *Needs:*), in the Dependencies of Layer 3 and in the supplier contracts. AbelianSchemesAndArithmeticModuli §A4.15 is cited in §2.8 and in the contracts.

## C05 — The added HeightsRationalPointsAndObstructions §1.20 cites a whole layer of SchemeAndStackFoundations where it uses one section

Its *Needs:* line ends with "SchemeAndStackFoundations Layer 3 (its section on Picard groups of faithfully flat families)". The scheduling tools read that as a need for all of SchemeAndStackFoundations Layer 3. The section meant is the §3.9 that this pull request adds, and this README's own §3.4 cites it as "SchemeAndStackFoundations §§3.4 and 3.9". Write "SchemeAndStackFoundations §3.9" there, and follow the id if it is renumbered at merge (C04).

## N01 — SchemeAndStackFoundations' References lack EGA IV₄

The added §3.9 cites EGA IV₄ (Corollaire 21.4.13, p. 361; Proposition 21.4.9, p. 358; Corollaire 21.4.11, p. 360). SchemeAndStackFoundations' `## References` lists only EGA I and EGA IV₃. The supplier-addition rules allow one entry there for it.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Frobenius direction | `𝔾_m`, `q = 4`, `ζ ∈ μ_5 ⊂ 𝔽_16` | geometric `σ = φ⁻¹`: `σ(ζ) = ζ^4` (as `4·4 ≡ 1 mod 5`), `σ(ζ)^4 = ζ`; on `ℚ_ℓ(1)` eigenvalue `1/4` | true | none |
| 1.1 (a)–(d), Checks | `𝔾_m`; `𝔾_a`; `E/𝔽_2`, `a = 1`; base change to `𝔽_4` | `P = X − 1/q`, arith. `X − q`, value `1 − q`; `P_E = X² − X/2 + 1/2`, `P_E(1) = 1 = 2/2`; squares sum `−3/4`, `P_{E′}(1) = 2 = 8/4` | true | none |
| 1.6, `existsUnique_isFittedToCounts` | `𝔾_m × E`; `ℤ/2` | product `(X − 1/q)(X² − (a/q)X + 1/q)`; `ℤ/2`: counts `2`, root product `→ 1` | true; geometric connectedness needed | none |
| `charpoly_rationalTateModule` | `𝔾_m/𝔽_3`, `ℓ = 2`; `𝔾_a`, `ℓ = p` | `σ_*` is `1/3` on `ℚ_2(1)`, charpoly `X − 1/3 = P`; `𝔾_a(Ω)[p] = Ω` infinite, so `ℓ ≠ 0` in `k` needed | true | none |
| `isFittedToCounts_abelianVariety` | `E/𝔽_2`, `a = 1`; `A = 0` | degree `2`, `P(0) = 1/2`; `A = 0`: `P = 1`, degree `0`, `P(0) = 1` | true | none |
| 2.1, `residueTests` | `ℤ_p` with `ζ_{p²}`; `𝔽_p + t𝔽_{p²}[[t]]`; `𝔽_2[[t]]`, `a³ + a + 1 = 0` in `𝔽_8` | ramified inertia moves `ζ`; `𝔽_{p²}` fixed, `ζ^p ≠ ζ`; `(a⁴)² = a`, `(a²)² = a² + a ≠ a` | true; char `p`, integral closedness needed | none |
| 2.2 (b), (c), Checks | split `I_n`; nonsplit; additive; good `E`; `𝔾_m`; `A = 0` | volumes `n(q_v − 1)/q_v`, `P = 1 + t/q_v`; `c_v`; `P(1) = #E/q_v`; `𝔾_m`: `1 − t`, value `0`; `1 = 1·1` | true | none |
| 2.2 (d) | `E/𝔽_q`, eigenvalue `α⁻¹` of `σ_*` | `σ(e(x)) = q·α⁻¹·e(x) = ᾱ·e(x)`; `H¹` eigenvalues `{α, ᾱ}`, trace `a` | true | none |
| 2.7 (a), (b), Checks | nonsplit `I_3/𝔽_2`; split `I_2/ℚ_3`; good `E` | `#Φ(k) = 1`, `#N_k(k) = 3`, `(3/2)·1 = 3/2`; `(2/3)·2 = 4/3 = 4/3`; `1 − aT + qT²` | true | none |
| 2.8 | split mult.; good `E` | `P(t) = 1 − t/q_v = P_v(t/q_v)`; `1 − (a/q_v)t + t²/q_v` both sides | true | none |
| 3.3 (a)–(d), `absDeg`, `IsRegulator` | `ℙ¹/𝔽_4`; `M = ℤ ⊕ ℤ/2`, `M′ = ℤ`, `h = 2ac`; `M = ℚ` | `Nat.log 2 4 = 2`; degree-3 place weight `6`; `r = 2` for both bases; no basis of `ℚ` | true | none |
| 3.4 (b), `mordellWeilPackage` | `A = D = 0`; constant `E₀`, `X = E₀` | `h = 0`, `r = 1`; `id` has infinite order, constant points lie in finite `E₀(k)` | true | none |
| 3.5, `properHeights` | `A = D = 0`; twist by `π^*O(v)`; extra point | `C = 0`; shift `deg v` for each section; `X` connected, no section meets the point | true | none |
| 3.6 | `E₀ × 𝕋_p`; `S = E₀`, `n = 0`; `Spec ℤ_p` | `A(𝕋_p) = E₀(𝔽_p)` finite; diagonal of infinite order; `E(ℤ_p)` uncountable | true | none |
| AVFF §1.9 (added) | norm torus; `𝔾_a`; `E` | `#T(𝔽_{q^r}) = q^r − (−1)^r`, root `−1/q`; `P = 1`; `q⁻¹X²P_E(1/X)` | true | none |
| SSF §3.9 (added) | EGA 21.4.11/13 hypotheses; two-component fibre; `ℙ¹ × 𝔾_a` | hypotheses match EGA; `O(C₁)·C₂ > 0`; `π^*O(1)` restricts to `0` on `X_η` | true | none |
| NM §5.8 (added) | `𝔾_m/ℤ_3`, `n = 2`; `𝔾_m/ℤ_2`; `𝔾_a/ℤ_p`, `n = p` | `{±1} ↔ {1, 2}`; `−1 ≡ 1`; `0` against `𝔽_p` | true; `n` invertible needed | none |
| NM §5.9 (added) | split; nonsplit; good `E` | `1 − qT/q = 1 − T`; `1 + T`; `(1 − ᾱT)(1 − αT)` | true | none |
| ASAM §A4.15 (added) | `E/𝔽̄_q`, geometric `σ` | `V_ℓ E(−1)` eigenvalues `qα⁻¹ = ᾱ`, `α`; untwisted `α⁻¹` of size `q^(−1/2)` | true | none |
| HRPO §1.20 (added) | `ĥ_L(x) = 1`, `𝔽_4`; constant `E₀` | `b_L(x, x) = 4 − 2 = 2`, `⟨x, fx⟩ = 2 log 4`; `(id, f)^*P = 2L`; constant pairs `0` | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | open head b7db0ce | yes | transport `a ↦ a ∘ Spec σ` |
| 1.6 | AbelianVarietiesOverFiniteFields §1.9 | this head | yes | (a)–(c) |
| 2.1 | SchemeAndStackFoundations §0.14 | main | yes | integral algebras over henselian rings |
| 2.2 | NeronModelsAndHeights §§2.2 and 3.4 | open head 2acd001 | yes | `c_v`, clause (4), local volume |
| 2.2 | AbelianDualityAndLifting §2.4 | open head 71c17c1 | yes | existence, isogenous, rows, torsion, multiplication |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | representing predicate |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head f01f9a3 | yes | `Ô_v` complete DVR, `loc_v` |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 and 5.8 | main; §5.8 this head | yes | identity component, `π₀`, torsion |
| 2.2 | ReductiveGroupsPartII §RG2.3.7 | main | yes | (c), connected kernel |
| 2.2 | SchemeAndStackFoundations §§0.14, 2.1 and 2.11 | main | yes | henselian, pullback, Kummer |
| 2.2 | EtaleCohomologyFoundations §F.3a | main | yes | inertia of a henselian trait |
| 2.7 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 and 5.9 | main; §5.9 this head | yes | formula through `N⁰_k` |
| 2.7 | RelativeJacobiansAndIntegralCurveModels §4.1 | main | yes | onto `Φ(k)` for finite `k` |
| 2.7 | ArithmeticGaloisRepresentations §6.3 | main | yes | **Local Euler factors** (linear dual) |
| 2.8 | AbelianDualityAndLifting §2.4 | open head | yes | via §2.2 (d) |
| 2.8 | AbelianSchemesAndArithmeticModuli §§A2.5, A2.8 and A4.15 | main; §A4.15 this head | yes | polarization, projectivity, twist |
| 2.8 | ArithmeticGaloisRepresentations §6.3 | main | yes | `P_v` |
| 2.8 | NeronModelsAndSemistableAbelianVarieties §5.6 | main | yes | `ℓ`-independence |
| 2.8 | EtaleCohomologyFoundations §F.3a | main | yes | inertia |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | `deg B`, `deg v` |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | dual triple |
| 3.4 | NeronModelsAndHeights §§2.2 and 2.3 | open head | yes | identity models, finite index |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | dual triple |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §2.1 | main | yes | identity component |
| 3.4 | SchemeAndStackFoundations §§3.4 and 3.9 | main; §3.9 this head | yes | Pic = Cl; kernel to generic fibre |
| 3.4 | HeightsRationalPointsAndObstructions §§1.20 and 5.13b | main; §1.20 this head | yes | pairing; `finitelyGeneratedField_points_fg` |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §4.4 | open head a9f7fc6 | yes | (b)–(d) |
| 3.5 | NeronModelsAndHeights §§2.2 and 2.3 | open head | yes | identity models |
| 3.5 | HeightsRationalPointsAndObstructions §§0.34 and 1.20 | main; §1.20 this head | yes | Weil class on points; (c) |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | regular curve |
| 3.5 | AbelianSchemesAndArithmeticModuli §A2.8 | main | yes | (1) projective |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | `amplePowersAndFixedTwists` |
| 3.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | main | yes | abelian schemes are Néron models |
| 3.6 | HeightsRationalPointsAndObstructions §5.13b | main | yes | finite generation |
| AVFF 1.9 | NeronModelsAndSemistableAbelianVarieties §2.3 | main | yes | commutative Chevalley, perfect field |
| AVFF 1.9 | ReductiveGroupsPartII §RG2.3.7 | main | yes | (b), (c) |
| AVFF 1.9 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | main | yes | `𝔸ⁿ` as a scheme |
| AVFF 1.9 | AdelicAlgebraicGroups §2.4 | main | yes | `#T(𝔽_q)` bullet |
| AVFF 1.9 | WeightsInEtaleCohomology §2.1 | main | yes | geometric Frobenius `π_A⁻¹` |
| HRPO 1.20 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.8 | main | yes | Poincaré, Mumford, projective |
| HRPO 1.20 | NeronModelsAndSemistableAbelianVarieties §§1.1, 1.8, 1.9, 2.1, 2.2 | main | yes | Néron models, identity component |
| HRPO 1.20 | SchemeAndStackFoundations §3.4 | main | yes | Pic = Cl |
| HRPO 1.20 | SchemeAndStackFoundations Layer 3 | main/this head | yes (§3.9) | C05 |
| NM 5.8 | SchemeAndStackFoundations §§0.14, 3.8 and 4.1 | main | yes | section property, `Ω¹`, étale criterion |
| NM 5.9 | ArithmeticGaloisRepresentations §6.3 | main | yes | `H¹_ℓ = Hom(V_ℓA, ℚ_ℓ)` |
| NM 5.9 | AbelianSchemesAndArithmeticModuli §§A2.5, A2.8 and A4.1 | main | yes | polarized pairing |
| ASAM A4.15 | EtaleCohomologyFoundations §F.0.4 | main | yes | topological invariance |

- Source locators checked against the text: 14. They are OAI26TCD §1.2 p. 2, Definition 13.3 p. 63, Lemma 13.7 pp. 65–67 and Lemma 13.12 p. 70 (cache markers = printed pages); EGA IV₄ 21.4.9 p. 358, 21.4.11 p. 360 and 21.4.13 p. 361; Milne ADT III Proposition 9.2 p. 295 and Proposition C.12 p. 323; Conrad06 Theorem 7.1 and Corollary 7.2 p. 23, Remark 9.9 and Theorem 9.10 p. 34; and the OAI26lib files below.
- OAI26lib files opened at 25d68c0: FrobeniusPolynomials/Defs.lean and Spec.lean; NeronModels/LocalPoly.lean and LocalFactors.lean; StatementComparison/LocalSetup.lean; Heights/NeronTateHeight.lean, Witness.lean, MWSpec.lean and ProperSpec.lean; Assembly/BirchSwinnertonDyer.lean (the closed terms of FFPoly.Available, LocalFactors, LocalSetup, WeakMW, MWPackage and ProperHeights, with the class arguments the README names).
- Library declarations at the pins: 40 Mathlib and Tau Ceti names from the README and the additions, elaborated with `#check`. `pullback_genericFiberι_eq_one_iff` (AlgebraicGeometry/SpecialFiber/Picard.lean) and `TauCeti.GroupScheme.surjective_langMap` (AlgebraicGeometry/GroupScheme/Lang/Surjective.lean) were opened in the source, their object files not being built. Mathlib's `EllAdicCohomology` is an additive group only, as the module docstring says.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. `#check @name` was run on twelve declarations; their types agree with the README. One-tactic probes (`simp`) on `existsUnique_isFittedToCounts` and `isFittedToCounts_abelianVariety` leave goals open, so neither is padding. The five duality predicates are identical to those of DivisorClassesOnSurfacesOverFiniteFieldsPartII at b7db0ce.
- Full gate rerun at this head: every check 0 (gaps 0, outside-folder 0), OK. Dependency check: `depcheck: 162 roadmaps, 1083 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c4420fa5c26`. The supplier additions add no new mutual edge: AbelianVarietiesOverFiniteFields and HeightsRationalPointsAndObstructions are cited by none of their new suppliers, and the other edges already existed on main.
- Filed text: 22 parts of board issue 45399 compared (§1 (a)–(d); Needs additions (1)–(5) with (3b), (3c); §2 (a)–(g), Comparison, manuscript; §3 (a)–(d) with Checks; §4 (a)–(b); §5; "Not in this part"; end goal); departures: none. Addition (4) is cited as RelativeJacobiansAndIntegralCurveModels §4.1 with NeronModelsAndSemistableAbelianVarieties §2.2, and the kernel and determinant clauses of addition (5) as DivisorClassesOnSurfacesOverFiniteFields §4.4 (c)–(d), as the package rounds settled.

Downstream use: local factors theorem §2.2 (c), 9 clauses: base → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; `A` → Tau Ceti `AbelianVariety`; `v`, `loc_v`, `q_v` → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; `H_ℓ` and its action → Mathlib `Sheaf.H`, Tau Ceti `Sheaf.H.pullback` (SchemeAndStackFoundations §2.1); local polynomial → §2.2 (a), (b); a geometric Frobenius exists → §§2.1, 2.2 (g); `N`, `c_v` → NeronModelsAndHeights §2.2 (a); volume → NeronModelsAndHeights §3.4 (c); `P_G` → §§1.1, 1.6.

Downstream use: Mordell–Weil package §3.4 (b), 7 clauses: finite generation → HeightsRationalPointsAndObstructions §5.13b; dual triple → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b) (`Represents`); good groups → `IsGoodGroup`; absolute degree → Tau Ceti `LineBundleClass.eulerDegree`; height, witness, regulator → §3.3 (b)–(d); route inputs → NeronModelsAndHeights §§2.2–2.3, SchemeAndStackFoundations §§3.4, 3.9, HeightsRationalPointsAndObstructions §1.20, DivisorClassesOnSurfacesOverFiniteFields §4.4.

Downstream use: Frobenius polynomial §§1.1 and 1.6, 5 clauses: counts → `pointOver`; `V_ℓ` → Tau Ceti `TateModule`; `σ_*` → `transportHom` (DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1); charpoly → Mathlib `LinearMap.charpoly`; existence and uniqueness → AbelianVarietiesOverFiniteFields §1.9.

Overlap check: read NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, AbelianDualityAndLifting, DivisorClassesOnSurfacesOverFiniteFieldsPartII, CrystalsAndSyntomicWindowsPartV (open), TwistedBundlesAndHermitianPencils, TateShafarevichFiniteness, ResolutionInPositiveCharacteristic (main); Néron and identity models, `c_v` and volumes → NeronModelsAndHeights (cited); `P_v(0) = 1`, `c_v ≥ 1`, Néron–Tate pairing, `Reg ≠ 0` → DivisorClassesOnSurfacesOverFiniteFields §§4.3–4.5 (cited, kept for comparison); duality predicate → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (restated in the Lean only); Frobenius polynomial → this roadmap (CrystalsAndSyntomicWindowsPartV cites it); no other roadmap states the objects of the six additions.

Source independence: 22 passages compared with 5 sources: the 14 locators above, the OAI26lib definitions against §§1.1, 2.2, 3.3–3.5, and 5 further passages (the Conventions on Frobenius, the routes of §§1.6, 2.1, 2.2 (e1) and step (2) of §3.4). None is shared beyond what a definition or formula forces. Largest share: OAI26lib, about 20 of 37 locators. Contents compared with the FunctionFieldBSD folder listing and with §13 of OAI26TCD: independent. The layers are the three classes of the headline; Layer 1 before Layer 2 is forced by the *Needs:* of §2.2, and the folder listing has other order and scope.

Research link: The local polynomials, volumes, heights and regulators are the terms of the Birch–Swinnerton-Dyer formula over global function fields in OpenAI (2026), §1.2 and Lemmas 13.7 and 13.12. Finite generation is Lang–Néron, as in Conrad (2006), Theorem 7.1 and Corollary 7.2. The pairing by Néron models is in Milne (2006), III Proposition 9.2 and Appendix C. This rests on the README and the texts read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"). It meets the published-mathematics test for the unrefereed OAI26lib and OAI26TCD, whose function-field BSD rests on arithmetic tensor geometry (OAI26TCD §1.3). Field: arithmetic geometry. Refereed background: EGA IV₄ (Publ. Math. IHÉS 32, 1967), Conrad (Enseign. Math. 52, 2006). No cited author matches CBirkbeck.

## Not verifiable

- The OAI26lib proof files named only for routes (LocalFactors/Unram.lean, Model.lean, Dvr.lean and the others) were not read; the statuses were checked against the class and closed-term files only.
- FunctionFieldLeadingTerms and TransferToTheTorus have no README in the board checkout; the Downstream consumers list was checked against their design files and filed texts.
- Conrad06 was read in the author's preprint; its journal pagination was not checked (the README cites the preprint pagination).

## Source issues

- none

## For the human reviewers

- Licence: `IsFittedToCounts`, `absDeg`, `IsHeight`, `IsHeightWitness`, `IsRegulator`, `mordellWeilPackage` and `properHeights` in `Suggested.lean` follow github.com/openai/math (lean/OAI/AlgebraicGeometry/FunctionFieldBSD, commit 25d68c0) in name and statement shape. The files are FrobeniusPolynomials/Defs.lean `ByCounts`, Heights/NeronTateHeight.lean, Witness.lean, Reg.lean, MWSpec.lean and ProperSpec.lean. The repository's LICENSE is Apache-2.0 (filed text); these files carry no licence header.
