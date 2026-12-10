# Review of ArithmeticFuchsianGroups (pull request #5144 at 4f8d072)

**Verdict:** accepted

**Summary.** An incremental re-review of the 58 lines changed since `389e90f`, together with a reading of the pull request's title and description against this head. The change adds Voight's locators for the positive unit group, its map to `PSL₂(ℝ)` and `Γ(O)` to §§1.8–1.9, says which statements are derived in the roadmap, identifies §1.1's `RealSplitting` and `normOneImage` with Tau Ceti's, and shortens seven Tau Ceti names to their names inside `TauCeti.RealSplitting`. Each locator is on the page given, the identification is correct at the pin, and the description agrees with the head; there is no finding. Accepted, with one format note carried over from the previous review, not blocking. One fact about the origin of the section list is left to the human reviewers.

## N01 — Six proposed names in code font in §§1.8–1.9 are declared nowhere, and the shortened Tau Ceti names now look the same

`posUnits S` (line 787), `toPSL S` (795), `orderPosUnits S O` (894), `free_of_isNeat` (926), `isNeat_normOneCongruence` (936) and `isMulTorsionFree_toPSL_normOneCongruence` (940) are not in `Suggested.lean`. Since this change, the same two sections also write seven Tau Ceti theorems by their short names (`det_splitting`, `splitting_injective`, …), which the opening sentence of §1.8 explains; a reader can therefore no longer tell by form which bare name is a library declaration and which is a proposal. Would say of the six that they are proposed names, or write them in prose.

## Previous findings

- none: the review of `389e90f` had no finding (R). Its other remarks at this head:
- C01 (no source cited in §§1.8–1.9) — repaired: lines 791 and 797–798 cite Voight 38.2.6, (38.2.7)–(38.2.10), p. 706; line 887 cites 38.3.1, (38.3.2)–(38.3.3), p. 707; line 878 says the remaining statements are derived here.
- C02 (two `RealSplitting`s and two `normOneImage`s in one argument) — repaired: lines 888–892 say §1.1's structure has Tau Ceti's fields and that the generated subgroup is the image, so `isCofinite_normOneImage` is about this `Γ(O)`.
- N01 (six undeclared names in code font) — not repaired: the six names stand as before; N01 above.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §1.9, lines 888–889: §1.1's `RealSplitting` has the fields of `TauCeti.RealSplitting`, the last sending a scalar `x` to the scalar matrix `place(x)` in both | the six fields side by side; `x = 3`, `place = id` on `ℚ` | `place`, `a_ne_zero`, `b_ne_zero`, `ramified`, `splitting` identical; last field `Matrix.scalar (Fin 2) (place x)` against `algebraMap ℝ M₂(ℝ) (place x)`: both `diag(3,3)` | holds | none |
| §1.9, lines 889–891: §1.1's generated subgroup is Tau Ceti's image | order mapped to `M₂(ℤ)` over `ℚ`; general | generating set `{projSL(S(x)) : x ∈ unitary, x ∈ O}` is the set image of the unitary subgroup of `O` under `mk' ∘ unitaryToSpecialLinear`; closure of a subgroup is itself; both `PSL₂(ℤ)` | holds | none |
| §1.9, line 891: `isCofinite_normOneImage` is about `TauCeti.RealSplitting.normOneImage` | `k` totally real, `R = 𝓞_k` | Tau Ceti's image is stated for `Subalgebra R ℍ[k,a,b]` with `R` integrally closed, fraction field `k`; `R = 𝓞_k` is the case of §1.1 and of `discreteTopology_normOneImage` | holds | none |
| §1.8, line 791: `B^×₊` is Voight's group of units of totally positive reduced norm | Voight 38.2.6, (38.2.7); `ℚ(√2)`, `(−1,√2)`, `x = j` | source defines it by `nrd` totally positive and notes `F^×` inside by `nrd(a) = a²`; `Nrd j = −√2`: negative at `place`, so outside both groups | holds at locator, printed p. 706 | none |
| §1.8, lines 797–798: injective `B^×₊/k^× → PSL₂(ℝ)` | Voight (38.2.8)–(38.2.10) with `t = 1`, `c = 0` | source: quotient by the centre `F^×`, inclusion in `PSL₂(ℝ)^t × PSL₂(ℂ)^c` by rescaling by the determinant; `t = 1`, `c = 0` gives one factor `PSL₂(ℝ)` | holds at locator, p. 706 | none |
| §1.9, line 887: `O¹`, `Γ(O)` | Voight 38.3.1, (38.3.2)–(38.3.3) | source: units of reduced norm 1 of an `R`-order, and its projective image under the splitting; printed p. 707 | holds at locator | none |
| Shortened names, §§1.8–1.9 and both needs lines | the eight names | `realAlgEquiv_map`, `splitting_injective`, `det_splitting`, `exists_conj_eq_of_place_eq`, `conj_splitting_eq_iff`, `place_a_pos_or_place_b_pos` in `RealSplitting.lean`; `discreteTopology_normOneImage` in `Discrete.lean`; all inside `namespace TauCeti.RealSplitting` | holds | N01 |

