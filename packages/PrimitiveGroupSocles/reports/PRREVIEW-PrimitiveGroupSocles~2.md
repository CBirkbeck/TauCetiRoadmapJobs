# Review of PrimitiveGroupSocles (pull request #3294 at 37f2dec)

**Verdict:** accepted

**Summary.** Accepted: this head repairs all three findings of the previous review (the universe of `V` in the recognition theorems, the ownership of the finite socle alternatives, the missing regular-normal criteria), and I found no false statement in the README, the Checks or `Suggested.lean` on recomputing them, including the three-step proof of Burnside's theorem. There are two small corrections and one format note, none blocking. For the humans: none of the four cited texts could be read legally, so no locator and no wording was compared with a source, and the boundary with ArithmeticDynamicsPartII §7.5a is theirs to confirm.

## C01 — `exists_linearEquiv_zmod_mulEquiv_int` does not use that `p` is prime, and is closed by a term whose fields are `rfl`

As a target it asks an implementer for almost nothing, and its `[Fact p.Prime]` suggests a dependence on primality that is not there. With `(n : ℕ)` and `[Module (ZMod n) V]` in place of `p`, the statement is proved at the pins by the anonymous constructor whose forward map is `LinearEquiv.restrictScalars ℤ`, whose inverse takes `map_smul'` from Mathlib's `ZMod.map_smul` (`Mathlib/Algebra/Module/ZMod.lean`, line 63), and whose remaining fields and the compatibility `e g v = g v` are `rfl`; I elaborated that term. Either drop the primality binder and mark the declaration as the comparison it is (a sanity check that the two groups of §3.3 agree), or keep the comparison in the README only, where §3.3 already states it with its route.

## C02 — `isPretransitive_centralizer_of_regular` assumes transitivity of `H`, which §1.2 itself says is not needed

§1.2 (line 171) states "If `H` is semiregular then `C` is transitive", and the Lean declaration (`Suggested.lean`, line 93) carries `[IsPretransitive H Ω]` as well. The stronger README statement is the true one: for a semiregular `H` every orbit is a copy of `H`, and the centralizer contains the right multiplications on each orbit and the permutations of the orbits. For `H = ⟨(0 1)(2 3)⟩` on four points, semiregular and not transitive, the centralizer has order `8` and is transitive. Dropping the binder states what §1.2 proves; if the regular case is the one wanted as a headline, a clause in §1.2 saying that the declaration is the special case would do (the sentence at line 172 nearly says so).

## N01 — The targets of §§2.1, 3.1–3.3, 4.1–4.2 and 5.2 still carry no source locator

A section or theorem of the texts already in the reference list would do. Separately, the scope section cites Cameron §1.6, which the reference list does not name.

## Verified sound

Previous findings, at this head:

- R01 (universe of `V`): repaired. `Suggested.lean` lines 189–195 and 200–205 now read `{Ω : Type u}` and `∃ (V : Type u)`; line 239 likewise.
- R02 (ownership against ArithmeticDynamicsPartII §7.5a): repaired. Scope and ownership, lines 765–770: "The socle of a finite primitive group belongs to ArithmeticDynamicsPartII §7.5a …"; the sentence that §7.5a uses §2.2 is gone from Downstream consumers.
- R03 (regular-normal criteria absent): repaired. `isPreprimitive_iff_of_regular_normal` and `isMultiplyPretransitive_two_iff_of_regular_normal` are stated (lines 54–64) and named in §1.3.
- C01 repaired (both one-term declarations removed; §1.3 names `Subgroup.isComplement'_stabilizer`). C02 repaired (§2.1 states the commuting of distinct minimal normal subgroups for arbitrary groups). C03 repaired (§4.1 and the scope sentence name FiniteGroupInvariants §1.5 for the finite case). C04 repaired (both docstrings now say what is stated). C05 repaired (every Lean name occurs in the README). C06 repaired (description names `MulAction.IsPreprimitive` and the three suppliers).
- N01 not repaired (repeated above). N02 repaired (the affine representation is named in prose). N03 repaired (Cameron 1981 is cited in §5.1 for Proposition 5.2).

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.1 base-point bijection, regular actions | `Ω` empty; V₄ and ⟨(01),(23)⟩ in S₄; C₄ on 2 points | empty: both classes vacuous; V₄ regular; second group: (01) fixes 2; C₄: kernel of order 2, not free | holds | none |
| 1.1 change of base point | `n • (m • a)` | `= (n m) • a`, matching `regularEquiv N a (n * m)` | holds | none |
| 1.2 `N_H(H_a)/H_a ≅ C`, map `h•a ↦ (h n⁻¹)•a` | D₈ on square; S₃; well-definedness for `h' = h s` | D₈: 4/2 = 2, C = ⟨(02)(13)⟩; S₃: C = 1; `h s n⁻¹ a = h n⁻¹ (n s n⁻¹) a = h n⁻¹ a` | holds | none |
| 1.2 semiregular ⇒ centralizer transitive (`isPretransitive_centralizer_of_regular`) | H = ⟨(01)(23)⟩ on 4 points; H regular V₄ | first: centralizer C₂ ≀ C₂ of order 8, transitive; V₄: centralizer V₄ | holds without transitivity of H | C02 |
| 1.2 `centralizer_eq_bot_of_isPreprimitive` | S₃ on 3; C₃ on 3; `Ω` with ≤ 2 points | S₃: H_a self-normalizing, C = 1; C₃ regular, C = C₃ (hypothesis excludes); ≤ 2 points: H semiregular, hypothesis false | holds | none |
| 1.3 `smul_regularEquiv_of_mem_stabilizer` | g ∈ G_a, n ∈ N | `g•(n•a) = (g n g⁻¹)•(g•a) = (g n g⁻¹)•a` | holds | none |
| 1.3 primitivity criterion (Lean) | one point; D₈ with rotations; A₄ with V₄ | one point: N = 1, both sides true; D₈: ⟨r²⟩ invariant, block of opposite vertices; A₄: no invariant proper subgroup, primitive | holds | none |
| 1.3 2-transitivity criterion (Lean) | one point; A₄; AGL₁(5) | one point: both true; A₄: C₃ cyclic on 3 involutions; AGL₁(5): C₄ regular on 4 nonzero elements | holds | none |
| 1.3 converse construction `⟨n,h⟩•x = n·φ_h(x)` | product law; Tau Ceti `AffineGroup F` | `n φ_h(n') φ_{hh'}(x) = n φ_h(n' φ_{h'}(x))`; Tau Ceti action is `b + a*x` with `φ = affineAction F` | holds | none |
| 1.4 elementary abelian (Lean) | `Ω` empty (S₃ regular on Empty); one point; S₃; A₄ | empty: conclusion false, excluded by `[Nonempty Ω]`; one point: N = 1; S₃: p = 3; A₄: p = 2 | holds | none |
| 1.4 3-transitive ⇒ exponent 2; 4-transitive ⇒ degree 4; 2-primitive ⇒ exponent 2 | S₃; S₄; AGL₃(2); AGL₁(5); infinite `Ω` | S₃: bound of 4 needed; 1344 < 1680; `{x, x⁻¹}` block of size 2 forces \|N\| = 3; routes use only \|N\| ≥ 4 | holds | none |
| 2.1 normal subgroups of primitive groups | D₈ centre; S₃ on 2 points via sign; `Ω` with ≤ 1 point | D₈: orbits {0,2},{1,3}; A₃ fixes both points; ≤ 1 point: faithful forces G = 1 | holds | none |
| 2.2 commutative minimal normal (Lean) | S₄; C_p on itself; L ≠ K minimal | V₄ = C(V₄), unique; L ≤ C(K) = K forces L = K | holds | none |
| 2.2 two minimal normal subgroups (Lean) | A₅×A₅ on 60; S₃×S₃ on 6; third M | diagonal maximal, factors regular, mutual centralizers; S₃²: order-3 minimal normals intransitive, not primitive; M ≠ K gives M = C(K) = L | holds | none |
| 3.1 affine group, 2- and 3-transitivity | ZMod 5; (ZMod 2)²; 𝔽₄ over 𝔽₄ and 𝔽₂; ZMod 3; V = 0; K = 0 | orders 20, 24, 12 vs 24, 6; ZMod 3 gives S₃ (bound of four needed); V = 0 vacuous; zero ring forces V = 0 | holds | none |
| 3.1 `exists_affineGroup_mulEquiv_affineEquiv` | field F; noncommutative ring | field: `x ↦ b + a x` is F-affine; noncommutative: left multiplication is not left-linear, so `Field` is the right binder | holds | none |
| 3.2 criteria for `V ⋊ H` (Lean, any ring) | H = ⊥ on 𝔽₄; H = {±1} on ZMod p; V = 0; diagonal on (ZMod 3)² | 𝔽₄: prime field invariant, imprimitive; ±1 transitive on p−1 vectors only for p = 3; V = 0: both sides true; axis invariant | holds | none |
| 3.3 recognition (Lean), `ρ` | g = n h; S₄, A₄, S₃; D₈ with C₄ and with V₄ | `g•(m•a) = (n · h m h⁻¹)•a`; orders 24 = 24, index 2, 6 = 6; ℤ-affine maps of ZMod 4: 4·2 = 8; H of order 2 fixes a vector | holds | none |
| 3.3 `exists_linearEquiv_zmod_mulEquiv_int` | general `n` in place of `p` | elaborated term: `restrictScalars ℤ`, inverse by `ZMod.map_smul`, other fields `rfl` | holds for every n | C01 |
| 4.1 socle of an almost simple group | S₅; A₅ × C₂; M ∩ T = 1 | S₅: normal subgroups 1, A₅, S₅; A₅×C₂: C(A₅) = C₂; `[M,T] ≤ M ∩ T = 1` gives M ≤ C(T) = 1 | holds | none |
| 4.2 primitive actions, normalizer | A₅ ≤ S₅; PSL₃(2) on 7; C₅; C(T) ≠ 1 case | 120 = \|Aut A₅\|; 168 vs 336, PGL₂(7) has no subgroup of order 48; C₅: kernel C₅; C_G(T) = C_Sym(T) ≅ T regular | holds | none |
| 5.1 regular or primitive (proof step) | minimal block B, translates, pair a, b, point c off the line | lines meet in ≤ 1 point; c = (ac) ∩ (bc) fixed by N_ab; N_ab ≤ N_ac fixes the rest; N_ab = 1; kernel of order \|Ω\| normal in G, proper in N | holds | none |
| 5.1 one simple factor (proof step) | N = T², both factors regular | \|N_a\| = \|Ω\|; suborbit size divides \|Ω\| and \|Ω\|−1, so 1; N_a = 1, contradiction | holds | none |
| 5.1 Burnside (Lean) | \|Ω\| = 2; S₃; S₄; A₅ on 6; PΓL₂(8) on 28; A₅² on 60 | C₂, A₃, V₄ regular; A₅: C = 1; PSL₂(8): D₁₈ maximal, suborbits 1,9,9,9; A₅²: suborbits 12,12,15,20, not 2-transitive | holds; exclusivity follows since N = T would be regular and not | none |
| 5.2 two cases; `exists_affine_of_two_pretransitive_of_abelian_normal` | `Ω` with ≤ 1 point; PSU₃(2); Sz(2); AGL₁(5) | ≤ 1 point: G = 1, so `A ≠ ⊥` fails (vacuous, `Nontrivial Ω` not needed); 72 = 9·8 on 9 points; 20 = 5·4 | holds | none |
| Supplier definitions | FiniteGroupInvariants `IsMinimalNormal`, `socle`, `IsAlmostSimple` | `Suggested.lean` lines 93–94, 138, 174–175 on main: no finiteness binder; local `IsMinimalNormal` identical to line 94 | agree | none |

