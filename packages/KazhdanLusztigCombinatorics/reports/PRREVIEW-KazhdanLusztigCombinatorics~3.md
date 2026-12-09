# Review of KazhdanLusztigCombinatorics (pull request #4814 at e6a7b8d)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both about ownership and none about the mathematics. The roadmap plans the positive roots of a Coxeter system, which RootSystems on main already owns, and it owns the Kazhdan–Lusztig polynomials without saying how they relate to the ones SpringerResolutionAndCharacteristicCycles on main constructs for finite Weyl groups. Every formula in the text was recomputed by brute force in S₃ and S₄ and holds, the lattice-path identity of 3.2 included, and the three findings of the previous review are repaired. There are four small corrections and two format notes; the book that carries 18 of the 22 locators could not be read, which is left to the human reviewers.

## R01 (P2) — Section 2.3 plans the positive roots of a Coxeter system, which RootSystems on main already owns

Section 2.3 (lines 120–122) says "Construct positive roots, their reflection correspondence and the reflection-order interface here", and the ownership paragraph (line 192) lists "positive-root reflection orders" among what the roadmap owns. Two roadmaps would then each build the same object, and an implementer of 2.3 would write a second definition of positivity and a second proof of the sign theorem.

RootSystems (`TauCetiRoadmap/RepresentationTheory/RootSystems/README.md`), Layer 1, §1.1 defines positivity on `I →₀ ℝ` and the standard roots as the orbit `{ρ(w)αᵢ}` of the native geometric representation, for an arbitrary Coxeter system and index set; §1.2 proves that every standard root is positive or negative and that `ρ(w)αᵢ` is positive exactly when i is not a right descent of w. That is the carrier and the dichotomy 2.3 needs. Neither is in the pinned Tau Ceti yet (no such declaration under `TauCeti/GroupTheory/Coxeter/`), so it is a supplier citation, not a library one.

The smallest change: in 2.3 and in the ownership paragraph, take positive roots and the sign criterion from RootSystems §1.1–§1.2 by name, add RootSystems §1.1–§1.2 to the `*Needs:*` line of 2.3, and keep as this roadmap's own only what RootSystems does not state: the bijection between positive roots and reflections (`β = ρ(w)αᵢ ↦ w sᵢ w⁻¹`), reflection orders, and the labelled directed paths. The pull request's description ("own positive roots") then changes with it.

## R02 (P2) — The Kazhdan–Lusztig polynomials have a second owner on main, and nothing relates the two

The ownership paragraph (line 192) says "This roadmap owns R/P families". SpringerResolutionAndCharacteristicCycles, on main and earlier in the merge order, §11.3, constructs the equal-parameter Hecke algebra of a finite Weyl Coxeter system over `ℤ[v,v⁻¹]`, its bar involution, the normalized Kazhdan–Lusztig basis "and the corresponding polynomials `P_(x,y)(q)`", and its proof route uses the inversion formula for these polynomials. On a finite Weyl group the library would then hold two definitions of `P_(x,y)`, one from the bar-invariant basis and one from the reciprocal relation of 1.3, with no theorem saying they agree; a consumer of §11.3 could use none of Layers 2 and 3 here.

The smallest change, with the roadmap on main keeping what it states: name SpringerResolutionAndCharacteristicCycles §11.3 in the ownership paragraph as the owner of the Hecke algebra and its Kazhdan–Lusztig basis for finite Weyl groups, and add to 1.3 the comparison as a target: for a finite Weyl group, the family characterized in 1.3 is the family of §11.3, that is, `C'_y = v^(−ℓ(y)) Σ_(x≤y) P_(x,y)(v²) T_x` with `(T_s − v)(T_s + v⁻¹) = 0` after rescaling the standard basis, and `R_(x,y)` are the coefficients of the bar involution on `T_y`. Its `*Needs:*` line then lists that section. If the comparison is thought to belong on the other side, say so in the ownership paragraph and state exactly what §11.3 would consume from 1.2–1.3.

## C01 — The right-descent recurrence of 1.3 is named by a theorem number and never stated

