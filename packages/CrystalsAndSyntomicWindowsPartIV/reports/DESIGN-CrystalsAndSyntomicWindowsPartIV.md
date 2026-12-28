# Design report: DESIGN-CrystalsAndSyntomicWindowsPartIV

Deliverables: `packages/CrystalsAndSyntomicWindowsPartIV/design/README.md` (TauCetiRoadmap form),
`packages/CrystalsAndSyntomicWindowsPartIV/design/plan.json` (25 targets, 46 tests, 0 gaps;
`validate_plan` returns `[]`; `design_summary`: "3 layers, 7 targets, 46 tests, 0 gaps", counting the
seven `###` sections 1.1, 1.5, 2.2, 2.3, 3.4, 3.6, 3.7), and
`packages/CrystalsAndSyntomicWindowsPartIV/sources.toml` (three sources, `sources check`: 0 problems).
No `needs-references.toml` was written: no text was missing.

## 1. What the design covers

Part IV of the seven-part CrystalsAndSyntomicWindows roadmap, a supplier roadmap (`parent`:
CrystalsAndSyntomicWindows). Its Summary names the end goal the filed "Why it matters" paragraph gives
(finite `Ш` and the Birch–Swinnerton-Dyer rank and leading-coefficient formula over global function
fields, stated by DivisorClassesOnSurfacesOverFiniteFields given named inputs) and the roadmaps between
(CrystalsAndSyntomicWindowsPartV–VII and the planned FunctionFieldLeadingTermsPartIII and PartIV, the
filed consumers).

Layers and ids (filed `§N` = minor id `N`, the triage's mapping; clause letters, numerals and the
labels (S1)–(S13), (R1)–(R4), (L1)–(L7), (D1)–(D4), (M1)–(M3), (N), (C1)–(C4) kept):

- **Layer 1, shells and initial shells over weakly complete test rings.** 1.1 (filed §1, (a)–(g)):
  bases, arrows with the bijection at a reduction, shells (S1)–(S13), first consequences (i)–(v),
  responses (R1)–(R4) and initial shells with `f_*`, `L(f)` and their values modulo `p`, matrices along a
  surjection with kernel in the Jacobson radical (stated at the general level the filing gives, the
  reduction case included), and the group `Q` with `red`, `pt`, `ins` and the exact sequence. New 1.5:
  uniqueness of initial shells on one base up to the canonical isomorphism `u`, with matrix `U ≡ 1`
  modulo `p` (triage G1, part 1).
- **Layer 2, initial shells of liftings, retracts and models.** 2.2 (filed §2): liftings, the shell
  `H_Λ = (E × M)/Rel`, the problem of an arrow, the lifted case (five steps). 2.3 (filed §3): retract
  data `(I, J)`, the shell of a retract (the filed idempotent `P_s` written `pr_s`), the initial shell
  `H_m` of a model given weak universality.
- **Layer 3, the crystal of an initial shell and the class of crystal theories.** 3.4 (filed §4,
  (a)–(i)): comparison matrices `C(g)`; `Φ`, `V` with `VΦ = ΦV = p`; the connection `θ`, `∇ = δ + G`;
  the display matrix `P` (`ΦP = D`, invertible, `V = PE`), the map `d` with (i)–(xii), and the filed
  paragraph putting it in standard terms (the `p`-frame of a Frobenius lift, the normal pair
  `(M, D·M)`, the display laws, `Ψ = P`); packages with their laws and the three-term complex; the
  package of an initial shell; the class of crystal theories (headline, data); its construction from
  weak universality (headline); the comparison paragraph. New 3.6: transport of the crystal between
  initial shells on one base (triage G1, part 2). New 3.7: functoriality of the display, `C(g)` a
  morphism of displays and base change along strict frame maps (triage G2, part 2; part 1 of G2 is now
  in the filed text of §4(d)).

Statuses are carried as filed (T1/T2, definitions; 2.3(c) and 3.4(h) given the class of weak
universality). The routes of 1.5, 3.6 and 3.7 are written here (T1 sense).

Acceptance test, recorded in Conventions: 1.1(f) at its general level and the display laws of 3.4(d)
over `TauCeti.DisplayFrame.ofFrobeniusLift` for matrices `Φ`, `P`, `V` with `ΦP = D`, `P` invertible,
`V = PE`; the other headlines need groups given by their points over a base, universal vector
extensions with coordinates, homomorphisms of fibres and weak universality, which the pins lack (the
same decision as the Part I design).

