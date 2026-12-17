# PKG-EntropyProfilesAndGaussianModels

The accepted design is expanded into the package without re-planning. It has 10 layers and 47 targets, and its plan records two gaps. Both gaps are realised. The package consists of:

- `README.md`, with every target, Check and worked example of the design;
- `Suggested.lean`, which states all four headline theorems, as 9 theorems, with `sorry`;
- `metadata.toml` (`topic = "math.PR"`);
- `sources.toml` (AAC26, with one locator reworded);
- `additions.json`, with two records;
- `additions/entropy-coarsening-equality.md` and `.lean`, which add section 1.4 to EntropyAndSourceCoding.

`design/plan.json` is unchanged.

Results:

- Elaboration gives exactly 9 `sorry` warnings and no other message.
- The dependency check reports 0 problems.
- The full gate was run on a scratch copy of the three roadmap files. It passes every check except `git`, which fails only because the scratch copy is not a git repository.
- The worker's own check of the supplier additions reports 0 problems.

No fetched or read text asked for any action. There is nothing suspicious to quote.

## Headline theorems

| headline | README | status | Lean name |
|---|---|---|---|
| Gram formula: ⟨x, x′⟩_I = Σ_i ξ_i ξ′_i (H_I(Y_i) − H_I(Y_(i+1))) for filtrations on I whose restricted levels lie on one strict chain π_I = Y_0 < ⋯ < Y_r = ⊤ | 5.6 | stated | `Alphabet.profilePairing_eq_sum` |
| associativity of convolution along a chain, in a continuous rank lattice | 6.2(a) | stated | `supConv_assoc_of_comparable` |
| ((a + b)·z) ∗ y = (a·z) ∗ ((b·z) ∗ y) for a, b ≥ 0 | 6.2(b) | stated | `supConv_filtrationDilation_add` |
| box inequality icr(v, (z ∗ y_i)_i, β) ≤ icr(v, y, β) + card(ρ)·m(z), in a mass-one system, under the unit-column condition | 9.5 | stated | `colRankIntegral_supConv_le` |
| equality in the box inequality under independent closed classes | 9.5 | stated | `colRankIntegral_supConv_eq_of_independent` |
| decrease of ϱ ↦ icr(v, (ϱ·z ∗ y_i)_i, β) when m(z) = 0 | 9.5 | stated | `antitone_colRankIntegral_supConv_filtrationDilation` |
| Gaussian chain law: F(zero) = const_0 | 10.3 | stated | `Alphabet.IsGaussianOnChains.apply_zeroPath` |
| Gaussian chain law, one filtration: m(F x) = 0, ‖F x‖ = ‖x‖, Gaussian step ranks, F(D_ξ x) = ξ·F x | 10.3 | stated | `Alphabet.IsGaussianOnChains.single` |
| Gaussian chain law, pairs: mixed moment = ⟨x, x′⟩_I, isometry d(F x, F x′) = d_I(x, x′), pair axiom icr_F(T(x, x′, ϑ)) = ϑ + G(d_I(x, x′), ϑ) | 10.3 | stated | `Alphabet.IsGaussianOnChains.pair` |

Every headline is statable at the pins, and each is stated. The Lean file also states:

- the definitions these theorems need, listed below;
- the restated supplier definitions, with the same bodies as in the suppliers' Lean files.

## What the README could not support

All four headlines are stated. The formal statements differ from the prose in the following ways, which the README records at the sections (the "Lean:" sentences and the Conventions item "Formal statements"):

- **Sub(1) of a finite-mass system.** It is not a sublattice of the submodules: by ContinuousRankLatticesAndFiltrations 10.3, its joins are rank-distance limits. The statements of Layers 9–10 therefore take a complete lattice `L` with an order isomorphism `e : L ≃o DistOneCoord D`, and use the rank `S ↦ oneCoordRank rel (e S)` on `L`.
  - Such a pair exists, by CRL 1.3(d) and 10.3.
  - The order fixes the complete-lattice structure of `L`, so no choice is hidden.
  - The steps of a filtration "lie in 𝒲" when the power V^1 of each step V lies in 𝒲(1). This is the Lean reading of y_a ∈ 𝒲(1).
- **5.6.** The Lean theorem omits the common-chain hypothesis, because "every restricted level of x and x′ is one of the Y_i" implies it. The README now says so: members of a chain are comparable, and every Y_i lies above Y_0 = π_I, so it is supported on I.
- **10.3.** In `.single`, the norm ‖F x‖ is stated as `filtrationDist … (F x) (constFiltration 0)`, which is the cone norm of the Conventions. In `.pair`, ⟨F x, F x′⟩ is stated as the mixed moment `∫ w.1 * w.2 ∂ν` for every joint rank measure ν. Existence and uniqueness of ν are CRL 4.2.
- **10.1.** The law γ_(p,q,r)(Q(a, b)) is written as the mass of {pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b} under the product of two standard Gaussian laws, without `ProbabilityTheory.multivariateGaussian`. The two descriptions are equal, since (pZ₁, qZ₁ + rZ₂) is the image of (Z₁, Z₂) under a linear map. The route of 10.2 uses the image form.
- **9.1.** `colRankIntegral` is defined for any family of maps from levels to one-coordinate subspaces, with Bochner's junk value 0. The headline theorems assume the unit-column condition and L² filtrations, under which the integrand is integrable (9.2).
- The other 38 targets, their Checks and the worked examples are not restated in Lean. This is the rule for Suggested.lean.