Line 68 reads "Derive the right-descent recurrence of Theorem 5.1.7", followed by a remark on its μ-coefficient; a reader without the book cannot tell what is to be proved. The statement that the remark fits, and that I checked on every pair and every descent in S₃ and S₄, is: for a right descent s of v, with c = 1 if s is a right descent of u and c = 0 otherwise,

`P_(u,v) = q^(1−c) P_(us,vs) + q^c P_(u,vs) − Σ_z μ(z,vs) q^((ℓ(v)−ℓ(z))/2) P_(u,z)`,

the sum over `u ≤ z ≤ vs` with s a right descent of z, where `μ(z,w)` is the coefficient of `q^((ℓ(w)−ℓ(z)−1)/2)` in `P_(z,w)` and is 0 when `ℓ(w)−ℓ(z)` is even. Writing it out in 1.3 would fix the target.

## C02 — The sum in 2.2 is over distinguished masks, which the displayed sentence does not say

Lines 97–98 read "For masks whose product is u, prove `R̃_(u,v)=Σ_mask q^(r-number_of_selected_positions)`", without saying that the sum runs over the distinguished masks only or that v is the product of the word. Over all masks the identity is false: for the word s₁s₂s₁ and u = s₁ the masks (select, omit, omit) and (omit, omit, select) both have product s₁ and give `2q²`, while `R̃_(s₁,w₀) = q²`; only the second is distinguished. The Lean statement `deodhar` has it right. Say "summed over the distinguished masks with product u, where v is the product of the word".

## C03 — The Eulerian identity of 1.1 is "derived" from a statement equivalent to it

Line 32 derives `Σ_(u≤a≤v)(−1)^ℓ(a)=0` from the Möbius value `μ(u,v)=(−1)^d(u,v)`, which is cited and is not a target. The two are the same statement (the identity for all intervals says exactly that `(−1)^d` satisfies the recursion defining μ), so the sentence gives no route, and 1.3 depends on it for `P_(u,v)(0)=1`. Either make the Möbius value the target of 1.1 with a route, or give one for the identity inside the roadmap: for a right descent s of v the lifting property pairs the elements of `[u,v]` (directly when s is a right descent of u, by induction on `ℓ(v)` otherwise); or prove `Σ_(u≤a≤v)(−1)^d(u,a) R_(u,a) R_(a,v) = δ_(u,v)` in 1.2 and put q = 0. The identity itself holds on all intervals of S₃ and S₄.

## C04 — The braid relation of the right Hecke operators that 1.2 consumes is not a declaration at the pin

The `*Needs:*` line of 1.2 (lines 53–54) consumes "`CoxeterSystem.heckeLeftMul` and `heckeRightMul` with their quadratic and braid relations". In `TauCeti/GroupTheory/Coxeter/Hecke/Operator.lean` the quadratic relations are there for both (`heckeLeftMul_mul_self`, `heckeRightMul_mul_self`), but the braid relation is stated for the left operators only (`prod_map_heckeLeftMul_braidWord`); for the right ones the file has `commute_heckeLeftMul_heckeRightMul` and `ext_of_commute_heckeRightMul`. Name the declarations actually used, and if the right braid relation is needed, state it in 1.2 as something to prove.

## N01 — Text about the Lean file and about how the roadmap was written stands in the README

Lines 201–206 ("The signatures use actual Coxeter systems … Those carriers are not constructed in this file. All `sorry` goals are unproved specifications") describe `Suggested.lean`, so "this file" points at the wrong file; the module docstring already says it. The credits line (lines 223–224, "the original sol 6.1-assisted roadmap campaign; AI-assisted follow-up") is process narrative; the credit to the author and the book can stay.

## N02 — Notation in 3.2

`ℓ(α)` in the two inversion formulas is the number of parts, written l two lines earlier; `α≼β` is used for "α refines β" before it is said; and ≺ then denotes the reflection order. One sentence fixing the three would do.

## Questions for the author

- Is Corollary 2.7.10 of Björner–Brenti the Möbius value for the whole group (and not the statement for parabolic quotients or the Eulerian corollary next to it)? I could not read the book.
- Are Proposition 5.1.3, Proposition 5.1.5, Propositions 5.3.1–5.3.2, Proposition 5.3.6 and equations (5.28)–(5.29) the printed numbers and kinds? Same obstacle.

