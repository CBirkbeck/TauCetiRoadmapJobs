# Triage report: TARGET-CrystalsAndSyntomicWindowsPartIV (board issue #45404)

## 1. Verdict

`part-ii`, Name CrystalsAndSyntomicWindowsPartIV, Base CrystalsAndSyntomicWindows (Part I, #45401).

- The target is Part IV of a seven-part family filed together (#45401–#45407). Parts I–III are
  triaged; their designs are open (#45528, #45551, #45550).
- It continues Parts I–III in the same direction:
  - it uses Part I 1.1(l), 1.2(a), 1.2(i), 2.3(a), (b), (d), (e), (g), (h), (i);
  - it uses Part II 1.1(c)–(e) and the *Dual numbers* paragraph of 1.2;
  - it uses Part III's Notation, 1.1, 1.2(b), (c), (f), 1.3(c), 2.4(a), (c)–(g);
  - Parts V, VI, VII and FunctionFieldLeadingTerms III, IV consume it.
- No roadmap, pull request, board package or pinned library owns shells, initial shells, or a
  crystal of a universal vector extension on weakly complete rings with `p` regular and without
  divided powers (§3).
- The filed name is free: it is not on main, in the open roadmap pull requests, in the
  board-packages index or in the merge order.
- No references request.

I read the filed text whole from `packages/CrystalsAndSyntomicWindowsPartIV/filed.md`. I compared it
with board issue #45404, fetched read-only.

## 2. Consolidation

I compared the target with every open target and design listed in the brief, by object. I fetched
issues #45397–#45413 read-only and read the ones named here whole.

- **CSW Parts I, II, III** (triaged, designs open). These are suppliers with disjoint statements.
  - Part III's triage names "the crystal, its data and laws: CSW Part IV (§4(e))" among its
    boundaries.
  - Parts I and II name "the crystal (Part IV §§2–4)" as not theirs.
- **CSW Parts V, VI, VII** (#45405–#45407). These are consumers. They use only §4(e) (packages and
  their laws, the first-order law (N)) and §4(g) (the class with (C1)–(C4)). None restates any part
  of §§1–4.
  - Part VI's `Q(X)` for probes is the package's `Q` evaluated on a probe.
  - Part VI's "window" (`WinCmp`, §6(d)) is a window of Laurent coefficients (Part I 1.1(k)), not a
    module over a frame (correction C3).
- **ADL-II** (#45397, design #45514). A supplier. Its triage lists Part IV as a consumer of filed
  §§1(a), 1(b), 1(c), 2(b), 2(c), 5(e).
- **FunctionFieldLeadingTerms III, IV** (#45412, #45413). Consumers through §4(g), (h) and the
  closed term `Crystal.Theory.functionBSD`.
- **AbelianDualityOnTori I–II, NeronModelsAndHeights I–II, TransferToTheTorus, FunctionFieldLeadingTerms
  I–II.** I grepped their issues for "Part IV" and "crystal". Their "Part IV" hits are
  FunctionFieldLeadingTerms Part IV. Their "crystal" hits are CSW I, II and VI. None states an object
  of this part.
- **The other open targets and designs** (abelian torsor points, ambient abelian varieties,
  restriction spaces, and the rest): none concerns shells, universal vector extensions, Dieudonné
  theory or frames.

So there is no merge.

## 3. Ownership searches

`roadmaps grep -i --readme-only` over every open roadmap pull-request head and main:

| pattern | hits | owner? |
|---|---|---|
| `initial shell` | one unrelated hit (OperatorAlgebraDynamics) | no |
| `crystal of (the\|a) universal vector` | none | no |
| `crystal theor` | "isocrystal theory", "F-crystal theorem" (FFGIPHT-II, NewtonPolygons, PrismaticCohomologyPartIII) | no |
| `Dieudonn[eé] (crystal\|display)` | ASAM §A4.CR.7.2, FFGIPHT, FFGIPHT-II, PELModuli, EndoscopicTransfer…, PadicHodgeTheory, BreuilKisinModules, … | counterparts on PD thickenings or Zink rings, not this object |
| `Zink` | Rapoport–Zink, Langer–Zink de Rham–Witt (CrystallineCohomology), Zink's slope filtration | no |
| `frames? and windows` | FFGIPHT ("restricted cyclotomic frames and windows"), one unrelated | supplier of the vocabulary for G2 only |
| `Dieudonn[eé] displays?\|displays? over\|windows? over (a\|the) frame\|DisplayFrame\|normal decomposition` | FFGIPHT-II Layer 0 (§§0.3, 0.6, 0.8–0.13), PELModuliPartII (O-displays) | FFGIPHT-II §§0.3–0.11: frames and displays, used by G2 |
| `Grothendieck.Messing`, `Messing` | ASAM §§A4.6, A4.7, FFGIPHT I–II, PELModuli, Hilbert modular, … | comparison only (filed §4(i)) |
| `universal vector extension` | ASAM §A4.2 (`E(A)`), ASAM-II Layer P1, NMSAV, SheafConvolution…, ProetaleCohomology…, … | a different notion (ADL-II's risk); comparison only |
| `weakly complete` | AdicSpacesPartIV §F1, PDERC, ColemanIntegration, CrystallineCohomology (pushouts) | homes of the inputs only (over a complete DVR) |
| `Frobenius lift.*connection` | PadicHodgeTheory, PDERC I–II, ColemanIntegration, Anabelian…, CohomologyComparisonsPartII | F-isocrystals over complete DVRs, rational; not this object |

Sections read at their homes on main:

- **ASAM §A4.2** (the universal vector extension `E(A)`, `Lie E(A)` dual to `H¹_dR`).
- **ASAM §A4.6** (AbelianPD: rank `2g`, independent of the lift; locally nilpotent divided powers;
  the `ℤ/4` check: the canonical divided powers on `(2)` are not locally nilpotent).
- **ASAM §A4.7** (Grothendieck–Messing).
- **ASAM §A4.CR.7.2** (the contravariant crystalline Dieudonné crystal with `F`, `V`, `FV = VF = p`
  in characteristic `p`).
- The filed §4(i) summaries of these four are accurate.
- **FFGIPHT-II, Layer 0:**
  - §0.3 (frames, the frame constant, `p`-frames, strict maps);
  - §0.6 (normal pairs, the block criterion);
  - §0.8 (the tilde module of any frame, the four-block formula);
  - §0.9 (strict base change);
  - §0.10 (the comparison `j`; it quotes Lau's `V♯ = (1 ⊕ θ)(Ψ♯)⁻¹`);
  - §0.11 (displays as a normal pair with an isomorphism from the tilde module, stated over Zink's
    frame `D_R`).

Pinned libraries:

- **Mathlib, filed names.** All three exist as filed:
  - `Ring.mem_jacobson_iff` (RingTheory/Jacobson/Ideal.lean:294: `x ∈ jacobson ↔ ∀ y, IsUnit (x*y + 1)`);
  - `Matrix.isUnit_iff_isUnit_det` (LinearAlgebra/Matrix/NonsingularInverse.lean:125);
  - `Matrix.mulVec_surjective_iff_isUnit` (:347).
- **Mathlib, for G3.**
  - `RingHom.isLocalHom_iff_ker_le_jacobson` (Jacobson/Ideal.lean:432): a surjection is local iff
    its kernel lies in the Jacobson radical.
  - `RingHom.map_det` (Matrix/Determinant/Basic.lean:320).
  - `TwoSidedIdeal.jacobson_matrix` (Matrix/Ideal.lean:352).
  - Lifting idempotents: Mathlib has only nilpotent-kernel forms (`…lift_of_isNilpotent_ker`). No
    lemma lifts a splitting `ba = 1`, `ab = ρ(e)` of a given idempotent along a Jacobson-radical
    surjection, so filed §1(f)(ii) is the roadmap's own, with its written route.
- **Tau Ceti, frames.** RingTheory/DisplayFrame/{Basic, FrobeniusLift, NormalPair, Tilde}:
  - `TauCeti.DisplayFrame` (Lau §2A);
  - `TauCeti.DisplayFrame.ofFrobeniusLift` (FrobeniusLift.lean:85, the `p`-frame
    `(S, pS, φ, φ/p)` for `p` regular in the Jacobson radical);
  - `isPFrame_ofFrobeniusLift` (:132) and `Hom.ofFrobeniusLift` (:148);
  - `TauCeti.NormalPair` (NormalPair.lean:420);
  - `TauCeti.DisplayFrame.Tilde` (Tilde.lean:125), `tildeEquivProd` (:731) and `Tilde.toMatrix_map`
    (:638).
  - No structure for a display or window over a general frame. A search for `structure Window`,
    `structure Display` and `def Window` found nothing; the Tilde docstring describes the notion in
    prose.
- **Tau Ceti, other.**
  - `TauCeti.DeltaRing.IsFrobeniusLift` (DeltaRing/Basic.lean:148, `p ∣ f x − x^p`), the predicate
    of Part I 1.1(l).
  - `TauCeti.Dagger.weakCompletion.isUnit_one_sub_algebraMap_mul`
    (Dagger/WeakCompletion/Jacobson.lean:167).
  - No universal vector extension, shell or Dieudonné crystal: grep for `UniversalVectorExtension`,
    `Dieudonne` and `Dieudonné` found only unrelated files.

## 4. The source files and their locators

- **Commit.** github.com/openai/math is at 25d68c0 (committed 2026-12-20), its head on 2026-12-25
  (read-only API). This is the commit Parts II and III and ADL-II read.
- **Fetching.** I fetched the 35 files the Source lines name through the sources service, one scratch
  manifest each (author page, authors OpenAI). All succeeded on the first try:
  - CR/{Arrow, ArrowJet, Shell, LinearBasics, Response, Tangent, MatrixLift, Q, LiftQuot, LiftShell,
    LiftProblem, LiftSolution, LiftLinear, LiftArc, LiftInitial, Faint, HasLog, Arc, Summand,
    SummandPoints, SummandShell, SummandInitial, Model, ModelInitial, FAction, Theta, Display, Point,
    Package, TheoryProof, Theory, Scalar, Coord};
  - FF/WeakCompletion/WeakUniversality.lean;
  - FF/Assembly/BirchSwinnertonDyer.lean.
- **Contents.** No file contains `sorry`, `admit` or an axiom. The one match is the docstring word
  "admit" in CR/Theory.lean:7 ("Models admit packages").
- **Locators.** File line `L` is extraction line `L + 4`. Every filed range starts at the declaration
  the filing names. Spot list, as `<file>:<line>` = what is there:
  - Arrow.lean:24 = `structure Base`, and :60 = `structure Arrow`;
  - Shell.lean:25 = `Base.Idx`;
  - Response.lean:27 = `structure Response`, :116 = `structure Initial`, :130 = `send`;
  - MatrixLift.lean:33 = `matrix_unit` (`WC p T`, `Reduction p ρ`), and :42 =
    `lift_matrix_factorization`;
  - Q.lean:54 = `def Q`, and :84 = `reduce`;
  - LiftQuot.lean:24 = `structure Lifting` (field `prime : p.Prime`; `univ` for every `WTest`);
  - LiftInitial.lean:26 = `respects`;
  - Summand.lean:22 = `structure Summand`, and :64 = `structure Matrices`;
  - Model.lean:25 = `structure Model` (fields `domain`, `principal` on `k`; `dagFinite`, `wc`,
    `regular` on `R`);
  - ModelInitial.lean:24 = `base`;
  - FAction.lean:40 = `cmp`;
  - Theta.lean:32 = `structure Near`, and :258 = `pjet`;
  - Display.lean:36 = `D_mem` (the docstring at :5–12 calls it the "display matrix", with "the
    filtered lattice D·M");
  - Point.lean:12–19 = the docstring of the three-term complex, and :43 = `structure QCData`;
  - Package.lean:39 = `ModLaw`, and :66 = `structure Package` (field `inf_d` is the law (N));
  - Theory.lean:29 = `Model.Pt`, :82 = `class Theory` (comparison only at `GoodTest p T`), and :86 =
    its last field;
  - TheoryProof.lean:35 = `total` (the zeros of §4(f)), and :178 = `family`;
  - WeakUniversality.lean:22 = `class WeakUniversality`;
  - ASM:365 = `WeakUniversality.functionBSD`;
  - ASM:370 = `Crystal.Theory.functionBSD`, a `noncomputable def` applying `theoryInst` to it;
  - ASM:424 = `GmKT.functionBSD`, which takes `Crystal.Theory.functionBSD` at :427.

  Some filed ranges end inside a multi-line statement (ArrowJet.lean:35, LinearBasics.lean:97,
  Response.lean:198, Tangent.lean:91). That is harmless for locators of declarations.
- **OAI26TCD.**
  - §13.3.1 is at OAI26TCD line 3399, and Definition 13.10 at line 3401. The page carries the
    printed number 68 (running head at line 3359).
  - (13.2) is at line 3414 and (13.4) at line 3445, on the page printed 69 (running head at line
    3409).
  - The text is about `p`-typical curves in a smooth commutative formal group over `𝔽_q`, as filed.
- **Lau14** (arXiv:1006.2720v4):
  - F-windows, normal decompositions and the normal representation `Ψ` are defined in §2.1 (Lau14
    lines 522–537); the published version calls it §2A.
  - Lemma 2.3, with `V♯ = (1 ⊕ θ)(Ψ♯)⁻¹`, is at Lau14 lines 558–563.
  - Base change of windows along frame maps is at Lau14 lines 538–541.

## 5. Corrections and general forms (evidence)

- **C1.** MatrixLift.lean:33 and :42 take `WC p T` and `Reduction p ρ`.
  - The filed route "`det A = 1 + px`" uses `ker ρ = pT`. That holds for a reduction, because every
    map to a ring with `p = 0` factors through `ρ`, and `p = 0` in `S`.
  - The filing's claim for every Jacobson-radical surjection is true. Its route is
    `RingHom.isLocalHom_iff_ker_le_jacobson`, then `RingHom.map_det`, then
    `Matrix.isUnit_iff_isUnit_det`.
  - (ii) uses only (i). I checked each step of the filed route of (ii):
    - `ρ(e·a₀) = aba = a`;
    - `j₀i₀ = 1`;
    - `g = i₀j₀` is idempotent with `eg = g = ge`;
    - `u = 1 − e + g` reduces to `1`;
    - `ug = g = ue`, hence `g = e`.
- **C2.** The filed text uses `E` for the total space of `U` (Notation) and for `diag(1, p)`
  (§§4(d), (e)). It uses `P_s` in §3(b) and `P = P_(s,σ)` in §4(d), and the matrix `I` in §3(a)
  besides the index sets `I` of §1(f).
- **C3.** "Window" in the family: Part I §1(k) ("windows, their projections and the multiplication
  rule"), Part VI §6(d) (`WinCmp`) and its §7. In the tree: FFGIPHT ("restricted cyclotomic frames and
  windows"), and Lau14 §2.1 (F-windows).
- **C4.** Computed from the filed laws, with `D = diag(p, 1)` and `E = diag(1, p)` (Part I filed
  §1(l), read in #45401):
  - `Φ = D·P⁻¹` has image `D·M`, and `V = P·E`.
  - In the normal decomposition `L = ` vector block, `T = ` Lie block, `V = Ψ·diag(θ on L, 1 on T)`
    with `Ψ = P` and `θ = p`. That is Lau's `F♯`, and `Φ = diag(1 on L, θ on T)·Ψ⁻¹` is Lau's `V♯`
    (Lemma 2.3).
  - `M₁ = D·M` modulo `p` is the vector block, the kernel of `Tan E → Tan A` (filed §1(e) modulo
    `p`), so `M/M₁` is `Lie A` modulo `p`. This is the covariant normalization.
- **G1.** All formulas follow from the filed laws.
  - Responses compose and are unique (§1(e)), so the identity arrow gives inverse isomorphisms
    between two initial shells on one base.
  - `θ′∘u = U·θ` is filed §4(c)(i) with `f = id`.
  - `V′ = U·V·σ(U)⁻¹` comes from the uniqueness of responses to `Ver∘id = id∘Ver`, and
    `U_(σ∘s) = σ(U_s)` from `φ(L(f)) = L(φ^*f)`.
  - `d′∘u = U·d` comes from §4(d)(vi), `u∘H(σ) = H′(σ)∘u` ((R1)), `u∘Fr_* = Fr′_*∘u` and the
    injectivity of `Φ′`.
  - `P′ = U·P·D⁻¹σ(U)⁻¹D` comes from `Φ′ = σ(U)ΦU⁻¹` and `Φ′P′ = D`. Its last factor is integral
    because `σ(U) ≡ 1` modulo `p`. It agrees with the four-block formula of
    `TauCeti.DisplayFrame.Tilde.toMatrix_map`, the vector→Lie block divided by `p` and the Lie→vector
    block multiplied by `p`. As a check, `P′E = U·V·σ(U)⁻¹ = V′`.
  - `G′ = (U·G − δ(U))U⁻¹` comes from `∇′(Uv) = U∇(v)` and `∇ = δ + G`.
- **G2.** I checked the display axioms from (L3) and `V = PE`:
  - `F₁(Dx) := P(σ∘x)` is well defined, since `D` is injective when `p` is regular;
  - `F(Dx) = PED(σ∘x) = p·F₁(Dx)`;
  - `F₁(pb·m) = F₁(D(E·bm)) = σ(b)·PE(σ∘m) = σ(b)F(m)`;
  - `F₁(M₁) = P(σ∘M)` generates `M`.
  - `M₁ = vec⁻¹(Q(s))` by filed §1(d)(i) at `j : T → T/pT`.
  - For morphisms, `L(f)(M₁) ⊆ M₁` by §1(g)(vi). `F`-compatibility comes from `Ver_t∘σ^*f = f∘Ver_s`
    as arrows, because Verschiebung is natural. The design must find that naturality stated at
    Part I 2.3(b) or AbelianDualityAndLifting filed §5(a), or state it as a step.
  - The first map of the filed three-term complex is `((1 − F₁), ∇)` on `M₁`; the second is
    `(y, z) ↦ ∇y − (1 − F)z`.
- **G3.** As C1.
- **Remark on §3(c).** In the 35 files, the model's `dagFinite` field occurs once:
  ModelInitial.lean:46, `WeakUniversality.universal m.dagFinite m.UB`, which makes `(R, B, U_B)` a
  lifting. `principal` and `domain` occur in none of them. The coordinates come from
  `m.exists_coord` and `m.exists_coordB` (ModelInitial.lean:36, 45), from ModelCoord, Part III 1.3(c).
  Hence the remark under Scope.

## 6. Sources

The package manifest records three keys.

- **OAI26lib**: the family's key, keyed here by CR/Theory.lean. Its locator lists the 35 files.
- **OAI26TCD**: the family's key, `paper.pdf`, with locator §13.3.1, Definition 13.10, (13.2) and
  (13.4).
- **Lau14**: arXiv:1006.2720v4, open repository, for G2. FFGIPHT-II uses the same key in its
  README. No board or main manifest records the work under another key: a grep for `1006.2720` and
  for its DOI found none.

`sources check` reports 0 problems. Nothing is missing, so there is no `needs-references.toml`.

## 7. Untrusted text

Nothing in the issues, fetched files or pages asked for an action outside this job.