The rows for the untouched statements stand as in the previous review, of `389e90f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.9, first Check (line 989) | FuchsianOrbifolds §0.2 | yes, on main | yes: the stabilizer of `i` in `SL(2, ℤ)` is `{±1, ±S}` of order 4 | untouched line of a changed section |
| §1.9, norm-one bullet and Discreteness | this roadmap §1.1, `isCofinite_normOneImage` | yes | yes, by the identification the change adds | — |

- Source locators checked against the text: 3 (voight2021 38.2.6 with (38.2.7), lines 29694–29700; (38.2.8)–(38.2.10), lines 29701–29709, printed p. 706; 38.3.1 with (38.3.2)–(38.3.3), lines 29727–29731, printed p. 707). The seeded sample falls in the change at §1.8 only.
- Library declarations opened at the pin: 11 Tau Ceti (`TauCeti.RealSplitting` with its six fields, the seven theorems above, `normOneImage`, `mem_normOneImage`, `unitaryToSpecialLinear`), in `TauCeti/NumberTheory/Quaternion/Fuchsian/`.
- Cross-roadmap citations resolved: 1 (FuchsianOrbifolds §0.2, on main). The change adds none.
- Merge-base record: 3 layers at the merge base, none removed, renumbered or retitled; two old lines changed, each by a sentence added at its end; 2 headings added.
- Title and description against the head: twelve sections in six roadmaps (1 + 3 + 2 + 3 + 2 + 1); the six READMEs alone change and no Lean file does; the skipped ids 1.6 and 1.7; "1.8 and 1.9 build on `TauCeti.RealSplitting`"; old text altered other than at a line's end only in the three QuaternionicModularForms sentences it lists (every other removed line of the five sibling READMEs returns with text added at its end); no supplier still open. Each agrees with the head.
- Automatic checks re-run: all pass except the one set aside below. `Suggested.lean` (unchanged) elaborates with 17 warnings, all `declaration uses sorry`.
- Dependency check: `depcheck: 34 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.

Overlap check: read QuaternionArithmetic, FuchsianOrbifolds, KleinianGroups; nothing shared. The change adds no object; the ownership of §§1.8–1.9 against these three, AdelicAlgebraicGroups AA.4.3, QuaternionicModularForms §2.8 and HilbertModularVarietiesAndShimuraCurves R18.3.16 stands as in the previous review. No open pull request drops an id this README cites; the open pull requests whose heads conflict with this one do so in other folders, not in this one.

Source independence: changed passages only; 4 passages compared with 1 source (voight2021 38.2.6–(38.2.10) and 38.3.1–(38.3.3)), none shared beyond the forced formula `Nrd c = c²`; the change adds 3 locators, all to voight2021; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §§1.8–1.9 supply the unit-group and congruence-subgroup facts under the roadmap's headline results: Borel's finiteness of arithmetic lattices of bounded covolume (Borel 1981), Takeuchi's fixed-signature finiteness (Takeuchi 1983) and Margulis's commensurator criterion (Margulis 1991); Voight 2021, §§38.2–38.3, is the textbook setting. Rests on the README's overview and references and on voight2021 §38.

## Not verifiable

- Maclachlan–Reid 2003 and Margulis 1991 (paywalled, cited by locator only): cited in untouched text alone.
- The description's count of eight open pull requests conflicting in AutomorphicGaloisRepresentationsPartII: it concerns another folder and was not recomputed here.
- The external Lean development the description names as the origin of the section list: not read.

Automatic checks set aside as false positives: the changes in four other roadmap folders were reported as not being supplier additions, but they are this pull request's own revisions of those roadmaps, each with a review of its own.

## Source issues

- none

## For the human reviewers

- Licence: the description says the list of new sections came from a survey of a public Lean development on Hilbert modular forms (a GitHub pull request it links), nothing ported. `Suggested.lean` is unchanged; §1.9's proposed names were not compared with that development.
