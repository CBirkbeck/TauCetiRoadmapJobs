Verdict: part-ii
Name: CrystalsAndSyntomicWindowsPartIV
Base: CrystalsAndSyntomicWindows
Owner: none

# Crystals and syntomic windows, Part IV: shells and initial shells over weakly complete test rings, the initial shell of a universal vector extension, and the crystal with its Frobenius, Verschiebung, connection, display matrix, packages and class

## Scope

CrystalsAndSyntomicWindows (CSW) was filed as seven board targets, one per part: Part I (#45401)
to Part VII (#45407). Parts I, II and III are triaged (`design`, `part-ii`, `part-ii`), and their
design jobs are open on the board. This entry (#45404) is Part IV. It continues the family in the
same direction:

- it uses Part I's Frobenius lifts, the matrices `D`, `E`, dual numbers, lifting of points, tangent
  maps, `Fr` and `V` on fibres, the universal lifting problem, lifts `f̃`, coordinates, `pc` and `ṽ`;
- it uses Part II's edges, derivations fixing a point and logarithmic derivatives;
- it uses Part III's good test rings, weak universality, faint points, coordinates of a model and
  the weak logarithm;
- it adds the crystal of a universal vector extension, which Parts V, VI and VII and
  FunctionFieldLeadingTerms Parts III and IV consume (Consumers).

The new roadmap is "CrystalsAndSyntomicWindows, Part IV: shells and initial shells over weakly
complete test rings, the initial shell of a universal vector extension, and the crystal with its
Frobenius, Verschiebung, connection, display matrix, packages and the class of crystal theories".

As in AbelianDualityAndLiftingPartII (ADL-II) and the earlier parts, it restates statements of the
formal library OAI26lib in the shape that library gives them, each with a route through the tree.
The source is 35 files of OAI26lib at commit 25d68c0, listed under Sources. I read all 35. None
contains `sorry`, `admit` or an axiom. Every filed line range starts at the declaration the filing
names (report, §4).

**What this part owns.** Suggested ids: filed `§N` becomes the section with minor id `N`. Clause
letters, sub-numerals and the labels of axioms and laws are kept: (S1)–(S13), (R1)–(R4), (L1)–(L7),
(D1)–(D4), (M1)–(M3), (N), (C1)–(C4). Consumers cite "Part IV §4(e)", "§4(g)", "§4(g), (h)", "the
naturality laws of §4(e)", "(N)" and "(C1)–(C4)", so these must survive the design.

One layering that respects the dependencies (§2 uses §1; §3 uses §§1, 2; §4 uses §§1, 3):

- Layer 1, shells and initial shells: **1.1**;
- Layer 2, existence of initial shells (liftings and retracts): **2.2**, **2.3**;
- Layer 3, the crystal on an initial shell and its class: **3.4**.

The design names layers by their mathematics and may choose otherwise, provided the minor ids stay.
§4(a)–(f) use only §1. Only §4(h) uses §3(c). A design that splits §4 must keep the clause letters.

- **1.1** (filed §1), for every `p ∈ ℕ`:
  - (a) bases;
  - (b) arrows (homomorphisms of fibres modulo `p` kept as natural families), and the bijection with
    homomorphisms of fibres at a reduction;
  - (c) shells, axioms (S1)–(S13);
  - (d) first consequences (i)–(v);
  - (e) responses (R1)–(R4), initial shells, `f_*` and `L(f)` with their laws and their values
    modulo `p`;
  - (f) matrices over a weakly complete ring: invertibility of matrices reducing to 1, and lifting
    of a splitting of an idempotent (stated as filed for every surjection whose kernel lies in the
    Jacobson radical; G3);
  - (g) the group `Q(s)`, with `red`, `pt` and `ins`, and the exact sequence
    `0 → M(T) → Q(s) → A(s_ρ) → 0` for a good test ring.
- **2.2** (filed §2), `p` prime:
  - (a) liftings;
  - (b) the shell `H_Λ` of a lifting (points modulo the weak logarithms of faint points);
  - (c) the problem of an arrow;
  - (d) the lifted case: `H_Λ` is an initial shell (T2, five steps).
- **2.3** (filed §3):
  - (a) retract data, with the matrices `I`, `J`;
  - (b) the initial shell of a retract;
  - (c) the initial shell `H_m` of a model, given the class of weak universality.
- **3.4** (filed §4):
  - (a) comparison matrices `C(g)`;
  - (b) Frobenius and Verschiebung, `Φ` and `V` with `VΦ = ΦV = p`;
  - (c) the connection `θ`, `∇ = δ + G` (T2);
  - (d) the display matrix `P` with `ΦP = D`, `P` invertible, `V = PE`, and the map `d` with its
    twelve properties;
  - (e) packages of a model, their laws and the three-term complex;
  - (f) the package of an initial shell;
  - (g) the class of crystal theories, the headline (data);
  - (h) its construction from weak universality, the headline (T1 given the class);
  - (i) the comparison paragraph, kept as a comparison.
- **No addition to any other roadmap**, as filed. I checked that none is needed (Suppliers).
- **Three general forms** G1–G3 (Final targets), beside the filed statements.

**Boundaries.** Owned elsewhere and cited, not planned again. Every item was checked at its home;
Suppliers gives the ids.

- CSW Part I:
  - 1.1(l): Frobenius lifts, `D = diag(p, 1)`, `E = diag(1, p)`;
  - 1.2(a): dual numbers of test rings;
  - 1.2(i): lifting of points;
  - 2.3(a), (b), (d), (e), (g), (h), (i): tangent maps, `Fr` and `V` on fibres, the universal
    lifting problem, lifts `f̃` with `L_f`, tangent bases and coordinates, `pc`, `ṽ`.
- CSW Part II:
  - 1.1(c)–(e): edges, derivations fixing a point, the logarithmic derivative;
  - 1.2, paragraph *Dual numbers*: dual numbers of a reduction.
- CSW Part III:
  - Notation: good test rings;
  - 1.1: weak universality;
  - 1.2(b), (c), (f): tiny and faint points, the divisibility of `cLog_δ`;
  - 1.3(c): coordinates of a model;
  - 2.4(a), (c)–(g): the weak logarithm, arcs, arc-liftability, interpolation, existence,
    uniqueness, additivity, naturality, values.
- ADL-II:
  - 1.1(a): weakly complete, test and dagger-finite rings, `1 − pa` a unit;
  - 1.1(b): reductions;
  - 1.1(c): homomorphisms of fibres over two bases;
  - 1.2(b), (c): vector extensions, universality for a class of rings, universal vector extensions;
  - 3.5(e): models.
- Not in this part:
  - degrees of isogenies and Frobenius traces on the crystal (Part V);
  - probes, Selmer complexes and the syntomic window comparison (Part VI);
  - deep tails (Part VII).
- Comparisons that stay comparisons and create no supplier edge, as filed:
  - AbelianSchemesAndArithmeticModuli §A4.2 (`E(A)`), §A4.6 (the degree-one divided-power
    realization), §A4.7 (Grothendieck–Messing) and §A4.CR.7.2 (the crystalline Dieudonné crystal);
  - the manuscript's §13.3.1.

**Statuses as filed.**

- T1: the route is complete from Mathlib, Tau Ceti, the cited roadmaps, the cited parts of the
  family and earlier sections.
- T2: the statement is exact and the route is the library's.
- 1.1: (a)–(c) and the definitions of (e), (g) are definitions. (b) (the bijection), (d), (e), (f),
  (g) are T1.
- 2.2: (a) is a definition; (b), (c), (d) are T2.
- 2.3: (a) is T1; (b) is T2; (c) is T1 from (b) and 2.2(d), given the class of weak universality.
- 3.4:
  - (a), (b), (d) are T1;
  - (c) is T2;
  - (e), (g) are definitions; the complex of (e) is T1;
  - (f) is T1 from (c), (d) and 1.1(g);
  - (h) is T1 given the class of weak universality.
- The library works in universe 0, with rings in `Type`. "Proved in the collection's Lean
  development" refers to that case.
- The closed term of the headline is `Crystal.Theory.functionBSD`, a definition, at
  FF/Assembly/BirchSwinnertonDyer.lean:369–373. It applies the construction (CR/TheoryProof.lean,
  `theoryInst`) to the closed term `WeakUniversality.functionBSD` (same file, 365–367).

**Corrections for the design** (each checked; report, §5):

- C1: the generality of filed §1(f).
  - The library states (f) for a weakly complete `T` and a reduction `ρ` (CR/MatrixLift.lean:33,
    42).
  - The filing says both routes hold for every commutative ring and every surjection whose kernel
    lies in the Jacobson radical. That is right, but the filed route of (i), "`det A = 1 + px`", uses
    `ker ρ = pT`.
  - At the general level, (i) is composable from Mathlib (G3). State (f) at that level, as the filing
    intends.
- C2: notation clashes inside this part.
  - `E` is both the total space of `U` and Part I's matrix `diag(1, p)`.
  - `P_s` (§3(b), the idempotent `(s^*(ι∘r))_*`) is not the display matrix `P = P_(s,σ)` of §4(d).
  - `I` is both the matrix of §3(a) and a finite index set in §1(f).
  - Rename the idempotent of §3(b), for example `e_s`. Keep `P`, `V`, `D`, `E` of §4, which the
    consumers cite. The design must also choose names so that the matrix `E` and the group `E`
    cannot be confused.
- C3: the word "window".
  - In this family it names coefficient windows of Laurent series (Part I 1.1(k); Part VI §6(d),
    `WinCmp`; the syntomic window comparison of Part VI §7).
  - In the tree it names Lau's windows over a frame (FiniteFlatGroupsAndIntegralPadicHodgeTheory,
    "cyclotomic frames and windows"). FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and Tau
    Ceti call them displays.
  - G2 uses the tree's displays. The design writes "display over a frame" there and keeps "window"
    for the family's coefficient windows.
- C4: variance in G2.
  - The crystal's `Φ`, induced by the Frobenius of `A`, plays the role of the display's `V♯`.
  - The crystal's `V`, induced by the Verschiebung of `A`, is the display's Frobenius `F♯`.
  - The Hodge filtration is `D·M(T)`, and `M(T)/D·M(T)` is the Lie block modulo `p`.
  - This is the covariant normalization. FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11
    uses the contravariant one. G2 asserts the structure only, not an identification with either.
  - The library itself calls the matrix of §4(d) the "display matrix", and the image `D·M` of `Φ`
    "the filtered lattice" (docstring of CR/Display.lean).

**Remark on generality (not a final target).**

- In §3(c), dagger-finiteness of `R` enters only through weak universality. The principal ideal
  domain `k` enters only through the existence of coordinates (Part III 1.3(c)).
- With Part III's general forms G1 (weak universality over every base ring) and G4 (coordinates
  exist exactly when the Lie module is free), §3(c) holds for every good test ring `R`, every
  reduction `π : R → k` and every retract datum `(A, U) ⊂ (B, U_B)` modulo `p` whose two Lie modules
  are free.
- The design may add this once Part III's general forms are planned.

## Final targets

Locators are files and declarations of OAI26lib at commit 25d68c0. FF stands for
lean/OAI/AlgebraicGeometry/FunctionFieldBSD and CR for FF/CrystallineCohomology. ASM is
FF/Assembly/BirchSwinnertonDyer.lean. Line numbers are file lines.

**As filed (the library's shape).**

1. *Initial shells (1.1(e); CR/Response.lean:116–124, structure `Initial`; laws of `send` and `L`,
   Response.lean:130–198, CR/Tangent.lean:21–91).*
   - Setting: `p ∈ ℕ`; a base `X`.
   - An initial shell on `X` is a shell together with a response to every arrow out of `(X, s)`,
     into every shell on every base, over every test ring, any two responses being equal.
   - For initial shells, `f ↦ f_*` and `f ↦ L(f)` are additive, functorial
     (`L(g∘f) = L(g)L(f)`, `L(id) = 1`) and natural (`φ(L(f)) = L(φ^*f)`).
   - Modulo `p`, `L(f)` is the tangent matrix of `f̃`.
2. *The group `Q` (1.1(g); CR/Q.lean:54–66, 84–254).*
   - Setting: `H` an initial shell on `X`; `T` a good test ring; `ρ : T → S` a reduction.
   - Conclusion: `0 → M(T) → Q(s) → A(s_ρ) → 0` (`ins`, then `pt_ρ`) is exact.
   - Arrows act on `Q` compatibly with `red`.
3. *The lifted case (2.2(d), headline of Layer 2; CR/LiftInitial.lean:26–76).*
   - Setting: `p` prime; `Λ` a lifting (CR/LiftQuot.lean:24–35, structure `Lifting`).
   - Conclusion: the shell `H_Λ = (E(s) × M(T))/Rel(s)` is an initial shell on the base of `Λ`.
4. *Retracts and models (2.3(b), (c); CR/SummandInitial.lean:28–82, CR/ModelInitial.lean:24–53).*
   - (b) Let `X` be a retract of a base `Y` with an initial shell, over a test ring `R_X`. Then the
     fixed points of the idempotents `P_s` form an initial shell on `X`.
   - (c) Given the class of weak universality (FF/WeakCompletion/WeakUniversality.lean:22–26),
     every model `m` (CR/Model.lean:25–37; ADL-II 3.5(e)) has an initial shell `H_m` on its base
     `X_m`.
5. *Frobenius, Verschiebung and the display matrix (3.4(b), (d); CR/FAction.lean:74–231,
   CR/Display.lean:36–256).*
   - Setting: `p` prime; `H` initial on `X`; `T` a good test ring; `σ` a Frobenius lift of `T`.
   - Conclusions:
     - `VΦ = ΦV = p`;
     - there is exactly one matrix `P` with `ΦP = D`, and it is invertible;
     - `V = PE`;
     - `d : Q(s) → M(T)` with `d(ins v) = Dv − P(σ∘v)`;
     - for `δσ = pσδ`: `∇(d q) = θ(q) − V(σ∘θ(q))` and `∇(P(σ∘v)) = V(σ∘∇(Dv))`;
     - the values modulo `p`, (b)(iii)–(v) and (d)(v), (ix), (xi), (xii).
6. *The connection (3.4(c); CR/Theta.lean:32–422).*
   - Setting: `H` initial; `T` a good test ring; `δ` a derivation.
   - Conclusions:
     - there is exactly one additive `θ` with `diff_(pδ)(x) = jet(p·θ(x))`;
     - `∇ = δ + G`;
     - naturality (i)–(iii);
     - `diff_δ = jet∘θ` on `Q` when `(1 + εδ)∘s` is near `c∘s`;
     - the logarithmic-derivative values modulo `p` (v).
7. *Packages (3.4(e), (f); CR/Point.lean:43–141, CR/Package.lean:39–80,
   CR/TheoryProof.lean:35–169).*
   - (e) The definition of a package of a model, with the laws (L1)–(L7), (D1)–(D4), the naturality
     laws, (M1)–(M3) and (N), and the three-term complex (CR/Point.lean docstring, 12–19).
   - (f) Every initial shell on `X_m` gives a package `c_H` of `m`.
8. *The class of crystal theories and its construction (3.4(g), (h), headline;
   CR/Theory.lean:29–86, class `Theory` at :82; CR/TheoryProof.lean:178–195, `family` and the instance;
   ASM:369–373, `Crystal.Theory.functionBSD`).*
   - (g) A crystal theory is a family of packages `C_m`, one for every model `m`, with, for every
     `p ∈ ℕ`, every good test ring `T` and every reduction `ρ : T → S`, a comparison at `ρ`
     satisfying (C1)–(C4). It is data.
   - (h) Given the class of weak universality, there is a crystal theory: `C_m = c_(H_m)` and
     `c_(x,y)(f) = C(f)`.

**General forms and canonicity (final targets beside the filed ones).** The filed statements stay
final targets as filed.

- **G1: canonicity of the crystal of a base.**
  - Statement, part 1. Let `H`, `H′` be initial shells on one base `X`. For every test ring `T` and
    `s`, there is exactly one additive isomorphism `u_s : H(s) → H′(s)` that forms, with some
    `lin`, a response of `H′` to the identity arrow. It is natural in `T` and carries `sp` to `sp`.
    Its matrix `U_s = L(id)` is invertible, reduces to `1` modulo every `j` with `p = 0` in the
    target, and `u_s(vec v) = vec′(U_s v)`. `u_s` maps `Q(s)` onto `Q′(s)`.
  - Statement, part 2: at a good test ring with a Frobenius lift `σ` and a derivation `δ`, the data
    of §4 correspond:
    - `θ′∘u = U·θ` and `d′∘u = U·d`;
    - `V′ = U·V·σ(U)⁻¹` and `P′ = U·P·(D⁻¹·σ(U)⁻¹·D)`; the last factor is integral because
      `σ(U) ≡ 1` modulo `p`;
    - `G′ = (U·G − δ(U))·U⁻¹`.
  - So the package of a model, which the filing says is not distinguished, is determined up to
    this transport by the base `X_m`, whatever initial shell, coordinates of `U_B` and pair
    `(I, J)` are chosen.
  - For two models of one `(A, U)` and points `x`, `y` over one `ρ` with `r_x = r_y`,
    `c_(x,y)(id)` is invertible with inverse `c_(y,x)(id)`, by (C1), (C2).
  - Route:
    - the initial-object argument of §1(e): composites and identities are responses, and responses
      are unique;
    - then §4(c)(i) for `θ`;
    - the naturality of `Fr` and `Ver` with §1(e) for `Φ`, `V`;
    - §4(d)(vi) with injectivity of `Φ` for `d`;
    - `ΦP = D` for `P`;
    - the definition of `∇` for `G`.
  - Nothing in the tree states it, and the library does not state it either.
- **G2: the package as a display over the `p`-frame of a Frobenius lift.**
  - Statement, part 1. Let `c` be a package of a model, `T` a good test ring with a Frobenius lift
    `σ`, and `F_σ = (T, pT, σ, σ/p)` the `p`-frame of Tau Ceti `TauCeti.DisplayFrame.ofFrobeniusLift`
    (`p` is regular and lies in the Jacobson radical of `T`; `TauCeti.DisplayFrame.isPFrame_ofFrobeniusLift`).
    Put `M = M(T)` and `M₁ = D·M`.
  - Then `M₁` has the normal decomposition `L = ` vector block, `T = ` Lie block, so `(M, M₁)` is a
    normal pair (`TauCeti.NormalPair`; FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.6).
  - The σ-linear maps `F(x) = V(σ∘x)` and `F₁(Dx) = P(σ∘x)` make it a display over `F_σ`:
    - `F₁(a·m) = σ(a)F₁(m)`;
    - `F = p·F₁` on `M₁`;
    - `F₁(pb·m) = σ(b)F(m)`;
    - `F₁(M₁)` generates `M`.

    The normal representation is `Ψ = P`. A display over a frame is a normal pair with an
    isomorphism from its tilde module (Tau Ceti `TauCeti.DisplayFrame.Tilde`; Lau14 §2A).
    FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11 states this definition over Zink's
    frame `D_R`, and it reads the same over `F_σ`.
  - The law (L4) then says that `d∘ins` is `incl − F₁` on `M₁`. The three-term complex of §4(e) is
    the complex of this display with its connection.
  - For an initial shell, `M₁ = {v : vec(v) ∈ Q(s)}`.
  - Statement, part 2.
    - The naturality laws of §4(e) say that `P` base-changes along every strict frame map
      `φ : F_σ → F_σ′` (Tau Ceti `TauCeti.DisplayFrame.Hom.ofFrobeniusLift`).
    - For initial shells `H`, `H′` and a homomorphism of fibres `g`, `C(g)` of §4(a) is a morphism
      of displays from the display at `(s, σ)` to the display at `(t, σ)`.
  - Route:
    - (L3) and `V = PE` give the display, since `DE = p` and `D`, `E` have integer entries.
    - `M₁` is the Hodge filtration because `vec(v) ∈ Q(s)` exactly when the Lie block of `v` lies in
      `pT` (§1(d)(i) at `T/pT`).
    - For morphisms: `L(f)` maps `M₁` into `M₁` by §1(g)(vi). `L(f)·V_X = V_Y·σ(L(f))` follows from
      `Ver∘σ^*f = f∘Ver` as arrows, §1(e) and `σ(L(f)) = L(σ^*f)`.
  - G2 does not identify this display with a Dieudonné display of `A` or with
    AbelianSchemesAndArithmeticModuli §A4.CR.7.2. That identification is filed §4(i)'s open list.
- **G3: filed §1(f) at its general level.**
  - Statement: let `T` be a commutative ring and `ρ : T → S` a surjection with kernel in the
    Jacobson radical of `T`.
    - (i) A square matrix `A` over `T` with `ρ(A) = 1` is invertible.
    - (ii) The lifting of a splitting `ba = 1`, `ab = ρ(e)` of an idempotent `e` to `j₀i₀ = 1`,
      `i₀j₀ = e`, as filed.
  - The library's statement (weakly complete `T`, a reduction `ρ`) is the case used.
  - Route of (i), from Mathlib: `RingHom.isLocalHom_iff_ker_le_jacobson` makes `ρ` a local
    homomorphism. `RingHom.map_det` gives `ρ(det A) = 1`, so `det A` is a unit, and
    `Matrix.isUnit_iff_isUnit_det` applies.
  - Route of (ii): as filed. It uses only (i).
  - Mathlib has no lemma lifting such a splitting along a Jacobson-radical surjection (report, §3).

## Suppliers

On the board, earlier in the merge order. These are family parts and ADL-II. None is a roadmap pull
request or in `merge-order/ORDER.txt` yet; their design jobs are open.

- **CrystalsAndSyntomicWindows** (Part I, #45401, triaged design, `packages/CrystalsAndSyntomicWindows/target.md`).
  Its triage maps filed `§N` → minor id `N`, with clause letters kept. Used here:
  - 1.1(l): Frobenius lifts, `D`, `E`;
  - 1.2(a): dual numbers of test rings;
  - 1.2(i): lifting of points;
  - 2.3(a), (b), (d), (e), (g), (h), (i).
- **CrystalsAndSyntomicWindowsPartII** (#45402, triaged part-ii):
  - 1.1(c)–(e);
  - 1.2, paragraph *Dual numbers* (dual numbers of a reduction).
- **CrystalsAndSyntomicWindowsPartIII** (#45403, triaged part-ii):
  - Notation (good test rings);
  - 1.1 (weak universality);
  - 1.2(b), (c), (f);
  - 1.3(c);
  - 2.4(a), (c)–(g).

  Part III lists Part IV among its consumers, so there is no cycle.
- **AbelianDualityAndLiftingPartII** (#45397, triaged part-ii, `packages/AbelianDualityAndLiftingPartII/target.md`):
  - 1.1(a), (b), (c);
  - 1.2(b), (c);
  - 3.5(e).

  It lists Part IV as a consumer of filed §§1(a), 1(b), 1(c), 2(b), 2(c), 5(e). Its model
  (3.5(e)) has `k` a principal ideal domain, as the library's `Model` does (CR/Model.lean:25–37).
- **Naturality of Frobenius and Verschiebung** under homomorphisms of fibres, for G1 and G2. It is
  used through Part I 2.3(b), whose home for `Fr` and `V` is AbelianDualityAndLifting (board design
  #45481), filed §5(a). The design checks that the naturality is stated there, or states it as a step
  of G2's route.

On main:

- **FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII** (in `merge-order/ORDER.txt`, line 158),
  Layer 0, for G2:
  - §0.3: frames, `p`-frames, strict maps;
  - §0.6: normal-decomposable pairs and the block criterion;
  - §0.8: the tilde module of any frame, with the four-block formula;
  - §0.9: strict base change;
  - §0.10: the comparison `j`, with Lau's `V♯ = (1 ⊕ θ)(Ψ♯)⁻¹`;
  - §0.11: displays, stated over `D_R`.

  Tau Ceti has formalised its frames, normal pairs and tilde module (below).
- **AbelianSchemesAndArithmeticModuli** §§A4.2, A4.6, A4.7, A4.CR.7.2: comparison only, as filed.
  I read all four. The filed summaries are right, including the `ℤ/4` check of §A4.6.

Pinned libraries (each read at the pin):

- Mathlib, filed and exact:
  - `Ring.mem_jacobson_iff` (Mathlib/RingTheory/Jacobson/Ideal.lean:294);
  - `Matrix.isUnit_iff_isUnit_det` (Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean:125);
  - `Matrix.mulVec_surjective_iff_isUnit` (same file, :347).
- Mathlib, found here for G3:
  - `RingHom.isLocalHom_iff_ker_le_jacobson` (Jacobson/Ideal.lean:432);
  - `RingHom.map_det`;
  - `TwoSidedIdeal.jacobson_matrix` (Mathlib/LinearAlgebra/Matrix/Ideal.lean:352), an alternative
    route for (i).
- Tau Ceti, for G2:
  - `TauCeti.DisplayFrame` (frames, Lau §2A);
  - `TauCeti.DisplayFrame.ofFrobeniusLift`, `TauCeti.DisplayFrame.isPFrame_ofFrobeniusLift` and
    `TauCeti.DisplayFrame.Hom.ofFrobeniusLift`: the `p`-frame of a `p`-regular ring with `p` in the
    Jacobson radical and a Frobenius lift, and strict maps between such frames;
  - `TauCeti.NormalPair` and `Submodule.NormalDecomposition`;
  - `TauCeti.DisplayFrame.Tilde`, `TauCeti.DisplayFrame.tildeEquivProd` and
    `TauCeti.DisplayFrame.Tilde.toMatrix_map`.

  Tau Ceti has no structure for a display over a general frame. Its Tilde docstring describes one
  in prose: a normal pair with an isomorphism from its tilde module. G2 states it in one line, so
  no addition is needed.
- Tau Ceti, the predicate for Part I's Frobenius lifts: `TauCeti.DeltaRing.IsFrobeniusLift`
  (`p ∣ σ x − x^p`).
- Tau Ceti, `TauCeti.Dagger.weakCompletion.isUnit_one_sub_algebraMap_mul`: "`1 − pz` is a unit" in
  the finitely generated case. ADL-II 1.1(a) owns it in general.
- Carriers for `Suggested.lean`:
  - Mathlib `DualNumber`, `TrivSqZeroExt`, `Derivation`, `IsRegular`, `Matrix`,
    `LinearMap.toMatrix'`;
  - Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme` and `TauCeti.DeltaRing.IsFrobeniusLift`.

No addition is asked or needed. Every filed "Needs" item was found at its home (report, §3).

## Consumers

Board targets that cite this part (issues read whole):

- **CrystalsAndSyntomicWindowsPartV** (#45405):
  - §4(g): the class, with (C1)–(C4);
  - §4(e): the naturality laws (naturality of `P`).

  "This part uses only its class and its comparisons, never its construction."
- **CrystalsAndSyntomicWindowsPartVI** (#45406): §4(e), packages (`Q`, `ins`, `point`, `red`, `d`,
  `θ` and their laws).
- **CrystalsAndSyntomicWindowsPartVII** (#45407): §4(e), the package of a model, its tangent basis
  and the first-order law (N).
- **FunctionFieldLeadingTermsPartIII** (#45412): §4(g), (h), the crystal of a model, one of the
  twelve classes its §10 takes.
- **FunctionFieldLeadingTermsPartIV** (#45413): "CSW IV §4(g), (h)", through the closed term
  `Crystal.Theory.functionBSD`.

Through these, the family reaches DivisorClassesOnSurfacesOverFiniteFields §10.7, in prose there.
AbelianDualityOnTori I–II, NeronModelsAndHeights I–II, TransferToTheTorus and FunctionFieldLeadingTerms
I–II do not cite this part.

## Sources

- **OAI26lib** (certified, author page; the family's key): OpenAI, the formal library of
  github.com/openai/math, folder lean/OAI, at commit 25d68c0. This is the repository's head on
  2026-12-25.
  - Apache-2.0, machine-written and unrefereed, read as text.
  - The 35 files of the manifest's locator were read at that commit through the sources service.
  - Cited by file and declaration, unbackticked, as the filed Source lines do.
- **OAI26TCD** (certified, author page; the family's key): OpenAI, *The Tate conjecture for
  divisors in positive characteristic*, December 19, 2026 edition, same repository and commit.
  - One contact, as filed: §13.3.1 (Curves in formal groups), Definition 13.10, printed p. 68, and
    (13.2), (13.4), printed p. 69.
  - It concerns `p`-typical curves in a smooth commutative formal group over a finite field, with
    `F = pV⁻¹` on a rational Dieudonné module: another object.
- **Lau14** (certified, open repository; arXiv:1006.2720v4, published in Algebra Number Theory 8
  (2014)), for G2:
  - §2A (§2.1 in arXiv v4): frames, `F`-windows, normal representations `Ψ`;
  - Lemma 2.3: `V♯ = (1 ⊕ θ)(Ψ♯)⁻¹`.

  arXiv v4 numbers the subsections 2.1, 2.2 where the published version has 2A, 2B; lemma numbers
  agree. The key is the one FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII uses.
- The cited roadmaps carry their own sources:
  - Messing and Faltings–Chai for AbelianSchemesAndArithmeticModuli §§A4.6, A4.7;
  - Lau14, KPZ26 and Hoff23 for FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII Layer 0.
- No book or paper is cited by the filing, and none is needed for the filed statements. There is no
  `needs-references.toml`.

## Risks

- **Board-only suppliers.**
  - CSW Parts I–III and ADL-II are triaged only; their designs are open.
  - Their ids above are the triage mappings. Until they are pull requests, citations of them are
    sequencing edges: the section check reports them as unresolved, which is not a defect of this
    part.
  - Part IV must follow CSW I, II, III and ADL-II in the merge order, and precede CSW V–VII and
    FunctionFieldLeadingTerms III–IV.
- **Conditional headline.**
  - §3(c) and §4(h) are stated given the class of weak universality, as filed.
  - That class is Part III's T2 headline, whose route needs an addition at AdicSpacesPartIV §F1.8.
  - The closed term of the library exists, but in the tree the headline is unconditional only when
    Part III's route is complete.
- **Long T2 routes.**
  - §2(d) has five steps through arcs and interpolation (Part III 2.4(c)–(e)).
  - §3(b) and §4(c) are the library's routes, outlined.
  - No classical source covers them. Initial shells and the crystal on weakly complete rings without
    divided powers are the collection's own construction.
- **Far above the library, and not asked.** Filed §4(i)'s identification of `M(T)` with the dual of
  the crystalline Dieudonné module needs Grothendieck–Messing and divided-power thickenings
  (AbelianSchemesAndArithmeticModuli §§A4.6, A4.7, A4.CR.7.2). It stays a comparison. G2 gives the
  display structure only.
- **Acceptance test.**
  - `Suggested.lean` must state the headline (3.4(g), (h)) with simple definitions:
    - bases;
    - points of a group over `s`;
    - a universal vector extension in cocycle form, which needs a structure (ADL-II's risk);
    - coordinates, `Fr`, `V`, `f̃`, `pc`, `ṽ`;
    - logarithmic derivatives;
    - shells, responses and initial shells;
    - the package with its laws;
    - the class.
  - That is a large vocabulary, and none of it may be sorry'd data.
  - `Initial` quantifies over all bases and all shells. This is fine in Lean: it is a field of type
    `Type 1`.
  - The design should keep the acceptance test to:
    - 1.1(e) (initial shell);
    - 2.2(d);
    - 2.3(c);
    - 3.4(d)(i)–(iii) (`P` invertible, `V = PE`);
    - 3.4(h), stated as `WeakUniversality → Nonempty Theory`;
    - G2.
- **Name clashes** (C2, C3): `E`, `P`, `I` inside the part, and "window" across the family and the
  tree. The design must keep citations unambiguous.
- **Size.** Four sections, two headlines and three general forms, with no addition. Every theory used
  has a home on main, in Tau Ceti, or in a triaged board part of the family. None lies far above the
  library.
