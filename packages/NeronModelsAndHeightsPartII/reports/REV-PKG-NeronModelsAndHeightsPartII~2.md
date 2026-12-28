<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48285#issuecomment-8142673377 -->
Review (claude) of e208847

Verdict: needs_changes

**Source independence:** 31 passages compared with 5 sources (26 at cited locators, 13 of them files of OAI26lib, and 5 further passages: the Conventions on Frobenius and on logarithms, the paragraphs on the manuscript in §§2.8 and 3.3, and the docstring of `IsHeight`), none shared beyond what a definition forces (the longest common run is the six words naming the free quotients of the two groups of points); largest share OAI26lib, 17 of 29 locators; contents compared with the folders and the assembly file of OAI26lib and with §13 of OAI26TCD: independent (the assembly file runs Frobenius polynomials, weak Mordell–Weil, the Mordell–Weil package, local factors, proper heights, local setup; the manuscript treats heights before the `L`-function; the order here is forced only where §2.2 needs §§1.1 and 1.6).

**Research link:** The local factors, heights and regulators are the terms of the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields, as in OpenAI (2026), §1.2 and Lemmas 13.7 and 13.12; finite generation and the pairing are Lang–Néron theory as in Conrad (2006), §§7 and 9, and Milne (2006), III §9. Rests on the README's Summary and the texts read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for OAI26lib and OAI26TCD, unrefereed, which carry the classes and notions stated here. Field: arithmetic geometry. Supporting refereed texts read: EGA IV₄ (Publ. Math. IHÉS 32, 1967), Conrad (Enseign. Math. 52, 2006). No author matches the pull request's. Lowest rung: Tau Ceti's Tate modules, line classes, abelian varieties.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The surjectivity of `N_k(k) → Φ_A(k)` over a finite residue field, which the added NeronModelsAndSemistableAbelianVarieties §6.16 is written to state, is already stated on main by RelativeJacobiansAndIntegralCurveModels §4.1 with the same proof, and its description of `Φ_A(k)` is a bullet of the supplier's own §2.2.

   An implementer of step (e5) of §2.2 or of §2.7 (b) would find the same theorem in two roadmaps on main, each with Lang's theorem as its route, and nothing says which one is the statement; this is the situation the first round's finding removed for the pairing. `additions/nm-special-fibre-point-count.md` (lines 5–7) asks to prove "that the map `N_k(k) → Φ_A(k)` is onto, so that `#N_k(k) = #Φ_A(k)·#N⁰_k(k)`, and that `#Φ_A(k)` is the number of connected components of `N_k ⊗_k k̄` that `Gal(k̄/k)` maps to themselves", by triviality of `N⁰_k`-torsors from ReductiveGroupsPartII §RG2.3.7. On main, `TauCetiRoadmap/RelativeJacobiansAndIntegralCurveModels/README.md`, §4.1 (second paragraph, for a Néron model `N` of `A/K` over a discrete valuation ring), says that equality of the image of `N_k(k)` with `Φ(k)` "requires that the corresponding `N⁰_k-torsors` have rational points. Sufficiently, `H¹(k,N⁰_k) = 0`. For finite `k` this follows from the supplied Lang theorem", repeats it in its list ("the additional vanishing `H¹(k,N⁰_k) = 0` makes the component map surjective") and in a Check ("For finite `k`, Lang supplies the extra component lifting"), and cites the same §RG2.3.7 for it. The third clause is in the supplier itself: NeronModelsAndSemistableAbelianVarieties §2.2 proves "the rational component group is the Galois-fixed subgroup, `π₀(G/k)(k) = π₀(G_{k^sep})^{Gal(k^sep/k)}`" with `π₀(G/k)(k̄) = π₀(G_{k̄})`. What no roadmap states is the middle clause, the count, which is one line from the other two: the map is a surjective homomorphism with kernel `N⁰_k(k)`. The plan's reason for the addition (that the supplier counts rational components only for elliptic curves) is true of the supplier and overlooks the consumer of it that states the general case. This README cites RelativeJacobiansAndIntegralCurveModels nowhere.

   The smallest change: state the count where it is used and cite the two owners. In (e5) of §2.2 (lines 458–460) and in the route of §2.7 (b) (lines 539–540), replace the citation of §6.16 by "`N_k(k) → Φ_A(k)` is onto (RelativeJacobiansAndIntegralCurveModels §4.1, the residue field being finite) with kernel `N⁰_k(k)`, so `#N_k(k) = #Φ_A(k)·#N⁰_k(k)`, and `Φ_A(k)` is the set of components of `N_k ⊗ k̄` fixed by the Galois group (NeronModelsAndSemistableAbelianVarieties §2.2)"; put `RelativeJacobiansAndIntegralCurveModels §4.1` on the needs lines of §§2.2 and 2.7 and in the Dependencies and the supplier contracts; drop the unit, its record in `additions.json` and its entry in the plan's `gaps`; and let the label *addition (4)* of the Conventions name these two citations, so that the roadmaps of the family that use the label still resolve. RelativeJacobiansAndIntegralCurveModels is on main and consumes neither this roadmap nor its family, so no cycle arises; the supplier cannot itself cite it (it is that roadmap's supplier), which is why the count belongs here and not in a reduced §6.16. Tested on the instances of the present Checks: split `I_n` gives `ℤ/n` onto with kernel `𝔾_m(k)`, `n(q − 1)` points, volume `n(q − 1)/q = P(1)·c_v`; nonsplit `I_3` over `𝔽_2` gives `Φ_A(k) = {0}` (the fixed points of `−1` on `ℤ/3`), `#N_k(k) = 3`, and `P_v(A, 1/2)·1 = 3/2 = 3/2`. The filed addition (4) (the filed text, §1, addition (4), board issue 45399) is then carried as a citation, and its row says so.

