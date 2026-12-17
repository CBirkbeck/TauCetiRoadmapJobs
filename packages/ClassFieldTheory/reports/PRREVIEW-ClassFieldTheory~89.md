# Review of ClassFieldTheory (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `3102341`. Checked: the identification in §7.2 of the norm character with Tau Ceti's sign indicator of the norm group and with its Hilbert-symbol character, the single kernel lemma at every infinite place in §11.3 item 1, the corrected description of the conductor of AnalyticNumberTheoryPartI §2.7, and the new supplier-table entries, each against the declarations at the pin and Milne's text at the cited locators. Accepted with no finding, one small correction (the Hilbert-symbol character takes an index hypothesis that §7.2 does not mention; the head is the one the previous review read, so that correction stands) and no format note. Nothing is left for a human to decide.

## C01 — `TauCeti.hilbertSymbolHom` takes an index hypothesis after `d`, and §7.2 names neither the argument nor what supplies it

In the sentence the change adds to the definition of the norm character in §7.2 (line 1079), the character is written `TauCeti.hilbertSymbolHom d`. At the pin that term is not yet a character: the declaration (in `TauCeti/NumberTheory/HilbertSymbol/NormSubgroup.lean`) has type `(a : Kˣ) → (quadraticNormSubgroup ↑a).index ∣ 2 → Kˣ →* ℤˣ`, and `hilbertSymbolHom d : Kˣ →* ℤˣ` fails with a type mismatch. An implementer who writes the term as the README does is stuck on a proof the text does not point to, whereas the sentence just before it does name the index lemma of its sign indicator.

Over a nonarchimedean `K` with `2 ≠ 0` Tau Ceti supplies the hypothesis: `quadraticNormSubgroup_index_eq_two_of_not_isSquare` for `d` not a square (with it the term elaborates), and `quadraticNormSubgroup_eq_top_of_isSquare` for `d` a square. A clause after `TauCeti.hilbertSymbolHom d` would do, for example "with its index hypothesis from `quadraticNormSubgroup_index_eq_two_of_not_isSquare` or `quadraticNormSubgroup_eq_top_of_isSquare` for `K` nonarchimedean, and from the first item below for `K = ℝ`", with the two lemmas added to the *Needs:* line.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §7.2 (new): for a field `L`, `η = signIndicatorHom (normGroup K L)` | `ℚ₃(i)/ℚ₃`; `ℚ₂(i)/ℚ₂`; `ℂ/ℝ`; `𝔽₂((t))`, `y²−y=t⁻¹` | `ℚ₃`: `η(3)=−1`, `η(−1)=1`. `ℚ₂`: `η(2)=1` (`N(1+i)=2`), `η(−1)=−1`. `ℝ`: kernel `ℝ_{>0}`. Char 2: index 2 | agrees with the items of §7.2 | none |
| §7.2 (new): index `2` by `index_normGroup_of_isMulCommutative` | separable quadratic `L/K`, both characteristics | lemma: index `= finrank K L = 2`; hypotheses nonarchimedean local, Galois, commutative, no `CharZero` | true; `ℂ/ℝ` rightly sent to the first item | none |
| §7.2 (new): `char K ≠ 2`, `η = hilbertSymbolHom d`, kernel the norms from `K[X]/(X²−d)` | `ℚ₃`, `d=−1`; `ℚ₂`, `d=−1`; `ℝ`, `d=−1`; `d=1` | `(−1,3)₃=−1`; `(−1,2)₂=1`, `(−1,−1)₂=−1`; `ℝ`: kernel `x²+y²>0`, index 2; `d=1`: subgroup `⊤`, character `1` | matches `η`; index argument unnamed | C01 |
| §11.3 item 1 (changed): at an infinite place the kernel of `infiniteLocalArtinAt F E v` is `N(E_wˣ)` | `v` real, `E_w=ℂ`; `v` real split; `v` complex; `E=ℚ(i)`, `x=−1` | `ℝ_{>0}`; `ℝˣ` (degree 1, `⊤`); `ℂˣ`; `η_∞(−1)=−1`, `η₂(−1)=−1`, others `1`, product `1` | true; lemma needs only `Gal` commutative and `w ∣ v` | none |
| §11.3 (changed): AnalyticNumberTheoryPartI §2.7 conductor "has finite part the relative discriminant" | `ℚ(i)/ℚ`; `ℚ(√5)/ℚ`; `ℚ(ζ₁₂)/ℚ(√3)` | `(4)·∞`; `(5)`, no infinite part; finite part `(1)` with infinite part both real places | matches §2.7 at this head (line 1336) | none |
| §7.2 locators (seeded sample) | Milne CFT III Thm 3.1; Thm 4.4(d); Rem. 4.5 | printed pp. 107, 113, 114 (milne-cft lines 4821–4826, 5078–5119, 5121–5140); 4.4(d): `(a,b)=1` iff `b` a norm from `K[ⁿ√a]` | match, radicand first as in `hilbertSymbol d a` | none |
| §11.3 locators | Milne CFT V Prop. 5.2; Thm 5.3; Ex. 3.11 | printed pp. 178, 178–179, 159 (milne-cft lines 8075, 8123–8141, 7121) | match | none |
| headline: conductor–discriminant (unchanged, cited by the changed remark) | `ℚ(i)/ℚ` | characters `1`, `χ₋₄`: exponents at 2 are `0+2 = v₂(4)` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.3 | NumberFieldArithmetic §2.5 | yes (2.5 The ideal-theoretic Artin map) | yes, `artinHomAway` | completed roadmap on main; entry untouched |
| §11.3 | GlobalNumberFields Layer 2 | yes | yes, `narrowModulus` | completed roadmap on main |
| §11.3 | GlobalNumberFields Layer 7 | yes | yes, `rayClassQuotient` | |
| §11.3 | GlobalNumberFields Layer 8 | yes | yes, finite extensions of adeles and ideles | |
| §11.3 | GlobalNumberFields Layer 9 | yes | yes, `HeckeCharacter`, ray class characters | |
| §11.3 | GlobalNumberFields Layer 10 | yes | yes, `ratModulus` | |
| §11.3 (remark) | AnalyticNumberTheoryPartI §2.7 | yes, at this head | yes: finite part `D_(E/F)`, infinite part the real places that become complex | a consumer, named in a remark |
| §7.2, §11.3 (remarks) | FunctionFieldArithmetic §4.11 | yes | yes: the quadratic character of a function field, built on §7.2 | a consumer |

