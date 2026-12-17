# Review of EntropyAndSourceCoding (pull request #6731 at 6a90e22)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 242 changed lines since `5f5a1c8`. Accepted: the changed passages (the import of the two entropy definitions from Tau Ceti, the `*In Tau Ceti:*` lines of 1.1 and 1.2, the corrected scope sentences, the new supplier contract and the paragraph on prior formalization) were checked against the pinned Tau Ceti, the roadmaps on main and, for a sample, the outside repositories, and no statement is false or unsupported. There are two small corrections (three Layer 1 theorems of `Suggested.lean` are still stated with `sorry` although the pinned Tau Ceti proves them; the relabelling item is slightly more general than the declaration named for it) and two format notes, none blocking. The licences and the credit paragraph on outside libraries are left to the human reviewers.

## C01 — Three theorems of Layer 1 in `Suggested.lean` are stated with `sorry` although the pinned Tau Ceti proves them

The README now records, correctly, that 1.1 and both forms of 1.2 are realised at the pin, but `Suggested.lean` still states `labelEntropy_subLabel_union_add_inter_le`, `mul_labelEntropy_le_sum_labelEntropy_subLabel` and `card_pow_le_prod_card_image_restrict` with `sorry`, and its module docstring says each headline is stated "with `sorry`". As acceptance tests these three ask an implementer for nothing. On a probe copy of the file importing `TauCeti.InformationTheory.LabelEntropy.Shearer` and `TauCeti.MeasureTheory.MeasurableSpace.Restrict`, each closes in one step: the first by `TauCeti.labelEntropy_restrict_union_add_inter_le X S T` with the two fibre hypotheses from `TauCeti.MeasureTheory.measurableSet_preimage_restrict_singleton`; the second by `TauCeti.mul_labelEntropy_le_sum_labelEntropy_restrict … univ F` after rewriting with `TauCeti.labelEntropy_restrict_univ`; the third by `simpa using Finset.card_pow_le_prod_card_image_restrict T univ F hk.ne' …`.

The smallest repair: remove the three restatements from `Suggested.lean` (the README keeps the statements with their `*In Tau Ceti:*` lines) and adjust the docstring's sentence that every headline is stated there. If they are kept because other roadmaps cite the name `labelEntropy_subLabel_union_add_inter_le` (the open roadmap EntropyCountingInGraphs does, in its supplier contracts), say in each docstring that the statement is proved at the pin and by which declaration.

## C02 — The relabelling item of 1.1 is more general than the declaration named for it

The API bullet of 1.1 states relabelling for `f` "injective on the values of `X`", and the new `*In Tau Ceti:*` line names `TauCeti.labelEntropy_comp_of_injective` for it. That declaration (`TauCeti/InformationTheory/LabelEntropy.lean`) assumes `Function.Injective e` on the whole alphabet. The paragraph after the line lists how the pinned forms differ for submodularity only, so a reader takes the bullet as realised as written. Add a clause to that paragraph: relabelling is proved there for `e` injective on all of `A`.

## N01 — Search results and "not yet" in the prior-formalization paragraph will age

"was not found outside" (2.4, 3.2, 3.3) and "does not yet prove" report the state of a search and of the library at one moment; a reader later cannot tell when. Wording that stays true: "the libraries named here do not state …".

## N02 — The outside libraries are named without a version

