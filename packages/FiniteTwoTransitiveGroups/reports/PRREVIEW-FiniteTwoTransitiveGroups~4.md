# Review of FiniteTwoTransitiveGroups (pull request #3369 at e26de7d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 421 changed lines since `b8a3244`. I checked every changed statement, route and Check of §§1.2, 1.3, 2.1, 2.4, 2.5, Layer 3 and §3.5, recomputing the new Ree material over the fields with 3, 27 and 243 elements and enumerating the group of order 4245696 for `m = 0`. All of it is correct. One finding remains, and it is about ownership, not mathematics: §3.5 now claims as this roadmap's own the Bruhat cells, twisted root group, torus and perfectness of the Ree fixed points on Tau Ceti's `G₂` carrier, which CFSGBasicProperties §5.1 on main already owns, and it offers them back to that supplier. There are three small corrections and no format notes. The questions for the human reviewers concern the reuse of the Kemper–Lübeck–Magaard matrices, the Lean implementation the description mentions, and sources that could not be read.

## R01 (P2) — §3.5 makes this roadmap a second owner of the Bruhat cells, twisted root group, torus and perfectness of the Ree fixed points on Tau Ceti's `G₂` carrier, which CFSGBasicProperties §5.1 owns, and hands them back to that supplier

With two owners, the same decomposition of the same carrier would be formalized twice. The direction of supply also breaks: this roadmap takes the simplicity of the index group `reeG2 m` from CFSGBasicProperties §5.1, and §5.1 proves that simplicity from these very cells. If §5.1 then took the cells from here, supply would run both ways.