**Summary.** The repairs of round 1 are sound: the one finding and the corrections are repaired as described below, `Suggested.lean` elaborates with `sorry` as its only warning, none of its six theorems is padding, and every statement I instantiated holds. One finding blocks, of the same kind as the one just repaired: the section the package adds to NeronModelsAndSemistableAbelianVarieties as §6.16 states a surjectivity that RelativeJacobiansAndIntegralCurveModels §4.1 already states on main, with the same proof, and a description of rational components that §2.2 of the supplier already has. There are three small corrections and two format notes, none blocking.

## The findings of round 1

- **F01 (the kernels and the determinant of the Néron–Tate pairing had two owners): repaired.** Clause (d) of `additions/hrpo-neron-tate-pairing-by-neron-models.md` now ends "…in the normalization of §0.10, which weights v by [k(v):k]." and its route derives only the identification, "AbelianSchemesAndArithmeticModuli A2.3 gives (id×f)\*P=m\*L−p₁\*L−p₂\*L, so the pullback and tensor laws of §0.19 give ⟨x,f(y)⟩=log q·(ĥ_L(x+y)−ĥ_L(x)−ĥ_L(y))". Step (5) of §3.4 (README lines 737–748) reads "That pairing is nondegenerate modulo torsion, with `rank A(K) = rank D(K)` (DivisorClassesOnSurfacesOverFiniteFields §4.4 (c)), and its absolute determinant on bases modulo torsion is `Reg(A/K) ≠ 0` (§4.4 (d) there)". I read §4.4 at the head of that roadmap's open pull request: (b) defines the pairing as `log q` times the pairing of HeightsRationalPointsAndObstructions §0.21 for the polarized function field of §0.10, (c) and (d) are as cited. The needs line of §3.4, the Dependencies paragraph and both supplier contracts follow.
- **C01 (docstring reason for §2.2 (c)): repaired.** The module docstring now says "At each finite level the pins give the action … What the pins lack is the `ℓ`-adic carrier".
- **C02 (needs lines without section ids): partly repaired.** The ids now stand inside the parentheses ("AbelianVarietiesOverFiniteFields Layer 1 (its section §1.9, on …)"). The reason given for not writing `AbelianVarietiesOverFiniteFields §1.9` yet holds: those sections are not on main until the additions are applied. Carried below as C01, for the port.
- **C03 (ids shared with other additions): settled as not actionable; the reason holds** (a unit must carry the next free id of its layer on main). Listed once below as C02.
- **C04 (needs lines of the added §§5.8 and 5.9): repaired.** §5.8: "*Needs:* SchemeAndStackFoundations §§0.14, 3.8 and 4.1; Tau Ceti `TauCeti.TateModule`." §5.9: "*Needs:* 1.1, 1.10, 2.1, 2.2, 5.8; ArithmeticGaloisRepresentations §6.3 **Local Euler factors**; AbelianSchemesAndArithmeticModuli §A4.1."
- **C05 (rigidification step in §1.20 (e)): repaired.** The route now has "The restriction of 𝒫 to the zero section times M⁰ is a class on M⁰ whose generic fibre is the restriction of P to {0}×A^∨, trivial by the rigidification of P; so it is pulled back from X … it is trivial. Hence (0,s′)\*𝒫 is trivial".
- **N01, N02, N03: repaired** (`TauCeti.AlgebraicGeometry.AbelianScheme` named in the Conventions and on the needs line of §3.6; `TauCeti.TateModule` with its namespace in the two units; the sentence on geometric against arithmetic Frobenius in the added AbelianVarietiesOverFiniteFields §1.9).

## C01 — Six needs lines still give the sections of suppliers inside a parenthesis after a layer or a bare roadmap name.

Read mechanically, §1.6 waits for Layer 1 of AbelianVarietiesOverFiniteFields and §2.2 for NeronModelsAndHeights as a whole; the section-level edges stand only in the Dependencies paragraphs. The repair's reason for the present form is right while the added sections are not on main. Once the additions are applied (before the port starts), the lines of §§1.6, 2.2, 2.7, 2.8, 3.4 and 3.5 can read `AbelianVarietiesOverFiniteFields §1.9`, `SchemeAndStackFoundations §3.9`, `NeronModelsAndSemistableAbelianVarieties §§5.8 and 5.9`, `AbelianSchemesAndArithmeticModuli §A4.15`, `HeightsRationalPointsAndObstructions §1.20`, and the last paragraph of the Conventions can go.

