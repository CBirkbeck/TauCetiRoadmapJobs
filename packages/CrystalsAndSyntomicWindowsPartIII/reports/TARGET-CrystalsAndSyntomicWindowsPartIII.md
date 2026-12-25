# Triage report: TARGET-CrystalsAndSyntomicWindowsPartIII (board issue #45403)

## 1. Verdict

`part-ii`, Name CrystalsAndSyntomicWindowsPartIII, Base CrystalsAndSyntomicWindows (Part I, #45401).

- The target is Part III of a seven-part family filed together (#45401–#45407).
- It continues Part I and Part II in the same direction:
  - it uses Part I §§2(a), (d), (h), (i) and 3(a), (e), (f), (g);
  - it uses Part II §1(c)–(e);
  - Parts IV, V, VI and FunctionFieldLeadingTermsPartIV consume it.
- No roadmap, pull request, board package or pinned library owns weak universality, tiny or faint
  points, first-order parts, arcs, arc-liftability or the weak logarithm (§3).
- The filed name is free: it is not on main, in the open roadmap pull requests or on the board.
- No references request.

The filed text was read whole from `packages/CrystalsAndSyntomicWindowsPartIII/filed.md`, which
is the full text of board issue #45403. I compared it with the issue body fetched read-only.

## 2. Consolidation

I compared the target with every open target and design listed in the brief, by object.

- **CSW Parts I, II, IV–VII** (#45401, #45402, #45404–#45407). I read their issues whole. They are
  siblings with disjoint statements.
  - Part VI §2's "probe" is a different object: rings `T`, `S` with a reduction, a Frobenius lift
    and a derivation. It is not this part's affine smooth cover `Spec B → A` (correction C2).
  - Part VII §1(d) (joint families of ring maps) and §1(e) (the pair ring `Pair(w)`, "Matches") are
    neighbours of §2(a) and §2(e) here. They are different statements: gluing along a jointly
    injective family of maps to local rings, and paths with a direction. So there is no overlap to
    merge (C3).
- **DESIGN-AbelianDualityAndLifting** (#45481) and **ADL-II** (triaged). These are suppliers:
  - weak completions, dagger-finite rings and universal vector extensions in cocycle form are
    theirs, and are cited;
  - ADL-II's triage names weak universality on test rings as this part's ("Boundaries").
- **TransferToTheTorus** (#45400): a supplier through its Addition (4)(ii) only. It lists the CSW
  family as its consumer, so there is no cycle.
- **FunctionFieldLeadingTerms I–IV, AbelianDualityOnTori I–II, NeronModelsAndHeights I–II**: I read
  the issues (#45398, #45399, #45408–#45413).
  - Only FunctionFieldLeadingTermsPartIV cites this part, by "CSW III §1: WeakUniversality (365)".
  - None states any object of this part.
- **The other open targets and designs** (abelian torsor points, ambient abelian varieties,
  restriction spaces, and the rest): none concerns weak completions, universal vector extensions or
  logarithms of group schemes.

## 3. Ownership searches

`roadmaps grep -i` over every open roadmap PR head and main, with these patterns:

| pattern | hits | owner? |
|---|---|---|
| `Jouanolou` | Bertini irreducibility (Jouanolou 1983) in ArakelovGeometryAndAbelianHeightsPartII, DynamicalDegrees, LefschetzPencils; Busé–Jouanolou resultants | no: the affine-bundle device is nowhere; it is TransferToTheTorus's Addition (4)(ii), read in #45400 |
| `weak(ly)? logarithm` or `weak log` | weak log-majorisation (Eigenvalue…, TraceInequalities), BCHM weak log canonical models | no |
| `faint point`, `tiny point`, `first-order part` | PDE "first-order part" of operators, first-order partial types | no |
| `arc-liftable`, `H¹-surjective` | none | no |
| `weakly complete` | AdicSpacesPartIV, PadicDifferentialEquationsAndRigidCohomology (over a complete DVR) | home of the inputs only |
| `dagger-finite`, `dagger ring` | AdicSpacesPartIV only | no |
| `universal vector extension` | AbelianSchemesAndArithmeticModuli §A4.2 and others (`E(A)`) | a different notion (ADL-II's risk) |
| `Milnor (square or patching)`, `two quotients`, `Ferrand` | NMSAV-II §1.1 (Ferrand pushouts, 77 hits); AlgebraicKTheory §6.1 (Milnor patching of projective modules); ArcTopologyAndDescent §§2.3, 5.5 (Milnor squares as arc covers) | NMSAV-II §1.1 is the home of §2(a), as filed |
| `tangent basis` | differential geometry, GrossZagier… | no |

I read the following sections at their homes on main:

- **NMSAV-II §1.1.** Two bullets give §2(a):
  - the finite-pinching square `Spec(B ×_C A′)`;
  - the universal property of a Ferrand square for maps to `T`.
- **AdicSpacesPartIV §F1.8.** It has the dagger–rigid comparison and, under
  *dagger-analytification*, dagger GAGA `H^i(X, F) ≅ H^i(X^†, F^†)` for `X` proper over a
  complete field. It has no statement over a ring.
- **AdicSpacesPartIV §F1.17(a).** Exactness of the Čech sequence `0 → A → ∏ A_{f_i}^† → ∏ A_{f_if_j}^†`
  for a weakly complete finitely generated algebra over a complete discrete valuation ring. It is
  the affine cousin of the addition (C4).
- **AdicSpacesPartIV §F1.5.** Weak completions over a complete discrete valuation ring.
- A search for `Čech` together with dagger, weak or overconvergent in AdicSpacesPartIV and both
  PDERC parts finds only the above and rigid-cohomology gluing.
- **HRPO §1.16.** `formalLogarithm_smallIdeal_equiv` over finite `F/ℚ_p`. A counterpart, as filed.
- **SSF §4.1.** Thickenings and torsors of lifts (Tau Ceti). No Jouanolou device.
- **SSF §0.9.** `finite_presentation_limits`, used for G1.

Pinned libraries:

- **The two Tau Ceti Čech declarations of clause (ii)** both exist:
  - Cohomology/Affine.lean:270;
  - Cohomology/Cech/Basic.lean:116.
- **The algebraic half of the addition's route** is in Tau Ceti:
  - `TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology` (Cohomology/ProjectiveSpace/LaurentCech.lean:376);
  - `topHomologyIso` (:690);
  - `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf` (ProjectiveSpectrum/TwistingSheaf/GlobalGeneration.lean:94), for modules of finite type;
  - the `_kernel` form (Presentation.lean:50).
- **No weak completion of a scheme and no dagger Čech comparison** anywhere in Tau Ceti or
  Mathlib. I searched RingTheory/Dagger whole: 18 WeakCompletion modules plus the DaggerAlgebra,
  IntegralWashnitzer and Omega folders.
- **`TauCeti.Dagger.weakCompletion`** is over any ring `O`.
  - `quotientAlgEquiv` and `quotientKerMapAlgEquiv` (WeakCompletion/Presentation.lean:177, 143)
    give `(R ⧸ I)† ≅ R†/I·R†` when `R†` is Noetherian. This is the finitely generated case of the
    route's base change along a surjection.
  - `isUnit_one_sub_algebraMap_mul` (Jacobson.lean:167) is "`1 − pz` is a unit".
  - `GenericDerivation.lean` restricts derivations of `A†` to `A`. No module extends a derivation
    of `A` to `A†` in the absolute case, so §4(c)'s extension is written in the section, as filed.
- **Jouanolou.** In Tau Ceti the word occurs only in a determinant file; not in Mathlib.
- **Kernel of reduction along a square-zero ideal, for G2.**
  - No roadmap states `ker(G(R) → G(R/J)) ≅ Lie ⊗ J`. My regex over all READMEs on main found only
    an obstruction-space sentence in DeformationAndDerivedPatchingAlgebra.
  - Tau Ceti `TauCeti.AlgebraicGeometry.ThickeningLift.instAddTorsor`
    (Morphisms/FormallySmooth/Lift/Torsor.lean:453) gives the torsor of lifts along a first-order
    thickening, with no smoothness. Its docstring says the sheaf identification with
    `Hom(a^*Ω, I)` is not formalised.
- **Carriers.**
  - `TauCeti.AlgebraicGeometry.AbelianScheme` (AbelianScheme/Basic.lean:72): a `GrpObj` in
    `Over S`, proper, smooth, geometrically connected.
  - Mathlib `GrpObj`, `DualNumber`, `TrivSqZeroExt`, `Derivation`.
  - Projective space is Tau Ceti's `Proj (Sym_R R^{n+1})`. Mathlib has no `ProjectiveSpace`
    scheme at the pin.

## 4. The source files and their locators

- **Commit.** github.com/openai/math is at 25d68c0 (2026-12-20), its head on 2026-12-25, the commit
  ADL-II read.
- **Fetching.** I fetched the 51 files the Source lines name through the sources service, one
  scratch manifest each (author-page, authors OpenAI).
  - Seven returned HTTP 503 on the first parallel run and succeeded on a sequential retry.
  - Two needed a second retry.
  - None was refused.
- **Contents.** No file contains `sorry`, `admit` or an axiom. The one match of "admit" is a
  docstring word in WK/Defs.lean.
- **Locators.** File line `L` is extraction line `L + 4`. Every filed line locator (about 200)
  points at the declaration or field the filing names. Spot list, as `<file>:<line>` = what is
  there:
  - WK/WeakUniversality.lean:22 = `class WeakUniversality`;
  - WK/WeakUniversalityProof.lean:23 = `gaga : Theorem`, and :40 = `instance weakUniversality`;
  - ASM:365 = `WeakUniversality.functionBSD`;
  - WK/ChartGAGA.lean:35, 70 = `Local`, `Theorem` (the statement of the addition, a `Prop`
    structure with fields `projective`, `glue` and `solve`);
  - WK/TwistAcyclic.lean:191 = `Enhanced.acyclic`;
  - CR/HasLog.lean:38–40 = `HasLog` with fields `dvd` and `first`;
  - CR/Arc.lean:25 = `Arc`, and :68 = `exists_arc`;
  - CR/Point.lean:33 = `GoodTest`;
  - CR/Interpolate.lean:27 = `ArcLiftable`;
  - TR/…/WeakRing.lean:423 = `isRegular`.

  The full table is in the job's scratch (`loccheck.txt`).
- **Definitions match the Notation.**
  - `WTest` (WK/Defs.lean:29) is weakly complete with `p = 0` or `p` regular.
  - `DagFinite` (Defs.lean:34) is a quotient of `DaggerRing p B` for `B` of finite type over `ℤ`.
  - `DaggerRing p A` is `Weak p ⊥`, the weak completion over the image of `ℤ`.
- **OAI26TCD.**
  - §13.3.1 is at OAI26TCD line 3399.
  - Definition 13.10 is at line 3401.
  - The page carries the printed number 68 (running head at line 3359).

  It concerns curves in a smooth commutative formal group over `k₀ = 𝔽_q`, as filed. A search for
  weakly complete, weak universality, weak logarithm and dagger in the manuscript finds nothing.

## 5. Corrections and general forms (evidence)

- **C1.** ADL-II's filed §1 (issue #45397) says, in its Addition 5(a): "p is a nonzerodivisor of W
  if it is one of A". The library's lemma is TR/…/WeakRing.lean:423 `isRegular`, which ADL-II's
  triage lists under its 1.1. So the inline argument of §4(c) is a citation.
- **C2.** The word "probe" in the siblings:
  - Part VI §2 (#45406): "A probe over π is rings T and S with ring maps s, r, ρ, σ and an additive
    derivation δ…";
  - Part VII §4: "Probes at an end".
- **C3.** Part VII §1(d), (e) were read in #45407. `Pair(w) = R[e]/(e² = we)`, which for `w`
  regular is `R ×_{R/w} R`.
- **C4.** §F1.17(a), quoted in §3.
- **G1.** The class field (WK/WeakUniversality.lean:22–26) takes `hK : DagFinite p K`.
  - The library uses it only in `h1_descend` (WK/H1Descend.lean:103, `hK`) and in `universal`
    (Unique.lean:265).
  - The filed step (d) uses it, through Part I §2(h)(ii), to find a dagger-finite subring of `R`
    containing `s(K)`.
  - Descending `A` and a probe to a subring of finite type over `ℤ` removes the need. The
    universality of `U` is used only over `K`, in steps (e) and (f).
- **G2.**
  - The filed theorem of §2(c) is about `J = aR` with `a² = 0`.
  - The general square-zero kernel follows from the Tau Ceti torsor of lifts. The base point is the
    zero section.
  - The coordinates come from the naturality of the tangent basis over `R ⊕ J`.
- **G3.** Both claims follow from reading the routes.
  - §4(b)(i) uses weak completeness only through "`1 − p·r` is a unit" (CR/Moment.lean:84).
  - Uniqueness, `HasLog.unique` at CR/HasLog.lean:111, uses only `t.regular` and
    `t.wc.hausdorff`.
- **G4.** Part I §3(g), read in #45401, states: "For G smooth over k, every finite basis of Tan at
  the identity of k extends to a tangent basis". With (a) here this gives coordinates whenever that
  module is free. The filed (b) and (c) are the cases "free flat modules" and "models".

## 6. Sources, and a possible classical source not read

The package manifest records two keys, the same as the family's other manifests.

- **OAI26lib** is keyed by WK/WeakUniversality.lean. The locator lists the 51 files.
- **OAI26TCD** is keyed by `paper.pdf`, with locator §13.3.1.

Nothing is missing, so there is no `needs-references.toml`.

A web search (standard) found D. Meredith, *Weak formal schemes*, Nagoya Math. J. 45 (1972). Its
PDF is in Cambridge Core's open archive of that journal. Search snippets suggest that it has a
comparison theorem for projective schemes over weakly complete algebras.

- I tried `sources fetch` with DOI 10.1017/S0027763000014641. The service refused it: the landing
  host "is on a host in no licence class". This brief lets me vouch only for author pages, so I
  stopped there.
- I did not read the text. Nothing in target.md relies on it, and it is not in the manifest.
- The filed addition is over a dagger-finite ring for every `p ∈ ℕ`, which is more general. The
  filing cites no paper, and the route is the library's (T2).
- If the design wants a classical T1 route for `p` prime over a complete discrete valuation ring,
  it can ask for this text.

## 7. Untrusted text

Nothing in the issues, fetched files or pages asked for an action outside this job.