## Verified sound

Earlier findings at this head: R01 (Ψ, Υ undefined) repaired, "`Υ_α(q)=(−1)^(n−l) Σ_(Γ∈E(T(α),n))(−q)^d⁺(Γ)`" with Checks; R02 (Deodhar absent from Lean) repaired, `RtConditions`, `exists_unique_Rt`, `maskProd`, `Distinguished`, `deodhar` added; R03 (certificates) repaired, 3.3 is "Small symmetric-group checks". C01–C06 repaired (chain polynomial defined; Eulerian identity stated; Tau Ceti names listed; alias removed; `Polynomial.reflect` used; ownership names Mathlib `IncidenceAlgebra`). N01 not repaired (credits line); N02, N04 partly; N03 repaired.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 interval finiteness, `interval_finite` | trivial group; S₃, S₄ | `{1}`; interval inside subwords of one reduced word | true; not closed by `simp`/`rfl` | none |
| 1.1 Eulerian identity | all u<v in S₃, S₄ | alternating sum 0 on every interval | true | C03 |
| 1.2 `RConditions`, `exists_unique_R` | all pairs, every descent of v, S₃ and S₄; u≰v | recursion independent of descent; both branches 0 off the order; `R_(e,s)=q−1`; `R_(e,w₀)=q³−2q²+2q−1` | true | none |
| 1.2 monic, degree d, constant `(−1)^d` | all comparable pairs S₃, S₄ | leading 1, degree `ℓ(v)−ℓ(u)`, constant `(−1)^d` | true | none |
| 1.3 `PConditions`, `exists_unique_P` | all pairs S₃, S₄; u=v | lower half of `Σ_(u<a≤v)R·P` gives P, upper half equals `reflect d P` every time; `reflect 0 1 = 1` | true | none |
| 1.3 `P_constant` | all comparable pairs | constant term 1; S₄: `P_(2134,4231)=P_(1324,3412)=1+q` | true | none |
| 1.3 right-descent recurrence | all pairs and descents S₃, S₄ | formula of C01 reproduces P each time | true as written in C01 | C01 |
| 2.1 `RtConditions`, `exists_unique_Rt`, `R(v²)=v^d R̃(v−v⁻¹)` | all pairs, every descent | consistent; `R = Σ c_k q^((d−k)/2)(q−1)^k`, k≡d mod 2; `R̃_(e,w₀)=q³+q` | true | none |
| 2.2 `maskProd`, `Distinguished`, `deodhar` | every v in S₃, S₄, one reduced word each, every u | distinguished sum = `R̃_(u,v)`; all-mask sum `2q²` vs `q²` at `(s₁,w₀)` | Lean true; README sentence loose | C02 |
| 2.3 increasing paths | all pairs S₃, S₄; lexicographic order and its reverse | `Σ q^length` over increasing paths = `R̃`; S₃ `e→w₀`: lengths 3 and 1 | true, both orders | R01 |
| 2.3 Dyer Cor. 3.4 direction | D93 line 554–559 | labels `x⁻¹y`, decreasing; reversal is a reflection order (Remark 2.4(i), line 348) | conversion correct | none |
| 3.1 chain identity | all u<v in S₃, S₄; `e<s₁s₂` | `Σ(−1)^k R_C = P − q^d P(1/q)`; `−(q−1)²−2(q−1)=1−q²` | true | none |
| 3.2 Ψ, Υ inversion and recursion | all compositions of n ≤ 6 | both inversion sums and `Ψ_α=(q−1)^α₁ L(Ψ_α')` hold; `Υ_(1)=1−q`, `Υ_(2)=q−q²`, `Υ_(1,1)=1−q`, `Υ_(1,2)=0` | true | N02 |
| 3.2 lattice-path identity | all u<v in S₃, S₄, both orders; composition reversed | 0 failures as stated; reversed composition fails on 8 pairs of S₄ | true; convention pinned | none |
| 3.3 values | S₃, S₄ | all P = 1 in S₃; R, R̃, S₄ values as above | true | none |
| Ownership of P | Springer §11.3 on main | constructs KL basis and `P_(x,y)` for finite Weyl groups | two owners | R02 |