## C02 — `SchemeAndStackFoundations §3.9` is also the id of additions in three open roadmap pull requests and three other packages on the board, and `NeronModelsAndSemistableAbelianVarieties §6.16` of one: the second to merge renumbers its addition and its citations.

None of the others is this package's statement (they are on Riemann–Roch along a divisor, negative twists, surjectivity of `Pic` along flat monomorphisms, and a localization description). With R01 applied the second collision disappears.

## C03 — The fourth Check of the added HeightsRationalPointsAndObstructions §1.20 now holds for every biadditive real pairing.

After the repair it reads that the constant points of `E₀` are torsion, "on which a biadditive real pairing vanishes" (`additions/hrpo-neron-tate-pairing-by-neron-models.md`, line 12): true, and no candidate for the pairing could fail it. One that tests clause (a): for constant points `x`, `y` of `E₀ ×_k K`, the models are `E₀ × X` and `E₀^∨ × X`, `𝒫` is the pull-back of the Poincaré class of `E₀ × E₀^∨`, and `s^*𝒫` is pulled back from `Spec k`, so `⟨x, y⟩ = 0` by the definition; an extension of `P` not rigidified along the zero section, twisted by `π^*O(v)`, would give `log q_v`.

## N01 — In the supplier contract of HeightsRationalPointsAndObstructions (README lines 1105–1109) the clause "on the route of DivisorClassesOnSurfacesOverFiniteFields §4.4" stands between `§1.11` and `§5.13b`, so a reader cannot tell which of §§1.6, 1.10 and 1.11 it governs (§1.6 is used by the route of §3.6, not by §4.4).

## N02 — The added SchemeAndStackFoundations §3.9 cites EGA IV₄, and that roadmap's References have EGA I and EGA IV₃ only; the unit file cannot carry the list entry, so the port adds it.

## Questions for the author

- The filed route of addition (3c) takes the étaleness of `[n]` from a section of AbelianDualityAndLifting; the unit for NeronModelsAndSemistableAbelianVarieties §5.8 proves it in its route from SchemeAndStackFoundations §§3.8 and 4.1, and the accepted design of AbelianDualityAndLifting plans the same fact as a section of GroupSchemesOverABase. That section is not written, so I could not compare the two; is the route of §5.8 meant to cite it once it exists?

## Verified sound

**Principles.** No route-specific shortcut (no semistability; every reduction type; `p = 2` in the Checks), no re-planned roadmap, no upward or cyclic supply, no algorithm, no sorry'd data, no `set_option`, no machine path, pull-request number or LaTeX delimiter in the README, the Lean file, the manifest or the seven units. The units carry no gap, no record line and no HTML comment. Their ids are still the next free ones on main as it is now: AbelianVarietiesOverFiniteFields Layer 1 ends at 1.8, SchemeAndStackFoundations Layer 3 at 3.8, NeronModelsAndSemistableAbelianVarieties Layer 5 at 5.7 and Layer 6 at 6.15, AbelianSchemesAndArithmeticModuli Layer A4 at A4.14, HeightsRationalPointsAndObstructions Layer 1 at 1.19.

**Elaboration.** `lake env lean` on `packages/NeronModelsAndHeightsPartII/Suggested.lean` from the content repository: exit 0; six warnings `declaration uses sorry` (lines 135, 147, 163, 187, 326, 342), nothing else. 24 declarations: 6 theorems, 18 definitions with real bodies; 368 lines; no `lemma`, no `example`.

**Padding probe, all six theorems.** On a copy, each `sorry` replaced by `first | rfl | infer_instance | (simp; done) | exact?`: all six fail. None restates a definition or mirrors a Check.

**Signatures.** `#check @name` for the 24 declarations in one copy, elaborated once (exit 0). Each theorem carries the binders of its prose statement: `[Finite k]`, `SmoothOfRelativeDimension d`, `GeometricallyConnected`, `IsSeparated`, `QuasiCompact` for the good group; `HenselianLocalRing`, `CharP O p`, `IsIntegrallyClosed`, a finite residue field and `0 < m` in `residueTests`; `SmoothOfRelativeDimension 1 π`, `IsProjective π`, `GeometricallyConnected π`, `[IsIntegral X]` for a base. No section variable is used.

**Headline theorems** (from the Summary). Frobenius polynomials: `existsUnique_isFittedToCounts`, `charpoly_rationalTateModule`, `isFittedToCounts_abelianVariety`. Local factors: not statable, named in the docstring with a reason I checked (Tau Ceti's `CategoryTheory.Sheaf.H.pullback` in `TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean` and `smallEtalePullback`, `smallEtalePullbackConstantSheafIso` in `TauCeti/AlgebraicGeometry/Sites/Etale/Pullback.lean` exist; Mathlib's `AlgebraicGeometry.Scheme.EllAdicCohomology` in `Mathlib/AlgebraicGeometry/Sites/ElladicCohomology.lean` has an `AddCommGroup` instance only). Residue tests: `residueTests`. Heights and Mordell–Weil: `mordellWeilPackage`, `properHeights`; finite generation is HeightsRationalPointsAndObstructions §5.13b, which I read (every field finitely generated over its prime field, any characteristic) and which that roadmap states in its own Lean file. All backticked names the README gives as this roadmap's own are declared.