- Source locators checked against text: 0 of 17 in-text locators (none of the four sources legally readable; see below).
- Library declarations: 36 Mathlib and Tau Ceti names elaborated by `#check` at the pins; every file of the Mathlib contracts contains its declarations. Tau Ceti opened at the pin: `GroupTheory/SpecificGroups/Affine/Basic.lean` 50, 66, 74–80, 166; `Affine/Primitive.lean` 70; `LinearAlgebra/AffineSpace/AffineEquiv.lean` 45, 57, 74; `GroupTheory/Perm/Centralizer.lean` 67, 82; `GroupTheory/GroupAction/Primitive.lean` 59, 71; `GroupAction/Transitive.lean` 117; `GroupAction/Free.lean` 92; `GroupTheory/TrivialIntersection.lean` 115; `RepresentationTheory/FrobeniusGroup/Basic.lean` 238, 248, 254, 289; `Algebra/Module/ZMod/MulAut.lean` 37; `GroupTheory/Perm/WreathProduct/Primitive.lean` 101.
- Duplication by object: no action of `V ≃ᵃ[K] V` on `V`, no base-point bijection of a regular action, and no `IsMinimalNormal`, group `socle` or `IsAlmostSimple` in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: FiniteGroupInvariants §§0.3, 0.7, 1.5, 3.1 on main; ArithmeticDynamicsPartII §7.5a on main (README line 938); FiniteTwoTransitiveGroups at its head cites §§1.3, 1.4, 2.1, 3.1–3.3, 5.1, 5.2 here, all present.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only roadmap supplier is FiniteGroupInvariants, on main. Nothing changes outside the folder.
- Elaboration: `lake env lean` of `Suggested.lean` gives 23 `sorry` warnings and nothing else; no `set_option`, no sorry'd data; elaborated types of all 26 declarations compared with the README (no change needed).
- Padding probe: each of the 23 sorried theorems tried with `infer_instance`, `simp`, `rfl`, `aesop`: none closes. One closes with a short term (C01).
- Overlap check: read FiniteTwoTransitiveGroups, LocalFiniteGroupTheory, FiniteGroupInvariants, PolynomialGaloisGroups, OddOrderTheorem, FiniteGroupExtensionSplitting, ArithmeticDynamicsPartII, GraphSymmetryAndCayleyGraphs; shared: the finite socle alternatives (owner ArithmeticDynamicsPartII §7.5a, cited in the scope; §2.2 here is the statement without finiteness), minimal normal subgroups, socle and `IsAlmostSimple` (owner FiniteGroupInvariants, cited); FiniteTwoTransitiveGroups is a consumer only and hands Burnside's theorem and the affine group to this roadmap; LocalFiniteGroupTheory shares only Tau Ceti's Frobenius kernel, which both consume.

