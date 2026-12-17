# Review of ClassFieldTheory (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `3102341`. Checked: the new identification in §7.2 of the norm character with Tau Ceti's sign indicator of the norm group and with its Hilbert-symbol character, the single kernel argument at every infinite place in §11.3 item 1, the corrected description of the conductor in AnalyticNumberTheoryPartI §2.7, and the new supplier-table entries, against the pinned declarations and Milne's text at the locators. Accepted with no finding, one small correction (the Hilbert-symbol character needs an index hypothesis that the README does not mention) and no format notes. Nothing is left for a human to decide.

## C01 — `TauCeti.hilbertSymbolHom` takes an index hypothesis after `d`, and §7.2 names neither the argument nor what supplies it

In the sentence that the change adds to the definition of the norm character in §7.2 (line 1079), the character is written `TauCeti.hilbertSymbolHom d`. At the pin that term is still a function of a proof that the norms from `K[√d]` have index dividing two (`hilbertSymbolHom : (a : Kˣ) → (quadraticNormSubgroup ↑a).index ∣ 2 → Kˣ →* ℤˣ`, in `TauCeti/NumberTheory/HilbertSymbol/NormSubgroup.lean`). So an implementer who writes the term as the README does gets no character. The sign-indicator sentence just before it does name its index lemma.

