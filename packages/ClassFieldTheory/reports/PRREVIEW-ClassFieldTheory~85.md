# Review of ClassFieldTheory (pull request #6714 at abaf36a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 263 changed lines since `4600424`. The two new sections were read in full: §7.2 (the local norm character) and §11.3 (the quadratic character of a quadratic extension of number fields). Every Tau Ceti and Mathlib name they cite was opened at the pin, Milne's six locators were read, the cross-roadmap comparisons were resolved and every Check was recomputed. The same was done for the scope, supplier-contract and Downstream consumers lines the change adds, for the untouched Dependency order table that the change affects, and for the pull request's text. No finding. Accepted with two small corrections and five format notes (two of them on untouched text), none blocking: Tau Ceti already builds the ±1 character of an index-two subgroup, and §7.2 does not name it; and §11.3's step at a real place cites a lemma about `ℝ` where Tau Ceti has the exact statement. Nothing is left for the human reviewers.

## C01 — §7.2 does not name Tau Ceti's sign-indicator character, which already is the norm character as a homomorphism

An implementer of §7.2 would build the ±1 character of the norm group and prove it multiplicative, although the pinned library already does both. Tau Ceti has `Subgroup.signIndicator` (`+1` on a subgroup, `−1` off it) and `Subgroup.signIndicatorHom`, its homomorphism form when the index divides two, with `ker_signIndicatorHom` and `signIndicatorHom_surjective_iff` (nontrivial exactly when the subgroup is proper), all in `TauCeti/GroupTheory/Index/Indicator.lean`. For a field `L`, Tau Ceti's `index_normGroup_of_isMulCommutative` gives index 2 in either characteristic. Then η is `(normGroup K L).signIndicatorHom`, which gives its kernel and its nontriviality at once. For `char K ≠ 2` there is also `TauCeti.hilbertSymbolHom d` with `ker_hilbertSymbolHom` (`TauCeti/NumberTheory/HilbertSymbol/NormSubgroup.lean`), which is `a ↦ hilbertSymbol d a` as a character with kernel `quadraticNormSubgroup d`.

The definition at lines 1074–1077 would say that, for a field `L`, η is `Subgroup.signIndicatorHom` of `normGroup K L`. These names would go in its *Needs:* line (line 1134) and in the §7.2 row of the Tau Ceti table (line 2789).

## C02 — §11.3, item 1: the step at a real place cites the kernel of the Artin map of ℝ, not of the local Artin symbol in `Gal(E/F)`

Lines 1621–1622 say that at a real place with `E_v ≅ ℂ` the local symbol `infiniteLocalArtinAt` is nontrivial exactly when `η_v = −1`, "by `infiniteArtinAt_eq_one_iff_of_isReal`". That lemma (`TauCeti/NumberTheory/ClassFieldTheory/Brauer/Archimedean/ArtinMap.lean`) describes the kernel of the archimedean Artin map into `G_ℝ^ab`. Passing to `Gal(E/F)^ab` needs the decomposition group at that place to be all of `Gal(E/F)`, and the route does not state this step. Tau Ceti has the exact statement: `infiniteLocalArtinAt_eq_one_iff_mem_normGroup` (`TauCeti/NumberTheory/ClassFieldTheory/Global/LocalArtin/InfinitePlace.lean`). For abelian `L/K` and a place `w` above `v`, it identifies the kernel of `infiniteLocalArtinAt K L v` with the norm group of `L_w/K_v` at every infinite place, split and complex places included. It is the infinite-place twin of `localArtinAt_eq_one_iff_mem_normGroup`, which the route already uses at finite places.

Citing it at line 1622, and in the *Needs:* line (line 1679) and the Layer 11 row of the Tau Ceti table (line 2795), would close the step. It would also cover the split case, which the sentence now settles in prose.

## N01 — Name Tau Ceti's quadratic character of a Galois group

§7.2 (line 1085) and §11.3 (lines 1600, 1611, 1634) compose with "the unique isomorphism" `Gal ≅ {±1}`. Tau Ceti has it as `Algebra.IsQuadraticExtension.quadraticCharacter` (`TauCeti/FieldTheory/Galois/Basic.lean`). Naming it would tell an implementer that it exists.

## N02 — Downstream consumers names no consumer of §11.3

The added sentence (line 2267) names FunctionFieldArithmetic §4.11 for §7.2. At this head AnalyticNumberTheoryPartI §§2.7 and 2.17a and IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 cite §11.3. Only two of them appear, and only in §11.3's closing paragraph.