CFSGBasicProperties §5.1 on main (README lines 764–770) asks, for `²G₂(3^(2m+1))` on the designated carriers (Tau Ceti's Steinberg maps), for "the finite twisted root groups, the opposite groups, the Weyl representatives and the Bruhat cells". It also asks, failing a transport, for the ambient root and Bruhat statements on these carriers, and for perfectness. The README on main cited §5.1 for exactly these. At this head, §3.5 instead states them as its own targets (lines 871–1001): the twelve cells of `C`, `U_H` of order `q³`, `T_H`, `B_H = U_H T_H` and `H = B_H ∪ U_H (D r D) B_H`. The Scope paragraph (lines 1650–1656) lists "root group, torus, the two cells, perfectness" and says the statements of §3.5 "are owned here and are available to it". The general ambient decomposition also has an owner already: ReductiveGroups Layer 7 on main (the Bruhat decomposition of a connected reductive group), and Tau Ceti proves this carrier reductive (`TauCeti.G2ShortRoot.PrimeField.reductiveCommHopfAlgProperty_finiteTypeCarrierAlgebra`). The same Scope paragraph still ends by saying this roadmap proves, for the Ree groups, only their transitivity, their order and the identification (lines 1658–1659), so the paragraph contradicts itself. The derivation itself is right: every identity and count in it holds by computation (collapsed block).

The smallest change:

- Cite CFSGBasicProperties §5.1 again for the structure of `H` and the ambient cells, as on main.
- Keep as this roadmap's own items 1 to 3 of "The fixed points of the carrier", which concern its own matrices `x(t, u, v)`, `h(λ)`, `r` and `D`, and keep the isomorphism. The isomorphism then needs only the order of `H` from §5.1: conjugation by `D` is an injective homomorphism from `reeGroup m` into `H` by items 1 to 3, and `natCard_reeGroup` gives `|reeGroup m| = q³ (q³ + 1)(q − 1)`. Any Bruhat decomposition of `H` with a twisted root group of order `q³` gives `|H|` = `q³ (q − 1)(1 + q³)`, whatever its form.
- If you want to keep the explicit argument by cells, it can stay as the route of the identification item, with §5.1 named as the owner of its statements.
- In either case, delete "are owned here and are available to it" and restore the §5.1 entry under "From TauCetiRoadmap.CFSGBasicProperties". If a specific form (the upper triangular Borel subgroup, `n₀`, `n₁`) is needed from §5.1, state it there as what CFSGBasicProperties must provide.

## C01 — The three new statements of §1.2 are declared in `Suggested.lean` but named nowhere in the README

`faithfulSMul_of_isCancelSMul_embedding`, `isMultiplyPretransitive_succ_and_isCancelSMul_iff` and `not_isMultiplyPretransitive_succ_of_isCancelSMul_embedding` (Suggested.lean lines 69, 75, 85) formalize the third, fourth and fifth items of §1.2 (README lines 184–191), but the README never names them, so a reader cannot match the prose to the formal statements. Add each name in parentheses after its item, as the second item already does for `isCancelSMul_embedding_iff_natCard`.

## C02 — The change drops `TauCeti.fixedSubgroup` from the Tau Ceti supplier contract while the roadmap still uses it

The old Ree bullet of "From Tau Ceti" ended with `TauCeti/GroupTheory/FixedSubgroup.lean`: `TauCeti.fixedSubgroup`. The rewritten bullet (README lines 1742–1746) omits it, and no other bullet lists it. The *Needs* line of §3.3 (line 725) and `isMultiplyPretransitive_two_specialUnitaryGroup` (Suggested.lean line 226) still use it. The declaration is at `TauCeti/GroupTheory/FixedSubgroup.lean` line 62 at the pin. Restore that sentence.

## C03 — Read at the level of layers, Layer 2 and Layer 3 now depend on each other

Layer 2's Dependencies (line 589) now name §§3.3 and 5.1 for the last item of §2.5. Layer 3's still read "Layers 1 and 2" (line 1133), and §5.1 needs Layers 3 and 4. At the level of items there is no cycle: no item of Layers 3 or 4 cites §2.5. An implementer reading the layer lines would still see each layer waiting for the other. Two changes would remove the appearance:

- Cite §3.3, whose closing paragraph (line 721) identifies `PSU₃(q)` with the group of the index `²A₂(q)`, in place of "the isomorphism of §5.1" (line 557).
- Write Layer 3's dependency as Layer 1 and §§2.1 to 2.4.

## Previous findings

- C01 of the previous review (ten sections without a source locator): repaired on `main` before this change. §1.3 now cites Cameron, *Notes on classical groups*, §2.3, p. 20 (line 235); §2.5 cites Kantor, §5, proof of Theorem 3, p. 73 (line 536); §§4.1, 4.2, 4.4, 4.5, 4.6, 5.2, 5.4 and 5.5 cite Kantor at lines 1148, 1176, 1232, 1250, 1280, 1385, 1473 and 1532.
- The question about Liebeck–Praeger–Saxl, Lemma 3.1 concerns §5.3, which the change leaves alone; it is not raised again.

## Verified sound

| Statement | Instances tried | README / Lean side | Computed side | Result |
| --- | --- | --- | --- | --- |
| 1.2 `isCancelSMul_embedding_iff_natCard`, `G` not finite | `ℤ` on 2 points by parity, `k = 1`; `k = 0`; `S₃` on 3, `k = 3` | free ⇔ `Nat.card G = n.descFactorial k` | `ℤ`: not free, `0 ≠ 2`, both false; `k = 0`: both "G trivial"; `S₃`: `6 = 6` | holds |
| 1.2 `faithfulSMul_of_isCancelSMul_embedding` | `k = 0`; one point, `k = 2`, `C₂` acting trivially (control) | free on `Fin k ↪ Ω`, `k ≤ ENat.card Ω` ⇒ faithful | `k = 0`: `G` trivial; control: no embeddings, freeness vacuous, not faithful, so `hk` is needed | holds |
| 1.2 `isMultiplyPretransitive_succ_and_isCancelSMul_iff` | `S₃` on 3, `k = 2`; trivial group on 2 points, `k = 2` (control) | sharp `(k+1)` ⇔ transitive and stabilizer sharp `k` | `S₃`: stabilizer `S₂` sharply 2-transitive on 2; control: left vacuous, right not transitive, `hk` needed | holds |
| 1.2 `not_isMultiplyPretransitive_succ_of_isCancelSMul_embedding` | `A₅` on 5, `k = 3`; `S_n` on `n`, `k = n − 1`; `PGL₂(ℚ)` | not `(k+1)`-transitive on `≥ k + 2` points | `A₅` not 4-transitive; `S_n` has `n < k + 2` points, is `n`-transitive; `PGL₂(ℚ)` not 4-transitive | holds |
| 2.1 `natCard_semilinearGroup`, `V ≠ 0` | `𝔽₄²`; `V = 0` (control); infinite dimension | `e · Nat.card (V ≃ₗ[K] V)` | `2 · 180 = 360 = |ΓL₂(4)|`; `V = 0`: `1 ≠ 2`; infinite: both groups infinite, `0 = 0` | holds |
| 1.3 transitive stabilizers, not faithful | `S₄` on 3 points through `S₄ → S₃`, `k = 0`, `T = A₄`, `T = V₄` | `T_s` moving a point is transitive | `A₄` acts as `A₃`, transitive; `V₄` fixes all, excluded; Mathlib instance (Primitive.lean 287) assumes no faithfulness | holds |
| 2.4 `𝔽₉` model and idempotent Check | `J`, `diag(1, 1, 0, 0)` over `ZMod 3` | `(ZMod 3)[J]` nine elements; centralizer `M₂(𝔽₉)`, dimension 8 | 9 elements; centralizer dimension 8 by linear algebra; `diag(1,1,0,0)` commutes, idempotent | holds |
| 2.4 Check `q = 31`, `q = 59` | `A`, `B = !![0,15;2,1]`; `B = !![2,28;2,58]` | orders 120, 1800; orbits 360, 600; `q = 59` regular | `A² = B³ = (AB)⁵ = −1`; 120; normalizer 1800 by enumeration of `GL₂(31)`; orbits 360 + 600; 3480, one orbit | holds |
| 2.5 normal `²A₂(3)` in `2⁶` | `6048 = 2⁵·3³·7`, `63·62 = 3906` | element of order 31; Sylow subgroups centralized; one fixed vector | `31 ∤ 6048`; `h(a)` has order 8 for `a` of order 8; fixed nonzero `≡ 1` mod 31 in `{1, 32, 63}` gives 1 | holds |
| 3.5 fixed points, items 1–3 | `m = 0, 1` all 27 and 19683 triples; `m = 2` 400 random triples | `D x D` normal form with stated `a…f`, `Φ`-fixed; `h(λ) = t(λ^θ, λ)`; `DrD = (n₀n₁)³ = (n₁n₀)³`; `τ` swaps `n₀`, `n₁` | every identity equal as stated | holds |
| 3.5 fixed points, item 4 | random normal forms over GF(27), GF(243) | quotient actions `(b, a³)`, `(−e, −c³)`, `(f, d³)`; central series | all hold; `[U_C, U′] ⊆ U″`, `U″` central (char 3); `m = 0`: 27 of 729 fixed | holds |
| 3.5 cells, items 1–2 | `m = 0, 1, 2` | rank-one relations; conjugation on `U_i`; 12 distinct monomials; conditions on `w⁻¹ x_i w` | all hold; permutations `2154376`, `1324657`, `2514736`, `7654321`, as in the Check | holds |
| 3.5 cells, items 3–6, Checks for `m = 0` | `⟨x_i(s), y_i(s)⟩` over `ZMod 3`, enumerated | 4245696; 1512 `τ`-fixed; 54 and 27; 364 singular lines, one orbit | 4245696; 1512; 54 upper triangular, 27 unitriangular; 364 lines, orbit of `⟨e₇⟩` has 364 | holds |
| 3.5 perfectness, `m ≥ 1` | `m = 0, 1, 2, 3` | `gcd(3θ − 2, q − 1) = 1`, `gcd(3θ − 1, q − 1) = 2 < q − 1` | 1 and 2 for `q = 27, 243, 2187`; `m = 0`: `2 = q − 1`, `h(−1)` centralizes `x(0, 1, 0)` | holds |
| 3.5 noncommutativity Check | `m = 0, 1`, matrices | `x(1,0,0) x(0,1,0) = x(1,1,0)`; reverse `x(1,1,−1)` | both matrix products equal as stated | holds |
| 3.5 identification (R01) | `m = 0` | `|H| = |B_H| (1 + q³)` | `54 · 28 = 1512 = 27 · 28 · 2 = |reeGroup 0|`; matches CFSGBasicProperties §5.1's `²G₂(3)` | holds; ownership is R01 |
| Layer 3 bound on `k` | `S_n` on `n` points | largest `k` at most the degree | `S_n` vacuously `k`-transitive for every `k > n` | holds |

- Source locators checked against the text: 6, all correct. CameronClassicalGroups lines 573–578 (Corollary 2.5, pp. 16–17, any field, so the new infinite-field sentence of the §1.2 Check is covered) and lines 708–717 (§2.3, p. 20, proof of Theorem 2.7). Kantor1985 lines 288–300 (§5, proof of Theorem 3, printed p. 73) and lines 65–74 (§2, list (A), item (7), p. 67). KemperLuebeckMagaard2001 lines 207–229 and 264–289 (pp. 3–5). Tits1960 lines 117–129 (§2, after Théorème 3, p. 68).
- Library declarations opened at the pin:
  - Mathlib: `Mathlib/GroupTheory/GroupAction/Primitive.lean` 109, 287; `MultipleTransitivity.lean` 241, 286; `Mathlib/GroupTheory/Perm/Cycle/Type.lean` 491; `Mathlib/SetTheory/Cardinal/Finite.lean` 282; `Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean` 127; `Mathlib/Algebra/Group/Action/Defs.lean` 692.
  - Tau Ceti: all names of the new §3.5 *Needs* line, among them `CrossProduct/Unitriangular.lean` 43, 94, 323; `ShortRoot/SpecialIsogeny.lean` 119; `PrimeField/SpecialIsogeny.lean` 359–398, 689; `PrimeField/UpperTriangular.lean` 83, 93, 223, 240; `PrimeField/DiagonalFactor.lean` 98; `ReeG2/Basic.lean` 43, 103, 127; also `GroupTheory/FixedSubgroup.lean` 62 and `PrimeField/Reductive.lean` 73.
- Cross-roadmap citations: CFSGBasicProperties Layer 2 and §5.1 read on main; ReductiveGroups Layer 7 on main; PrimitiveGroupSocles §§1.3, 1.4, 3.1–3.3, 5.1, 5.2 present on main and at its open head. The change no longer cites PrimitiveGroupSocles §2.1, and nothing else does.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 37 `sorry` warnings and nothing else. `#check @` of the three new and two changed declarations agrees with §§1.2 and 2.1, and no binder is lost.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `decide`, `aesop`) on the five new or changed statements: none closes. Mathlib and Tau Ceti at the pins have no sharp-transitivity results.
- Computations: plain Python over GF(3), GF(27) and GF(243) with the pinned Tau Ceti matrices transcribed (root subgroups, weight torus, `g2SpecialIsogeny`, `crossUnipotentMatrix`, `invariantDualForm`); the group for `m = 0` was enumerated in full.

