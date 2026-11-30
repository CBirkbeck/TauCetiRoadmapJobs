# Review of FiniteTwoTransitiveGroups (pull request #3297 at 7a753e8)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the route added to §3.3 gives the order of the image of `SU₃(q)` on the isotropic points as `q³(q² − 1)(q³ + 1)`, which is false when 3 divides `q + 1` (for `q = 5` the image has order 126000, not 378000). Both findings of the previous review are repaired, and every identity, order, orbit size and explicit isomorphism I recomputed in §§2.4, 3.3, 3.5, 3.6, 4.1–4.3, 4.6 and Layer 5 is correct. There are three small corrections and two format notes, none blocking; the human reviewers have the same scope and source-access questions as before.

## R01 (P2) — The image of `SU₃(q)` on the isotropic points does not have order `q³(q² − 1)(q³ + 1)` when 3 divides `q + 1`

An implementer who follows the route takes this as the order of a permutation group and gets a wrong number for every `q ≡ 2` modulo 3. The sentence is in the item of §3.3 on Tau Ceti's group (line 650): "3-transitivity would need `(q³ + 1) q³ (q³ − 1)` to divide the order `q³ (q² − 1)(q³ + 1)` of the image of the group in the permutations of the orbit."

The group acting is the special unitary group, whose scalar matrices fix every point. The same section states that this centre has order `gcd(3, q + 1)` (line 654), so the image is `PSU₃(q)`, of order `q³(q² − 1)(q³ + 1)/gcd(3, q + 1)`. At `q = 5`, a valid index: `|SU₃(5)| = 125 · 24 · 126 = 378000`, the centre has order 3, and the image has order 126000. The conclusion is unaffected: `126 · 125 · 124 = 1953000` divides neither number.

The smallest change: "to divide the order of the image of the group in the permutations of the orbit, which divides `q³ (q² − 1)(q³ + 1)`; this fails because `q³ − 1 > q² − 1`".

## C01 — Seven sections of targets still carry no source locator

The previous review asked for one locator per section. This head adds them in §§2.1, 2.3, 3.2, 3.4, 3.6 and 5.3 (I checked each Cameron locator against the text, below). There is still none in §§1.1–1.3, 2.2, 2.5, 4.1–4.6, 5.2, 5.4 and 5.5, so a reader cannot check against a text the classical statements there: the double coset criterion, sharply `k`-transitive groups and the divisibility by `n.descFactorial k`, the normalizer of a Singer cycle, the transitivity of the Mathieu groups, `A₇` on 15 points, `PΓL₂(8)` on 28 points.

One locator per section is enough. PrimitiveGroupSocles already cites Dixon–Mortimer and Cameron's *Permutation Groups* for the neighbouring facts, and the References already list Dixon–Mortimer §§7.6–7.7 and Huppert–Blackburn XII. I did not open those books, so I do not propose page numbers.

## C02 — `isCyclic_of_subgroup_isDomain` is not a declaration of the pinned Mathlib

The Needs line of §2.2 (line 312) cites Mathlib `isCyclic_of_subgroup_isDomain`. At the pin `#check @isCyclic_of_subgroup_isDomain` fails with "Unknown identifier"; the name survives only in the module docstring of `Mathlib/RingTheory/IntegralDomain.lean` (line 22). The fact wanted, that the unit group of a finite field is cyclic, is the instance `[Finite Rˣ] : IsCyclic Rˣ` at line 142 of that file, with `isCyclic_of_injective_ringHom` (line 131) behind it. Cite one of those.

## C03 — The group of order 1512 on 28 points can be stated at the pins