The commits at which the declarations were read are given only in the pull request description, which does not travel with the README; a file path such as `PaperLib/InformationTheory/Entropy/SourceCoding.lean` may move. One commit hash or date per repository in the paragraph would fix the reference.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Definitions imported: `labelEntropy`, `condLabelEntropy` = Tau Ceti's | pinned bodies read beside the removed copies | both `∑ a, negMulLog (μ.real (X ⁻¹' {a}))`; both `∑ a, ∑ b, p_ab * log (p_b / p_ab)` | identical; no statement changes meaning | none |
| `subLabel X S = fun ω ↦ S.restrict (fun i ↦ X i ω)` (new docstring) | `example … := rfl` on a probe copy | elaborates | true | none |
| 1.1 `*In Tau Ceti:*` and "every finite measure … `S \ T` and `T \ S` have measurable fibres" | pinned signature; fair bit `X₁ = X₂`, `S={1}`, `T={2}` | `[IsFiniteMeasure μ]`, hypotheses `hS`, `hT` on the two differences; `log 2 + 0 ≤ 2 log 2` | sentence true; Lean theorem closes from it | C01 |
| 1.1 relabelling bullet vs `labelEntropy_comp_of_injective` | signature at the pin | pin: `Function.Injective e`; README: injective on the values of `X` | pin is the special case | C02 |
| 1.2 entropy form, "probability measure or the zero measure … `#{j ∈ s | i ∈ F j}`" | pinned signature; `s = univ`, `J = Fin m`; zero measure | `[IsZeroOrProbabilityMeasure μ]`; `k·0 ≤ 0`; with `s = univ` the README form | true; closes from it | C01 |
| 1.2 counting form, "assumes `k ≠ 0`" | `k = 0`, `T = ∅`, one set; cube `{0,1}³` | `0^0 = 1 > 0`; `8² = 64 = 4·4·4`; pin has `hk₀ : k ≠ 0`, README `0 < k` | equivalent hypotheses; true | C01 |
| Supplier contract: `labelEntropy_pair_eq_add`, `_nonneg_le_log_card`, `_pair_of_indepFun` | `#check` at the pin | finite measure + measurable `X`; probability measure + measurable `X`; probability measure, both measurable, `IndepFun` | as the contract says | none |
| Prior formalization 3.1: "typical set here with `ε = δ log 2`" | `H = H₂ log 2` | `2^(−n(H₂+δ)) = exp(−n(H + δ log 2))` | true | none |
| Prior formalization 2.2: nonempty codewords change `L*` "only for a source with one value" | 1 value; ≥ 2 values; 0 values | `L* = 0` here against `1`; with two codewords the empty word is a prefix of the other, never used; both `0` | true | none |
| Prior formalization 3.2 (Stein strong converse, quoted hypotheses) | statement fetched from the repository | `P ≪ Q`, `ε < 1`, `δ > 0`, `∃ N, ∀ n ≥ N, ∀ A`, `Pⁿ`-error `≤ ε → 2^(−n(D+δ)) ≤ Qⁿ(A)` | as described | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, supplier contracts | ProbabilisticAndMetricNumberTheory §5.1a | yes, on main | yes: the two definitions and the targets labelEntropy_pair_eq_add, labelEntropy_nonneg_le_log_card, labelEntropy_pair_of_indepFun | unchanged `*Needs:*` |
| 1.2 | ProbabilisticAndMetricNumberTheory §5.1a | yes, on main | yes: the target labelEntropy_nonneg_le_log_card there gives that the entropy lies between 0 and the logarithm of the size of a nonempty finite alphabet, the bound 1.2 uses | the `*Needs:*` line of 1.2 is unchanged; the entropy of the uniform label is computed in 1.2 itself |
| Scope, supplier contracts | ProbabilisticAndMetricNumberTheory §5.2 | yes, on main | yes: finite mutual information and its nonnegativity | |
| Scope | ClassicalErgodicTheory §4.6 | yes, on main | yes: strong subadditivity and the finite-set Shearer inequality for amenable actions | not a supplier |
| Scope | ClassicalErgodicTheory §4.7 | yes, on main | yes: amenable Shannon–McMillan–Breiman | not a supplier |
| Scope | ArithmeticDynamics §2.7 | yes, on main | yes: Shannon–McMillan–Breiman for a finite partition | not a supplier |
| Scope | MeansMajorizationAndDiscreteInequalities §5.4 | yes, on main | yes: entropy of a vector, Schur-concavity, maximum at the uniform vector | not a supplier |
| Scope | ComparisonSortingAndSelection §1.3 | yes, on main | yes: total cost at least `|A| log₂ |A|` | not a supplier |