**Library at the pins, opened this round.** `TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`: `toOver`, `grpObj`, `isProper`, `smooth`, `geometricallyConnected`, as the Conventions say); `TauCeti.GroupScheme.surjective_langMap` (`TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.lean`: locally of finite presentation and geometrically connected, commutative); the three declarations of the docstring above. Searches of the pinned Mathlib and Tau Ceti by object (polynomials fitted to counts, regulators, heights by degrees, residue tests, local polynomials) found only elliptic-curve declarations, none of them one of the six theorems. For the other library names I rely on the first round's list, which gives the file of each.

**Sources: the sample (all ten sections) and what I read.**

- OAI26lib, at the commit of the manifest, thirteen files: `FrobeniusPolynomials/Spec.lean` (`arithPoly`, `Result` with six fields, `Available`), `Defs.lean` (`ByCounts` with the count asked for every `d` equal to all relative dimensions, `poly` by choice, `tr := -(poly G).nextCoeff`), `NeronModels/LocalPoly.lean` (`inertia` and `geomFrob` tested on roots of unity, `bar`, `semi`, `H`, `act`, `invSpace`, `IsLocalPoly` with `T/q`), `NeronModels/LocalFactors.lean` (the five facts and the class), `StatementComparison/LocalSetup.lean` (`residueAction`, four fields), `Heights/NeronTateHeight.lean`, `Witness.lean`, `Reg.lean`, `MWSpec.lean` (four fields), `Weak.lean` (`∃ n, 2 ≤ n ∧ Finite …`, "over the punctured line"), `ProperSpec.lean` (model, extend, bound), `WeilRestriction/Spec.lean` (the class on Weil restrictions) and `Assembly/BirchSwinnertonDyer.lean`: `FFPoly.Available.functionBSD` takes seven class terms, `WeakMW.functionBSD` three, `MWPackage.functionBSD` six (dual, Néron, identity models, Weil restrictions, weak Mordell–Weil, base tools), `LocalFactors.functionBSD` three, `ProperHeights.functionBSD` three, `LocalSetup.functionBSD` none. Every statement and status the README attributes to the library agrees.
- OAI26TCD: §1.2 on printed p. 2 (lines 52–77); Definition 13.3 on p. 63 with its citation of Conrad's Theorem 7.1 (lines 3145–3152); Lemma 13.7 on p. 65 (line 3226) and its proof through p. 67; Lemma 13.12 and its proof on p. 70 (lines 3476–3500).
- EGA4-4: Proposition 21.4.9 at the foot of p. 358 (line 14692: faithfully flat, quasi-compact or open, locally Noetherian), Corollaire 21.4.11 on p. 360 (line 14771: `Y` normal, integral fibres in codimension one), Corollaire 21.4.13 on p. 361 (line 14791).
- MilneADT: III, Proposition 9.2 on p. 295 (line 10583); Appendix C, Proposition C.12 on p. 323 (line 11568).
- Conrad06: Theorem 7.1 and Corollary 7.2 on p. 23 (lines 1079, 1090); Remark 9.9 and Theorem 9.10 on p. 34 (lines 1631, 1644).

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | open head | yes | transport `a ↦ a ∘ Spec σ` |
| 1.6 | AbelianVarietiesOverFiniteFields Layer 1 (§1.9) | this package's addition | yes | (a)–(c) |
| 2.1 | SchemeAndStackFoundations §0.14 | main | yes | henselian pairs, integral algebras, étale lifting |
| 2.2 | NeronModelsAndHeights (§§2.2, 3.4) | accepted design on the board | yes | clause (4) with `φ(m_v)R = m_R`; local volume |
| 2.2 | AbelianDualityAndLifting (§2.4) | accepted design on the board | yes | isogenous, injective rows, `[n]` an isogeny |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | `Represents` |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | (b): `Ô_v` complete discrete valuation ring |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 | main | yes | identity component; component group |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 5 (§5.8) | addition | yes | (e4) |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 6 (§6.16) | addition | yes, and stated elsewhere | R01 |
| 2.2 | SchemeAndStackFoundations §§0.14, 2.1, 2.11 | main | yes | `Sheaf.H.pullback`; Kummer sequence |
| 2.2 | EtaleCohomologyFoundations §F.3a | main | yes | henselian traits and inertia |
| 2.7 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 | main | yes | |
| 2.7 | NeronModelsAndSemistableAbelianVarieties Layer 5 (§5.9) | addition | yes | |
| 2.7 | NeronModelsAndSemistableAbelianVarieties Layer 6 (§6.16) | addition | yes, and stated elsewhere | R01 |
| 2.7 | ArithmeticGaloisRepresentations §6.3 | main | yes | **Local Euler factors**: `H¹_ℓ(A) = V_ℓA^∨` |
| 2.8 | AbelianDualityAndLifting (§2.4) | accepted design | yes | |
| 2.8 | AbelianSchemesAndArithmeticModuli Layer A4 (§A4.15) | addition | yes | |
| 2.8 | ArithmeticGaloisRepresentations §6.3 | main | yes | |
| 2.8 | NeronModelsAndSemistableAbelianVarieties §5.6 | main | yes | integer coefficients independent of `ℓ`; Check `1 − T`, not `1 − qT` |
| 2.8 | EtaleCohomologyFoundations §F.3a | main | yes | |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | |
| 3.4 | NeronModelsAndHeights (§§2.2, 2.3) | accepted design | yes | identity models, quasi-projective when `N` is |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §2.1 | main | yes | |
| 3.4 | SchemeAndStackFoundations §3.4 | main | yes | `classGroup_picard_locallyFactorial` |
| 3.4 | SchemeAndStackFoundations Layer 3 (§3.9) | addition | yes | |
| 3.4 | HeightsRationalPointsAndObstructions §5.13b | main | yes | `finitelyGeneratedField_points_fg` |
| 3.4 | HeightsRationalPointsAndObstructions Layer 1 (§1.20) | addition | yes | (a), (b), (d) |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §4.4 | open head | yes | (b), (c), (d), read this round |
| 3.5 | NeronModelsAndHeights (§§2.2, 2.3) | accepted design | yes | |
| 3.5 | HeightsRationalPointsAndObstructions §0.34 | main | yes | `modelHeight_eq_admissibleHeight` |
| 3.5 | HeightsRationalPointsAndObstructions Layer 1 (§1.20) | addition | yes | (c) |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | |
| 3.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | main | yes | abelian schemes are Néron models |
| 3.6 | HeightsRationalPointsAndObstructions §5.13b | main | yes | |
| AbelianVarietiesOverFiniteFields §1.9 | NeronModelsAndSemistableAbelianVarieties §2.3 | main | yes | commutative case over a perfect field |
| AbelianVarietiesOverFiniteFields §1.9 | ReductiveGroupsPartII §RG2.3.7 | main | yes | Lang's theorem and lifting |
| AbelianVarietiesOverFiniteFields §1.9 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | main | yes | (S) over a perfect field |
| AbelianVarietiesOverFiniteFields §1.9 | AdelicAlgebraicGroups §2.4 | main | yes | `#T(𝔽_q) = |det(F* − 1 | X*(T) ⊗ ℚ)|` |
| AbelianVarietiesOverFiniteFields §1.9 | WeightsInEtaleCohomology §2.1 | main | yes | geometric Frobenius on `V_ℓ A` is `π_A⁻¹` |
| NeronModelsAndSemistableAbelianVarieties §5.8 | SchemeAndStackFoundations §§0.14, 3.8, 4.1 | main | yes | `Ω¹_{G/S} ≅ f^*e^*Ω¹`; formally étale |
| NeronModelsAndSemistableAbelianVarieties §5.9 | ArithmeticGaloisRepresentations §6.3 | main | yes | defines `P_v(A, T)`, as its own §5.6 says |
| NeronModelsAndSemistableAbelianVarieties §5.9 | AbelianSchemesAndArithmeticModuli §A4.1 | main | yes | `dualPairing`, `polarizedPairing` |
| NeronModelsAndSemistableAbelianVarieties §6.16 | ReductiveGroupsPartII §RG2.3.7 | main | yes | R01 |
| AbelianSchemesAndArithmeticModuli §A4.15 | EtaleCohomologyFoundations §F.0.4 | main | yes | universal homeomorphisms |
| HeightsRationalPointsAndObstructions §1.20 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3 | main | yes | Poincaré bundle doubly rigidified; `(id × φ_L)^*P` with the factor `π²^*e^*L` trivial for rigidified `L` |
| HeightsRationalPointsAndObstructions §1.20 | NeronModelsAndSemistableAbelianVarieties §§1.1, 1.9, 2.1, 2.2 | main | yes | |
| HeightsRationalPointsAndObstructions §1.20 | SchemeAndStackFoundations §3.4 | main | yes | |
| HeightsRationalPointsAndObstructions §1.20 | SchemeAndStackFoundations Layer 3 (§3.9) | addition | yes | |

