# FIX-RT-LogVolumesOfLabelledMatricesAndTheirModels~1

Two red-team reviews were settled:
- `RT-LogVolumesOfLabelledMatricesAndTheirModels~1a`: accepted, no finding, corrections C01–C04, notes N01–N04.
- `RT-LogVolumesOfLabelledMatricesAndTheirModels~1b`: needs changes, findings F01 and F02 (both P2), corrections C01–C03, notes N01–N02.

The two findings are true and are repaired. ~1a/C01 is the same point as ~1b/F01 and is settled with it. Every other correction and note was applied, or needed no edit; each has its own section below.

Files changed: `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md` and `packages/LogVolumesOfLabelledMatricesAndTheirModels/Suggested.lean` (docstrings only, no signature changed). Unchanged: `metadata.toml`, `sources.toml`, `design/plan.json` (gaps stay `[]`) and `additions.json` (stays `{"additions": []}`). The new citation is of ArithmeticTensorPrices, which is on main, so no supplier addition was needed.

The "For the human reviewers" sections of both reviews (scope, licence) list no finding, and nothing was changed because of them.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~1a/C01, RT-LogVolumesOfLabelledMatricesAndTheirModels~1b/F01 (P2) — applied

**Verified.** ArithmeticTensorPrices is on main, and its §2.1 states:
- for x ∈ K^×, Σ_v n_v·log₂|x|_v = 0;
- for a nonzero algebraic integer x and a finite set s of finite places, Σ_(v∈s) n_v·log₂|x|_v ≥ −Σ_(w|∞) n_w·log₂|x|_w;
- with n_v = [K_v : ℚ_p]/[K : ℚ], and n_v·log₂|x|_v = log₂ `TauCeti.GlobalNumberFields.normAbs` v x (its Conventions).

At the pin, `TauCeti.GlobalNumberFields.Place K` is `HeightOneSpectrum (𝓞 K) ⊕ InfinitePlace K` (`NumberTheory/NumberField/Global/Places/Basic.lean`, line 89). So the finite places are exactly the primes 𝔭.

At the place of 𝔭:
- `normAbs_inl` gives `adicAbv`^(1/d);
- `adicAbv_def` (Mathlib `NumberTheory/NumberField/Completion/FinitePlace.lean`, line 138) is N𝔭^(`WithZero.log` v(z)), that is N𝔭^(−ord_𝔭(z));
- so n_v·log|z|_v = −w_𝔭·ord_𝔭(z).

At infinity, `normAbs_inr` gives w(z)^(mult w/d), and `InfinitePlace.prod_eq_abs_norm` turns the sum into log abs(N(z))/d.

So the first inequality of 5.4 is §2.1's inequality multiplied by −log 2. The equality clause is §2.1's product formula, because the primes off P have order 0. ~1a/C01 is right as well: the house bound is not in §2.1.

**Old → new.** 5.4 now opens with what ArithmeticTensorPrices §2.1 states and has two targets:
- (a) the dictionary;
- (b) the old statement, with a sentence saying that its first inequality and equality are §2.1 read through (a), while the house bound is this roadmap's.

The route adds the proof of (a) and the §2.1 route, and keeps the Mathlib-only route. The Check *An equivalent form* became *The dictionary, computed*, a witness that also shows the wrong sign fails.

**Pattern.** Everything else that described 5.4 or ArithmeticTensorPrices now says the same:
- Needs of 5.4: `ArithmeticTensorPrices §2.1`, `adicAbv`, `adicAbv_def`, Tau Ceti `Place`, `normAbs`, `normAbs_inl`, `normAbs_inr` and `Valuation.ord` added; §5.1 dropped (~1b/C03).
- Layer 5 Dependencies.
- Summary: the headline is retitled "in weights and orders" and says whose inequality it is.
- Conventions, Formal statements.
- Scope: "owns" now lists the dictionary, the form in weights and orders, and the house bound. ArithmeticTensorPrices moved from Neighbours to "Stated elsewhere and used here".
- Contracts: From ArithmeticTensorPrices now reads "used in 5.4(b)"; From Tau Ceti gains the places file; From Mathlib gains `adicAbv`.
- `Suggested.lean`: the module docstring and the docstring of `sum_primeWeight_mul_primeOrder_le`.

The 7.2 Check ("the conclusion is the inequality of 5.4") is still true and was not changed.

