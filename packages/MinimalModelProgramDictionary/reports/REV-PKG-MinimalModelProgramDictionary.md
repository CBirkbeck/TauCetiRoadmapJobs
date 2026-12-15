<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35186#issuecomment-7737097197 -->
Review (claude) of 3b92220

Verdict: accepted

**Source independence:** 28 passages compared with 13 sources, none shared beyond what the mathematics forces (lists of defining conditions); largest share KOL23, 37 of 187 source mentions; contents compared with KOL23: independent (its citations fall in 0.5, 0.6, 1.5, 3.4, 6.1, 8.1 and Layer 9, and Layer 9 takes its chapter 11 before its chapters 1–4 and 6).

**Research link:** the vocabulary in which BMP23 (2020), HW23 (2020) and LM22 (2022) state the relative minimal model program, HK00 and OHT22 Mori dream spaces, DW16 and BW25 contraction algebras of flops, KS25 degenerations of Fano threefolds, HP10 T-singularities, and KOL23 and AAB25 moduli of stable pairs; from the README's Summary and the texts read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis, no upward or cyclic supply and no copied passage, and `Suggested.lean` elaborates with `sorry` as its only warning. Every Check and worked example I recomputed (the table below) agrees with the definitions, every cited supplier section and library declaration exists where it is cited, and the sampled source locators match the texts with two exceptions. There are five small corrections (two locator attributions, one missing library citation, one unremarked dropped hypothesis, one unused supplier item) and three format notes, none blocking.

There are no findings.

## C01 — In 1.5 the log canonical ring is attributed to BCHM §3.6, which does not contain it

A reader who opens BCHM at §3.6 to find the log canonical ring or its Veronese subrings finds the section on types of model (Definitions 3.6.1 to 3.6.6, pp. 32–35) and no graded ring: I read that section through (BCHM lines 1275–1420) and it has no section ring. BCHM writes the log canonical ring `R(X, K_X + Δ) = ⊕_m H⁰(X, O_X(⌊m(K_X + Δ)⌋))` in the statement of Theorem F, p. 13 (BCHM line 520). The References entry for BCHM does not list §3.6 either.

In the last sentence of the first paragraph of 1.5 (line 660), replace "BCHM, §3.6" by "BCHM, Theorem F, p. 13", and add that locator to the BCHM entry of the References and of the manifest.

## C02 — In 7.1 the definition of a Fano variety is attributed to a passage of KS25 that does not define it

The first sentence of 7.1 (line 1488) gives the general definition (normal, projective, `K_X` ℚ-Cartier, `−K_X` ample) with the locator "KS25, §1.1, p. 1". That passage (KS25 lines 27–36) introduces smooth or nodal Fano threefolds of Picard number one and index 1 or 2, and defines del Pezzo and prime Fano threefolds by their Picard groups; it does not define a Fano variety or the Fano index, and the word "ample" does not occur in §1.1 at all (its first use is at KS25 line 597, in §2). A reader checking the locator finds usage, not the definition.

Say that the definition is the standard one and that KS25 §1.1, p. 1, is cited for the index and for the classes of 7.2, for example: "…with `K_X` ℚ-Cartier and `−K_X` ample; KS25 (§1.1, p. 1) uses the notion for threefolds of Picard number one and index 1 or 2."

## C03 — The global-generation step of 1.3 (ii) is covered by a pinned Tau Ceti theorem that the text does not cite

In 1.3 (ii) (lines 572–577) the statement is made for every base `S` with an ample invertible sheaf `A`, with "S quasi-projective over a Noetherian affine scheme" among the examples, and the route needs `π_*O_X(mD) ⊗ A^n` to be globally generated for large `n`. The only citation given is AlgebraicModuliForArithmeticGeometry §1.2, and only "for S proper over a Noetherian affine scheme"; that section's `serreGeneration` indeed assumes properness. An implementer working over a quasi-projective base is left without a provider.

The pinned Tau Ceti has the general statement: `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_exists_generatingSections_tensor_tensorPow_of_isAmple` (`TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Ample.lean`), for an ample line bundle on any scheme and every quasi-coherent module of finite type. Cite it in (ii), in the `*Needs:*` line of 1.3 and under "From Tau Ceti"; the parenthesis on the proper case can then go or stay.

## C04 — 2.2 drops BCHM's log canonical hypothesis without saying so

BCHM Definition 3.10.4 (p. 47) defines a divisorial contraction for a log canonical pair; 2.2 states it for any pair projective over `S`. For the Mori fibre space of 2.5, taken from the neighbouring Definition 3.10.6, the README says "where the pair is log canonical" and explains why the condition is not imposed; 2.2 says nothing, so a reader comparing with the source cannot tell whether the omission is intended. It is the same choice (4.1 runs the program on any ℚ-factorial input).