The heads of the open pull requests of DivisorClassesOnSurfacesOverFiniteFieldsPartII and PartIII are those of the first round; I confirmed the headings and the cited clauses again. The sections of the supplier's own numbering that the units cite (§§0.10, 0.18–0.21, 0.34 of HeightsRationalPointsAndObstructions; A3.5, A4.1, A4.4 of AbelianSchemesAndArithmeticModuli) were read on main.

**Dependency check.**

```
depcheck: 179 roadmaps, 1081 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 27e7ed44b886 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

DivisorClassesOnSurfacesOverFiniteFields, the new supplier of §3.4, is earlier in the merge order and its text names neither NeronModelsAndHeights nor this roadmap, so the new edge closes no cycle.

**Adversarial table** (the sampled sections, the headline theorems, the repaired passages, and what R01 touches).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 (a) fitted polynomial, arithmetic polynomial | `𝔾_m` over `𝔽_3`; `E/𝔽_2` with `a = 1`; trivial group | `𝔾_m`: `P = X − 1/3`, `1 − 3⁻ⁿ = (3ⁿ − 1)/3ⁿ`, `|1/3|² = 1/9 ≤ 1/3`, reverse `1 − X/3`, arithmetic `(−1/3)⁻¹(1 − X/3) = X − 3`, value `−2 = −(q − 1)`. `E`: `P = X² − X/2 + 1/2`, `P(1) = 1 = 2/2`, `|α|² = 1/2`, so the bound holds with equality and a strict bound would exclude every abelian variety. Trivial: `P = 1`, empty product `1 = 1/1` | true | none |
| 1.1 (d) extension of the field | `q = 2`, `a = 1`, `k′ = 𝔽_4` | squares of the roots sum to `(a² − 2q)/q² = −3/4`, product `1/4`, `P_(E′)(1) = 1 + 3/4 + 1/4 = 2 = 8/4`, `#E(𝔽_4) = 5 − (1 − 4) = 8` | true | none |
| 1.6 / `existsUnique_isFittedToCounts`, `charpoly_rationalTateModule` | norm-one torus of `𝔽_(q²)/𝔽_q`; constant `ℤ/2`; `𝔾_m` and the direction of Frobenius | torus: `1 − (−1/q)ⁿ = (qⁿ − (−1)ⁿ)/qⁿ`, `P = X + 1/q`. `ℤ/2`: count `2` for all `n` against `∏(1 − αⁿ) → 1`, no fitted polynomial. `𝔾_m`: `σ(ζ) = ζ^(1/q)` gives `q⁻¹` on `ℚ_ℓ(1)`, charpoly `X − 1/q = P`; the arithmetic convention gives the root `q`, `q² > 1/q` | true; connectedness needed | none |
| `isFittedToCounts_abelianVariety` | `d = 0`; `E/𝔽_2`; `E × E` | `P = 1`, degree `0`, `P(0) = 1 = 2⁰`; degree `2`, `P(0) = 1/2`; degree `4`, `P(0) = 1/4 = 2⁻²` | true | none |
| 2.1 / `residueTests` | `𝔽_2[[t]]`, `m = q = 2`, `ω ∈ 𝔽_4`; `ℤ_3` with `ζ_9`; `𝔽_p + t𝔽_(p²)[[t]]`; `m = 2`, `p` odd; `m = 0` | `1 ⊗ φ⁻¹` sends `ω` to `ω²`, `(ω²)² = ω⁴ = ω`; on `𝔽_4` the map `φ` is its own inverse, so `𝔽_4` cannot tell the two directions apart and the README rightly uses `𝔽_8`: `(a⁴)² = a⁸ = a` against `(a²)² = a⁴ = a² + a ≠ a`. `ℤ_3`: `[ℚ_3(ζ_9):ℚ_3] = 6`, totally ramified, inertia moves `ζ_9`. Non-normal ring: `ζ^p ≠ ζ` on `𝔽_(p²) ∖ 𝔽_p`. `(1 + 1)² = 4 ≠ 2`. `m = 0`: both sides of (b) fail (`1 − 0` is a unit; `1 ≠ ζ`), and the Lean asks `0 < m` | true; each hypothesis needed | none |
| 2.2 (b), (c) local polynomial | split `I_n`; nonsplit `I_2` and `I_3`; additive; `𝔾_m` | split: `1 − t/q`, `P(1) = (q − 1)/q`, volume `n(q − 1)/q`. Nonsplit: `P = 1 + t/q`, `P(1) = (q + 1)/q`; `I_3`: `c = 1`, `q + 1` points; `I_2`: both classes of `ℤ/2` fixed by `−1`, `c = 2`, `2(q + 1)` points, volume `2(q + 1)/q`. Additive: `P = 1`, volume `c_v`. `𝔾_m`: Frobenius is `q` on `ℚ_ℓ(−1)`, `P = 1 − t`, `P(1) = 0` | true; `P(1) > 0` for abelian varieties only, as stated | (e5) cites the owners (R01) |
| 2.2 (d) | good elliptic reduction | `σ` on `H_ℓ` is `q·α⁻¹ = ᾱ` and `α`; `(1 − αt/q)(1 − ᾱt/q) = 1 − (a/q)t + t²/q` | true | none |
| 2.7 | split `I_2` over `ℚ_3`; nonsplit `I_3`, `q = 2`; good | reverse of `X − 1/q` at `qT` is `1 − T`; `(2/3)·2 = 4/3 = 4/3`. `P_v = 1 + T`, `P_v(1/2) = 3/2 = #N⁰_k(k)/2`, times `#Φ_A(k) = 1` is `3/2 = 3/2`. Reverse of `X² − (a/q)X + 1/q` at `qT` is `1 − aT + qT²` | true | (b) cites the owners (R01) |
| 2.8 | split, nonsplit, additive, good | `1 − t/q = P_v(t/q)` with `P_v = 1 − T`; `1 + t/q`; `1`; `1 − a(t/q) + q(t/q)²` | true | none |
| 3.3 / `absDeg`, `IsRegulator` | `ℙ¹` over `𝔽_9`, `O(−1)`; `h(a, c) = ac/2` on `ℤ × ℤ`; `M = ℤ²`, `M′ = ℤ`; `A = D = 0` with `O(1)` | `Nat.log 3 9 = 2`, absolute degree `−2`. `r = 1/2` for the bases `±1`. No common length `n`, no regulator. `O(1)` excluded by the zero section, the trivial class gives `0` | true | none |
| 3.4 (b) step (5) / `mordellWeilPackage` | rank `0`; rank `1`, `q = 9`, `ĥ_L(x) = 1`, `y = φ_L(x)`; `P ↦ −P` | `Reg = 1`, `r = 1/(log p)⁰ = 1`. `⟨x, φ_L x⟩ = log 9·(4 − 2) = 2 log 9`, `h = 2 log 9/log 3 = 4 ∈ ℚ`, and `Reg/(log p)¹ = 4` when `y` generates. `|det|` unchanged | true | none |
| 3.5 / `properHeights` | `A = D = 0`; twist by `π^*O(v)`, `deg_k v = 3` over `𝔽_4`; a model with an extra closed point | `C = 0`; every section moves by `2·3 = 6`, the limit over `n²` does not; sections of a disjoint union over connected `X` lie in one piece | true | none |
| 3.6 | `E₀ × 𝕋_p`; `E₀ × E₀ → E₀`, `n = 0` | `A(𝕋_p) = E₀(𝔽_p)`, finite; the diagonal has infinite order, so `n ≥ 1` is needed | true | none |
| HeightsRationalPointsAndObstructions §1.20 (d), repaired | `A = 0`; `k = 𝔽_4`, `ĥ_L(x) = 1`; a place of degree `3` | `0 = 0`; `b_L(x, x) = ĥ_L(2x) − 2ĥ_L(x) = 4 − 2 = 2`, `⟨x, φ_L x⟩ = 2 log 4`, and `(id, φ_L)^*P = [2]^*L − 2L = 2L` agrees; `log q_v = 3 log 4` against the weight `3` of §0.10 | true | none |
| HeightsRationalPointsAndObstructions §1.20 (e), repaired | `n = 1`; `y = 0`; without the step | `(id, s′)^*𝒫 = 𝒫_y`; `(id, 0)^*𝒫` rigidified with trivial generic fibre, so trivial; without triviality of `(0, s′)^*𝒫` the class is `n𝒫_y + π^*E` and the formula is off by `λ(E)/n` | true | none |
| NeronModelsAndSemistableAbelianVarieties §5.9, repaired | split, nonsplit, additive, good | `det(1 − qT·q⁻¹) = 1 − T`; `1 + T`; `1`; `(1 − qα⁻¹T)(1 − qᾱ⁻¹T) = 1 − aT + qT²` | true | none |
| NeronModelsAndSemistableAbelianVarieties §6.16 | split `I_n`; nonsplit `I_3` and `I_2`; a residue field that is not finite | `n(q − 1)`; `q + 1`; `2(q + 1)`; over `ℝ` a nontrivial torsor of a norm-one torus has no point, so the map need not be onto, as RelativeJacobiansAndIntegralCurveModels §4.1 says | true, and stated there | R01 |
| AbelianVarietiesOverFiniteFields §1.9, sentence added | `E`, `P_E = T² − aT + q` | `q⁻¹·X²·P_E(1/X) = X² − (a/q)X + 1/q`, monic; the reverse alone has leading coefficient `q` | true | none |

