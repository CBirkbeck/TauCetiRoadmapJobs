# Review of FiniteTwoTransitiveGroups (pull request #3297 at ab9236d)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 94 lines changed since `7a753e8`, and no finding remains. The one finding of the previous review, the order of the image of `SU₃(q)` in §3.3, is repaired; the new route in §4.6 showing that the group of order 1512 is all of `MulAut T` is correct, the new statement for it in `Suggested.lean` elaborates and agrees with an enumeration, and the four new source locators are right. There is one small correction (sections still without a locator) and no format note; the questions for the human reviewers are those of the previous review.

## C01 — Ten sections of targets still carry no source locator

This head adds locators in §§1.1, 1.2, 2.2 and 4.3, and I checked each against the text (below). There is still none in §§1.3, 2.5, 4.1, 4.2, 4.4, 4.5, 4.6, 5.2, 5.4 and 5.5, so a reader cannot check against a text the classical statements there: the obstructions from a normal subgroup, the transitivity of the Mathieu groups, `PSL₂(11)` on 11 points, `PΓL₂(8)` on 28 points, the list of 4-transitive groups.

One locator per section is enough; the References already list Dixon–Mortimer §§7.6–7.7 and Cameron's *Permutation Groups*. I did not open those books, so I do not propose page numbers.

## Questions for the author

- Does Liebeck–Praeger–Saxl, Lemma 3.1, say that every transitive subgroup of the normalizer of the extraspecial group `R` in class B2 contains `R`? A transitive subgroup meeting `R` only in its centre must have order 240 and contain `SL₂(5)`, so it lies in class C3 and `AffineStatement` is unaffected either way. I could not read the memoir. (Carried from the previous review; the change does not bear on it.)

## Previous findings

- R01 — repaired: §3.3 (lines 654–657) now reads "That order divides the order `q³ (q² − 1)(q³ + 1)` of the group, so `q³ − 1` would divide `q² − 1`, which is smaller and positive." True for every `q ≥ 2`.
- C01 — partly repaired: locators added in §§1.1 (Tits, §2, p. 68), 1.2 (Cameron, Corollary 2.5), 2.2 (Cameron, Theorem 1.5) and 4.3 (Cameron, proof of Theorem 2.11(d)); ten sections remain without one. Carried as C01 above.
- C02 — repaired: the Needs line of §2.2 (line 316) cites `isCyclic_of_injective_ringHom`, which is at `Mathlib/RingTheory/IntegralDomain.lean` line 131, with the instance at line 142.
- C03 — repaired: `isMultiplyPretransitive_two_mulAut_psl_two_eight` is stated; §4.6 has the item "`G` is all of `MulAut T`" with a route; the module docstring no longer lists the row as not statable.
- N01 — repaired: §1.3 (lines 206, 223) writes `fixingSubgroup`, Mathlib's name (`Mathlib/GroupTheory/GroupAction/FixingSubgroup.lean` line 113).
- N02 — repaired: `normalizer_range_toModuleAut` has no `[Finite K]`, and §2.2 (line 306) says it "holds for every field".

## Verified sound

| Statement | Instances tried | README / Lean side | Computed side | Result |
| --- | --- | --- | --- | --- |
| 3.3 not 3-transitive, repaired route | q = 2, 3, 4, 5 | `q³ − 1` would divide `q² − 1` | pairs (7, 3), (26, 8), (63, 15), (124, 24): no division; `q³ − 1 > q² − 1 > 0` for q ≥ 2; image order divides group order | holds |
| 4.6 `G = MulAut T`, new route | PSL₂(8) enumerated; each step of the route | 9 Sylow 2-subgroups; kernel trivial; at most 3 restrictions; bound 9·8·7·3 = 1512 | 504 elements, 9 Sylow 2-subgroups of order 8; kernel centralizes inner automorphisms, centre trivial; elements `x ↦ aσ(x)` of ΓL₁(8) fixing `u ≠ 0`: 3; 504·3 = 1512 | holds |
| `isMultiplyPretransitive_two_mulAut_psl_two_eight` | PSL₂(8) with Frobenius, on Sylow 3-subgroups | 1512, 28, 2-transitive, not 3-transitive | group 1512, closed; 28 subgroups of order 9; orbit of an ordered pair 756 = 28·27; two-point stabilizer 2 < 26; `T`-stabilizer 18 with orbits 9, 9, 9 | holds |
| `normalizer_range_toModuleAut` without `[Finite K]` | 𝔽₂, 𝔽₃, 𝔽₄, ℚ; general argument | normalizer of multiplications = `semilinearGroup K K` for every field | 𝔽₂: 1 = 1; 𝔽₃: 2 = 2; 𝔽₄: normalizer of C₃ in GL₂(2) is 6 = 3·2; ℚ: both ℚˣ; `g(cx) = τ(c)g(x)`, τ additive, also at `c + d = 0` | holds |
| 2.2 order of `ΓL₁(K)`, new sentence | q = 4, 8, 9, 25 | `(q − 1) e`, product of cyclic orders | 6, 21, 16, 48 | holds |
| 1.2 Check, `PGL₂(K)` sharply 3-transitive | q = 2, 5, 8 | order `(q + 1) q (q − 1)` | 6, 120, 504 | holds |

