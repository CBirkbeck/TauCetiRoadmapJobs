# Review of PrimitiveGroupSocles (pull request #3366 at 4bec892)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 385 changed lines since `b8a3244`. I recomputed every statement, Check and Lean declaration the change adds or restates: Layer 2 for faithful quasi-primitive actions, the base-point isomorphism between two minimal normal subgroups, multiple primitivity in §1.3, the affine-space form of §3.1, irreducibility in §3.2, recognition for every modulus in §3.3, and the generalised §§4.2, 5.1 and 5.2. I also elaborated the file and checked the earlier review's remarks. None is false or overclaimed, and the record of the README on `main` is kept (no layer or item removed or renumbered). Accepted, with three small corrections and two format notes, none blocking. For the humans: none of the four cited texts could be read legally, so no locator or wording was compared with a source.

## C01 — `isPretransitive_range_constVAddHom` is proved by a one-line term, so as a target it asks an implementer for nothing

On a copy of `Suggested.lean` at the pins, `exact ⟨fun x y => ⟨⟨_, Multiplicative.ofAdd (y -ᵥ x), rfl⟩, vsub_vadd y x⟩⟩` closes it (lines 177–180). Its companion `isCancelSMul_range_constVAddHom` needs a few more lines and is a fair target. The smallest repair is to mark the transitivity statement in its docstring as a sanity check. Alternatively, merge the two into the single regularity statement of README §3.1 (lines 440–443), "transitive and free".

## C02 — The description says the isomorphism `K ≃* L` relates "two regular normal subgroups"; the head states it for two distinct minimal normal subgroups

Two regular normal subgroups need not be isomorphic. The roadmap's own Check in §1.3 (lines 262–266) gives the dihedral group of order 8 on four points, whose rotations `C₄` and the Klein group are both regular and normal. README §2.2 (lines 393–399) and `IsMinimalNormal.exists_mulEquiv_of_ne` state the isomorphism for two distinct minimal normal subgroups of a faithful quasi-primitive group. Would read: "The isomorphism `K ≃* L` between two distinct minimal normal subgroups takes a base point `a` …". The list of generalisations also omits two changes: §1.1 drops nonemptiness from the converse, and §1.2 replaces "finite `Ω`" by "finite point stabilizer". A clause for each would complete it.

## C03 — The docstring of `IsMinimalNormal.eq_centralizer_of_ne` cites Dixon–Mortimer, Theorem 4.3B for the quasi-primitive statement

The README itself says (§2.2, lines 386–388) that the cited sources state this for primitive groups, so the docstring (`Suggested.lean`, lines 130–132) attributes more to the source than the README does. Would read "(README 2.2; Dixon–Mortimer, Theorem 4.3B, for primitive groups)".

## N01 — Five names in code font are declared nowhere

These are the four statements about automorphism groups in §1.4 (lines 303–310), `exists_prime_pow_eq_one_of_forall_exists_mulAut` and the three after it, and `IsMinimalNormal.mulEquivOfNe` in §2.2 (line 399, repeated in the docstring at `Suggested.lean` line 156). Under the README's convention a backticked name of the roadmap's own is a declaration of `Suggested.lean`, so a reader who searches for them finds nothing. Either declare the four §1.4 statements, which are statable at the pins, or write them and the isomorphism as proposed names in prose.

## N02 — The earlier note on missing locators is not repaired, and now also covers changed text

The targets of §§2.1, 3.1–3.3, 4.1–4.2 and 5.2 still carry no source locator. The quasi-primitive forms that the change introduces in §§2.1, 2.2 and 4.2 have no source at all; the texts cited in §2.2 state only the primitive case.

## Questions for the author