## 2. Ownership against open work

Searched by object with `roadmaps grep` (main and the 548 open roadmap pull requests at their heads,
index of 2026-12-28), in the board's packages and in the pinned libraries:

- "initial shell": only an unrelated operator-algebra use (OperatorAlgebraDynamics, a commutator bound).
  Shells, responses, initial shells, `Q`, packages and crystal theories: no owner.
- "crystal theory": hits are quantum-group crystals (FockSpacesAndUglovCanonicalBases), isocrystals and
  prismatic F-crystals (CohomologyComparisons, NewtonPolygons, PrismaticCohomologyPartIII): other
  objects.
- "display over a frame", "window over a frame", "F-window": no match anywhere. Displays exist only over
  the Dieudonné–Witt frame (FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11), which this
  roadmap cites and reads over the frame of a Frobenius lift, as filed; Tau Ceti has frames
  (`TauCeti.DisplayFrame`), the frame of a Frobenius lift, normal pairs and tilde modules, and no
  display structure (RingTheory/DisplayFrame/{Basic,FrobeniusLift,NormalPair,Tilde}.lean).
- "universal vector extension … Frobenius lift / crystal": AbelianSchemesAndArithmeticModuli §A4.2 and
  its crystalline sections (comparisons, 3.4(i)), ProetaleCohomologyOfPAdicCurvesAndTowers (citations of
  the same sections). No owner of a crystal on weakly complete rings.
- Lifting a splitting of an idempotent along a surjection with kernel in the Jacobson radical: Mathlib
  lifts idempotents only along nilpotent kernels (Mathlib/RingTheory/Idempotents.lean,
  `CompleteOrthogonalIdempotents.lift_of_isNilpotent_ker`); 1.1(f)(ii) stays here as filed.