Over a nonarchimedean `K` with `2 ≠ 0`, Tau Ceti supplies the hypothesis: `quadraticNormSubgroup_index_eq_two_of_not_isSquare` when `d` is not a square, and `quadraticNormSubgroup_eq_top_of_isSquare` when it is. At the pin, `hilbertSymbolHom d (by rw [quadraticNormSubgroup_index_eq_two_of_not_isSquare h2 hd])` elaborates. The fix could add a clause after `TauCeti.hilbertSymbolHom d`, such as "with its index hypothesis from `quadraticNormSubgroup_index_eq_two_of_not_isSquare` or `quadraticNormSubgroup_eq_top_of_isSquare` for `K` nonarchimedean, and from the first item below for `K = ℝ`", and add the two lemmas to the *Needs:* line.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §7.2 (new): for a field `L`, `η = signIndicatorHom (normGroup K L)` | `ℚ₃(i)/ℚ₃`; `ℚ₂(i)/ℚ₂`; `𝔽₂((t))`, `y²+y=t⁻¹`; `ℂ/ℝ` | `ℚ₃`: `η(3)=−1`, `η(−1)=1` (unit norm). `ℚ₂`: `η(2)=1` (`N(1+i)`), `η(−1)=−1`. `ℂ/ℝ`: kernel `ℝ_{>0}` | agrees with the three §7.2 Checks | none |
| §7.2 (new): index 2 by `index_normGroup_of_isMulCommutative` | separable quadratic `L/K`, including characteristic 2 | lemma gives index = `finrank = 2`; its hypotheses: nonarchimedean local, Galois, commutative, no `CharZero`, so `𝔽₂((t))` is covered | true | none |
| §7.2 (new): `char K ≠ 2`, `η = hilbertSymbolHom d` | `ℚ₃`, `d=−1`; `ℚ₂`, `d=−1`; `d=1` (split) | `(−1,3)₃=−1`, `(−1,−1)₃=1`; `(−1,2)₂=1`, `(−1,−1)₂=−1`; for `d` a square the subgroup is `⊤` and the character is `1` | matches `η`; index argument unnamed | C01 |
| §11.3 item 1 (changed): kernel at an infinite place is `N(E_vˣ)` | `v` real with `E_w=ℂ`; `v` real, split; `v` complex; `E=ℚ(i)` at `−1` | `ℝ_{>0}`; `ℝˣ` (finrank 1, `⊤`); `ℂˣ`; `η_∞(−1)=−1`, `η₂(−1)=−1`, other places `1`, product `1` | true; the old text left out complex `v` | none |
| §11.3 (changed): the ANT-I §2.7 conductor has finite part the relative discriminant | `ℚ(i)/ℚ`; `ℚ(√5)/ℚ`; `ℚ(ζ₁₂)/ℚ(√3)` | `(4)·∞`; `(5)`; finite part `(1)`, but `η` is nontrivial with conductor `∞₁∞₂`, so the old wording gave the wrong conductor | the repair is right | none |
| §7.2 locators (sample) | Milne CFT III Thm 3.1, Thm 4.4(d), Rem. 4.5 | printed pp. 107, 113, 114 (milne-cft lines 4822, 5111–5119, 5140); radicand/argument roles match 4.4(d) | match | none |
| §11.3 locators | Milne CFT V Prop. 5.2, Thm 5.3, Ex. 3.11 | printed pp. 178, 178–179, 159 (milne-cft lines 8075, 8123–8141, 7121) | match | none |
| headline: principal ideal theorem | `K=ℚ(√−5)`, `𝔭=(2,1+√−5)`, `H=ℚ(√−5,i)` | `N_{H/ℚ}(1+i)=4=N(𝔭)^{[H:K]}=2²` | consistent | none (unchanged) |
| headline: conductor–discriminant, sum and lcm | `ℚ(ζ₈)/ℚ` | character exponents at 2 are `0,2,3,3`: sum `8 = v₂(256)`; maximum `3`, conductor `(8)·∞` | true | none |
| headline: finite/absolute unit-filtration reciprocity | `ℚ₃(ζ₉)/ℚ₃`, `n=2` | `G²=1`, `G₂` of order 3; conductor exponents `0+1+2+2+2+2=9` = discriminant exponent `3(6−2−1)` | true | none |
| headline: cyclotomic normalization at a unit | `F=ℚ_p`, `u∈ℤ_pˣ` | `Art(u)` acts on `ζ_{p^n}` by `u⁻¹`; `N(u)⁻¹=u⁻¹` | true | none |
| headline: local Galois insertion | `ℚ_p(ζ_p)/ℚ_p`, `N=p^ℤ·U¹` | `N(1−ζ_p)=Φ_p(1)=p`, norm group `p^ℤ·U¹=N`; `L` abelian, so the closure is `L` | consistent | none |
| headline: Hilbert class field conjugation and extension | `K=ℚ(√−5)`, `σ` complex conjugation | `H=ℚ(√−5,i)` is Galois over `ℚ`; `σ` acts trivially on `Cl ≅ C₂`; `Gal(H/K)` abelian, so conjugation is trivial | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.3 | NumberFieldArithmetic §2.5 | yes (2.5 The ideal-theoretic Artin map) | yes, `artinHomAway` | entry not changed by the diff |
| §11.3 | GlobalNumberFields Layer 2 | yes | yes, `narrowModulus` | |
| §11.3 | GlobalNumberFields Layer 7 | yes | yes, `rayClassQuotient` | |
| §11.3 | GlobalNumberFields Layer 8 | yes | yes, adele base change | |
| §11.3 | GlobalNumberFields Layer 9 | yes | yes, `HeckeCharacter`, ray class characters | |
| §11.3 | GlobalNumberFields Layer 10 | yes | yes, `ratModulus` | |
| §11.3 (remark) | AnalyticNumberTheoryPartI §2.7 | yes, at this head | yes: finite part `D_(E/F)`, infinite part the real places that become complex | consumer, not a supplier |
| §7.2, §11.3 (remarks) | FunctionFieldArithmetic §4.11 | yes | yes, the function-field quadratic character, which cites §7.2 | consumer |