Add the same clause to the locator of 2.2 (line 739): "(BCHM, Definition 3.10.4, p. 47, where the pair is log canonical; BMP23, Definition 2.24)".

## C05 — The `*Needs:*` line of 5.1 lists AnalyticToricGeometryPartII §0.6, which nothing in 5.1 uses

The `*Needs:*` line of 5.1 (line 1207) and the supplier contracts (line 2337) list AnalyticToricGeometryPartII §0.6 "for toric class groups", but the word "toric" occurs nowhere else in the README: neither the construction, nor (i)–(iii), nor the three Checks invoke a toric class group (the Checks on ℙ¹ and ℙ¹ × ℙ¹ state their class groups directly). An implementer would wait on a supplier for nothing.

Either say which Check uses it ("for the Checks only: the class groups ℤ and ℤ² of ℙ¹ and ℙ¹ × ℙ¹ are those of AnalyticToricGeometryPartII §0.6") or drop the item from both places.

## N01 — The Checks of 0.5 leave the field unspecified although the definition needs an algebraically closed residue field

"The vertex of Q = V(xy − z²) is Du Val in every characteristic" (line 421) and the cubic-cone Check use Q as introduced in 0.1 "over any field"; 0.5 defines Du Val points only at closed points with algebraically closed residue field. Add "over an algebraically closed field".

## N02 — "Five neighbours" in the Summary

The paragraph that begins "The roadmap rests on five neighbours" (line 43) then names AlgebraicModuliForArithmeticGeometryPartII, SchemeAndStackFoundations, DeformationAndDerivedPatchingAlgebra and its Part II, LogCalabiYauPairs, MultiplierIdealsOfPairsAndPointSeparation and Tau Ceti. Drop the count or make it agree.

## N03 — The route of 0.3 (iii) uses finite normalization, which its `*Needs:*` line does not list

0.3 (iii) (line 304) takes the normalization of the closure of the graph, "finite because the schemes are excellent"; that is SchemeAndStackFoundations §0.20–§0.21, which the `*Needs:*` line of 0.3 does not name (9.1 does name them for the same fact).

## Verified sound

**Elaboration.** `lake env lean` on `packages/MinimalModelProgramDictionary/Suggested.lean` at the pins: two warnings, both "declaration uses `sorry`" (the two theorems), no error. No `set_option`, no sorry'd data (the four definitions have real bodies), one module docstring, `namespace TauCetiRoadmap.MinimalModelProgramDictionary`, a docstring on every declaration, `theorem` only.

**Signatures.** I ran `#check @name` on the six declarations in a copy of the file and compared each with the README: `IsQFactorial` takes `[IsIntegral X] [IsNoetherian X]` (README 0.1: "for any integral Noetherian scheme"); `IsSmall` takes any morphism (README 1.1: "for any morphism of schemes"); `not_isQFactorial_node` carries `[IsDomain (nodeRing k)]`, which README 2.4 (v) states and justifies. Nothing changed. In the same file `example (X : Scheme) (x y : X) : x ≤ y ↔ y ⤳ x := Iff.rfl` elaborates, so `Order.coheight y` is the supremum of lengths of chains of generizations of `y`, that is `dim O_(Y,y)`, as README 1.1 says.

**Padding probe, both theorems.** `smooth_and_isSmall_blowup_plane`: `simp [IsSmall]` leaves the whole goal, `constructor <;> infer_instance` fails on both parts, `exact?` fails on the smallness part. `not_isQFactorial_node`: `simp [IsQFactorial]` leaves the existential, `decide` fails, `exact?` finds only the theorem itself. Neither is padding; neither restates a definition or mirrors a Check.

**Headline theorems.** The Summary has four. Log pullbacks: not statable (no dualizing complex, upper shriek or canonical sheaf at the pins), named in the docstring. The Atiyah flop: the smoothness and smallness of both blow-ups and the failure of ℚ-factoriality are stated; crepancy, the degree `F·ℓ = −1` and the flop relation are named in the docstring with the missing carrier. A run with scaling: not statable, named. Cox sheaves: not statable, named. No stand-in is used.

**Backticked names of this roadmap** (6): `IsQFactorial`, `IsSmall`, `nodeRing`, `planeIdealSheaf`, `smooth_and_isSmall_blowup_plane`, `not_isQFactorial_node`: all declared in `Suggested.lean`.

