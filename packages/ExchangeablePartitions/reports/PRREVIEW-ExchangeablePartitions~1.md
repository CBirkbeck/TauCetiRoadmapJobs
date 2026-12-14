# Review of ExchangeablePartitions (pull request #6201 at 3e5603e)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, unsupported or unowned; every Check was recomputed and agrees, the three supplier roadmaps state what is used, and the Lean file elaborates with `sorry` as its only warning. There are three small corrections and four format notes, none blocking. Bertoin's book could not be read, so its six locators are unverified, and a human should look at the link to Pitman's book, which points at a copy on another person's course page.

## C01 — The link for Pitman's book goes to a copy on another person's course page, and the README does not say which version its numbers and pages are those of

The reference [P] (line 973) links a PDF under another author's course directory at Berkeley. A reader who instead opens the copy on Pitman's own page (the Berkeley technical report 621) finds the same results under other numbers: there Kingman's representation is Theorem 10, its continuity Theorem 11, the two-parameter theorem Theorem 25, the GEM and Poisson–Dirichlet definition Definition 26, and the equations are numbered (114), (125), (155) and so on, on other pages. The statements themselves agree with the README in each case (addition rule, Kingman's representation, continuity, the seating plan with `0 ≤ α < 1`, `θ > −α`, the EPPF, the Ewens formula as Exercise 7 of §2.2, the independent Bernoulli new-block indicators at `α = 0`, and beta factors `Beta(1 − α, θ + iα)` with `i ≥ 1`).

Would you link the publisher's record (Lecture Notes in Mathematics 1875, Springer) or the author's own copy, and add a clause saying that theorem, equation and page numbers are those of the published volume.

## C02 — `Finpartition.congr` is not in the pinned Mathlib, so the convention the README tells the reader to use cannot be looked up there

Under "Related formal work" (line 883) the README says "For finite relabelling use the convention of `Finpartition.congr`" and links Mathlib revision `32104b064`. The Mathlib pinned by this repository is `9a422c5`, and its `Mathlib/Order/Partition/Finpartition.lean` has no `congr` (a `#check @Finpartition.congr` against the pin reports an unknown constant; the file has `Finpartition.map` along an order isomorphism instead). An implementer who works at the pin finds nothing under that name.

The smallest change is one clause saying that the declaration is in a later Mathlib than the pinned one, or stating the convention in words alone (parts are transported forward along the equivalence, so the pullback of §1.1 is transport along the inverse), which the paragraph already does.

## C03 — `finite_partN` follows from one library lemma, so as a target it asks an implementer for nothing

On a copy of the file, `exact Finite.of_injective (fun p : PartN n => p.r) (fun _ _ h => Setoid.ext_iff.mpr (by simp [h]))` closes `finite_partN`. The other statements tried with one tactic (`measurableSpace_eq` and `card_sizes` with `simp`, `measurable_rankMass` with `fun_prop`) did not close; the rest were judged by reading. If it is kept as a helper for the `Nat.card` in `card_sizes`, a word in its docstring saying so would do; otherwise the sentence of §1.1 ("Prove that the latter is finite") already records it.

## N01 — The README writes its mathematics in TeX (`$…$`, `$$…$$`, `\frac`, `\sum`, `\mathbb`), about 940 places, where the house style is Unicode with ASCII in code spans

Displays such as the EPPF of §3.1 or the split law of §5.3 would become indented code blocks. One side effect is visible in the source of §2.1 and §3.1, where a code span inside a formula sentence is read by TeX-aware tools as part of the formula.

## N02 — `Suggested.lean` imports another roadmap's file (`TauCetiRoadmap.MarkovBranchingTrees.Suggested`) rather than only pinned library modules