- Source locators checked against the text: 4 of 22 (D93 Proposition 2.3 and Remark 2.4(i), Proposition 2.5, Corollary 3.4, printed pp. 100, 101, 108); 18 into Björner–Brenti not checked.
- Library declarations opened at the pin: `CoxeterSystem.BruhatLE`, `BruhatStep`, `bruhatPartialOrder` (`TauCeti/GroupTheory/Coxeter/Bruhat.lean`); `TauCeti.matsumoto`; `CoxeterSystem.strongExchange`, `exchangeCondition`, `deletionCondition`; `heckeLeftMul`, `heckeRightMul` and their relations; `geometricRepresentation`; Mathlib `Polynomial.reflect`, `IncidenceAlgebra`. No R-, R̃- or Kazhdan–Lusztig polynomial, interval finiteness or positive root is in the pinned Tau Ceti.
- Cross-roadmap citations resolved: none made by the README; two that should be (R01, R02).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: six `sorry` warnings, nothing else. One-tactic probe (`simp`, `rfl`, `infer_instance`): none of the six theorems closes. Elaborated types compared with the README: no binder lost; generality equal (any Coxeter system, `ℤ[q]`, `ℕ[q]` for R̃).
- Overlap check: read RootSystems, RootSystemsPartII, SpringerResolutionAndCharacteristicCycles, TriangulineVarietyAndItsLocalModel; positive roots of a Coxeter system: owner RootSystems §1.1–§1.2 (R01); Kazhdan–Lusztig polynomials of a finite Weyl group: SpringerResolutionAndCharacteristicCycles §11.3 and this roadmap, no single owner (R02). Open roadmap pull requests were searched for reflection orders, Bruhat intervals and distinguished subexpressions: none.
- Downstream use: existence and uniqueness of the Kazhdan–Lusztig family, 7 clauses: Coxeter system → Mathlib `CoxeterSystem`; Bruhat order → `CoxeterSystem.BruhatLE`; length → Mathlib; R family → 1.2 `RConditions`; reciprocal → `Polynomial.reflect`; interval sum → `intervalConvolution` with 1.1; degree bound → `PConditions`. In `Suggested.lean`, elaborates.
- Downstream use: lattice-path formula of 3.2, 7 clauses: P → 1.3; reflection order → 2.3; positive roots → RootSystems §1.1–§1.2 (R01); labelled Bruhat path → 2.3; composition of a path → 3.2; Υ → 3.2; integrality of the exponent → 3.2. Named in the module docstring as not statable (reflection orders and paths are targets of 2.3). Downstream use: distinguished-mask formula, 4 clauses: R̃ → 2.1 `RtConditions`; reduced word → Mathlib `IsReduced`; masks → `maskProd`, `Distinguished`; sum → `deodhar`.

Source independence: 3 passages compared with 1 source (D93 §2.1–2.5 and Corollary 3.4 against README 2.3), none shared; largest share Björner–Brenti 2005, 18 of 22 locators; its text and table of contents could not be read, so contents were not compared (by the README's own locators the three layers draw on §5.1, §§5.2–5.3 and §§5.4–5.5, not one to one).

Research link: Layer 2 is Deodhar 1985 and Dyer 1993 (Corollary 3.4, read); Layer 3 is the lattice-path formula of Brenti 1998, as the README's references give them. SpringerResolutionAndCharacteristicCycles §11.3 on main uses `P_(x,y)(1)` as Verma multiplicities (its README).

## Not verifiable

- Every locator into Björner–Brenti, *Combinatorics of Coxeter Groups* (18 locators, pp. 132–157 and Chapter 2): no legal copy was found.
- Wording and arrangement against that book, for the same reason.
- Ownership against open pull requests was checked only for the open roadmaps whose heads were available to this review.

## Source issues

- none

## For the human reviewers

- **Not tested.** Björner–Brenti (2005) carries 18 of 22 locators and could not be read legally: wording and arrangement were not compared with it. The dependencies R → P and R̃ → paths → lattice formula force the layer order.
- **Licence.** The pull request's description says the book's "relevant full statements/proofs" were read; which copy was used is not stated.