**Library names at the pins** (49 checked). By elaborating `#check` at the pins (40): Mathlib `AlgebraicGeometry.Scheme.ord` (`Mathlib/AlgebraicGeometry/OrderOfVanishing/Basic.lean`), `AlgebraicGeometry.Scheme.functionField`, `AlgebraicGeometry.IsIntegral`, `AlgebraicGeometry.IsProper`, `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.Scheme.IdealSheafData.ofIdealTop`, `Order.coheight`, `QuadraticMap`, `PointedCone`, `GradedAlgebra`, `IsAdicComplete`, `TwoSidedIdeal`, `rootsOfUnity`, `IsDiscreteValuationRing`, `MvPowerSeries`; Tau Ceti `SchemeWeilDivisor`, `CodimensionOnePoint`, `SchemeWeilDivisor.sheaf`, `.sheafMul`, `.nonempty_iso_sheaf_of_linearlyEquivalent`, `.sectionsMul`, `.sectionsMulLift`, `.tensorPresheafHom`, `Scheme.CartierDivisor`, `.toWeilDivisorHom`, `.toWeilDivisorHom_injective` (needs `IsNormalScheme`, as the README says), `.toWeilDivisorHom_surjective` (needs factorial stalks, as the README says), `.toLineBundleClass_surjective`, `AlgebraicGeometry.Scheme.Hom.isoLocus`, `.mem_isoLocus_of_coheight_eq_one`, `.two_le_coheight_of_mem_centre` (reduced source, normal integral locally Noetherian target, as the README says), `IsContraction`, `IsNormalScheme`, `IsModification`, `IsRelativeEffectiveCartier` and `.comap`, `CategoryTheory.CommMon.relativeProj`, `IdealSheafData.blowup`, `.blowupToBase`, `LineBundleClass.IsAmple`. By the same check of existence in the file the README names (`MvPolynomial`, `IsLocalRing`, `Module.End`). By reading the source file and its namespace, because the object file is not built (6): `TauCeti.AlgebraicGeometry.IsProjective` (`Morphisms/Projective.lean`: a closed immersion into the projective bundle of a finite-type quasi-coherent module, as the Conventions say), `AlgebraicGeometry.Scheme.IsSNCSupport`, `AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings`, `Module.Grassmannian.scheme` and `.pluckerHom`, `TauCeti.AlgebraicGeometry.canonicalDivisorOfSeparating`. `SchemeWeilDivisor.sheaf` requires discrete valuation rings at codimension-one points, which the contract states.

**Dependency check.** Output: `depcheck: 31 roadmaps, 127 edges, 0 problem(s)`. No UPWARD or CYCLE line. Thirteen cited roadmaps are on main (MultiplierIdealsOfPairsAndPointSeparation under `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/`, HamiltonianReduction under `TauCetiRoadmap/SymplecticGeometry/`); AlgebraicFoliations is an open pull request that adds a new roadmap and stands directly before this one in the merge order. The planned roadmaps named under Downstream consumers are described as planned and outside this roadmap, not as owners. No `gap:` token and no "must provide" line; `additions.json` is empty and no supplier is changed.