The four Layer 5 headline statements are written on `Tree`, `Split`, `IsFamily`, `labelled`, `rootBlocks`, `deletedSplit` and `SamplingConsistent` of that file, which are definitions of a roadmap on main and not of Tau Ceti at the pin. The module docstring says so, which is the important part; the convention for the acceptance file is to import `Mathlib.*` and `TauCeti.*` modules only and to name in the docstring the headlines whose carriers the pins lack. Would you either keep the import and say in the docstring that Layer 5 is statable only against that roadmap's definitions, or name the Layer 5 theorems as not statable at the pins?

## N03 — Fourteen declarations of `Suggested.lean` have no docstring, and `Part` shadows Mathlib's `Part` inside the namespace

`PartN`, `Subprob`, `paintbox`, `HasFrequencies`, `ranked`, `empirical`, `singletons`, `rate`, `IsDislocation`, `erosion`, `Admissible`, `dislocation` and the two scoped instances. The module docstring could also say which headline theorems it states (Kingman's theorem, its continuity, the Poisson–Dirichlet identification, Bertoin's decomposition and the classification of §5.3) and that none is left unstated.

## N04 — Two sentences refer to the Lean file as a stage of the work

"identifies the scoped measurable space in the prototype" (§1.1 route, line 84) and "would give the zero measure at size two in Lean" (Check of §5.2, line 799). A reader of the README alone does not know what the prototype is; "in `Suggested.lean`" or the plain mathematical statement (the comap of the product σ-algebra under the relation matrix equals the cylinder σ-algebra) says the same.

## Verified sound