- Is there a published statement of the quasi-primitive form of §2.2 that you intend to cite (Praeger's O'Nan–Scott theorem for quasiprimitive groups is the one I would expect)? I could not check its statement or numbering, so I do not ask for it.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.1 converse, nonemptiness dropped | `Ω` empty; `A₃` on 3 points; `⟨(01),(23)⟩` on 4 | empty: `Nat.card N = 0`, regular vacuously; `A₃`: 3 = 3, stabilizer order 1; second group intransitive, excluded | holds | none |
| 1.2 orbit of `C` equals fixed points of `H_a` when `H_a` finite | D₈ on square; S₃; `x ↦ 2ᵏx + b`, `b ∈ ℤ[1/2]`, on cosets of ℤ-translations | D₈: fix = {0,2} = orbit; S₃: {a}; infinite: `H_a = ℤ ⊊ H_b = ½ℤ`, `b` fixed, not in orbit | holds; finiteness needed | none |
| 1.3 complement for every regular `N`; order product | S₄ with non-normal regular `⟨(0123)⟩`; infinite `G` | 4 · 6 = 24; infinite: one factor infinite, 0 = 0 | holds | none |
| 1.3 pair `(n, n⁻¹g)` under `mulEquivSubgroup` | S₄, `N = V₄`, `a = 0`, `g = (01)` | `n = (01)(23)`, `n⁻¹g = (23)` fixes 0, product `g` | holds | none |
| 1.3 `(k+1)`-primitive iff stabilizer `k`-primitive, `k ≥ 1` | A₄ (k = 1); AGL₁(5); C₄ regular (k = 0) | A₄: C₃ primitive on 3; AGL₁(5): C₄ imprimitive on 4; C₄: 0-primitive, not primitive | holds for `k ≥ 1`, fails at 0 as the Check says | none |
| 1.3 action through the image in `MulAut N` | S₄ with V₄; `H ≤ V ≃ₗ V` | image of point stabilizer is `MulAut V₄ ≅ S₃`, fixes 1; linear maps fix 0 | holds | none |
| 1.4 automorphism statements: elementary abelian, exponent 2 | C₃; additive ℚ; (ZMod 2)³ with GL₃(2) | C₃: 2-transitive on 2, exponent 3 (bound 4 needed); ℚ: transitive, not elementary abelian (finiteness needed); GL₃(2) 2-transitive, exponent 2 | holds | N01 |
| 1.4 automorphism statements: 3-transitive, primitive | V₄ with S₃; C₅ with C₄; (ZMod 2)² with C₃ | S₃ 3-transitive, 4 elements; C₄ regular imprimitive, so hypothesis fails; C₃ primitive, exponent 2 | holds | none |
| 2.1 faithful quasi-primitive | A₅ on cosets of C₃; D₈ centre | degree 20, core 1, C₃ < A₄ so imprimitive, A₅ transitive; centre orbits {0,2}, {1,3} | holds | none |
| 2.2 two minimal normal subgroups, quasi-primitive | A₅ × A₅ on 60; route; third `M` | `L ≤ C(K)` semiregular, `L` transitive, so equal; `K` abelian gives `K ≤ L`; `M ≠ K` gives `M = L` | holds | none |
| 2.2 `exists_mulEquiv_of_ne`, `l • a = k⁻¹ • a` | product; variant without inverse | `ψ(k₁)ψ(k₂)a = k₂⁻¹k₁⁻¹a = (k₁k₂)⁻¹a`; without inverse an anti-homomorphism | holds | none |
| 2.2 Check, S₃ × S₃ on 6 points | minimal normal subgroups; diagonal | A₃ × 1, 1 × A₃ of order 3; diagonal in subgroup of order 18 < 36; kernel trivial | holds | none |
| 3.1 affine space: faithful, translations regular and normal, conjugation | `P = V`; zero ring | zero ring: `P` one point; `g(v +ᵥ g⁻¹y) = (linear g) v +ᵥ y` | holds | none |
| 3.1 order formula without finiteness | ℚ over ℚ; (ZMod 2)²; `V = 0` | ℚ: translations inject, 0 = 0; 24 = 4 · 6; 1 = 1 · 1 | holds | none |
| 3.1 `exists_affineGroup_mulEquiv_affineEquiv` over `CommRing` | ℤ; zero ring; quaternions | ℤ ⋊ {±1} both sides; both trivial; `x ↦ ax` left-linear only for central `a` | holds; commutativity needed | none |
| 3.1 `isPretransitive_range_constVAddHom` | one-tactic probe | closes by one `exact` term at the pins | holds | C01 |
| 3.2 Checks: ZMod 9, `V = 0` | ZMod 9 with ±1; ZMod 3; `V = 0` | {0,3,6} invariant, D₁₈ imprimitive; S₃ 2-transitive; one point primitive, one subrepresentation | holds | none |
| 3.2 irreducible as `IsSimpleOrder (Subrepresentation _)` | A₄ on (ZMod 2)²; D₈ with V₄ | C₃ cycles nonzero vectors, no invariant line; order-2 `H` fixes `(02)(13)`, invariant line | holds | none |
| 3.3 recognition for every `p` | `p = 0, 1, 4`; D₈ with C₄ | 0: `zmodModule` gives ℤ-module; 1: `N`, `G` trivial; affine group of ZMod 4 has order 8 = \|D₈\| | holds | none |
| 4.1 socle of almost simple group (sample) | S₅; A₅ × C₂ | S₅ normal subgroups 1, A₅, S₅; `C(A₅) = C₂`, not almost simple | holds | none |
| 4.2 dichotomy for normal non-commutative `T` | A₅ × A₅ with `T = A₅ × 1`; S₅; `M ≤ C(T)` | `C = 1 × A₅` minimal; S₅: `C = 1`; nontrivial normal `M` transitive in semiregular `C`, so `M = C` | holds | none |
| 4.2 normalizer order divides `Nat.card (MulAut T)` | A₅ ≤ S₅; PSL₃(2) on 7; infinite `MulAut T` | 120 ∣ 120; 168 ∣ 336; everything divides 0 | holds | none |
| 4.2 `T ⊔ stabilizer G a = ⊤` for transitive `T` | S₅ with A₅; S₃ with `⟨(12)⟩` | `g = t(t⁻¹g)`; intransitive `⟨(12)⟩ ⊔ G₀ = ⟨(12)⟩ ≠ S₃` | holds; transitivity needed | none |
| 5.1 equal suborbits, normal subgroup of transitive group | S₄ with V₄; D₈ with centre; infinite `X` | 4 ∣ 4; 2, 2 ∣ 4; ncard 0 ∣ 0 | holds | none |
| 5.2 almost simple embedding by `MulAut.conjNormal` | S₅; A₅ on 6 points | S₅ → Aut A₅ ≅ S₅, kernel `C(A₅) = 1`; A₅ onto inner automorphisms | holds | none |
| Headline: Burnside's theorem (unchanged) | 2 points; S₄; PΓL₂(8) on 28 | C₂, V₄ regular; PSL₂(8) suborbits 1, 9, 9, 9, primitive, not regular | holds | none |
| Headline: affine alternative (unchanged) | AGL₁(5); at most one point | 20 = 5 · 4; one point: `G` trivial, `A ≠ ⊥` fails | holds | none |
| Headline: regular normal criteria (unchanged) | D₈ with rotations; A₄ with V₄ | `⟨r²⟩` invariant, imprimitive; C₃ transitive on 3 involutions, 2-transitive | holds | none |
| Description: isomorphism between "two regular normal subgroups" | D₈ on 4 points | C₄ and V₄ both regular normal, not isomorphic | false as written | C02 |
| Docstring of `IsMinimalNormal.eq_centralizer_of_ne` | README §2.2 | README: sources state primitive case; docstring cites Theorem 4.3B for quasi-primitive | overattribution | C03 |