**Supplier citations** (every section is new, so every citation is listed; "yes" means I read the cited section and it states the item).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | SchemeAndStackFoundations §0.21, §2.21 | yes | yes | excellence; dualizing complexes |
| Conventions | AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv), (v), §3.1 | yes | yes | relative ampleness; ℝ-Cartier ampleness; `IsContraction` |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.7 | yes | yes | ℚ/ℝ-Cartier, injectivity, quadric-cone Check |
| 0.1 | SchemeAndStackFoundations §0.6, §3.4, §4.11 | yes | yes | Hartogs; `Cl = ℤ/2` of the quadric cone is a Check of §3.4; modifications |
| 0.2 | SchemeAndStackFoundations §0.6, §2.5, §2.7, §2.19, §2.20, §2.21 | yes | yes | §2.21 has the unique normalising shift and `ω_p[−dim A/p]` normalised over `A_p`; §2.7 vanishing below depth |
| 0.2 | DeformationAndDerivedPatchingAlgebra §3.9 | yes | yes | `K_A = H^(−d)(ω)` |
| 0.2 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes | yes | normalised local duality; dimension function dropping by one |
| 0.3 | SchemeAndStackFoundations §2.19, §2.21, §4.11 | yes | yes | |
| 0.3 | LogCalabiYauPairs §2.2; MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes | yes | Checks only; §2.2 has the pushforward condition |
| 0.4 | SchemeAndStackFoundations §4.17 | yes | yes | names both Tau Ceti declarations |
| 0.4 | LogCalabiYauPairs §2.3; MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes | yes | the local estimate is stated there for regular local rings of varieties |
| 0.5 | McKaySkewGroup §7.3; AlgebraicModuliForArithmeticGeometryPartII §4.5 | yes | yes | §7.3 has the Checks for C₂ and C₃; §4.5 needs a regular surface proper over a field, which the Check arranges |
| 1.1 | SchemeAndStackFoundations §4.11 | yes | yes | |
| 1.3 | AlgebraicModuliForArithmeticGeometryPartII §1.1, §1.5, §1.6, §1.7, §3.3 | yes | yes | |
| 1.3 | AlgebraicModuliForArithmeticGeometry §1.2 | yes | yes, for proper S | `serreGeneration`; the general case is C03 |
| 1.4 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.4, §1.5, §3.1, §3.2 | yes | yes | §3.2 rigidity over a Noetherian base |
| 1.5 | AlgebraicModuliForArithmeticGeometryPartII §3.3 | yes | yes | section ring |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7 | yes | yes | |
| 2.1 | AlgebraicFoliations §7.5 | yes (open head) | yes | defines the canonical divisor of a foliation |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7, §3.1 | yes | yes | |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.7, §1.5, §3.1 | yes | yes | |
| 2.4 | SchemeAndStackFoundations §0.3; AlgebraicVectorBundles §4.1 | yes | yes | relative O(1); total spaces |
| 2.5 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7, §3.1 | yes | yes | |
| 3.1 | AlgebraicModuliForArithmeticGeometryPartII §1.5, §3.3 | yes | yes | |
| 3.2 | AlgebraicModuliForArithmeticGeometryPartII §1.5 | yes | yes | |
| 3.4 | SchemeAndStackFoundations §0.3; AlgebraicModuliForArithmeticGeometryPartII §1.7, §3.3; CanonicalModelsAndGonality §3.3 | yes | yes | Veronese; the last for a Check |
| 4.2 | AlgebraicModuliForArithmeticGeometryPartII §1.4, §1.5 | yes | yes | |
| 5.1 | SchemeAndStackFoundations §3.4 | yes | yes | class groups |
| 5.1 | AnalyticToricGeometryPartII §0.6 | yes | states toric class groups | not used in 5.1: C05 |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1, §3.3; SchemeAndStackFoundations §4.7, §4.8, §4.10 | yes | yes | §4.10 has full faithfulness on morphisms |
| 5.3 | SchemeAndStackFoundations §0.6; AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | |
| 6.2 | AlgebraicVectorBundles §4.1, §4.2; HamiltonianReduction §R1.3, §R3.0a | yes | yes | regular reduction at a regular value with free proper action |
| 6.3 | McKaySkewGroup §7.3 | yes | yes | Check for C₃ |
| 7.1 | AlgebraicModuliForArithmeticGeometryPartII §1.7 (i), (v); SchemeAndStackFoundations §5.3 | yes | yes | Nakai–Moishezon over any field |
| 7.2 | SchemeAndStackFoundations §1.18, §3.4; AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | §1.18 has pseudofunctors to groupoids |
| 7.3 | SchemeAndStackFoundations §0.6, §2.6, §§5.1–5.3 | yes | yes | §5.1 has the divisor class comparison |
| 7.4 | SchemeAndStackFoundations §2.6; AlgebraicModuliForArithmeticGeometry §1.3 | yes | yes | Plücker, Check only |
| 8.1 | SchemeAndStackFoundations §0.6, §0.17, §2.6, §2.19, §2.20 | yes | yes | §2.20: invertible exactly on the Gorenstein locus, base change |
| 9.1 | SchemeAndStackFoundations §0.17, §0.20, §0.21, §2.19, §2.21; DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes | yes | |
| 9.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7; SchemeAndStackFoundations §4.15 | yes | yes | §1.7 (iii): ample sheaf on proper gives projective |
| 9.3 | SchemeAndStackFoundations §0.17, §0.21, §2.6, §2.19, §2.20, §2.21, §4.15; AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | §0.21 lists Dedekind domains of characteristic zero |
| 9.4 | SchemeAndStackFoundations §1.18, §4.15, §5.3; AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | |
| Scope | JetSchemesAndArcSpaces §7.4 | yes | yes | discrepancies with ideal coefficients, characteristic zero |