The rows of the previous review for the untouched statements stand as in that review, of `7a753e8`.

- Source locators checked against the text: 4, all correct. Tits1960 lines 117–129 (§2, after Théorème 3, printed p. 68: the first page of the file is a cover sheet); CameronClassicalGroups lines 141–148 (Theorem 1.5(b), (c), p. 5), 573–578 (Corollary 2.5, pp. 16–17), 889–941 (§2.5, proof of Theorem 2.11(d), pp. 24–25, with the transitivity of `A₇` on the 15 points at lines 906–907).
- Library declarations opened at the pin: `isCyclic_of_injective_ringHom` and the instance `IsCyclic Rˣ` (`Mathlib/RingTheory/IntegralDomain.lean` 131, 142), `fixingSubgroup` (`Mathlib/GroupTheory/GroupAction/FixingSubgroup.lean` 113), `Sylow.pointwiseMulAction` (`Mathlib/GroupTheory/Sylow.lean` 281), `MulAut.applyMulDistribMulAction` (`Mathlib/Algebra/Group/Action/End.lean` 121).
- Cross-roadmap citations: the diff adds none and changes none; the citation of §2.2 added to the Needs line of §4.6 is internal and resolves.
- Dependency check: `depcheck: 43 roadmaps, 365 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier. No change outside the folder; the roadmap is not on main and main has no second copy.
- Elaboration: `lake env lean` on `Suggested.lean` gives 34 `sorry` warnings and nothing else. The elaborated types of the two changed statements were compared with §§2.2 and 4.6: they agree, and no binder is lost.
- One-tactic probe on the two changed statements (`simp`, `rfl`, `infer_instance`, `decide`): none closes either.
- Pull request text: the title and description are not contradicted by this head; the list of stated actions is introduced by "among them" and the new row for the group of order 1512 is an addition to it.
- Computations: plain Python, by enumeration of `SL₂(8)` with the Frobenius map.

Overlap check: read PrimitiveGroupSocles, LocalFiniteGroupTheory, CFSGBasicProperties, CFSGStatement, SporadicOrders; shared objects and owners are as in the previous review (Burnside's theorem, affine groups and regular normal subgroups: PrimitiveGroupSocles, cited; sporadic permutation models: SporadicOrders, cited; the index and its groups: CFSGStatement, cited; root groups, Bruhat cells and simplicity of the Ree groups of the index: CFSGBasicProperties §5.1, cited). The change adds no object: the automorphism group of `PSL₂(8)` on its Sylow 3-subgroups is stated in no other roadmap, open or on main.

Source independence: changed passages only; 4 passages compared with 2 sources (CameronClassicalGroups ×3, Tits1960 ×1), none shared beyond standard names; largest share CameronClassicalGroups, 8 of 21 in-text locators; the diff adds, removes and reorders no layer, so the contents were not compared again (independent in the previous review). DixonMortimer1996, Cameron 1981, Cameron's *Permutation Groups*, Liebeck 1987 and Liebeck–Praeger–Saxl 2010 could not be read.

Research link: Layer 5 states the classification of the finite 2-transitive groups (Cameron 1981, §5; Curtis–Kantor–Seitz 1976; Hering 1974 and 1985; Liebeck 1987, Appendix 1), which Liebeck uses for the affine rank-3 groups and which GraphSymmetryAndCayleyGraphs on main names as the input to Weiss's theorem. Rests on the README's References and that roadmap's text.

## Not verifiable

- DixonMortimer1996, Cameron 1981, Cameron's *Permutation Groups*, Liebeck 1987, Liebeck–Praeger–Saxl 2010, Huppert–Blackburn, Hering 1974 and 1985, Curtis–Kantor–Seitz 1976, Kantor 1985: no legal copy read, as in the previous review. The change cites none of them anew.

Automatic checks set aside as false positives: none failed. One lead for the operator: the citation resolver lists `AlmostSimpleRow.isSimpleGroup_socle` as found nowhere, though `Suggested.lean` declares it.

## Source issues

- none

## For the human reviewers

- Not tested: the §5.1 table is attributed to Cameron 1981, §5, and *Permutation Groups*, Table 7.4; the §5.3 classes to Liebeck 1987, Appendix 1, Tables 10–11. None could be read, so reuse of those tables was not checked.
- Not tested: DixonMortimer1996 (3 in-text locators) could not be read; wording and arrangement were not compared with it.
- Licence: README §3.5 and the Ree definitions of `Suggested.lean` reproduce the matrix entries of KemperLuebeckMagaard2001 lines 211–227 and 267–288. They are defining formulas, cited; the same entries are in GAP's GPL-licensed `grp/ree.gi`.
- Licence: README "Existing formalizations" names finite-simple-groups-lean and AxiomMath/CFSG. `Suggested.lean` was not compared with either.
- Scope: completeness of the classification enters only as hypotheses (`AffineStatement`, `AlmostSimpleDegreeStatement`); deriving them from `TauCeti.ClassificationStatement` is excluded (README Scope). The author asks whether to plan it.
- Scope: the source with the most in-text locators, CameronClassicalGroups, is a set of lecture notes on its author's page; the classification itself rests on the refereed sources listed in References.