## N03 — The Dependency order table's Layer 11 row omits GlobalNumberFields

The table promises that each row lists the prerequisites stated at the head of its layer. The Layer 11 Dependencies block now names GlobalNumberFields Layers 2, 7, 8, 9 and 10 for §11.3 (line 1727), but the Layer 11 row (line 2471) still reads "Layers 1–4, 6, 7 (`localArtinAt`), 10; NumberFieldArithmetic".

## N04 — Untouched text: `README.md`, Layer 13's Dependencies block

It omits GlobalNumberFields Layer 2, which §13.2's *Needs:* line cites. Its last sentence, on the sections that list their own inputs, does not name §§13.2–13.3.

## N05 — Untouched text: `README.md`, §§11.2 and 13.3, Tau Ceti's relative norm of classes

The norm of §13.3 lifts `ClassGroup.relNorm` (`TauCeti/RingTheory/ClassGroup/RelNorm.lean`), which neither section names. Naming it would tell an implementer that the descent to ideal classes exists.

## Previous review

The previous review read this folder in the pull request it was split from, at a head whose `README.md` is byte-identical to this one. It had no finding. Its remarks:

- N01, "the unique isomorphism" in §§7.2 and 11.3: not repaired (lines 1085, 1600). Here it lies in this pull request's own text; written again as N01.
- N02, Downstream consumers: not repaired (line 2267 names only FunctionFieldArithmetic §4.11); written again as N02.
- N03, Layer 13's Dependencies: not repaired, untouched text; written again as N04.
- N04, `ClassGroup.relNorm`: not repaired, untouched text; written again as N05.

## Verified sound