## Notions moved down from later roadmaps

None.

Layer 6, associativity of convolution, is stated here in a layer of its own. Its natural home is ContinuousRankLatticesAndFiltrations 7.2, which is an earlier roadmap still in an open pull request (#6941), and which does not state it (gap `convolution-associativity`). The README's Layer 6 introduction and Scope and ownership say where it belongs. CRL2 4.4(a) proves associativity of ⊞ only on flat sets of a cone structure, which is a different statement. Scope and ownership now says so.

## Duplication removals

- **8.2, the Gibbs inequality for each row.** The design proved it "from the concavity of log". Tau Ceti already has it: `TauCeti.sum_mul_log_div_le_of_nonneg` (the log-sum inequality) and `TauCeti.sum_mul_log_div_eq_iff` (its equality case), both in `TauCeti/Analysis/MeanInequalities/LogSum.lean`. 8.2 now has a route through them, and the Tau Ceti contracts list them.
- **The entropy H_I.** It is Tau Ceti's `TauCeti.labelEntropy` under `ProbabilityTheory.uniformOn`, imported in the Lean file, not restated. The EntropyAndSourceCoding addition is also stated on `TauCeti.labelEntropy` (below).
- **Supplier definitions.** The definitions of ContinuousRankLatticesAndFiltrations, its Part II and RealisationOfMatrixRankFunctionals are restated with the same bodies and names, because a roadmap's Lean file cannot import another roadmap. The README names each one in the Conventions and in the contracts.

The sweep against main, the open pull requests and the pins found nothing else to remove. The searches used `roadmaps grep` and `roadmaps overlaps`, and the pinned sources were opened.

- No roadmap states the equality case of relabelling. Tau Ceti `labelEntropy_comp_of_injective` has no converse.
- No roadmap states closed classes and their independence, integrated column ranks, column systems with the CA/PD/GF packages, or the Gaussian chain law.
- The renaming group's local finiteness is not stated elsewhere, and Mathlib has no locally-finite-group predicate.
- `roadmaps overlaps EntropyProfilesAndGaussianModels` finds no open pull request that changes this roadmap and no dropped id.

## Supplier additions

| slug | supplier | where | id | Lean |
|---|---|---|---|---|
| `entropy-coarsening-equality` | EntropyAndSourceCoding (on main) | end of "Layer 1: entropy of families of labels", after 1.3 | 1.4 | `TauCetiRoadmap.EntropyAndSourceCoding.labelEntropy_comp_le_and_eq_iff` |
| `convolution-associativity` | this roadmap | Layer 6 (6.1, 6.2) | 6.1 | the 6.2 theorems above |

- The unit `additions/entropy-coarsening-equality.md` follows the style of EntropyAndSourceCoding: backticked Lean names, and Checks before `*Needs:*`. Its route goes through relabelling by a ↦ (a, g a) (1.1 there), then the chain rule (ProbabilisticAndMetricNumberTheory §5.1a), then the sign of each term of the conditional entropy. It has three Checks:
  - g constant on a fair bit: 0 < log 2;
  - X uniform on {0, 1} inside {0, 1, 2}, with g merging 1 and 2: equality at log 2, although g is not injective on all of A;
  - X uniform on three values with a merge: log 3 − (2/3) log 2 ≈ 0.6365 < log 3 ≈ 1.0986.
- **Its declaration is stated on `TauCeti.labelEntropy`.** The open pull request #6731 on EntropyAndSourceCoding replaces that roadmap's copied `labelEntropy` with Tau Ceti's. A statement on the copy would stop elaborating once #6731 merges. The two bodies are identical (Σ_a negMulLog(μ.real (X⁻¹'{a}))), so the theorem says the same on either version. The `.lean` file imports `TauCeti.InformationTheory.LabelEntropy`, which the port adds to the supplier's header. I elaborated the declaration appended after the final `end` of two scratch copies:
  - main's EntropyAndSourceCoding/Suggested.lean, with the import added, plus an `example` proving by `rfl` that the copy equals `TauCeti.labelEntropy`: exit 0, 16 `sorry` warnings (the supplier's 15 and this one), no other message;
  - the file at #6731's head: exit 0, 16 `sorry` warnings, no other message.
- The worker's `package_problems` reports 0 problems. A first run asked for the citation in the form `EntropyAndSourceCoding §1.4`, and the README now uses that form at all five places.
- `roadmaps resolve` on the README reports one lead: "46: EntropyAndSourceCoding §1.4: EntropyAndSourceCoding has no 1.4 (checked main, #6731)". This is the addition itself. On this host the resolver does not check Lean names outside TauCetiRoadmap ("no pinned Lake packages"), so every Mathlib and Tau Ceti name of the README and of the unit was grepped in the pinned sources by hand. All 43 (counting `Fin`, `Finset`, `Matrix` and `Setoid`) exist; for example `MeasureTheory.Measure.quantile`, `upperQuantile` and `map_quantile_volume_Ioo` are in Tau Ceti `Probability/Quantile.lean`, and `Setoid.comap`, `Setoid.ker`, `Setoid.completeLattice`, `Setoid.le_def`, `Setoid.top_def` and `Setoid.bot_def` are in Mathlib `Order/Setoid/Basic.lean`.

