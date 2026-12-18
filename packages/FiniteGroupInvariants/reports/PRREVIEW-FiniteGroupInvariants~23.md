# Review of FiniteGroupInvariants (pull request #6701 at 74160cd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `11b3c3e`, and a check of the pull request's title and description against this head. Both small corrections of the previous review that concerned this pull request's own text are repaired: the consumer clause now credits HermitianFormsAndLattices with 10.2 only, and the route of 10.2a states why `X − 1` is prime to `Φ_ℓ` and lists the two cyclotomic lemmas it uses, both present in the pinned Mathlib with the statements used. There is no finding, so the folder is accepted, with two small corrections and one format note, none blocking: the description still says this folder's files are byte-identical to their versions in #3027, which the repairs made false for the README; the other correction and the format note concern untouched text. For the human reviewers there is only a fact about merge order.

## C01 — The description says every file but the READMEs it names is byte-identical to its version in #3027; this roadmap's README is not named and now differs in four passages

The sentence is "The text of the 15 files is carried from #3027. Apart from the READMEs named next, each is byte-identical to its version there." The list that follows names the READMEs of CharacterSumsOverFiniteFields, GeometryOfNumbersAndQuadraticArithmetic, AdelicAlgebraicGroups, ReductiveGroups, DeligneLusztigTheory, ClassicalGroups and EtaleCohomologyFoundations, not this one. A comparison of `TauCetiRoadmap/FiniteGroupInvariants/README.md` at this head with the same file at the head of #3027 shows four differences, all from the last repair: the clause "since `Φ_ℓ(1) = ℓ ≠ 0`, `X − 1` is prime to `Φ_ℓ`" in the route of 10.2a; the two names added to its *Needs:* line; the same two names in the matrices row of the Mathlib contracts; and the consumer clause, which in #3027 still ends "and 10.2a for its §5.2 (e)". `Suggested.lean` is identical in the two.

A sentence that would be right, added to that list: "FiniteGroupInvariants' README differs as well: the route of §10.2a says why `X − 1` is prime to `Φ_ℓ`, its *Needs:* line and the Mathlib contracts list `Polynomial.eval_one_cyclotomic_prime` and `Polynomial.isRoot_cyclotomic_iff`, and the list of downstream consumers names only 10.2 for HermitianFormsAndLattices, where #3027's version also names 10.2a for its §5.2 (e). #3027 adds §10.2a under the same number and title with its earlier text; merging `main` there once this part is merged conflicts in these passages."

## C02 — Untouched text: `TauCetiRoadmap/FiniteGroupInvariants/README.md`, Scope and ownership (lines 1641–1643) and the contracts from InductionRestriction (lines 1761–1762), name two Gassmann declarations that do not exist

The two names are `Gassmann.almostConjugate_iff_permutation_equiv` and `Gassmann.exists_S16_gassmann_pair`. Neither is declared in the pinned Tau Ceti, and InductionRestriction's own Scope section says that the statements are Tau Ceti's `TauCeti.almostConjugate_iff_nonempty_equiv_ofMulAction` (`TauCeti/RepresentationTheory/CharacterTable/FixedPointCount.lean`) and `TauCeti.exists_S16_gassmann_pair` (`TauCeti/GroupTheory/AlmostConjugate/GassmannPair.lean`). Using those two names in both places would fix it. This is for a separate pull request.

## N01 — Untouched text: `TauCetiRoadmap/FiniteGroupInvariants/README.md`, fourteen lines give locators as line numbers of a text extraction

Examples: "Remark 1, lines 109–111" and "Remark 2 (lines 131–133)" in 10.2. A reader holding the paper cannot use them. Where a theorem, section or printed page already stands beside the line numbers, the line numbers can go. This is for a separate pull request.

## Previous findings

The previous review, of `11b3c3e`, had no finding (no R-numbered remark). Its small corrections and format note:

- C01 there (consumer clause ahead of the consumer) — repaired: "HermitianFormsAndLattices consumes Minkowski's bound 10.2 for its §5.2 (c); the roadmaps that construct finite groups …". The consumer, unchanged by this pull request, cites 10.2 in 5.2 (c) and in its *Needs:* line.
- C02 there (two cyclotomic inputs unlisted) — repaired: "since `Φ_ℓ(1) = ℓ ≠ 0`, `X − 1` is prime to `Φ_ℓ`", and the *Needs:* line and the matrices row end "`Polynomial.eval_one_cyclotomic_prime`, `Polynomial.isRoot_cyclotomic_iff`".
- C03 there (two Gassmann names, untouched text) — not repaired: the two names stand as before. Kept as C02, for a separate pull request.
- N01 there (line-number locators, untouched text) — not repaired. Kept as N01, for a separate pull request.

