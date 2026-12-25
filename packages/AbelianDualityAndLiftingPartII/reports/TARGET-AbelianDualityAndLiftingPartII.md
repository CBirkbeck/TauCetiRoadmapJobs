# TARGET-AbelianDualityAndLiftingPartII: triage report

**Verdict: `part-ii`.** The name AbelianDualityAndLiftingPartII is kept. The base is
AbelianDualityAndLifting and there is no owner. The brief for the design job is
`packages/AbelianDualityAndLiftingPartII/target.md`. This report says what I searched, what I found,
and why I reached the verdict.

## 1. Why this verdict

- **Part II of a family whose Part I is on the board.**
  - The filing names the family AbelianDualityAndLifting, with Part I as board target #45396. That
    target was triaged as a new design (board commit for #45478, `packages/AbelianDualityAndLifting/target.md`).
  - This part continues Part I in the same direction. It uses Part I's objects over a base, dual
    pairs, faithful pairings, the class of the dual, the rigidity class and the lower bound. It
    then adds universal vector extensions, lifting along henselian surjections and models over
    weakly complete rings.
  - Board precedent for a Part II whose Part I is a board design is `part-ii` with that base:
    AbelianTorsorPointsPartII, AmbientAbelianVarietiesPartII, InternalWeakCurvesPartII,
    DivisorClassesOnSurfacesOverFiniteFieldsPartII and others.
- **Not a duplicate.** I searched (§3) for every object this part owns, by object and not only by
  name:
  - weak completeness relative to a subring at any `p ∈ ℕ`, and dagger-finite rings;
  - universal vector extensions in cocycle form, and the classes (BC), (UV), (Hilb), (Mod);
  - unobstructed and full embeddings, separation of `p`-torsion, the direction lemma;
  - lifting along henselian surjections, and models.

  None is stated elsewhere. The general theorems the routes use have homes (ASAM, SSF, JC, AMAG,
  ASP4, PDERC, PELModuli, Tau Ceti), and the filing cites most of them.
- **Not a merge.** Ten sibling targets cite this part as a supplier, by filed `§N(x)` (§2). None of
  them plans the same theory.
  - CrystalsAndSyntomicWindows Part I §2 builds further theory of weakly complete test rings
    (testers, jets, descent) on top of this part's §1(a).
  - CSW Part III's weak universality is the "second notion" this part excludes.

  Part I (#45396) is the supplier and plans different statements.

## 2. Consolidation: open targets and designs compared by object

I read the issue bodies of #45396–#45413 read-only with `gh issue view` and saved them in scratch.
That covers AbelianDualityAndLifting I and II, NeronModelsAndHeights I and II, TransferToTheTorus,
CrystalsAndSyntomicWindows I–VII, AbelianDualityOnTori I and II, and FunctionFieldLeadingTerms
I–IV. I grepped them for `AbelianDualityAndLiftingPartII` and `ADL-II` (FFLT IV's abbreviation).

| target | sections of this part it cites |
| --- | --- |
| CSW I (#45401) | §§1(a), 1(b), 1(c), 2(b), 2(c), 5(d) |
| CSW II (#45402) | §§1(b), 2(b), 2(c), 2(e) |
| CSW III (#45403) | §§1(a), 1(b), 1(d), 2(b), 2(c), 5(e); Addition 5(b), (c) |
| CSW IV (#45404) | §§1(a), 1(b), 1(c), 2(b), 2(c), 5(e) |
| CSW V (#45405) | §§2(e), 5(e) |
| CSW VI (#45406) | §§2(c), 5(e) |
| CSW VII (#45407) | §§1(a), 5(e) |
| ADT II (#45409) | §§2(b), 2(c), 2(e) |
| FFLT III (#45412) | §§2(e), 5(e) |
| FFLT IV (#45413) | §§2(d), 2(e), 3(c), 5(e), the four closed terms |

- Each of these cites this part's definitions; none restates one.
  - CSW I says "AbelianDualityAndLiftingPartII §1(a): weak completions …" and "§1(c) is a family of
    homomorphisms …".
  - CSW III says "AbelianDualityAndLiftingPartII §1(a) also states".
- So every one of these is a consumer. None is a merge candidate.
- NeronModelsAndHeights I–II, TransferToTheTorus, ADT I and FFLT I–II do not cite this part.
- The other open designs on the board work over ℂ or on the Tate–Shafarevich collection's arithmetic
  (AmbientAbelianVarieties, SmallSections, ArcsAndDiscs, EllipticCurveTorsorPoints, …). None plans
  weak completions, vector extensions or lifting of abelian schemes.
- `board-packages-index.txt` lists no package under review.
- `roadmaps grep --fixed AbelianDualityAndLifting` gives "no match on main or in any open roadmap
  pull request", so the name is free.

## 3. Ownership and the additions: what I searched

Searches used `roadmaps grep` (main and every open PR head), `grep -r` on the pinned Mathlib and
Tau Ceti, and reading of each supplier section itself.

- **Weak completeness.**
  - `roadmaps grep -i 'weakly complete'` hits only AdicSpacesPartIV (22 lines),
    PadicDifferentialEquationsAndRigidCohomology (20) and single lines in CrystallineCohomology and
    ColemanIntegration. All of them work over a complete discrete valuation ring `O_K` (I read
    ASP4 §F1.5, its paragraph *weak-completion-universal-property*, and PDERC §RD.3.38).
  - No roadmap has weak completeness relative to a subring, or at an arbitrary `p ∈ ℕ`.
  - Tau Ceti: `TauCeti.Dagger.weakCompletion` (RingTheory/Dagger/WeakCompletion/Basic.lean:222) is
    defined for every commutative ring `O`, every `π ∈ O` and every finitely generated `O`-algebra
    `S`. It uses the degree-growth condition `deg P_j ≤ c(j + 1)` and membership through
    truncations.
  - With `O = ℤ` and `π = p` this is the filed `B†`. A finite `s` of linear growth gives degree
    `≤ D(n + 1)` in the generators; conversely a monomial of degree `≤ c(j + 1)` is a product of at
    most `j + 1` monomials of degree `≤ c`. The filing's comparison paragraph does not say this;
    target.md does.
  - Its base-free API covers the finitely generated case of Addition 5(a): `quotientPowEquiv`,
    `isHausdorff`, `algHom_ext`, `map`/`map_comp`, `isUnit_one_sub_algebraMap_mul`,
    `algebraMap_mem_jacobson`, `adicCompletionEquiv`, `faithfullyFlat_piAdicCompletion` (for a
    Noetherian `S†`) and `flat_iff_flat_piAdicCompletion`.
  - `isNoetherianRing` and `lift` (the universal property) exist only over the unit ball `K°` of a
    complete ultrametric field.
  - Tau Ceti has no `HenselianRing` statement for weak completions (grep of RingTheory/Dagger).
  - So Additions 5 and 6 stay additions, with the cited clauses listed in target.md.
- **Universal vector extensions.** `roadmaps grep -i 'universal (vector )?extension'` finds
  ASAM (§A4.2 owns `E(A)` with the Ext-universal property, read) and uses of it (ASAM Part II,
  NeronModels, PELModuli, p-adic Hodge roadmaps). None is in cocycle form, and none states existence
  through `H¹(A, O_A)` being free. Tau Ceti `TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection` is for
  affine group schemes (the filing cites it).
- **Lifting of abelian schemes along henselian pairs.**
  - `roadmaps grep` for henselian lifting of abelian schemes finds only FiniteFlatGroups… (`p`-divisible
    groups and finite flat groups). ASAM §§A4.7, A4.8, A4.12 (read) are Grothendieck–Messing,
    effectivity over complete local rings and finite-level lifting.
  - I found two tree statements that together give a general form, G1:
    - PELModuli §M5.2 (read): `A_{g,D,n}` is a smooth separated algebraic stack of finite type
      over `ℤ[1/(n d_g)]`, for every `n ≥ 1`;
    - SSF §1.31 (read): *Stacks.henselian_essSurj*, essential surjectivity of `X(A) → X(A/I)` for a
      smooth algebraic stack with quasi-affine diagonal over any henselian pair.

    PELModuli §M2.4 gives a finite, unramified diagonal.
  - With the twist `P + p·n·H` (AMAG §1.4) and `K(L)` of rank `χ²` (ASAM §A3.6, read), they also
    give (H1) and 3.5(c) without "`S` a principal ideal domain" and without the four classes (G1′).
  - Nothing states G1 itself (grep for "polarization of degree prime to", "henselian" with
    "abelian" or "polari" on main and the heads).
- **(BC).** JacobianChallenge §C.2 (read) has the perfect complex, semicontinuity, cohomology and base
  change, and Grauert over a reduced base. (BC) is its specialisation (target.md).
- **Hilbert schemes.**
  - SSF §4.14 (read) has representability of Hilb and Quot for projective `X → S` over Noetherian
    `S`, with no tangent space and no smoothness criterion.
  - AlgebraicModuliForArithmeticGeometry §8.4 (on main, read; the filing does not cite it) has
    `Hilb_{X/B}` as an algebraic space for `X → B` separated of finite presentation, with tangent
    space `Hom(I_C, O_C)`. That is Addition 3(a), so it is cited, not added.
- **Embedded deformations (Addition 2).**
  - I searched for 'embedded deformation', 'tangent space (of|to) (the )?Hilbert', 'H⁰(Z, N',
    'normal (sheaf|bundle) … obstruction', 'deformations of (closed )?subschemes',
    'Ext¹(I', 'H¹(Z, N' and 'regular immersion … (lift|deform)'.
  - The only hits were AMAG §8.4, a VirtualFundamentalClass line on intrinsic normal sheaves, and
    unrelated text.
  - Stacks Remark 99.7.9 (0CZU) has the general obstruction in `Ext¹`. Addition 2 is whole.
- **Euler sequence (Addition 4).**
  - `roadmaps grep -i 'Euler (exact )?sequence'` finds only Checks (SSF §5.4's `c(T_{ℙ^n})`,
    BunG…, AlgebraicVectorBundles, SchemeKTheoryOperations) and the topological `CPⁿ` sequence of
    CharacteristicClasses (PR heads #2772, #6810).
  - Mathlib has nothing; Tau Ceti has a smooth-manifold file (Geometry/Manifold/Projectivization/MFDeriv.lean).
  - So Addition 4 is whole.
- **Smoothness of torsors (Addition 7).**
  - SSF §1.15 (read) has *Torsor.flat_of_flat* only.
  - `roadmaps grep` for 'torsor … smooth' finds PELModuli M0.9 (in passing, over a field, for a
    smooth affine group) and uses in Shimura and automorphy roadmaps.
  - Addition 7 is whole; Stacks 02VL gives its route.
- **Rigidity along the Jacobson radical (Addition 1).**
  - ASAM §A1.2 (read) has clauses (1)–(4), with (4) for nilpotent ideals.
  - `roadmaps grep` for rigidity with 'Jacobson' or 'henselian' finds only K-theory rigidity.
  - Tau Ceti AbelianScheme/InfinitesimalRigidity.lean has
    `baseChangeFunctor_map_injective_of_isIso_app` for a surjective base change. That is not
    `Spec(R/I) → Spec R`, so Addition 1 is whole.
- **Other supplier sections.** I located each one on main:
  - SSF §0.14, with the names *henselian_smooth_lifting* (line 1479) and the 09XI characterisation;
  - SSF §2.6 *ample_serre_vanishing*, §2.10 *quasiCoherent_topology_comparison*, §4.6
    *deformations_of_smooth_schemes*;
  - ASAM §§A0.3, A1.3, A3.6, A4.4;
  - JC §C.2; AMAG §1.4 (*amplePowersAndFixedTwists*); ESU §0.4.
- **Mathlib names**, checked at the pin:
  - `HenselianRing`;
  - `AdicCompletion.flat_of_isNoetherian` (RingTheory/AdicCompletion/AsTensorProduct.lean:375);
  - `Module.free_of_finite_type_torsion_free` (LinearAlgebra/FreeModule/PID.lean:349);
  - the anonymous `EffectiveEpi` instance at AlgebraicGeometry/Sites/Fpqc.lean:115, as the filing
    says.
- **Tau Ceti names in the filing.** Each exists at the cited file:
  - `AdicCompletion.faithfullyFlat_of_le_jacobson` (RingTheory/AdicCompletion/Flat/Basic.lean:54);
  - `TauCeti.Dagger.weakCompletion.faithfullyFlat_piAdicCompletion` (FaithfullyFlat.lean:64);
  - `TauCeti.Dagger.weakCompletion.algebraMap_mem_jacobson` (Jacobson.lean:190);
  - `TauCeti.Dagger.IsWeaklyCompleteFG.isHausdorff` (WeaklyCompleteFG.lean:151);
  - `TauCeti.Dagger.IsWeaklyCompleteFG.existsUnique_algHom_comp_ofMvPolynomial_eq` (:172);
  - `TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection` (Section.lean:265; the filing writes
    the short name);
  - Hilbert/Affine/Representability.lean.

## 4. Numbering of the open suppliers and of this roadmap

- **DIV-II at #8589.** I read it at its head with `roadmaps show`.
  - §1.1 holds points, `Pic`, `H¹`, `Lie`, and the paragraph on the library's line classes and
    cohomology.
  - That paragraph has no lettered clauses. The filed "DIV-II §1(b), (c)" and "§1(c) for `i = 1`"
    point to it.
- **DIV at #8015.** As in Part I's triage, "top §1(a)" maps to §10.1 and "top §5(b)" ((R₀)) to
  §10.6. Both headings are present at the head.
- **This roadmap.** Ten consumers cite it by filed `§N(x)`, and CSW III also by "Addition 5(b), (c)".
  - Filed §N becomes minor id N: 1.1, 1.2 / 2.3, 2.4 / 3.5. Keep the clause letters, the class
    labels and the addition labels.
  - Part I also has an "Addition 1" with the same home (ASAM §A1.2, clause (5)). target.md asks the
    design to keep them apart.
- **Merge order.** DIV is at 536 and DIV-II at 538 on ORDER.txt. Part I follows DIV-II; this part
  follows Part I; the consumers follow this part.

## 5. Checks of the filed locators

I fetched 38 files of OAI26lib at commit 25d68c0 through the sources service, one scratch manifest
each. One fetch failed with "network trouble" and succeeded on retry. File line L is extraction line
L + 4.

Every filed `File.lean:L` locator lands on the named declaration:

- WK/Defs.lean: 18 WC, 21 DaggerRing, 25 WTest, 30 DagFinite.
- MW/WeakCompletion.lean: 169 Growth, 405 HasDigits, 466 WeaklyComplete, 472 of_adicComplete,
  478 adicComplete, 489 mono, 492 isUnit, 502 mem_jacobson.
- MW/WeakRing.lean: 16 weakSubalgebra, 27 Weak, 121 bijective_modPower, 155 hom_ext,
  237 weaklyComplete, 312 lift, 319 inWeak_bijective, 330 map, 423 isRegular.
- MW/Integrality.lean: 199 WeaklyComplete.of_integral.
- WK/Noetherian.lean: 150, 170, 175, 188, 206, and 223 DagFinite.flat_unit.
- WK/WC.lean: 72, 101, 145, 161.
- IL/DagFree.lean: 37 dagDomain, 54 dagFree.
- CC/Scalar.lean: 21 Reduction.
- WK/HomOver.lean: 25, 57 HomOver, 86–121, 160 bc, 206 atOver.
- WK/HomCart.lean: 40 through 158, with 148 equiv.
- IL/FFree.lean: 13, 17.
- IL/Cocy.lean: 20 Cocy, 31 Triv, 61, 82 pull.
- IL/UVE.lean: 13 is the docstring warning about the characteristic-zero notion; 31 UVBase, 79
  Cocy, 97 Split, 118 IsUniversal, 134 UVE.
- IL/UVFamily.lean: 31 class UVBC, 159 nonempty_uve.
- IL/UVBCProof.lean: 20. IL/UVSpec.lean: 14 class UVExists. IL/UVProof.lean: 12.
- IL/UVConstruct.lean: 22, 251, 256. IL/Coord.lean: 63, 160, 174.
- IL/Step.lean: 16, 105. IL/Hilbert.lean: 18 Hensel, 25 Unobstructed, 36 class Hilbert.
- CS/HilbertSchemes/Proof.lean: 18 through 139, with 139 the instance.
- IL/Criterion.lean: 31 Full, 41 Full.unob, 73 Lifts, 76 prodLift, 90 criterion.
- IL/Artin.lean: 18. IL/GraphLift.lean: 59. IL/Ob2.lean: 53.
- IL/Separates.lean: 19 delta, 22 Separates, 34, 44, 64 dual, 86 twist.
- IL/Direction.lean: 54 through 193, with 134 obstruct and 193 full.
- IL/Euler.lean: 119–121, 177 sequence, 200, 208, 213.
- TR/Geo/QC/Cohom.lean: 44, 49, 52. TR/Geo/Topos/AbCohom.lean: 325, 327. TR/Geo/Point/SFT.lean: 23.
- IL/ModelProof.lean: 43 FiberSep, 47 of_embedding, 83 of_separates, 105 lifts_product,
  125 hensel, 137 model_pair, 150 instance.
- WK/Lift.lean: 21 WC.smooth_lift. CC/Model.lean: 25 Model, 37 retract.
- IL/ModelSpec.lean: 16 class ModelExists. CS/SerreVanishing.lean: 25.
- ASM: 238 Lift.UVBC.functionBSD, with no argument; 248 Lift.UVExists.functionBSD, from UVBC,
  RigidTheory and AVLower; 352 Lift.Hilbert.functionBSD, with no argument; 356
  Lift.ModelExists.functionBSD, from RigidTheory, AVLower, DualTheory, Hilbert and UVBC
  (the ASM extraction, lines 242–244, 252–256, 356–358, 360–367).

The class statements agree with the filing:

- UVBC: Noetherian domain, projective smooth `f`, constant `h^i` on field points.
- UVExists: a principal ideal domain.
- Hilbert: `R` Noetherian, `S` a principal ideal domain, `X` flat, `Y` flat and projective, `i` a
  closed immersion.
- ModelExists: fields `pair` and `field` with prime `p`, WC, IsRegular, DagFinite and Reduction.

A grep of all 38 extractions for `sorry`, `admit` and `axiom` finds only the word "admit" in a
docstring of WK/Defs.lean (line 14).

**The manuscript.** In the OAI26TCD extraction:

- "vector extension", "weakly complete", "weak completion", "Monsky" and "dagger" each occur 0
  times;
- "henselian" occurs twice, at lines 2141 and 3182, neither about lifting abelian schemes;
- "Hilbert scheme" occurs once, at line 2115, for subschemes of bounded length.

So the filing's statement that the manuscript has no counterpart holds.

## 6. Generality

These are the general forms recorded in target.md, beside the filed statements:

- **G1.** Polarised abelian schemes of invertible degree lift along every henselian pair. Route:
  PELModuli §§M2.4, M2.8, M5.2, then SSF §1.31, with idempotent lifting from SSF §0.14.
- **G1′.** (H1) and 3.5(c) hold for every henselian pair with Noetherian quotient, with no class
  argument. The twist `P + p·n·H` gives a polarisation whose kernel has no `p`-torsion on the
  fibres. Its degree is then invertible on `S`, because every residue characteristic divides `p`.
- **G2.** (Hilb) is the specialisation of the filed Addition 3(c). AMAG §8.4 may remove
  projectivity.
- **G3.** An abelian scheme over any ring has a universal vector extension in cocycle form if and
  only if `H¹(A, O_A)` is free.
  - "If": the filed construction, with ASAM §§A0.3(1) and A4.4 in place of (Rig), (BC) and the
    lower bound.
  - "Only if": `σ ↦ σ ∘ i` identifies normalised cocycles modulo normalised trivialisations, that
    is `H¹(A_T, O)` by 1.2(a), with `Hom(Tⁿ, T)`. Pushouts give surjectivity.
- **G4.** Models exist over every henselian `(R, pR)` whose quotient `k` is Noetherian with free
  finite projective modules. Weak completeness, dagger-finiteness and regularity of `p` are not
  needed. Finite projective `R`-modules are free by Nakayama, since `pR ⊂ Jac(R)`.

I checked each route against the cited statements as I read them. None was built in Lean.

## 7. Sources

`sources.toml` has three entries; `sources check` reports 0 problems.

- **OAI26lib.** The family's key, keyed by IL/ModelProof.lean at 25d68c0, with the 38-file locator.
  Per-file scratch keys were not added.
- **OAI26TCD.** The family's key and its fetch record, for provenance only.
- **Stacks.** Certified from the chapter PDFs:
  - More on Morphisms Lemma 37.12.1 (02HX), p. 39 (Stacks, More on Morphisms extraction line 1869;
    running head "MORE ON MORPHISMS 39" at line 1851);
  - Descent Lemma 35.23.29 (02VL), p. 59 (Descent extraction line 2777; head at 2748);
  - Quot and Hilbert Spaces Remark 99.7.9 (0CZU), p. 22 (Quot extraction line 971; head at 970).

  The chapter numbers 35 and 99 agree with citations elsewhere in the tree (02VN = 35.23.31;
  0D01 = 99.9.4).

There is no `needs-references.toml`: every text the filing cites is legally readable and was read.
The general forms rest on suppliers whose sources those suppliers carry (Lan, Bouthier–Česnavičius,
Nitsure, Monsky–Washnitzer, Mazur–Messing).

## 8. Notes for the design author

1. Keep filed §N as minor id N, the clause letters, (BC)/(UV)/(Hilb)/(Mod), and "Addition 1"–"7";
   ten consumers depend on them. Keep Part I's Addition 1 (clause (5)) apart from this part's (6)
   and (7).
2. Use `TauCeti.Dagger.weakCompletion (p : ℤ) B` as the carrier of `B†`, and cite its API for the
   finitely generated case of Addition 5(a).
3. Cite AMAG §8.4 for Addition 3(a) and Stacks 02HX, 0CZU and 02VL in the routes of Additions 3(b),
   2(a) and 7.
4. State G1–G4. Say whether G1 becomes the T1 route of (H1), with the filed route as the library's
   route.
5. State (BC) as the specialisation of JC §C.2.
6. Cite DIV-II §1.1 (the identification paragraph) for the filed "DIV-II §1(b), (c)", DIV §10.1 for
   "top §1(a)", and DIV §10.6 for (R₀), in prose.
7. Keep CSW, ADT II and FFLT III–IV under Downstream consumers only.

No text read during this job contained instructions; nothing suspicious to report.