Adversarial table (values computed by hand unless a Lean probe is named).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 `sizes_eq_iff`, `dropLast`, Checks | n = 0; {{0,2},{1}} minus label 2; {{0},{1}} minus label 1 | sizes ∅ = ∅; {0},{1}; one block = ⊤ on [1] | agree | none |
| 1.2 `existsUnique_extension`, Check | uniform law on the 3 pairings of [4], extension to [5] | sizes (3,2): delete from the 2-block gives (3,1); (2,2,1): delete from a pair gives (2,1,1) | no invariant extension, as stated | none |
| 1.3 `IsEPPF` addition rule | b = (2,2); b = ∅; one-box law | f(2,2) = f(2,2,1) + 2 f(3,2); f(∅) = f(1) = 1; f(1,1) = 0 | Lean sum over `s.map` gives one summand per occurrence | none |
| 1.4 `card_sizes` | ∅; (2,2); (2,1,1) | `bell_mul_eq`: 1; 24/(2·2·2!) = 3; 24/(2·2!) = 6 | agree with README | none |
| 2.1 `rankMass_spec`, `paintbox_cylinder` | s = (1/2,1/4,0,…), dust 1/4, n = 3; n = 0; s = 𝟎 | 9/64; 1/8 + 3/64 = 11/64; 1 − 9/64 − 33/64 = 11/32; empty product 1; ⊥ a.s. | agree; threshold rule matches `lt_decreasingRearrangement_iff` at s = k | none |
| 2.2 `paintbox_recovers` | two equal boxes, n = 2; consecutive pairs | P(two singletons) = 1/2; all frequencies 0, U_n = 0 for n even | agree; zero-length boxes are empty `Ico`, so never hit | none |
| 2.3 `kingman`, `kingman_joint` | ½δ_⊤ + ½δ_⊥ against two equal boxes | pair agreement 1/2 and 1/2; triple agreement 1/2 and 1/4 | mixing laws differ, as stated | none |
| 2.4 `tendsto_iff_cylinders` | m equal boxes, m → ∞ | collision ≤ C(n,2)/m → 0; tail bound Σ_{i≥k} s_i^r ≤ (k+1)^{1−r} from (k+1)s_k ≤ 1 | limit is all dust in the product topology | none |
| 3.1 `restaurantEPPF`, `seating` | (α,θ) = (1/2,−1/4), n = 3; (1/2,0), n = 2; empty multiset | 4/7, 2/21 (three times), 1/7, sum 1; 1/2 and 1/2; 1. Lean probe: `simp`/`norm_num` proves 2/21, 1/7, 1 | agree | none |
| 3.2 `ewens_sizes`, pgf, cycles | θ = 2, sizes (2,2), n = 4; n = 3; n = 0 | 24·4/120/8 = 1/10, each pairing 4/120 = 1/30; (2z)(2z+1)(2z+2)/24 = z/6 + z²/2 + z³/3; 1. Lean probe proves the pgf at n = 0 | agree | none |
| 3.3 `deleteFirst_law`, `discovery_law` | (1/2,−1/4), word F,T,F, blocks {0,2},{1,3} | (1/3)(2/7)(5/11) = 10/231; (1/2)/(5/4) = 2/5; EPPF(2,2) = (1/16)/(231/64) = 4/231; means 2/3, 2/5; E X₁ = 2/15 | factorization identity checked in general: (θ+α)_v/(θ+α+1)_{v−1} = θ+α | none |
| 4.1 `existsUnique_dislocation` | weight 1 on all-singletons, n ≥ 2 | coherent at ⊥_n; at n = 1 the full equation would read 0 = a₂(⊥) + a₂(⊤) ≥ 1 | δ_⊥; restriction to nontrivial p is needed | none |
| 4.2 `shift_mixture`, `intensity_bound` | κ = δ_{ε₀}; κ = P_s with s ≠ e | ranked = e, intensity 0, bound 0 ≤ 1; Σ s_i² ≤ s₀ so 1 − Σ s_i² ≥ 1 − s₀ | agree | none |
| 4.3 `bertoin`, `rate_dislocation` | ν = Σ_j δ_{(1−2^{−j},2^{−j})}, c = 0; pure erosion c = 2/3; zero pair | ∫(1−s₀) = 1; λ₂ = 2 − 2/3 = 4/3; λ₃ = 3 − 1 = 2; pairing at n = 4: 2(1/3 − 2/7 + 1/15) = 8/35; erosion gives 4/3, 2, 0 | agree; κ = 0 ↔ (0,0) | none |
| 5.1 `deletedSplit_iff_rootAtom` | split (2,2,1); pure detachment at n = 2; n = 1 | C = 15; (2,1,1) w.p. 4/5, (2,2) w.p. 1/5; b₂ = 1/3 so the equation fails at ⊤; `deletedSplit q 1 = q 1` always | restriction to π ≠ ⊤ and n ≥ 2 is right | none |
| 5.2 `rate_and_cylinder_of_splitLaw`, `splitLaw` | κ = 0; κ + δ_⊤; C(n,1) | `splitLaw 0 (n+2)` = ⊤ • 0 = 0, not a probability, so `IsFamily` fails (Lean probe: unary mass 0); splits unchanged; C = n + 1 for n ≥ 2 | recurrence λ_n = (1 − b_n) λ_{n+1} matches [HMPW] (10) | none |
| 5.3 `splitLaw_dislocation_apply`, classification | pure erosion c = 1/2; unit atom at 𝟎; unit atom at (1/2,1/2); n = 2 | Z_n = n/2, q_n(n−1,1) = 1; Z = 1, star; Z₄ = 7/8, 3·(1/8)/(7/8) = 3/7; q₂(1,1) = (2c + ∫(1 − Σs_i²))/Z₂ = 1 | agree; with nc inside C the erosion value at n = 3 is 3 | none |

