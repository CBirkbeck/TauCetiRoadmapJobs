<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48178#issuecomment-8137684198 -->
Review (claude) of 4db0ad3

Verdict: needs_changes

**Source independence:** 12 passages compared with 2 sources (the definitions of shell, lifting, relations, fixed points, package laws and the routes of 1.1(f) and 3.4(d) against OAI26lib; the display paragraph against Lau14 Section 2.1 and Lemma 2.3), none shared: the source is Lean code and the README is prose in its own terms; largest share OAI26lib, 22 of 26 locator groups (Lau14 two, OAI26TCD two); contents compared with the module list of OAI26lib and with the contents of Lau14: independent (three layers group about thirty modules by what 3.4(h) needs, and the order is forced by the needs of 2.2, 2.3 and 3.4).

**Research link:** The crystal is the step at the characteristic in the formal proof (OpenAI, 2026) that the Birch–Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of Ш (README Summary; OAI26lib assembly file). Its display over the frame of a Frobenius lift is a window in the sense of Lau (2014), read in Lau14 §2.1.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematics collection carrying the initial-shell and crystal-theory construction. It meets the non-refereed-source/personal-mathematics and fit exceptions. The field is algebraic arithmetic geometry; the assembly supplies the BSD connection. Lau's background comparison is in Algebra & Number Theory 8(9), 2014. Native matrices and frames provide the lowest interfaces.

