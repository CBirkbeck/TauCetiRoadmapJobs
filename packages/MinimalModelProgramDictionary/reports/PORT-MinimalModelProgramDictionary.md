# Port report: PORT-MinimalModelProgramDictionary

- **Branch:** `roadmap/minimal-model-program-dictionary`, from main at `ad325d5`.
- **Head commit:** `a34d2ff00` with the message "MinimalModelProgramDictionary: roadmap (README, Suggested.lean, metadata)".
- **Files:** `TauCetiRoadmap/MinimalModelProgramDictionary/README.md`, `TauCetiRoadmap/MinimalModelProgramDictionary/Suggested.lean` and `TauCetiRoadmap/MinimalModelProgramDictionary/metadata.toml`. Nothing outside the folder changed.
- **Build:** `lake build TauCetiRoadmap.MinimalModelProgramDictionary.Suggested` printed `Build completed successfully (12008 jobs).` It gave **3 warnings**, each `declaration uses 'sorry'`, at lines 83, 102 and 119. There were no other warnings and no errors.
- **Gate:** `gate MinimalModelProgramDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- **Dependency check:** complete output `depcheck: 32 roadmaps, 127 edges, 0 problem(s)`. There is no UPWARD, CYCLE or `moved:` line.
- **Citation resolver** (`roadmaps resolve`, against main `ad325d5` and 313 open heads): no cross-roadmap citation and no Lean name found nowhere.

## Draft pull request body

This pull request adds MinimalModelProgramDictionary, a dictionary of the vocabulary that recent
work on the minimal model program states its theorems in. That work covers the relative program
over excellent schemes in every characteristic and over formal bases in characteristic zero, Mori
dream spaces, threefold flops and contraction algebras, degenerations of Fano threefolds,
ℚ-Gorenstein smoothings and moduli of stable pairs. Each notion is defined at the generality those
papers use, with the elementary facts and Checks that pin the formal definition to the intended one.
The notions are:

- pairs and their discrepancies on normal excellent schemes with a dualizing complex, and the
  singularity classes from terminal to log canonical;
- small morphisms, birational contractions, relative cones and extremal rays;
- flips, flops and Mori fibre spaces;
- the competing conventions for minimal and canonical models, and runs of the program with and
  without scaling;
- Cox sheaves, Mori dream spaces and Mori fans;
- compound Du Val points and contraction algebras;
- Fano threefolds, slope and Gieseker stability, and Mukai bundles;
- ℚ-Gorenstein families and T-singularities;
- slc pairs, KSB-stable families and the moduli pseudo-functor of stable pairs.

The roadmap states none of the papers' theorems: no cone, contraction, existence, termination,
abundance or moduli theorem. It gives these consumers one agreed set of definitions in place of
several conflicting ones.

Its headline statements are four:

- uniqueness and valuation-invariance of the log pullback;
- the Atiyah flop over any field;
- the unique stopping run with scaling on the blow-up of ℙ² at a point;
- independence of Cox sheaves from the choice data over an algebraically closed field, and its
  failure over ℝ on the quadric cone.

`Suggested.lean` states the parts of the Atiyah flop that are statable at the pins:

- both blow-ups of the threefold node along its planes are smooth over the field and small over the
  node;
- the fibre over the vertex is ℙ¹, on which the exceptional divisor has degree −1;
- the node is not ℚ-factorial.

## Roadmaps this one depends on that are still pull requests

- **AlgebraicFoliations**, §7.5 (the canonical divisor K_ℱ of a foliation on a normal variety), for
  the foliated instance of D-flips in 2.1. Its head defines K_ℱ for normal integral X of finite type
  over a field. AlgebraicFoliations stands directly before this roadmap in the merge order and does
  not cite it.

All other suppliers are on main:

- AlgebraicModuliForArithmeticGeometryPartII
- AlgebraicModuliForArithmeticGeometry
- SchemeAndStackFoundations
- DeformationAndDerivedPatchingAlgebra and DeformationAndDerivedPatchingAlgebraPartII
- LogCalabiYauPairs
- MultiplierIdealsOfPairsAndPointSeparation (folder `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/MultiplierIdealsOfPairsAndPointSeparation`)
- McKaySkewGroup
- AlgebraicVectorBundles
- HamiltonianReduction (folder `TauCetiRoadmap/SymplecticGeometry/HamiltonianReduction`)
- CanonicalModelsAndGonality
- JetSchemesAndArcSpaces, which is named only in Scope

No roadmap later in the merge order is cited, so no notion had to move down.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the form, and it is byte-identical to the package's file.

- **Declarations.** It has eight declarations:
  - three headline theorems: `smooth_and_isSmall_blowup_plane`,
    `exists_vertex_fiber_iso_projectiveLine` and `not_isQFactorial_node`;
  - five definitions with real bodies that the headlines need: `IsQFactorial`, `IsSmall`,
    `nodeRing`, `planeIdealSheaf` and `nodeVertex`.
- **What it does not have.** There is no sorry'd data, no `set_option`, no padding and no `lemma`.
- **Not statable.** The module docstring names what is not statable at the pins, and what each lacks:
  - log pullbacks lack dualizing complexes, the upper shriek functor and the canonical sheaf;
  - crepancy and the flop relation of the Atiyah flop lack the canonical divisor of the singular
    node and D-flips;
  - the run with scaling lacks extremal contractions, runs and Mori fibre spaces;
  - Cox sheaves lack a class-group-graded sheaf of algebras and its quotient.

  I confirmed at the pins that Mathlib and Tau Ceti have no dualizing complex and no upper shriek
  functor. Tau Ceti's only canonical divisor is `canonicalDivisorOfSeparating`, for curves.
- **Imports.** Elaborating `#min_imports` in the file reported "Imports are minimal", so the header
  is unchanged. It suggested dropping three modules that are re-exported, but they declare what the
  file uses, so I kept them. The header imports `Mathlib.AlgebraicGeometry.Morphisms.Smooth` and six
  `TauCeti.AlgebraicGeometry.*` modules, all present at the pin `f98bd9c`.