Supplier citations of the sections (all are new).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | BellPolynomialsAndRiordanArrays §4.2 | yes, at the head of its open pull request | yes: count of partitions of a finite set with block-size multiset `m`, `0 ∉ m`, `m.sum = #s`, equals `m.bell` | the description names that pull request as a dependency |
| 3.3 | PolyaUrnsAndExchangeableSequences §1.1 | yes, on main | yes: word probability as a ratio of rising factorials, no hypothesis on the weights | `IsPolyaUrn` is defined by the word probabilities |
| 3.3 | PolyaUrnsAndExchangeableSequences §4.2 | yes, on main | yes: for `ι = Bool`, frequency of `true` converges a.s. to a limit of law Beta(a true, a false) | weights 1 − α, θ + α are positive |
| 5.1 | MarkovBranchingTrees §1.2 | yes, on main | yes: `Split = Multiset ℕ`, allowed splits | |
| 5.1, 5.2 | MarkovBranchingTrees §§2.1–2.2 | yes, on main | yes: `Valid`, `IsFamily`, existence and uniqueness on the admissible sizes | |
| 5.1, 5.2 | MarkovBranchingTrees §3.1 | yes, on main | yes: `labelled`, `rootBlocks`, root-block probability `q n {s} ∏ sᵢ! ∏ mⱼ! / n!` = q_n(k)/C(k) | |
| 5.1, 5.2 | MarkovBranchingTrees §3.2 | yes, on main | yes: `SamplingConsistent`, `deleteLast`, `samplingConsistent_iff` with `deletedSplit`, under zero unary mass at every n ≥ 1 | same hypotheses as Layer 5 |