| Statement | Instance | Values computed on each side | Result |
|---|---|---|---|
| §7.2 definition: homomorphism, kernel `N`, nontrivial iff field | `K = ℚ₃`; `L = ℚ₃ × ℚ₃`, `L = ℚ₃(√3)` | split: `N(x,y) = xy` onto, η ≡ 1. Ramified: `N(√3) = −3`; `(3,3)₃ = (3,−1)₃ = (−1/3) = −1`, so η(3) = −1 | agrees |
| §7.2 archimedean case | `ℂ/ℝ`, `a = −2` | `z·z̄ > 0`, so η(−2) = −1 = sign; `−2 = x² + y²` unsolvable, `hilbertSymbol (−1) (−2) = −1` | agrees |
| §7.2 reciprocity | `ℚ₃(i)`, `a = 3` | `v(3) = 1` odd, `3 ∉ N`; Layer 6 Check: symbol of 3 is Frobenius of order 2 | agrees |
| §7.2 conductor | `ℚ₂(√2)` | unit norms `≡ ±1 mod 8` (§7.1); η(5) = −1, η = 1 on `1 + 8ℤ₂`; `c = 3`; `(2,5)₂ = −1` (QuadraticFormInvariants 6C) | agrees |
| §7.2 unramified extension to `Lˣ`, and failure when ramified | `a = 3` in `ℚ₃(i)`, `ℚ₃(√3)` | unramified: `v_L(3) = 1`, `(−1)¹ = −1 = η(3)`. Ramified: `v_L(3) = 2` gives `+1`, but η(3) = −1 | agrees |
| §7.2 Hilbert-symbol case | `ℚ₃`, `d = a = −1` | `−1 = 1² + 1²` mod 3 lifts: `hilbertSymbol (−1)(−1) = 1`; η(−1) = 1 (unit, unramified) | agrees |
| §7.2 no `X² − d` presentation in char 2 | `𝔽₂((t))` | `X² − d = (X − √d)²`: nonreduced if `d` square, else purely inseparable | agrees |
| §7.2 `GL_n` pullback | `n = 2`, `ℝ`, `g = diag(−1, 1)` | `η(det g) = η(−1) = −1`; `n = 1` returns η | agrees |
| §7.2 Check 1 | `ℚ₃(i)` | `−1` nonsquare mod 3 so unramified; η(3) = −1, η(−1) = 1 although `−1 ∉ ℚ₃ˣ²` | agrees |
| §7.2 Check 2 | `ℚ₂(i)` | `2 = 1 + 1` norm; `(−1,−1)₂ = −1`; `3 ∉ N`; unit norms `1 + 4ℤ₂`; `c = 2` | agrees |
| §7.2 Check 3 | `𝔽₂((t))`, `y² + y = t⁻¹` | `N(y) = y(y+1) = t⁻¹`; `Res(t⁻¹·dt/t) = 0` so η(t) = 1; `Res(t⁻¹dt/(1+t)) = 1` so η(1+t) = −1 | agrees |
| §11.3 item 1, trivial on `Fˣ` | `ℚ(√−3)`, `x = −1` | η_∞ = −1; η₃(−1) = −1 (nonsquare unit, ramified); η₂(−1) = 1 (2 inert); product 1 | agrees |
| §11.3 item 1 | `ℚ(√5)`, `x = 2` | η₂(2) = −1 (`5 ≡ 5 mod 8`, inert); η₅(2) = (2/5) = −1; η_∞ = 1; product 1 | agrees |
| §11.3 item 2 | `ℚ(i)/ℚ` | index `[C_ℚ : N C_E] = 2`; η of order 2 in `HeckeCharacter ℚ` | agrees |
| §11.3 item 3 | `ℚ(i)`, `ℓ = 5, 3` | `5 = (2+i)(2−i)` split: 1; 3 inert: −1; `(−1)^((ℓ−1)/2)` = 1, −1 | agrees |
| §11.3 item 4 | `D = −4`, `D = 5` | χ₋₄(3) = −1 inert, χ₋₄(−1) = −1 = sign D, conductor `(4)·∞`; χ₅(11) = 1, `4² ≡ 5 mod 11` split, conductor `(5)` | agrees (Milne V Ex 3.11) |
| §11.3 item 5 | `F = ℚ(√3)`, `E = ℚ(ζ₁₂)` | `(√3)`: generators `±√3·(2+√3)^k` never totally positive, so −1; residue `𝔽₃`, `−1` nonsquare: inert | agrees |
| §11.3 item 5 | same, `𝔭₂ = (1+√3)` | `(1+√3)(2+√3)^k` never totally positive, so −1; `f(E/F) = 2` at 2: inert | agrees |
| §11.3 Checks 1–3 | as written | `(−1)(−1)·1 = 1`; `(−1)(−1)·1 = 1`, unramified-only product −1; `144 = 12²·1`, `(−1)² = 1` | agree |
| §11.3 item 5 against §13.3 | `ℚ(ζ₁₂)/ℚ(√3)` | both −1 on `(√3)`, which generates `Cl⁺(F)` of order 2 (§13.3 Check) | agree |
| C01 | `ℚ₂(i)/ℚ₂` | index 2 (`index_normGroup_of_isMulCommutative`); `signIndicatorHom` sends `−1` to −1, `2` to 1: η of Check 2 | library already gives η |
| C02 | `ℚ(i)/ℚ`, `v = ∞`, `x = −1` | `infiniteArtinAt` gives conjugation in `G_ℝ^ab`; `infiniteLocalArtinAt_eq_one_iff_mem_normGroup`: symbol ≠ 1 since `−1 ∉ N(ℂˣ)` | exact lemma exists |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.3 | NumberFieldArithmetic §2.5 | yes (main, Completed) | yes: `artinHomAway` | *Needs:* |
| §11.3 | GlobalNumberFields Layer 2 | yes (main, Completed) | yes: `narrowModulus` | *Needs:* |
| §11.3 | GlobalNumberFields Layer 7 | yes | yes: `rayClassQuotient`, the ray-class dictionary | *Needs:* |
| §11.3 | GlobalNumberFields Layer 8 | yes | yes: finite extensions of adeles and ideles | *Needs:* |
| §11.3 | GlobalNumberFields Layer 9 | yes | yes: `HeckeCharacter`, ray class characters | *Needs:* |
| §11.3 | GlobalNumberFields Layer 10 | yes | yes: `ratModulus`, `RayClassGroup (ratModulus n h) ≃* (ZMod n)ˣ` | *Needs:* |
| §7.2 | QuadraticFormInvariants §6C | yes (main) | yes: the symbol; items 5 and 13 name `hilbertSymbol_mul_right`, `hilbertSymbol_eq_cohomological` | comparison, not a need |
| §7.2 | ClassicalArithmeticCompletion §§1.14–1.15 | yes (main) | yes: `(a,b)_{F,n}`, `a` through the Artin map, so `a ↦ (a,d)_{K,2}` is η | comparison |
| §7.2, §11.3, Downstream consumers | FunctionFieldArithmetic §4.11 | yes (this head) | yes: builds η from §7.2 | consumer |
| §11.3 | ImaginaryQuadraticClassNumber §2.1 | yes (main) | yes: χ_D as a Dirichlet character | comparison |
| §11.3 | EllipticCurveModularity, Quadratic base change factorization | yes (main) | yes: `χ_K : G_ℚ → {±1}`, kernel `G_K` | comparison |
| §11.3 | ExplicitNumberFields §0.4 | yes (main) | yes: η_K as a primitive ray class character | comparison |
| §11.3 | IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 | yes (main; cites §11.3 at this head) | yes: η trivial exactly on `a·z·z̄`, `a = ā` | comparison |
| §11.3 | AnalyticNumberTheoryPartI §2.7 | yes (main; this head) | yes: primitive quadratic ray character of conductor `D_(E/F)` | comparison |

