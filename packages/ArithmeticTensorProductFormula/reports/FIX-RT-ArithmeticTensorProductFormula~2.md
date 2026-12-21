# FIX-RT-ArithmeticTensorProductFormula~2

This repair answers the red-team reviews RT-ArithmeticTensorProductFormula~2a and ~2b. Both accept the roadmap and raise no finding. Review a lists one small correction (C01) and three format notes (N01–N03). Review b lists two small corrections (C01, C02) and two format notes (N01, N02). Two pairs overlap: a/C01 = b/C01, and a/N03 = b/N01. Each pair is settled once below.

I verified every item and applied all of them; none is disputed.

Files changed:
- `packages/ArithmeticTensorProductFormula/README.md`;
- `packages/ArithmeticTensorProductFormula/Suggested.lean`: the module docstring only (a/N01 pattern). No declaration changed.

`metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the units under `additions/` are unchanged.

## RT-ArithmeticTensorProductFormula~2a/C01, RT-ArithmeticTensorProductFormula~2b/C01 (small correction) — applied

Verified: `Suggested.lean` states `measure_eq_of_integral_hinge_eq` (11.5(7)), and the Scope's paragraph "Lean statements" did not list it.

Change, in that paragraph: "9.5(f) and (h), 11.5(6), 12.1 and 13.1" → "9.5(f) and (h), 11.5(6) and (7), 12.1 and 13.1".

The module docstring of `Suggested.lean` already lists both 11.5 theorems.

## RT-ArithmeticTensorProductFormula~2b/C02 (small correction) — applied

Verified: OnlineConvexOptimization §3.2 on main writes its formula with a learning rate η and losses g; at η = 0 the minimum is −log|ι|.

Change, in 7.4(m): "at θ = 0" → "at learning rate η = 0, where the minimum of Σ_i q_i·ln q_i over the probability vectors q on I is −ln|I|". No other θ refers to it.

## RT-ArithmeticTensorProductFormula~2a/N01 (format note) — applied

Each bare section sign that means another roadmap now names it:
- route of 2.4: "§8.4's law", "§9.2(c)" → "the law of ArithmeticTensorPrices §8.4", "ArithmeticTensorPrices §9.2(c)";
- 2.5: "its §8.6";
- Scope: "its §8.6", and also "of §1.1" (SpectralPointsOfPlacedTensors);
- route of 7.4: "§8.7 there" (pattern);
- the `Suggested.lean` docstring: "its … 1.1", "its … 8.6".

## RT-ArithmeticTensorProductFormula~2a/N02 (format note) — applied

Verified: Layers 10 and 11 label definitions by letters and statements by numbers; every other layer uses one series.

Change, in the Conventions: "Each layer keeps one series of clause labels" → "… each is unique within its layer; Layers 10 and 11 label their definitions by letters and their statements by numbers".

## RT-ArithmeticTensorProductFormula~2a/N03, RT-ArithmeticTensorProductFormula~2b/N01 (format note) — applied

Verified in the extraction: "One row and one tap" is on printed page 179 (OAI26RHE line 9193), and "Mask comparison" on page 182 (line 9356).

The References bullet now reads: "3.57 (p. 178) with the paragraph "One row and one tap" after it (p. 179), 3.60 (p. 181), and 3.61 with the paragraph "Mask comparison" (p. 182)".

## RT-ArithmeticTensorProductFormula~2b/N02 (format note) — applied

Verified: leg valuations and weighted type-class values are GaussianModelsFromPlanarPrices §§7.1–7.2; its Part II evaluates them at encoded tensors.

Change, in the Scope: "of the planar-prices family" → "of GaussianModelsFromPlanarPrices, which its continuation GaussianModelsFromPlanarPricesPartII evaluates at encoded tensors"; "Neither supplies the other" → "Neither notion is built from the other", so no supplier edge is read.

## Checks

- **Elaboration.** I ran `lake env lean packages/ArithmeticTensorProductFormula/Suggested.lean` from the content checkout. It exits 0 in 6 s. Its only output is ten warnings "declaration uses `sorry`", at lines 92, 102, 393, 406, 534, 543, 556, 568, 587 and 626, which are the ten theorems. No `TauCeti.*` object file needed building.
- **Signatures.** I elaborated a scratch copy of `Suggested.lean` with `#check @name` appended for all 60 declarations. It exits 0, with no error. The normalised output is byte-identical (18510 bytes) to the elaborated types recorded in `signatures.md`. No binder changed, since only the module docstring was edited. I also read the three declarations flagged there as possibly losing a section binder (`pad`, `groupAlong`, `toBits`). None of them needs `[Field K]`, as the reviews also note.
- **Dependency check:**