**Adversarial table** (sampled targets, headlines, and the targets the corrections touch).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 (iv) route | `d ≥ 2`, `d = 1` | `C = τ_(≥−d+1)ω`: `Ext^n(C, ω) = 0` for `n ≥ d` since `n + j ≥ 1`; triangle gives `Ext^k(K_A, ω) = 0` for `k ≥ −1` (`d ≥ 2`), `k ≥ 0` (`d = 1`); dual to `H⁰_m`, `H¹_m` | depth `≥ min(2, d)` | none |
| 0.2 last Check | DVR with `ω• = R[3]` | `δ(x) = 2`, `δ(η) = 3`; `H^(−3) = R`, `H^(−dim X) = H^(−1) = 0` | fixed degree fails, `−δ(η)` works | none |
| 0.3 headline (uniqueness) | blow-up of 𝔸² at 0; ℙ¹ with `f = id` | `Δ_Y = f^*K − K_Y = −E`, `a = 1`; `f_*Δ_Y = Δ`; on ℙ¹ both `B = 0` and `[0] − [∞]` are `∼ 0`, only `B = 0` has `f_*B = Δ` | unique with the pushforward clause, not without | none |
| 0.3 Checks | two lines; vertex of the node; twisted `f^!ω ⊗ O(E)` | `a = 1 − 2 = −1`; `K = g^*K + 3E₄`, `Z̃ = g^*Z − 2E₄`, `a = 1`; twisted recipe gives `−2E`, `a = 2` | as stated | none |
| 0.4 (ii), (iv) | `(𝔸², L)`, point on `L`; `(𝔸², L₁ + L₂)`; three lines; `(𝔸¹, [0])` | `a = 0`; `a = −1` with `r = c = 2`; `a = −2`; no exceptional divisor, `⌊Δ⌋ ≠ 0` | estimate and equality case hold; terminal but not klt | none |
| 0.4 Check, cones | plane curve of degree `d = 2, 3, 4` | `a = 2 − d = 0, −1, −2` | canonical; lc not klt; not lc | none |
| 0.5 | A₁; cone over a cubic; smooth point | `a = 0`; `a = −1`; excluded by "singular" | Du Val; not; not | N01 |
| 0.6 and 6.1 | `xy`; `xy − zw`; `x² + y² + z² + t^m`; `y² − x³`; cubic cone | ranks 2 of 2, 4 of 4, 3 of 4, 1; multiplicity 3 | node; node; cA not node; neither; not cDV | none |
| 1.1 / `IsSmall` | small resolution; blow-up of a surface point | curve of codimension 2; `E` of codimension 1 over a point of codimension 2 | small; not small, and "measured on the target" would call it small | none |
| 1.3 cones | `Bl_p ℙ²`; node over `Z` | `Nef = ⟨H, H − E⟩`, `Eff = ⟨E, H − E⟩`, `Mov = Nef`; `F + F′ = div(x)`, `Nef = ℝ_(≥0)[−F]`, `Eff = Mov = N¹` | as stated | C03 on (ii) |
| 1.3 (iii) | `D = Σ s_jA_j + Σ t_kN_k` | `s₁A₁ + Σ t_kN_k = Σ_k (s₁/K)(A₁ + (K t_k/s₁)N_k)`, each term a convex combination of ample `A₁ + cN_k` | positive combination of ample Cartier divisors | none |
| 1.4 | `Bl_p ℙ²`; ℙ¹ × ℙ¹; genus `g ≥ 1` | `H^⊥ ∩ NE = ℝ_(≥0)[E]`, `K·E = −1`; `K·` ruling `= −2`; `K·C = 2g − 2 ≥ 0` | ray; two rays; no negative face | none |
| 1.5 | `R(ℙ¹, K)`; `R(ℙ¹, ½[0])`; genus `g` | degrees `−2m`; `H⁰(O(⌊m/2⌋))`, Veronese `k[x₀, x₁]`; `h⁰(K) = g` | as stated | C01 (locator) |
| 2.2 | `Bl_p ℙ² → ℙ²`; small resolution | `K·E = −1`, `ρ = 1`; exceptional locus a curve | divisorial; not | C04 |
| 2.4 Atiyah flop (headline) | charts of `Bl_(x,z)` | `z = xu`, `y = uw` and `x = zv`, `w = vy`, `u = 1/v`; `(x, z)O_X = (x) = O(−F)`, `F·ℓ = −1`; `div(x) = P + P′`, `F⁺ ∼ −F′`, `F⁺·ℓ⁺ = +1`; `mP` Cartier would give degree 0 | smooth, small, `F`-flop, not ℚ-factorial | none |
| 2.4 last Check | `C₁, C₂` of genus 2, `K_(C₂) ∼ 2w`, `K_(C₁) − 2p` not torsion | `K_(X₁) = π₁^*(K_(C₁) − 2p)`, degree `2 − 2 = 0`; `O(G) = π₂^*L⁻¹`, `D⁺·Z₂ = +1`; `K` of the cone over `(C₁, A)` ℚ-Cartier iff `nK ∼ 2np` | flop exists, target not a flopping contraction | none |
| 2.5 | ℙⁿ; ℙ¹ × ℙ¹ → ℙ¹; `(ℙ², L + ½C)` | `−K = (n+1)H`; degree 2 on fibres; `a(E₁) = −1/2`, `a(E₂) = 1 − (1 + ½ + ½) = −1`, `−(K + Δ) = H` | structures; lc, not dlt, still a structure | none |
| 3.1 | `(ℙ², 3 lines)` with `Y = Bl_p`; ℙ¹; genus `≥ 1` | `K_Y + Δ_Y = f^*(K + Δ) ≡ 0`, `E` extracted; `deg K = −2`; `deg K ≥ 0` | (b) yes, (a) no, (c) no; none; identity in all | none |
| 3.2 | crossing point of `V(xy)`; origin of `(𝔸², 0)` | `(1 − 2 + 1)E = 0`; `(K_Y + E)·E = −2` | crepant dlt modification; not one | none |
| 3.3 | quadric cone; node, small and vertex blow-ups | `Δ_Y = 0`; `Δ_Y = 0`; `Δ_Ỹ = −E` | yes; yes; no | none |
| 4.2 headline | `A = 4H − E`; `A = 2H − E` | `(K + tA)·E = t − 1`, `·(H − E) = 3t − 2`, so `λ₀ = 1`; `(K + A) = H`, zero only on `E`; `λ₁ = 3/4`; third datum `−3H + 4H = H` nef. Second: `t − 1`, `t − 2`, `K + A = −H` | unique run, ends at ℙ² → Spec k; not admissible | none |
| 5.1 headline | quadric cone over ℝ, `χ_± (2L) = ±x` | `u² = x`; `u′² = −x`, `v′² = −y`, `u′v′ = −z`; `w(1, 0)² = −1` has no real solution | not isomorphic; over closed `k` the character extends since `k^×` is divisible | C05 |
| 5.2 / 5.3 | ℙ¹ × ℙ¹; `Bl_p ℙ²`; node over `Z` | one cone `⟨F₁, F₂⟩`; `⟨H, H − E⟩ ∪ ⟨H, E⟩ = ⟨E, H − E⟩`; `ℝ_(≥0)[−F] ∪ ℝ_(≥0)[F] = N¹` | fans as stated; `C_id = Nef` | none |
| 6.4 | Atiyah case | `I·I⁻¹ = (x², xz, xw, zw)/x = (x, z, w, y) = m` | `A_con = k` | none |
| 7.1 | ℙ³; quadric; cubic; `X₂,₂`; quartic; (ℙ¹)³ | `(−K)³ = 64, 54, 24, 32, 4, 48`; bounds `4, 3.78, 2.88, 3.17, 1.59, 3.63`; `32/27`, `48/27` not integers | indices 4, 3, 2, 2, 1, 2 | C02 (locator) |
| 8.1 | `xy − z² − t`; products | Gorenstein fibres; derivatives `(y, x, 0)` in characteristic 2 | ℚ-Gorenstein; smoothing only for characteristic `≠ 2` | none |
| 8.2 | `1/4(1,1)`; `1/3(1,1)`; A₁ | `(d, n, a) = (1, 2, 1)`, `−1` on `σ` is `(−1)³`; `dn² = 3` forces `1/3(1, 2)`, embedding dimensions 4 and 3; `(2, 1, a)` | T; not of class T at that order, not Du Val; T | none |
| 9.2 / 9.3 Checks | ℙ¹ with weights; `y² = x^p − t`; `R = k[t]_(t)` | degrees `1`, `0`, `2/3`; genus `(p − 1)/2`, `deg K = p − 3`; maximal ideals of heights 2 and 1 | as stated | none |

