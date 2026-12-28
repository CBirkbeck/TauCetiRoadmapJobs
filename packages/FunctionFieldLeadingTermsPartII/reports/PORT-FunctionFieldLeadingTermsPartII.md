# PORT-FunctionFieldLeadingTermsPartII

Branch `roadmap/function-field-leading-terms-part-ii`, head `ccd0601c6` ("FunctionFieldLeadingTermsPartII:
roadmap (README, Suggested.lean, metadata)"), on top of `95a2d8a34` (the worker's commit applying the
supplier addition NeronModelsAndSemistableAbelianVarieties §6.16). The commit adds
`TauCetiRoadmap/FunctionFieldLeadingTermsPartII/{README.md,Suggested.lean,metadata.toml}` and touches
nothing outside the folder.

## Checks

- Build: `lake build TauCetiRoadmap.FunctionFieldLeadingTermsPartII.Suggested` →
  `Build completed successfully (5236 jobs).` One warning, the only one:
  `TauCetiRoadmap/FunctionFieldLeadingTermsPartII/Suggested.lean:78:8: declaration uses 'sorry'`
  (`unitCondition_sound`).
- Gate (on the committed tree):
  `gate FunctionFieldLeadingTermsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
- Dependency check: `depcheck: 164 roadmaps, 1113 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FunctionFieldLeadingTerms (#9842 at 2bc5d87); NeronModelsAndHeights (#9780 at 5ba7b08); CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); CrystalsAndSyntomicWindowsPartVII (#9849 at 55cb24f); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); AbelianDualityOnTori (#9832 at 149600b); CrystalsAndSyntomicWindows (#9840 at 6a693d6); AbelianDualityAndLifting (#9810 at f3fbafb); NeronModelsAndHeightsPartII (#9835 at ec8eeec); AbelianDualityOnToriPartII (#9800 at 5da47b8)
      sections: 0 finding(s) against 01b6db9e5158 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  CrystalsAndSyntomicWindowsPartVII is now read too, because its citations are signed (below). A probe
  copy with two bogus ids (`CrystalsAndSyntomicWindowsPartVII §9.91` and
  `NeronModelsAndSemistableAbelianVarieties §6.19`, both on the *Needs:* line of 3.10) gave exactly two
  `UNRESOLVED` lines. So the check reads both the signed CrystalsAndSyntomicWindowsPartVII citations and
  the citation of §6.16 against this branch's supplier. The probe was reverted before the commit.
- `roadmaps resolve` on the ported README: no cross-roadmap citation and no Lean name found nowhere.
- `#check @geomFrob`, `#check @geoUnits` and `#check @unitCondition_sound` were appended temporarily to
  `Suggested.lean` and elaborated with the build command above, then removed. Each type carries
  `(p : ℕ) [Fact (Nat.Prime p)]`. `unitCondition_sound` has four parts: the injectivity of base change, the
  fixed-point clause, and the two clauses for every `n > 0` (`n`-th power onto, and injective, on the
  coinvariants of `geoUnits p`). These are exactly what README 1.5(c) spells out. No binder was lost and
  nothing changed. The file is byte-identical to the package's.

## Draft pull request body

The result this roadmap serves is the finiteness of the Tate–Shafarevich group and the rank and
leading-coefficient formula of Birch and Swinnerton-Dyer for abelian varieties over global function
fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One of those inputs is
that the formula follows once one primary part of Ш is finite. FunctionFieldLeadingTermsPartIII derives it
over the torus `Spec 𝔽_p[T, T⁻¹]` from the two packages built here, and FunctionFieldLeadingTermsPartIV
carries it to every base. This second part of FunctionFieldLeadingTerms is the arithmetic side of that
route. It works with an abelian scheme over the torus in duality with a second one, with Néron models of
the generic fibres over `ℙ¹_(𝔽_p)`, and with local conditions at the two ends `0` and `∞`. It reads the
Selmer complex of a condition in low degrees, the height pairing as a sum of local orders at the two
ends, and the volume of deep local conditions.

It proves three packages:

- the arithmetic package of a sound condition that is near zero and has a torsion-free localisation
  kernel: the frame is good, its cohomology lies in degrees 0–2, it sits in the exact sequence
  `0 → H⁰ → A_η(K) → Q → H¹ → Ш(A_η) → 0`, `H²` maps onto the characters of `D_η(K)` with divisible kernel,
  and the cup product modulo every `n` reads the height;
- heights as local orders: valuations at the two ends on the row extensions of the Poincaré biextension,
  whose sum on a global point is the height;
- the depth package: for large depth the deep conditions are sound, near zero and torsion-free, with
  quotient of order `volume(N, {0, ∞})·p^((2j−1)d)`, and the `ℓ`-primary part is killed by `ℓ^⌊√m⌋` at
  depth `C·m²`.

The fourth headline is the soundness of the unit condition on `𝔾_m`, Lang's theorem for the units of
power series. The pins can state it, and `Suggested.lean` states it on Mathlib's Laurent series over
`AlgebraicClosure (ZMod p)`.

The roadmap adds one section to a supplier, NeronModelsAndSemistableAbelianVarieties §6.16: connected
Néron localization over a dense open of a curve over a finite field, the function-field form of its
§6.4b.

## Roadmaps this one depends on that are still pull requests

Cited on *Needs:* lines or in the contracts: FunctionFieldLeadingTerms, CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartVII, AbelianDualityAndLifting,
AbelianDualityOnTori, AbelianDualityOnToriPartII, NeronModelsAndHeights, NeronModelsAndHeightsPartII,
DivisorClassesOnSurfacesOverFiniteFieldsPartIII and RankGapsOnThickCrosses. RankGapsOnThickCrosses is
there for the section it adds to SchemeAndStackFoundations Layer 2. All are earlier than this roadmap in
the merge order (or, for RankGapsOnThickCrosses, in it). DivisorClassesOnSurfacesOverFiniteFields is named
only in the Summary and in prose (4.21(a), Downstream consumers), with no *Needs:* edge.

Ids that only an open revision defines (each is an addition another roadmap's pull request makes to a
roadmap on main; the worker names them in the merge-order paragraph):

- NeronModelsAndSemistableAbelianVarieties §1.13 (*The Lie bundle of a smooth group scheme*), defined at
  the NeronModelsAndHeights head; cited in the route of 4.14, the Layer 4 Dependencies and the contracts.
- NeronModelsAndSemistableAbelianVarieties §2.11 (*The congruence filtration of a smooth group scheme*),
  defined at the CrystalsAndSyntomicWindowsPartVII head; cited in the route of 4.14 and the contracts.
- HeightsRationalPointsAndObstructions §1.20 (*The Néron–Tate pairing over a global function field by
  Néron models*), defined at the NeronModelsAndHeightsPartII head; cited in 2.7(c), 2.24 and the
  contracts.
- Cited by layer and title on *Needs:* lines, with ids at their heads:
  - SchemeAndStackFoundations §2.28 (*Godement cochains on the small étale site*), at the
    RankGapsOnThickCrosses head.
  - SchemeAndStackFoundations §§2.27 and 2.28 (*Cohomology of henselian local rings with arbitrary
    coefficients*, *Torsion of cohomology above the non-torsion locus*), at the
    DivisorClassesOnSurfacesOverFiniteFieldsPartIII head.
  - GaloisActionOnEtaleCohomology §2.7 (*The Frobenius fibre sequence over a finite field …*) and
    NeronModelsAndSemistableAbelianVarieties §6.16 (*The localization description over a Dedekind scheme
    of finite type over `ℤ`*), both at the DivisorClassesOnSurfacesOverFiniteFieldsPartIII head.

## What changed in the port

The package README already had the target shape: Summary, How to read the build, Conventions, Layers 1–4,
Downstream consumers, Provenance, Scope and ownership, Exact supplier contracts, References. The Provenance
section sits where FunctionFieldLeadingTerms places it, so nothing was reordered. Changes, all in
`README.md`:

1. **CrystalsAndSyntomicWindowsPartVII citations signed.** That roadmap is now an open roadmap pull request.
   Its twelve parenthetical *Needs:* citations take the signed form, on the lines of 1.1, 1.5, 2.24, 3.10,
   4.13, 4.14 and 4.16–4.20, plus 4.25 as `CrystalsAndSyntomicWindowsPartVII §§1.1, 2.3 and 3.9`. Example:
   `CrystalsAndSyntomicWindowsPartVII (its sections §1.1, clauses (e) and (f), and §2.2, …)` becomes
   `CrystalsAndSyntomicWindowsPartVII §1.1 (clauses (e) and (f)) and CrystalsAndSyntomicWindowsPartVII §2.2 (…)`.
   The Conventions bullet *Citations of other roadmaps*, which said CrystalsAndSyntomicWindowsPartVII is
   cited in parentheses, now describes the two forms that remain: signed ids, and layer-and-title citations
   of sections that a third roadmap adds to a supplier. Every cited section and clause was opened at that
   head (§1.1 (a), (c)–(h); §1.10; §2.2 (b), (c), (e), (f); §2.3 (a)–(e); §3.9) and states what is used.
2. **The supplier addition cited by its id.** On the *Needs:* line of 3.10,
   `NeronModelsAndSemistableAbelianVarieties Layer 6 (its section on connected Néron localization …, whose
   clause (d) derives …)` becomes `NeronModelsAndSemistableAbelianVarieties §6.16 (clause (d))`, as an
   addition is cited. The route of 3.10 keeps the id beside the title. The Statuses bullet now says
   "(NeronModelsAndSemistableAbelianVarieties §6.16 among them)" instead of "stated with this roadmap".
3. **Review remark C02 applied (2.24).** "By uniqueness the partial composition law … extends …" now says
   which uniqueness. It is clause (e) of HeightsRationalPointsAndObstructions §1.20, applied to `A_η × A_η`:
   - its Néron model is `N ×_(ℙ¹) N`, with identity component `N⁰ ×_(ℙ¹) N⁰`;
   - its dual is `D_η × D_η` with the external product of `P_η`;
   - `m^*𝒫_y` and `pr₁^*𝒫_y ⊗ pr₂^*𝒫_y` are rigidified extensions of the row at `(ratD(y), ratD(y))`,
     because the row lies in `Pic⁰`;
   - the isomorphism respecting the rigidifications is unique, since units of `N⁰ ×_(ℙ¹) N⁰` are
     constants of `𝔽_p^×`;
   - over `𝕋_p` it agrees with the law of `B`, since the two differ by a unit `cT^i` that is `1` along the
     zero section, both being normalised there (AbelianDualityAndLifting §3.6, clause (a)).

   The *Needs:* line of 2.24 and the Layer 2 Dependencies now cite AbelianDualityAndLifting §3.6, clauses
   (a) and (d). The status stays T2.
4. **Summary, depth package.** "a finite quotient `Q` …, on whose geometric groups every `n` prime to `p` is
   bijective" made the geometric groups belong to `Q`, and the killing clause read as if it were under the
   finite-generation hypothesis. Now: "and every `n` prime to `p` is bijective on its geometric groups.
   With no finiteness hypothesis, for every prime `ℓ` …". This is 4.13(b) as stated.
5. **1.23, wording.** "declared in a file the assembly file imports and this roadmap does not read, and
   the files this roadmap reads …" now reads "declared in a file the assembly file imports, outside the
   files the references list, and those files …". Same content, without the narrative.
6. **Scope, one comparison added.** CrystalsAndSyntomicWindowsPartVII §2.8 (Lang's theorem on the
   congruence levels `j ≥ 1` of a smooth group over `K[[u]]`) now stands beside 1.5(b). For `𝔾_m`, 1.5(b)
   is the statement on all units of order `0`, which also needs the constant coefficient, so it is not
   duplicated.

`Suggested.lean` and `metadata.toml` are the package's, unchanged.

- `metadata.toml` is `topic = "math.NT"` and `core = true`, in the form of the folders on main. The
  roadmap builds number theory and arithmetic geometry, a core area.
- `Suggested.lean` already meets the Lean form:
  - one headline statable at the pins (`unitCondition_sound`, README 1.5(c));
  - two definitions with real bodies on Mathlib carriers (`geomFrob`, `geoUnits`);
  - no padding, no sorry'd data, no `set_option`;
  - imports of five Mathlib modules only;
  - a module docstring naming the three headlines that are not statable and the carriers each lacks.

## What moved from the Lean to the README

Nothing: the package's `Suggested.lean` held no padding, examples or sorry'd data.

## Supplier replacements and duplication removals

No new replacement or removal. The sweep, by object, ran against main, the open roadmap pull requests
(`roadmaps grep`, read at their heads) and the board packages of the family:

- *Height calibration*, *depth package*, *coinvariants lemma*, *counting with a cut*: no match anywhere
  else.
- *Points near zero*: only CrystalsAndSyntomicWindowsPartIII, a different notion. The Conventions' *Names*
  bullet already separates them.
- Goodness of étale frames over a finite field. CrystalsAndSyntomicWindowsPartVI §1.1 leaves it to the
  GaloisActionOnEtaleCohomology Layer 2 section that DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds.
  1.23 is the form on Godement frames and cites that section. Scope already says so.
- Rational points of a family, `A(𝕋_p) ≅ A_η(K)` (2.6): neither FunctionFieldLeadingTerms §1.27 nor
  CrystalsAndSyntomicWindowsPartVII §1.10 states it.
- Tensor description 1.4(a): not in CrystalsAndSyntomicWindows §1.1, whose clause (g) is the Lang
  property, not the coinvariants lemma.
- Counting with a cut and the Euler characteristic by windows (4.15, 4.16): not in NeronModelsAndHeights
  §3.4, which defines `χ` and the volumes used.
- Lang for units 1.5(b) against CrystalsAndSyntomicWindowsPartVII §2.8: kept, with the comparison in
  Scope (item 6 above).

The package's "already in the library" deferrals stand and were confirmed in place:

- Tau Ceti's `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`;
- Tau Ceti's Mayer–Vietoris and affine-vanishing declarations.

Ownership against open pull requests was checked through the sibling checkouts this job lists.

## Anything unresolved

- **Two additions take NeronModelsAndSemistableAbelianVarieties §6.16** (review remark C01, still true).
  This branch applies this roadmap's unit as §6.16. The DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  pull request adds *The localization description over a Dedekind scheme of finite type over `ℤ`* under
  the same id, and our unit's route cites that section by title. That pull request should merge first.
  This roadmap's unit then becomes §6.17, with its citations in this README: Conventions (Statuses), the
  3.10 route and *Needs:* line, the Layer 3 Dependencies, Provenance, Scope and the contracts. The route
  of 3.10 keeps the title beside the id.
- **SchemeAndStackFoundations §2.28 is added by two open pull requests** (RankGapsOnThickCrosses: Godement
  cochains; DivisorClassesOnSurfacesOverFiniteFieldsPartIII: torsion above the non-torsion locus). This
  README cites both by title, so the collision does not affect it. The second to merge renumbers.
- **Families over a window are stated twice.** FunctionFieldLeadingTerms §1.27 and
  CrystalsAndSyntomicWindowsPartVII §1.10 state the same notion; the second says it belongs with
  TransferToTheTorus. This README cites FunctionFieldLeadingTerms §1.27, as the accepted design does, and
  records the coincidence in Scope. Which of the two owns it is for those roadmaps to settle;
  CrystalsAndSyntomicWindowsPartVII is the earlier of the two in the merge order.
- The Summary's overview, including code spans, is about 690 words, above the brief's rough 500 for a long
  roadmap. It was kept: it states four headlines with their hypotheses, and the layer guide already stands
  under `## How to read the build`.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.1 | head 55cb24f | yes | (d) joint families and separatedness, (g) ends of a family, geometric path |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.10 | head 55cb24f | yes | families over a window |
| 1.5 | CrystalsAndSyntomicWindowsPartVII §2.3 | head 55cb24f | yes | (a) fixed points, (b) returning points |
| 2.24 | CrystalsAndSyntomicWindowsPartVII §1.1 | head 55cb24f | yes | (g) geometric series point |
| 2.24 | AbelianDualityAndLifting §3.6 | head f3fbafb | yes | (a) laws vanish when a summand is `0` (normalisation); (d) row extensions and lifting |
| 2.24 | HeightsRationalPointsAndObstructions §1.20 (by layer and title on the *Needs:* line) | NeronModelsAndHeightsPartII head ec8eeec | yes | clauses (a), (e); applied to `A_η × A_η` |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §1.1 | head 55cb24f | yes | (c) completed local fields at the ends, `G_p → K → K_v` is `ι_v` |
| 3.10 | NeronModelsAndSemistableAbelianVarieties §6.16 | this branch (worker's commit) | yes | clause (d), abelian scheme over `U` |
| 4.13 | CrystalsAndSyntomicWindowsPartVII §1.1 | head 55cb24f | yes | (h) the deep condition |
| 4.14 | CrystalsAndSyntomicWindowsPartVII §§1.1, 2.2 | head 55cb24f | yes | 1.1 (e) matching, (f) grids and cells; 2.2 (b), (c), (e), (f) |
| 4.16 | CrystalsAndSyntomicWindowsPartVII §§1.1, 2.2 | head 55cb24f | yes | 1.1 (a) charts, (f), (g); 2.2 (e), (f) |
| 4.17 | CrystalsAndSyntomicWindowsPartVII §1.1 | head 55cb24f | yes | (c), (g) |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §§1.1, 2.3, 2.2 | head 55cb24f | yes | 2.3 (b)–(e) disks, Frobenius descent, Lang on disks; 2.2 (f) for the Check |
| 4.19 | CrystalsAndSyntomicWindowsPartVII §§1.1, 2.2, 2.3 | head 55cb24f | yes | 2.2 (f), 2.3 (c) complete filtration of disks |
| 4.20 | CrystalsAndSyntomicWindowsPartVII §2.2 | head 55cb24f | yes | (f) `p·level(l) ≤ level(2l)`, sandwich |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §§1.1, 2.3, 3.9 | head 55cb24f | yes | 3.9 deep conditions for every admissible slack |

Citations whose heads moved since the package was accepted were re-read and still state what is used:

- FunctionFieldLeadingTerms at 2bc5d87: §1.27 (a), (b); §5.17 (b); §5.18 (b)–(d).
- AbelianDualityOnTori at 149600b: §1.5 (a)–(c); §2.6 (b); §2.8 (a), (c), (e); §2.14; §3.9 (a)–(e); (RE).
- AbelianDualityOnToriPartII at 5da47b8: §3.12 (b).

On main:

- AbelianSchemesAndArithmeticModuli §A0.3;
- NeronModelsAndSemistableAbelianVarieties §§1.2, 1.8, 1.9, 1.10, 2.1, 2.2, 6.4b;
- SchemeAndStackFoundations §§0.14, 1.15, 2.6, 3.3, 3.4;
- ReductiveGroupsPartII §RG2.3.7;
- AbelianSchemesAndArithmeticModuliPartII §F5.1;
- HeightsRationalPointsAndObstructions §§0.10, 1.11, 5.13b;
- SelmerIwasawaCohomology §2.21, ArithmeticGaloisDuality §D7.7, GrossZagierAndArithmeticHeights §1.1 and
  ResolutionInPositiveCharacteristic §8.1. All exist.

## Adversarial pass (changed text, and the Checks re-evaluated)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.24, product isomorphism | `A_η × A_η`, dual `D_η × D_η`; units of `N⁰ ×_(ℙ¹) N⁰`; restriction to `A ×_(𝕋_p) A` | global functions on `N⁰ × N⁰`: generic fibre proper, geometrically integral, so `K`-constants, regular on `ℙ¹` by faithful flatness, so `𝔽_p`; units `𝔽_p^×`; units of `A × A` over `𝕋_p` are `G_p^× = {cT^i}`; normalisation `l(0, a, y) = 0` (AbelianDualityAndLifting §3.6(a)) forces `cT^i = 1`, so `c = 1`, `i = 0`; a discrepancy `T^i` would shift (add) by `±i` | true | sentence added (C02) |
| Summary, depth package | 4.13(b) (eventual) and (kills) | (kills) carries no finite generation; the geometric groups are those of `deep_b(j)`, not of `Q` | old wording misread | reworded |
| 1.5(c) / `unitCondition_sound` | `p = 2`, `n = 1`, `x = α ∈ 𝔽_4 ∖ 𝔽_2`; `x = ord`-nonzero series | `z = α²`: `φ(α²) = α`, `φ(z)·x = α² = z`; `geoUnits` excludes `0` and order `≠ 0`; fixed field of `φ` on `k_p` is `𝔽_p`, so fixed periodic units are base changes; coinvariants lemma with `1 − φ^d` onto (Lang for units) gives both `n`-clauses | true; elaborated type equals the README form | none |
| 1.2 Check (unit condition) | `cT^i` | `loc(cT^i) = (i, −i)`, `ker = 𝔽_p^×`, `coker ℤ²/⟨(1, −1)⟩ ≅ ℤ` by `a + b`; one-end `loc` is onto `ℤ`, cokernel `0` | true | none |
| 1.3 Check (exactness at the ends) | `A₁ = 0`, `A₂ = A₃ = GM`, `ar_v(D₃) = L_p^×` | `Q(D₃) = 0`, `H⁰(D₃) = G_p^×`, `H⁰(D₂) = 𝔽_p^×`, `H¹(D₁) = 0` | true: no short exact sequence | none |
| 1.23 Check | `Spec κ`, `F = ℤ`, `ℚ` | `H^i(κ, ℤ) = ℤ, 0, ℚ/ℤ`; `W = ℤ, ℤ`; `H²(fibre hs)` for `ℚ` is `coker(0 → ℚ) = ℚ`, uniquely divisible | true | none |
| Conventions witnesses | `ι_∞(T + T⁻²)`; `α³ = α + 1` in `𝔽_8`; `f = 0 : 0 → ℤ` | `u⁻¹ + u²`; `φ(α) = α⁴ = α² + α`; `δ(1) = (0, −1)` | true | none |
| 2.8 Checks | `t(a, b′) = a + 2b′`; `v = 2·id`, `t = 2a + b′` | strip `ℤ(−2, 1)`, `y − i(a + 2b′) = (−2b′, b′)`; second strip `ℤ(1, −2)` onto `2ℤ` | true | none |
| 3.11 / 3.12 Checks | `z = 1`, `n = 3`; `u = (ι_0(T), 1)`; `cT^i`, `i = 1`, `n = 4` | `frac_3(1) = 1/3 ≠ 2/3`; order sum `1`; `ord_0 − ord_∞ = 2i`, `frac_4(2) = 1/2 ≠ 0` | true | none |
| 4.13 / 4.17 Checks | `E₀ : y² = x³ − x` over `𝔽_3` | `#E₀(𝔽_3) = 4` (`x³ − x ≡ 0` on `𝔽_3`); `vol_v = 4/3`; `χ(O_(ℙ¹)) = 1`; `volume = 3·16/9 = 16/3`; `#Q = 16·3^(2j−2)`; per-end index `4·3^(j−1)` | true | none |
| 4.14 Checks | `𝔾_m` over `𝔽_p[[u]]`; `𝔾_a`, grid `u⁻¹`, gap `1` | `p − 1 = ((p − 1)/p)·p`; matching is modulo `w²` (CrystalsAndSyntomicWindowsPartVII §1.1(e)), so `cell_1(j) = u^(j+1) + u^(2j−2)`: `u²` at `j = 2`, `u^(j+1)` for `j ≥ 3`; `lattice(j) = u^(j+1)` | true (the `j = 2` value `u²` is right, not `u³`) | none |
| 4.15 Checks | `d = 2` on `ℤ`; charts of `ℙ¹_κ` | `#A′·#Q = 1·2 = 2 = #D′·#P`; `#κ^χ = #κ`, `χ(O) = 1`; with `P = 0`, `χ = 0`, false | true | none |
| 4.20 Checks and room | `ℓ = 2, p = 3, N₁ = 12, r = 5`; `ℓ = p = 2, N₁ = 3, r = 3`; the room inequality | `3^6·4` kills order `4`; `8 ∣ 24`, bound `2^3` attained; `K₀(s₀ + 1)⁴/2^(N₁+1) ≤ 2^(s₀ − N₁) = 2^r` once `s₀ + 1 ≥ n₀` | true | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope, statuses, notation | Summary, Conventions | reworded. The family citation "TransferToTheTorus §1(a)" follows the text to FunctionFieldLeadingTerms §1.27, where the board placed families over windows (TransferToTheTorus is a board target with no roadmap; CrystalsAndSyntomicWindowsPartVII §1.10 states the same notion). The citation bullet now describes the signed form. |
| §1 Points near zero | 1.1 | reworded; *Needs:* citation of CrystalsAndSyntomicWindowsPartVII signed |
| §2 The low-degree sequence of a condition | 1.2 | reworded |
| §3 Maps of conditions; boundary against cup | 1.3 | reworded |
| §4 The compact frame is good; setups | 1.4 (beside 1.23) | reworded. "DIV-III §9 Needs, GAEC §2.5 addition" follows to the GaloisActionOnEtaleCohomology Layer 2 section stated with DivisorClassesOnSurfacesOverFiniteFieldsPartIII (§2.7 at its head). |
| §5 The unit condition is sound | 1.5; 1.5(c) also `unitCondition_sound` | reworded; *Needs:* citation signed |
| §6 Rational points of a family | 2.6 | reworded |
| §7 Height calibrations | 2.7 (beside 2.24) | reworded. "HRPO §1.11a, addition (5) of NMH II §1" follows to HeightsRationalPointsAndObstructions §1.20, NeronModelsAndHeightsPartII's addition. The route of 2.24 now names the uniqueness used. |
| §8 Bands, strips and local lifts | 2.8 | reworded |
| §9 The package and the class of the arithmetic package | 3.9 | reworded |
| §10 Ш from the frame | 3.10 and NeronModelsAndSemistableAbelianVarieties §6.16 | reworded. The filed "addition to NM §6.4b" is NM §6.16, now cited by that id on the *Needs:* line. "DIV-III §3(b)" follows to its §2.3. |
| §11 The assembler | 3.11 | reworded |
| §12 The instance | 3.12(a) (beside (b)) | reworded |
| §13 Good depths and the depth package | 4.13 | reworded; *Needs:* citation signed; Summary wording of the headline corrected (not the statement) |
| §14 The index of a deep cell | 4.14 | reworded; *Needs:* citation signed |
| §15 Counting with a cut | 4.15 | reworded |
| §16 The Euler characteristic of the Lie bundle | 4.16 | reworded; *Needs:* citation signed |
| §17 Volume | 4.17 | reworded; *Needs:* citation signed |
| §18 Soundness and bijectivity on geometric groups | 4.18 | reworded; *Needs:* citation signed |
| §19 Near zero and torsion-free kernel | 4.19 | reworded; *Needs:* citation signed |
| §20 Killing at depth C·m² | 4.20 | reworded; *Needs:* citation signed |
| §21 The instance | 4.21(a) (beside (b)) | reworded |
| §22 The manuscript | Provenance | moved |

No row is `corrected:` (no repair report has such a row) and no filed statement is NOT CARRIED. The end
goal of the filed "Why it matters" carries into the Summary's first two sentences and the draft body
above. It is finite Ш and the rank and leading-coefficient formula, stated in
DivisorClassesOnSurfacesOverFiniteFields given named inputs, reached through FunctionFieldLeadingTermsPartIII
and FunctionFieldLeadingTermsPartIV.

## Beyond the filed text

From the design and package, kept:

- the general forms 1.23, 2.24, 3.10(b), 3.12(b), 4.21(b) and 4.25, beside the filed statements, which
  follow from them;
- `unitCondition_sound`, with `geomFrob` and `geoUnits`;
- the negative-control Checks;
- the Checks of NeronModelsAndSemistableAbelianVarieties §6.16;
- the comparisons with HeightsRationalPointsAndObstructions §5.13b and CrystalsAndSyntomicWindows §1.1(k).

Added in this port:

- the step of 2.24 that names the uniqueness behind the product isomorphism (clause (e) of
  HeightsRationalPointsAndObstructions §1.20 for `A_η × A_η`, constants as the only units, the
  normalisation of AbelianDualityAndLifting §3.6(a));
- the comparison with CrystalsAndSyntomicWindowsPartVII §2.8 in Scope.

## Doubts about the filed text

None new. The filed statuses "proved in the collection's Lean development" (filed §§7, 12 and 21) stay as
filed. An earlier repair found the three theorems they name declared in the formal library's assembly
file. This port did not reopen that file. The finite-generation hypotheses of filed §§9(b) and 13(b) always
hold, by HeightsRationalPointsAndObstructions §5.13b: redundant, not wrong, and kept as filed.

## Suspicious text

None found in the files read.


Pull request: #9869 (roadmap/function-field-leading-terms-part-ii at ccd0601)