## Notes of the accepting review applied

- **C01.** The Check of 9.7 and the Scope item "Convergence of ranks" now say "Over ℚ, where 3.2 there needs only integer matrices (its Check), the two compose". The 9.7 Check also says that RealisationOfMatrixRankFunctionals 3.2 asks for every matrix over R.
- **C02.** Locators:
  - 9.3 and 9.6 now name SRI/IntegralCongrAeOfForallEq.lean first;
  - 9.5 names SRI/AtTopGe.lean for the inequality and the decrease, and SRI/CardIdentity.lean for the equality case.
- **C03.** The locator of 7.3 says that GM/Closed.lean has Pythagoras under m(y) = m(y′), and that the cross-term formula of (b) is this roadmap's. The locator of 10.4 says that the source has the plane with quadrants, and that the form on ℝⁿ with orthants is this roadmap's.
- **N01.** The first Check of 8.3 reads "for a label x with Q(x), which the closure conditions of 8.5 provide through Q(zero)".
- **N02.** The `*Needs:*` line of 4.6 adds "2.4, used by a Check only".
- **The question on 8.7.** The route now says that X is an iterated binary sum s′ ⊕ T_(i_1) ⊕ ⋯ ⊕ T_(i_k) over an enumeration of κ. Its rows and columns are brought to the order used by mono, with permutation matrices in both directions. add is applied k times. For κ empty, the bound is 8.6.

## Other edits to the design text

- **Summary.** Each headline carries its real hypotheses:
  - associativity takes L² filtrations of a continuous rank lattice;
  - the box inequality takes L² filtrations of a mass-one system over a commutative ring, an integer ρ × κ matrix and shifts;
  - the chain law takes a mass-one system.

  The neighbours are ContinuousRankLatticesAndFiltrations (with its Part II), RealisationOfMatrixRankFunctionals, EntropyAndSourceCoding and EntropyProfilesAndGaussianModelsPartII, with Tau Ceti for finite-label entropy. ProbabilisticAndMetricNumberTheory stays in Layer 3 and the contracts. The Summary has no locator and no Lean name.
- **Conventions.**
  - The table "Numbering used by the consumers" is removed. It is reproduced at the end of this report.
  - A new item "Formal statements" names every restated supplier definition and the `DistOneCoord` carrier, and lists the headline sections stated in Lean.
  - The Sources item says that no declaration or field name of the Lean file is one of AAC26's.
  - The unit-column condition names `HasUnitColumns`.
- **"Lean:" sentences.** They are placed at 1.1, 1.2, 2.1, 3.1, 4.1, 4.2, 5.1, 5.3, 5.6, 6.2, 7.1, 8.4, 8.5, 9.1, 9.5, 10.1 and 10.3. Every declaration of `Suggested.lean` is named in the README, and no backticked own name is missing from it (gate: `readme-ids-missing=0`).
- **Timeless wording.** "a section added at the end of that roadmap's Layer 1" became "the last section of that roadmap's Layer 1". "It is added there as a new section 1.4" became "It is EntropyAndSourceCoding §1.4". Layer 6 says that CRL 7.2 "does not state it".
- **Contracts.**
  - Mathlib: added `OrderIso`, `Submodule.pi`, `Matrix.map`, the matrix notation module and `MeasureTheory.Measure.prod`, which the Lean file uses.
  - Tau Ceti: added the LogSum file.
  - ContinuousRankLatticesAndFiltrations: added 8.1(b), for m as the integrated degree, and the restated definitions.
  - Its Part II: added 4.4(a), for comparison, and the restated `constFiltration` and `filtrationDilation`.
  - RealisationOfMatrixRankFunctionals: the restated `colSpan`, and 3.2 for comparison.
- **sources.toml.** The locator says "given at each section of the README" (it said "design README"). The README cites the same 20 AAC26 files as the design.

## Lean design choices