The docstring of `Suggested.lean` (lines 32–34) says the action of §4.6 is not statable because it "needs the automorphism of `Matrix.ProjectiveSpecialLinearGroup` induced by a field automorphism". That holds for the group `G` as §4.6 defines it, but `G` is all of `MulAut T`: both have order 1512. The following elaborates against the pinned Mathlib with no new definition (Mathlib's action of `MulAut T` on `Sylow 3 T`), and I computed each clause: 1512 automorphisms, 28 Sylow 3-subgroups, one orbit on ordered pairs, two-point stabilizer of order 2.

```lean
theorem isMultiplyPretransitive_two_mulAut_psl_two_eight :
    let T := Matrix.ProjectiveSpecialLinearGroup (Fin 2) (GaloisField 2 3)
    Nat.card (MulAut T) = 1512 ∧ Nat.card (Sylow 3 T) = 28 ∧
      IsMultiplyPretransitive (MulAut T) (Sylow 3 T) 2 ∧
      ¬ IsMultiplyPretransitive (MulAut T) (Sylow 3 T) 3 := sorry
```

Either state the row this way, adding to §4.6 that `G` is the whole automorphism group, or keep the docstring and say that the obstacle is the definition of `G` by generators. The file already tests the same permutation group in another model: `isMultiplyPretransitive_two_reeGroup` and `natCard_reeGroup` at `m = 0` give a 2-transitive group of order 1512 on 28 points.

## N01 — `MulAction.fixingSubgroup` should be `fixingSubgroup`

§1.3 (lines 204–205 and the Needs line, 221) writes `MulAction.fixingSubgroup`. Mathlib's declaration is `fixingSubgroup`, in the root namespace; `#check @MulAction.fixingSubgroup` fails at the pin. `Suggested.lean` uses the right name.

## N02 — `normalizer_range_toModuleAut` does not need `[Finite K]`

The argument of §2.2 uses no finiteness: an additive bijection `g` that normalizes the multiplications satisfies `g (c x) = τ(c) g x`, and additivity of `g` makes `τ` a ring automorphism. The README already remarks that `mem_semilinearGroup_self_iff` holds for every field; the same remark and the dropped instance would apply here, if the author wants the general form.

## Questions for the author

- Does Liebeck–Praeger–Saxl, Lemma 3.1, say that every transitive subgroup of the normalizer of the extraspecial group `R` in class B2 contains `R`? A subgroup of the normalizer that meets `R` only in its centre and is transitive must have order 240 and contain `SL₂(5)`, so it lies in class C3 and `AffineStatement` is unaffected either way. I could not read the memoir.

## Earlier findings

- R01 (the Ree groups planned twice, no owner of the identification): repaired. §3.5 now has the item "The Ree group of the index" with `nonempty_mulEquiv_reeGroup`, "Simplicity" reads "through the previous item, by the simplicity of the group of the index `reeG2 m` (CFSGBasicProperties §5.1)", the `ree` row has the index group as socle, and Scope lists the identification as owned here. CFSGBasicProperties §2.6 leaves such comparisons to the consuming roadmap.
- R02 (Ree action missing from `Suggested.lean`): repaired. `isMultiplyPretransitive_two_reeGroup` (line 294) is stated, with the unitary, symplectic, `A₇` and `PSL₂(11)` rows; the docstring names the remaining rows and what each lacks (see C03 for one of them).
- C01 (locators): partly repaired; carried as C01 above.
- C02 (`range_linearToInt_le_semilinearGroup`): repaired, the theorem is gone.
- C03 (§1.1 listed a Tau Ceti theorem as a target): repaired, line 140 now reads "Route: … by Tau Ceti's …".
- C04 (description listed three of seven suppliers): repaired, the description names all seven.
- N01, N02: repaired (prose names for undeclared propositions; `[Finite K]` dropped from the PSL statement).

## Verified sound

| Statement | Instances tried | README side | Computed side | Result |
| --- | --- | --- | --- | --- |
| 1.2 sharp transitivity, Lean iff | `k = 0`; `k > n`; A₅, S₄; pinned M11, M12 | `k ≤ n` needed; bound `k + 2 ≤ n` needed | `k = 0`: free iff trivial; S₄: 24 = 4·3·2 = 4!; M11 order 7920 = 4-tuple orbit; M12 6-tuple orbit 95040 | holds |
| 1.3 three obstructions | outside of `s` empty, one, two points; M22, M11, PSL₂(q) | Q elementary abelian; M11 three-point stabilizer Q₈ regular on 8 | degenerate cases give Q trivial or order 2; M11 stabilizer order 8, orders 1,2,4⁶, one orbit of 8; 443520/9240 = 48 | holds |
| 2.1 ΓL(V), normalizer of SL(V) | 𝔽₂², 𝔽₃², 𝔽₄ and 𝔽₉ as lines, V = 0 | orders 6 and 16; normalizer is ΓL for dim ≥ 2 | 3·2 = 6; 8·2 = 16 of 48; span of SL contains `c·E₁₁`, so is `M_n(K)`; SL₂(2) = Aut, normalizer all | holds |
| 2.2 ΓL₁, Singer normalizer | 𝔽₂, 𝔽₃, 𝔽₄, 𝔽₉, 𝔽₂₅; \|V\| = 2, p | orders 6, 16, 48; transitive subgroups of ΓL₁(25): 24, 24, 48 | normalizers 1, 2, 6; index-2 subgroups: ⟨ζ⟩, ⟨ζ², ζφ⟩ free, ⟨ζ², φ⟩ fixes 1 | holds |
| 2.3 SL and Sp, Witt case | SL₁; SL₂(3); Sp₄(2); AGL₃(2) | stabilizers 3 and 48; isometry span is End | 24/8 = 3; 720/15 = 48; products of transvection parts give all rank-one maps | holds |
| 2.4 explicit groups | p = 3, 5, 7, 11, 23, 13; q = 11, 19, 29, 59, 31; 𝔽₉ model; R, N; A₇, A₆, SL₂(13), U₃(3) | normalizers 24(p−1); `\|SZ\|` = 60(q−1); orbits 40, 40; `\|N\|` = 3840; graphs of the four isomorphisms | 48…528, transitive; p = 13: 288, orbits 72, 96; 600…3480; q = 31: 1800, orbits 360, 600; `\|N\|` = 3840; graphs 2520, 360, 2184, 6048 | holds |
| 3.1 alternating groups | the five Mathlib names | `(n − 2)`-transitive, simple for n ≥ 5, normalizer ⊤ | all five elaborate at the pin with those statements | holds |
| 3.2 PSL | PSL₃(2), PSL₂(7), PSL₂(8), PΓL₂(9); q = 4, 5, 8 | orbit sizes `q − 1` and off-line; no 4-transitive normalizer for q ≥ 5 | 168/42 = 4; 336 ∤ 168; 504 = 9·8·7; e < q − 2 fails only at q = 4; PGL₂(5) order 120 = 6·5·4 | holds |
| 3.3 SU₃(q) | q = 2, 3, 4, 5 | orders 72, 6048, 62400; image order as in R01 | `t`, `h(a)`, `n(α)` preserve the form, det 1; conjugation law; q = 4: orbits 3, 15⁴; q = 5: image 126000 | R01; rest holds |
| 3.4 Sz(q) | m = 0, 1 | 29120, 9 orbits of 7; order 20 at m = 0 | 64·65·7 = 29120; 63/7 = 9; 4·5·1 = 20 | holds |
| 3.5 Ree matrices and norm | q = 3 (all), q = 27 (law sampled, norm all 19683) | group law, inverse, torus, `r h r`, rank-one relation, `N = 0` only at 0 | all hold; N takes 2 and 26 nonzero values; wrong torus law fails 173 of 200; norm route steps hold mod 3 | holds |
| 3.5 order and action at m = 0, 1 | `reeGroup 0`; arithmetic at q = 27 | 1512, 28 points, derived subgroup 504; 10073444472 | closure 1512, orbit 28, one orbit on pairs, faithful, derived 504; 19683·19684·26 = 10073444472 | holds |
| 3.6 Sp₂ₘ(2) on forms | m = 2, 3, 4 | 6/10, 28/36, 120/136; suborbits `2^(2m−2)`, `2^(2m−2) + ε2^(m−1) − 2` | same sizes; one orbit on pairs; suborbits 4,4; 16,10 and 16,18; 64,54 and 64,70 | holds |
| 4.1 Mathieu groups | pinned M11, M12, M24; orders | sharply 4- and 5-transitive; M24 5-transitive, not 6 | M11 and M12 as in row 1.2; M24 5-tuple orbit 5100480 = 24·23·22·21·20; 244823040/5100480 = 48 | holds |
| 4.2 PSL₂(11) on 11 points | the stated generators | `L` of order 60; two-point stabilizer 6 with orbits 3, 6 | `\|L\|` = 60, 11 cosets, image 660, one orbit on pairs, stabilizer 6, orbits 3, 6 | holds |
| 4.3 A₇ on 15 points | the stated matrices, columns and rows | two-point stabilizer 12, fixes the sum, transitive on 12 | order 2520, one orbit on the 210 pairs, stabilizer 12, orbits 1 and 12 | holds |
| 4.6 order 1512 on 28 | PSL₂(8) with Frobenius | 28 Sylow 3-subgroups, normalizer 18, orbits 9, 9, 9 | 504 elements, 28 subgroups of order 9, normalizer 18, orbits 9, 9, 9; `\|G\|` = 1512, one orbit on pairs | holds; C03 |
| 5.1 table and socles | all 18 rows; index ranges at the pin | 18 rows; degree 12 four times; one coincidence | `twistedA 2 q`, `G2 q` need q ≥ 3; `reeG2 m`, `suzuki m` need m ≥ 1; (2,4): S₅ on 5 points | holds |
| 5.3 `IsHeringClass`, `AffineStatement` | V = 0; \|V\| = 2, 4, 9, 16, 25, 64, 81 | no class at V = 0; class per example | \|V\| = 2: A1; 4: A1 and A2; 81 with `⟨S, Z⟩` of order 480: C3 only, no normal subgroup of order 32 | holds |
| 5.4 combined statement, Lean form | \|Ω\| = 1, 2; S₄, S₅; universes | bound of two points needed; V in the universe of G | trivial group: neither alternative; C₂: V of order 2; V is the regular normal subgroup, in `Type u` | holds |
| 5.5 consequences | rows with largest k ≥ 4; S₃; odd p | list M11, M12, M23, M24; 3-transitive affine only `AGL_d(2)`, `2⁴:A₇` | rows: alternating, psl 2 4, m11, m12, m23, m24; odd p: pairs `(v, −v)` and `(v, w)` | holds |
| Headline 1 in Lean | every sorried theorem, one tactic | 33 statements | none closes with `infer_instance`, `rfl` or `simp` | holds |

- Source locators checked against the text: 11. CameronClassicalGroups lines 242–268 (§1.3, pp. 8–9), 553–558 (Theorem 2.4, p. 16), 618–620 (Exercise 2.4, p. 18), 1848–1852 (Theorem 3.15, p. 44), 2840–2866 (§6.2, pp. 70–71), 3151–3185 (Theorem 7.4, p. 80); KemperLuebeckMagaard2001 lines 207–229, 263–273, 278–288 (pp. 3–5); Tits1960 line 381 (Théorème 6, p. 76).
- Library declarations opened at the pin: about 80, by file and line or by `#check`. Among them Mathlib `Algebra/Group/End.lean` 642–645 (`AddAut` is additive), `Projectivization/Action.lean` 178, 219–238, `MultipleTransitivity.lean` 208, 438, 532, 577; Tau Ceti `CFSG/Index.lean` 128–182, `SpecialUnitaryFrobenius.lean` 94, 126, `BasicProperties/TwistedA.lean` 74, `Suzuki/Simple.lean` 84, 148, 173, `Symplectic/Basic.lean` 245, 423, `ReeG2/Basic.lean` 97, 112, 127, `FixedPointCandidate.lean` 60. Two names do not resolve (C02, N01).
- Cross-roadmap citations resolved: 20, all present. PrimitiveGroupSocles §§1.3, 1.4, 2.1, 3.1–3.3, 5.1, 5.2 (at its open head); CFSGBasicProperties T2, T3 (§5.1), P1, §8.1; SporadicOrders Layers 0 and 1; CFSGStatement; FiniteGroupInvariants §0.7; PotentialAutomorphyDworkMotivesPartII §§0.5, 0.7; QuadraticFormInvariantsPartII §0.3; PolynomialGaloisGroupsPartIII Layer 1.
- Dependency check: `depcheck: 45 roadmaps, 389 edges, 0 problem(s)`. No change outside the folder. The roadmap is not on main, and main has no second copy.
- Elaboration: `lake env lean` on `Suggested.lean` gives 33 `sorry` warnings and nothing else. The elaborated types of all 47 declarations were compared with the README; no binder is lost and nothing needed changing.
- Duplication: no declaration of the pinned libraries states the double coset criterion, sharp transitivity, the semilinear group, or the transitivity of the Suzuki or Mathieu models; Mathlib has 2-transitivity for `Matrix.SpecialLinearGroup` only, which §3.2 cites.
- Computations: plain Python, by enumeration, with negative controls (p = 13, q = 31, the wrong torus law, m = 2 for the symplectic suborbits).

Overlap check: read PrimitiveGroupSocles, LocalFiniteGroupTheory, CFSGBasicProperties, CFSGStatement, SporadicOrders. Shared objects and owners: Burnside's theorem, affine groups and regular normal subgroups (PrimitiveGroupSocles, cited; it leaves the list, the semilinear groups, sharply 2-transitive groups and near-fields to this roadmap); the sporadic permutation models and stabilizer chains (SporadicOrders, cited); the index and its groups (CFSGStatement, cited); root groups, Bruhat cells and simplicity of the Ree groups of the index (CFSGBasicProperties §5.1, cited; the comparison with the matrix model is owned here, as its §2.6 provides). LocalFiniteGroupTheory shares nothing. Ownership against the open roadmaps was checked by search over all open heads for the objects named above; nothing else is shared.

Source independence: 9 passages compared with 3 sources (CameronClassicalGroups ×6, KemperLuebeckMagaard2001 ×2, Tits1960 ×1), none shared beyond formulas and standard names; largest share CameronClassicalGroups, 5 of 17 in-text locators; contents compared with CameronClassicalGroups: independent (its sections are used in the order 1.3, 3.6, 2.1, 7.2, 6.2, spread over Layers 2 and 3). DixonMortimer1996, Cameron 1981, Cameron's *Permutation Groups*, Liebeck 1987 and Liebeck–Praeger–Saxl 2010 could not be read, so the tables of §§5.1 and 5.3 were not compared with theirs.

Research link: Layer 5 states the classification of the finite 2-transitive groups (Cameron 1981, §5; Curtis–Kantor–Seitz 1976; Hering 1974 and 1985; Liebeck 1987, Appendix 1), which Liebeck uses for the affine rank-3 groups and which GraphSymmetryAndCayleyGraphs on main names as the input to Weiss's theorem. Rests on the README's References and that roadmap's text.

## Not verifiable

- DixonMortimer1996 (paywalled): the locators of §§2.4, 3.3 and 3.6. The statements were checked by computation instead.
- Cameron 1981 and Cameron, *Permutation Groups*: the provenance of the §5.1 table. Not among the texts held for this roadmap; the publisher pages were refused in the previous round and I did not retry.
- Liebeck 1987, Appendix 1, and Liebeck–Praeger–Saxl 2010, Lemma 3.1: the classes of §5.3. Not readable legally.
- Huppert–Blackburn III, Hering 1974 and 1985, Curtis–Kantor–Seitz 1976, Kantor 1985: cited in References and Scope only; no legal copy read.
- The ATLAS permutations of §§4.2 (M11 on 12 points), 4.4 (HS on 176) and 4.5 (Co3, two-point orbits 112 and 162): not recomputed in this round; the previous round computed them. The orbit 162 agrees with the basic orbits of SporadicOrders §1.1, and the arithmetic of the three sections is right.

Automatic checks set aside as false positives: none failed. One artefact for the operator: the declaration scanner reads the words "theorem is stated" in the module docstring of `Suggested.lean` as a declaration named `is`.

## Source issues

- **Misprint** in CameronClassicalGroups at §6.2, p. 70 (line 2842): the source says "square-seminilear" maps; it should be "square-semilinear", as on p. 71; affects nothing.

## For the human reviewers

- Not tested: the §5.1 table is attributed to Cameron 1981, §5, and *Permutation Groups*, Table 7.4; the §5.3 classes to Liebeck 1987, Appendix 1, Tables 10–11. None could be read, so reuse of those tables was not checked.
- Not tested: DixonMortimer1996 (3 of 17 in-text locators) could not be read; wording and arrangement were not compared with it.
- Licence: README §3.5 and `Suggested.lean` lines 238–268 reproduce the matrix entries of KemperLuebeckMagaard2001 lines 211–227 and 267–288. They are defining formulas, cited; the same entries are in GAP's GPL-licensed `grp/ree.gi`.
- Licence: README "Existing formalizations" names finite-simple-groups-lean and AxiomMath/CFSG. `Suggested.lean` was not compared with either.
- Scope: completeness of the classification enters only as hypotheses (`AffineStatement`, `AlmostSimpleDegreeStatement`); deriving them from `TauCeti.ClassificationStatement` is excluded (README Scope, "The proof of completeness"). The author asks whether to plan it.
- Scope: the source with the most in-text locators, CameronClassicalGroups, is a set of lecture notes on its author's page; the classification itself rests on the refereed sources listed in References.