- Source locators checked against the text: 6 (Milne CFT III 3.1, 4.4(d), 4.5; V 5.2, 5.3, Example 3.11). The printed pages match; no wording is shared.
- Library declarations opened at the pin:
  - `Subgroup.signIndicatorHom` and `ker_signIndicatorHom` (`TauCeti/GroupTheory/Index/Indicator.lean`:120, 136)
  - `TauCeti.hilbertSymbolHom` and `ker_hilbertSymbolHom` (`TauCeti/NumberTheory/HilbertSymbol/NormSubgroup.lean`:284, 297)
  - `index_normGroup_of_isMulCommutative` (`TauCeti/NumberTheory/ClassFieldTheory/Local/Reciprocity.lean`:197)
  - `infiniteLocalArtinAt` and `infiniteLocalArtinAt_eq_one_iff_mem_normGroup` (`TauCeti/NumberTheory/ClassFieldTheory/Global/LocalArtin/InfinitePlace.lean`:97, 283)
  - `normGroup` (`TauCeti/RingTheory/Norm/Units.lean`:110)
  - `quadraticNormSubgroup_index_eq_two_of_not_isSquare` (`TauCeti/NumberTheory/LocalField/QuadraticForm/Bimultiplicativity.lean`:86) and `quadraticNormSubgroup_eq_top_of_isSquare` (`NormSubgroup.lean`:164)
- Lean probe: the sign indicator of `normGroup K L`, with its index from `index_normGroup_of_isMulCommutative`, and `hilbertSymbolHom d` with its index from the non-square lemma, both elaborate with no error.
- Cross-roadmap citations resolved: 8 (table above). The dependency check printed `depcheck: 41 roadmaps, 140 edges, 0 problem(s)`, and every automatic check passed.
- Elaboration: `lake env lean` of `Suggested.lean` gives 10 `sorry` warnings and nothing else. The file is unchanged by this pull request, and its 11 declarations are as on `main`.
- Record: the merge base and this head both have 15 layers, none removed or retitled. No heading, item or Lean declaration is removed. The diff adds sentences, replaces one route sentence and one *Needs* entry, and rewraps one remark.
- Other open pull requests: #6714's `ClassFieldTheory/README.md` is identical to this head. #5417 merges cleanly with it.
- Headline theorems (README summary, `Suggested.lean` docstring): cyclotomic normalization at a unit, finite and absolute unit-filtration reciprocity, the principal ideal theorem, both halves of conductor–discriminant, and Hilbert class field extension and conjugation. The Layer 8 Galois insertion is also stated. All are stated and unchanged.

Downstream use: `η_{E/F}` as the idele class character `ε ∘ globalArtinMap` (§11.3 item 1), 4 clauses: local characters `η_v` → §7.2 (`Subgroup.signIndicatorHom` of `normGroup`, trivial when split); kernel at finite `v` → `localArtinAt_eq_one_iff_mem_normGroup`; kernel at infinite `v` → `infiniteLocalArtinAt_eq_one_iff_mem_normGroup`; triviality on `Fˣ` → `globalArtinMap_principal`.

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, GlobalNumberFields, LocalFieldsRamification and FunctionFieldArithmetic. Nothing is shared. The local norm character and the number-field quadratic character are owned here (§7.2, §11.3). FunctionFieldArithmetic §4.11 owns the function-field character and cites §7.2. GlobalNumberFields owns the `HeckeCharacter` carrier that this roadmap consumes.

Source independence: changed passages only; 5 passages compared with 1 source (milne-cft), none shared. Largest share is milne-cft, 28 of about 84 source mentions. The layer arrangement was not compared, since no layer was added, removed or reordered.

Research link: the roadmap formalises local and global class field theory as Artin–Tate (2009) and Neukirch (1999) state it. The §11.3 character is what AnalyticNumberTheoryPartI §2.7 uses for `ζ_E = ζ_F · L(s, η)`. Based on the README summary, its References and §11.3.

Scope: mainstream mathematics — class field theory, stated in Artin–Tate, *Class Field Theory* (AMS Chelsea, 2009), Neukirch, *Algebraic Number Theory* (Springer, 1999) and Serre, *Local Fields* (Springer, 1979). Venues are from standard bibliographic data, not opened. No source author matches the pull request's author. The change adds no target.

## Not verifiable

- Artin–Tate, Neukirch, Serre's *Local Fields* and Neukirch–Schmidt–Wingberg: their texts are settled as waived or uncertified, so their venues in the Scope line were not opened. The changed passages cite none of them.

## Source issues

- none

## For the human reviewers

- none
