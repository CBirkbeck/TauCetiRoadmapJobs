# Review of PrimitiveGroupSocles (pull request #3366 at 6cd482e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `c2ee518`. The one blocking finding of the previous review is repaired: the isomorphism of §2.2 is again an existence theorem, `IsMinimalNormal.exists_mulEquiv_of_ne`, the file has no definition whose body is `sorry`, and the statement is true and pins the isomorphism uniquely. No finding and no small correction remain; there is one format note, not blocking. For the humans: none of the four cited texts could be read legally, so no locator or wording was compared with a source.

## N01 — The quasi-primitive form of §4.2 does not say which part rests on a citation

§1.4 (lines 302–304) now says that the cited sources state the point-stabilizer case, and §2.2 already says so for the primitive case. The first item of §4.2, stated for a faithful quasi-primitive action, has no such clause; one of the same kind ("the cited sources state the primitive case") would complete the set.

## Previous findings

- R01 — repaired: `theorem IsMinimalNormal.exists_mulEquiv_of_ne … (a : Ω) : ∃ e : K ≃* L, ∀ k : K, (e k : G) • a = (k : G)⁻¹ • a := sorry` (`Suggested.lean` lines 199–201); the module docstring no longer mentions a `sorry`'d target; README §2.2 line 404 cites the theorem.
- N01 — repaired: README §1.3 lines 224–226 name `complFixedPoint` and `nonidentity H`, matching `Suggested.lean` lines 110 and 117.
- N02 — partly repaired: §1.4 lines 302–304 add "The cited sources state the case in which the automorphisms are the conjugations by a point stabilizer"; §4.2 has no such clause (N01 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 2.2 `IsMinimalNormal.exists_mulEquiv_of_ne`, `∃ e : K ≃* L, ∀ k, e k • a = k⁻¹ • a` | product of two elements; `A₅ × A₅` on `A₅`, `a = 1`; uniqueness; variant without inverse | `e(k₁)e(k₂)a = e(k₁)k₂⁻¹a = k₂⁻¹k₁⁻¹a = (k₁k₂)⁻¹a`; `(g,1) ↦ (1,g)`: `1·h⁻¹ = g⁻¹`; `L` semiregular so `l` unique; without inverse an anti-homomorphism | holds; determines `e` | none |
| 2.2 same, elaborated type | `#check @`; one-tactic probe | binders `[FaithfulSMul G Ω] [IsQuasiPreprimitive G Ω] {K L} hK hL (K ≠ L) (a : Ω)` all present; `simp`, `infer_instance`, `aesop`, `⟨MulEquiv.refl _, fun _ => rfl⟩` all fail | agrees with README §2.2; not padding | none |
| 1.3 `complFixedPoint`, `nonidentity H` as named in the README | `g • y = x` with `g • x = x`; `H ≤ MulAut V₄` | cancel `g`: `y = x`, complement invariant; `smul_one` fixes `1`, three nonidentity elements | README names match the two real-bodied definitions | none |
| 1.4 added sentence on the sources' case | `H` = image of `stabilizer G a` in `MulAut N`; ℚ; `C₃` | the four statements take any `H ≤ MulAut N`; conjugation case is `H = (stabilizer G a).map MulAut.conjNormal`; ℚ excluded by `Finite N`, `C₃` by bound 4 | the generalisation claim is consistent with the statements | none |

The rows for untouched statements stand as in the previous review, of `c2ee518`.

- Source locators checked against text: 0 (no cited text legally readable); the change adds no locator. The seeded sample falls on no changed locator.
- Library declarations opened at the pins: none new; the changed statement uses only `Subgroup`, `MulEquiv`, `FaithfulSMul` and `MulAction.IsQuasiPreprimitive`, opened in the previous review.
- Duplication: `exists_mulEquiv_of_ne` is declared by no other roadmap on `main` or at an open head (search of all open heads and `main`: only this pull request).
- Cross-roadmap citations: none added or changed; no heading or layer changed since `c2ee518`; no id dropped.
- The pull request's title and description against this head: the sentence on the isomorphism `K ≃* L` with base point `a` and `l • a = k⁻¹ • a` is what the head states; nothing contradicted, nothing left out.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder changes.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 32 `sorry` warnings and nothing else; 32 lines `:= sorry`, all theorems; no `set_option`; no `sorry`'d `def`, `abbrev` or `instance`.

Overlap check: read FiniteTwoTransitiveGroups, PolynomialGaloisGroups and OddOrderTheorem (on `main`), LocalFiniteGroupTheory and FiniteGroupInvariants (open); shared: minimal normal subgroups, the socle and `IsAlmostSimple` (owner FiniteGroupInvariants §§0.3, 0.7, 1.5, cited here); finite socle alternatives (owner ArithmeticDynamicsPartII §7.5a, cited here); FiniteTwoTransitiveGroups consumes this roadmap's sections and owns none of its objects; the others share nothing. The change bears on none of these.

Source independence: 0 passages compared with 0 sources (changed passages only; none of the four cited texts is legally readable and the change adds no locator); largest share Dixon–Mortimer, about 12 of 20 in-text locators; contents not compared (no layer added, removed or reordered).

Research link: Burnside's theorem (Layer 5) is the first step of the classification of finite 2-transitive groups (Cameron 1981, Proposition 5.2, as the README cites it) and the frame of FiniteTwoTransitiveGroups; Layer 2 is the socle theorem of Dixon–Mortimer §4.3, extended to quasi-primitive groups. This rests on the README, not on a source read.

## Not verifiable

- Dixon–Mortimer, *Permutation Groups* (GTM 163): paywalled; its locators are unverified, and so are the README's sentences (§1.4, §2.2) on what case the sources state. The statements themselves were recomputed.
- Cameron, Bull. London Math. Soc. 13 (1981); Cameron, *Permutation Groups* (CUP 1999); Burnside, *Theory of Groups of Finite Order* (1911): no copy in a legal place that I could read; locators unverified.

Automatic checks set aside as false positives: three "dropped section binder" leads in the listing of elaborated signatures (the section's ring binder shadowed by a declaration's own division-ring binder, and the module `V` of the two recognition theorems, which the existential binds); seven "name found nowhere" leads, which are declarations of this roadmap's own `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Not tested: Dixon–Mortimer (the largest share of the in-text locators) and the other three cited texts could not be read legally; no locator, wording or arrangement was compared with a source.
- Scope: README lines 856–862 leave the socle of a finite primitive group to ArithmeticDynamicsPartII §7.5a, while Layer 2 proves the statements on minimal normal subgroups for every faithful quasi-primitive action.
- Licence: the description says the changes were written from a Lean implementation of this roadmap by another model; where it lives and its licence are not stated. README lines 973–979 name MarotiOrdersOfPrimitiveGroups (GitHub); not compared.