**Sources: the seeded sample.** None of the locators is flagged unverified by the author except through the three uncertified texts. Checked against the text at the locator, with printed pages: 0.3 (BMP23 Definition 2.27 and (2.27.1), pp. 20–21; KOL97 Definitions 3.3–3.4, pp. 15–16); 0.5 (KOL23 2.18, p. 75, algebraically closed field, equations valid in characteristic zero); 1.3 (BMP23 p. 20 for bigness; OHT22 Definition 2.1 (7), p. 4; LM22 Definitions 4.13, 5.8, 5.10, pp. 23 and 30); 1.4 (LM22 Definitions 11.5–11.6, p. 52); 1.5 (KOL23 Definition 1.38, p. 30: correct; BCHM §3.6: C01); 2.2 (BCHM Definition 3.10.4, p. 47; BMP23 Definition 2.24, p. 19); 2.5 (BCHM Definition 3.10.6, p. 47); 3.1 (BMP23 Definition 2.37 and Remark 2.38, p. 23; BIR12 Definitions 2.1–2.2, p. 4; BCHM Definition 3.6.6 and Remark 3.6.7, p. 35; Lemmas 3.6.2–3.6.3, pp. 32–33); 3.2 (HW23 Corollary 4.7, p. 22, and §2, p. 5); 3.3 (BMP23 Definition 2.31, p. 21, klt input as the README says); 5.3 (AAB25 Remark 3.34, Definition 3.35, §3.6, pp. 35–36; HK00 Definitions 1.8–1.10, Proposition 1.11, pp. 4–5); 6.1 (BW25 §1.5, pp. 5–6; KOL23 Definition 10.40, p. 371); 7.1 (KS25 §1.1, p. 1: C02); 8.1 (HP10 Definition 2.1, Remarks 2.2–2.3, pp. 3–4, Definition 2.6, p. 4; KOL23 3.26, pp. 132–133, and Definition 3.40, p. 138); 8.2 (HP10 pp. 4–5, Proposition 2.7). Outside the sample I also opened BCHM Definitions 3.6.1, 3.6.4, 3.10.1 and Remark 3.10.9, BIR12 Definition 2.4, KOL23 Definitions 2.1 and 11.9, DW16 Example 3.10 (p. 19) and BW25 Corollary 5.2; all match. Every cited work has a manifest entry (23 entries).