Overlap check: read PrimitiveGroupSocles (main and its open head), CFSGBasicProperties, CFSGStatement, ReductiveGroups, LocalFiniteGroupTheory. Owners of shared objects:

- the twisted root group, Bruhat cells and perfectness of the Ree fixed points on the `G₂` carrier: CFSGBasicProperties §5.1 (R01);
- the general ambient Bruhat decomposition: ReductiveGroups Layer 7;
- Burnside's theorem, regular normal subgroups and affine groups: PrimitiveGroupSocles, cited;
- normal subgroups of primitive groups: now cited from Mathlib;
- the index: CFSGStatement, cited.

LocalFiniteGroupTheory shares nothing with the change.

Source independence: changed passages only; 6 passages compared with 3 sources (CameronClassicalGroups ×2, Kantor1985 ×1, KemperLuebeckMagaard2001 ×3), none shared beyond standard names and forced formulas; the cell decomposition and the conjugation by `D` are not in KemperLuebeckMagaard2001. Largest share: CameronClassicalGroups and Kantor1985, 8 each of about 28 in-text locators. The diff adds, removes and reorders no layer, so the arrangement was not compared again (it was found independent when the roadmap merged). DixonMortimer1996, Huppert–Blackburn III, Cameron 1981, Cameron's *Permutation Groups*, Liebeck 1987 and Liebeck–Praeger–Saxl 2010 could not be read.

