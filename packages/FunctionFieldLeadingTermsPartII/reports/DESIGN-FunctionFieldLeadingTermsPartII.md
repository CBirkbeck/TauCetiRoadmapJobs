# Report: DESIGN-FunctionFieldLeadingTermsPartII

Design of `FunctionFieldLeadingTermsPartII` (parent `FunctionFieldLeadingTerms`), written to
`packages/FunctionFieldLeadingTermsPartII/design/README.md` and `design/plan.json` (40 plan targets, one
supplier addition), with `packages/FunctionFieldLeadingTermsPartII/sources.toml` updated (three entries,
`sources check`: 0 problems).

## What the design covers

Four layers, with the family's numbering (filed `§N` = the section with minor id `N`, clause letters
kept), printed in the README's Conventions:

- **Layer 1, Selmer conditions over the torus**: 1.1 points near zero; 1.2 the low-degree sequence
  `0 → H⁰(D) → A(𝕋_p) → Q(D) → H¹(D) → ker H¹(diffMap) → 0`; 1.3 maps and exact triples of conditions,
  the boundary formula and cup against boundary; 1.4 `G_p^g = G_p ⊗ k_p`, `L_p^g = L_p ⊗ k_p`, the named
  statement (HS) and goodness of compact frames given (HS); 1.5 the coinvariants lemma, Lang for units,
  soundness of the unit condition; **1.23** (new) (HS) holds for Godement frames, hence every compact
  frame on the torus is good with no hypothesis.
- **Layer 2, heights as local orders at the two ends**: 2.6 `A(𝕋_p) ≅ A_η(K)`; 2.7 calibrations, the
  height calibration class, the collection's instance recorded; 2.8 bands, strips, the calibration
  condition and local lifts; **2.24** (new) the height calibration class holds ((surjective) T1,
  (exists) T2).
- **Layer 3, the arithmetic package**: 3.9 the package and its class; 3.10 `ker H¹(diffMap) ≅ Ш(A_η)`
  given the class on `Ш`, and **3.10(b)** with no hypothesis; 3.11 the assembler; 3.12 the instance
  given five classes, and **3.12(b)** the class holds (T2 through 2.24).
- **Layer 4, deep local conditions**: 4.13 good depths and the depth package; 4.14 indices of
  congruence cells; 4.15 counting with a cut and its two-chart Mayer–Vietoris form; 4.16 the Euler
  characteristic of the Lie bundle from window coefficients; 4.17 volumes; 4.18 soundness and
  bijectivity; 4.19 near zero and torsion-free kernels; 4.20 killing at depth `C·m²`; 4.21 the instance
  given the class of Néron models, and **4.21(b)** with no hypothesis; **4.25** (new) every admissible
  slack.
- Filed `§22` (comparison with the manuscript) is the README's section on provenance; the id 22 is
  not used (the FunctionFieldLeadingTerms precedent for its filed `§21`).
- One supplier addition: *Connected Néron localization over an open of a curve over a finite field*, a
  new section at the end of NeronModelsAndSemistableAbelianVarieties Layer 6 (the filed addition of §10's
  Needs), written out under Exact supplier contracts.

Layers follow the dependencies: 4.14 and 4.15 are general (any finite field, any smooth group over
`κ[[u]]`, any scheme over a finite field with two affine opens) and depend on nothing in this roadmap;
they stay in Layer 4 so that their ids keep the family numbering.

## Supplier ids read (at their heads, this run)

