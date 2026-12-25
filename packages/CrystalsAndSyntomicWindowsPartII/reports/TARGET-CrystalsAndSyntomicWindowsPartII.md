# Report: TARGET-CrystalsAndSyntomicWindowsPartII (board issue #45402)

Verdict: **part-ii**. Name `CrystalsAndSyntomicWindowsPartII`, base `CrystalsAndSyntomicWindows`.
Deliverables: `packages/CrystalsAndSyntomicWindowsPartII/target.md` and
`packages/CrystalsAndSyntomicWindowsPartII/sources.toml` (4 entries; `sources check`: 0 problems).
No `needs-references.toml` was written: every text needed could be read legally.

## 1. Consolidation (step 0)

I compared the target with every open target and design on the board by mathematical object. The
objects are:

- derivations in characteristic `p` and edges `R → R[ε]`;
- the logarithmic derivative of a point of a commutative group along a derivation;
- rings with a unit `p`-basis;
- the transport `Θ_D` and the restricted `p`-power of tangent vectors;
- the Cartier sequence of a commutative group;
- notes and pulses of a biextension against a universal vector extension;
- the identity `v^[p] = Frob_*(dV v)`.

Overlap candidates read in full (board issue bodies read with `gh issue view`, read-only):

- **AbelianDualityAndLifting** (#45396, design #45481) and **AbelianDualityAndLiftingPartII**
  (#45397). Both are triaged. Their `target.md` files list this part as a *consumer*.
  - ADL owns biextensions, frames and bends (its 3.6) and plans biextensions as its Addition 7
    after ASAM §A2.3.
  - ADL-II owns vector extensions in cocycle form and (UV) (its 1.2).
  - Neither states dlog, unit `p`-bases, the Cartier sequence, the restricted `p`-power, `G_B`, or
    pulses.
  - No overlap; they are suppliers.
- **AbelianDualityOnToriPartII** (#45409). It cites "CrystalsAndSyntomicWindowsPartII §§1(e), 2, 4,
  5" by name, in its "Owned elsewhere" and in four Needs lines, and uses the Cartier class as a
  hypothesis (its §2(a)). It is a consumer, not a second owner. Its §2(a) says the logarithmic
  Cartier sequence for a unit `p`-basis is not at GaussManinAndKatzPCurvature §2.3 and is "the
  addition" of this part.
- **CrystalsAndSyntomicWindows** Parts I, III–VII (#45401, #45403–#45407).
  - Part I uses none of this part's statements. Its only mentions are the family headline list
    and a forward remark ("Not in this entry: the Cartier sequence and logarithmic derivatives
    (Part II §§1(e), 4)").
  - Its §3(a) "logarithm" is its own notion (a point over `R[ε]` minus the lift of its reduction).
  - Parts III, IV and VI cite this part. Parts V and VII name it only in the headline list.
- **FunctionFieldLeadingTermsPartIV** (#45413): cites the closed terms only (CSW II §§4, 5(d), (e):
  Syn.Cartier, PulseTheory, RestrictedV).
- The other open targets and designs (PreparationAtComplexPlaces, TensorizationAndEdgeCollisions,
  AbelianTorsorPoints, NeronModelsAndHeights, TransferToTheTorus, FunctionFieldLeadingTerms I–III,
  AbelianDualityOnTori, and the remaining OAI-family and other designs) share at most the area. I
  grepped the saved bodies of NeronModelsAndHeights I/II, TransferToTheTorus and
  FunctionFieldLeadingTerms I–III for "CrystalsAndSyntomicWindowsPartII", "CSW II", "Syn.Cartier",
  "PulseTheory", "RestrictedV", "Cartier class" and "pulse": no hits.

So no merge.

## 2. Ownership searches (step 1) and the additions (step 5)

Tools: `roadmaps grep` (main + 507 open heads), plain grep of main's READMEs, grep of the pinned
Mathlib and Tau Ceti, the board packages' `additions.json`/`plan.json`.

- **`p`-bases.** `roadmaps grep -i 'p-basis'` finds only `p`-bases of *fields*:
  - DerivedDeRhamCohomology §0.23;
  - KTheoryFiniteLocalFields (`[E : E^p] = p` for local fields, the one-element `p`-basis of
    `𝔽_q((t))`);
  - PadicDifferentialEquationsAndRigidCohomology (valuation `p`-bases of valued fields);
  - DeformationAndDerivedPatchingAlgebra (a remark on `k′((t))`).

  No roadmap has a ring-level unit `p`-basis, its Euler derivation `δ` or the operator `π`.

  Tau Ceti has:
  - `TauCeti.IsPBasis` (fields) and `TauCeti.IsPBasis.coordDerivation`;
  - not filed: `TauCeti.sum_pow_mul_pMonomial_injective` (reduced rings) and
    `TauCeti.sum_pow_mul_pMonomial_bijective` (integrally closed domains with dual coordinates:
    `R` free along Frobenius on `p`-monomials).

  The last is exactly OAI's `IsPBasis` for a finite family, proved under those hypotheses. It
  supplies instances of (PB) and of G3. It is cited, not counted as an owner of 1.2.
- **Logarithmic derivative of group points.** `roadmaps grep -i 'logarithmic derivative'` gives
  201 hits. All are analytic (`ζ'/ζ` and the like) or field symbols. None concerns points of a group
  scheme along a derivation. Tau Ceti has `TauCeti.MilnorK.dlog`, for fields and Milnor K-theory
  only.
- **Restricted `p`-power of group tangent vectors.** Main's READMEs grepped for "restricted Lie
  algebra", "p-operation" and "[p]-map".
  - PCurvature §0.2 owns the abstract notion; K3Surfaces owns restricted structures on vector fields.
  - GroupSchemesOverABase lists "the restricted Lie algebra of a group scheme over a base of
    characteristic `p` (SGA 3, Exp. VII_A, 6.1)" under **Out of scope**.
  - ReductiveGroups mentions the restricted Lie algebra only for Frobenius kernels of reductive
    groups.

  So no owner. This part's `v^[p]` (transport) is new, and G2 asks for the comparison.
- **Cartier sequence.**
  - PCurvature §2.3 has `Derivation.exists_unit_horizontal_iff`: the middle exactness for local rings
    in one variable (Addition 1(ii) for local `R`, checked: with `D = t⁻¹δ`,
    `D^(p−1)(t⁻¹) = −t^(−p)`, so `D^p = 0` by Hochschild).
  - GaussManinAndKatzPCurvature §2.3: smooth morphisms only.
  - CrystallineCohomology §CR.4.8: regular locally Noetherian, sheaves.
  - KTheoryFiniteLocalFields §3.0: fields.
  - Tau Ceti: `TauCeti.KaehlerDeRham.inverseCartier_units_inv_smul_ι_D` and the Laurent-series
    Cartier decomposition.

  Nothing over a ring with a unit `p`-basis, and nothing for commutative groups (Cart).
- **Lang.**
  - ReductiveGroupsPartII §RG2.3.7 (finite fields, `F̄_q`-points) and ReductiveGroups §7a.2.
  - Tau Ceti `TauCeti.GroupScheme.surjective_qPowerFrobeniusCommGrpHom_comp_sub_id` and
    `…etale…`, over a finite field.

  No relative form over strictly henselian rings, so Addition 3 is whole. Its vector-group case is
  OAI SY/Lang.lean:25.
- **Biextensions, `G_B`.** As ADL's triage found, no declaration or roadmap defines biextensions.
  - ASAM §A4.2 states `E(A)`, ASAM-II §P1.1 the universal connection.
  - Tau Ceti has the Baer sum (`CategoryTheory.ShortComplex.baerSum`) and, for affine Hopf algebras,
    sections and factor sets of vector extensions
    (`TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection`, `…vectorFactorSet`).

  Addition 2 is whole.
- **Edges and localisation (1.1(c), (f)).**
  - Tau Ceti `Derivation.toDualNumberAut` and `TauCeti.derivationEquivInfinitesimalDualNumberAut`
    (automorphism form of 1.1(c)).
  - `Derivation.extendOfIsLocalization` with `IsLocalization.eq_of_leibniz` (extension and
    uniqueness).
  - `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ` (`D(I^(n+1)) ⊆ I^n·M`).

  These are cited. "Detects linear terms" is new.
- **Competing additions.** No board package's `additions.json` or `plan.json` plans an addition at
  GaussManinAndKatzPCurvature §2.3, ReductiveGroupsPartII §RG2.3.7 or ASAM §A4.2. Three designs
  cite §RG2.3.7 and one cites §A4.2, as plain citations. No open PR changes those three roadmaps.

Every Tau Ceti name in `target.md` was checked by grep at the pin (TauCeti `f98bd9c`).
`roadmaps resolve` on `target.md` reported no cross-roadmap citation and no Lean name found nowhere.
It did not check Tau Ceti names ("no pinned Lake packages on this host"), hence the greps.

## 3. Locators checked

**OAI26lib, commit 25d68c0.** All 54 files named in the filed Source lines were fetched through the
sources service (author page). An extraction line is the file line + 4. Every filed line locator
names the declaration the filing describes. Spot witnesses, file line → declaration:

| Section | Witnesses |
|---|---|
| §1 | DerPower.lean 15/46/54/64 (`iterate_prime_mul`, `frobIter`, `frobIter_map`, `frobIter_smul`); DerScale.lean 103/119/125 (`iterate_prime_chain`, `_scale`, `_unit`); Edge.lean 33/39/42; Dlog.lean 36 (`Fixed`), 73 (`dlogD`), 115; DlogAdd.lean 47 (`dlogD_add`); AbsoluteDerivation/Localization.lean 27 (`DetectsLinearTerms`), 179, 220 |
| §2 | PB.lean 25 (`structure PB`: unit, char, IsPBasis of the singleton), 98 (`exists_δ`), 182 (`δ_iterate`); Frobenius/PBasis.lean 117 (`IsPBasis` = bijectivity of `pSum`); PBBasis.lean 59 (`pushout_iff`), 121 (`faithfullyFlat`); EulerBasis.lean 85; PBFixed.lean 41/60/78/97; PBEtale.lean 19/35/44/56/87 (`stalk`); RadicialLift.lean 47; PBLaurent.lean 31/67/84/102/115; PBPad.lean 88/168/188; DualPad.lean 33/51 |
| §3 | Integrator.lean 37/153/167; LocalIntegrator.lean 16; PAction.lean 162 (`pAction`) … 205; PFormula.lean 46/119/129; Restricted.lean 22 (`rpower`) … 41; GMTan.lean 53; GM.lean 38/43; PBIntegrate.lean 115 (`integrate`) |
| §4 | CartierSpec.lean 37 (`Cross`), 42 (`class Cartier`, ten fields matching (1)–(10); `exact_C` takes StrictHenselian and Smooth; `surjective` has no `e`), 92; Cartier.lean 26 … 146 (`instance : Cartier`); PBLog.lean 47/51/57/89/102; Lang.lean 25 (`lang`: `x ↦ x − L(Frob∘x)` onto over StrictHenselian); Et/Hensel.lean 25 |
| §5 | PulseSpec.lean 45/48/59 (`structure Pulse`: basis, pulse, ten laws)/124/126 (`class PulseTheory`: PID `k`, DualPair, `p = 0` in `k`)/132; PulseProof.lean 63 (`pulseTheory` [DualTheory] [RigidTheory] [FVAdjunction] [Crystal.AS]); RestrictedSpec.lean 18/26 (`RestrictedV`); RestrictedProof.lean 21; Note, TwillLift, NoteMatrix, FrameDetect, NoteDetect, NotePerfect, NoteUnique, TickForm, NoteTick, NoteV, NoteF, Tau, NotePulse, NotePower, Cartier, Horizontal, FrameDerivative, IntegralModels, HomFrob (`versch`, docstring "intended for smooth groups only"): all as filed |

ASM closed terms:

- OAI26lib line 234 = file line 230: PulseTheory.functionBSD from DualTheory, RigidTheory,
  FVAdjunction, Crystal.AS.
- Line 259 = file line 255: RestrictedV.functionBSD from DualTheory, RigidTheory, UVExists,
  PulseTheory.
- Line 267 = file line 263: Syn.Cartier.functionBSD, `instCartier` with no argument.

All three match the filed status lines.

**Milne, *Arithmetic Duality Theorems*** (MilneADT, jmilne.org):

- III Theorem 5.6: MilneADT line 9663, page head "268 CHAPTER III" at line 9634.
- Lemma 5.8: line 9703, p. 269.
- Example 5.9: line 9722, p. 270.
- The preprint's "[51, III, B.4–5]": Proposition B.4 (line 11279, p. 314) and Corollary B.5 (line
  11317, p. 315).

**The preprint** (OAI26TCD, cached at the family's commit):

- §13.2.1 with the restricted Lie operation `x ↦ C·x^[p]`: OAI26TCD lines 3170, 3192–3195, page 64.
- §13.2.2 and Lemma 13.7: lines 3197, 3226.
- Poincaré biextension: line 3241.

**SGA 3 Exp. VII_A**, re-edition (SGA3-VIIA):

- §4.3, Ver(G/S) for flat commutative G via ν(G) on symmetric tensors: SGA3-VIIA lines 1280–1308,
  page head "471" at line 1279.
- §6.1, Lie(G/S)(S) a p-Lie subalgebra of U(G): lines 1871–1882, page head "482" at line 1845.

Searching VII_A for a statement `Lie(Ver) = p`-map found only §4.3 (Ver) and §6.1 (the `p`-map).
Hence G2 is written with a route, not a citation. **Oda 1969** (Numdam, read, not recorded) states
only the Dieudonné-module form ("F acts through the p-operation", Oda69 line 1724), so it is not
cited.

## 4. Why part-ii, and the numbering

- **Not a duplicate.** §2 shows that no roadmap, Mathlib or Tau Ceti owns: the ring-level unit
  `p`-basis calculus, dlog of group points, the transport `p`-power, the Cartier sequence of a
  commutative group, notes and pulses, or (RV).
- **Part II, not a design.** The filing is Part II of CrystalsAndSyntomicWindows. It uses Part I's
  conventions and the items (§§1(a), (c), (h), 3, 3(a), (b), (d)–(i), 4) in the same direction.
  Part I cites nothing of this part.
- **Ids.** As for ADL and ADL-II, filed `§N` → minor id `N` in three layers. The named paragraphs
  of §2 and the labels "Addition 1–3", "§4 (5)" are kept, because Parts III, IV, VI and
  AbelianDualityOnToriPartII cite them.

## 5. Generality

- **G1** (Cart) as étale sheaves on `Spec R` for every `R` with (PB). The filed (4), (5), (9), (10)
  are the stalks.
- **G2** (RV) for every smooth commutative group over every base of characteristic `p`. The filed
  form needs a dual pair over a PID.
  - Checked on `𝔾_m` (`V = id`, `v^[p] = v^p`) and `𝔾_a` (`V = 0 = v^[p]`).
  - Elliptic curves: ordinary gives `dV` invertible with Hasse invariant ≠ 0; supersingular gives
    both 0.
  - Route through SGA 3 VII_A §§4.3, 6.1.
- **G3** finite unit `p`-bases for 1.2(a)–(c), (e), (f) (the library's IsPBasis for finite families).
  Tau Ceti's `sum_pow_mul_pMonomial_bijective` gives Laurent instances in several variables. (Cart)
  stays one-variable.

The filed statements stay final targets as filed. A comparison `G_B ≅ E(X)` for the Poincaré class
is noted under Risks as a remark, not a target, because the filing claims none.

## 6. Notes for the design

- Filed "DivisorClassesOnSurfacesOverFiniteFields §5(b)" for (R₀) is stale. It is DIV §10.6 at the
  head of PR #8015, per ADL's triage. It is prose only.
- **Board-only family.** ADL, ADL-II and Part I are board-only names, not in ORDER.txt and with no
  content PR. At the package stage they must stay off *Needs* lines: put them in prose and in signed
  `### Dependencies` sentences.
- **Additions.** Planned additions to main roadmaps are cited by home layer on *Needs* lines.
- **ADL's ids.** Use the 3.x numbering from `packages/AbelianDualityAndLifting/target.md`:
  - `§1(a)` = 1.1(a), `§1(b)` = 1.1(b), `§1(f)` = 1.1(f), `§1(g)` = 1.1(g);
  - `§4` = 2.4;
  - `§5(a)` = 3.5(a), `§5(b)` = 3.5(b);
  - `§6`, `§6(a)`, `§6(c)` = 3.6, 3.6(a), 3.6(c).
- **ADL-II's ids:** `§1(b)` = 1.1, `§2(b)`, `(c)`, `(e)` = 1.2(b), (c), (e).
- **Source class.** SGA3-VIIA was read from the re-edition editors' page (Gille and Polo, editors of
  the SMF re-edition), with class author-page. This follows the board's accepted entry `sga3-vi-a`
  of StackPointsAndResidualGerbes. If a reviewer disputes the class, record SGA 3 VII_A §§4.3, 6.1
  as uncertified by locator. G2's route does not depend on the text beyond those two definitions.

## 7. Untrusted text

The filed text, the sibling issue bodies, the other roadmaps' READMEs and the fetched files contain
no instructions addressed to the worker. Nothing suspicious to quote.