1. **F01** (P2) The sections of CrystalsAndSyntomicWindowsPartIII cited as §§1.2(b), 1.2(c), 1.2(f), 1.3(c) and 2.4(a), (c)–(g) do not exist there; they are its §§2.2(b), 2.2(c), 2.2(f), 3.3(c) and 4.4(a), (c)–(g)

   An implementer who follows these citations finds no section, and the schedule built from the Dependencies paragraphs points at ids that the supplier does not define. The design of CrystalsAndSyntomicWindowsPartIII, as it stands on the board (head 704630e), has four layers and says in its Conventions that Layer `k` holds the family's `§k` as section `k.k`: 1.1 (weak universality), 2.2 (gluing, tiny points, congruence subgroups, the coordinates of the logarithmic derivative), 3.3 (coordinates, with (c) for models) and 4.4 (the weak logarithm, with (a) the definition, (c) arcs, (d) arc-liftable groups, (e) interpolation, (f) existence and uniqueness, (g) values). It has no section 1.2, 1.3 or 2.4. Its own list of consumers names what this roadmap uses as 2.2(b), 2.2(c), 2.2(f), 3.3(c), 4.4(a) and 4.4(c)–(g). The content at those places is what this design uses (I read each clause against the use: tiny points additive, points trivial modulo `0` vanish, `d` divides the coordinates of the logarithmic derivative, coordinates of `U` and `U_B` for a model, arcs for a prime `p` over a good test ring, interpolation with `G(λ)y = 0` and `G(ρ)y = p·x`, existence for a prime and uniqueness over test rings, the values `ε·pv` and `(0, v)`); only the ids are wrong. This design's own rule ("filed `§N(x)` is section `N` of the layer that holds it", Conventions, the family's suppliers) gives the right ids once the layers of Part III are taken as they are; the text assumed that Part III keeps its §§2 and 3 in Layer 1 and its §4 in Layer 2.

   The smallest change: write `2.2` for `1.2`, `3.3` for `1.3` and `4.4` for `2.4` in every citation of CrystalsAndSyntomicWindowsPartIII: the opening of 2.2 (lines 388–391), 2.2(b) and its route (lines 403–405 and 414–423), Steps 4 and 5 of 2.2(d) (lines 466–474), 2.3(c) (lines 552 and 557), the Dependencies of Layer 2 (lines 584–586), the scope paragraph (lines 1051–1052) and the supplier contract (lines 1128–1138); and in the plan, the supplier entry of Part III and the prerequisites of 2.2b, 2.2d and 2.3c. `§1.1` (weak universality) is right and stays. The citations of CrystalsAndSyntomicWindows (§§1.1(l), 1.2(a), 1.2(i), 2.3(a), (b), (d), (e), (g), (h), (i)), of CrystalsAndSyntomicWindowsPartII (§§1.1(c)–(e) and the paragraph on dual numbers of 1.2) and of AbelianDualityAndLiftingPartII (§§1.1(a)–(c), 1.2(b), 1.2(c), 3.5(e)) resolve as written; I opened each.

2. **F02** (P2) The package of a model is determined by its base up to the transport of 3.6 only at test rings; as written the sentence is false at the other rings

   This is the pattern of the first round's second finding, left in one more place. After 3.6(e) the text says (lines 928–930) that the package `c_H` of a model "is determined by the base `X_m` up to this transport, whatever initial shell on `X_m` is used", and 3.4(f) says that 3.6 "relates any two packages so obtained" (lines 826–827). But `c_H` takes `Q(s)` of 1.1(g) at every ring, which is all of `H(s)` when `T` is not a test ring, and the maps `u_s` of 1.5 exist at test rings only. Take the model of rank `0` of the Check of 2.3(c) (`A = Spec k`, `B = Spec R`), the zero shell `H`, and `H′` the zero shell given the group `ℤ/2` at the rings that are not test rings; both are initial shells on `X_m`, as the Example of Layer 2 now says. At `s : R → R[1/p]` (not weakly complete: `1 − p·(1/p) = 0` is not a unit, and `R[1/p] ≠ 0` because `p` is regular) the two packages have `Q(s) = 0` and `Q′(s) = ℤ/2`, of orders `1` and `2`, and no transport relates them. At test rings the statement is right: `u_s` carries `Q(s)` onto `Q′(s)` (1.5(a)), and at good test rings (a)–(d) transport `ins`, `θ`, `G`, `P`, `d`.

   The smallest change: say "at test rings" in both sentences (for instance "so at every test ring the data of the package `c_H` are determined by the base up to this transport; at a ring that is not a test ring `Q(s) = H(s)` is not constrained"), and the same in the plan's statement of 3.6. The phrase "the uniqueness of initial shells up to a canonical isomorphism" in the guide to the layers (line 45) and in the scope paragraph (lines 1033–1034) has the same gap against the same two shells; "at test rings" there too, as 1.5 itself states it.

**Summary.** The three findings of the first round are repaired, and the repaired passages hold up under recomputation. Two new findings need changes: every citation of CrystalsAndSyntomicWindowsPartIII below its §1.1 uses a section id that the design of that roadmap does not have, and the sentence of 3.6 that the package of a model is determined by its base up to transport repeats, outside test rings, the overclaim the first round removed from the examples. There are three small corrections and two format notes, none blocking.

## C01 — The Check for `p = 2` in 3.4(d) writes `F₁` for the frame's divided Frobenius

In the Check (line 762) the equation `σ(2a) = 2σ(a) = 2·F₁(2a)` uses `F₁`, which two paragraphs earlier is the map `D·M → M` of the display, for the map `pa ↦ σ(a)` of the frame `F_σ` on `pT`. The computation is right (`σ₁(2a) = σ(a)`, so the constant is `2`), but a reader takes `F₁(2a)` for the display's map at a scalar. Give the frame's map a name of its own (`σ₁`, as Lau14 and the frame's definition have it).

## C02 — The acceptance-test plan states 1.1(f), which is not one of the four headlines

The Conventions (lines 113–123) plan a Lean file that names the four headlines as not statable, which I confirm at the pins (no carrier for groups by points, universal vector extensions with coordinates, shells or a display over a frame; `TauCeti/RingTheory/DisplayFrame` has `DisplayFrame`, `NormalDecomposition`, `NormalPair` and `Tilde` only), and that states 1.1(f) "on Mathlib's matrices". 1.1(f) is a lemma on arbitrary matrices over an arbitrary ring, not a statement about the roadmap's objects, and the review of the eventual pull request reads such a declaration as outside what the Lean file is for. Two options: state nothing and let the docstring say why; or keep 1.1(f)(ii) alone (the factorisation of a fixed idempotent, which no pinned declaration states; `CompleteOrthogonalIdempotents.lift_of_isNilpotent_ker` lifts systems through nil kernels and is a different statement) and say in the docstring that it is the one target on native carriers. Part (i) follows from the three library lemmas its route cites and would be read as padding.

## C03 — The Check "the swapped formula fails" of 3.6 needs `n ≥ 1`

For `n = 0` all matrices of the Check (line 948) are empty and `V′Φ″ = p` holds; the inequality `p·((1 + pT)/(1 + pT^p))² ≠ p` is one of `2n × 2n` scalar matrices over the domain `GW` and needs `n ≥ 1` (and an initial shell on a base with `R = GW`, which the Check supposes). Add "of rank `n ≥ 1`".

## N01 — The needs lines of 1.1, 2.2, 2.3, 3.4 and 3.7 name the family's roadmaps without section ids

They defer to the Dependencies paragraphs ("the sections … that the Dependencies of this layer list for this section"). The ids are all there, so nothing is lost at this stage; at the package stage the needs line of each section would carry its own ids, as the filed needs lines do.

## N02 — The last sentence of the acceptance-test paragraph explains the absence of a statement no reader would look for

"In particular the display laws for matrices assumed to satisfy `ΦP = D` … are not stated" (lines 120–123) records an earlier draft. The paragraph is complete without it.

## Verified sound

**Earlier findings, one by one.**

- F01 (the plan's kernel equality): repaired. Plan target 1.1c now reads "for a reduction ρ, H(ρ) onto and every element of its kernel of the form vec(v)", the filed inclusion; the added Check of 1.1(c) says "(S5) is an inclusion, not an equality … the kernel of `H(ρ)` is exactly `vec(p·M(T))`". I recomputed it (table below) and read the source: OAI26lib, CrystallineCohomology/Shell.lean, field `red_ker` (an implication) and `ker_vec_p` (the kernel is `vec` of multiples of `p`).
- F02 (rank zero off the domain of the laws): repaired in the three places named (Examples of Layers 2 and 3, Check of 3.4(e)): "`H_Λ` is `0` at every ring … every initial shell on a base of rank `0` … is `0` at every test ring", "`Q(s) = 0` at every good test ring", "At other rings no law applies". The pattern remains in 3.6 and 3.4(f): R02.
- F03 (the matrix stand-in for the display headline): repaired. The Conventions now say the four headlines are named as not statable "and nothing is stated in their place". C02 and N02 concern what is left of that paragraph.

**Adversarial table.** Values are mine; matrix instances test formulas and conventions, not the existence of a model realising them.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(c), Check on (S5) (repaired) | `T = 𝔽_p`, `n = 1`, `ρ = id`; `ρ : ℤ_p → 𝔽_p` | first: `ker H(id) = 0`, `vec(M)` of order `p²`, `vec(pM) = 0`; second: `x` in the kernel is `vec(v)`, `vec(ρ∘v) = 0`, `ρ∘v = 0`, so `v ∈ pℤ_p²`; conversely `vec(p, 0) ↦ vec(0, 0)`; index `p²` in `vec(M)` | inclusion strict, kernel `vec(pM)` both ways | none |
| 1.1(a), (b) | `ℤ → ℤ/p²`; `ℤ[x] → ℤ`; `p = 0` in `T` | `p²ℤ ⊆ pℤ`; `x ∈ ker`, `x ∉ pℤ[x]`; `ker(id_T) = 0 = pT` | as stated | none |
| 1.1(f)(ii), Check | `e = [[1,0],[c,0]]` over `ℤ_p` | `e² = e`; `ba = 1`, `ab = [[1,0],[c̄,0]]`; `i₀ = e·a₀ = (1, c)ᵀ`, `d = 1`, `j₀ = (1, 0)`, `i₀j₀ = e`, `j₀i₀ = 1`; route: `ug = g − g + g = g`, `ue = e − e + g = g` | holds | none |
| 1.1(g), Check `D` not `E` | `vec(v) ∈ Q(s)` | iff `j(v₁) = 0` for all `j` killing `p`, iff `v₁ ∈ pT`; `E(1,0) = (1,0)`, first block `1 ∉ pT` for `T ≠ 0` | holds | none |
| 1.5, Check (rescaled shell) | `n = 1`, `p = 3`, `N₀ = 1`, `A = s(1 + 3N₀) = 4` | (S12): `jet′(3v) = vec(ε·3·4v) = vec′(ε·3v)`; response `id` with `lin = A⁻¹`: `vec(v) = vec′(v/4)`; `U_s = 1/4 ≡ 1` mod `3` | initial, `U_s ≠ 1` | none |
| 2.2(b) (headline: lifted case) | `p = 0` in `T`; `n = 0` | `Rel = {(i(u), −(0, u))}`, so `κ(i(u)) = vec(0, u)` = (S7); `E(s) = M(T) = 0`, `H_Λ = 0` at every ring | sign and boundary agree | R01 for the ids its route cites |
| 2.3(a), Check | `n_X = 1`, `n_Y = 2`, `e = diag(1,0,1,0)` | `tr(e) = 2 = 2n_X` | holds | none |
| 2.3(c) (headline: models) | `A = Spec k`, `B = Spec R`, `j = r = id` | `ker π = pR`; `H_Λ = 0` at every ring, retract `0` | holds; the theorem takes the class of weak universality as filed | R01 for `§1.3(c)` |
| Layer 2 Example (repaired) | zero shell with `ℤ/2` off test rings; `R → R[1/p]` | `1 − p·(1/p) = 0`, not a unit; (S1)–(S13), (R1)–(R4) read test rings only; at test rings `u_s : H(s) → 0` bijective | as now stated | none |
| 3.4(d) (headline: the crystal) | `n = 1`, `p = 3`, `σ = id`, `P = [[0,1],[1,0]]` | `Φ = DP⁻¹ = [[0,3],[1,0]] = V = PE`; `VΦ = 3`; `F(D(1,1)) = V(3,1) = (3,3) = 3·P(1,1)`; `F₁(6·(1,1)) = P(2,6) = (6,2) = 2·V(1,1)`; `F(1,0) + F₁(0,1) = (0,1) + (1,0) = P(1,1)`; `Φ(F₁(3,1)) = Φ(1,1) = (3,1)` | display laws, `Ψ = P`, `V♯ = Φ` | C01 |
| 3.4(d), Check `p = 2` | `ℤ_2`, `σ = id` | `σ(2a) = 2a = 2·σ₁(2a)`; Zink's constant `2 − [4]` has ghost components `2 − 4^(2ⁿ) ≠ 2` | constant `2` | C01 (the letter) |
| 3.4(e), Check and Layer 3 Example (repaired) | `n = 0`, `T` good with `T → T/pT`; `T = 𝔽_p` | `0 → 0 → Q(s) → A(r) = 0`, so `Q(s) = 0`; at `𝔽_p` (`p·1 = 0`, `1 ≠ 0`) no law, `ℤ/2` allowed | as now stated | none |
| 3.4(g), (h) (headline: crystal theories) | `C(id)`; (C4) | `L([id]) = L(id) = 1`; `V : (A, Frob∘r_x) → (A, r_x)` and `Ver_s : (X, σ∘s) → (X, s)`, `c_(y,x)(V) = L(Ver_s) = PE` | direction consistent | none |
| Conventions, acceptance test (repaired) | `ℤ_3`, `P = 1`, `Φ = D`, `V = E` | `ΦP = D`, `V = PE`, `ΦV = 3` with no base | the removed statement tested nothing | C02, N02 |
| 3.6(a)–(d) | `U = u·1`, `u = 1 + 3t`, `σ(t) = t³`, at `t = 2`: `u = 7`, `σ(u) = 25` | `W = σ(u)⁻¹`, `P′ = (7/25)P`, `Φ′ = (25/7)Φ`, `V′ = (7/25)V`; `V′Φ′ = 3`, `Φ′P′ = D`, `P′E = V′`; swapped: `(7/25)²·3 ≠ 3`; `G′ = G − u⁻¹δ(u)` | formulas hold for `n ≥ 1` | C03 |
| 3.6, closing sentence | rank-zero model, `H = 0`, `H′ = 0` with `ℤ/2` off test rings, `s : R → R[1/p]` | `Q(s) = 0`, `Q′(s) = ℤ/2`; `u_s` undefined there | false off test rings | R02 |
| 3.7(a) | `Φ_X = Φ_Y = D`, `P = 1`, `σ = id`, `C = diag(2, 5)`; general `C = [[a,b],[c,d]]` | `DC = CD` forces `b = c = 0`; then `D⁻¹CD = C`, `CP = Pσ(D⁻¹CD)`, `CE = EC`; in general `D⁻¹CD = [[a, b/p],[pc, d]]`, and `Φ_Y P_Y σ(D⁻¹CD) = σ(C)D = Φ_Y C P_X` | integral exactly when `p` divides `b` | none |

**Sampled targets against the source** (all seven sections; OAI26lib at commit 25d68c0, read as text). 1.1: Shell.lean, structure `Shell` (fields as in (S1)–(S13); `red_ker`, line 63 of that file's extraction, is the inclusion), MatrixLift.lean (`matrix_unit`, `lift_matrix_factorization`, lines 37–75: stated for a weakly complete ring and a reduction; the general form over a kernel in the Jacobson radical is this roadmap's, and its route uses only `RingHom.map_det`, `Ring.mem_jacobson_iff`, `Matrix.isUnit_iff_isUnit_det`), Q.lean (`Q` quantifies over test-ring witnesses, line 58), Response.lean (names). 1.5: written here from Response uniqueness; recomputed above. 2.2: LiftQuot.lean, `Lifting` (fields `prime`, `univ` for test rings, lines 28–36), `relations` (line 68: the pairs `(i(u) + x, −(rightV u + v))`), LiftInitial.lean `initial`. 2.3: Summand.lean, SummandPoints.lean (`fixed`, line 32, quantifies over test-ring witnesses), ModelInitial.lean (`[WeakUniversality]` in scope of `lifting`, `summand`, `initial`, lines 38–57). 3.4: FAction.lean, Display.lean (its docstring speaks of the display matrix and the filtered lattice `D·M`), Point.lean (`QCData`, `LocalLaw`, `RedLaw`, `MapLaw`, `Law`: every law under `GoodTest`, lines 47–145; `Derivation ℤ T T`), TheoryProof.lean, Theory.lean, Assembly/BirchSwinnertonDyer.lean (`WeakUniversality.functionBSD` and `Crystal.Theory.functionBSD`, the second defined by applying `theoryInst` to the first, no hypotheses). 3.6, 3.7: written here; recomputed above. Every declaration name in the locator lists I checked (about 180 names over Shell, Q, MatrixLift, Response, LiftQuot, LiftInitial, Summand, SummandPoints, ModelInitial, FAction, Display, TheoryProof) is declared in its file; Package.lean has `ModLaw` and `Package` with the laws under `GoodTest`. Lau14 (arXiv v4): Section 2.1, printed p. 11 (frames with `I + pS ⊆ Rad S`, windows with `F₁(ax) = σ₁(a)F(x)`, normal representations `Ψ`), and Lemma 2.3, printed p. 12 (`V♯` the unique linear map with `V♯(F₁(x)) = 1 ⊗ x`, `F♯V♯ = θ`): they support 3.4(d) as written; Lau's word is window, which the Conventions say. No locator is flagged unverified by the author.

**Pinned libraries.** Mathlib: `RingHom.map_det` (Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean), `Ring.mem_jacobson_iff` (Mathlib/RingTheory/Jacobson/Ideal.lean: `x ∈ Ring.jacobson R ↔ ∀ y, IsUnit (x * y + 1)`), `Matrix.isUnit_iff_isUnit_det`, `Matrix.mulVec_surjective_iff_isUnit` (Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean), `DualNumber`, `Derivation`. Tau Ceti: `TauCeti.DeltaRing.IsFrobeniusLift` (RingTheory/DeltaRing/Basic.lean), `TauCeti.DisplayFrame.ofFrobeniusLift` (hypotheses: `p` regular and in the Jacobson radical), `isPFrame_ofFrobeniusLift`, `Hom.ofFrobeniusLift` (RingTheory/DisplayFrame/FrobeniusLift.lean), `Submodule.NormalDecomposition`, `TauCeti.NormalPair` (RingTheory/DisplayFrame/NormalPair.lean). All exist at the pins; no structure of a display over a frame exists there.

**Roadmaps on main.** FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.3 (frames; its Check gives `θ = 2 − [4]` for `p = 2`), §0.6, §0.11 (the display laws over `D_R`), §0.13 (displays of `p`-divisible groups over a complete Noetherian local ring with perfect residue field: the README's `§0.13` is right where the filed text has `§0.11`); AbelianSchemesAndArithmeticModuli §§A4.2, A4.6 (with its Check on `(2) ⊂ ℤ/4`), A4.7, A4.CR.7.2: all exist and say what 3.4(i) reports of them.

**Family suppliers.** CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII: designs accepted on the board, read in full at the cited clauses. CrystalsAndSyntomicWindowsPartII (head f2fd8a4) and CrystalsAndSyntomicWindowsPartIII (head 704630e): designs under review on the board, read at the cited clauses. Result: R01 for Part III; every other id resolves and states what is used (for instance CrystalsAndSyntomicWindows §2.3(b) has both naturalities `Fr∘f = f^(p)∘Fr` and `V∘f^(p) = f∘V` that 3.7 uses, §2.3(i) that `Ṽ` kills vector points, §1.2(i) surjectivity of `E(s) → E(φ∘s)`; AbelianDualityAndLiftingPartII §3.5(e) has every field of a model that 2.3(c) lists).

**Order of supply.** Dependency check:

```text
candidate: CrystalsAndSyntomicWindowsPartIV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1067 edges, 0 problem(s)
```

Section check:

```text
sections: 0 finding(s) against 5502f2323b70 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Internal order: 1.1 → 1.5, 2.2; 1.1, 2.2 → 2.3; 1.1, 2.3 → 3.4; 1.5, 3.4 → 3.6; 3.4 → 3.7. No later part and no consumer is cited as a supplier. The plan declares no supplier addition, and none is needed: every prerequisite is a cited section or a pinned declaration.

**Duplication.** Searched main and the open roadmaps by object (initial shell, universal vector extension, crystal theory, weakly complete rings, display over a frame): no other owner of shells, initial shells, packages or crystal theories; frames, normal pairs and displays stay with FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and Tau Ceti and are imported.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, TwistedBundlesAndHermitianPencilsPartV, SimultaneousNearMinimizers, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and ShimuraVarietiesPartII; frames, normal pairs and displays: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII; the Birch–Swinnerton-Dyer predicate and its inputs: DivisorClassesOnSurfacesOverFiniteFields; nothing else shared.

**Headlines and downstream use.** Four headlines (Summary): the lifted case (2.2(d)), models (2.3(c)), the crystal (3.4(b)–(d)), crystal theories (3.4(g), (h)). None is statable at the pins, as the Conventions say. Elaboration: not available (this lane does not elaborate); the design has no Lean file, so no one-tactic probe was run.

- Downstream use: a crystal theory exists given weak universality (3.4(h); consumers CrystalsAndSyntomicWindowsPartV, FunctionFieldLeadingTermsPartIII and PartIV), 6 clauses: model → AbelianDualityAndLiftingPartII §3.5(e); class of weak universality → CrystalsAndSyntomicWindowsPartIII §1.1; initial shell of a model → 2.3(c), through 2.2(d) and 2.3(b); package → 3.4(e), (f); comparison with (C1)–(C3) → 3.4(a), 1.1(e); (C4) → 3.4(b)(v), 3.4(d)(iii).
- Downstream use: the package of a model with its three-term complex (3.4(e), (f); consumers Parts VI and VII), 6 clauses: `Q`, `ins`, `red`, `pt` and exactness → 1.1(g); `θ`, `G`, `∇` → 3.4(c); `P`, `d` → 3.4(d); laws modulo `p` → 3.4(d)(v), (ix), (xi) with CrystalsAndSyntomicWindows §§2.3(h), (i) and CrystalsAndSyntomicWindowsPartII §1.1(e); first-order law → 3.4(d)(xii); the `p`-frame → Tau Ceti `TauCeti.DisplayFrame.ofFrobeniusLift`.
- Downstream use: the initial shell of a lifting (2.2(d)), 5 clauses: universality on test rings → field of the lifting, AbelianDualityAndLiftingPartII §1.2(c); the lifting problem → CrystalsAndSyntomicWindows §2.3(d); points trivial modulo `p` and the divisibility of Step 4 → CrystalsAndSyntomicWindowsPartIII §§2.2(c), 2.2(f) (cited under other ids: R01); weak logarithm → its §4.4(a), (f), (g) (R01); arcs and interpolation → its §4.4(c)–(e) (R01).

**Completeness and form.** Every theorem has its hypotheses and a locator or a route written here; each layer ends with Examples and Dependencies; every Check I evaluated is true and separates a wrong variant, except as C03 says. The layers are worked back from 3.4(g), (h) and their order is forced (2.2 needs 1.1; 2.3 needs 2.2; 3.4(h) needs 2.3). No algorithm, no machine path, no pull-request number in the README or the plan.

**Filed text.** Board issue 45404, four numbered sections.

| Filed section | In the design | Result |
|---|---|---|
| §1(a)–(g) | 1.1(a)–(g) | carried; the plan's (S5) is again the filed inclusion |
| §2(a)–(d) | 2.2(a)–(d) | carried; its citations of Part III §§2, 4 carry wrong ids (R01), the roadmap and the content cited are the filed ones |
| §3(a)–(c) | 2.3(a)–(c) | carried (`P_s` written `pr_s`); `§3(c)` of Part III cited under a wrong id (R01) |
| §4(a)–(i) | 3.4(a)–(i) | carried; the display of a `p`-divisible group is cited at §0.13, where main has it, for the filed §0.11 |

The statuses are as filed: (h) is T1 given the class of weak universality, with the library's closed term recorded beside it. The Summary opens with the filed end goal.

Filed text: 4 sections compared; departures: none.

**Beyond the filed text.** 1.5, 3.6, 3.7; the Checks and Examples; the general (Jacobson radical) form of 1.1(f) beside the filed one; the comparison with Lau14 and the Check at `p = 2`; the acceptance-test plan. R02, C01, C02, C03 and N02 concern these additions.

Source independence: 12 passages compared with 2 sources (the definitions of shell, lifting, relations, fixed points, package laws and the routes of 1.1(f) and 3.4(d) against OAI26lib; the display paragraph against Lau14 Section 2.1 and Lemma 2.3), none shared: the source is Lean code and the README is prose in its own terms; largest share OAI26lib, 22 of 26 locator groups (Lau14 two, OAI26TCD two); contents compared with the module list of OAI26lib and with the contents of Lau14: independent (three layers group about thirty modules by what 3.4(h) needs, and the order is forced by the needs of 2.2, 2.3 and 3.4).

Research link: The crystal is the step at the characteristic in the formal proof (OpenAI, 2026) that the Birch–Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of Ш (README Summary; OAI26lib assembly file). Its display over the frame of a Frobenius lift is a window in the sense of Lau (2014), read in Lau14 §2.1.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematics collection carrying the initial-shell and crystal-theory construction. It meets the non-refereed-source/personal-mathematics and fit exceptions. The field is algebraic arithmetic geometry; the assembly supplies the BSD connection. Lau's background comparison is in Algebra & Number Theory 8(9), 2014. Native matrices and frames provide the lowest interfaces.

## Not verifiable

- Elaboration: not available in this lane, and the design has no Lean file.
- OAI26lib was read as text at the commit recorded, not built; I read the statements and the bodies named above, not the whole dependency graph of the external proofs. Of the 35 files in the manifest's locator I opened 17.
- The designs of CrystalsAndSyntomicWindowsPartII and CrystalsAndSyntomicWindowsPartIII are still under review; their ids are as at the heads named and may move. The published pagination of Lau14 (Section 2A) was not reopened this round; the README cites by section and lemma.

Automatic checks set aside as false positives: the four "found nowhere" leads for the family's roadmaps (they are designs on the board, not yet roadmaps on main or open roadmap pull requests; three of the four citations resolve there, the fourth is R01).

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4db0ad346969655d175b9750cbd8b4a32400f1ff", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartIV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
