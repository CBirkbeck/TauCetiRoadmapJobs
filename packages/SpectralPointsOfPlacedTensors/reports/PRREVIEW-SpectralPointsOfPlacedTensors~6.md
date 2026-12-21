# Review of SpectralPointsOfPlacedTensors (pull request #6836 at ccb2323)
**Verdict:** accepted

**Summary.** Accepted: the previous blocking supplier citation is repaired, and the 20 changed lines introduce no mathematical defect. There are no new small corrections or format notes; the metadata correction remains deferred. The previous questions for human reviewers about formalisation reuse and the generated merge order remain.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: README line 260 now cites “BilinearComplexityAndBorderRank §§2.1 … and 2.3”; both sections exist on main and supply the approximate decompositions and W used here.
- C01 — not repaired: deferred (D01).
- C02 — repaired: README lines 34, 489 and 770 now identify OAI26lib's supply definitions and modular crossing comparison as context, with their files and different settings.
- C03 — repaired: README line 816 matches ArithmeticTensorPrices' supplier list, including grouping, labels, restriction calculus and the four-point criterion.
- N01 — repaired: README line 148 includes AsymptoticSpectra §3.2; line 892 distinguishes the self-contained coordinate calculation in the Check of 3.2 from the use of the supplier's theorem in 3.4.
- N02 — repaired: README line 61 attributes `Nat.unaryCast` to Mathlib and identifies Tau Ceti's `TauCeti.CoordTensor.coeff_unaryCast`; line 870 lists that declaration.
- N03 — repaired: the Units convention, README line 26, now writes “AsymptoticSpectra §§1.1 … and 3.3”.

## Verified sound

| statement | instances tried | left side computed | right side computed | result | change |
|---|---|---|---|---|---|
| 1.1 flattening under grouping | E₁₃(2), group parties 2 and 3 | rank across {1} = 2 | grouped matrix = I₂, rank 2 | agrees | dependency repaired |
| 1.2 unit-tensor identification | q = 2, two parties; singleton | diagonal entries 1, off-diagonal 0; singleton (1,1) | unary cast gives I₂; singleton rank 1 | agrees | library attribution repaired |
| 3.2 Check; 3.4 border-rank bound | W over ℚ, 𝔽₂, 𝔽₃; flattening spectral point | rows (1,0,0,0), (0,1,1,0); minor 1, hence F(W)=2 | two-term degeneration gives border rank ≤2; flattening gives ≥2 | 2 ≤ 2 | R01 repaired; Check self-contained |
| 6.1 supplies | one wire, d=3, q=4; q=1; rank-one tensor | wire cost 3·log₂4=6; q=1 cost 0; empty system cost 0 | exact budgets 6, 0, 0; one summand has 1=2⁰ | agrees | source context added |
| 9.2 four-point inequality | cuts {1,3}, {1,2}, {1} | crossing sums 0, 2, 1 | other sums (2,2), (0,2), (1,1); maxima 2, 2, 1 | inequalities hold | source context added |

The rows for untouched statements stand as in the previous review of 811058e.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Units | AsymptoticSpectra §1.1 | yes, main | yes | asymptotic factors 2^f(n) |
| Units; 1.2 | AsymptoticSpectra §3.3 | yes, main | yes | binary exponent convention and `mmTensor` |
| 1.1; 1.2 | AsymptoticSpectra §3.1 | yes, main | yes | coordinate tensors and restriction |
| 1.1; Layer 1 Dependencies | AsymptoticSpectra §3.2 | yes, main | yes | flattening ranks; proper nonempty cuts for spectral points |
| 3.4 | BilinearComplexityAndBorderRank §2.1 | yes, main | yes | approximate decompositions, nonempty party type |
| 3.4 | BilinearComplexityAndBorderRank §2.2 | yes, main | yes | flattening lower bound, including empty/full cuts |
| 3.4; supplier list | BilinearComplexityAndBorderRank §2.3 | yes, main | yes | W has rank 3 and border rank 2 over every field |