**Duplication audit.** By object, on main and at the open heads: ℚ-factoriality is used as a hypothesis in AlgebraicModuliForArithmeticGeometryPartII and HilbertModularVarietiesAndShimuraCurves but defined by neither; Cox rings, Mori dream spaces, Mori fibre spaces, Fano index, del Pezzo and prime Fano threefolds, ℚ-Gorenstein families, T-singularities, demi-normal schemes and slc pairs occur in no roadmap; slope and Gieseker stability of torsion-free sheaves on varieties are owned nowhere (BridgelandStability has slope only for lattices and names the Bogomolov–Gieseker inequality as unowned); "ordinary double point" is used, not owned, by StableReduction and others. Discrepancies, lc and dlt over a field (LogCalabiYauPairs §§2.2–2.3), discrepancies, klt and lc in characteristic zero (MultiplierIdealsOfPairsAndPointSeparation §9.10a) and canonical singularities of Gorenstein varieties (JetSchemesAndArcSpaces §7.4) are narrower forms, cited as such in Scope and compared by Checks. LogCalabiYauPairs excludes "klt and plt pairs and the minimal model programme" and AlgebraicModuliForArithmeticGeometryPartII puts flips, dlt and plt pairs and the cone theorem outside itself, so neither hands back what this roadmap owns. A library search from each of the two theorems (`exact?` at the pins) returns no declaration with the same statement. No open pull request changes this roadmap, drops an id it cites, or adds the same id to a supplier.