**Ownership.** I searched the roadmaps on main and the open heads (`roadmaps grep 'normAbs_inl|adicAbv_def|normalizedAbsValue_inl_algebraMap'`). No roadmap states the finite-place dictionary in weights and orders as a target. DiophantineApproximationAndTranscendence 2.5 has only the adapter n_v·log₂|x|_v = log₂ `normAbs`, which §2.1 already uses. So (a) is this roadmap's.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | ArithmeticTensorPrices §2.1 | yes, on main | yes | the product formula and the inequality for nonzero algebraic integers over finite sets of finite places, with n_v and log₂; the adapter to `normAbs` is in its Conventions |

## RT-LogVolumesOfLabelledMatricesAndTheirModels~1b/F02 (P2) — applied

**Verified.** The source is LSABC26, New/Model/Gaussian/Profile/Frame.lean, docstring of `frame` (LSABC26 lines 69–73 of the worker's extraction of that file):
- its sentence "Two labels need not lie in one frame" is the Check's title, word for word;
- the Check then follows its clauses in order: three bits, one profile knows a bit and the other the majority, "same partition or independent", "agree with probability 3/4".

The Summary sentence on independence is within two words of the header of Lib/Probability/Independent.lean (LSABC26 lines 14–16 of that extraction). Its sentence on uniformity also follows that header closely ("fibres of equal size").

**Old → new.**
- The 4.2 Check is rewritten by counting, under the new title *Labels without a common frame*:
  - the majority m is balanced on Ω_({0,1,2}), so g·ω(0) = m (2.1(c));
  - a common frame k would force ξ = 1_A and η = 1_B (3.1(a));
  - counted on Ω_J (1.2(c)), the classes then meet in halves or quarters, but ω(0) and m meet in 3, 1, 1, 3 of 8.
- The Summary sentences are reworded.
- The first Check of 4.2 drops its echo of "It does not determine g".
- The source line now says that the Checks rework the docstring's examples.

**Recomputed.** The majority is 0 on 000, 001, 010, 100. With ω(0) = 0, m is 0 on {000, 001, 010} and 1 on {011}; with ω(0) = 1, m is 0 on {100} and 1 on {101, 110, 111}.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~1a/C02 (small correction) — applied

Old → new: 4.1(c) was a "Prove" item. It is now a sentence after the definition of the order: "So, by the definitions, a matrix … is label-increasing … if and only if …". In the route, "(b), (c) from the definitions" became "(b) from the definitions".

No consumer is affected. Every `§4.1(c)` in LogVolumesOfLabelledMatricesAndTheirModelsPartII cites LatticeSystemsAtAPlaceAndIntegralStructures or DimensionModulesAndDefinableSubspaces, and its citations of this roadmap name only §4.1, §4.1(a) and §4.1(b), which are unchanged.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~1a/C03 (small correction) — applied

Old → new:
- Layer 3 Examples: "on the binary alphabet with three coordinates" → "on the coordinates 0, 1, 2 of the binary alphabet".
- 3.1 Check *The coin*: "One coordinate n of size 2" → "A coordinate n of size 2 of any alphabet".

Pattern: two other Checks name one coordinate, the 2.3 Check (an alphabet with a single coordinate of size 2) and the 2.6 Check (one coordinate of size 8). Both mean an alphabet with that single coordinate and are true as written, so they were left as they are.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~1a/C04 (small correction) — applied

No edit was needed. The letters of 6.2 are unchanged: (a) is the line lemma and (b) is raising. The wrong citation is in the consumer, LogVolumesOfLabelledMatricesAndTheirModelsPartII. It cites §6.2(b) as the line lemma in its supplier contracts and in the route of its §9.2(a); both should read §6.2(a). This is listed for the maintainer below.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~1a/N01, RT-LogVolumesOfLabelledMatricesAndTheirModels~1b/C02 (small correction) — applied

Old → new: "(planned)" was dropped after both consumers in Downstream consumers, and "planned for LogVolumesOfLabelledMatricesAndTheirModelsPartII" became "belong to LogVolumesOfLabelledMatricesAndTheirModelsPartII" under "Outside this roadmap".

~1b/C02 would keep "(planned)" for PrimePowerFiltrationSystems. I followed ~1a/N01 instead: the bullet describes that roadmap's subject and stays true without a status word, and dropping it keeps the text timeless.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~1a/N02, RT-LogVolumesOfLabelledMatricesAndTheirModels~1b/C03 (small correction) — applied

Old → new:
- The needs line of 5.3 gains Tau Ceti `Valuation.ord_pow`, which its text names among the input laws.
- The needs line of 5.4 drops §5.1, which neither its statement nor any route uses, and the Layer 5 Dependencies drop "5.1" for 5.4 too.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~1a/N03 (format note) — applied

Verified at the pin:
- `uniformOn s = Measure.count[|s]` (`Probability/UniformOn.lean`, line 60);
- `cond s = (μ s)⁻¹ • μ.restrict s` (`Probability/ConditionalProbability.lean`, line 75);
- so on an infinite discrete type `uniformOn univ` is 0.

A variable h∘(·)|_I is measurable, since Ω_I is countable with measurable singletons, so its law is a probability measure. Old → new: the docstring of `Alphabet.isCountingUniform_iff` now says that `Finite α` follows from the other two conjuncts, and why. The statement is unchanged.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~1a/N04 (format note) — applied

Old → new: "the σ-algebras of the values are any discrete ones (Mathlib `DiscreteMeasurableSpace`)" → "the σ-algebras of the values are the discrete σ-algebra, through Mathlib `DiscreteMeasurableSpace`".

## RT-LogVolumesOfLabelledMatricesAndTheirModels~1b/C01 (small correction) — applied

Verified. At its head, DimensionModulesAndDefinableSubspacesPartII states `LogVolumeFunction.exists_realisation` in its companion file, with universes `CalculusData.{u, max u v 1}`. This roadmap's statement is that theorem at T = labels and G = `Multiplicative ℝ × S`, with d the real part; (C2) moves labels relationally.

Old → new: the realisation is now attributed to DimensionModulesAndDefinableSubspacesPartII in three places, each saying that its hypothesis is 3.4(b), 6.2(b) and (C2):
- the docstring of `ConvexLogVolumeFunction.exists_realisation`;
- the module docstring;
- the Formal statements bullet.

In the Summary, the sentence on DimensionModulesAndDefinableSubspacesPartII now says that it provides "the realisation theorem that the last headline applies to f".

## RT-LogVolumesOfLabelledMatricesAndTheirModels~1b/N01 (format note) — applied

No change, as the note asks. The citations of the four suppliers that are not on main keep the bare form on the needs lines. That is the form the section check accepts while they are open (the FIX-PKG~2 report records this). The signs are to be restored when those suppliers reach main. The one new supplier citation, ArithmeticTensorPrices on main, carries its sign (`ArithmeticTensorPrices §2.1`).

## RT-LogVolumesOfLabelledMatricesAndTheirModels~1b/N02 (format note) — applied

No change. The note asks none: the licence class is recorded by the sources service, and the note is listed for the human reviewers.

## Adversarial pass on new and changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.4(a), finite place | ℚ(i), 𝔭 = (1 + i), z = 1 + i; ℚ, 𝔭 = (2), z = 12; z = 3/4 at (2) | n_v = ef/d = 1, abs(1 + i)_v = 2^(−1/2), n_v·log = −(log 2)/2 = −(log 2/2)·1; at (2) over ℚ, abs(12)_2 = 1/4, log = −2·log 2 = −w·ord; abs(3/4)_2 = 4, log 4 = 2·log 2 = −(log 2)·(−2) | true | new target |
| 5.4(a), infinite places | ℚ(i), z = 1 + i; ℚ(√2), z = 1 + √2 | one complex place, mult 2: (2/2)·log √2 = (log 2)/2 = log 2/2; two real places, n_w = 1/2: (1/2)·(log(1 + √2) + log(√2 − 1)) = 0 = log abs(−1)/2 | true | new target |
| 5.4(a), wrong sign | ℚ(i), 1 + i, dictionary with +w·ord | (log 2)/2 + (log 2)/2 = log 2 ≠ 0 in the product formula | excluded | Check added |
| 5.4(b) via ArithmeticTensorPrices §2.1 | 12 over ℚ, P = {(2), (3)}; P = {(2)} | §2.1: (−2 − log₂3) ≥ −log₂12, equality; ×(−log 2): 2·log 2 + log 3 ≤ log 12, equal; P = {(2)}: 2·log 2 < log 12 | true; equality needs every prime of positive order in P | none |
| 5.4(b) equality via product formula | z = 1 + √2 (unit), P = ∅ | all ord 0; formula: 0 + 0 = 0 and log abs(N)/2 = 0 | true | none |
| Check *The dictionary, computed* | as in the first two rows | −1/2 and 1/2 in log₂, as in the Checks of ArithmeticTensorPrices §2.1; −(log 2)/2·(−1/log 2) = 1/2 | true | new |
| 4.1 remark (old (c)) | (1) from ((x, 0)) to ((x, 1)); to ((zero, 1)) | x = x and 0 ≤ 1: yes; x ≠ zero: no, as the Checks of 4.1 say | true by unfolding | moved out of "Prove" |
| 4.2 Check *Labels without a common frame* | majority on Ω_({0,1,2}); A = B; A ≠ B | fibres of m: 4, 4; A = B: halves 1/2, 0, 0, 1/2; A ≠ B: 1/4 each; actual 3/8, 1/8, 1/8, 3/8 | true; neither pattern | rewritten |
| 4.2 Check, step ξ = 1_A | x_ξ ⊥ for t ≤ 0, two classes on (0, 1], ⊤ after | 3.1(a): ⊥ at t ≤ 0 iff ξ ≥ 0; 2^#{n : ξ_n ≥ t} = 2 on (0, 1]; none above 1, so ξ = 1_A | true | none |
| Summary, uniform/independent sentences | ω(0) against ω(0)·ω(1); (ω(0), ω(0)) | fibres 2, 2 against 3, 1; (ω(0), ω(0)) is not uniform, so ω(0) is not independent of itself, as 2.2 says | true; agrees with 2.1, 2.2 | reworded |
| Docstring remark on `Finite α` | α = ℕ, E constant 0 | law = Dirac at 0, a probability measure; uniformOn univ on ℕ = (∞)⁻¹·count = 0; not equal, so RHS false, and E is not uniform (α infinite) | true | remark added |
| Realisation docstring sentence | J₀, d(c, φ) = c at v = (1) | J₀((1), (φ x, β + c)) = β + c = J₀((1), (x, β)) + 1·c | true; d = −c fails (Check of 8.3) | sentence added |

## Checks run

**Elaboration.** I ran `lake env lean packages/LogVolumesOfLabelledMatricesAndTheirModels/Suggested.lean` from the content checkout. Exit 0, with nine `declaration uses 'sorry'` warnings at lines 327, 337, 355, 363, 373, 425, 497, 536 and 551, the same nine theorems as before. There were no errors and no other warnings.

**Signatures.** I copied `Suggested.lean` to a scratch file, appended `#check @…` for all 9 theorems and 17 definitions, and elaborated it once. Each elaborated type equals the one before this round (only docstrings changed) and matches its README statement. No binder was lost: the section variables `A`, `O` and `τ` are mentioned in every type that uses them. Nothing changed.

**Dependency check.** Output:

```text
depcheck: 60 roadmaps, 217 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The new edge goes to ArithmeticTensorPrices, which is on main and earlier in the merge order.

**Needs of the sections.** Output:

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Further local checks.**
- Full gate on a scratch copy of the three package files: every check 0 except `git=1`. That failure is an artefact of the scratch copy, which is not a git repository. The gate's own section check is skipped there because the scratch tree has no script.
- The worker's citation-sign check (`depgraph.sign_problems`), run on the whole README and on the changed lines: 0 problems.

## For the maintainer

- **Consumer citation to correct.** LogVolumesOfLabelledMatricesAndTheirModelsPartII cites `LogVolumesOfLabelledMatricesAndTheirModels §6.2(b)` for the line lemma (F(t·w) ≤ t·γ implies additivity along w), in its supplier contracts and in the route of its §9.2(a). Here that lemma is 6.2(a), and 6.2(b) is raising. Both the open head and the board design of that roadmap carry the citation. It should be corrected there; the letters of 6.2 here are kept.
- **Changes consumers may cite.**
  - 5.4 now has clauses (a), the dictionary, and (b), the inequality. No other roadmap cites 5.4.
  - 4.1 no longer has a clause (c). No roadmap cites this roadmap's 4.1(c).
  - No Lean name changed.
- **New supplier.** This roadmap now names ArithmeticTensorPrices §2.1 as a supplier, on its needs line and in its contracts. ArithmeticTensorPrices is on main, so the merge order is not affected.
- **Ownership against open pull requests** was checked for the new dictionary with `roadmaps grep` over the open heads and main. No other owner was found.