- Earlier remarks: C01 repaired (the one-term comparison declaration is absent on `main` and here; §3.3 lines 558–562 keep it in prose); C02 repaired (`isPretransitive_centralizer_of_isCancelSMul`, `Suggested.lean` line 93, assumes only semiregularity); N01 not repaired (N02).
- Record: README at `b8a3244` against the head, layer by layer: 5 layers, ids and subjects kept, no item removed; restated items in §§1.1, 1.2, 2.1, 2.2, 3.1, 3.3, 4.2, 5.1, 5.2 keep their statements with weaker hypotheses; no Lean declaration removed, two bundled statements split.
- Source locators checked against text: 0 of 17 in-text locators (no text legally readable); the change adds or alters no locator.
- Library declarations opened at the pins: Mathlib `GroupAction/MultiplePrimitivity.lean` 98–106, 115, 121, 159 (bound `1 ≤ n`); `GroupAction/Primitive.lean` 110–112, 288; `GroupAction/Blocks.lean` 448, 668; `Algebra/Group/Action/End.lean` 121; `RepresentationTheory/Irreducible.lean` 29 (`Field k`); `RepresentationTheory/Basic.lean` 425; `Algebra/Module/ZMod.lean` 44–48 (every `n`, ℤ at 0); `Subgroup/Centralizer.lean` 186. Tau Ceti `SpecificGroups/Affine/Basic.lean` 50, 66, 74, 83 (any ring); `Algebra/Module/ZMod/MulAut.lean` 33–37 (any `n`); `GroupAction/Transitive.lean` 117; `LinearAlgebra/AffineSpace/AffineEquiv.lean` (no action of `P ≃ᵃ[k] P` on `P`, nor in Mathlib).
- Duplication by object: no quasi-primitive socle theory, no action of affine equivalences on an affine space, no equal-orbit lemma for normal subgroups and no `T ⊔ stabilizer` lemma in the pinned Mathlib or Tau Ceti. `IsMinimalNormal` agrees word for word with FiniteGroupInvariants §0.3 on `main` and at its open revision. Ownership against the open pull requests checked by search over all 330 heads.
- Cross-roadmap citations: FiniteTwoTransitiveGroups (`main`) cites §§1.3, 1.4, 2.1, 3.1–3.3, 5.1, 5.2 by section; all present with their subjects, and its use of §2.1 for faithful primitive actions is covered. FiniteGroupInvariants §§0.3, 0.7, 1.5 present on `main` and at its open revision.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line; the only roadmap supplier is FiniteGroupInvariants, on `main`; no file outside the folder changes. Gate re-run: every check passes. It does not flag the five undeclared code-font names of N01.
- Elaboration: `lake env lean` of `Suggested.lean` gives 29 `sorry` warnings and nothing else; no `set_option`, no sorry'd data. I ran `#check @` on the 14 new or restated declarations and compared each type with the README: no change needed. One-tactic probe on the 9 new or restated theorems: only `isPretransitive_range_constVAddHom` closes (C01).