**Downstream use.** The two statements the roadmap is for, from the filed text's first paragraph:

- Downstream use: the local factors theorem §2.2 (c), 9 clauses: base, place, `loc_v`, `q_v` → DivisorClassesOnSurfacesOverFiniteFieldsPartIII Conventions and §1.1; abelian variety → Tau Ceti `AbelianVariety`; local polynomial → §2.2 (a), (b); Néron model and `c_v(N)` → NeronModelsAndHeights §2.2 (a); local volume → NeronModelsAndHeights §3.4 (c); good group with a cartesian square → Conventions; `P_G` → §1.1; reverse → Mathlib `Polynomial.reverse`; uniqueness → the quantifier of §2.2 (b) over all `ℓ ≠ p` and all `t`. In Lean: not statable, for the reason the docstring gives.
- Downstream use: the Mordell–Weil package §3.4 (b), 6 clauses: base → as above; dual triple → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b), restated as `Represents`; height → §3.3 (b); witness → §3.3 (c); regulator → §3.3 (d); finite generation → HeightsRationalPointsAndObstructions §5.13b. In Lean: `mordellWeilPackage`; it needs `[IsIntegral X]`, which a base satisfies, as the docstring says.

**Duplication and overlaps.** No other open pull request changes this roadmap, none drops an id it cites, and there is no second copy. Searches of all roadmaps, on main and open, for the statements of the seven units (the EGA corollary, torsion of smooth groups over henselian rings, the Tate module of the identity fibre, the equivariant comparison of `H¹`, fitted polynomials) found no earlier statement of six of them: NeronModelsAndSemistableAbelianVarieties §3.5 has the inertia invariants for semistable `A` only, §5.0a abelian schemes only, and §6.4b the component sequence at the places of a number field. The seventh is R01. The four citations reported as found nowhere resolve: NeronModelsAndHeights §2.2 and AbelianDualityAndLifting §1.1 are sections of accepted designs on the board, earlier in the merge order; AbelianSchemesAndArithmeticModuli §A4.15 and HeightsRationalPointsAndObstructions §1.20 are this package's additions. The five duality predicates of `Suggested.lean` stand under this roadmap's namespace, so no fully qualified name is declared twice.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, NeronModelsAndSemistableAbelianVarieties, HeightsRationalPointsAndObstructions, RelativeJacobiansAndIntegralCurveModels; bases, places and completions: DivisorClassesOnSurfacesOverFiniteFieldsPartIII; the duality predicate: DivisorClassesOnSurfacesOverFiniteFieldsPartII; `P_v(0) = 1`, `c_v ≥ 1`, the real regulator and the nondegeneracy of the Néron–Tate pairing: DivisorClassesOnSurfacesOverFiniteFields §§4.3–4.5 (now cited); finite generation: HeightsRationalPointsAndObstructions §5.13b; surjectivity onto the rational components over a finite residue field: RelativeJacobiansAndIntegralCurveModels §4.1 (also stated by the added §6.16: R01); this roadmap: fitted polynomials, local polynomials in `t = qT`, the residue tests, heights by all good models, witnesses and rational regulators.

