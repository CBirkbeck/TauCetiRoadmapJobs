# Review of PrimitiveGroupSocles (pull request #3366 at c2ee518)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 430 changed lines since `b8a3244`. I recomputed every statement, Check and Lean declaration the change adds or restates, elaborated the file, and checked the earlier review's remarks: its three small corrections are repaired, and the four §1.4 statements about automorphism groups are now declared and are true as stated, including for infinite groups. One finding blocks: the commit that declares the remaining names turns the isomorphism of §2.2 into a definition whose body is `sorry`, so the theorem that follows it tests nothing. There are two format notes and no small correction. For the humans: none of the four cited texts could be read legally, so no locator or wording was compared with a source.

## R01 (P1) — `IsMinimalNormal.mulEquivOfNe` is a definition whose body is `sorry`

`Suggested.lean` lines 200–202 declare `noncomputable def IsMinimalNormal.mulEquivOfNe … : K ≃* L := sorry`, and the module docstring (lines 14–15) calls it "a target, stated with `sorry`". The acceptance file may not contain data defined by `sorry`: the term is then an unspecified element of `K ≃* L`, and `IsMinimalNormal.mulEquivOfNe_apply_smul` (lines 206–208), which mentions it, is a statement about that unspecified element and not about the isomorphism of README §2.2. An implementer cannot prove the theorem without first replacing the definition, so the pair is not a test of anything at the pins.

The previous head had the right shape, and it elaborated: `theorem IsMinimalNormal.exists_mulEquiv_of_ne … (a : Ω) : ∃ e : K ≃* L, ∀ k : K, (e k : G) • a = (k : G)⁻¹ • a := sorry`. The smallest repair is to restore that theorem in place of the definition and its companion, to take the sentence about a `sorry`'d target out of the module docstring, and in README §2.2 (lines 399–401) to cite `IsMinimalNormal.exists_mulEquiv_of_ne` and write the isomorphism as a proposed name in prose ("an isomorphism `K ≃* L`, which we call the base-point isomorphism at `a`"). The mathematics of the statement is sound: with `l_k • a = k⁻¹ • a` and `K`, `L` commuting elementwise, `l_{k₁} l_{k₂} • a = k₂⁻¹ k₁⁻¹ • a = (k₁ k₂)⁻¹ • a`, and `l_k` is unique because `L` is semiregular.

## N01 — Two definitions of `Suggested.lean` are not named in the README

`complFixedPoint` and `nonidentity` (`Suggested.lean` lines 111–119) are described in README §1.3 (lines 223–226) in prose only, so the reader of §1.4, whose four automorphism statements are typed with `nonidentity H`, cannot match the prose to the declarations. Naming the two in that paragraph would do.

## N02 — The statements the change adds or generalises carry no locator