**`#check @name` record.** I appended `#check @name` for all eight declarations and `#min_imports`
to the file, elaborated it once with the build command above, and restored the file, which `cmp`
confirms. The elaborated types are:

- `IsQFactorial : (X : Scheme) → [IsIntegral X] → [IsNoetherian X] → Prop`. This matches README 0.1,
  "for any integral Noetherian scheme".
- `IsSmall : {X Y : Scheme} → (Y ⟶ X) → Prop`. This matches README 1.1, "for any morphism".
- `nodeRing`, `planeIdealSheaf` and `nodeVertex` keep `[Field k]`.
- `smooth_and_isSmall_blowup_plane` and `exists_vertex_fiber_iso_projectiveLine` keep
  `j = 2 ∨ j = 3`.
- `not_isQFactorial_node` keeps `[Field k] [IsDomain (nodeRing k)]`. README 2.4 (v) states this
  binder and justifies it.

No binder was lost and nothing changed.

**The sign of F·ℓ.** At the pin, `IsEffectiveCartier.toInvertibleSheaf_obj` says that the sheaf is
the ideal sheaf I = O(−F) (`TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Invertible.lean:345`).
The inverse class is therefore O(F). `intersectionNumber` is `eulerDegree` of the pullback, that is
χ(L) − χ(O). On ℓ ≅ ℙ¹ this gives χ(O(−1)) − χ(O) = 0 − 1 = −1, as stated.

## Supplier replacements and duplication removals

- **Removed supplier.** AnalyticToricGeometryPartII §0.6 (toric class groups) is removed from the
  *Needs:* line of 5.1 and from the supplier contracts. No statement or Check of 5.1 uses it: the
  Checks state the class groups of ℙ¹ and ℙ¹ × ℙ¹ directly. This applies review remark C05.
