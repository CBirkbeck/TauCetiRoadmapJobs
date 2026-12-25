Verdict: part-ii
Name: FunctionFieldLeadingTermsPartII
Base: FunctionFieldLeadingTerms
Owner: none

# Function-field leading terms, Part II: Selmer conditions over the torus, heights as local orders at the two ends, the arithmetic package of a sound condition, and deep local conditions with their volumes

## Scope

FunctionFieldLeadingTerms (FFLT) is filed as four board targets, one per part: Part I (#45410),
Part II (#45411, this entry), Part III (#45412) and Part IV (#45413). Part I was triaged as a new
roadmap (verdict `design`, board PR #45647). This part continues it in the same direction:

- it uses Part I's goodness of fibres of good frames (filed §17(b)) and the wide map of a condition
  (filed §18(b)–(d));
- it adds the arithmetic of a Selmer condition of an abelian scheme over the torus
  `𝕋 = Spec 𝔽_p[t, t⁻¹]` with local conditions at the two ends `0`, `∞`;
- Part III takes from it the class of the arithmetic package and the class of deep local
  conditions (Consumers).

So the new roadmap is "FunctionFieldLeadingTerms, Part II: Selmer conditions over the torus, heights
as local orders at the two ends, the arithmetic package of a sound condition, and deep local
conditions with their volumes". Parts III and IV are other mathematics (window traces at `p` and the
probe calculus; Euler products, the sign and the statement over every base). They cite this part by
filed `§N(x)`, so they are consumers and are not merged here. No other open target or design plans
this theory (report, §1).

Like its siblings (FFLT I, CrystalsAndSyntomicWindowsPartVI and VII, AbelianDualityOnTori I and II,
NeronModelsAndHeights I and II, TransferToTheTorus, all triaged on this board), it restates
statements of the formal library OAI26lib in the shape that library gives them, each with a route
through the tree.

**What this part owns.** Filed `§N` becomes the section with minor id `N`, the layer as major, clause
letters kept: Layer 1 1.1–1.5, Layer 2 2.6–2.8, Layer 3 3.9–3.12, Layer 4 4.13–4.21, Layer 5 5.22.
So `§9(b)` = 3.9(b) and `§13(b)` = 4.13(b). Consumers cite filed §§7, 9, 12, 13(a), 13(b), 21, so this
map must survive the design and the README's Conventions must print it.

- **Layer 1, Selmer conditions over the torus (filed §§1–5).**
  - 1.1: the predicate NearZero for a condition on a family (geometric local points that extend over
    `k[[u]]` into the Néron model and specialise to the zero section).
  - 1.2: the low-degree sequence of a condition,
    `0 → H⁰(D) → A(𝕋) → Q(D) → H¹(D) → ker H¹(diffMap) → 0`, with its boundary.
  - 1.3: maps of conditions, exact triples of conditions, the boundary formula (b) and the identity
    of cup against boundary (c).
  - 1.4: (a) `k[t, t⁻¹] = G_p ⊗_𝔽p k` and `L^g = L ⊗_𝔽p k`; (b) goodness of every compact frame,
    given the Hochschild–Serre class.
  - 1.5: (a) the coinvariants lemma; (b) Lang for units of `k[[u]]`; (c) the unit condition on `GM`
    is sound.
- **Layer 2, heights as local orders at the two ends (filed §§6–8).**
  - 2.6: rational points of a family, `A(𝕋) ≅ Aη(K)` and `D(𝕋) ≅ Dη(K)`.
  - 2.7: calibrations of a skein and the height calibration class (definitions; the instance is the
    collection's, recorded).
  - 2.8: bands and strips; the condition of a calibration; local lifts.
- **Layer 3, the arithmetic package (filed §§9–12).**
  - 3.9: (a) the package for a frame (goodness, vanishing outside `[0, 2]`, torsion-free `H⁰`, the
    four-term exactness, a dual with `Splits`, the height-equals-cup clause); (b) the class of the
    arithmetic package. Headline (class).
  - 3.10: `ker H¹(diffMap) ≅ Ш(Aη)`.
  - 3.11: the assembler.
  - 3.12: the instance of 3.9(b). Headline (instance).
- **Layer 4, deep local conditions (filed §§13–21).**
  - 4.13: (a) good depths; (b) the depth package, a class. Headline (class).
  - 4.14: indices of congruence levels and congruence cells of a smooth group over `κ[[u]]`.
  - 4.15: (a) counting with a cut; (b) the Euler characteristic from a two-chart cut.
  - 4.16: the Euler characteristic of the Lie bundle against the windows at the two ends.
  - 4.17: volumes of the deep conditions.
  - 4.18: soundness, and bijectivity of `n` prime to `p` on the geometric groups.
  - 4.19: near zero and torsion-free kernel.
  - 4.20: killing at depth `C·m²`.
  - 4.21: the instance of 4.13(b). Headline (instance).
- **Layer 5, the manuscript (filed §22).** 5.22, a comparison in prose.
- **General forms G1–G5** (Final targets), beside the filed statements.
- **One recorded addition**, the residue of the filed addition to
  NeronModelsAndSemistableAbelianVarieties §6.4b (Suppliers); §10 itself needs none of it.

The filed layers follow the dependencies and are named by their mathematics. Layer 4 uses nothing
of Layer 3, and 4.14–4.15 are general algebra and geometry (any finite field, any smooth group, any
scheme covered by two affine opens). The design may move them into a layer of their own before the
deep conditions if it keeps the minor ids.

**Boundaries.** Each item is imported by name and id and never planned again. While a supplier is
board-only, use the ids its triage fixed (filed `§N(x)` = minor id `N`, clause kept) and re-read them
at design time.

| Filed | Use |
|---|---|
| "CrystalsAndSyntomicWindowsPartVI §1(a)–(c), (g)–(j)" (frames, cup, conditions, the frame of a condition, the compact frame, `endPair`, `Q(D)`, `loc`, the low-degree lemma and its form for a cospan) | CSW VI 1.1(a)–(c), (g)–(j) (DESIGN #45610) |
| "CrystalsAndSyntomicWindowsPartVII §1(c), (e), (f), (g), (h); §2(c), (e), (f); §3(a)–(e)" | CSW VII 1.1(c), (e)–(h); 2.2(c), (e), (f); 2.3(a)–(e) (DESIGN #45615) |
| "the addition at NM §2.6" (congruence filtration of a smooth group) | CSW VII's addition at NeronModelsAndSemistableAbelianVarieties §2.6; reached through CSW VII 2.2(f), not cited directly |
| "AbelianDualityOnTori §5(a), §5(c), §6(b), §8(a), §9(e)" | ADOT 1.5(a), 1.5(c), 2.6(b), 2.8(a), 3.9(e) (DESIGN #45616) |
| "instance in AbelianDualityOnToriPartII" | ADOT II 3.9 (the filed instance) and its G2 (no class argument) (TARGET #45409, board PR #45645) |
| "Part I §17(b), §18(b)–(d)" | FunctionFieldLeadingTerms 5.17(b), 5.18(b)–(d) |
| "AbelianDualityAndLifting §6 (biextensions, skeins (d), (c) given (Rig)), §1(g), §4, Addition 8" | ADL 3.6(a)–(d), 3.6(c) with (Rig) from its paragraph on instance arguments, 1.1(g), 2.4, Addition 8 (home SchemeAndStackFoundations §3.8) (DESIGN #45481) |
| "NeronModelsAndHeights §1(a), (b), §2(a), §2(b), §3(c), §4(c), addition (A3)" | NMH 1.1(a), (b), 2.2(a), 2.2(b), 2.3(c), 3.4(c), (A3) (DESIGN #45513) |
| "NeronModelsAndHeightsPartII §3(b)" (IsHeight); "addition (5) … clause (e)" | NMH II 3.3(b) (DESIGN #45529); its addition (5)(e) at HeightsRationalPointsAndObstructions §1.11a, in the "Known" paragraph of 2.7 only |
| "TransferToTheTorus §1(a)" (families) | TTT 1.1 (DESIGN #45527) |
| "DIV-III §§1–2" (bases, Ш, its sheaves); "Ш(Aη) as in DIV-III §2(d)"; DIV-III §1 in 4.14(a) | DivisorClassesOnSurfacesOverFiniteFieldsPartIII 1.1 (bases, windows, finiteness of points over finite local rings) and 1.2 (the sheaf `A_s`, `Ш(A/K)`, (a) global sections, (e) comparison with DIV §4.2) |
| "the class on Ш (DIV-III §3(b))" | DIV-III 2.3, a theorem there; 3.10 uses its window clause 2.3(b) |
| "the Hochschild–Serre class (DIV-III §9 Needs, GAEC §2.5 addition, first clause)" | DIV-III's addition GaloisActionOnEtaleCohomology §2.7(a), the Frobenius fibre sequence; cite as "GaloisActionOnEtaleCohomology Layer 2" on Needs lines until applied |
| "the function-field paragraph of DIV-III §4 Needs" (localization over a Dedekind scheme of finite type over ℤ) | DIV-III's addition NeronModelsAndSemistableAbelianVarieties §6.16; cite as "NeronModelsAndSemistableAbelianVarieties Layer 6" on Needs lines |
| "the SSF §2.15 addition written there" (classes trivial at `Spec κ(v)` iff on `Spec O^h_v`) | DIV-III's addition SchemeAndStackFoundations §2.27; cite as "SchemeAndStackFoundations Layer 2" on Needs lines |
| "(R₀) (ResolutionInPositiveCharacteristic §3)" | provenance only: an argument of the Lean's closed terms (DIV §10.6, RPC §8.1, as the NMH triage records) |
| "ASM:n–m", "SC/…", "SF/…", "H/…" | OAI26lib files at commit 25d68c0, by the files' own line numbers (all checked; report, §4) |
| manuscript "l.n" | printed pages of OAI26TCD (C9) |

- Not here: frames, cup and the low-degree lemma themselves (CSW VI); the deep condition, congruence
  cells, levels, disks, matching and the tail hypothesis (CSW VII); the duality class and its proof
  (ADOT I, II); IsHeight, regulators and the height pairing by Néron models (NMH II and its addition
  (5)); Néron models, identity models and volumes (NMH); families (TTT); Ш and its window clause
  (DIV-III); the use of the two packages (FFLT III).
- Comparisons only, as filed: SelmerIwasawaCohomology §2.21 and ArithmeticGaloisDuality §D7.7
  (Selmer complexes as mapping fibres over number fields); GrossZagierAndArithmeticHeights §1.1 (the
  Poincaré height pairing over number fields); HeightsRationalPointsAndObstructions §§0.10, 1.11.

**What the pinned libraries and the tree already state.** These sections keep their ids (consumers
or later sections cite them), but their routes become citations:

- 1.5(b), second clause: Tau Ceti `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`
  (RingTheory/PowerSeries/Matrix/Frobenius.lean), Lang's theorem over `k⟦X⟧` for invertible matrices
  with `σ` the `p^n`-power Frobenius on coefficients. Its `1 × 1` case with `A = x⁻¹` gives a unit `y`
  with `σ(y) = x·y`; then `z = σ(y)` has order 0 and `z = φ^n(z)·x`. The first clause is Mathlib
  `IsSepClosed.exists_root_C_mul_X_pow_add_C_mul_X_add_C'` (for `b ≠ 0`) with
  `IsAlgClosed.exists_pow_nat_eq` (for `b = 0`). The filed coefficient recursion is that file's own
  proof.
- 1.2(a), second clause: DIV-III 1.2(a) (global sections of `A_s` are the morphisms), once CSW VI's
  pocket complexes compute `H⁰`. 1.2(b) is CSW VI 1.1(j) in its form for a cospan, whose hypotheses
  CSW VI already checks for `U × ∏ D_v → ∏ L_v`. 1.2 is the instance at the frame of a condition, with
  the identification of the boundary by end classes.
- 1.4(b): GaloisActionOnEtaleCohomology §2.7(a) (DIV-III's addition) gives the global and end frames
  good after reduction modulo every `m ≥ 1`, which is goodness; then FFLT 5.17(b). This is G1.
- 2.6: NeronModelsAndSemistableAbelianVarieties §1.10 (étale base change, here along the open
  immersion `𝕋 → ℙ¹`) makes the restriction of `N` the Néron model of `Aη` over `𝕋`; §1.1's mapping
  property with `R = 𝕋` gives the bijection.
- 3.10: DIV-III 2.3(b), for the window `𝕋` of `ℙ¹_𝔽p` and the abelian scheme `A`, with CSW VII
  1.1(c) for the completed local fields at the ends. This is G2.
- 4.15(b): Tau Ceti `TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact`,
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen`, the instance
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` (as filed) and
  `TauCeti.AlgebraicGeometry.Scheme.Modules.eulerCharBelow` with
  `TauCeti.AlgebraicGeometry.Scheme.Modules.finrank_cohomology_zero_sub_one_eq_add`. These are the
  Mayer–Vietoris sequence for sheaves of modules on a scheme and the Euler characteristic over a field;
  the filed Mathlib files (CategoryTheory/Sites/SheafCohomology/MayerVietoris.lean,
  Topology/Sheaves/MayerVietoris.lean) exist but are the general site forms.

**Corrections for the design** (each checked; report, §§3–5):

- C1, stale ids: use the table above. In particular the filed "class on Ш" is a theorem in the tree
  (DIV-III 2.3), and the filed "Hochschild–Serre class" is DIV-III's addition GAEC §2.7(a). Neither
  is a class of any roadmap. The design keeps the filed statements "given the class" as the Lean has
  them and adds G1, G2.
- C2, the addition to NM §6.4b (filed §10 Needs). The case §10 uses, an abelian scheme over an open
  `U`, is DIV-III 2.3(b) (injective `H¹(U, G) → H¹(K, A)` with image the classes trivial at the places
  of `U`, and `Ш` the classes trivial at the places outside `U`), with DIV-III's NM §6.16 under it.
  Cite those. §10 needs nothing else, so no Needs line of 3.10 names the addition. Only the
  connected-Néron-model clauses remain (Suppliers).
- C3, the Lean's sign. The package's dual is `−d` transported along `ratD` (SC/Proof.lean:53, the
  rewrite with `map_neg`). Keep the filed sign. It rests on CSW VI's connecting map `y ↦ (0, −y)` and
  on "no sign" in `δ(cup x) = cup(δ x)`.
- C4, homonyms in the family. Qualify each at first use:
  - "package": the arithmetic package (3.9) and the depth package (4.13) against CSW IV's packages of
    a model (3.4(e)), which CSW VI and VII use;
  - "band", "strip": 2.8 against CSW VII's bands and rows (3.5);
  - "calibration": the height calibrations of 2.7 against ADOT's calibrated trace (3.9, 3.11);
  - "near zero": 1.1 against CSW III's points near zero (1.2, jets, tiny and faint points);
  - "good": good frames (CSW VI) against good depths (4.13(a));
  - "cell": CSW VII's congruence cells against FFLT I's two cells; "window": the torus window
    (NMH), CSW VI's window, and the window coefficients `−j < i < j` of 4.16.
- C5, the choice of slack. `slack_v` is a choice (CSW VII 1.1(g), its C4). The depth package is about
  that choice. G5 states it for every admissible pair of slacks, as CSW VII's G1 does for the tails.
- C6, 2.7's instance is the collection's, given the class of identity models (NMH 2.3(c)) and (Rig)
  (ASM:313–317). The filing records the Lean's route and does not restate it. Its known form is NMH
  II's addition (5)(e). Keep 2.7 as definitions and the class, and write the instance as a recorded
  route (T2), not as a theorem of this part.
- C7, 1.5(b) and 4.15(b): the routes become citations (above).
- C8, 4.14(b): `[Tan : u·Tan] = #Lie G(κ′)`, so the filed formula reads
  `[G(κ[[u]]) : level_1] = #G(κ′)`. State the filed form (the consumers' `localVolume` is written
  with it) and add this reading as a Check.
- C9, manuscript locators. The filed "l." numbers are lines of the filer's text. Cite printed pages:
  §1.2 and (1.1) p. 2; §13.1 p. 62; §13.2 and Definition 13.3 p. 63; §13.2.1 and Definition 13.5
  p. 64; Definition 13.6 and Lemma 13.7 p. 65; the proof of Lemma 13.7 pp. 65–67 (the torsion of
  `W¹`, the locally trivial group, the pairing by the extended Poincaré biextension and the height as
  a degree, p. 65; integral duality, p. 66); §13.3 pp. 67–69; §13.4 pp. 69–70; §13.4.1 p. 70.

**Statuses as filed.**

- T1: the route is complete from Mathlib, the cited roadmaps and parts, the addition, and earlier
  sections. T2: the statement is exact and the route outlines the Lean's steps.
- 1.1, 2.7, 3.9, 4.13(a), (b): definitions and classes. 1.2–1.5, 2.6, 2.8, 3.11: T1. 1.4(b): T1 given
  the Hochschild–Serre class. 3.10: T1 given the class on Ш (G2: T1 with no class). 3.12: T1 given
  five classes. 4.14, 4.16–4.18: T1 given the cited statements. 4.15: (a) T1, (b) T1 given the cited
  statements. 4.17, 4.20, 4.21: T1 given the class of Néron models.
- "Proved in the collection's Lean development" only for declarations with closed terms in OAI26lib
  Assembly/BirchSwinnertonDyer.lean. The library works on its own étale site and with its own groups
  (`AGp`), families and Néron models in universe 0. T1 routes prove statements for the tree's objects
  and reach the library's only through DIV-II 1.1's identifications, which nothing proves. The
  statuses must say so, as in the siblings.

## Final targets

Locators are files of OAI26lib at commit 25d68c0, folder lean/OAI/AlgebraicGeometry/FunctionFieldBSD
(SC = SelmerComplexes, SF = SelmerFiltrations, H = Heights, LS = LaurentSeries, ASM =
Assembly/BirchSwinnertonDyer.lean). Line numbers are the files' own. Every filed locator in the 28
files read was checked and is exact (report, §4). The filed locators in the other twelve files
(Heights/Mapping and CalibrationProof, SelmerComplexes/Fixed and Units, CompactSupportDuality/Pic,
GlobalFunctionFields/LineLocal, LaurentSeries/Window, SelmerFiltrations/ROT, ChartGlue, Chart, Depth
and Grid) are for the design to check; CSW VII's triage read Fixed, LineLocal, Depth and Grid.

**As filed (the library's shape).**

1. *The class of the arithmetic package (3.9(b), headline; SC/Arithmetic.lean:17–23; the package
   SC/Package.lean:20–41).*
   - Hypotheses: `p` prime; `f` a family over the torus window (TTT 1.1); `h : Aη(K) × Dη(K) → ℚ`
     biadditive with IsHeight for `(Aη, Dη, Pη)` (NMH II 3.3(b)); `Dη(K)` finitely generated; `D` a
     condition on `f.A` (CSW VI 1.1(g)) that is sound, satisfies NearZero (1.1), and has torsion-free
     kernel of `loc : A(𝕋) → Q(D)`.
   - Conclusion: there is a package (3.9(a)) for `(D.frame, h, Q(D), Ш(Aη))`, with `X = Aη(K)`,
     `Y = Dη(K)` and `Ш(Aη)` of DIV-III 1.2.
   - The package: `D.frame` good; `Hⁱ(ar) = 0` for `i < 0` and `i > 2`; `H⁰(ar)` torsion-free; `inc`
     injective, exactness at `X`, `Q`, `H¹(ar)`, `out` onto; `dual : H²(ar) → Hom(Y, ℚ/ℤ)` with
     `Splits` (ADOT 2.6(b)); for every `b ∈ H⁰(ar)` and `y ∈ Y` an integer `z` with `h(inc b, y) = z`
     and `dual(cup_n b)(y) = frac_n(z)` for every `n > 0`.
2. *Its instance (3.12; SC/Proof.lean:34–54; closed term ASM:319–326).* Given the height calibration
   class (2.7), the class on Ш (DIV-III 2.3), the Hochschild–Serre class (GAEC §2.7(a)), (Rig) (ADL)
   and the duality class (ADOT 3.9(e)), the class of the arithmetic package holds. Route as filed,
   steps (1)–(5): goodness (1.4(b), FFLT 5.18(c), 1.5(c)); a biextension with `B.pic = P` (ADL
   3.6(c)); the duality class with 2.6; 3.10; the assembler 3.11 with `a = ratA`, `e = ratD`, a
   calibration, a lift of `inc b` along a skein, the local lifts 2.8(c), the exact triple
   `(units, c.condition, D)` (2.8(b)) and 1.3(c) for `GM`. The sign: the dual is `−d` along `ratD`.
3. *The depth package (4.13(b), headline; SF/Package.lean:22–39).*
   - Setting: `f` a family over the torus window, `d ∈ ℕ`, `b` a basis of the tangent space of `A`
     indexed by `{1, …, d}`; `f.deep b j` the deep condition of CSW VII 1.1(h).
   - Good(f, b, j) (4.13(a)): `f.deep b j` sound; NearZero; torsion-free kernel of `loc`; `Q` finite
     with `#Q = volume(N, ends)·p^((2j−1)d)` in `ℚ` (natural subtraction); `n` prime to `p` bijective
     on each `geo_v`.
   - (eventual) if `Aη(K)` is finitely generated, Good(f, b, j) for all large `j`.
   - (kills) for every prime `ℓ` (`ℓ = p` allowed) and `C > 0`, for all large `m` every element of the
     `ℓ`-primary part of the `Q` of `f.deep b (C·m²)` is killed by `ℓ^⌊√m⌋`. No finite generation.
4. *Its instance (4.21; SF/SelmerFiltrations.lean:84; closed term ASM:398–401).* Given the class of
   Néron models (NMH 2.2(b)), the depth package holds, by 4.17(c), 4.18, 4.19 and 4.20. The Lean's
   term takes the class of Néron models, whose own closed term takes the class of the dual (ADL 2.4)
   and (R₀) (ASM:116–120); provenance.
5. *The height calibration class (2.7; H/CalibrationSpec.lean:20–44).* Definitions as filed:
   calibrations `val_v : E.G(L^g) → ℤ` with (add), (toric), (frob), (height); the class with
   (exists) and (surjective). Its instance (closed term ASM:313–317, given the class of identity
   models and (Rig)) is recorded with the Lean's route and the "Known" paragraph (C6).
6. *Layer 1 (T1).* 1.2 (SC/Sequence.lean:33–148, `diffMap` :95, `low` :134); 1.3(a)–(c)
   (SC/ConditionMap.lean:16–161, `boundary` :145, `cup_boundary` :161); 1.4(a) (LS/Tensor.lean:80,
   98, 118) and 1.4(b) given the Hochschild–Serre class (SC/Compact.lean:23, SC/Setup.lean:18–41);
   1.5(a) (SC/Periodic.lean:19, `coinv`), 1.5(b) (SC/UnitLang.lean:19, 44, 78, 109), 1.5(c)
   (SC/UnitSound.lean:100).
7. *Layer 2 (T1).* 2.6 (H/Rat.lean:17–54); 2.8(a)–(c) (SC/Calibration.lean:22–130, `local_lifts`
   :130).
8. *Layer 3 (T1).* 3.10 given the class on Ш (SC/Sha.lean:31, 50); 3.11 (SC/Assembler.lean:83).
9. *Layer 4 (T1 given the cited statements).* 4.14 (SF/Index.lean:19–119); 4.15(a), (b)
   (SF/MVCut.lean:34, 117); 4.16 (SF/Euler.lean:90, `lie_euler`); 4.17 (SF/Volume.lean:22–59,
   `deep_volume` :59); 4.18 (SF/Sound.lean:20, 63); 4.19 (SF/Global.lean:22, 58); 4.20
   (SF/SelmerFiltrations.lean:18, 41, 59).

**General forms (final targets beside the filed ones).** The filed statements stay final targets as
filed.

- *G1, goodness of compact frames with no class.* For every prime `p` and every commutative group
  scheme `A` over `𝕋` (separated, of finite type), the compact frame of `A` is good.
  - Route: 1.4(a); DIV-III's addition GaloisActionOnEtaleCohomology §2.7(a) for `X = 𝕋` and for
    `X = Spec L` at each end, with `Y = X_k` and `φ` the base change of a Frobenius of `k`: `RΓ(X, A)`
    is the fibre of `1 − φ^*` on `RΓ(Y, A)` after derived reduction modulo every `m ≥ 1`, which is
    goodness of the global and end frames; the compact frame is the fibre of their difference map
    (FFLT 5.17(b)).
  - It needs CSW VI's pocket complexes to compute Mathlib's `Sheaf.H` (CSW VI's own risk). Status:
    as far as that comparison and the addition land.
- *G2, Ш from the frame with no class.* For every family `f` over `𝕋` and every condition `D` on
  `f.A`, `ker H¹(diffMap) ≅ Ш(Aη)`.
  - Route: the filed route of §10 with DIV-III 2.3(b) for the window `𝕋` of `ℙ¹_𝔽p` in place of the
    class (its own route uses NM §6.16, SSF §2.27, Lang's theorem ReductiveGroupsPartII §RG2.3.7 and
    SSF §0.14, and no (R₀)), and CSW VII 1.1(c). T1 given DIV-III.
- *G3, the arithmetic package with no class argument (the tree's form of ASM:319–326).* The class of
  the arithmetic package holds.
  - Route: 3.12 with G1 for the Hochschild–Serre class, G2 for the class on Ш, ADOT II G2 for the
    duality class, (Rig) from ADL (its base form AlgebraicModuliForArithmeticGeometry §7.2), and the
    height calibration class from its recorded instance given the class of identity models, which
    NMH G3 proves over every connected Dedekind scheme.
  - Status: T2, as far as those owners prove them; the calibration step is the Lean's route with the
    known statement NMH II addition (5)(e) (C6).
- *G4, the depth package with no class argument.* The depth package holds. Route: 4.21 with NMH G3
  (the class of Néron models over every connected Dedekind scheme by a T1 route through the tree)
  and NMH G1 for field (4). T1 given NMH.
- *G5, deep conditions for every admissible slack.* Let `r = (r_0, r_∞)` be any pair such that the
  grids of `b` have both gaps `r_v` at both ends (CSW VII 1.1(f), (g)), and `deep_(b,r)(j)` the
  condition of CSW VII 1.1(h) with `r_v` for `slack_v` (CSW VII G1). Then 4.17(c), 4.18, 4.19 and
  4.20 hold for `deep_(b,r)`, and so does the depth package.
  - Route: as filed. 4.14(d) holds for every gap `c` with `3c < j`; 4.16 needs only `r_v ≤ j`; 4.18
    needs CSW VII 2.3(d), (e) for the gap `r_v`; 4.20 needs only `3r_v < C·m²`.
  - Effect: with CSW VII G1, the input of FFLT III is independent of the choice in CSW VII 1.1(g).

**Not generalised.** The package and the deep conditions are stated over the torus over `𝔽_p` with
its two ends, as the source supports; FFLT IV reaches every global function field through
TransferToTheTorus. The algebra of 1.5(a), 2.8(a), 4.15 and the indices of 4.14 are already stated in
full generality (any abelian groups; any finite field `κ` and smooth group over `κ[[u]]`; any scheme
over a finite field covered by two affine opens).

## Suppliers

On the board (each must precede this part in the merge order; none is a roadmap pull request yet; on
Needs and Dependencies lines cite their ids bare, without `§`, until they are):

- **FunctionFieldLeadingTerms** (Part I, board PR #45647): 5.17(b), 5.18(b)–(d). Its triage lists this
  part as a consumer of exactly filed §§17(b), 18(b)–(d), and keeps Part II off its Needs lines.
- **CrystalsAndSyntomicWindowsPartVI** (DESIGN #45610): 1.1(a)–(c), (g)–(j). Its triage names this
  part a consumer of these and leaves "the arithmetic of sound conditions, heights at the ends and
  volumes" to it.
- **CrystalsAndSyntomicWindowsPartVII** (DESIGN #45615): 1.1(c), (e)–(h); 2.2(c), (e), (f); 2.3(a)–(e);
  G1 (for G5). Its triage names this part a consumer of exactly these and leaves "the indices,
  volumes and killing bounds of the deep conditions" to it.
- **AbelianDualityOnTori** (DESIGN #45616): 1.5(a), 1.5(c), 2.6(b), 2.8(a), 3.9(e). Its triage lists
  this part a consumer of these.
- **AbelianDualityOnToriPartII** (TARGET #45409, board PR #45645): 3.9 (instance) and G2.
- **AbelianDualityAndLifting** (DESIGN #45481): 1.1(g), 2.4 (provenance), 3.6(a)–(d), (Rig);
  Addition 8 through CSW VII 2.2(e). Its triage lists this part as a consumer of filed §§1, 1(g), 4, 6,
  6(c).
- **NeronModelsAndHeights** (DESIGN #45513): 1.1(a), (b), 2.2(a), 2.2(b), 2.3(c), 3.4(c), (A3); G1, G3
  (for G3, G4).
- **NeronModelsAndHeightsPartII** (DESIGN #45529): 3.3(b); addition (5)(e) (prose, 2.7's "Known").
- **TransferToTheTorus** (DESIGN #45527): 1.1. Its triage lists this part a consumer of filed §1(a).

Open roadmap pull requests:

- **DivisorClassesOnSurfacesOverFiniteFieldsPartIII** (PR #8864, in ORDER.txt): 1.1, 1.2 (with (a)
  and (e)), 2.3(b); its additions GaloisActionOnEtaleCohomology §2.7(a),
  NeronModelsAndSemistableAbelianVarieties §6.16 and SchemeAndStackFoundations §2.27, cited by layer on
  Needs lines until applied. Read at the PR's head.
- **RankGapsOnThickCrosses** (PR #7685): its SchemeAndStackFoundations section on Godement cochains on
  the small étale site, through CSW VI 1.1(e) only.

On main (sections read):

- NeronModelsAndSemistableAbelianVarieties §§1.1, 1.8, 1.10 (2.6; 3.10's route), §6.4b (the
  number-field form beside the addition).
- ReductiveGroupsPartII §RG2.3.7 (Lang's theorem, with its pro-algebraic form: the known statement of
  1.5(b)); AbelianSchemesAndArithmeticModuliPartII §F5.1.
- SchemeAndStackFoundations §§0.14, 1.15, 2.6, 2.15.
- Comparisons only: SelmerIwasawaCohomology §2.21; ArithmeticGaloisDuality §D7.7;
  GrossZagierAndArithmeticHeights §1.1; HeightsRationalPointsAndObstructions §§0.10, 1.11.

Pinned libraries (each read at the pin):

- Mathlib: `IsSepClosed.exists_root_C_mul_X_pow_add_C_mul_X_add_C'` (FieldTheory/IsSepClosed.lean:115),
  `IsAlgClosed.exists_pow_nat_eq` (FieldTheory/IsAlgClosed/Basic.lean:81), `LaurentSeries`,
  `PowerSeries`, `AddCommGroup.primaryComponent`, `Nat.sqrt`, `CochainComplex`; the files
  CategoryTheory/Sites/SheafCohomology/MayerVietoris.lean and Topology/Sheaves/MayerVietoris.lean (as
  filed).
- Tau Ceti: `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`
  (RingTheory/PowerSeries/Matrix/Frobenius.lean:128); `Matrix.exists_isUnit_mul_map_iterateFrobenius_eq`
  (FieldTheory/IsAlgClosed/FrobeniusFixedPoints.lean:225);
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` (an instance,
  AlgebraicGeometry/Cohomology/Affine.lean:252);
  `TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact`
  (AlgebraicGeometry/Cohomology/MayerVietoris.lean:124);
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen` (:197);
  `TauCeti.AlgebraicGeometry.Scheme.Modules.eulerCharBelow` (AlgebraicGeometry/Cohomology/EulerCharacteristic.lean);
  the Čech comparison `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology`
  (AlgebraicGeometry/Cohomology/Cech/Basic.lean); `TauCeti.HopfAlgebra.natCard_quotient_congruenceSubgroup_pow_succ`
  (the affine neighbour of 4.14, comparison only); `TauCeti.AlgebraicGeometry.Neron.NeronModel`,
  `TauCeti.AlgebraicGeometry.AbelianScheme` (carriers through the suppliers).

**The addition (filed in §10's Needs; home NeronModelsAndSemistableAbelianVarieties Layer 6, after
§6.16, beside §6.4b).** *Connected Néron localization over an open of a curve over a finite field.*

- Setting: `B` a smooth projective geometrically connected curve over a finite field with function
  field `K`, `U ⊂ B` a dense open, `A` an abelian variety over `K`, `M` its Néron model over `U`,
  `G = M⁰`, `Φ_v` the component group at a closed point `v` of `U`; étale cohomology.
- Already stated, cite: the injectivity of `H¹(U, M) → H¹(K, A)` with image the classes trivial at
  the places of `U` (NM §6.16, applied with `M = j_*A`); the abelian-scheme case, where `G = M` and
  `Ш(A/K)` is the subgroup of classes trivial outside `U` (DIV-III 2.3(b)); the same statements over
  number rings (NM §6.4b).
- Recorded as the addition: the image of `H¹(U, G) → H¹(K, A)` is `L_U(A)` (classes trivial in
  `H¹(K_v, A)` for every closed `v ∈ U`); its kernel is the cokernel of `A(K) → ⊕_v Φ_v(κ(v))`; and
  `Ш(A/K)` is the subgroup of `L_U(A)` of classes trivial at every `v ∉ U`.
- Route: the filed route (the component sequence `0 → G → M → ⊕_v (i_v)_*Φ_v → 0`, `H¹(O^h_v, G) = 0`
  by Lang and henselian lifting, NM §6.16 for the `M` part). Source: Milne, *Arithmetic Duality
  Theorems*, III, Proposition 9.2 with its proof (pp. 295–296), which is the case `U = B`; II,
  Lemma 5.5 and (5.5.1) (pp. 201–202); I, Proposition 3.8 (p. 46) for the local component calculation.
- No section of this part uses it (C2). Searched: NM §§6.4a, 6.4b (number rings only), 6.16 (`j_*A`,
  no Néron identity component), NMH (A2) (finite cokernel of evaluation, no `H¹`), DIV-III 2.1, 2.3,
  HeightsRationalPointsAndObstructions §1.11, and `roadmaps grep` over main and the open heads
  (report, §5). If the design prefers, it may drop the addition: no statement changes.

No other addition is asked for or needed. The two "additions" the filing names in passing (NM §2.6,
HRPO §1.11a) are CSW VII's and NMH II's.

**Merge order:** after FunctionFieldLeadingTerms, CrystalsAndSyntomicWindowsPartVI and VII,
AbelianDualityOnTori and its Part II, AbelianDualityAndLifting, NeronModelsAndHeights and its Part II,
TransferToTheTorus, DIV-III (PR #8864) and RankGapsOnThickCrosses (PR #7685); before
FunctionFieldLeadingTermsPartIII and PartIV.

## Consumers

- **FunctionFieldLeadingTermsPartIII** (TARGET #45412). Its Needs list "Part II §§9, 13"; its input
  over the torus uses the arithmetic package (filed §9: "it takes the height h, `Dη(K)` finitely
  generated and three clauses of goodness"), the depth package (§13(b): every large depth good; the
  killing bound at depth `H·m²`) and a clause of goodness (§13(a): `ℓ` bijective on the geometric
  local groups). So 3.9, 4.13(a), 4.13(b).
- **FunctionFieldLeadingTermsPartIV** (TARGET #45413): the closed terms HeightCalibration (ASM:313),
  Sel.Arithmetic (ASM:319) and Depth.Package (ASM:398) as "Part II §§7, 12, 21", among the classes of
  its assembly. Provenance; 2.7, 3.12, 4.21.
- CrystalsAndSyntomicWindowsPartVI and VII and AbelianDualityOnTori name this part only as a consumer
  of theirs. No supplier of this part cites it on a Needs line (checked in each triage), so there is
  no cycle.
- Through FunctionFieldLeadingTermsPartIV §10 the family reaches the formal library's form of
  DivisorClassesOnSurfacesOverFiniteFields §10.7(a) (the filed "top §12(a)"). DIV proves it through
  Kato–Trihan (DIV §5.3) and cites nothing of this family, so that link is prose.

## Sources

All three are recorded in `packages/FunctionFieldLeadingTermsPartII/sources.toml`, certified;
`sources check` reports no problem.

- **OAI26lib** (author page; Apache-2.0): OpenAI, the formal library of github.com/openai/math,
  folder lean/OAI, commit 25d68c0. Machine-written, not refereed, read as text, nothing built. Keyed
  by SelmerComplexes/Package.lean; the other 27 files named in the locator were read at the same
  commit through the sources service. Same key as the family's other manifests. It is the only text
  for the statements and routes of §§1–21.
- **OAI26TCD** (author page): OpenAI, *The Tate conjecture for divisors in positive characteristic*,
  December 19, 2026 edition, not peer reviewed. Comparison and provenance only (5.22), by printed
  pages (C9). Same key as the family's other manifests.
- **MilneADT** (open, the author's electronic second edition): J. S. Milne, *Arithmetic Duality
  Theorems*, 2006. I, Proposition 3.8 (p. 46); II, Lemma 5.5 and (5.5.1) (pp. 201–202); III,
  Proposition 9.2 (pp. 295–296). For the recorded addition only. Same key as the family's other
  manifests.
- The cited roadmaps carry their own sources for what is cited from them (Milne's *Algebraic groups*
  for ReductiveGroupsPartII §RG2.3.7; Milne ADT and the Stacks project for DIV-III's additions).
- No text is missing; `needs-references.toml` is not written.

## Risks

- **Board-only suppliers.** Every family supplier is a design or a target, not a roadmap pull
  request: FFLT I, CSW VI, CSW VII, ADOT I, ADOT II, ADL, NMH, NMH II and TTT. Their ids here are their
  triages' (filed `§N` = minor id `N`). Until each is a pull request, its citations are sequencing
  edges and the section check reports them unresolved, which is not a defect of this part. Re-read
  them when their designs land. DIV-III's additions are in an open pull request with ids that other
  open pull requests also claim (SSF §2.27/§2.28 in #7685): cite them by layer on Needs lines.
- **The library's objects against the tree's.** The Lean's conditions, frames and pockets live on
  its own site; G1 needs CSW VI's pocket complexes to compute Mathlib's `Sheaf.H`. Until that lemma
  is planned there, 1.4(b) and 3.12 stay "given the Hochschild–Serre class", as filed.
- **The calibration step.** The height calibration class is the one place where the filing records
  the Lean's route without restating it, and its known form (NMH II addition (5)(e), the height as a
  sum of local orders of a trivialisation of the rigidified Poincaré extension on `N⁰ ×_X M⁰`) is
  itself an addition of a board-only part. So G3 is T2 at that step. The design must not present it
  as proved.
- **Signs** (C3). 1.3(b), (c) and 3.12 rely on CSW VI's fibre with connecting map `y ↦ (0, −y)` and
  on "no sign" in `δ(cup x) = cup(δ x)`. A fibre taken from Mathlib with its own convention changes
  the sign of `dual` and of `−δ(b) = wide_D(endPair u)`.
- **Choice-dependence** (C5). Without G5 the depth package depends on the `Classical.epsilon`
  choice of slack in CSW VII 1.1(g). FFLT III compares deep conditions across depths, so the filed
  choice must be fixed once.
- **Acceptance test.** The headline classes need TTT's families, CSW VI's conditions and frames,
  CSW VII's deep conditions, NMH II's IsHeight and DIV-III's `Ш`, none of which is in the pinned
  libraries; `Suggested.lean` cannot state them without sorry'd data, so the README states them and
  `Suggested.lean` does not. It can state, with simple definitions on Mathlib and Tau Ceti carriers:
  - 1.5(a), the coinvariants lemma for abelian groups;
  - 1.4(a) and the concrete form of 1.5(c): with `k` an algebraic closure of `ZMod p` and `L^g` the
    subring of `LaurentSeries k` of series with coefficients in a finite subfield, `L^g ≅
    LaurentSeries (ZMod p) ⊗ k`, and every `n > 0` is bijective on the coinvariants of `φ` on the
    order-0 units of `L^g`, whose `φ`-fixed elements are those of `LaurentSeries (ZMod p)`;
  - 2.8(a), bands and strips;
  - 4.15(a), counting with a cut (`Nat.card`), and 4.15(b) on Tau Ceti's cohomology of sheaves of
    modules over a finite field;
  - 4.20(iii), killing of `ℓ`-primary elements by `p^r·N₁`.

  No sorry'd data, imports only of the modules used, no `set_option`.
- **Machine-written sources.** OAI26lib and the manuscript are not refereed. The closed terms pass
  through (R₀) (Resolution.Available) via the classes on Ш and of Néron models; "proved in the
  collection's Lean development" is relative to those classes. Say so in the statuses.
- **Size.** Five layers, 22 sections, two classes with their instances, one class of definitions,
  five general forms, one optional addition. Every theory used has a home on main, in an open pull
  request or in a board part of the family; none lies far above the library.