The repairs introduced no problem in the folder; they made one sentence of the description false (C01).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Route of 10.2a, added clause: `X − 1` prime to `Φ_ℓ` | `ℓ = 3, 5, 7` over `F ⊆ ℂ`; characteristic `ℓ` | `Φ_ℓ(1) = 3, 5, 7 ≠ 0`, so `X − 1 ∤ Φ_ℓ`; in characteristic `ℓ`, `Φ_ℓ(1) = 0` and `Φ_ℓ = (X − 1)^{ℓ−1}` | true over `F ⊆ ℂ`; excludes minimal polynomial `(X − 1)^k`, `k ≥ 2` | none |
| Route of 10.2a, step to `f ∣ Φ_ℓ` | `ℚ, ℓ = 3, n = 2`, companion of `X² + X + 1`; `ℚ(√−3), n = 2`, `diag(1, ζ₃)` | minimal polynomials `Φ₃` and `(X − 1)(X − ζ₃)`; `f = Φ₃`, `t = 2 ≤ 2`; `f = X − ζ₃`, `t = 1 ≤ 2` | `t ≤ n` in both | none |
| *Needs:* `Polynomial.eval_one_cyclotomic_prime` | statement at the pin | `eval 1 (cyclotomic p R) = p`, `[CommRing R]`, `[Fact p.Prime]` | gives `Φ_ℓ(1) = ℓ` as used | none |
| *Needs:* `Polynomial.isRoot_cyclotomic_iff` | statement at the pin, `R = ℂ` | `IsRoot (cyclotomic n R) μ ↔ IsPrimitiveRoot μ n` under `[NeZero (n : R)]`; `ℓ ≠ 0` in `ℂ` | gives "a root of `f` in `ℂ` is a primitive `ℓ`-th root of unity" | none |
| Consumer clause, HermitianFormsAndLattices §5.2 (c) | the consumer on `main` (= this head) | (c) cites 10.2 at its lines 1819, 1839, 1867, 2120; no line cites 10.2a | clause true | none |
| Description: "each is byte-identical to its version there" | this folder at this head vs the head of #3027 | README: 4 passages differ; `Suggested.lean`: 0 | false for the README | C01 |
| Description: counts | diffstat against `main` | 15 files; 5 `Suggested.lean`; 10 folders; 22+14+2+2+2+1+1+1 = 45 sections in 8 roadmaps | agree | none |

The rows of the previous review for untouched statements stand as in that review, of `11b3c3e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | HermitianFormsAndLattices §5.2 (c) | yes, on `main` | yes: cites 10.2 (`card_dvd_minkowskiBound`) | consumer, not supplier |

10.2a's *Needs:* line cites Mathlib only.

- Source locators checked against the text: 1, re-read (serre-bounds §2.2, notation and Theorem 2′, lines 436–467): the changed passage alters no locator, and the added clause belongs to the README's own route, which has no counterpart in the source.
- Mathlib declarations opened at the pin: 7 (`Polynomial.eval_one_cyclotomic_prime` in `RingTheory/Polynomial/Cyclotomic/Eval.lean`, `Polynomial.isRoot_cyclotomic_iff` in `RingTheory/Polynomial/Cyclotomic/Roots.lean`, and again the five the route already named: `cyclotomic_prime_mul_X_sub_one`, `Matrix.minpoly_dvd_charpoly`, `Matrix.charpoly_natDegree_eq_dim`, `minpoly.eq_of_irreducible_of_monic`, `IntermediateField.adjoin.finrank`).
- Cross-roadmap references resolved: 2 (HermitianFormsAndLattices §5.2 on `main`; this folder at the head of #3027).
- Dependency check: `depcheck: 41 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteGroupInvariants/Suggested.lean` exits 0 with 53 `sorry` warnings and nothing else; the file is unchanged since `11b3c3e`. The automatic checks all passed.
- Record: 11 layers at the merge base and at this head, none removed, retitled or renumbered; one section added against `main` (10.2a), no id changed. Nothing outside the pull request's own folders changes.
- Seeded sample: none of 1.1, 1.4, 1.7, 3.1, 3.7, 4.2, 4.4, 5.3, 5.4, 6.1, 6.4, 7.1, 7.4, 8.1, 10.1 lies in the changed passages or is cited by them. The README flags no locator as unverified.
- Pull request text: the title and the bullet "FiniteGroupInvariants (1): elements of order `ℓ` in `GL_n` over a number field" agree with the head; one sentence does not (C01). No headline, declaration or supplier of this roadmap is removed or added.

Overlap check: read OddOrderTheorem, InductionRestriction and PolynomialGaloisGroupsPartIII (the list by results and headings is empty) and the consumer HermitianFormsAndLattices; nothing shared. Only #3027 carries the same section 10.2a, with its earlier text.

Source independence: changed passages only; 2 passages compared (the added clause of the route and the amended *Needs:* line against serre-bounds §2.2 and the proof sketch after Theorem 2′) with 1 source; nothing shared, the route being the README's own. Largest share not recounted; contents not compared, because the change adds, removes and reorders no layer.

Research link: 10.2a is the vanishing case of Schur's 1905 bound for finite `ℓ`-subgroups with traces in a number field, which generalises Minkowski's 1887 bound (10.2), as Serre (2007, §§1–2) presents both; Layer 10 continues to Jordan's theorem and Collins (2007). Rests on the README's Layer 10 and on serre-bounds §2.2.

Scope: mainstream mathematics — the added section states the vanishing case of Schur's bound: Serre, in *Group Representation Theory*, EPFL Press, 2007, pp. 405–450 (read from the first page of arXiv:1011.0346v1), citing Schur, Sitz. Preuss. Akad. Wiss. Berlin 1905, 77–91. No source by the pull request's author.

## Not verifiable

- none

## Source issues

- **Misprint** in serre-bounds at the proof of Theorem 2, §2.1, printed p. 9: the source bounds `v_ℓ(N)` strictly by `d + v_ℓ(d!)`; it should be a non-strict bound, with equality at `n = ℓ − 1` for a cyclic group of order `ℓ` (`N = ℓ`, `d = 1`); affects nothing.

## For the human reviewers

- **Merge order.** #3027 adds the same §10.2a with its earlier text and consumer clause; the second of the two to merge takes the other's text in those four passages. Only #3027's HermitianFormsAndLattices cites 10.2a.