- **No other replacement or removal.** I found no notion of this roadmap stated elsewhere at its
  generality.
  - **Pinned Mathlib and Tau Ceti.** I searched by object, not only by name, for: discrepancies,
    klt and lc, ℚ-factoriality, small morphisms, Cox rings, Mori dream spaces, Mori fibre spaces,
    flips and flops, the Fano index, slope and Gieseker stability, ℚ-Gorenstein families, slc and
    demi-normal schemes, Du Val and cDV points, contraction algebras, extremal rays, bigness,
    pseudo-effectivity and movability, and dualizing complexes. None of them is there.
  - **Roadmaps on main and the 34 open roadmap pull requests listed in the brief.** I grepped by
    object and read each hit in context:
    - LogCalabiYauPairs §§2.2–2.3, MultiplierIdealsOfPairsAndPointSeparation §9.10a and
      JetSchemesAndArcSpaces §7.4 are narrower forms. They stay as agreement Checks under Scope.
    - K3SurfacesAndSymplecticBoundedness uses discrepancy 0 of rational double points; it does not
      define it.
    - CrystallineCohomologyPartII consumes Layers 0–4 in prose, which Downstream consumers records.
    - The open AlgebraicFoliations owns discrepancies of *foliated* pairs (Layer 11). It builds them
      on §9.10a, not on this roadmap.
    - The open NormalizedLinksAndModelFunctions §5.5 defines log resolutions of an *ideal* pair
      over quasi-excellent ℚ-schemes. That is a different object from the divisor-pair log
      resolution of 0.4 (iii), which is in every characteristic. It is not in this roadmap's
      supplier list, so it is not cited.
    - The open WeakFactorizationOfBirationalMaps, WeightedBlowUps and
      WeightedResolutionCharacteristicZero define none of these objects.
  - **Overlap report.** The overlap report lists no pull request that changes this roadmap, no
    dropped id and no shared addition.
  - **Ownership.** Ownership against the open pull requests was checked through the 34 heads the
    brief provides. Ownership against the other open pull requests, beyond the tool's grep over
    their heads, was not checked.

## Fixes made (review remarks and the upstream read)

From the accepted review `REV-PKG-MinimalModelProgramDictionary`, I applied the open small
corrections and format notes. C03 had already been applied in the red-team repair FIX-RT~1.

- **C01.** In 1.5 the locator "BCHM, §3.6" became "BCHM, Theorem F, p. 13", and the References
  entry for BCHM gains that locator.
- **C02.** 7.1 now calls the definition of a Fano variety the standard notion. It says that KS25
  (§1.1, p. 1) uses it for threefolds of Picard number one and index 1 or 2, and no longer cites KS25
  as defining it.
- **C04.** The locator of 2.2 now reads "BCHM, Definition 3.10.4, p. 47, where the pair is log
  canonical".
- **C05.** See the removed supplier above.
- **N01.** The 0.5 Checks for A₁ and for the cubic cone now say "over an algebraically closed
  field", which the definition of a Du Val point needs.
- **N02.** The Summary's "five neighbours" miscount is gone. The neighbours paragraph now names four
  roadmaps and the Tau Ceti library, one clause each. DeformationAndDerivedPatchingAlgebra and its
  Part II remain in the supplier contracts.
- **N03.** The *Needs:* line and the Dependencies of 0.3 now cite SchemeAndStackFoundations §0.20
  and §0.21 (finite normalization) for 0.3 (iii). The contract lines for §0.20 and §0.21 gain 0.3.

Fixes from my own reading:

- **0.6, ordinary double points at non-closed points (mathematical).**
  - *The defect.* The rank condition was "rank = dim_p Y". At a non-closed point,
    dim O_(Y,p) < dim_p Y, so no non-closed point could ever be an ordinary double point. For
    example, the generic point of the double line of V(xy) ⊂ 𝔸³ has quadratic part xy of rank 2,
    while dim_p 𝔸³ = 3. That contradicts the node of 9.1 at codimension-one points.
  - *The fix.* The condition is now "rank = dim O_(Y,p), the dimension of m/m²; at a closed point
    this is dim_p Y". Every existing Check is at a closed point and is unchanged.
  - *New Check.* It tells the two readings apart: the generic point of the line is an ordinary
    double point, and a closed point of the line (rank 2 < 3) is cA but not an ordinary double point.
- **Downstream consumers.** Two entries named roadmaps that exist nowhere, on main, in an open pull
  request or on the board: TriangulatedGenerationAndDecompositionsDictionary and
  DonaldsonThomasTheoryDictionary. Each was called "a planned roadmap". They are now described by
  subject ("Semiorthogonal decompositions of Fano threefolds", "Donaldson–Thomas theory of
  threefolds"), and their content is unchanged.
- **Summary.** It is rewritten as the overview, adding no claim. It covers what the roadmap builds,
  the standing hypotheses, the four headline statements unchanged, and the neighbours. It is about
  600 words with the four headline statements. "How to read the build" directly after it keeps the
  layer guide.
- **References.** These entries gained locators the text already cites:
  - KOL97 gains 1.1.3, p. 4 and Corollary 3.13, p. 19, both cited in 0.4 (iii);
  - LM22 gains the pages, pp. 23 and 30, for Definitions 4.13, 5.8 and 5.10.
- **Line wrapping.** Two over-long lines in 2.4 (i) are rewrapped.

The README needed no reordering. It was already in the target shape:

1. Summary
2. How to read the build
3. Conventions
4. Layers 0–9, each ending with Examples and Dependencies
5. Downstream consumers
6. Scope and ownership
7. Exact supplier contracts
8. References

`metadata.toml` is `topic = "math.AG"`, in the same form as the folders on main.

## Supplier citations checked

Every cited section was opened on main at `ad325d5`, or at the open head for AlgebraicFoliations.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1, 1.3–1.5, 2.1–2.5, 3.1–3.4, 4.2, 5.2, 5.3, 7.1–7.2, 9.2–9.4 | AlgebraicModuliForArithmeticGeometryPartII §0.7, §1.1, §1.3, §1.4, §1.5, §1.6, §1.7, §3.1, §3.2, §3.3 | yes | yes | headings at lines 152–658 |
| 0.5 (Checks) | AlgebraicModuliForArithmeticGeometryPartII §4.5 | yes | yes | negative definiteness |
| Conventions, 0.1–0.3, 1.1, 2.4, 3.4, 5.1–5.3, 7.1–7.4, 8.1, 9.1–9.4 | SchemeAndStackFoundations §0.3, §0.6, §0.17, §0.20, §0.21, §1.18, §2.5, §2.6, §2.7, §2.19, §2.20, §2.21, §3.4, §4.7, §4.8, §4.10, §4.11, §4.15, §4.17, §§5.1–5.3 | yes | yes | §0.20 Nagata rings; §0.21 excellent rings |
| 0.2 | DeformationAndDerivedPatchingAlgebra §3.9 | yes | yes | canonical modules |
| 0.2, 9.1 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes | yes | duality |
| 0.3, 0.4 | LogCalabiYauPairs §2.2, §2.3 | yes | yes | Checks and the route of 0.4 (iv) |
| 0.3, 0.4 | MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes | yes | Checks only |
| 0.5, 6.3 | McKaySkewGroup §7.3 | yes | yes | Checks only |
| 2.4, 6.2 | AlgebraicVectorBundles §4.1, §4.2 | yes | yes | linear schemes Spec Sym F and relative Spec |
| 6.2 | HamiltonianReduction §R1.3, §R3.0a | yes | yes | |
| 7.4 | AlgebraicModuliForArithmeticGeometry §1.3 | yes | yes | Plücker, Check only |
| 3.4 | CanonicalModelsAndGonality §3.3 | yes | yes | Check only |
| Scope | JetSchemesAndArcSpaces §7.4 | yes | yes | |
| 2.1 | AlgebraicFoliations §7.5 (open head) | yes | yes | K_ℱ for normal integral X of finite type over k |

All 67 backticked names in the README resolve at the pins:

- the 8 declarations of `Suggested.lean`;
- 59 Mathlib and Tau Ceti declarations, each found at its stated file by searching the pinned
  sources. `IsRelativeEffectiveCartier.comap` is at
  `TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Relative/Basic.lean:118`.

## Adversarial pass

The rows cover the statements I changed, the headline statements and one sample per layer. The
package's own reports (FIX-RT~1, FIX-RT~2, REV-PKG) hold the full earlier tables. I recomputed the
rows below for this port.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.6 ODP rank | V(xy) ⊂ 𝔸³: generic point p of x = y = 0; closed point q of it; xy in 𝔸²; xy − zw in 𝔸⁴ | p: dim O = 2, rank 2; q: dim O = 3, rank 2; 𝔸²: 2 = 2; 𝔸⁴: 4 = 4 | ODP at p, cA at q; closed-point Checks unchanged | condition fixed, Check added |
| 0.5 Du Val, A₁ | xy = z² in characteristic 2 over algebraically closed k | chart y = xy′, z = xz′ gives y′ = z′², which is smooth; exceptional conic xy = z² has partials (y, x, 0), so it is smooth; E² = −2 and (K + E)·E = −2, so a = 0 | Du Val in every characteristic | "algebraically closed" added |
| 0.1 Check, quadric cone | Cl of k[x,y,z]/(xy − z²) | it is the Veronese k[u², uv, v²], so Cl = ℤ/2 in every characteristic; 2L = div(x) | ℚ-factorial, not factorial | none |
| 0.2 last Check | DVR with ω• = R[3] | δ(closed) = 2, δ(η) = 3; H^(−3) = R, while H^(−dim X) = H^(−1) = 0 | the fixed degree fails | none |
| 0.4 cones | plane curve of degree d = 2, 3, 4 | E² = −d; (K + E)·E = d(d − 3) gives a = 2 − d = 0, −1, −2 | canonical; lc not klt; not lc | none |
| 2.4 (i) iso off vertex | point of V(x, z) with y a unit, or with w a unit | x = zw/y, so (x, z) = (z); z = xy/w, so (x, z) = (x) | principal ideal, so the blow-up is an isomorphism | none |
| 2.4 (ii), Lean sign | `toInvertibleSheaf.obj = I.sheaf` = O(−F); O(−F) restricted to ℓ is O(1) | the inverse class O(F) has χ(O(−1)) − χ(O) = −1 | `= -1` is correct | none |
| 2.4 (iii) | div(x) on X⁺ | F⁺ + F′ with no exceptional divisor, since X⁺ → Z is small, so F⁺ ∼ −F′, which is ample over Z | F-flop | none |
| 2.5 Check (ℙ², L + ½C) | two blow-ups at the tangency point | a(E₁) = 1 − 3/2 = −1/2; a(E₂) = 1 − (1 + ½ + ½) = −1; at the second centre L̃, C̃ and E₁ are pairwise transverse | lc, not dlt; −(K + Δ) = H | none |
| 3.1 Check, three lines | Bl_p at L₁ ∩ L₂ | K_Y + L̃₁ + L̃₂ + L̃₃ + E = f^*K + E + f^*Δ − 2E + E = f^*(K + Δ) | (b) yes, (a) no, (c) no | none |
| 4.2 (ii) headline | A = 4H − E on Bl_p ℙ² | (K + tA)·E = t − 1 and (K + tA)·(H − E) = 3t − 2, so λ₀ = 1; A₁ = 4H, (4t − 3)H, so λ₁ = 3/4; third datum −3H + 4H = H, which is nef | unique stopping run | none |
| 4.2 Check, not stopping | zero-step run | K·(H − E) = −3 + 1 = −2, contraction to ℙ¹ is a Mori fibre space; (K + A)·(H − E) = 1 ≠ 0 | terminates, does not stop | none |
| 5.1 Check over ℝ | χ₋(2L) = −x | u′² = −x, v′ = z/x ∈ O(L) since div = M − L; v′² ≡ −y and u′v′ ≡ −z; w(1, 0)² = −1 | not isomorphic | none |
| 5.3 Check, Bl_p ℙ² | the two chambers | ⟨H, H − E⟩ ∪ ⟨H, E⟩ = ⟨E, H − E⟩, since H = (H − E) + E | union is Eff | none |
| 6.2 (ii) | K of Tot(O(−1)²) | K_{ℙ¹} ⊗ det(V)^∨ = O(−2) ⊗ O(2) = O | trivial | none |
| 6.4 Atiyah check | I = (x, z), I⁻¹ = (x, w)/x | I·(x, w) = (x², xw, xz, zw), and zw/x = y, so I·I⁻¹ = (x, w, z, y) = m | A_con = k | none |
| 7.1 indices | ℙ³; Q ⊂ ℙ⁴; X₃; X₂,₂; X₄ | (−K)³ = 64, 54, 24, 32, 4; cube roots 4, 3.78, 2.88, 3.17, 1.59; 32/27 is not an integer | 4, 3, 2, 2, 1 | locator only (C02) |
| 7.2 Check (ℙ¹)³ | H = O(1,1,1) | H³ = 3! = 6, (2H)³ = 48, 48/27 is not an integer | index 2, d = 6 | none |
| 8.2 (i), (ii) | d = 1, n = 2, a = 1; d = 2, n = 1; dn² = 3 | 1/4(1, 1); 1/2(1, 1) = A₁; 1/3(1, 2) = A₂, with embedding dimensions 3 and 4 | as stated | none |
| 8.2 μ₂ Check | σ = Res dx∧dy∧dz/(xy − z² − t) | −1 acts on σ by (−1)³ = −1; σ² is invariant | ℚ-Gorenstein with N = 2 | none |
| 9.2 Check, ⅔ weights | ℙ¹ with four points | −2 + 4·⅔ = 2/3 > 0; with ½ weights, −2 + 2 = 0 | stable; not stable | none |
| 9.3 Check over a DVR | R = k[t]_(t), x ↦ t⁻¹, y ↦ t² | xy ↦ t, residue field k(t), a maximal ideal of height 1 next to (x, y) of height 2 | not of finite type over a field | none |
| 1.5 Veronese | R(ℙ¹, ½[0]) | degree m piece H⁰(O(⌊m/2⌋)); the even part is k[x₀, x₁] | as stated | locator only (C01) |

## Unresolved

- **Overlap with AbundanceStatement (a human decision).** The open AbundanceStatement defines
  discrepancies and klt for Δ = 0 in characteristic zero (its Layer 3). That is a special case of
  0.3–0.4 here. This roadmap may not cite it: it is on the never-cite list. The review left to a
  human which text narrows if both merge, and the port leaves that open.
- **Manifest.** `packages/MinimalModelProgramDictionary/sources.toml` is not part of the roadmap
  folder, and the port does not edit it. Its BCHM locator lacks "Theorem F, p. 13", which 1.5 and the
  References now cite (C01).
- **Kept from the review.**
  - KOL23 is cited in the numbering of its 2021 author-page draft.
  - KM98, REI83 and HL10 are cited by locator without their texts.
- **Suspicious text.** None found in the reviews or reports read.


Pull request: #6482 (roadmap/minimal-model-program-dictionary at a34d2ff)
