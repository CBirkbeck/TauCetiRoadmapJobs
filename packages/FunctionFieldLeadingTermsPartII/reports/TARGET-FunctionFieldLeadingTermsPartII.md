# Report: TARGET-FunctionFieldLeadingTermsPartII (#45411)

Verdict: **part-ii**, name `FunctionFieldLeadingTermsPartII`, base `FunctionFieldLeadingTerms`. The
part continues FFLT I (it uses Part I's filed §§17(b), 18(b)–(d)) in the same direction. None of its
objects is planned elsewhere, and it overlaps no open target or design. It adds Selmer conditions
over the torus with their low-degree sequence and boundary-against-cup identity, soundness of the
unit condition, heights as local orders at the two ends, the arithmetic package with its class and
instance, and the depth package of deep local conditions with its volumes and killing bounds.

## 1. Consolidation with the board

I read the whole filed text (`packages/FunctionFieldLeadingTermsPartII/filed.md`). I compared it, by
object, with every open target and design of the family. I read each one's triage file, or its issue
text where it has no file.

- **FFLT I** (#45410, triage on board PR #45647, read at head a42b0d3). Fractions, ghost components,
  the two cells, lattices, the twisted length test, fibre frames and the wide map. It cites no part
  of Parts II–IV and keeps them off its Needs lines. It lists this part as a consumer of filed
  §§17(b), 18(b)–(d). Another theory: no merge.
- **FFLT III** (#45412) and **FFLT IV** (#45413), issue texts read in full. III covers window traces
  at `p`, the probe calculus and the input over the torus; IV covers Euler products, the sign and the
  statement over every base. Both consume this part (§3). Neither restates a section of it.
- **CSW VI** (DESIGN #45610). It owns frames, cup, conditions, the frame of a condition, the compact
  frame and the low-degree lemma with its cospan form. Its triage's Boundaries say: "The arithmetic of
  sound conditions, heights at the ends and volumes: FunctionFieldLeadingTermsPartII." This part's
  1.2–1.3 are instances at the frame of a condition and maps of conditions, not the abstract lemmas.
  No overlap.
- **CSW VII** (DESIGN #45615). It owns the deep condition, matching, grids, gaps, congruence cells,
  levels, disks and the tails. Its triage says: "Not in this part: … the indices, volumes and killing
  bounds of the deep conditions (FunctionFieldLeadingTermsPartII §§13–21, a consumer)." No overlap.
- **CSW III** has "points near zero" (jets, tiny and faint points of a group with a tangent basis).
  That is another object than 1.1's NearZero, a predicate on a condition of a family. It is a homonym
  only (C4).
- **ADOT I** (DESIGN #45616) owns `GM`, the unit condition, `Splits`, compact sequences and the
  duality class. **ADOT II** (#45409, triage on board PR #45645, read at b4c32f8) owns the instance and
  its class-free form G2. This part applies them in 3.12. No overlap.
- **NMH** (DESIGN #45513) owns Néron and identity models and volumes. **NMH II** (DESIGN #45529) owns
  IsHeight and its addition (5) at HRPO §1.11a. **TTT** (DESIGN #45527) owns families. **ADL** (DESIGN
  #45481) owns biextensions, skeins and (Rig). Each lists this part as a consumer. No overlap.
- **DIV-III** (roadmap PR #8864) owns Ш and the window clause. It is a supplier.
- The rest of the board (TensorAbelianEnvelopes, SlopeLaws, the ArcsAndDiscs/EllipticCurve/
  TorsionGrid families, RestrictionToSynchronizedIntervals, etc.) shares no object with this part.

## 2. Duplication search

Searched with `roadmaps grep` over main and every open roadmap pull request, in the pinned Mathlib
and Tau Ceti by name and by object, and in the board packages:

- `roadmaps grep --fixed -i` for "sound condition", "height calibration", "deep condition", "depth
  package", "Selmer frame", "endPair": no match anywhere. "arithmetic package" matches only
  ArakelovGeometryAndAbelianHeights (README line 1530). That is a construction for symmetric
  polarising lines over number fields, unrelated. "compact frame" and "periodic series" match only
  differential-geometric and analytic uses (RicciFlow, SmoothBundlesConnections, AnalyticNumberTheoryPartII).
- A regex for rigidified Poincaré extensions on identity components, Lang's theorem for units of
  power series, and the Euler characteristic of the Lie bundle: no match on main or at the open
  heads. NMH II's triage records that no roadmap has a pairing defined by degrees on Néron models
  (its addition (5)).
- Tau Ceti, by object:
  - `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq` (RingTheory/PowerSeries/Matrix/Frobenius.lean:128)
    is Lang's theorem over `k⟦X⟧` for invertible matrices, `σ` the `p^f`-power Frobenius on
    coefficients. Its `1 × 1` case gives the second clause of 1.5(b). Mathlib
    `IsSepClosed.exists_root_C_mul_X_pow_add_C_mul_X_add_C'` and `IsAlgClosed.exists_pow_nat_eq`
    give the first. The filed coefficient recursion is the same proof.
  - The Mayer–Vietoris sequence for sheaves of modules on a scheme
    (`TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact`,
    `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen`) and the
    Euler characteristic over a field (`TauCeti.AlgebraicGeometry.Scheme.Modules.eulerCharBelow`,
    `finrank_cohomology_zero_sub_one_eq_add`). With the filed instance
    `subsingleton_cohomology_succ_of_isAffine` (AlgebraicGeometry/Cohomology/Affine.lean:252, an
    instance, as filed), they carry 4.15(b).
  - Tau Ceti's congruence subgroups (`TauCeti.HopfAlgebra.congruenceSubgroup`,
    `natCard_quotient_congruenceSubgroup_pow_succ`) are the affine neighbour of 4.14. Néron models
    are not affine, so this is a comparison, as CSW VII's triage also says.
  - Tau Ceti `AlgebraicGeometry/GroupScheme/Lang/*` (Lang's theorem for commutative group schemes
    over finite fields) and `FieldTheory/IsAlgClosed/FrobeniusFixedPoints.lean` (Lang for `GLₙ(k)`)
    are related but not used.
- On main: NM §1.10 (étale base change) with §1.1 gives 2.6 at once; the filed route is a direct
  form of the same argument. NM §6.4b is the number-field form of 3.10's addition (§5). DIV-III 2.3(b)
  (at #8864) is exactly the case 3.10 uses.
- Not found anywhere: the coinvariants lemma 1.5(a) in this form (CSW VI 1.1(d) is the point-frame
  criterion, another statement), bands and strips, the assembler, the package, both classes, the
  indices of congruence cells over `κ[[u]]` for non-affine groups, the cut count 4.15(a), the
  two-end Lie window identity 4.16, the volume and killing statements. These are the part's own.

## 3. Stale filed citations and ids

- Filed DIV-III citations use the numbering of DIV-III's filed text. I read DIV-III at the head of
  PR #8864 (`roadmaps show`) and at its board package. The table in target.md (Boundaries) gives the
  map:
  - "DIV-III §§1–2" → 1.1, 1.2;
  - "the class on Ш (DIV-III §3(b))" → 2.3 (class ShaOpen = torsion, ends, transfer = 2.3(a), (b),
    (c), a theorem with a route there; 3.10 uses (b));
  - "the Hochschild–Serre class (DIV-III §9 Needs, GAEC §2.5 addition, first clause)" → DIV-III's
    addition GAEC §2.7(a);
  - "the function-field paragraph of DIV-III §4 Needs" → DIV-III's addition NM §6.16;
  - "the SSF §2.15 addition written there" → DIV-III's addition SSF §2.27.

  These agree with ADOT's and CSW VI's triages, which made the same remap.
- The other family ids follow the siblings' triages: FFLT I filed `§N` = minor id `N` (5.17(b),
  5.18(b)–(d)); CSW VI 1.1(x); CSW VII 1.1(x), 2.2(x), 2.3(x); ADOT 1.5(a), (c), 2.6(b), 2.8(a), 3.9(e);
  ADL 1.1(g), 2.4, 3.6(a)–(d); NMH 1.1(a), (b), 2.2(a), (b), 2.3(c), 3.4(c), (A3); NMH II 3.3(b); TTT 1.1.
- Manuscript: the filed "l." numbers are not printed in the PDF. Printed page numbers equal the
  extraction's page markers here (no front matter): §1.2 at OAI26TCD line 52 (p. 2), §13.1 line 3083
  (p. 62), §13.2 line 3134 and Definition 13.3 line 3145 (p. 63), §13.2.1 line 3170 and Definition 13.5
  line 3199 (p. 64), Definition 13.6 line 3215 and Lemma 13.7 line 3226 (p. 65). The torsion of `W¹`,
  the locally trivial group, the extended Poincaré biextension and the height as a degree are at
  lines 3233–3254 (p. 65), integral duality at line 3268 (p. 66), §13.3 at line 3336 (p. 67), §13.4 at
  line 3447 (p. 69), §13.4.1 at line 3501 (p. 70).

## 4. Locator check (OAI26lib at 25d68c0)

I fetched 28 files through the sources service: one in the manifest, 27 into a scratch manifest.
Extraction line = file line + 4. Checked:

- ASM: RigidTheory closed term 82–84 (OAI26lib/ASM line 86); Neron 116–120 (line 120, taking
  DualTheory and Resolution.Available); ShaOpen 199–211 (line 203, with Resolution.Available among
  eleven arguments); Flat.Theory 295–311 (line 299, fourteen arguments); HeightCalibration 313–317
  (line 317, taking NeronIdentity and RigidTheory); Sel.Arithmetic 319–326 (line 323, taking
  HeightCalibration, ShaOpen, HS, RigidTheory, Flat.Theory: the five classes as filed); Depth.Package
  398–401 (line 402, taking Neron).
- SC/Package.lean:20–41 (structure `Package`, the fields as filed, pairing over `n` with `NeZero n`);
  SC/Arithmetic.lean:17–23 (class `Arithmetic`); SC/Proof.lean:34–54 (the instance; `:53` is
  `rw [cmp y E, ← map_neg]`, the sign); SC/Sha.lean:31 (`mem_endKer`), :50 (`Condition.sha`, through
  `ShaOpen.ends`); SC/Assembler.lean:19, 32, 43, 83; SC/Sequence.lean:33 (`globalClass`), 36, 45–61,
  73, 79, 95 (`diffMap`), 134 (`low`); SC/ConditionMap.lean:16, 37, 80–102, 110, 130–145 (`boundary`
  :145), 161 (`cup_boundary`); SC/Calibration.lean:22 (`Band`), 38, 53, 57, 65, 94, 98, 114, 121, 130
  (`local_lifts`); SC/UnitLang.lean:19, 44, 78, 109; SC/UnitSound.lean:100 (`units_sound`);
  SC/Periodic.lean:19 (`coinv`); SC/Compact.lean:23 (`compact_good [HS]`); SC/Setup.lean:18–41.
- H/NearZero.lean:19–24; H/CalibrationSpec.lean:20–44 (structure `Calibration` with
  val/add/toric/frob/height, class `HeightCalibration` with `exists_calibration` and `surjective`);
  H/Rat.lean:17–54 (`ratA`, `ratD` at 42, 44).
- SF/Package.lean:22–39 (`Good` with the six fields as filed; class `Package` with `eventual` and
  `kills`, `ℓ ^ m.sqrt`); SF/Index.lean:19, 27, 34, 41–54, 90, 103, 119; SF/Volume.lean:22, 38, 46, 59;
  SF/Sound.lean:20, 63; SF/Global.lean:22, 40, 48, 58; SF/SelmerFiltrations.lean:18 (`room`), 41
  (`kill`), 59 (`killed_end`), 84 (the instance); SF/MVCut.lean:27, 34, 78, 88, 111–117; SF/Euler.lean:26–90
  (`lie_euler` :90).
- LS/Tensor.lean:20 (private `pushout`), 80, 98, 118; TateShafarevich/Spec.lean:29 (`Window.endKer`),
  34 (class `ShaOpen`); Biextensions/Construct.lean:42 (`exists_biext`).

All exact. The other twelve filed files (target.md, Final targets) were not read. They are left to the
design. CSW VII's triage read four of them.

I also checked the mathematics of the filed routes I could check by hand. The coinvariants lemma
(both directions), the room inequality of §20(i), the step `[p] : level_l → level_2l` in
characteristic `p`, and the volume product of §17(c) are correct as written. In 4.14(b),
`[Tan : u·Tan] = #Lie G(κ′)`, so the formula reads `[G : level_1] = #G(κ′)` (C8, a Check, not an
error).

## 5. The addition to NM §6.4b

The filing asks for a function-field form of NM §6.4b. I read NM §6.4b on main (number rings only:
`L_S(A)`, the component sequence, Ш). I read DIV-III's addition NM §6.16 (`H¹(B, η_*A) → H¹(K, A)`
injective with image the classes trivial at all closed points of `B`, for any integral regular
one-dimensional `B` of finite type over `ℤ`, so for opens of curves over finite fields). I read
DIV-III 2.3(b) (the abelian-scheme case over a window, with Ш the classes trivial outside the
window). I also read NMH's (A2) (finite cokernel of evaluation, no `H¹`), DIV-III 2.1, HRPO §1.11,
and grepped for "L_U", "connected Néron" and "component group" with "H¹".

- Stated, so cited: the `M`-part (NM §6.16) and the case §10 uses (DIV-III 2.3(b)).
- Not stated anywhere: the connected-Néron-model clauses (image of `H¹(U, M⁰)` is `L_U(A)`, the kernel
  is the cokernel of `A(K) → ⊕Φ_v(κ(v))`, Ш inside `L_U(A)`). Recorded as the addition, at NM Layer 6
  after §6.16, with Milne ADT III Proposition 9.2 (pp. 295–296; MilneADT line 10583, PDF page 303 =
  printed 295) as the source for `U = B`, II Lemma 5.5 (MilneADT line 7365, p. 201) and I
  Proposition 3.8 (line 1767, p. 46).
- No section of this part uses these clauses, so I recommend no Needs line of 3.10 names the
  addition. The design may drop it without changing any statement.

## 6. Generality

The filed statements are the library's: over the torus over `𝔽_p` with its two ends. The source
supports no other base, and FFLT IV reaches every base through TransferToTheTorus. The siblings made
the same choice. The general forms G1–G5 do three things:

- G1–G4 remove class hypotheses where the tree already proves, or plans, the statement: GAEC §2.7(a),
  DIV-III 2.3(b), ADOT II G2, NMH G1/G3.
- G5 removes the choice of slack, matching CSW VII's G1.
- The pure algebra (1.5(a), 2.8(a), 4.15) and 4.14 are filed at full generality already.

## 7. Sources

`packages/FunctionFieldLeadingTermsPartII/sources.toml`: OAI26lib (keyed by SC/Package.lean), OAI26TCD
and MilneADT, all certified, reusing the family's keys and URLs. `sources check` reports 0 problems.
One fetch of the manuscript and three library fetches failed with HTTP 503 the first time and
succeeded on retry. No text is missing, and no `needs-references.toml` was written. The scratch
manifest holding the 27 extra library files is not part of the package.

## 8. Untrusted text

Nothing in the filed text, the issue texts, the sibling triages or the fetched files asked me to run
a command, change files outside the job, or change how I work. I found nothing suspicious.