The four automorphism statements of §1.4 (lines 303–310) and the quasi-primitive forms of §§2.1, 2.2 and 4.2 are the roadmap's own generalisations; §2.2 now says so for itself (lines 386–389). A clause of the same kind in §1.4 and §4.2 ("the cited sources state the case of a point stabilizer", "of a primitive group") would tell a reader which part rests on the citation.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 2.2 `IsMinimalNormal.mulEquivOfNe` (definition) | body of the declaration | body is `sorry`; elaborated type `… → Ω → ↥K ≃* ↥L` with no content | not a statement | R01 |
| 2.2 `mulEquivOfNe_apply_smul`, `l • a = k⁻¹ • a` | product of two elements; variant without inverse; `A₅ × A₅` on 60 | `l₁l₂a = k₂⁻¹k₁⁻¹a = (k₁k₂)⁻¹a`; without inverse an anti-homomorphism; `(g,1) ↦ (1,g)` at `a = 1` | mathematics holds; refers to a `sorry`'d term | R01 |
| 2.2 two distinct minimal normal subgroups, quasi-primitive | route recomputed; `K` commutative; third `M`; `S₃ × S₃` on 6 | `L ≤ C(K)` semiregular and `L` transitive, so `L = C(K)`; commutative `K ≤ C(K) = L` forces `K = L`; `M ≠ K` gives `M = C(K) = L`; `A₃ × 1` has 2 orbits | holds | none |
| 2.2 commutative minimal normal `K` | `S₄` with `V₄`; `C_p` regular | `V₄` regular, `C(V₄) = V₄`, unique; `C_p`: socle is the group | holds | none |
| 2.1 faithful quasi-primitive | `A₅` on cosets of `C₃`; `D₈` centre; `S₃` on 2 points | degree 20, simple so quasi-primitive, `C₃ < A₄` so imprimitive; centre orbits {0,2},{1,3}; `A₃` fixes both points | holds; both hypotheses needed | none |
| 1.4 `exists_prime_pow_eq_one_of_forall_exists_mulAut` | trivial `N`; `C₃`; `V₄`; additive ℚ | trivial: hypothesis vacuous, `p = 2` works; `C₃`: `p = 3`; ℚ: automorphisms transitive on nonzero, no prime exponent | holds; finiteness needed | none |
| 1.4 `sq_eq_one_of_two_pretransitive_mulAut` | `C₃`; `(ZMod 2)³` with `GL₃(2)`; infinite `N` | `C₃`: 2-transitive on 2 points, exponent 3, excluded by bound 4; if `n² ≠ 1` and `m ∉ {1,n,n⁻¹}`, no automorphism fixes `n` and sends `n⁻¹` to `m`, finite or not | holds; bound needed | none |
| 1.4 `natCard_eq_four_of_three_pretransitive_mulAut` | `V₄` with `S₃`; `(ZMod 2)³`; infinite `N` | `V₄`: 3-transitive on 3, card 4; exponent 2 by the 2-transitive case, then `(a,b,a+b) ↦ (a,b,c)` impossible for `c ∉ {0,a,b,a+b}`; infinite: hypothesis fails, so `Nat.card = 0` never asserted | holds | none |
| 1.4 `sq_eq_one_of_isPreprimitive_mulAut` | `C₃` with `C₂`; `C₅` with `C₄`; `(ZMod 2)²` with `C₃` | `C₃`: primitive on 2, exponent 3, excluded by bound; `C₅`: blocks `{x, x⁻¹}`, imprimitive; `C₃` on 3 points primitive, exponent 2 | holds; bound needed | none |
| 1.3 `complFixedPoint`, `nonidentity` | `g • y = x` with `g • x = x`; `H ≤ MulAut V₄` | cancel `g`: `y = x`, so complement is invariant; nonidentity set of `V₄` has 3 elements, `smul_one` fixes 1 | definitions with real bodies, correct | N01 |
| 1.3 `(k+1)`-primitive iff stabilizer `k`-primitive, `k ≥ 1` | `A₄` (k = 1); `AGL₁(5)`; `C₄` regular (k = 0) | `C₃` primitive on 3; `C₄` imprimitive on 4 and group not 2-primitive; `C₄`: 0-primitive but blocks of size 2 | holds for `k ≥ 1`; library lemma carries `1 ≤ n` | none |
| 1.3 complement for every regular `N` | `S₄` with non-normal `⟨(0123)⟩`; `S₄`, `V₄`, `g = (01)` | 4 · 6 = 24; `n = (01)(23)`, `n⁻¹g = (23)` fixes 0 | holds | none |
| 1.1 converse without nonemptiness; 1.2 finite stabilizer | `Ω` empty; `D₈` on square; `x ↦ 2ᵏx + b` over `ℤ[1/2]` on cosets of ℤ | empty: 0 = 0, regular vacuously; `D₈`: fixed points {0,2} = orbit of `C`; infinite: `H_a = ℤ ⊊ ½ℤ = H_b`, `b` fixed, not in the orbit | holds; finiteness of stabilizer needed | none |
| 3.1 `regular_range_constVAddHom` | `P = V`; zero ring; one-tactic probe | `y -ᵥ x` translates `x` to `y`; `v +ᵥ x = x` gives `v = 0`; zero ring: one point; `rfl`, `simp`, `infer_instance` do not close | holds | none |
| 3.1 order formula; comparison over `CommRing` | ℚ; `(ZMod 2)²`; `V = 0`; ℤ | 0 = 0; 24 = 4 · 6; 1 = 1 · 1; `ℤ ⋊ {±1}` on both sides | holds | none |
| 3.2 Checks and irreducibility | `ZMod 9` with ±1; `ZMod 3`; `V = 0`; `A₄` on `(ZMod 2)²` | {0,3,6} invariant, order 18 imprimitive; `S₃` 2-transitive; one subrepresentation; `C₃` has no invariant line | holds | none |
| 3.3 recognition for every `p` | `p = 0, 1, 4`; `D₈` with `C₄` | 0: `ZMod 0 = ℤ`, `n⁰ = 1`; 1: `N` trivial, one point; affine group of `ZMod 4` has order 4 · 2 = 8 = `\|D₈\|` | holds | none |
| 4.2 dichotomy; `T ⊔ stabilizer G a = ⊤`; normalizer order | `A₅ × A₅`, `T = A₅ × 1`; `S₃` with `⟨(12)⟩`; `PSL₃(2)` on 7 | `C(T) = 1 × A₅` minimal, both regular; intransitive `T`: join is `T`-sized, not `S₃`; 168 ∣ 336; infinite `MulAut T`: all divide 0 | holds | none |
| 5.1 equal suborbits; 5.2 `MulAut.conjNormal` | `S₄` with `V₄`; `D₈` centre; `S₅` | orbit size 4 ∣ 4; 2 ∣ 4; kernel `C(A₅) = 1`, `A₅` onto inner automorphisms | holds | none |
| Headline: Burnside's theorem (unchanged) | 2 points; `S₄`; `PΓL₂(8)` on 28 | `C₂`, `V₄` regular elementary abelian; `PSL₂(8)` suborbits 1, 9, 9, 9, primitive, not regular | holds | none |
| Headline: affine alternative (unchanged) | `AGL₁(5)`; one point | 20 = 5 · 4; one point: `G` trivial, `A ≠ ⊥` fails | holds | none |