Source independence: 0 passages compared with 0 sources (none of the four cited texts is legally readable here); largest share Dixon–Mortimer, 8 of 17 in-text locators; contents compared with Dixon–Mortimer through the README's own locators only: Layer 1 draws on its §§1.6, 4.2, 7.2, Layer 2 on §4.3, Layer 5 on §§4.1, 7.2, Layers 3 and 4 on none, so no run of its sections maps onto the layers; the order Layer 1 → 2 → 5 is forced by the *Needs:* lines of §§2.1, 2.2 and 5.1. Text and table of contents not read.

Research link: Burnside's theorem (Layer 5) is the first step of the classification of finite 2-transitive groups (Cameron 1981, Proposition 5.2, as the README cites it) and the frame of FiniteTwoTransitiveGroups; Layer 2 generalises the socle alternatives used in ArithmeticDynamicsPartII §7.5a. Rests on the READMEs, not on a source read.

## Not verifiable

- Dixon–Mortimer, *Permutation Groups* (GTM 163): the publisher's DOI is paywalled; its locators in §§1.2, 1.3, 1.4, 2.2, 5.1 are unverified, including the attribution of the 2-primitive statement to Theorem 7.2A and of the proof steps of §5.1 to Theorems 7.2C and 7.2E.
- Cameron, *Permutation Groups* (CUP 1999): the DOI landing page is on a host the sources service does not classify; locators in §§1.3, 1.4, 2.2, 5.1 and the scope are unverified.
- Cameron, Bull. London Math. Soc. 13 (1981): the DOI landing page returned HTTP 403; Proposition 5.2 is unverified.
- Burnside, *Theory of Groups of Finite Order*, 2nd ed., §154: no copy on a host the sources service accepts was found.
- The mathematics of every statement was recomputed independently of the sources (table above); only the locators and the wording are unverified.

Automatic checks set aside as false positives: three "dropped section binder" leads in the listing of elaborated signatures (a ring binder shadowed by the declaration's own division-ring or `ZMod 2` binder, and section variables a field statement does not mention); two "name found nowhere" leads for `IsMinimalNormal.regular_of_commutative` and `IsMinimalNormal.eq_centralizer_of_ne`, which are declarations of this roadmap's own `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Not tested: Dixon–Mortimer (8 of 17 in-text locators) and the other three sources could not be read legally; wording and arrangement were compared with no text.
- Scope: README lines 765–770 leave the finite socle alternatives with ArithmeticDynamicsPartII §7.5a (on main) and state §2.2 without finiteness; the finite case is then a special case of §2.2. Whether to move it is a revision of that roadmap.
- Licence: README lines 876–880 name the external formalisation MarotiOrdersOfPrimitiveGroups (GitHub) for Layer 2 material; `Suggested.lean` was not compared with it and its licence was not read.