- **Header.** `module`, then five `public import`s: `Mathlib.LinearAlgebra.Matrix.Notation`, `Mathlib.Order.CompletePartialOrder`, `Mathlib.Probability.Distributions.Gaussian.Real`, `Mathlib.Probability.UniformOn` and `TauCeti.InformationTheory.LabelEntropy`. `#min_imports` on a copy with `import Mathlib` suggested the last three; the matrix notation and `uniformOn` are imported explicitly. Then `@[expose] public section` and `noncomputable section`. There is no `set_option` and no `lemma`, and every declaration has a docstring.
- **Layer 1.** A coordinate alphabet is the structure `Alphabet` (fields `Coord`, `card`, `two_le_card`). A `NeZero` instance gives the letter 0 used by `Alphabet.zeroExtend`. `Alphabet.Space` and `Alphabet.Block` are abbreviations of the dependent products. π_I and π^I are `Setoid.ker` of the restrictions.
- **Layer 3.** `Alphabet.traceEntropy` is `TauCeti.labelEntropy` of the uniform law on `Alphabet.Block I` and the quotient map of the trace partition `Y.comap (A.zeroExtend I)`.
- **Layers 4–5.** `Alphabet.IsPartitionFiltration` has one field per axiom (i)–(vii). `Alphabet.profileQuantile` is `sSup` over the reals, and only its values on (0, H(I)] enter the integrals. Transport in `Alphabet.IsStablePathPredicate` is `Setoid.comap g.symm`, matching 2.1.
- **Supplier definitions.** These bodies are copied from the suppliers' Lean files at the heads of their open pull requests:
  - from ContinuousRankLatticesAndFiltrations (#6941): `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem`;
  - from ContinuousRankLatticesAndFiltrationsPartII (#7002): `constFiltration`, `filtrationDilation`;
  - from RealisationOfMatrixRankFunctionals (#7014): `colSpan`.
- **Layer 7.** `rectangleProduct` is the meet of the column and row conditions. `IsClosedClass D 𝒲` is "𝒲 is a submodule system and 𝒲 ι ⊆ D ι". `AreIndependentClasses` asks rel(S ⊠ T, 0) = rel(S, 0)·rel(T, 0) in [0, ∞].
- **Universes.** The 10.3 theorems take `{R W : Type*}` separately from the alphabet's universe, so the alphabet and the system need not share a universe.
- **Names.** The scratch lists of AAC26 identifiers (3188 names) and structure fields (309) were checked against every declaration and field name. Four clashes were renamed before submission: the entropy quantile, the chain-law predicate, the integrated column rank and the rectangle product. The alphabet's fields were renamed as well.

## The `#check @name` comparison

A scratch copy of `Suggested.lean`, followed by `#check @…` for each of the 33 declarations other than the restated supplier definitions, was elaborated once. Exit 0, the 9 `sorry` warnings and no other message. The elaborated types agree with the README:

- `Alphabet.profilePairing_eq_sum`. Binders: `(A) (I) {x x'} (hx) (hx') {r} (Y) (hY : StrictMono Y) (hY₀ : Y 0 = A.agreeOn I) (hYr : Y (Fin.last r) = ⊤) (hxY) (hx'Y)`. The sum runs over `i : Fin r`, with `Y i.castSucc`, `Y i.succ` and ξ_i = `sSup {t | x t ⊔ A.agreeOn I ≤ Y i.castSucc}`. This is 5.6.
- `supConv_assoc_of_comparable : IsContinuousRankLattice val → IsSquareIntegrableFiltration val x → … y → … z → (∀ a b, x a ≤ y b ∨ y b ≤ x a) → supConv (supConv x y) z = supConv x (supConv y z)`. This is 6.2(a).
- `supConv_filtrationDilation_add`, with `(a b : ℝ≥0)`, concludes `supConv (filtrationDilation (a + b) z) y = supConv (filtrationDilation a z) (supConv (filtrationDilation b z) y)`. This is 6.2(b).
- The three 9.5 theorems share binders: `IsFiniteMassSystem D rel`, `rel Unit ⊤ ⊥ = 1`, `[CompleteLattice L] (e : L ≃o DistOneCoord D)`, `{ρ κ : Type} [Fintype ρ] [DecidableEq ρ] [Fintype κ] (v : Matrix ρ κ ℤ) (hv : HasUnitColumns v)`, and L² hypotheses for `z` and every `y i` with the rank `fun S => oneCoordRank rel ↑(e S)`. Beyond these:
  - the equality case adds `IsClosedClass D 𝒲`, `IsClosedClass D 𝒲'`, `AreIndependentClasses rel 𝒲 𝒲'` and the step conditions;
  - the decrease adds `degreeIntegral … z = 0` and concludes `Antitone fun ϱ : ℝ≥0 => …`.
- The three 10.3 theorems share binders: `A.IsStablePathPredicate Q`, the mass-one system, `e`, `∀ x, IsSquareIntegrableFiltration … (F x)` and `A.IsGaussianOnChains Q (fun S => oneCoordRank rel ↑(e S)) F`. Beyond these:
  - `.single` takes `{I} {x} (hQx) (hx)`;
  - `.pair` also takes `x'`, `hQx'`, `hx'` and `A.IsOnCommonChain I x x'`;
  - the conclusions are the conjunctions of 10.3.
- The definitions have the expected types. For example: `Alphabet.traceEntropy : (A : Alphabet) → Finset A.Coord → Setoid A.Space → ℝ`; `colRankIntegral : … → {ρ κ : Type} → [Fintype ρ] → Matrix ρ κ ℤ → (κ → ℝ → Submodule R W) → (κ → ℝ) → ℝ`; `Alphabet.IsGaussianOnChains : (A : Alphabet) → ((ℝ → Setoid A.Space) → Prop) → {L : Type u_2} → [Lattice L] → (L → ℝ) → ((ℝ → Setoid A.Space) → ℝ → L) → Prop`.

No binder is unused, and no hypothesis of the README is missing. The only omitted hypothesis, the common chain in 5.6, is implied, as explained above.

## Elaboration outcome

`lake env lean <absolute path of Suggested.lean>`, run from the content checkout: exit 0. The output, verbatim:

```
packages/EntropyProfilesAndGaussianModels/Suggested.lean:306:8: warning: declaration uses `sorry`
packages/EntropyProfilesAndGaussianModels/Suggested.lean:336:8: warning: declaration uses `sorry`
packages/EntropyProfilesAndGaussianModels/Suggested.lean:345:8: warning: declaration uses `sorry`
packages/EntropyProfilesAndGaussianModels/Suggested.lean:409:8: warning: declaration uses `sorry`
packages/EntropyProfilesAndGaussianModels/Suggested.lean:426:8: warning: declaration uses `sorry`
packages/EntropyProfilesAndGaussianModels/Suggested.lean:446:8: warning: declaration uses `sorry`
packages/EntropyProfilesAndGaussianModels/Suggested.lean:483:8: warning: declaration uses `sorry`
packages/EntropyProfilesAndGaussianModels/Suggested.lean:498:8: warning: declaration uses `sorry`
packages/EntropyProfilesAndGaussianModels/Suggested.lean:520:8: warning: declaration uses `sorry`
```

Exactly 9 `sorry` warnings, one per theorem, and no other message. Here the path prefix up to the board checkout is cut. No line is longer than 100 characters.

## Dependency check and gate

`tauceti-roadmap … gate --depcheck <README> --name EntropyProfilesAndGaussianModels --order merge-order/ORDER.txt --movable --content <content>`:

```
depcheck: 42 roadmaps, 145 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. (The first run printed 41 roadmaps and 144 edges with the merge order of that time; the README's citations are the same.)

The full gate, on a scratch tree holding `README.md`, `Suggested.lean` and `metadata.toml`:

```
gate EntropyProfilesAndGaussianModels: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

`git=1` comes only from the scratch copy.

## Supplier citations

The suppliers were read as follows:

- ContinuousRankLatticesAndFiltrations ("base"), its Part II and RealisationOfMatrixRankFunctionals at the heads of their open pull requests (#6941, #7002, #7014);
- EntropyAndSourceCoding on main and at #6731;
- ProbabilisticAndMetricNumberTheory and GaussianTailsAndOrthantProbabilities on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | base 3.1, 3.2, 3.3, 4.2–4.3, 5.1, 7.1, 9.1, 10.1–10.3, Conventions | yes | yes | L² filtrations (decreasing), const_c, shift_c, dilation, ν, μ, m, M, d, ∗, systems, rank, Sub(1) a continuous rank lattice |
| Conventions (Formal statements) | base 8.1(b) | yes | yes | M(1_⊤, x) = m(x) as a layer-cake integral, which is the integrated degree for deg = val |
| Conventions | Part II 7.2 | yes | yes | const_0 with dilations is a cone structure, ⊞ = ∗, ⟨y, z⟩ = M(y, z) |
| Conventions, 9.1, 9.2 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | v[U] = Σ_i v_i·U_i, distinguished; morphism law and monotonicity |
| 3.1 | ProbabilisticAndMetricNumberTheory §5.1a | yes | yes | finite-label entropy, chain rule, alphabet bound, additivity; Lean form Tau Ceti `TauCeti.labelEntropy` |
| 3.2 | EntropyAndSourceCoding §1.4 | the addition of this package; 1.4 is free on main and at #6731 | yes, by the unit | the unit rests on 1.1 there (relabelling, nonnegativity of conditional entropy) |
| 6.1 | base 1.3, 7.1, 7.2, 8.1 | yes | yes | 1.3(d) complete lattice, meet-distributive over directed joins; 7.1 formula of ∗ and its Check (three lines); 7.2(b) m additive; 8.1(d) |
| 6.2 | base 1.3, 3.3; Part II 4.2, 7.2 | yes | yes | 3.3(b) 0·x = const_0; 4.2(d) (a·x) ⊞ (b·x) = (a + b)·x; 7.2(b) ⊞ = ∗ |
| 7.1 | base 9.1, 9.2, 9.4, 10.2, 12.5, 13.3 | yes | yes | submodule systems, constructions incl. rectangle products, generated families, closures, independence and mass 0 or 1 |
| 7.2 | base 9.2, 10.2 | yes | yes | rank–nullity, strict monotonicity of rank |
| 7.3 | base 1.3, 4.1–4.3, 5.1, 6.4, 7.1, 7.2 | yes | yes | quadrant uniqueness, ν, d² = ∫ (s − t)² dν, density with values ⊤, ⊥ and values of x |
| 7.4 | base 12.3, 12.4 | yes | yes | graded systems and lax morphisms, gr(S) |
| 9.1 | base 3.1, 10.2, 10.3 | yes | yes | Sub(ι) a continuous rank lattice of total rank card(ι) at mass 1 |
| 9.2 | base 1.2, 1.3, 3.1, 3.4, 4.3, 10.2, 10.3, 12.4 | yes | yes | image filtrations; 12.4(a) rank(φA) = rank(A), t(φA) ⊆ φ(tA) |
| 9.3 | base 4.3, 5.2, 7.2 | yes | yes | layer cake, levelwise L¹ bound, m(shift_c y) = m(y) + c |
| 9.4 | base 1.2, 1.3, 3.3, 5.2, 7.1, 7.2, 8.1 | yes | yes | Lipschitz bound, dilation and shift, monotone and additive m |
| 9.5 | base 3.3, 3.4, 7.1, 7.2, 8.1, 10.3; Part II 7.2 | yes | yes | power image z^ρ with m(z^ρ) = card(ρ)·m(z); images commute with joins |
| 9.6 | base 10.2 | yes | yes | rank–nullity |
| 9.7 | base 1.2, 4.2, 10.2 | yes | yes | μ_x([a, ∞)) = val(x_a), rank-distance bounds |
| 9.7 (Check), Scope | RealisationOfMatrixRankFunctionals 3.2 | yes | yes, over ℚ | its hypothesis is over all matrices over R; over ℚ integer matrices suffice by its own Check |
| 10.2 | base 4.1, 4.2, 5.1; Part II 7.2 | yes | yes | quadrants determine ν; moments |
| 10.3 | base 4.3, 5.1, 10.2; Part II 4.1, 7.2 | yes | yes | 4.1(b) ⟨a·x, b·y⟩ = ab⟨x, y⟩ |
| 10.3 (Check) | GaussianTailsAndOrthantProbabilities 2.4 | yes | yes | Sheppard's quadrant formula |
| 10.4 | base 4.1 | yes | yes | uniqueness from quadrant values (n = 2) |
| Scope | Part II 4.4(a) | yes | yes, for comparison | associativity of ⊞ on flat sets; a different statement |
| Scope | base 13.3 | yes | yes | independence of generated families |

## `additions.json`

```
{"additions": [{"slug": "entropy-coarsening-equality", "supplier": "EntropyAndSourceCoding", "layer": "Layer 1: entropy of families of labels", "id": "1.4", "title": "The equality case of relabelling"}, {"slug": "convolution-associativity", "supplier": "EntropyProfilesAndGaussianModels", "layer": "Layer 6: Convolution along a chain", "id": "6.1", "title": "Associativity under a distributive law"}]}
```

## Adversarial pass

The pass tried the formal statements and the changed or new prose. The values of the design review's pass, which covered every target, stand. ✓ means that the statement holds, or that the hypothesis named excludes the failing instance.

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 5.6, `profilePairing_eq_sum` | binary alphabet, I = {0, 1}, chain π_I < π_({0}) < ⊤; x = F(π_({0})), x′ = N_I(⊤) | restricted levels of x: π_I (t ≤ 0), π_({0}) (0 < t ≤ 1), ⊤; ξ = (sSup{t ≤ 0}, sSup{t ≤ 1}) = (0, 1); for x′: π_I (t ≤ −1), ⊤ after, ξ′ = (−1, −1); e = (log 2, log 2); ⟨x, x⟩ = log 2, ⟨x, x′⟩ = −log 2, matching 5.3(c), (e) | ✓ |
| 5.6, hypothesis `hxY` | the chain π_I < ⊤, which omits the level π_({0}) of x | the sum is 0·0·2 log 2 = 0 ≠ log 2; `hxY` fails, since π_({0}) is not a value of Y | ✓ excluded |
| 5.6, r = 0 | Y 0 = π_I = ⊤ | with all sizes ≥ 2 this forces I = ∅; H(∅) = 0, the integral over (0, 0] and the empty sum are 0 | ✓ |
| 5.6, the suprema | i < r | {t : x^I_t ≤ Y_i} contains every t below the first jump (x^I_t = π_I = Y_0 ≤ Y_i), and is bounded above since ⊤ ≰ Y_i | ✓ |
| 6.2(a), `supConv_assoc_of_comparable` | K² with normalised dimension, x = 1_(ℓ₁), y = 1_(ℓ₂), z = 1_(ℓ₃) (1_ℓ is ⊤ on (−∞, 0], ℓ on (0, 1], ⊥ after: antitone, left-continuous) | (x ∗ y) ∗ z = shift_1(1_(ℓ₃)) and x ∗ (y ∗ z) = shift_1(1_(ℓ₁)) differ at level 3/2; ℓ₁ and ℓ₂ are incomparable, so `hxy` fails | ✓ excluded |
| 6.2(a), positive case | x = y = 1_(ℓ₁) | 1_(ℓ₁) ∗ 1_(ℓ₁) is ℓ₁ on (0, 2], that is 2·1_(ℓ₁); comparability holds | ✓ |
| 6.2(b), `supConv_filtrationDilation_add` | a = b = 0; a = 0; z = const_c | `filtrationDilation 0 z = constFiltration 0`, and (const_0 ∗ y)_c = ⨅_(c′<c) y_(c′) = y_c by left-continuity, so both sides are y; a = 0 gives (b·z) ∗ y on both sides; const_c gives shift_((a+b)c)(y) on both sides | ✓ |
| 9.5, `colRankIntegral_supConv_le`, strict case | K², mass 1, v = (1 1) (both columns e_1), y = (1_(ℓ₁), 1_(ℓ₂)), z = 1_(ℓ₃), β = 0 | z ∗ y_i = const_1 for i = 1, 2 (computed from the formula of ∗); the left side is ∫_0^1 1 = 1; icr(v, y, 0) = 1, since ℓ₁ + ℓ₂ = W on (0, 1]; m(z) = 1/2; the right side is 1 + 1/2 = 3/2 > 1. No closed classes containing ℓ₁, ℓ₂ and ℓ₃ are independent in this field system | ✓ (strict) |
| 9.5, equality, z = const_c | v = (1), y = const_d, β | the left side is icr((1), const_(c+d), β) = c + d + β; the right side is (d + β) + 1·c, since `degreeIntegral` of const_c at mass 1 is ∫_0^c 1 = c for c > 0 and ∫_c^0 (0 − 1) = c for c < 0; the steps W and 0 lie in every closed class | ✓ |
| 9.5, `hv` needed | v = (0), z = const_(−1) | colSpan = 0, so the integrand is −1 on (−∞, 0), not integrable, and both icr are 0; 0 ≤ 0 + (−1) is false | ✓ excluded |
| 9.5, `hmass` needed | a system of mass 2 | rank − card(ρ)·1_(b<0) tends to card(ρ) at −∞, so icr is the junk value 0 on both sides, while m(z) can be negative | ✓ excluded |
| 9.5, decrease, `hz₀` needed | z = const_1 | ϱ·z = const_ϱ, and icr increases by card(ρ)·ϱ, so the map is not antitone; m(const_1) = 1 ≠ 0 | ✓ excluded |
| 9.5, decrease | z = shift_(−1/2)(1_ℓ), m(z) = 1/2 − 1/2 = 0 | ϱ = 0 gives icr(v, y, β), which bounds every ϱ > 0 by the inequality applied to ϱ·z | ✓ |
| 10.1, `IsGaussianOnChains`, choice of p, q, r | x = x′, p = q = −‖x‖, r = 0; ‖x‖ = 0 | the law of (−‖x‖Z, −‖x‖Z) is that of (‖x‖Z, ‖x‖Z), since Z is symmetric; if p = 0 then pq = 0 for every q, and (0, qZ₁ + rZ₂) depends only on q² + r² | ✓ consistent |
| 10.3, hypotheses satisfiable | Q = {zero}, F ≡ const_0, the field system of K | Q satisfies the closure conditions (zero is a filtration on ∅; dilations, transports and zero + zero give zero); all pairings are 0; rank(const_0 a ⊓ const_0 b) = 1_(a ≤ 0, b ≤ 0) = P(0 ≥ a, 0 ≥ b) | ✓ not vacuous |
| 10.3, `.apply_zeroPath` | zero | q_zero = 0, so ‖zero‖ = 0 and rank((F zero)_b) = P(0 ≥ b) = 1_(b ≤ 0), the rank of const_0 | ✓ |
| 10.3, `.single` | x = F(π_({0})), I = {0} | ‖x‖² = log 2; rank((F x)_0) = P(√(log 2)·Z ≥ 0) = 1/2; m(F x) = 0 | ✓ |
| 10.3, `.pair` | x = F(π_({0})), x′ = N_({0})(⊤), ϑ = 0 | ⟨x, x′⟩ = −log 2, d_I² = 4 log 2; ϑ + G(2√(log 2), 0) = 2√(log 2)/√(2π) ≈ 0.66428; directly, by 9.3, E max(pZ, −pZ) = p·E abs(Z) = 0.83255 × 0.79788 ≈ 0.66428 | ✓ |
| 8.2, route by the log-sum inequality | v = (1 1), w = (λ, 1 − λ) | row bound (Σw) log(Σw/Σabs v) = log(1/2) ≤ Σ w log(w/1), so E ≤ log 2; equality iff w = c·(1, 1), and the row sum gives c = 1/2 | ✓ |
| 8.7, route (iterated sums) | κ = {1, 2} | X = s′ ⊕ T_1 ⊕ T_2, two uses of add, permutations by mono in both directions; f(X) = f(s′) + Σ_i (f(T_i) + β_i) by raise | ✓ |
| EntropyAndSourceCoding §1.4 | the three Checks of the unit | 0 < log 2; log 2 = log 2 with g not injective on A; log 3 − (2/3) log 2 = 1.0986 − 0.4621 = 0.6365 < log 3 | ✓ |
| §1.4, `hX`, `IsProbabilityMeasure` | the fibre identity (g ∘ X)⁻¹{c} = ⋃_(g a = c) X⁻¹{a} | additivity of μ.real over the fibres needs measurable fibres, which `hX` and `MeasurableSingletonClass A` give | ✓ |
| `Alphabet.IsPartitionFiltration` (vii) | binary, I = {0}, the path ⊥, π_({1}), ⊤ | it satisfies (i)–(vi) but fails (vii): x^I_0 = ⊤ and ⊤ ⊓ π^({0}) ≠ π_({1}) | ✓ (design Check, field `eq_inf_agreeOff`) |
| `Alphabet.traceEntropy` | binary, I = {0}, π^({0}); one coordinate of size 3, trace classes {0, 1}, {2} | 0; (2 log(3/2) + log 3)/3 | ✓ |

## Ownership and sources

- **Scope and ownership.** These are as in the design, plus the comparison with ContinuousRankLatticesAndFiltrationsPartII 4.4(a). Layer 6 stays here, with the sentence on CRL 7.2. The equality case of relabelling is placed in EntropyAndSourceCoding.
- **Not cited.** None of the roadmaps the brief forbids is cited.
- **Sources.** The only source is AAC26, machine-written and unrefereed, and it locates statements only. No passage is copied, and no line number is written in the README, the Lean files or the manifest.
- **Topic.** `metadata.toml` takes `math.PR`. Layers 1–5 and 10 are probability: entropy of partitions, quantiles, Gaussian laws. The lattice strand serves them.

## Numbering moved from the design

The design's Conventions carried the table below, mapping the filed numbering (§1–§7) to the design's sections. The README drops it, because a roadmap carries no target-numbering table, and it is kept here. EntropyProfilesAndGaussianModelsPartII cites this roadmap by the section numbers of the right column, for example "base 4.7". The targets filed for the family's other planned roadmaps use the filed numbering of the left column, and this table translates it.

| Numbering cited by the planned consumers | Here |
| --- | --- |
| §1, definitions: alphabets, sample space, partitions, supports | 1.1, 1.2 |
| §1, definitions: renamings, the renaming group, transport | 2.1 |
| §1, definitions: the entropy H_I and H(I) | 3.1 |
| §1(a) | 2.1, 2.2, 2.3 |
| §1(b) | 3.2, 3.3 |
| §2, definitions: paths, filtrations, common chains | 4.1 |
| §2, definitions: the operations | 4.2 |
| §2, Route: the key identity | 1.3 |
| §2(a) | 4.3 |
| §2(b) | 4.4 |
| §2(c) | 4.5 |
| §2(d) | 4.6 |
| §2(e) | 4.7, with 2.4 |
| §3, definitions: h_x, q_x, μ^I_x | 5.1 |
| §3, definitions: pairing and distance | 5.3 |
| §3, definitions: the norm | 5.4 |
| §3(a) | 5.2, 5.3 |
| §3(b) | 5.3 |
| §3(c) | 5.4 |
| §3(d) | 5.5 |
| §3(e) | 5.6 |
| §4, definitions: column systems and their constructions | 8.1 |
| §4, definitions: row allocations, shift subgradients | 8.2 |
| §4, column axioms CA | 8.3 |
| §4, prime-defect axioms PD, Gaussian functional axioms GF | 8.4 |
| §4, closure conditions; §4(a) | 8.5 |
| §4(b) | 8.6 |
| §4(c) | 8.4, closing remark |
| §4(d) | 8.7 |
| §5, definitions; §5(a) | 7.1 |
| §5(b) | 7.2 |
| §5(c) | 7.3, with 6.1 |
| §5(d) | 7.4 |
| §6, definitions | 9.1 |
| §6(a) | 9.2 |
| §6(b) | 9.3 |
| §6(c) | 9.4 |
| §6(d) | 9.5, with 6.2 |
| §6(e) | 9.6 |
| §6(f) | 9.7 |
| §7, definitions | 10.1 |
| §7(a) | 10.3 |
| §7(b) | 10.2 |
| §7(c) | 10.4 |

## Maintainer notes: re-dispatch

This job was dispatched again after its first run had finished. The package folder then held only `design/`, `reports/` (without this report), `sources.toml` and `target.md`. The first run's output was restored from the job's own copy of its unsubmitted files. That copy lacked the two files under `additions/`, and both were restored from the first run's log, as last written there.

The inputs were checked again before anything was reused:

- content main is at the same commit (7b4b437), with the same Mathlib and Tau Ceti pins;
- the heads of ContinuousRankLatticesAndFiltrations (#6941), its Part II (#7002), RealisationOfMatrixRankFunctionals (#7014) and EntropyAndSourceCoding (#6731) are identical, README and Suggested.lean, to the copies the first run read. The supplier-citation table therefore stands. LatticeSystemsWithRealScalingAndPlaces changed at its head, but this roadmap does not cite it;
- `roadmaps overlaps` (index of 2026-12-17T16:31:30Z) still lists no open pull request that changes this roadmap and no dropped id.

The README, Suggested.lean and the addition were then read in full and spot-checked again:

- the quantile step of the Gram formula;
- the pair axiom: E max(X, X′ + ϑ) = ϑ + E max(X − X′ − ϑ, 0), with X − X′ of variance d_I²;
- the constant-filtration instances of the box inequality;
- the choice of p, q, r in the chain law.

No statement changed. Every check was rerun:

- `lake env lean` on Suggested.lean: exit 0 and exactly the 9 `sorry` warnings quoted above, at the same lines;
- the `#check @` file: exit 0 and 9 `sorry` warnings, with elaborated types identical to the first run's;
- the addition appended to main's EntropyAndSourceCoding/Suggested.lean (with the Tau Ceti import and the `rfl` comparison) and to the file at #6731's head: exit 0 with 16 `sorry` warnings each, and no other message;
- the full gate on a scratch copy: as quoted above (only `git=1`);
- `package_problems`: 0;
- depcheck: as quoted above;
- resolve: the one lead above.