- Earlier remarks: C01 repaired (the two translation statements are one, `regular_range_constVAddHom`, `Suggested.lean` lines 227–229, which no single tactic closes); C02 repaired (the description now reads "between two distinct minimal normal subgroups" and lists the §1.1 and §1.2 changes); C03 repaired (docstring line 174–175, "for primitive groups"); N01 repaired for the four §1.4 names, and by a `sorry`'d definition for the fifth (R01); N02 partly (§2.2 lines 386–389; N02 here).
- Record: README at `b8a3244` against the head, layer by layer: 5 layers, ids and subjects kept, no heading or item removed; no Lean declaration of `main` removed.
- Source locators checked against text: 0 (no cited text legally readable); the change adds no locator.
- Library declarations opened at the pins: Mathlib `GroupAction/MultiplePrimitivity.lean` 115, 136, 159 (`1 ≤ n`); `GroupAction/Primitive.lean` 110, 288; `GroupAction/Blocks.lean` 448, 573, 668; `Algebra/Group/Action/End.lean` 121; `GroupTheory/Complement.lean` 710; `SemidirectProduct.lean` 238; `Subgroup/Centralizer.lean` 186; `Algebra/Module/ZMod.lean` 102; `RepresentationTheory/Irreducible.lean` 29, `Basic.lean` 425, `Subrepresentation.lean` 30; `AffineSpace/AffineEquiv.lean` 482. Tau Ceti `GroupAction/Transitive.lean` 117, `GroupAction/Free.lean` 92, `Perm/Centralizer.lean` 67, 82, `GroupAction/Primitive.lean` 59, 71, `Algebra/Module/ZMod/MulAut.lean` 37, `SpecificGroups/Affine/Basic.lean` 50, 166, `FrobeniusGroup/Basic.lean` 238, 248, 289.
- Duplication by object: no subaction on the complement of a fixed point, no quasi-primitive socle statement and no action of `P ≃ᵃ[K] P` on `P` in the pinned Mathlib or Tau Ceti; no other roadmap, on `main` or open, declares `mulEquivOfNe`, `exists_mulEquiv_of_ne` or `complFixedPoint`.
- Cross-roadmap citations: FiniteTwoTransitiveGroups (`main`) cites §§1.3, 1.4, 2.1, 3.1, 3.2, 3.3, 5.1, 5.2; all present with their subjects. FiniteGroupInvariants §§0.3, 0.7, 1.5 present on `main`.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line; the only roadmap supplier is FiniteGroupInvariants, on `main`; no file outside the folder changes.
- Elaboration: `lake env lean` of `Suggested.lean` gives 33 `sorry` warnings and nothing else; no `set_option`; one `sorry`'d definition (R01). `#check @` on the 9 declarations of the latest commit compared with the README: generality agrees (`ENat.card` bound 4, `Finite N` only in the first). One-tactic probe (`rfl`, `infer_instance`, `simp`) on the 6 new theorems: none closes.