**Completeness.** Every section has a needs line, a status and a locator or a route from cited sections; each layer ends with Examples and Dependencies; the Checks I evaluated are true and separate something (the rows above), with the one exception of C03. The organisation is the roadmap's own: §§2.2 and 2.7 need §§1.1 and 1.6, Layer 3 needs neither earlier layer, and the library's assembly file runs in another order. `metadata.toml` has `topic = "math.NT"` and `core = true`. The five cited works are in the manifest, and the manifest's Conrad locator now matches the README's.

Filed text: 28 sections compared (the scope and notation paragraphs, §1 (a)–(d), additions (1), (2), (3), (3b), (3c), (4), (5), §2 (a)–(g) with its comparison and its paragraph on the manuscript, §3, §4 (a)–(b), §5, the closing paragraph and the end goal; board issue 45399); departures: none. The second half of clause (d) of addition (5) and the last step of the route of §4 (b) are carried as citations of DivisorClassesOnSurfacesOverFiniteFields §4.4, as the first round's finding asked; statements and statuses are otherwise as filed. With R01 applied, addition (4) is carried as a citation too.

## Not verifiable

- The further files of OAI26lib that the README names for proof routes (`API.lean`, `Extension.lean`, `Tate.lean`, the files under `NeronModels/LocalFactors/`, the support files under `Heights/`): I read the thirteen files that carry the definitions, the classes and the closed terms, not the proofs, and not the file that defines the library's ring of the torus (the class's docstring calls it the punctured line). Nothing was built from that library.
- NeronModelsAndHeights and AbelianDualityAndLifting exist as accepted designs only; their sections were read there and may be renumbered when their packages are written.