- Board packages: `board-packages-index.txt` lists no package under review; the family's designs are
  CrystalsAndSyntomicWindows (submitted, board pull request #48147 at 11923035d, read in full),
  AbelianDualityAndLiftingPartII (submitted, #48143 at 048052596, read §§1.1, 1.2, 3.5),
  CrystalsAndSyntomicWindowsPartII and PartIII (claimed; their triage files and the revised filed text
  of their board issues read).

So this roadmap owns 1.1, 1.5, 2.2, 2.3, 3.4, 3.6 and 3.7; Mathlib and Tau Ceti statements are cited
(§8 below), and no backticked name of the README is a declaration of another roadmap.

Overlap with open pull requests: `roadmaps overlaps CrystalsAndSyntomicWindowsPartIV` answers "no
roadmap CrystalsAndSyntomicWindowsPartIV on main or in an open roadmap pull request". For the two main
suppliers I checked every open head that carries them (`roadmaps show … --pr N`): #4629, #5447, #6810
(FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII) and #5447, #6719, #6810, #7682
(AbelianSchemesAndArithmeticModuli) all keep §§0.3, 0.6, 0.11, 0.13 and §§A4.2, A4.6, A4.7,
A4.CR.7.2 with their subjects; `roadmaps overlaps FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII`
lists no dropped id. Nothing is cited that only an open revision defines.

## 3. Notions moved down from later roadmaps

None.

## 4. Proposed Part IIs and later moves

- Displays over an arbitrary frame (Lau's windows, with morphisms and base change along frame maps) are
  stated in FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11 only over the Dieudonné–Witt frame;
  3.4(d) and 3.7 state the laws inline over the frame of a Frobenius lift, as the filing reads them. A
  general section there (Layer 0) would let 3.4(d) and 3.7 cite it; not planned here, since the filed
  text writes no addition.
- The triage's remark that 2.3(c) holds for every good test ring `R`, every reduction and every retract
  datum with free Lie modules depends on CrystalsAndSyntomicWindowsPartIII's general forms G1 and G4,
  whose design is not written; not added.
- The identification of the crystal with crystalline Dieudonné theory (3.4(i), points (1)–(6)) is a
  possible later Part, far above the library.

## 5. Gaps

None (`gaps: []`). Every prerequisite is a pinned declaration, a section of a family supplier (by the
ids of its design or triage), a section of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII on main, or
an earlier target.

## 6. Sources

- OAI26lib: the files named in the README's locators were read at commit 25d68c0 from the sources
  cache (CrystallineCohomology/{Arrow, ArrowJet, LinearBasics, MatrixLift, Shell, Response, Tangent, Q,
  LiftQuot, LiftShell, LiftProblem, LiftSolution, LiftLinear, LiftArc, LiftInitial, Summand,
  SummandPoints, SummandShell, SummandInitial, Model, ModelInitial, FAction, Theta, Display, Point,
  Package, Theory, TheoryProof}.lean). Every declaration named in a README locator was found in its
  extraction (declaration lists taken with grep). Witnesses: `structure Base` (Arrow.lean, OAI26lib line
  28 of that extraction, with the field `lifts`, the factorisation through `π`), `structure Shell`
  (Shell.lean, line 32, fields map_id … jet_sp at lines 45–96), `structure Response` and
  `structure Initial` (Response.lean, lines 31 and 120), `structure Model` (Model.lean, line 29: prime,
  wc, regular, dagFinite, reduction, domain, principal, B, UB, i, r, retract), `structure Lifting`
  (LiftQuot.lean, line 28, with `prime` and `univ`), `class Theory` (Theory.lean, line 86) and
  `structure Comparison` (line 45, with `map_versch` under `Fact p.Prime`), `Package` with `inf_d`
  (Package.lean, lines 70–84), the `Fact p.Prime` and `GoodTest` context of Display.lean (line 37).
- OAI26TCD: Section 13.3.1 and Definition 13.10 on printed page 68 (OAI26TCD lines 3358–3401), (13.2)
  and (13.4) on printed page 69 (lines 3408–3445).
- Lau14: arXiv v4 Section 2.1 (frames, windows, normal decompositions and representations, base change
  along frame homomorphisms; Lau14 lines 508–549) and Lemma 2.3 with its proof (`V♯(F₁(x)) = 1 ⊗ x`,
  lines 558–572). The published version numbers the subsection 2A; lemma numbers agree. Cited with the
  arXiv numbering and the published equivalent.
- `sources.toml`: `cited_for` updated to the README's ids (OAI26lib 1.1, 1.5, 2.2, 2.3, 3.4, 3.6;
  OAI26TCD 3.4; Lau14 3.4, 3.7); the Lau14 locator states the arXiv numbering.
- Could not read: nothing. No request filed.
- Classical citations. The roadmap is written from the formal library; its objects (shells, initial
  shells, packages, crystal theories) are the collection's own and have no classical source. The
  classical notions it uses are cited through roadmaps that carry their sources (frames, normal pairs
  and displays: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and Lau14, which I read; universal
  vector extensions and crystalline Dieudonné theory: AbelianDualityAndLiftingPartII and
  AbelianSchemesAndArithmeticModuli) and Mathlib. Statements I take to be new with the formal library:
  all of 1.1 except (f), 2.2, 2.3, and 3.4(a)–(h) except the frame-and-display reading of (d).

## 7. Dependency and section checks

`gate --candidate` (direction):

```
candidate: CrystalsAndSyntomicWindowsPartIV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1022 edges, 0 problem(s)
```

`gate --sections`:

```
sections: 0 finding(s) against 7614413eb112 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`depgraph.supplier_edges` (worker's function; the family, the consumers and every roadmap on main in
`known`): edges only to CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII,
CrystalsAndSyntomicWindowsPartIII, AbelianDualityAndLiftingPartII and
FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII; none to a consumer (Parts V–VII,
FunctionFieldLeadingTermsPartIII and PartIV), none to DivisorClassesOnSurfacesOverFiniteFields (named in
the Summary only) and none to AbelianSchemesAndArithmeticModuli (comparisons only). A first draft had a
false edge to the roadmap CrystallineCohomology, read from the word "supplies" beside the formal
library's folder name `CrystallineCohomology/`; the sentence now says "gives".

`roadmaps resolve`: the only citations found nowhere are the family suppliers
AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII and
CrystalsAndSyntomicWindowsPartIII (designs on the board, no content pull request); no Lean name is found
nowhere. The worker's README scans (`scan_latex`, `scan_tex_residue`, `scan_process_residue`,
`scan_target_ids`, `scan_layer_ids`, `scan_pr_numbers`, `scan_private_paths`, `scan_long_fences`,
`scan_dropped_names` with the never-cite list): no hit; no line has an odd number of backticks. Summary:
about 500 words.

The family suppliers are named without ids on the needs lines and cited with signed ids in each layer's
`### Dependencies` (the form the Part I design used, which passed both gates). When they gain content
pull requests their ids should be re-read and signed on the needs lines.

## 8. Pinned declarations checked

| Declaration | File at the pin | Used in |
|---|---|---|
| `RingHom.map_det` | Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:320 | 1.1(f)(i) |
| `Ring.mem_jacobson_iff` (`x ∈ jacobson ↔ ∀ y, IsUnit (x*y + 1)`) | Mathlib/RingTheory/Jacobson/Ideal.lean:294 | 1.1(f)(i) |
| `Matrix.isUnit_iff_isUnit_det` | Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean:125 | 1.1(f)(i) |
| `Matrix.mulVec_surjective_iff_isUnit` | Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean:347 | 3.4(d)(ii) |
| `RingHom.isLocalHom_iff_ker_le_jacobson` (alternative route, not cited in the README) | Mathlib/RingTheory/Jacobson/Ideal.lean:432 | — |
| `DualNumber`, `Derivation` | Mathlib | 1.1, 3.4(c) |
| `TauCeti.DeltaRing.IsFrobeniusLift` | TauCeti/RingTheory/DeltaRing/Basic.lean:148 | 3.4 |
| `TauCeti.DisplayFrame` (structure: `I + pS ≤ jacobson`, Frobenius lift, `φ₁` generating) | TauCeti/RingTheory/DisplayFrame/Basic.lean:82 | 3.4(d) |
| `TauCeti.DisplayFrame.ofFrobeniusLift` (needs `IsRegular p`, `p ∈ jacobson`, a Frobenius lift) | TauCeti/RingTheory/DisplayFrame/FrobeniusLift.lean:85 | 3.4(d) |
| `TauCeti.DisplayFrame.isPFrame_ofFrobeniusLift` | same file | 3.4(d) |
| `TauCeti.DisplayFrame.Hom.ofFrobeniusLift` (strict map from a ring map intertwining the lifts) | same file:148 | 3.7(b) |
| `TauCeti.NormalPair` (finite free summands), `Submodule.NormalDecomposition` | TauCeti/RingTheory/DisplayFrame/NormalPair.lean:420, 97 | 3.4(d) |

## 9. Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(a) base condition | `ℤ → ℤ/p²`; `ℤ[x] → ℤ`, `x ↦ 0`; `p = 0`; `p = 1` | `ker = p²ℤ ⊆ pℤ`: base; `ker = (x) ⊄ (p)`, `ℤ[x] → 𝔽_p[x]` does not factor: not a base; `p = 0`: `ker π ⊆ 0`, `π` bijective; `p = 1`: `ker π ⊆ R` always | holds; condition is `ker π ⊆ pR` | equivalence added, two Checks |
| 1.1(b) bijection at a reduction | `p = 0` in `T` | `ker(id) = 0 = pT`, so arrows = homomorphisms of fibres at `s_id` | holds | Check |
| 1.1(c) shells | `n = 0` zero shell; `H = M`, `vec = id` | zero shell: all axioms `0 = 0`; `H = M`: every `sp(x) ∈ vec(M)` so (S8) gives `q = 0` on `E(s_id)` | zero shell is a shell; `H = M` is not | two Checks |
| 1.1(d)(iii) | `p = 0`; `p` regular | `p = 0`: `(0, u) = εw` gives `w₁ = 0`, `u = εw₂`, `τ(v) = τ(0, w₂)`; regular: `pv = pw` so `v = w` | holds | none |
| 1.1(d)(iv) | `T = ℤ_p`, `ρ[ε] : ℤ_p[ε] → 𝔽_p[ε]` | kernel `p·ℤ_p[ε]`; `u = p(a + εb)`, `vec(pa) = 0` gives `pa = 0`, `u = ε·pb` | holds | none |
| 1.1(e) `L(f)` modulo `p` | `f = p·id`; vector point `i(εw)` | `L(p·id) = p·1`, first block `p·Tan(id) = 0` mod `p`; `(Lie, vector)` block must vanish since `q∘f̃ = f∘q` kills `Tan` image of `i(εw)` | holds | Checks |
| 1.1(e) initial shell | `n = 0` | groups `0`, unique response `0` | zero shell initial | Check |
| 1.1(f)(i) | `ℤ → 𝔽_p`, `1 + p`; `ℤ_p`; `[[1, p], [p, 1]]` over `ℤ_p` | `1 + p` not a unit of `ℤ` (Jacobson radical `0`); unit of `ℤ_p`; `det = 1 − p²`, a unit | needs the kernel condition | stated at the filed general level; Check |
| 1.1(f)(ii) | `e = [[1, 0], [c, 0]]`, `a = (1, c̄)ᵀ`, `b = (1, 0)` over `ℤ_p → 𝔽_p` | `e² = e`; naive `a₀b₀ = [[1, 0], [c + p, 0]] ≠ e`; route `i₀ = (1, c)ᵀ`, `j₀ = (1, 0)`, `i₀j₀ = e`, `j₀i₀ = 1` | route needed, holds | Check; index sets renamed `ℐ`, `𝒥` |
| 1.1(g)(ii)–(iv) | `T = 𝔽_p` (`p = 0`); `n = 1`, `v = (1, 0)` | `Q(s) = sp(E(s_id))`; `ins(1, 0) = vec(p, 0) = 0`; `vec(E(1, 0)) = vec(1, 0)` not in `Q` (first block nonzero over `T/p`) | (iii) needs `p` regular, as stated; `D` not `E` | two Checks |
| Conventions `D`, `E` | `n = 1`, `p = 3`, `v = (1, 1)` | `Dv = (3, 1)`, `Ev = (1, 3)`, `Dv ≡ (0, 1)` mod `3`; `DE = diag(3, 3)` | convention pinned | witness in Conventions |
| 1.5 uniqueness | `H′ = H`; rescaled shell `vec′ = vec∘s(1 + pN₀)` | `U = 1`; `U = s(1 + pN₀)⁻¹ ≡ 1` mod `p`, `≠ 1` when `p·s(N₀) ≠ 0`; (S12): `jet′(pv) = vec(ε·p·s(1 + pN₀)v) = vec′(ε·pv)`; (S7), (S13) at `p = 0`: `pN₀ = 0` | holds; `U` not `1` in general | Checks |
| 2.2(b) `H_Λ` | `p = 0` in `T`; `n = 0`; `x` trivial mod `p`, `px = 0`, `p` regular | `Rel = {(i(u), −(0, u))}`, pushout; `H_Λ = 0`; weak log `v` with `pv = 0`, so `v = 0` and `κ(x) = 0` | holds; `κ` not injective | three Checks |
| 2.2(d) Step 5 | `p = 0`; `p` regular | `p = 0`: `x` trivial mod `0` is `0`; regular: `p·w(x) = 0` gives `w(x) = 0` | both branches covered (test ring: `p = 0` or regular) | none |
| 2.2(d) Step 2 | vector point `i(εw) = τ(0, w)` | `F(i(w)) = vec(λ_f(0, w)) = vec(Lw)`, so `λ_f(0, w) = Lw` | consistent with 2.2(c) | Check |
| 2.3(a) retract data | `X = Y`, `ι = r = id`; trace | `e = L(id) = 1`, `I = J = 1`; `tr(e) = tr(IJ) = tr(JI) = 2n_X` | holds | two Checks |
| 2.3(b) (S3) | `I = 0` with `JI = 1` impossible for `n_X ≥ 1` | `JI = 1` makes `v ↦ s(I)v` injective; without it `vec_X` could vanish | hypothesis `JI = 1` needed | none |
| 2.3(c) models | `A = Spec k`, `B = Spec R`; `π` a reduction | `n = 0`, `H_m = 0`; `ker π = pR` so the base clause holds | holds | two Checks |
| 3.4(a) | `g = p·id`; isomorphism `g` | `C = p·1`, `ρ(C) = 0`; `C(g⁻¹)C(g) = C(id) = 1` | holds | Checks |
| 3.4(b) | blocks modulo `p`; `T = ℤ_p`, `σ = id` | `Φ ≡ [[0, 0], [∗, M]]`, `V ≡ [[Tan V, 0], [∗, 0]]`, `VΦ ≡ ΦV ≡ 0`; `x^p ≡ x` mod `p`, `σ∘s = s` | consistent | Checks |
| 3.4(c) nearness | `δ₁ = pδ`; `δ₁ = δ` on `GW`, `δ = T d/dT`, `s(a) = T` | `j(a + pδ(a)ε) = j(a)`; `δ(T) = T ∉ pGW`, so `(1 + εδ)∘s` not near `c∘s` | `pδ` always qualifies, `δ` not always | Check |
| 3.4(c)(iii) | `a = p`; basis vectors | `δ(p) = 0`, `∇(pv) = p∇(v)`; `∇(e_i) = Ge_i` | holds | Check |
| 3.4(d)(i)–(iii) | consistency; `n ≥ 1`, `T ≠ 0` | `ΦV = ΦPE = DE = p`; `Φ` not invertible (first block `≡ 0`), `P = Φ⁻¹D` over `T[1/p]` only | holds; `P ≠ Φ⁻¹` | Check, with the `n ≥ 1`, `T ≠ 0` qualifier |
| 3.4(d)(xii) hypotheses | `σ₁(a + bε) = σ(a)` | `σ(a) − a^p = pt` gives `σ₁(a + bε) − (a + bε)^p = p(t − a^(p−1)bε)` | `σ₁` exists whenever `σ` does: not vacuous | Check |
| 3.4(d) display | `n = 1`; `p = 2`, `T = ℤ_2`, `σ = id`; the laws | `D·M = pT × T`, `E·M = T × pT`; `σ(2a) = 2σ(a) = 2F₁(2a)`, constant `2`; `F(Dx) = PEDσ(x) = pPσ(x)`; `F₁(pa·x) = F₁(D(E a x)) = PEσ(a)σ(x) = σ(a)F(x)`; `F(x₁, 0) + F₁(0, x₂) = Pσ(x)`; `Φ(Pσ(x)) = Dσ(x) = σ(Dx)` | all laws hold; `Φ` = Lau's `V♯` | Checks; Lau14 remark added |
| 3.4(e) complex | composite; `n = 0`; well-definedness | `∇(Dx − Pσx) − ∇(Dx) + PEσ(∇Dx) = −∇(Pσx) + Vσ(∇Dx) = 0` by (L7); `n = 0`: `Q = 0`, `0 → 0 → 0`; `q − q′ = ins(x)` | holds | three Checks |
| 3.4(g) (C4) | direction; `p` composite; redundancy | `V : (A, Frob∘r_x) → (A, r_x)`, `c_(y,x)` matches `Ver_s`; no model for composite `p`; `ρ∘s_y = ρσs_x = Frob∘ρs_x` gives `r_y = Frob∘r_x` | holds; one hypothesis redundant | Checks; redundancy under Doubts |
| 3.4(h) | (C1) | `C(id) = L([id]) = L(id) = 1` | holds | Check |
| 3.6 transport | consistency; swapped `Φ″ = UΦσ(U)⁻¹` with `U = (1 + pT)·1` over `GW`; sign of `G′` with `U = u·1` | `V′Φ′ = p`, `Φ′P′ = σ(U)DW = D`, `WE = E + ENDE = E(1 + pN)`; `V′Φ″ = p((1 + pT)/(1 + pT^p))² ≠ p`; `∇′(ue_i) = δ(u)e_i + uG′e_i = uGe_i` with `G′ = G − u⁻¹δ(u)`, the opposite sign leaves `2δ(u)e_i` | formulas consistent; variants refuted | three Checks |
| 3.6(c) integrality of `W` | `σ(U)⁻¹ = 1 + pN` | `D(1 + END) = D + pND = (1 + pN)D` | `W` integral | none |
| 3.7 morphisms | `n = 1`, `C = [[a, b], [c, d]]`; `g = Fr`; `g = p·id`, `id` | `D⁻¹CD = [[a, b/p], [pc, d]]`; `Φ` first block `≡ 0`, `Φ(M) ⊆ D·M`; `C = p·1`, `1` | holds; integrality exactly the (Lie, vector) block condition | Checks |
| 3.7 identities | `Φ_Y C P_X` | `Φ_Y P_Y σ(D⁻¹CD) = Dσ(D⁻¹CD) = σ(C)D = σ(C)Φ_X P_X = Φ_Y C P_X` | `F₁`-compatibility follows from Frobenius naturality | route |

Context (pass item 2): the standing hypotheses are in each statement (good test ring for 3.4(c), (d), 3.6,
3.7; `p` regular for 1.1(g)(iii) and 3.4(b)(vi); a test ring `R_X` in 2.3(a)). Generality (item 3):
1.1(f) is stated at the general level the filing gives, and the acceptance test is to follow it.
Duplication (item 9): frames, normal pairs, Frobenius lifts and the matrix lemmas are cited at the pins,
not restated.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Statement: Scope, statuses, "Owned elsewhere", "Notation and conventions" | Summary, Conventions, Scope and ownership, supplier contracts | reworded (letters `pr_s`, `ℐ`, `𝒥` chosen against clashes; "trivial modulo `p`" as filed) |
| §1(a) Bases | 1.1(a) | reworded; equivalent form `ker π ⊆ pR` added |
| §1(b) Arrows | 1.1(b) | reworded |
| §1(c) Shells, (S1)–(S13) | 1.1(c) | same, reworded |
| §1(d) First consequences | 1.1(d) | same, reworded |
| §1(e) Responses, initial shells, `f_*`, `L(f)` | 1.1(e) | same, reworded |
| §1(f) Matrices over a weakly complete ring | 1.1(f) | reworded: the general form the filing states leads, the reduction case kept; route (i) written for the general case with the filed `det A = 1 + px` for reductions; finite index sets renamed `ℐ`, `𝒥` |
| §1(g) The group `Q` | 1.1(g) | same, reworded |
| §1 Needs | Needs line of 1.1 and Layer 1 Dependencies | same; Mathlib `RingHom.map_det` added for the general route |
| §2(a) Liftings | 2.2(a) | same |
| §2(b) The shell of a lifting | 2.2(b) | same, reworded |
| §2(c) The problem of an arrow | 2.2(c) | same, reworded |
| §2(d) The lifted case | 2.2(d) | same, reworded |
| §3(a) Retract data | 2.3(a) | same |
| §3(b) The shell of a retract | 2.3(b) | reworded: the idempotent `P_s` is written `pr_s` |
| §3(c) The initial shell of a model | 2.3(c) | same |
| §4(a) Comparison matrices | 3.4(a) | same |
| §4(b) Frobenius and Verschiebung | 3.4(b) | same |
| §4(c) The connection | 3.4(c) | same |
| §4(d) `P` and `d`, with the paragraph in standard terms | 3.4(d) | same, reworded; the slip "§0.11 there, over a complete Noetherian local ring with perfect residue field" corrected to FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.13 (Doubts) |
| §4(e) Packages, laws, three-term complex | 3.4(e) | same, reworded |
| §4(f) The package of an initial shell | 3.4(f) | same |
| §4(g) Headline: the class of crystal theories | 3.4(g) | same |
| §4(h) The construction | 3.4(h) | same |
| §4(i) Comparison and known results | 3.4(i) | reworded; AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7, A4.CR.7.2 carried there as comparisons (filed "comparison only"), not on the needs line |
| §4 Needs | Needs line of 3.4 and Layer 3 Dependencies | same (FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.11 signed; Mathlib `Matrix.mulVec_surjective_iff_isUnit`) |
| "Not in this entry" | Scope and ownership | same (later parts named only under Downstream consumers) |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References and sources.toml | same (OAI26lib, OAI26TCD; Lau14 kept from the triage) |

## Beyond the filed text

- New sections 1.5 (uniqueness of initial shells), 3.6 (transport of the crystal between initial
  shells on one base) and 3.7 (functoriality of the display), with routes written here.
- In 3.4(d), the remark that `Φ` is the matrix of Lau's `V♯` and `V` that of `F♯` (Lau14, Lemma 2.3,
  read), and the Tau Ceti names for the frame and the normal pair.
- Checks throughout (46 in the plan), the convention witness for `D`, `E`, and the equivalent form
  `ker π ⊆ pR` of the base condition.
- The Lau14 citation for frames and windows (Section 2.1, arXiv numbering).

## Doubts about the filed text

- §4(d), last sentence: "the display of a `p`-divisible group (§0.11 there, over a complete Noetherian
  local ring with perfect residue field)". FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11
  defines displays over the Dieudonné–Witt frame; the anti-equivalence with `p`-divisible groups over a
  complete Noetherian local ring with perfect residue field is its §0.13. A plain slip of the section
  number, corrected to §0.13 in 3.4(d).
- §4(g), (C4): the hypothesis `Frob_S∘r_x = r_y` follows from the others (`ρ∘s_y = ρ∘σ∘s_x =
  Frob_S∘ρ∘s_x = Frob_S∘r_x∘π`, and `π` is onto). It is harmless and kept as filed.
- No filed statement is false that I could find, and no status is contradicted by the files read.

## Suspicious text

None. No fetched or filed text asked for any action.