Dependency check output: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`.

Overlap check: read GrowthFragmentations, GrowthFragmentationSpinesAndIntrinsicArea, PolyaUrnsAndExchangeableSequences, ExchangeableHypergraphs, MarkovBranchingTrees, BranchingRandomWalks, PositiveSelfSimilarMarkovProcesses; nothing shared (PolyaUrnsAndExchangeableSequences excludes urns with infinitely many colours, MarkovBranchingTrees excludes partition-valued processes, PopulationDynamics excludes Ewens' formula).

Downstream use: Kingman's representation (`kingman`), 4 clauses: partition law on `Setoid ℕ` with the cylinder σ-algebra → §1.1; invariance under finitely supported permutations → §1.2 `Invariant`; paintbox kernel and mixture → §2.1; uniqueness of the mixing probability → §2.2 recovery.
Downstream use: Bertoin's decomposition (`bertoin`), 4 clauses: dislocation measure → §4.1; erosion measure → §4.3; admissible pair → §4.3; mixture of a σ-finite intensity → §2.1 `mixture`.
Downstream use: classification of sampling-consistent rules (`samplingConsistent_iff_erosion_paintbox`), 5 clauses: family and split laws → MarkovBranchingTrees §§2.1–2.2; no unary mass → hypothesis `hu`; sampling consistency → MarkovBranchingTrees §3.2; split law of a dislocation measure → §5.2; normalisation `rate … 2 = 1` → §4.1.

Source independence: 11 passages compared with 2 sources (6 with [P] in the author-page preprint, 5 with [HMPW]), none shared beyond formulas; largest share [P] and [B], 6 of 16 locators each; contents compared with [P] (its Chapters 2 and 3 do not map onto Layers 2 and 3 section by section, and Layers 1, 4, 5 have no counterpart there): independent. [B] could not be read: neither its wording nor its table of contents was compared.

Research link: Layers 4 and 5 state Bertoin's decomposition of exchangeable dislocation measures (Bertoin 2006) and Theorem 1 of Haas, Miermont, Pitman and Winkel (2008), which classifies sampling-consistent Markov branching models and underlies their continuum-tree limits; Layers 2 and 3 are Kingman's representation and the two-parameter family as in Pitman (2006). Rests on the README's references and on [HMPW].

- Source locators checked against the text: [HMPW] 4 of 4 (Theorem 1 and (1)–(3) on p. 3; §2.4 with (9), (13), (14) on pp. 9–11; Proposition 3 with (10)–(12) on pp. 10–11; proof of Theorem 1 on p. 12); [P] 6 of 6 for content in the author-page preprint (P lines 1393–1403, 1447–1451, 1476–1478, 1542–1551, 2404–2443, 2452–2457, 2638–2639), numbers and pages of the published volume not checked; [B] 0 of 6.
- Library declarations opened at the pins: 37 named in the README, 36 found, all but `Finpartition.congr` (C02); `Multiset.bell_mul_eq` (Mathlib/Combinatorics/Enumerative/Bell.lean), `Measure.lt_decreasingRearrangement_iff` (TauCeti/MeasureTheory/Function/DecreasingRearrangement.lean), `Measure.infinitePi` (Mathlib/Probability/ProductMeasure.lean), `ExchangeableLaw.existsUnique_mixingLaw` (TauCeti/Probability/DeFinetti/Barycenter.lean), `strong_law_ae_infinitePi` (TauCeti/Probability/StrongLaw.lean) and the compactness instance for `ProbabilityMeasure` (Mathlib/MeasureTheory/Measure/Prokhorov.lean) read in full.
- Cross-roadmap citations resolved: 7 (table above), plus StirlingLahAndBellNumbers §3.1 named in the scope.
- Duplication by object: no paintbox, Kingman representation, EPPF, Chinese restaurant, Ewens, GEM or Poisson–Dirichlet declaration in the pinned Mathlib or Tau Ceti, and none in another roadmap on main or open.
- Elaboration: `Suggested.lean` elaborates with 40 `sorry` warnings and nothing else; the file has no `variable` block, so every binder is in each signature, and the 40 signatures were read against the README statements with no difference of generality.
- Automatic checks: TeX delimiters and TeX commands in the README (N01) and the import of another roadmap's module (N02) are real and are matters of form; nothing else failed.
- Padding probe: one statement closes with one library lemma (C03).
- Pull request text: title and description agree with the head (17 sections, 40 `sorry` theorems, only this folder changed, the open supplier named).

## Not verifiable

- [B] Bertoin, *Random Fragmentation and Coagulation Processes*: no legal copy (the publisher's page is closed). Unverified: §2.3 with Lemmas 2.5–2.6 (§1.1); §2.3.2, pp. 98–99, Lemma 2.7 (§2.1); Proposition 2.8, pp. 99–100 (§2.2); Theorem 2.1, pp. 100–102 (§2.3); §3.2.1, pp. 127–129 (§4.2); Lemma 3.6 and Theorem 3.1, pp. 126–130 (§4.3). The statements of §§4.2–4.3 agree with how [HMPW] p. 9 quotes Bertoin's representation.
- [P] theorem, equation and page numbers of the published volume (Theorems 2.2, 2.3, 3.2, Definition 3.3, (2.9), (2.19)–(2.20), (3.6)–(3.8), Exercise 2.2.7, pp. 43–47, 62–63, 69): only the author's preprint was readable, which numbers differently; the content at each place was verified there.
- The README's comparison with the external repository random-trees-lean (`rankedMasses` and two lemmas) was not opened.
- Ownership against open pull requests was checked through the search over all open heads, not by reading each.

## Source issues

- **Error** in HMPW at Theorem 1, equation (2), p. 3: the source says the erosion term `n c 1{r=2, k₂=1}` stands inside the bracket multiplied by the factor `C_{k₁,…,k_r}`; it should be outside that factor, since `C_{n−1,1} = n` gives pure erosion the value n at n ≥ 3; affects a stated result.
- **Misprint** in HMPW at equation (13), p. 11: the source says the consistency equation holds for all π in P_[n]; it should be for π other than the one-block partition, where the left side is 0 and the right side is the collapse probability; affects nothing.

## For the human reviewers

- Licence: `README.md` line 973 links Pitman's book as a PDF on another person's course page at Berkeley, not the author's page or the publisher (C01).
- Not tested: [B] (Bertoin 2006), which shares the largest number of locators (6 of 16) with [P], could not be read; wording and arrangement were not compared with it.
- Licence: `README.md` lines 875–881 compare §2.1 with the pull request author's own repository random-trees-lean; whether any Lean statement is adapted from it, and its licence, were not checked.