- Source locators checked against the text: 6 (Milne, *Class Field Theory*, III Theorem 3.1 p. 107; III Theorem 4.4(d) p. 113; III Remark 4.5 p. 114; V Proposition 5.2 p. 178; V Theorem 5.3 pp. 178–179; V Example 3.11 p. 159). Chapter III's standing convention covers nonarchimedean local fields of either characteristic (milne-cft line 4436).
- Library declarations located at the pins: about 57 Tau Ceti and 6 Mathlib (every name in §§7.2 and 11.3 and their table rows, plus those of the remarks), with the statements the routes rely on read. Among them: `localArtinMap` and `index_normGroup_of_isMulCommutative` (`…/Local/Reciprocity.lean`), which carry no characteristic hypothesis; `TauCeti.hilbertSymbol` (`…/HilbertSymbol/Basic.lean`: value 1 iff `b = x² − a y²`); `QuadraticAlgebra R a b` with `i² = a + b·i`.
- Cross-roadmap citations resolved: 14 (table above), on main at `8cfa2e6` or at this head.
- Pull request text: title and description read against the head. The seven-section count, everything said of §§7.2 and 11.3, and the citing sections claimed (AnalyticNumberTheoryPartI lines 1344 and 1569, IdelicReciprocityCountsAndCyclotomicClassGroups lines 1553 and 1568) all hold. The README is byte-identical to the pull request it was split from. There are no files outside the five named folders and the family index. No headings or Lean declarations are removed, and no supplier is added.
- Record check: 15 layers at the merge base, none removed or retitled; two headings added, none removed. The 12 removed lines are rewrapped or extended lines of the Scope, the supplier tables and the Mathlib contracts.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 37 roadmaps, 143 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of the unchanged `Suggested.lean`: ten `declaration uses sorry` warnings and nothing else; binders not re-checked, since no declaration changed.
- Seeded sample: §11.3 is the only sampled target in changed text; its three locators are counted above. §13.3 was read for its agreement with item 5.

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, GlobalNumberFields, LocalFieldsRamification and FunctionFieldArithmetic. None owns a local norm character or a global quadratic character. FunctionFieldArithmetic §4.11 owns the function-field case and builds it from §7.2. EndoscopicTransferAndUnitaryTraceComparison and HilbertModularVarietiesAndShimuraCurves use `η_{E/F}` without defining it, so nothing is shared. The other open pull requests that change this folder (the one this was split from, and the one marking the core roadmaps) merge cleanly with this head.

Source independence: changed passages only. 13 passages were compared with 1 source: §7.2's definition, reciprocity and Hilbert-symbol bullets; §11.3's introduction and items 1, 2 and 4; both sets of Checks; the Scope item 3 addition; the outside-scope sentence; the Downstream consumers sentence; and the Mathlib contract sentence, all against Milne at the six locators. No wording is shared beyond formulas. The largest share is milne-cft, 28 of about 75 author-and-title citations in the README. Contents were not compared: no layer was added, removed or reordered.

Research link: §11.3 is the quadratic idele class character that AnalyticNumberTheoryPartI §2.7 uses for `ζ_E = ζ_F·L(s, η)`. Its item 5 is §13.3's `χ_(E/F)`, the input that Andreatta, Goren, Howard and Madapusi Pera (2018) use toward the averaged Colmez conjecture. §7.2 feeds FunctionFieldArithmetic §4.11. This rests on the README and on agmp.

## Not verifiable

- The description's account of how the work was checked (a script's report, the reader's graph, the other parts open) is not a statement about this folder at the head and was not checked.

## Source issues

- none

## For the human reviewers

- none