- Previous review: no finding to repair. Its one small correction (C01 above) is not repaired, the head being the same commit.
- Source locators checked against the text: 6, all in Milne, *Class Field Theory*; the printed pages agree and no wording is shared.
- Library declarations opened at the pin: `Subgroup.signIndicatorHom`, `Subgroup.ker_signIndicatorHom` (`TauCeti/GroupTheory/Index/Indicator.lean`); `hilbertSymbolHom`, `ker_hilbertSymbolHom`, `quadraticNormSubgroup`, `quadraticNormSubgroup_eq_top_of_isSquare` (`TauCeti/NumberTheory/HilbertSymbol/NormSubgroup.lean`); `quadraticNormSubgroup_index_eq_two_of_not_isSquare` (`TauCeti/NumberTheory/LocalField/QuadraticForm/Bimultiplicativity.lean`); `index_normGroup_of_isMulCommutative` (`TauCeti/NumberTheory/ClassFieldTheory/Local/Reciprocity.lean`); `infiniteLocalArtinAt`, `infiniteLocalArtinAt_eq_one_iff_mem_normGroup` (`TauCeti/NumberTheory/ClassFieldTheory/Global/LocalArtin/InfinitePlace.lean`); `localArtinAt_eq_one_iff_mem_normGroup` (`.../LocalArtin/FinitePlace.lean`); `infiniteArtinAt` (`TauCeti/NumberTheory/ClassFieldTheory/Brauer/Archimedean/ArtinMap.lean`).
- Lean probe at the pins: `hilbertSymbolHom d` alone is a type mismatch; with the index proof from the non-square lemma it elaborates.
- Cross-roadmap citations resolved: 8 (table above). Dependency check output: `depcheck: 39 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every automatic check passed on this head.
- Elaboration: `lake env lean` of `Suggested.lean` gives 10 `sorry` warnings and nothing else. The file is unchanged by the pull request; no `set_option`, no sorry'd data.
- Record: 15 layers at the merge base and at the head; no heading, item or Lean declaration removed. No file outside the pull request's own folders is changed.
- Other open pull requests: the README of ClassFieldTheory at the head of #6714 is identical to this head; #5417 merges cleanly. The pull request's text describes this folder's change correctly ("the sign-indicator character, the kernel lemma at infinite places, the finite part of the conductor").

Downstream use: `η_{E/F}` as the idele class character `ε ∘ globalArtinMap` (§11.3 item 1), 4 clauses: local characters `η_v` → §7.2 (`Subgroup.signIndicatorHom` of `normGroup`; trivial when split); kernel at a finite place → `localArtinAt_eq_one_iff_mem_normGroup`; kernel at an infinite place → `infiniteLocalArtinAt_eq_one_iff_mem_normGroup`; triviality on `Fˣ` → `globalArtinMap_principal`.

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, GlobalNumberFields, LocalFieldsRamification, FunctionFieldArithmetic; nothing shared. The local norm character (§7.2) and the number-field quadratic character (§11.3) are owned here; FunctionFieldArithmetic §4.11 owns the function-field character and cites §7.2; GlobalNumberFields owns the `HeckeCharacter` carrier consumed here.

Source independence: changed passages only; 5 passages compared with 1 source (milne-cft), none shared; largest share milne-cft, 28 of 71 named source mentions; arrangement not compared, no layer being added, removed or reordered.

Research link: the roadmap states local and global class field theory as in Artin–Tate (2009), Serre (1979) and Milne's notes; the §11.3 character is the one AnalyticNumberTheoryPartI §2.7 uses for `ζ_E = ζ_F · L(s, η)`. Rests on the README's summary, References and §11.3.

Scope: mainstream mathematics — class field theory, stated in Artin–Tate, *Class Field Theory* (AMS Chelsea, 2009), Neukirch, *Algebraic Number Theory* (Springer, 1999) and Serre, *Local Fields* (Springer, 1979); venues from standard bibliographic data, texts not opened. No source author matches the pull request's author; the change adds no target.

## Not verifiable

- Artin–Tate, Neukirch, Serre's *Local Fields* and Neukirch–Schmidt–Wingberg are settled as waived or uncertified and were not opened; the changed passages cite none of them.

## Source issues

- none

## For the human reviewers

- none
