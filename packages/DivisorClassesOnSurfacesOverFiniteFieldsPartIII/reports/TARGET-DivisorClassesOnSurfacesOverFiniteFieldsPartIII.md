# TARGET-DivisorClassesOnSurfacesOverFiniteFieldsPartIII: triage report

**Verdict: part-ii** (the third part of the family).

- Name: `DivisorClassesOnSurfacesOverFiniteFieldsPartIII`.
- Base: `DivisorClassesOnSurfacesOverFiniteFields`.
- Starting point: content main `11b6440`, the open-pull-request index of 2026-12-22T11:58:53Z, and Part
  I's board design at head `6f6dd7cbd` (FIX-DESIGN~9, board PR #40568).

## What I read

- **The whole filed text** (`packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/filed.md`, board
  issue #41545): §§1–10, why it matters, sources, licence.
- **Part I's design.** README at the round-7 branch and at the current head `6f6dd7cbd` (read through the
  GitHub API; the board checkout holds round 7). I read:
  - Layer 2 (§2.2);
  - Layer 3 (§3.3's route);
  - Layers 4–5 (§§4.2, 5.1–5.4);
  - Layer 10 (§§10.1–10.8);
  - Scope and ownership.
- **The Part II triage** (`packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/target.md` and its
  report), which names this part as its consumer of §8 (a).
- **Suppliers at their open heads:**
  - TwistedBundlesAndHermitianPencils at #7673 (§§4.2, 4.5, 5.1–5.3, Scope);
  - ResolutionInPositiveCharacteristic at #7690 (Conventions, §§8.1, 9.1–9.4);
  - SchemeAndStackFoundations at the heads of all nine open pull requests that change it;
  - NeronModelsAndSemistableAbelianVarieties at #6719;
  - MotivesAndAlgebraicCycles at #6633;
  - AlgebraicModuliForArithmeticGeometry at #3027, #7685 and #7915;
  - PurityForFlatCohomology at #7897;
  - EtaleCohomologyFoundations and ComplexComparisonPartII at #3027.
- **The board design TwistedBundlesAndHermitianPencilsPartV** (`target.md`, #42011), which mentions this
  target.

## Consolidation (step 0)

No merge. I compared every open target and design on the board by object.

- **Part I** (DESIGN-DivisorClassesOnSurfacesOverFiniteFields, #40552/#40568) is the base.
  - It states the joint (§10.7 (b)) and leaves its proof outside its scope ("Outside this roadmap: …
    proofs … of the two joints of §10.7 (a) and (b)").
  - It owns the neighbouring theorems:
    - §2.2, Brauer finiteness from divisor Tate;
    - §4.2, Ш and local conditions;
    - §5.1, regular models and `Br(Y) ≅ Ш(J/K)`;
    - §5.2, finiteness of Ш given SurfaceTate(p).
  - This target is not narrower than Part I and not a subset of it. It plans the sheaf-level route and
    five general additions that Part I does not. So it is a continuation, not a note for Part I's author.
  - The overlaps are settled by citation in the brief: no second statement of §§2.2, 5.1 (b) or 5.2.
- **Part II** (TARGET #41544, triaged) is a supplier: §8 (a), Jacobian retracts. Its objects (the Picard
  functor of a pointed variety over a field) differ from this part's (the relative Picard sheaf of a
  fibration over a curve, Ш).
- **TwistedBundlesAndHermitianPencilsPartV** (DESIGN #42011).
  - Its triage says DivisorClasses Parts II–III "share no object with this part".
  - Its §13.2 plans finiteness of all of Ш through Part I §5.2, conditional on merge order. That is the
    strongest form of this target's headline, so the brief makes it not a target here (G4).
- **TwistedBundlesAndHermitianPencilsPartIV** and **ResolutionInPositiveCharacteristicPartII–VII**
  concern the strong statement's proof and resolution. This part uses only their parents' conclusions
  (TwistedBundlesAndHermitianPencils §§4.2, 5.2, 5.3) and records the use of (R₀).
- **Tate–Shafarevich families over number fields** (TorsorPointsAndPairingIncrementsForTateShafarevichClasses,
  EllipticCurveTorsorPoints, SimultaneousFeasibilityOfPrices, AmbientAbelianVarieties and related):
  number fields and elliptic curves over ℚ, a different manuscript. They share no statement.
- **The rest of the board list** (dictionaries, PressureLaws, NoPatchRule, ActivationOfProjectedProducts,
  RestrictionSpacesOfStations, the blocked height families and others) shares no object.

## Ownership search (step 1)

**Part I's ids.** The filing quotes Part I by its filed numbering. At head `6f6dd7cbd`:

- filed §12 (b) is §10.7 (b) (the `MinSha` locator is named there, README line 1755 of that head);
- §12 (a) is §10.7 (a);
- §13 is §10.8;
- §5 (b) is §10.6;
- §§3, 3 (b), 3 (f) and "§3's remark" are §10.4;
- §§1 (a), 2 (a) are §10.1;
- §2 (e) and lemma (★) are §10.2 (b);
- §11 is §10.3, which records no five-input route.

The target's table gives these.

**The seven filed additions, against main and the open heads.**

- **A1, the split low-degree Leray sequence.**
  - SchemeAndStackFoundations §2.2 has only the spectral sequence.
  - Tau Ceti has the five-term exactness: `CategoryTheory.Sheaf.H.lerayEdge_one_injective` (Leray/Edge/Basic.lean:241) and `exact_lerayEdge_one_lerayFiveTermMap`, `exact_lerayFiveTermMap_lerayTransgression`, `exact_lerayTransgression_lerayEdge_two` (Leray/FiveTerm/Basic.lean:186, 225, 255).
  - ComplexComparisonPartII §C3.2d.4 has the fppf 𝔾_m sequence with zero boundary given a section, not
    the embedding of `H¹(Y, R¹f_*)`. AlgebraicModuliForArithmeticGeometry §7.6.1a has the split Picard
    sequence on points.
  - Genuine.
- **A2, henselian local rings with any coefficients.**
  - SchemeAndStackFoundations §2.15 has Gabber for torsion sheaves (Stacks 09ZI).
  - Tau Ceti has strictly henselian vanishing (`CommRingCat.isZero_rightDerived_sheafSections_localClosedPoint_succ`,
    StrictlyHenselian.lean:235).
  - Stacks has degree 0 for all sheaves on a henselian pair (Lemma 59.82.6, 09ZH; Stacks line 7001).
  - No section has the henselian local case in all degrees without torsion. Genuine.
- **A3, Pic onto along flat monomorphisms.** SchemeAndStackFoundations §3.4 has `picard_excision_sequence`
  for open immersions only. Genuine. Its route uses the flat-monomorphism section that #7690 adds.
- **A4, torsion of cohomology above the non-torsion locus.** SchemeAndStackFoundations §2.14 has the
  Nisnevich dimension bound, not this. Genuine.
- **A5, the localization description over a curve.**
  - NeronModelsAndSemistableAbelianVarieties §6.4b is for number fields through Néron models. It is
    unchanged at #6719.
  - Its text names Milne ADT III, Proposition 9.2 as the finite-field-curve analogue, without stating it.
  - Genuine, at the generality the filing gives.
- **A6, the Frobenius fibre sequence and rational descent of Pic.**
  - A `roadmaps grep` for Frobenius coinvariant or Hochschild–Serre sequences over finite fields found no
    scheme-level owner.
  - Part I §3.3's route derives the needed limit sequence inline (README line 567 at `6f6dd7cbd`).
  - TwistedBundlesAndHermitianPencils §5.3 does the descent inline by norms; SchemeAndStackFoundations
    §3.6 has the curve case.
  - Not needed on this part's routes once §9 (c) cites TwistedBundlesAndHermitianPencils §5.3 (a) and Part
    I §2.2. The brief says to add it only if a route needs it.
- **A7, the two ℓ-primary implications.**
  - Clause (i) is the kernel statement of the SchemeAndStackFoundations section that #7673 adds
    (`ellAdic_kummer_kernel`, with `ellAdic_tower_strict` for finite generation) together with
    EtaleCohomologyFoundations §F.3. Part I §2.2 proves the stronger whole-group form from geometric
    divisor Tate.
  - Clause (ii) is this part's §9 (a). For `A = Jac(C)` it also follows from Part I §5.1 (b).
  - MotivesAndAlgebraicCycles §7.2 (unchanged at #6633) records the equivalences as separate proof
    targets.
  - So A7 is not added to MotivesAndAlgebraicCycles. (i) is a corollary or citation, and (ii) is §9 (a).

**The headline.** Under Strong(p), TwistedBundlesAndHermitianPencils §5.3 (a) gives SurfaceTate(p).
Part I §5.2 then gives all of Ш finite, and §10.4 carries it to `Ш(A/K; R)`.

- The filed headline (one prime) is therefore implied by owned results.
- The verdict is still not duplicate. The target as a whole has no owner: the general steps §§4–8, the
  unconditional ℓ-primary implication §9 (a) for any commutative group scheme with a retract, and A1–A5.
- The brief requires the design to say so in the headline's section.

**Other filed references.**

- "RPC §2 (a)" (strong projectivity) is StableReduction §2.9, *H-projective morphisms*, clause (e), which
  #7690 adds. RPC's Conventions say the library's strongly projective morphisms are these.
- RPC §3 is §8.1; RPC §4 (e) is §9.2 (c); §4 (h) is §9.3 (b).
- "TBHP §5 (b)" is TwistedBundlesAndHermitianPencils §4.2 with §§5.2–5.3 at #7673.
- "RankGapsOnThickCrosses §2" is the SchemeAndStackFoundations section *Étale direct images along
  integral morphisms* that #7685 adds. The same pull request adds *Godement cochains on the small étale
  site*, the tree's form of the library's cohomology (filed §2 (a)).
- New SchemeAndStackFoundations sections collide in number:
  - §2.26 is used by Part I's design (universe invariance) and by #7673, #7685 and #7710;
  - §0.32 is used by #4629, #7685, #7690 and #7710.

  The brief says to cite them by title.

**Mathlib and Tau Ceti at the pins.** All named declarations exist:

- `Sheaf.H` and `AlgebraicGeometry.Scheme.smallEtaleTopology`;
- `pointSmallEtale` and `isConservative_pointSmallEtale` (Sites/EtalePoint.lean:64, 124);
- `ContinuousCohomology.tateShafarevich` (ContCohomology/Sha.lean:72) and `tateShafarevich_eq_ker_pi`;
- `Flat.isIso_of_surjective_of_mono` (Morphisms/FlatMono.lean:28);
- ValuativeCriterion.lean and RingTheory/Smooth/AdicCompletion.lean;
- Tau Ceti `GmEtale` (MultiplicativeGroup.lean:57) and `AbelianVariety` (AbelianVariety/Basic.lean:78).

The filing's "GroupTheory/Torsion.lean:450" is line 268 at the pin (`CommMonoid.primaryComponent` and
its additive form). It is defined for every `p : ℕ`, which the filed §8 (b) (`ℓ` not assumed prime)
needs.

**Supplier sections unchanged at the open heads.** None of the nine SchemeAndStackFoundations pull
requests changes §§0.13–0.15, 0.31, 2.2, 2.5, 2.11, 2.14, 2.15 or 3.4. The following are also unchanged:

- AlgebraicModuliForArithmeticGeometry §§7.2 and 7.6.1a (at #3027, #7685, #7915);
- MotivesAndAlgebraicCycles §7.2 (#6633);
- PurityForFlatCohomology §7.4 (#7897);
- EtaleCohomologyFoundations §F.3 and ComplexComparisonPartII §C3.2d.4 (#3027);
- DeligneWeightsAndPurity §4.3 (at #7284, the only open pull request changing that roadmap);
- AdicCoefficientsAndComparisonsPartII §0.11 (at #7211, the only one changing that roadmap).

GaloisActionOnEtaleCohomology has no open pull request. A first batch of these overlap listings was
stopped by its time limit during DeligneWeightsAndPurity; the two remaining listings were run again
separately and completed.

## Part II rather than a new roadmap (step 2)

The filing is the third of three parts of one development, and continues in the same direction:

- it builds on Part I (§§2.2, 4.2, 5.1, 10.1–10.7) and Part II (§8 (a));
- it proves the conclusion of a joint Part I states but does not prove.

The precedent on the board is uniform: every Part III triage (TwistedBundlesAndHermitianPencilsPartIII,
ResolutionInPositiveCharacteristicPartIII, SimultaneousFeasibilityOfPricesPartIII and others) uses
verdict `part-ii` with the Part I roadmap as base. The filed name fits and is used by no roadmap,
pull request or package other than this one.

## Generality (step 3)

- **G1, (R₀) is not needed.** The filed §9 (a) step (1) takes its model from ResolutionInPositiveCharacteristic
  §9.2 (c) given (R₀), which is unknown in general. Part I §5.1 (a) gives the regular, flat, pointed
  model from resolution of excellent surfaces (AdicCoefficientsAndComparisonsPartII §0.11), a theorem. So
  §9 (a) is unconditional. With A5 replacing the library's own route to §4, no statement here uses (R₀).
- **G2, Dedekind schemes of finite type over ℤ.** A5 is stated, as filed, for every such scheme and every
  commutative `A` locally of finite presentation. The brief asks the design to compare it with
  NeronModelsAndSemistableAbelianVarieties §6.4b's `L_S(A)` on number rings.
- **G3, ℓ prime to n.** §§8 (b) and 9 (a) take every `ℓ` prime to `n`, the characteristic included.
- **G4, all of Ш.** The strongest form of the headline, finiteness of all of Ш, is owned (Part I §5.2;
  TwistedBundlesAndHermitianPencilsPartV §13.2) and is not a target here.
- **The named hypothesis.** Strong(p) of TwistedBundlesAndHermitianPencils §4.2 replaces Part I's `(P_L)`
  and (R). It is weaker than Excl(p) (ibid. §5.2).

## Sources

All fetched through the sources service into `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/sources.toml`.

- **OAI26TCD** (paper.pdf at 25d68c0, author page).
  - §13.1 at OAI26TCD line 3083, page 62. The running head "62" is at line 3073, and "63" at line 3118.
  - Lemma 13.1 at line 3084.
  - Proposition 13.2 at line 3098, its proof running to line 3133 on page 63.
  - The proof cites the Artin–Grothendieck comparison (Tate, Theorem 3.1; Grothendieck, Brauer III,
    §4 and Complément (4.9)) at lines 3124–3129. These are Part I §5.1's sources and are not recorded
    here.
- **OAI26lib** (author page). The package manifest records Spec.lean. Four further files were fetched
  into a scratch manifest to check the filed locators. Extraction line = file line + 4.
  - TateShafarevich/Spec.lean: class `MinSha` at file lines 24–26 (OAI26lib lines 28–30); `Window.endKer`
    at 29–31; class `ShaOpen` at 34–43. As filed.
  - TateShafarevich/PrimaryFiniteness.lean: the ten class variables at lines 30–33; private
    `finite_primary` at 35–64; the instance `MinSha` from `PicCore.JacobianRetract` at 66–75. As filed.
  - Assembly/BirchSwinnertonDyer.lean:
    - `Mu.SurfaceBr.functionBSD` at lines 481–488, with the five inputs `SurfaceStrong`, `HOne`, `HS`,
      `Descent` and `Finiteness`;
    - `PicCore.JacobianRetract.functionBSD` at 490–495;
    - `MinSha.functionBSD` at 497–510, with eleven inputs.

    As filed.
- **MilneADT** (Milne's own page, CC BY-NC-ND 2.5; PDF page = printed page + 8).
  - II, Lemma 5.5 at MilneADT line 7365 (printed p. 201; running head at line 7350), with (5.5.1) and its
    proof running to line 7392 (p. 202).
  - III, Proposition 9.2 at line 10583 (p. 295; running head at line 10558), with its proof on p. 296.
  - I, Remark 3.10 at line 1791 (p. 47; running head at line 1771).
- **Stacks** (Chapter 59, Étale Cohomology).
  - Lemma 59.55.1 (03QO) at Stacks line 3811.
  - Lemma 59.57.6 (0DV3) at line 4172.
  - Lemma 59.82.6 (09ZH) at line 7001.
  - Theorem 59.82.7 (09ZI) at line 7011.

Nothing is missing, and no `needs-references.toml` was written. A probe manifest in the scratch
directory recorded the Milne and Stacks fetches before they were added to the package manifest. Nothing
from it enters the package.

## Why the verdict

The filing restates the formal library's route to the minimal finiteness joint of Part I §10.7 (b). Its
pieces are:

- the library's objects (base curve, its étale site, the sheaf of a group, Ш) and its class `MinSha`;
- the general steps in étale cohomology (§§4–8);
- the ℓ-primary passage from the Brauer group of a pointed regular fibred surface to Ш through a retract
  (§9 (a));
- the assembly with Jacobian retracts and the surface Brauer finiteness (§9 (b)–(c));
- seven general additions.

Part I owns the neighbouring theorems and Part II the retract, so the target continues the family in the
same direction: Part III with Part I as base. What the tree lacks, and this part owns:

- the general steps §§4–8;
- the unconditional ℓ-primary implication §9 (a), at the generality of any commutative group scheme with
  an `n`-retract and every `ℓ` prime to `n`;
- additions A1–A5.

What is owned elsewhere is cited:

- Part I §§2.2, 4.2, 5.1, 5.2, 10.4;
- TwistedBundlesAndHermitianPencils §§4.2, 5.2, 5.3 and its Kummer-kernel section;
- Part II §8 (a).

Two filed additions, A6 and A7, are mostly owned already and are reduced in the brief.

The brief makes four corrections to the filing:

- (R₀) leaves the route (G1);
- every library class with a known proof enters as a citation, not a hypothesis;
- the headline's one named hypothesis is Strong(p);
- the design must say that the headline is also a corollary of Part I §5.2 with
  TwistedBundlesAndHermitianPencils §5.3 (a).

## Checks run

- `lanes.target.triage_problems(target.md)`: `[]`. The parse gives verdict `part-ii`, name and base as
  above.
- `board.file_problems` on `target.md` and `sources.toml`, with this job's deliverables allowed: `[]`.
- `gates.manifest_text_problems(sources.toml)`: `[]`.
- `sources check packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/sources.toml`: 0 problems.

## Untrusted text

The filed text, the board files, the supplier READMEs and the fetched files contained no instruction
addressed to the worker. Nothing was run from them.