Overlap check: read FiniteTwoTransitiveGroups, PolynomialGaloisGroups and OddOrderTheorem (on `main`), LocalFiniteGroupTheory and FiniteGroupInvariants (open), and CFSGBasicProperties (on `main`); shared: minimal normal subgroups, the socle and `IsAlmostSimple` (owner FiniteGroupInvariants §§0.3, 0.7, 1.5, cited here; OddOrderTheorem cites the same owner); finite socle alternatives (owner ArithmeticDynamicsPartII §7.5a, cited here); FiniteTwoTransitiveGroups consumes this roadmap's sections and owns none of its objects; PolynomialGaloisGroups and LocalFiniteGroupTheory share nothing; quasi-primitive socle theory is owned here only (CFSGBasicProperties uses quasiprimitive actions for Iwasawa structures only).

Source independence: 0 passages compared with 0 sources (changed passages only; none of the four cited texts is legally readable, and the change adds no locator); largest share Dixon–Mortimer, 9 of 17 in-text locators; contents not compared (no layer added, removed or reordered).

Research link: Burnside's theorem (Layer 5) is the first step of the classification of finite 2-transitive groups (Cameron 1981, Proposition 5.2, as the README cites it) and the frame of FiniteTwoTransitiveGroups; Layer 2 is the socle theorem of Dixon–Mortimer §4.3, extended to quasi-primitive groups. This rests on the README, not on a source read.

## Not verifiable

- Dixon–Mortimer, *Permutation Groups* (GTM 163): the sources service classes the publisher's DOI as paywalled; its locators in §§1.2–1.4, 2.2, 5.1 are unverified.
- Cameron, Bull. London Math. Soc. 13 (1981): the DOI landing page returned HTTP 403; Proposition 5.2 is unverified.
- Cameron, *Permutation Groups* (CUP 1999) and Burnside, *Theory of Groups of Finite Order* (1911): no copy on a host the sources service accepts; locators unverified.
- The mathematics of every changed statement was recomputed independently of the sources (table above).

Automatic checks set aside as false positives: three "dropped section binder" leads in the listing of elaborated signatures (the ring binder of the section, shadowed by the declaration's own division-ring binder, and the module `V` of the two recognition theorems, which is bound by the existential); six "name found nowhere" leads, which are declarations of this roadmap's own `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Not tested: Dixon–Mortimer (9 of 17 in-text locators) and the other three cited texts could not be read legally; no locator, wording or arrangement was compared with a source.
- Scope: README lines 851–857 still leave the finite socle alternatives to ArithmeticDynamicsPartII §7.5a, while Layer 2 now proves the statements on minimal normal subgroups for every faithful quasi-primitive action.
- Licence: the description says the changes were written from a Lean implementation of this roadmap by another model; where that implementation lives and under what licence is not stated. README lines 968–974 name MarotiOrdersOfPrimitiveGroups (GitHub); not compared.