| Supplier | Where read | Ids used |
|---|---|---|
| FunctionFieldLeadingTerms (base) | board PR #48217, head 7ddbe5a (design) | §5.17(b), §5.18(b)–(d) |
| CrystalsAndSyntomicWindows | board main (accepted design) | §1.1(a), §2.3(g) |
| CrystalsAndSyntomicWindowsPartVI | board PR #48192, head 7ab3a7e (design; identical to the x62 fix round's copy) | §0.8, §1.1(a)–(j) |
| CrystalsAndSyntomicWindowsPartVII | board PR #48210, head e23d770 (design) | §1.1(a), (c)–(h); §2.2(b), (c), (e), (f); §2.3(a)–(e); §3.9 |
| AbelianDualityOnTori | board PR #48211, head 3fefabe (design) | §1.5(a)–(c), §2.6(b), §2.8(a), (c), §2.14, §3.9(a)–(e) |
| AbelianDualityOnToriPartII | board PR #48216, head 35aa02c (design) | §3.9, §3.12(b) |
| AbelianDualityAndLifting | board main (accepted design) | §1.1(a), (g) with Addition 8, §2.4 (provenance), §3.6(a)–(d), (Rig) |
| NeronModelsAndHeights | board main (accepted design) | §1.1(a), (b); §2.2(a), (b); §2.3(b), (c); §3.4(b), (c); (A3) |
| NeronModelsAndHeightsPartII | board PR #48158, head 561a8f5 (design) | §3.3(b); its addition (5)(a), (e) to HeightsRationalPointsAndObstructions Layer 1 |
| TransferToTheTorus | board main, triage only (no design job exists) | §1.1 (the brief's id for filed §1(a)) |
| DivisorClassesOnSurfacesOverFiniteFieldsPartIII | roadmap PR #8864 head f01f9a3 | §1.1, §1.2(a), (c), §2.3(a)–(c); its additions GAEC Layer 2 (§2.7 there), NM Layer 6 (§6.16), SSF Layer 2 (§§2.27, 2.28 there) |
| RankGapsOnThickCrosses | roadmap PR #7685 (SchemeAndStackFoundations at that head) | its SSF Layer 2 section *Godement cochains on the small étale site* (§2.27 there) |
| ResolutionInPositiveCharacteristic | roadmap PR #7690 head | §8.1 ((R₀)_k), provenance only |

Main (content 8504ffb, read for this design): NeronModelsAndSemistableAbelianVarieties §§1.8, 1.10, 2.1,
6.4b and Layer 6 titles; ReductiveGroupsPartII §RG2.3.7; AbelianSchemesAndArithmeticModuliPartII §F5.1;
AbelianSchemesAndArithmeticModuli §A0.3 (through AbelianDualityAndLifting's Conventions);
SchemeAndStackFoundations §§0.14, 1.15, 2.6, 2.15; SelmerIwasawaCohomology §2.21;
ArithmeticGaloisDuality §D7.7; GrossZagierAndArithmeticHeights §1.1; HeightsRationalPointsAndObstructions
§§0.10, 1.11.

The SSF and GAEC sections added by open pull requests are cited on *Needs:* lines by layer with their
titles, because two open pull requests number SSF additions 2.26–2.28 differently (RankGapsOnThickCrosses:
2.27 = Godement cochains; DivisorClassesOnSurfacesOverFiniteFieldsPartIII: 2.27 = henselian local
cohomology), as CrystalsAndSyntomicWindowsPartVI does.

## Library checks (pins: Mathlib 9a422c5, Tau Ceti f98bd9c)

Read at the pin, file and line:

- Tau Ceti `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq` (RingTheory/PowerSeries/Matrix/Frobenius.lean:128):
  `A·σ(B) = B` for invertible `A` over `k⟦X⟧`, `σ` the `p^f`-power map, `k` algebraically closed of
  characteristic `p`, `f ≠ 0`. Its `1 × 1` case with `A = x⁻¹` gives `σ(y) = y·x`, and `z = σ(y)` solves
  `z = φ^n(z)·x` (computed: `φ^n(z) = y`, `y·x = σ(y) = z`).
- Tau Ceti `TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact`
  (AlgebraicGeometry/Cohomology/MayerVietoris.lean:124, namespace `TauCeti.AlgebraicGeometry.Scheme.Modules`),
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen` (same file :197,
  root namespace; hypotheses: quasi-coherent `M`, `U`, `V`, `U ⊓ V` affine, `U ⊔ V = ⊤`, `n ≥ 2`), the
  instance `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`
  (AlgebraicGeometry/Cohomology/Affine.lean:252), `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`
  (AlgebraicGeometry/Cohomology/Basic.lean:73), `AlgebraicGeometry.Scheme.Modules.eulerCharBelow`
  (AlgebraicGeometry/Cohomology/EulerCharacteristic.lean:114; `Σ_(i<n) (−1)^i finrank_k Hⁱ`, no finiteness
  built in). The triage's `TauCeti.AlgebraicGeometry.Scheme.Modules.eulerCharBelow` is a misnaming: the
  declaration is `_root_`; the README uses the root name.
- Mathlib `IsAlgClosed.exists_root`, `IsAlgClosed.exists_pow_nat_eq` (FieldTheory/IsAlgClosed/Basic.lean:78, 81);
  `IsSepClosed.exists_root_C_mul_X_pow_add_C_mul_X_add_C'` (FieldTheory/IsSepClosed.lean:115) needs
  `p ∣ n`, the characteristic-`p` special case, so the README cites the algebraically closed lemmas for the
  general first clause of 1.5(b). `CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact`
  (CategoryTheory/Sites/SheafCohomology/MayerVietoris.lean:138); `Opens.mayerVietorisSquare`
  (Topology/Sheaves/MayerVietoris.lean:58, root namespace `Opens`); `CategoryTheory.ShortComplex.SnakeInput`
  (Algebra/Homology/ShortComplex/SnakeLemma.lean:63); `AddCommGroup.primaryComponent` (the additive form
  of `CommGroup.primaryComponent`, GroupTheory/Torsion.lean:450); `AddSubgroup.index`
  (GroupTheory/Index.lean).
- `roadmaps resolve` on the README: Lean names found nowhere: none (it does not check names outside
  TauCetiRoadmap on this host; they were checked by hand above). Dotted mathematical notation of the
  filed text (`D.ar_v`, `E.G`, `E.p`, `c.condition`) is written `ar_v(D)`, `G_E`, `p_E`, `cond(c)` so that no
  code span reads as a Lean name.

## Formal library locators (OAI26lib, commit 25d68c0)

All 48 files were read through the sources service (cache-only fetches, no manifest change; the triage
read 28, the remaining twelve plus EtaleCohomology/HS.lean, SelmerComplexes/Selmer.lean and
SelmerComplexes/Condition.lean this run). Every filed locator holds at the file's own line numbers
(extraction label − 4); examples: Heights/NearZero.lean:19 (`NearZero`), SelmerComplexes/Sequence.lean:95
(`diffMap`), :134 (`low`), SelmerComplexes/ConditionMap.lean:145 (`boundary`), :161 (`cup_boundary`),
SelmerComplexes/Periodic.lean:19 (`coinv`, `d > 0` in its Lang hypothesis), SelmerComplexes/Package.lean:20
(`Package`), SelmerComplexes/Arithmetic.lean:17 (`Arithmetic`, with `Module.Finite ℤ f.Dη.ratPt`),
SelmerComplexes/Assembler.lean:83 (`Condition.assemble`), SelmerComplexes/Proof.lean:34–54 (the instance;
the sign `rw [cmp y E, ← map_neg]` at :53), SelmerFiltrations/Package.lean:22–39 (`Good`, `Package`),
SelmerFiltrations/MVCut.lean:117 (`mv_cut`), SelmerFiltrations/Euler.lean:90 (`lie_euler`),
SelmerFiltrations/Volume.lean:59 (`deep_volume`), SelmerFiltrations/SelmerFiltrations.lean:59
(`killed_end`), and the assembly file: HeightCalibration.functionBSD :313–317 (from NeronIdentity and
RigidTheory), Sel.Arithmetic.functionBSD :319–326 (five closed terms), Depth.Package.functionBSD :398–401
(from Neron.functionBSD, which takes DualTheory and Resolution.Available, :116–120), ShaOpen.functionBSD
:199–211 (Resolution.Available among its arguments), Flat.Theory.functionBSD :295–311,
RigidTheory.functionBSD :82–84 (no class argument). EtaleCohomology/HS.lean:70–75 defines the class `HS`
with two fields, `good` (every valid datum gives a good frame) and `qiso` (torsion stalks give a
quasi-isomorphism); (HS) of 1.4(b) is the first field, 1.23(b) the second. `HS.functionBSD` is used in the
assembly file but not defined there.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `ι_∞` | `T + T⁻²` | `ι_∞(T + T⁻²) = u⁻¹ + u²` | holds | witness in Conventions |
| Conventions: `φ = a⁻¹` | `p = 2`, `α³ = α + 1` in `𝔽_8` | `a(α) = α²`, `φ(α) = α⁴ = α² + α`, `a(α² + α) = α` | holds | witness in Conventions |
| Conventions: fibre sign | `f = 0 : 0 → ℤ` | `δ(1) = −1`; with `y ↦ (0, y)`: `+1` | holds | witness; 1.3, 3.11, 3.12 tied to it |
| 1.1 NearZero | `D.geo = 0`; constant `E₀ × 𝕋_p`, `P ≠ 0` | `z = 0` works; only `z` is the constant `P`, reduction `P ≠ 0` | holds / non-example | two Checks |
| 1.2(a), (b) | unit condition on `𝔾_m` | `H⁰(D) = 𝔽_p^×`; `loc(cT^i) = (i, −i)`; `coker = ℤ` via sum; `Pic G_p = 0`; `H¹(D) = ℤ`; one-end `Q` gives coker `0` | holds | Check; equivalent form `Δ = wide∘endPair` added (naturality) |
| 1.3(a) exactness | `A₁ = 0`, `A₂ = A₃ = 𝔾_m`, units vs all units | `0 → 0 → O_v^× → L_p^×` not exact; `H⁰(D₃) = G_p^×`, `H⁰(D₂) = 𝔽_p^×` | hypothesis needed | Check |
| 1.3(b) boundary | `u` restriction of a global `w` | `endPair(u) = 0`; `x − f(w) ∈ ker loc`, `b` lifts, `∂b = 0` | consistent | Check |
| 1.3(c) cup–boundary | sign chain | `wide(−∂_c z) = −∂(cup b) = −cup(∂b) = cup(wide endPair u)`; middle frame good by 2-of-3 | holds; needs `D₂` good, supplied by CSW VI §1.1(c) | route made explicit |
| 1.4(a) | series with `c_i` generating `𝔽_(p^(2^i))` | coefficients in no finite field: in `k_p((u))`, not in `L_p ⊗ k_p` | holds (periodic only) | Check |
| 1.4(b) (HS) direction | `σ = a` vs `φ` | `1 − a = −a(1 − φ)`: same kernel, image | statement independent | Check |
| 1.4(b) stalks | `Spec(L_p ⊗ k_p) → Spec L_p` | limit of finite étale maps, strict localisations equal | arrow bijective on stalks | added to route |
| 1.5(a) | `X = M = ℤ`, `f = φ = id` | `1 − φ^d = 0` not onto; `X/(1 − f)X = ℤ`, `2` not onto | Lang hypothesis needed | Check |
| 1.5(a) route | injectivity chain | `(1−φ)(nz − i y) = i(nx) − i(nx) = 0`; `z − φ^(nd)z = n(z − φ^d z) = 0` | holds | recomputed |
| 1.5(b) first clause | `a = b = 0` | `x^q = 0` only `0` | `a ≠ 0` needed | Check; general form via `IsAlgClosed` (not the char-`p` lemma) |
| 1.5(b) second clause | `p = 2`, `n = 1`, `x = α ∈ 𝔽_4∖𝔽_2` | `z = α²`: `φ(α²) = α`, `φ(z)·x = α² = z` | holds | Check |
| 1.5(c) | all units at the ends | `ord` `φ`-invariant onto `ℤ`; coinvariants map onto `ℤ`, `2` not onto | order `0` needed | Check |
| 1.23(a) goodness | `X = Spec κ`, `F = ℤ` | `Hⁱ(κ, ℤ) = ℤ, 0, ℚ/ℤ`; `W`: `ℤ, ℤ`; `H²(fibre hs) = ℚ` (via `ℚ`, `ℚ/ℤ` coefficients) | good, not qiso | Check |
| 1.23(b) | `F = ℤ/m` on `Spec κ` | `H¹(κ, ℤ/m) = ℤ/m = H¹(W)`, middle map `0` | qiso | Check |
| 2.6 | constant `E₀ × 𝕋_p`; `𝔾_m` | `A(𝕋_p) = E₀(𝔽_p) = A_η(K)`; `T + 1 ∉ G_p^×` | holds / Néron property needed | Checks |
| 2.7(a) orientation | zero family, `e = cT^i` | `ord ι_0 + ord ι_∞ = i − i = 0 = h`; with `ι_∞ = ι_0`: `2i` | ends opposite | Check |
| 2.7(a) (add) range | `C.geo_v = 0` | (add) only on `i_E`-image, forced by (toric) | consistent | Check |
| 2.8(a) | `t(a,b′) = a + 2b′` on `ℤ²` | strip `ℤ(−2, 1)` ≅ `Z₀`; lift `x = a + 2b′`, `y − i x = (−2b′, b′)` | holds | Check |
| 2.8(a) `v` onto | `v = 2`, `t = 2a + b′` | strip maps onto `2ℤ` only | hypothesis needed | Check |
| 2.8(c) | sign of `u_v` | `val(base(y − i u)) = val(base y) − ord u = 0` | holds | route |
| 2.24 | constant family, frame `cT^i` | `val_0 = i`, `val_∞ = −i`, sum `0 = h` on torsion | holds | Check (corrected a first draft that claimed both values `0`) |
| 2.24 (surjective) | `Pic G_p` | `G_p` principal, `Pic = 0`; `ℤ[√−5]` would have `Pic = ℤ/2` (ADOT §1.5 Check) | holds over the torus | route |
| 3.9(a) | `n = 1`; zero frame; `h = 1/2` | `frac_1 = 0`; all `0` a package; no integer `z` | holds / integrality enforced | Checks |
| 3.10 | constant family | `Ш(E₀ ⊗ K) = 0` (DIV-III §2.3 Check) so kernel `0` | consistent | Check |
| 3.10 route | `tip_v` vs `Spec K_v` | CSW VII §1.1(c): `G_p → K → K_v` is `ι_v`, so restrictions agree | holds | route |
| 3.11 sign | `+d` vs `−d`, `z = 1`, `n = 3` | `frac_3(1) = 1/3 ≠ 2/3 = frac_3(−1)`; `Splits(−d) ⇔ Splits(d)` | sign fixed by pairing clause only | Check |
| 3.12 calibration | `u = (T, 1)`; global unit `cT^i` | `1/n`; `endPair = 0`, sum `0`; with `ord_0 − ord_∞`: `frac_4(2) ≠ 0` | holds | Check |
| 3.12(b) classes | five classes | (HS) 1.23; Ш class DIV-III §2.3; (Rig) ASAM §A0.3; duality ADOT II §3.12(b) + ADOT §2.14 + (RE); calibration 2.24 | T2 (2.24) | status stated |
| 4.13 exponent | `j = 0` | `(2·0 − 1)d = 0` (natural subtraction): junk, statement is "for large `j`" | harmless | Conventions note |
| 4.13 order | `E₀ : y² = x³ − x` over `𝔽_3` | `#E₀(𝔽_3) = 4`, `vol = 4/3`, `volume = 3·16/9 = 16/3`, `16/3·3^(2j−1) = 16·3^(2j−2) = (4·3^(j−1))²` | holds | Check |
| 4.14(b) | `𝔾_m` over `𝔽_p[[u]]` | index `p − 1`; `((p − 1)/p)·p = p − 1` | holds | Check (reading `#G(κ′)`) |
| 4.14(d) | `𝔾_a`, grid `u⁻¹`, gap `1` | `j ≥ 4`: both indices `p^(j+1)`, `v = 1`; `j = 2`: `p²` vs `p³` | `3c < j` needed | Checks |
| 4.15(a) | `d = 2` on `ℤ`, `Q = ℤ/2` | `1·2 = 2·1` | holds | Check |
| 4.15(b) | `ℙ¹_κ`, `O`, `P = κ`, `Q = 0` | `#κ^χ = #κ`, `χ = 1`; with `P = 0` not a cut (kernel `κ`) | holds / injectivity needed | Checks |
| 4.16 | constant family, `d = 1` | `p^1·p^(2j−1) = p^(2j) = p^j·p^j` | holds | Check |
| 4.17 | constant family | `vol_v·#Q_v(j) = (4/3)·3^j = 4·3^(j−1)` | holds | Check |
| 4.18(b) | `n = p` | `p·level(l) ⊂ level(2l)`; `x ↦ x^p` on `1 + u^l k[[u]]` | not onto: `n` prime to `p` needed | Check |
| 4.19(b) | constant family | `P ≠ 0` constant not trivial mod `u`; `ker loc = 0` | holds | Check |
| 4.20 room | `K₀ n⁴ ≤ 2^n`, `s₀ = ⌊√m⌋`, `m < (s₀+1)²` | `C m² + c ≤ (C + c)(s₀+1)⁴ ≤ 2^r` | holds | recomputed |
| 4.20 kill | `ℓ = 2, p = 3, N₁ = 12`; `ℓ = p = 2, N₁ = 3, r = 3` | `2^(v_2 12) = 4`; `2^(3+0) = 8`, attained | holds | Checks |
| 4.21(b) | which clauses of NMH §2.2(b) | only clause (4) (DVR points), proved there with no hypothesis; (2) quasi-projectivity unused | no class needed | stated |
| 4.25 | constant family, any `γ` | index `4·3^(j−1)` for every admissible `γ` (4.14(d)) | slack-independent | Check |
| Context (1.5(b), 4.14, 4.15) | hypotheses in scope | `k_p` algebraically closed of char `p`; `κ` finite; `S` separated, `G` smooth; `M` quasi-coherent, affine intersection | stated in each statement | — |
| Duplication (4.15(b)) | Tau Ceti MV | the sequence and the vanishing are library; the counting form is not | cite + state the count | "Already in the library" paragraph |

## Notions moved down from later roadmaps

None. The goodness of étale frames over a finite field on Godement cochains (1.23) is stated here because
CrystalsAndSyntomicWindowsPartVI, earlier in the family, leaves it to the section that
DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds to GaloisActionOnEtaleCohomology, which states it in
derived form; the frame form is this roadmap's translation through the Godement section of
RankGapsOnThickCrosses. Nothing is taken from a later roadmap.

## Proposed Part IIs

None.

## Gaps (planned supplier additions)

- `nm-connected-neron-localization-open-curve` → NeronModelsAndSemistableAbelianVarieties, Layer 6:
  interfaces for modularity and finiteness (a new section at its end, after the section
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds there). This is the filed addition of §10's Needs,
  carried as filed. Its abelian-scheme clause (d) is the case 3.10 uses, which
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(b) also states; its new content is clauses (a)–(c)
  for the identity component `M⁰`. Its id is not fixed here: NeronModelsAndSemistableAbelianVarieties
  §6.16 is claimed by DivisorClassesOnSurfacesOverFiniteFieldsPartIII's pull request.

## Ownership and duplication

- `roadmaps grep -i --fixed --readme-only` over main and the 550 open roadmap pull requests, one phrase per
  call: "arithmetic package" (only ArakelovGeometryAndAbelianHeights, an unrelated package of a
  principally polarized abelian variety), "height calibration", "deep condition", "local conditions at
  the two ends", "Selmer frame", "counting with a cut", "Lang's theorem for the units", "congruence cell",
  "local orders at the two ends": no match outside the family; "coinvariants", "unit condition",
  "low-degree sequence", "Mayer–Vietoris", "leading-term", "Hochschild–Serre": generic uses only
  (SchemeAndStackFoundations §2.15, ArithmeticGaloisDuality §R02.2.2, AlgebraicKTheory and others), none
  stating this roadmap's objects. The family's designs (CrystalsAndSyntomicWindowsPartVI and VII,
  AbelianDualityOnTori, NeronModelsAndHeights) name this part as the owner of the arithmetic of sound
  conditions, heights at the ends, and the indices, volumes and killing bounds of deep conditions.
- `roadmaps overlaps FunctionFieldLeadingTermsPartII`: "no roadmap FunctionFieldLeadingTermsPartII on main
  or in an open roadmap pull request" (the roadmap is not yet a pull request), so there is no second copy,
  no dropped id and no other pull request changing it.
- No declaration of a `Suggested.lean` is named at this stage; the README's backticked names are library
  declarations only.

## Sources

- Read: OAI26lib (48 files at commit 25d68c0), OAI26TCD (paper.pdf, printed pages read from the running
  heads: §1.2 p. 2; §13.1 p. 62; Definition 13.3 p. 63; §13.2.1 and Definition 13.5 p. 64; Definition 13.6,
  Lemma 13.7 p. 65; its proof pp. 65–67; §13.3 pp. 67–69; §13.4 p. 69; §13.4.1 p. 70; checked at OAI26TCD
  lines 3072–3507), MilneADT (III, Proposition 9.2 at p. 295, MilneADT line 10583).
- Could not read: none. `needs-references.toml` is not written.
- Classical facts are cited to their homes in the tree (Lang's theorem: ReductiveGroupsPartII §RG2.3.7 and
  S. Lang 1956 through it; Néron models: NeronModelsAndSemistableAbelianVarieties after
  Bosch–Lütkebohmert–Raynaud; the Hochschild–Serre fibre sequence over a finite field: the GAEC section
  with its sources; the Néron–Tate pairing by Néron models: NeronModelsAndHeightsPartII's addition with
  Milne ADT III, C.12, and Conrad) and to Milne ADT for the addition. Taken to be new with the formal
  library OAI26lib: Selmer frames of conditions at the two ends, height calibrations, bands and strips,
  the arithmetic package, the assembler, deep local conditions with their indices, the cut count of the
  Lie bundle, volumes and killing bounds; 1.5(b) second clause is Lang's theorem for the pro-algebraic
  units of `k_p[[u]]`.

## Dependency check

```
candidate: FunctionFieldLeadingTermsPartII is not in the merge order yet; checked as if placed after CrystalsAndSyntomicWindows (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1076 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. TransferToTheTorus, CrystalsAndSyntomicWindowsPartVI and VII,
AbelianDualityOnTori and its Part II, FunctionFieldLeadingTerms and NeronModelsAndHeightsPartII are not in
the merge order (board designs or triage), so the check places this roadmap after its last listed supplier;
the intake must place it after all of them.

## Sections check

On the content checkout (main 8504ffb): 77 findings, every one
`UNRESOLVED: … <Supplier> §<id>: no roadmap has that name` for the board-only family suppliers
(CrystalsAndSyntomicWindowsPartVII 19, NeronModelsAndHeights 12, CrystalsAndSyntomicWindowsPartVI 12, AbelianDualityOnTori 11, FunctionFieldLeadingTerms 7, AbelianDualityAndLifting 5, TransferToTheTorus 4, NeronModelsAndHeightsPartII 3, CrystalsAndSyntomicWindows 3, AbelianDualityOnToriPartII 1); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; DivisorClassesOnSurfacesOverFiniteFieldsPartIII
was read at #8864 f01f9a3 and resolves; the layer-form citations of SchemeAndStackFoundations Layer 2,
GaloisActionOnEtaleCohomology Layer 2, HeightsRationalPointsAndObstructions Layer 1 and
NeronModelsAndSemistableAbelianVarieties Layers 1 and 6 resolve.

Sequencing proof: a `git clone --shared` of the content checkout with the nine family design READMEs
(the heads in the table above) committed as `TauCetiRoadmap/<Name>/README.md` with a minimal
`metadata.toml` (commit 6d68b90): **4 findings**, all
`UNRESOLVED: … TransferToTheTorus §1.1: no roadmap has that name` (lines 170, 455, 509, 652), the one
supplier with no design anywhere. No CYCLE with the family designs present. Negative control on the same
clone, with a bogus `CrystalsAndSyntomicWindowsPartVII §§1.1, 2.2 and 2.97` on the *Needs:* line of 4.16:
5 findings, the four of TransferToTheTorus and
`UNRESOLVED: … CrystalsAndSyntomicWindowsPartVII §2.97: not in the README` (run on the README before its
last wording changes; the citations of the *Needs:* lines were the same). So the clone reads the family's
ids, and the four TransferToTheTorus citations are the only sequencing edges left: that roadmap has a
triage on the board and no design, and its brief fixes §1.1 for the filed `§1(a)` (families).

## Other checks

- Design-lane scans on the README (`scan_latex`, `scan_tex_residue`, `scan_pr_numbers`,
  `scan_private_paths`, `scan_layer_ids`, `scan_target_ids`, `scan_long_fences`, `scan_process_residue`): 0
  hits each.
- `validate_plan`: `[]`. Plan DFS over `target:` prerequisites: no missing target, no cycle.
- `sources check`: 0 problems.

## Filed text

| Filed | In the design | Row |
|---|---|---|
| Scope, statuses, notation | Summary, Conventions (numbering, statuses T1/T2, "proved in the collection's Lean development", "given" a class) | reworded |
| Taken from other parts | Conventions and Exact supplier contracts, by plan ids (table above) | reworded; ids followed to their names (see below) |
| §1 NearZero | 1.1 | reworded |
| §2 low-degree sequence | 1.2 | reworded (+ equivalent form of `Δ`) |
| §3 maps, boundary, cup | 1.3 | reworded (groups renamed `A₁, A₂, A₃`) |
| §4 tensor, compact goodness | 1.4 | reworded; "the Hochschild–Serre class" is the named statement (HS), its status "T1 given (HS)" kept |
| §5 unit condition | 1.5 | reworded; the second clause of (b) cites Tau Ceti (the filed coefficient recursion is recorded as the library's route); first clause cites Mathlib |
| §6 rational points | 2.6 | reworded |
| §7 calibrations and the class | 2.7(a)–(c) | reworded; the instance recorded as filed (status kept: the collection's, not restated as a theorem in 2.7) |
| §8 bands, strips, lifts | 2.8 | reworded (`p`, `D` of the band renamed `π`, `Z₀`) |
| §9 package and class | 3.9 | same (reworded) |
| §10 Ш from the frame | 3.10(a) | reworded; status "T1 given the class on Ш" kept |
| §10 Needs, the addition to NM §6.4b | NeronModelsAndSemistableAbelianVarieties Layer 6 (new section), Exact supplier contracts | moved (to the supplier contracts, as a planned addition; route as filed) |
| §11 assembler | 3.11 | reworded |
| §12 instance | 3.12(a) | reworded; "T1 given the five classes", closed term recorded |
| §13 good depths, depth package | 4.13 | same (reworded) |
| §14 index of a deep cell | 4.14 | reworded (`Cost` made explicit) |
| §15 counting with a cut | 4.15 | reworded (`p`, `q` of the cut renamed `r`, `s`); the filed Mathlib files and Tau Ceti instance cited, with the Tau Ceti Mayer–Vietoris declaration they feed |
| §16 Euler characteristic | 4.16 | reworded |
| §17 volume | 4.17 | reworded; "given the class of Néron models" kept |
| §18 soundness, bijectivity | 4.18 | reworded |
| §19 near zero, torsion-free | 4.19 | reworded |
| §20 killing | 4.20 | reworded; "given the class of Néron models" kept |
| §21 instance | 4.21(a) | reworded; (R₀) cited at ResolutionInPositiveCharacteristic §8.1 (filed "§3", a slip) |
| §22 the manuscript | Provenance section | moved (comparison in prose; page locators for the filed text's line numbers) |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References, sources.toml | same keys |

Names followed: "DIV-III §3(b) (the class on Ш)" → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3;
"DIV-III §9 Needs, GAEC §2.5 addition" → the section DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds to
GaloisActionOnEtaleCohomology Layer 2 (numbered §2.7 there); "function-field paragraph of DIV-III §4
Needs" → the section it adds to NeronModelsAndSemistableAbelianVarieties Layer 6 (§6.16 there); "SSF
§2.15 addition written there" → its henselian section of SchemeAndStackFoundations Layer 2; "HRPO §1.11a"
→ the section NeronModelsAndHeightsPartII adds to HeightsRationalPointsAndObstructions Layer 1;
"AbelianDualityOnTori §5(a) … §9(e)" → its §§1.5, 2.6, 2.8, 3.9; "Part I §§17(b), 18(b)–(d)" →
FunctionFieldLeadingTerms §§5.17, 5.18; "AbelianDualityAndLifting §6, §1(g), §4" → its §§3.6, 1.1(g), 2.4;
"NeronModelsAndHeights §§1, 2(a), 2(b), 3(c), 4(c)" → its §§1.1, 2.2(a), 2.2(b), 2.3(c), 3.4(c);
"NeronModelsAndHeightsPartII §3(b)" → its §3.3(b); "TransferToTheTorus §1(a)" → its §1.1;
"CrystalsAndSyntomicWindowsPartVII §1(x), §2(x), §3(x)" → its §1.1, §2.2, §2.3; "CrystalsAndSyntomicWindowsPartVI
§1(x)" → its §1.1. Each follows the text to the id its plan gives it; none is re-pointed to another
roadmap.

## Beyond the filed text

- 1.23: (HS) proved for Godement frames, with the torsion-coefficient quasi-isomorphism, and goodness of
  every compact frame on the torus with no hypothesis.
- 2.24: the height calibration class proved ((surjective) T1; (exists) T2 through NeronModelsAndHeightsPartII's
  addition (5)(a), (e)).
- 3.10(b), 3.12(b), 4.21(b): the filed statements without their class arguments; 3.12(b) is T2 at the
  calibration step and uses AbelianDualityOnToriPartII §3.12(b) with the top class
  (AbelianDualityOnTori §2.14) and (RE).
- 4.25: deep conditions and the depth package for every admissible slack.
- 1.2: the equivalent form `Δ([y]) = wide_D(endPair y)`.
- Checks and worked examples throughout (constant elliptic curve `y² = x³ − x` over `𝔽_3`, `𝔾_a` with the
  grid `u⁻¹`, the two charts of `ℙ¹_κ`, the unit condition on `𝔾_m`).
- The manuscript's page locators (the filed text gives lines of its own copy).

## Doubts about the filed text

- Filed §21: "(R₀) (ResolutionInPositiveCharacteristic §3)". At ResolutionInPositiveCharacteristic's
  pull-request head, (R₀)_k is §8.1 (its §3 is *Subspaces of a function field*); corrected as a plain slip
  to §8.1, with DivisorClassesOnSurfacesOverFiniteFields §10.6 beside it.
- Filed §5(b) cites "ReductiveGroupsPartII §RG2.3.7, its form for pro-algebraic groups" as known; the
  Tau Ceti declaration `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq` proves the needed case at
  the pin, so the route cites it, with §RG2.3.7 kept as the known statement.
- Filed §10 Needs: the addition's last clause is what §10 uses, and
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(b) already states it; the addition is still carried
  as filed (its connected-component clauses are new).
- `HS.functionBSD` (the closed term of the Hochschild–Serre class that the filed §12 says is "the known
  side's term") is used in the assembly file but not defined in the files this design read; the status of
  §12 is kept as filed.