Research link: Layer 5 states the classification of the finite 2-transitive groups (Cameron 1981, §5; Curtis–Kantor–Seitz 1976; Hering 1974, 1985; Liebeck 1987, Appendix 1), and §3.5 identifies the Ree groups of Kemper–Lübeck–Magaard 2001 and Tits 1960 with the classification index. This rests on the README's References and its sources.

## Not verifiable

- DixonMortimer1996 (§§7.6, 7.7, cited in §§2.4, 3.3, 3.6), Huppert–Blackburn III (§2.4), Cameron 1981 and Cameron's *Permutation Groups*, Table 7.4 (§5.1), Liebeck 1987, Appendix 1 and Liebeck–Praeger–Saxl 2010 (§5.3): published books and articles, not in the roadmap's source manifest and with no legal open copy known; the change cites none of them anew. The fact the new §2.5 route takes from §3.3 (an element of order 8 in `SU₃(3)`) was checked from the definition of `h(a)` instead.

Automatic checks set aside as false positives: none failed. One lead for the operator: the citation resolver again lists `AlmostSimpleRow.isSimpleGroup_socle` as found nowhere, though `Suggested.lean` declares it (line 506).

## Source issues

- none

## For the human reviewers

- Licence: README §3.5 and the Ree definitions of `Suggested.lean` reproduce the matrix entries of KemperLuebeckMagaard2001 lines 207–227 and 264–289, cited; the same entries are in GAP's GPL-licensed `grp/ree.gi`. The change adds formulas transcribed from Tau Ceti's Apache-2.0 definitions.
- Licence: the description says the changes were written from a Lean implementation of this roadmap by GPT-6.2 (Codex). No such implementation is in the pinned libraries (no `reeGroup` or `semilinearGroup` declaration there), and `Suggested.lean` was not compared with it.
- Not tested: the tables of §5.1 (Cameron 1981, §5; *Permutation Groups*, Table 7.4) and §5.3 (Liebeck 1987, Tables 10–11) could not be read, so reuse was not checked; the change does not touch them.