- Earlier review: the previous report on this folder was of another pull request (its remark concerned that description); it left no finding and nothing of it applies to this change.
- Library declarations opened at the pin: 12 (`TauCeti/InformationTheory/LabelEntropy.lean`: the two definitions, `labelEntropy_comp_of_injective`, `condLabelEntropy_nonneg`, `condLabelEntropy_pair_le_left`, `labelEntropy_pair_eq_add`, `labelEntropy_nonneg_le_log_card`, `labelEntropy_pair_of_indepFun`, `labelEntropy_restrict_mono`, `labelEntropy_restrict_union_add_inter_le`; `TauCeti/InformationTheory/LabelEntropy/Shearer.lean`: both Shearer forms). `IsPrefixCode`, Fano's inequality and the averaging formula are absent from the pinned tree, as the description says.
- Source locators checked (changed sections 1.1, 1.2 of the sample): 4. Polyanskiy–Wu Theorem 1.6 (printed p. 16) and Theorem 1.8 with (1.18) (p. 18); Galvin Lemma 2.8 (printed p. 5) and Lemma 2.9 (p. 6). The other sampled targets lie in untouched text.
- Outside declarations spot-checked in their repositories: 10 of about 25, in three files (formal-papers `SourceCoding.lean`: 6; kolmogorov-complexity-lean `Huffman.lean`: 3; agentic-information-theory `ErrorExponents.lean`: 1); hypotheses agree with the README's description.
- Record against the merge base: no layer, section or item removed or renumbered; no `*Needs:*` line changed; two Lean definitions removed, both now the pinned library's.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings, nothing else. `#check` of the signatures: the three definitions flagged as losing `[MeasurableSpace Ω]` (`subLabel`, `mergeLabel`, `blockLabel`) do not use it. One-tactic probe: three theorems close (C01).
- Dependency check: `depcheck: 39 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. No file outside the folder changed.
- Overlap check: read ChannelCoding (main and its open revision; consumes 1.3, unchanged here), EntropyCountingInGraphs (open; consumes 1.1 and 1.2 and cites the Lean name of 1.1, see C01), FractionalCoversAndJoinSizeBounds, InformationTheoreticCryptography, AxiomaticCharacterizationsOfEntropy; nothing shared.
- Downstream use: not repeated (a review of a change; no target restated).

Source independence: changed passages only; 6 passages compared with 2 sources (Polyanskiy–Wu at Theorems 1.6 and 1.8, Galvin at Lemmas 2.8 and 2.9) and with the docstrings of the pinned Tau Ceti files, none shared; largest share Gallager, 11 of 21 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Shearer's lemma (Chung, Graham, Frankl, Shearer 1986) drives the entropy counting method surveyed by Galvin (2014); Fano's inequality gives the converse of channel coding (ChannelCoding) and minimax lower bounds (MathematicalStatisticsNonparametric §2.4); Shannon's 1948 source coding theorem is the headline of Layers 2–3. Rests on the README's scope section and Galvin's text.

## Not verifiable

- The outside declarations not opened this round (about 15, in formal-papers `TrimmedCode.lean` and `TypicalSet.lean`, formal-papers-2021, formal-papers-2022, agentic-information-theory `Coding.lean` and `CoverThomas.lean`, kolmogorov-complexity-lean `Kraft.lean`, FujiHaruka/information-theory, atlas-lean, Auto-Bandit-RL-Proof-In-Sleep): their descriptions in the README were read for mathematical consistency only.
- The three "not found outside" claims: an absence in eight repositories was not searched for.
- That kolmogorov-complexity-lean's prefix codes have nonempty codewords: the definition of its `Code.IsPrefixFree` was not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** The README credits eight outside Lean repositories by name and licence (Apache-2.0, one MIT); for facebookresearch/atlas-lean it gives no licence and only a path, name and one-line description (README, Scope, "Prior formalization").
- **Licence.** `IsPrefixCode` in `Suggested.lean` has the same body as formal-papers' `InformationTheory.IsPrefixFreeCode` (Apache-2.0), as the README says; the definition is unchanged from main and is the evident one.
- **Scope.** Whether a roadmap README should carry a survey of formalizations outside Tau Ceti (about 100 lines under Scope and ownership) is a matter of project policy; nothing in it is a dependency.