- Source checks: OAI26 §2.2, printed pp. 7–8; OAI26lib Tensor/Price.lean (`Wires`, `cost`, `Supply`, `ShortSupply`, `TP`, `Width`) and Tensor/Tropical/Crossing.lean (`Square.tx`, `sides`, `boundary_of_mem`); the latter assumes `PriceGeometry` and concerns modular transactions, as the qualified attribution permits.
- Pinned declarations opened: Mathlib/Data/Nat/Cast/Defs.lean:34 (`Nat.unaryCast`); TauCeti/LinearAlgebra/CoordTensor/Basic.lean:193 (`coeff_unaryCast`), whose empty-party value is r and whose nonempty-party values are diagonal indicators.
- Consumer check: all 13 entries in ArithmeticTensorPrices' SpectralPointsOfPlacedTensors supplier list, README lines 959–971, match the revised downstream paragraph.
- Lean: targeted build and direct elaboration both exit 0 with nine `sorry` warnings only; the scratch `#check @name` probe for all 22 declarations also exits 0. Signatures are unchanged and agree with the README; `pad` needs no field operations. The previous one-tactic results stand because Suggested.lean is unchanged.
- Dependency check: `depcheck: 63 roadmaps, 227 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against 5dcdba30f67e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Automatic checks: all passed at ccb2323, including the targeted build, dependency, section and supplier-gap checks; no failed check was set aside. The outside-folder diff is empty and the worktree remains unchanged.
- Pull-request text: the title, roadmap-summary block and prose still describe the new folder, seven headline bullets, four suppliers and consumers accurately; no target, layer or Lean declaration changed in this revision.

Overlap check: read AsymptoticSpectra, BilinearComplexityAndBorderRank and ArithmeticTensorPrices on main; ArithmeticTensorPrices at #5447, #7134 and #7654; ArithmeticTensorPricesPartII at #6991; PlanarPricesInPositiveCharacteristic at #7654. Coordinate tensors, flattenings and matrix multiplication belong to AsymptoticSpectra; border rank and W to BilinearComplexityAndBorderRank/Tau Ceti; supplies and the spectral crossing criterion belong here and are consumed by the arithmetic and planar roadmaps. No ownership changes in this diff.

Source independence: changed passages only — three changed attribution passages compared with OAI26lib (two files), plus the affected label description with OAI26 §2.2; four passages, two sources, no copied expression beyond mathematical terminology. Largest share OAI26, 32 of 67 source-key mentions. No layer was added, removed or reordered; the previous independent-arrangement comparison stands.

Research link: Layers 2–3 sharpen Strassen's spectral theorem (Strassen 1987, 1988; Fritz 2021) and the Zariski-closure theorem of Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam (2025); Layers 4–8 state the price laws and the first-intrinsic-volume theorem of OpenAI (2026, unrefereed), which its arithmetic tensor geometry preprints build on. Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics for prices, the shared-bit and five laws, the upper price and the crossing criterion (OAI26; openai/math Tensor/Price.lean, Tropical/Crossing.lean). Field: mathematics. Strict comparison, border restriction: Str87, Str88 (J. reine angew. Math., GDZ scans), Fri21, CHNVZ25 (arXiv). No author matches CBirkbeck.

## Not verifiable

- The OpenAI repository's licence was not assessed; the unchanged source limitations recorded at 811058e remain outside this incremental review. No changed passage remains unverified.

## Source issues

- none

## For the human reviewers

- Formalisation: `HasExactSupply`, `HasShortSupply`, `upperPrice` and `IsWidth` have the statement shape of `Supply`, `ShortSupply`, `TP` and `Width` in openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Price.lean; names, carriers and field differ. The repository's licence was not read.
- Formalisation: the five hypotheses of `eq_firstIntrinsicVolume` correspond to the five fields of `DiagonalPriceLawsOn` in openai/math, lean/OAI/LinearAlgebra/SpectralBooks/EuclideanPrice.lean (README 8.3 names the file as context); names and binders differ.
- Merge order: the generated depends-on block makes this pull request wait for L1MetricsAndTheCutCone, InjectiveMetricSpacesAndTightSpans and HyperbolicGroups, which README line 840 names only as supplying nothing, while ArithmeticTensorPrices on main already cites this roadmap.