Overlap check: read LogCalabiYauPairs, AlgebraicModuliForArithmeticGeometryPartII, MultiplierIdealsOfPairsAndPointSeparation, AlgebraicFoliations and AbundanceStatement; discrepancies and lc/dlt over a field: LogCalabiYauPairs owns the field form, this roadmap the general form; klt and lc in characteristic zero: MultiplierIdealsOfPairsAndPointSeparation owns that form, this roadmap the general form; the canonical divisor of a foliation: AlgebraicFoliations, cited; klt for `Δ = 0` over an algebraically closed field of characteristic zero is also defined by the open AbundanceStatement, a special case of the form on main (see the human reviewers' section); nothing else shared.

**Completeness.** Every numbered section has its hypotheses, a locator where a source is used, and a `*Needs:*` line; every layer ends with Examples and Dependencies; the layers are named by their mathematics and no sentence says the roadmap follows a source. The three statements the README itself marks as holding by unfolding (3.1 (i)–(ii), 4.2 (i)) are labelled as sanity checks. No process words, pull-request numbers, LaTeX delimiters, HTML anchors or machine paths in the README, the Lean file or the manifest.

Downstream use: BMP23's log minimal model (3.1 (a)), 8 clauses: pair → 0.3; projective over S → Tau Ceti `IsProjective`; log birational model → 3.1; ℚ-factorial → 0.1 (`IsQFactorial`); dlt → 0.4; `K_Y + Δ_Y` nef over S → AlgebraicModuliForArithmeticGeometryPartII §1.5 with 0.1; discrepancy inequality → 0.3; `φ⁻¹` contracts no divisor → 1.1. Not statable in Lean (no canonical divisor at the pins), as the docstring says.

Downstream use: relative Mori dream space (5.2 (b)), 6 clauses: projective π with X normal integral ℚ-factorial → Conventions, 0.1; `Pic(X/S)_ℚ → N¹(X/S)_ℚ` → SchemeAndStackFoundations §3.4, AlgebraicModuliForArithmeticGeometryPartII §1.1; `Nef(X/S)` → §1.5; π-semiample → §3.3; SQMs → 1.1; `Mov(X/S)` and `g_i^*` on cones → 1.3, 5.2 (a).

Downstream use: the pseudo-functor of KSB-stable families (9.4), 5 clauses: KSB-stable family → 9.3 (c2); slc geometric fibres → 9.1; `ω^([m])(⌊mΔ⌋)` commuting with base change → 8.1, 9.3; volume → AlgebraicModuliForArithmeticGeometryPartII §1.7; pseudo-functor to groupoids → SchemeAndStackFoundations §1.18.

Source independence: 28 passages compared with 13 sources, none shared beyond what the mathematics forces (lists of defining conditions); largest share KOL23, 37 of 187 source mentions; contents compared with KOL23: independent (its citations fall in 0.5, 0.6, 1.5, 3.4, 6.1, 8.1 and Layer 9, and Layer 9 takes its chapter 11 before its chapters 1–4 and 6).

Research link: the vocabulary in which BMP23 (2020), HW23 (2020) and LM22 (2022) state the relative minimal model program, HK00 and OHT22 Mori dream spaces, DW16 and BW25 contraction algebras of flops, KS25 degenerations of Fano threefolds, HP10 T-singularities, and KOL23 and AAB25 moduli of stable pairs; from the README's Summary and the texts read.

## Not verifiable

- KM98 (Chapters 3, 5, 6; Lemma 2.45), REI83 (§0) and HL10 (§1.2): recorded as uncertified, no text to open. They are cited for conventions and cited remarks only; the route of 0.4 (iv) says that the proof of the step taken from KM98 Lemma 2.45 over an excellent local scheme is part of the item.
- Locators outside the sample that I did not open: ADHL, BGLM24, VDB04, HAS03, CS25, the Stacks tags, DW16 other than Example 3.10, OHT22 §3 beyond Definition 3.1, and the KOL23 locators of 9.1–9.4 other than Definitions 2.1, 3.40 and 11.9.
- Six Tau Ceti names live in modules whose object files are not built at the pins; I confirmed them by reading the source files and their namespaces, not by elaboration.
- Ownership against open pull requests was checked through the search over their heads, not by reading each open roadmap in full.

## Source issues

- **Misprint** in KOL23 at Definition 10.40, printed page 371: the source says a hypersurface point is an ordinary double point when the rank of the quadratic part equals the dimension of the hypersurface; it should be the dimension of the ambient smooth variety, one more (the plane node has rank 2); affects nothing.
- **Misprint** in KOL23 at Definition 2.1, printed page 68: the source says the scheme of a locally stable pair is proper in (2.1.1) and then adds properness again in (2.1.4) for stable pairs; it should omit properness from (2.1.1), since locally stable pairs are fibres of families that need not be proper; affects a stated result.
- **Gap** in BMP23 at the paragraph after Definition 2.28, printed page 21: the source says the boundary of a terminal pair automatically has zero round-down; it should assume dimension at least 2, since on a curve no divisor is exceptional and a point with coefficient 1 is terminal; affects nothing.

## For the human reviewers

- Scope: the roadmap states definitions, elementary lemmas and worked examples only; `README.md` (Summary) says no theorem of the cited papers is stated, and `Suggested.lean` has two theorems, both about the threefold node.
- Licence: KOL23 is read from the author's page as a draft dated 30 August 2021 (`sources.toml`, KOL23); the README cites that draft's numbering, which may differ from the 2023 book.
- Scope: the open roadmap AbundanceStatement defines discrepancies and klt for `Δ = 0` in characteristic zero (its Layer 3); this roadmap states the general form and may not cite it. Which text narrows, if both merge, is undecided.
- Licence: KM98, REI83 and HL10 are cited by locator without their texts (`sources.toml`, status uncertified).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3b92220b45a99ef51adac79f2ea09017d214a9e9", "job": "REV-PKG-MinimalModelProgramDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