Automatic checks set aside as false positives: the four citations listed as found nowhere, for the reasons under "Duplication and overlaps"; the ids listed as defined only by an open revision are other roadmaps' additions under the same numbers (C02).

Source independence: 31 passages compared with 5 sources (26 at cited locators, 13 of them files of OAI26lib, and 5 further passages: the Conventions on Frobenius and on logarithms, the paragraphs on the manuscript in §§2.8 and 3.3, and the docstring of `IsHeight`), none shared beyond what a definition forces (the longest common run is the six words naming the free quotients of the two groups of points); largest share OAI26lib, 17 of 29 locators; contents compared with the folders and the assembly file of OAI26lib and with §13 of OAI26TCD: independent (the assembly file runs Frobenius polynomials, weak Mordell–Weil, the Mordell–Weil package, local factors, proper heights, local setup; the manuscript treats heights before the `L`-function; the order here is forced only where §2.2 needs §§1.1 and 1.6).

Research link: The local factors, heights and regulators are the terms of the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields, as in OpenAI (2026), §1.2 and Lemmas 13.7 and 13.12; finite generation and the pairing are Lang–Néron theory as in Conrad (2006), §§7 and 9, and Milne (2006), III §9. Rests on the README's Summary and the texts read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for OAI26lib and OAI26TCD, unrefereed, which carry the classes and notions stated here. Field: arithmetic geometry. Supporting refereed texts read: EGA IV₄ (Publ. Math. IHÉS 32, 1967), Conrad (Enseign. Math. 52, 2006). No author matches the pull request's. Lowest rung: Tau Ceti's Tate modules, line classes, abelian varieties.

## Source issues

- none

## For the human reviewers

- **Licence.** `IsRegulator`, `IsHeight`, `IsHeightWitness` and `absDeg` in `packages/NeronModelsAndHeightsPartII/Suggested.lean` follow, in name and in the shape of the statement, `Heights/Reg.lean`, `NeronTateHeight.lean` and `Witness.lean` of github.com/openai/math (Apache-2.0 per the manifest), restated on Mathlib and Tau Ceti carriers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e2088470f93f942d5f07e39f63f7ed100a5e89de", "job": "REV-PKG-NeronModelsAndHeightsPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