```text
depcheck: 70 roadmaps, 256 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. The counts are the same as before the round, so naming GaussianModelsFromPlanarPrices in the Scope (b/N02) added no edge.

- **Section check:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 23bf05930741 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Citation leads** (`roadmaps resolve`, against main d7ab323). It lists ArithmeticTensorPrices §§8.6 and 8.7 and MeanWidthAndCauchyFormulas §3.4. These are this package's own units, and their ids are still free on main. It finds no unresolved Lean name of this roadmap. The worker's earlier lead `Tariff.vecNorm` is this roadmap's own declaration (`Suggested.lean` line 143, in the namespace `Tariff`).
- **Sources.** No new source. The two OAI26RHE paragraphs were already in `sources.toml`. No `needs-references.toml` was written.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.4(m), third statement, as the case η = 0 of OnlineConvexOptimization §3.2 | ι = I = {1, 2}; p = (1/3, 2/3); p uniform; \|I\| = 1 | at η = 0, entropicObjective(q) = Σ q ln q, minimised by the uniform q at −ln 2 = −0.693147; for p = (1/3, 2/3): −Σ p ln p = 0.366204 + 0.270310 = 0.636514 ≤ 0.693147; uniform p: equality; \|I\| = 1: 0 ≤ 0. The supplier asks ι nonempty, which a probability vector forces | true | citation reworded |
| Conventions, clause labels | every label of the 13 layers, by a scan of line-initial labels | Layer 6: (1)–(5); Layer 8: (1)–(3); Layer 10: (a), (b), (1)–(4); Layer 11: (a)–(d), (6), (7), (1)–(5); all other layers letters only; no label repeats within a layer (11.5's second "(7)" opens the remark "(7) is a general fact", not a clause) | exact | sentence |
| route of 2.4, laws (5) and (6) | ArithmeticTensorPrices on main 23bf059 | §8.4 has the exact direct-sum law F(ΣT_i) = soft_(W(S))(F(T_i)) on block families; §9.2(c) bounds a leg move by W({a, b})·log₂ q | the cited sections state what is used | names added |
| 2.5 remark, ArithmeticTensorPrices §8.6 | the unit `archimedean-local-prices` | archimedean local prices for every absolute value, scale and width function on every set of sites | as stated | name added |
| route of 7.4, ArithmeticTensorPrices §8.7 | the unit `soft-maxima-large-width-countable` | (a) and (b) in bits; c_i/ln 2 gives 2^((c_i/ln 2)/w) = e^(c_i/w) | as stated | name added |
| Scope: grouping of legs of SpectralPointsOfPlacedTensors §1.1 | the open head of SpectralPointsOfPlacedTensors | its §1.1 defines grouping of legs; this roadmap's own 1.1 is the Gaussian width, which the bare "§1.1" could have meant | the reading is now unambiguous | name added |
| Scope: weighted type-class values of GaussianModelsFromPlanarPrices | its design §7.2; GaussianModelsFromPlanarPricesPartII at its open head, 8.1 | Ψ_φ(T, wt) = sup over n ≥ 1 and τ of (val(T^⊗n\|τ) + wt·τ)/n; on a type class τ the total weight wt·τ is constant, so "tensor powers cut to sets of constant total weight" holds; Part II evaluates Ψ at encoded tensors T_(s,j) | true | names added |
| References, OAI26RHE | extraction pages 179 and 182 | the running heads read 179 and 182, the paragraphs start at lines 9193 and 9356 | correct | entries added |

## Beyond the filed text

- The Scope names GaussianModelsFromPlanarPrices and GaussianModelsFromPlanarPricesPartII in its comparison of scored prices with weighted type-class values (b/N02). This is a comparison, not a supply.
- The References list the two OAI26RHE paragraphs already cited in 11.5 and 11.6.

## Notes for the maintainer

- GaussianModelsFromPlanarPrices stands later in the merge order than this roadmap. The Scope names it only in a comparison, and I worded the sentence so that the dependency check reads no supplier edge from it. The edge count stays at 256.
- No name or id that another roadmap cites changed. The ids of the three units (ArithmeticTensorPrices §§8.6 and 8.7, MeanWidthAndCauchyFormulas §3.4) are unchanged and still free on main at d7ab323.
- The questions each review lists for the human reviewers (licence, arrangement, unrefereed sources, the owner of 11.5(7)) are unchanged by this round.

## Filed text

| filed section | where in the roadmap | disposition |
|---|---|---|
| §2 | routes of 2.4 and 2.5 | same statements; ArithmeticTensorPrices is now named at §§8.4, 9.2(c) and 8.6 |
| §7 | 7.4(m) | same statement. The filed Needs apply the Gibbs formula "at θ = 0", θ being its loss vector. The README now writes that case in the supplier's own notation, η = 0 |

No other filed section was touched.