Overlap check: read FiniteTwoTransitiveGroups, PolynomialGaloisGroups and OddOrderTheorem (on `main`), LocalFiniteGroupTheory and FiniteGroupInvariants (open); shared: minimal normal subgroups, the socle and `IsAlmostSimple` (owner FiniteGroupInvariants §§0.3, 0.7, 1.5, cited here); finite socle alternatives (owner ArithmeticDynamicsPartII §7.5a, cited here); FiniteTwoTransitiveGroups consumes this roadmap's sections and owns none of its objects; the others share nothing.

Source independence: 0 passages compared with 0 sources (changed passages only; none of the four cited texts is legally readable and the change adds no locator); largest share Dixon–Mortimer, about 12 of 20 in-text locators; contents not compared (no layer added, removed or reordered).

Research link: Burnside's theorem (Layer 5) is the first step of the classification of finite 2-transitive groups (Cameron 1981, Proposition 5.2, as the README cites it) and the frame of FiniteTwoTransitiveGroups; Layer 2 is the socle theorem of Dixon–Mortimer §4.3, extended to quasi-primitive groups. This rests on the README, not on a source read.

## Not verifiable

- Dixon–Mortimer, *Permutation Groups* (GTM 163): the publisher's DOI resolves only to a paywalled page; its locators in §§1.2–1.4, 2.2, 5.1 are unverified, and so is the README's sentence (§2.2) that the source's argument uses primitivity only for the transitivity of normal subgroups. The route written in §2.2 does prove the quasi-primitive form (table above).
- Cameron, Bull. London Math. Soc. 13 (1981): the DOI landing page returned HTTP 403; Proposition 5.2 is unverified.
- Cameron, *Permutation Groups* (CUP 1999) and Burnside, *Theory of Groups of Finite Order* (1911): no copy in a legal place that I could read; locators unverified.

Automatic checks set aside as false positives: three "dropped section binder" leads in the listing of elaborated signatures (the section's ring binder shadowed by a declaration's own division-ring binder, and the module `V` of the two recognition theorems, which the existential binds); seven "name found nowhere" leads, which are declarations of this roadmap's own `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Not tested: Dixon–Mortimer (the largest share of the in-text locators) and the other three cited texts could not be read legally; no locator, wording or arrangement was compared with a source.
- Scope: README lines 853–859 leave the socle of a finite primitive group to ArithmeticDynamicsPartII §7.5a, while Layer 2 proves the statements on minimal normal subgroups for every faithful quasi-primitive action.
- Licence: the description says the changes were written from a Lean implementation of this roadmap by another model; where it lives and its licence are not stated. README lines 970–976 name MarotiOrdersOfPrimitiveGroups (GitHub); not compared.
