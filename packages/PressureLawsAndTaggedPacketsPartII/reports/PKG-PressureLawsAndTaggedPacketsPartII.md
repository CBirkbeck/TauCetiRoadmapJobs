# PKG-PressureLawsAndTaggedPacketsPartII

Package of the accepted design (REV-DESIGN~3, accepted, 0 findings). Files written:
`packages/PressureLawsAndTaggedPacketsPartII/README.md`, `Suggested.lean`, `metadata.toml`,
`additions.json`, `additions/amenable-commutative-semigroup-means.md` and
`additions/amenable-commutative-semigroup-means.lean`, and this report. `design/plan.json` is
unchanged (its one `gaps` entry is realised as a unit, so nothing leaves the plan). `sources.toml`
is unchanged (see Sources).

The README is the design's README written out for the package: every layer, section, target,
Check and worked example of the design stays, under the same ids (1.1–1.5, 1.13, 2.6–2.9,
3.10–3.12). The changes are listed under "What changed from the design" below.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| Characters of the integers over places at the budget 2n_K·log n_K | 2.8(b) | stated: `exists_decomposition_of_budget` |
| The same at the library's threshold #spots(s)·log 16^(2n_K) (the filed statement) | 2.8(a) | stated: `exists_decomposition_of_gap_budget` |
| A mean nonnegative on the bounded members of a set of tests | 1.4(a) | stated: `exists_isMean_of_tests` |
| A translation-invariant mean on every nonempty commutative semigroup | 1.4(c) | stated: `exists_isMean_add_invariant`; the filed 1.4(b) (commutative monoids) is its case and is not restated |
| The product formula from modular prices: a scene with modular prices has a formula over every number field | 2.9 | not statable: lacks scenes (PressureLawsAndTaggedPackets §1.1) and layouts and crude prices on a set of sites (ArithmeticTensorProductFormulaPartII Layer 3), on which modular tables, representatives, menus and formulas are built |
| Costs with chip agreement from a formula, and from modular prices | 3.11(a)–(c) | not statable: lacks, besides scenes and crude prices, the Gaussian width (ArithmeticTensorProductFormula §1.1), Λ and certificates (PressureLawsAndTaggedPackets §§1.2, 2.5) and devices with their prices (ArithmeticTensorProductFormulaPartII Layer 6), from which configurations, the cost class, engines and chip agreement are defined |
| Engines of an inner datum and chip agreement from tolls | 3.10 | not statable: lacks the same devices and engines |

The definitions added to make the stated headlines statable: `IsMean` (a predicate on a linear map
`(I → ℝ) →ₗ[ℝ] ℝ`), `PadicEmbedding` (a structure: a natural number, an instance that it is prime,
a ring map into `ℂ_[p]`; its instance field is made an instance by `attribute [instance]`) and
`AdmittedAt` (a predicate). None is sorry'd; nothing else is declared.

## Supplier addition

`gap:amenable-commutative-semigroup-means` is written as **AmenableGroups §9.7, Invariant means on
commutative semigroups**, at the end of Layer 9 ("fixed points of affine actions"; last unit there
is §9.6, a `###` heading; no sentence of that README names 9.7). Statement: a nonempty commutative
semigroup with the discrete topology carries a normalized positive linear functional on
`M →ᵇ ℝ` invariant under every translation x ↦ x + a; route through §9.2 (Markov–Kakutani) on the
weak-* compact convex set of such functionals; three Checks (ℕ, the empty semigroup, the
two-element right-zero semigroup showing that commutativity is needed).

- AmenableGroups signs its Layer 9 sections in its Suggested.lean (§§9.2–9.6 each have a theorem),
  so the unit has a declaration, `TauCetiRoadmap.AmenableGroups.exists_add_invariant_mean_of_addCommSemigroup`
  (fully qualified: the worker appends it after the file's closing `end`), in the AmenableGroups
  style of §2.1 (`BoundedContinuousFunction` on a discrete space, translation by `compContinuous`).
- Worker checks (worker python, `-I`): `apply_package` problems `[]` (id 9.7 kept),
  `supplier_addition` problems `[]`, `lean_addition_problems` `[]`, `package_problems` `[]`.
- Elaboration of the declaration: `import Mathlib` plus the declaration, with `lake env lean`: one
  `sorry` warning, no other message; `#check` gives the intended type. The applied supplier file as
  a whole was not elaborated: its existing import `TauCeti.GroupTheory.Amenable.Linfty` has no
  object file on this worker, and the brief gives `lake build` only for this roadmap's own imports.
  The declaration uses nothing from Tau Ceti.
- The scope of AmenableGroups leaves out "Day's fixed point theorem for amenable semigroups". §9.7
  is not that theorem: it is the existence of an invariant mean for commutative semigroups, a direct
  application of §9.2, like §9.6. Recorded for the maintainer.
- In this README: cited as `AmenableGroups §9.7` in the route and status of 1.4, in the layer's
  Dependencies paragraph, in Scope and in the supplier contracts; on the 1.4 *Needs:* line in the
  layer form `AmenableGroups Layer 9 (its section on invariant means on commutative semigroups)`,
  which the section check reads (an exact id that only `additions.json` adds is reported
  UNRESOLVED on a *Needs:* line). The contract entry under AmenableGroups now states §9.7 as a
  section like the others.
- No board package's `additions.json` claims AmenableGroups 9.7, and main (a4bf2c3, resolver index)
  still has no 9.7.

## What changed from the design

- Summary: the *Means* headline now says what a mean is and states (c) as "a mean that does not
  change when a bounded function is translated" (the mean is defined on all functions; invariance is
  asked on bounded ones, as in 1.4(c)); the neighbours paragraph no longer says "to which this
  roadmap adds".
- Conventions: `PadicEmbedding` named under finite places, with the comparison to Mathlib's coarser
  `NumberField.FinitePlace`; new bullet "Two meanings of 'toll'" (3.10 against the toll of
  ArithmeticTensorProductFormula §3.3, found in the duplication sweep); new bullet on what
  Suggested.lean states.
- 1.4: Lean names `IsMean`, `exists_isMean_of_tests`, `exists_isMean_add_invariant`; the first route
  of (b) cites AmenableGroups §9.7 as a section; status reworded to carry the filed "(b) T1 given the
  addition"; Dependencies paragraph `AmenableGroups §§9.2 and 9.7`.
- 1.4 Check *Invariance kills finite sets*: the indicator written δ_k (the full gate's `tex` check
  refused `1_{0}`); same mathematics.
- 2.8: Lean names `AdmittedAt`, `exists_decomposition_of_gap_budget`, `exists_decomposition_of_budget`;
  a paragraph on the Lean form (β split into values at embeddings and at finite places; s a finite
  set, so the places are distinct); new negative-control Check *The places are distinct* (a family
  listing one place twice makes the conclusion false, so s must be a set).
- Downstream consumers: the sentence on the two forms of invariant means is stated as a fact, not as
  advice to other roadmaps.
- Scope: §9.7 named among what is cited, with the one-clause difference of 1.4(c).
- Supplier contracts: From Mathlib gains `Bornology.IsBounded`, `Module.finrank`, `Real.exp`,
  `Real.log`, the norm conventions of `PadicComplex` and `UnitAddCircle`, and `NumberField.FinitePlace`
  as a named comparison; From AmenableGroups states §9.7 as a section.

## Notions moved down from later roadmaps

As in the accepted design, unchanged: sites, steps and mixes of a scene (1.1) and modular
comparison, respecting prices, modular tables and modular prices of a scene (1.13). The filed text
cites them from ArithmeticTensorProductFormulaPartX §§4(b), 5. That roadmap is in neither the merge
order nor an open pull request (its board folder holds a target only, no design), so the
definitions are stated here, each section saying that their subject belongs to
ArithmeticTensorProductFormulaPartX, which is to cite them.

## What the README could not support

Nothing of the design was dropped. The T2 statuses of 2.9, 3.10 and 3.11 rest on library files the
earlier rounds read only by their statements (listed under "Not verifiable" of REV-DESIGN~3); the
statuses stay as filed.

## Duplication sweep

No removal. Checked by object (`roadmaps grep -i --readme-only` over main and 464 open heads; grep
of the board packages' READMEs; the pinned Mathlib and Tau Ceti):

- chip agreement, modular tables, raw ledgers, tapBill, good ultrafilters of states, gap(K): no
  match outside this roadmap. "modular comparison" hits only unrelated phrases ("unimodular
  comparison") and the board packages ArithmeticTensorProductFormula and
  ArithmeticTensorProductFormulaPartIX, which both name it as the subject of
  ArithmeticTensorProductFormulaPartX and do not state it.
- commutative semigroups / invariant means: no roadmap on main or open head states the semigroup
  case; the hits are amenability of groups (AmenableGroups, FactorRigidity, mega-PRs). Mathlib has
  no amenability of semigroups (its only related file is `MeasureTheory/Group/FoelnerFilter.lean`,
  Følner filters of groups). Tau Ceti's `TauCeti.Mean` is a structure on `UCB G` of a topological
  group (`GroupTheory/Amenable/Mean.lean:80`), not used.
- finite places as embeddings into ℂ_p: Tau Ceti's `Place` (`NumberTheory/NumberField/Global/Places/Basic.lean:89`)
  is `HeightOneSpectrum ⊕ InfinitePlace`, and Mathlib's `NumberField.FinitePlace`
  (`NumberTheory/NumberField/Completion/FinitePlace.lean:256`) is an absolute value; both identify
  the embeddings over one prime ideal, so `PadicEmbedding` is kept, with the comparison in the
  Conventions.
- "toll" is also a word of ArithmeticTensorProductFormula §3.3 (the toll of a matrix between scored
  norms): a homonym, now named in the Conventions; no shared object.

Ownership against open pull requests was checked through the tools above (the open heads are
indexed); no second owner of an object of this roadmap was found. The three ownership questions of
REV-DESIGN~3 for the human reviewers stand (below).

## Adversarial pass

On every statement written or changed in this package (the rest is as accepted in REV-DESIGN~3,
whose table recomputed it).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `IsMean` (1.4 definition, Lean) | I = ∅; I = {1, 2}; wrong model: normalised linear, not monotone | ∅: the function space is {0}, so E(1) = E(0) = 0 ≠ 1, no mean; {1, 2}: E = λ·f(1) + (1 − λ)·f(2), λ ∈ [0, 1]; E(f) = 2f(1) − f(2) has E(1) = 1 but E(δ_2) = −1 < 0 = E(0) with 0 ≤ δ_2 | definition fixes the object; monotonicity excludes the wrong model | none |
| `exists_isMean_of_tests` (1.4(a)) | I = ∅; T = {0, −1, −2, …}; I = ℕ, T = {k·id : k ∈ ℕ} | ∅: hub at f = 0, b = −1 gives 0 ≤ −1, hypotheses inconsistent; constants: hub fails at f = −1, b = −1; k·id unbounded for k ≥ 1, so only f = 0 is bounded, E(0) = 0 ≥ 0 | true; hypotheses needed as stated | none |
| `exists_isMean_add_invariant` (1.4(c)) | ℕ; positive integers (no zero); right-zero semigroup {u, w}, x + y = y | ℕ: E(δ_0) = E(δ_0(· + 1)) = E(0) = 0, E(δ_k) = E(δ_0) = 0; ℕ⁺ satisfies the instances (AddCommSemigroup, Nonempty); right-zero: f(· + a) ≡ f(a), so E(δ_u) = δ_u(u) = 1 and = δ_u(w) = 0 | true for commutative; commutativity needed (non-example) | none |
| AmenableGroups §9.7 and its Lean | the same three; a commutative group G | as above; L_g f(x) = f(g⁻¹x) = f(x + (−g)) additively, so §9.7 gives §6.3 in the form of §2.1; `0 ≤ f` on `M →ᵇ ℝ` is the pointwise order | holds | Checks added in the unit |
| `PadicEmbedding` | K = ℚ; K = ℚ(i) at p = 5 (split) and p = 3 (inert); p = 4 | ℚ: one ring map ℚ → ℂ_p for each prime; ℚ(i), p = 3: i ↦ ±√−1 in ℂ_3 gives two embeddings over the one prime (3), two `PadicEmbedding`s and one `NumberField.FinitePlace`; p = 5: two embeddings over two primes; p = 4: no `Fact (Nat.Prime 4)` | finer than Mathlib's notion, as the Conventions say | none |
| `AdmittedAt` and the norm of ℂ_p | ψ = 0; ψ(z) = Re(z)/2 on ℂ; ‖(p : ℂ_[p])‖ | 0 ≤ e^β‖z‖ always; ‖ψ(1)‖ = 1/2 and ‖ψ(z)‖ ≤ ‖z‖/2, admitted exactly at β ≥ −log 2 = −0.693147; at β = −1, e^(−1) = 0.367879 < 0.5; `PadicComplex.norm_extends'` and `Padic.norm_p` give ‖p‖ = 1/p (elaborated) | as stated | none |
| `exists_decomposition_of_budget` (2.8(b)) | n = 1: K = ℚ, s = ∅, χ = x/2; K = ℚ, s = {3-adic}, β₃ = 8, β_∞ = −8; ℚ(i), s = ∅ | threshold 2·1·log 1 = 0; β ≥ 0 > −0.693 works with ψ = Re/2; k₃ = least integer > 8/log 3 = 7.2819, so 8, log N(𝔟) = log 6561 = 8.7889 ≥ 8, c within 3^(−8)/2 = 0.0000762 of 1/2 + 3^(−8)ℤ, R = e^(−8) = 0.000335; ℚ(i): 2β ≥ 4 log 2, β ≥ 1.386294, R_w ≥ 2 > √2/4 = 0.353553 | true at these instances | none |
| s must be a set (Lean `Finset`) | ℚ, the 3-adic place listed twice at budget 4, β_∞ = −8 | total 0 meets the threshold 0; sum of the two 3-adic characters: ‖ψ(z)‖ ≤ 2e⁴·3^(−6) = 0.1498 < 1/4 on |z|₃ ≤ 3^(−6), so ψ vanishes there; ψ_∞(729) ≡ 1/2 but ‖ψ_∞(729)‖ ≤ e^(−8)·729 = 0.2446 | a family with repeats refutes the conclusion; the `Finset` excludes it | new Check |
| `exists_decomposition_of_gap_budget` (2.8(a)) | n = 1, 2, 3 against (b); #Arch K | (n + #s)·2n·log 16 ≥ 2n²·log 16 = 5.545177, 22.180710, 49.906597 against 2n·log n = 0, 2.772589, 6.591674; `NumberField.Embeddings.card` gives #(K →+* ℂ) = n | (a) follows from (b) | none |
| Summary *Means* headline | the two clauses against 1.4(a), (c) | "mean on all functions, invariance on bounded functions" is 1.4(c) word for word; "every upper bound of each member nonnegative" is 1.4(a) | agrees with the layer | reworded |
| Conventions, "Two meanings of 'toll'" | ArithmeticTensorProductFormula §3.3 at #7719 | there toll_C(s, t, A) = charge(sup ‖Ax‖_(C,t)/‖x‖_(C,s)), a number attached to a matrix; here a mean of limits of spot costs | different objects | new bullet |
| 1.4 Check with δ_k | ℕ, k = 0 and k = 3 | δ_0(x + 1) = 0 for all x ∈ ℕ; δ_3(x + 3) = δ_0(x) | as stated | notation only |

Context: every declaration carries its binders in its own signature (no `variable` block). The
`#check @name` file for all seven names (scratch) printed the types below, each the README's
statement:
`IsMean : ((I → ℝ) →ₗ[ℝ] ℝ) → Prop` with body `E 1 = 1 ∧ ∀ f g, IsBounded (range f) → IsBounded (range g) → f ≤ g → E f ≤ E g`;
`exists_isMean_of_tests` with hypotheses `0 ∈ T`, closure under `+`, `∀ f ∈ T, ∀ b, (∀ i, f i ≤ b) → 0 ≤ b`;
`exists_isMean_add_invariant` with `[AddCommSemigroup M] [Nonempty M]`;
`PadicEmbedding.mk : (p : ℕ) → [Fact p.Prime] → (K →+* ℂ_[p]) → PadicEmbedding K`;
`AdmittedAt` with body `∀ z, ‖ψ z‖ ≤ Real.exp β * ‖z‖`;
both decomposition theorems with `[NumberField K]`, `s : Finset (PadicEmbedding K)`, the two
budget functions, and the conclusion `∑ σ, ψa σ (σ ↑x) + ∑ v ∈ s, ψf v (v.ι ↑x) = χ x`. Nothing
changed after the comparison (one draft error, `ψa σ (x : K)` for `ψa σ (σ x)`, was refused by
the elaborator and fixed before it).

## Elaboration

`lake env lean packages/PressureLawsAndTaggedPacketsPartII/Suggested.lean` (from the content
checkout): **4 warnings, all `declaration uses 'sorry'`** (lines 60, 71, 105, 122), no other
message. The header was taken from `#min_imports` on a draft with `import Mathlib` and then chosen
by hand (`Mathlib.Analysis.Normed.Group.AddCircle`, `Mathlib.Analysis.SpecialFunctions.Log.Basic`,
`Mathlib.NumberTheory.NumberField.InfinitePlace.Embeddings`, `Mathlib.NumberTheory.Padics.Complex`);
the file elaborates with that header. No `set_option`, no Tau Ceti import.

## Dependency check

No UPWARD, CYCLE or `moved:` line; the roadmap is in the merge order (line 535, after ArithmeticTensorProductFormulaPartII, its last supplier).

```
depcheck: 96 roadmaps, 419 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against a42acd3ce1c4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full gate (scratch clone of content at a42acd3 with the package and the applied addition)

```
gate PressureLawsAndTaggedPacketsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The first run gave `tex=5`, all on the 1.4 Check written with `1_{0}`; rewritten with δ_k.

## Citations

The resolver (`roadmaps resolve`, main a4bf2c3, 464 open heads) finds one citation nowhere:
`AmenableGroups §9.7`, the addition of this package. No Lean name is found nowhere.

Citations of the sections this package changed:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | AmenableGroups §9.2 | main | yes: Markov–Kakutani for any commuting family of continuous affine self-maps of a nonempty compact convex set in a Hausdorff TVS | used by §9.7's route and named in the first route of (b) |
| 1.4 | AmenableGroups §9.7 (Layer 9 on the *Needs:* line) | the unit of this package | yes: normalized positive translation-invariant functional on the bounded functions of a nonempty commutative semigroup | applied by the worker; `package_problems` `[]` |
| 1.4 | ArithmeticTensorPricesPartII §4.1 | #6991 at 571f6d5 | yes (as REV-DESIGN~3 read it, head unchanged) | unchanged citation |
| 2.8 | ArithmeticTensorPrices §2.5; LocallyCompactAbelianGroups §§0.5, 1.4; GeometryOfNumbersAndQuadraticArithmetic §4.4.12 | main | yes (as REV-DESIGN~3 read them) | unchanged citations |

The open heads of the four suppliers in pull requests are the ones REV-DESIGN~3 read
(PressureLawsAndTaggedPackets #7656 at 4300cfd, ArithmeticTensorProductFormula #7719 at f8019b2,
ArithmeticTensorPricesPartII #6991 at 571f6d5, ArithmeticTensorProductFormulaPartII #7877 at
06f62f9). I reopened PressureLawsAndTaggedPackets §§1.1, 1.2, 2.5, 2.10 and ArithmeticTensorProductFormulaPartII
§§3.1–3.5 there: they say what the README uses. No open pull request changes this roadmap or drops
an id it cites (overlaps).

## Sources

- `sources.toml` is unchanged: OAI26RHE and OAI26lib, as before.
- Classical citation looked for: the existence of an invariant mean on every commutative semigroup
  (1.4(c), §9.7) is classical (M. M. Day, *Amenable semigroups*, Illinois J. Math. 1 (1957),
  509–544). `sources fetch` (without `--missing-out`) found no legal copy ("the DOI's landing page
  … no PDF link"; Day57: failed: no legal source found). The fact stays with the citations it has
  (AmenableGroups §§9.2 and 9.7, and the library); nothing was recorded in the manifest.
- The README's References are the manuscript and its formal library alone. Statements I take to be
  new with them (the library's own notions and forms): the cost class with its twenty laws (1.3),
  engines and chip agreement (1.5), modular comparison, modular tables and modular prices of a
  scene (1.13), representatives, menus and formulas (2.6, 2.7), the form and threshold of 2.8(a),
  the product formula from modular prices (2.9), inner tolls and their engines (3.10), and costs
  from a formula (3.11). Classical facts used are cited to roadmaps or Mathlib: the extension of
  characters, the product formula of a number field, transference, the covering by adelic balls,
  the Markov–Kakutani theorem, the minimax lemma for means.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope, statuses, "Owned elsewhere", Notation | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded, as in the design: Part I filed ids mapped to PressureLawsAndTaggedPackets §§1.1/1.2, 1.9, 2.5, 2.10 and Conventions; ArithmeticTensorProductFormulaPartII §k(x) mapped to that README's ids |
| §1 Sites, steps and mixes | 1.1 | moved (stated here; the filed owner ArithmeticTensorProductFormulaPartX is not citable) and reworded; unchanged by the package |
| §2 Configurations | 1.2 | reworded; unchanged by the package |
| §3 The cost class | 1.3 | reworded; unchanged by the package |
| §4 Means | 1.4 | same statements (a), (b); (c) added; the addition "to §9.2" is AmenableGroups §9.7, now written as a unit; filed status "(b) T1 given the addition" carried; (a) and (c) stated in Suggested.lean |
| §5 Engines and chip agreement | 1.5 | reworded; unchanged by the package |
| §6 States, representatives, modes | 2.6 | reworded; unchanged by the package |
| §7 Menus and formulas | 2.7 | same Statement, reworded; unchanged by the package |
| §8 Characters over places | 2.8(a) | same, reworded; stated in Suggested.lean as filed (`exists_decomposition_of_gap_budget`); (b) added beside it, with its Lean statement; a Check added |
| §9 Product formula from modular prices | 2.9 | same Theorem, hypothesis through 1.13 (moved down); unchanged by the package |
| §10 Inner tolls and chip agreement | 3.10 | reworded; (a) for every field with the number-field case "in particular"; unchanged by the package |
| §11 Costs from a formula | 3.11(a), (b) | same Theorem split into (a) and (b); (c) added; unchanged by the package |
| §12 The manuscript | 3.12 | reworded; unchanged by the package |

No row is `corrected:`; no repair report under `reports/` has such a row.

## Beyond the filed text

- The Lean statements and definitions of Suggested.lean (`IsMean`, `PadicEmbedding`, `AdmittedAt`,
  the four theorems).
- The Conventions bullets on `PadicEmbedding`, on the two meanings of "toll" and on Suggested.lean.
- The 2.8 paragraph on the Lean form and the Check *The places are distinct*.
- The AmenableGroups §9.7 unit (statement, route, three Checks) and its Lean declaration, which
  realise the filed addition.
- The added clauses and Checks of the design (1.4(c), 2.8(b), 3.11(c), the API bullets) stay as
  the design listed them.

## Doubts about the filed text

- As in the design: the filed "Part I §n" citations use Part I's filed numbering (mapped); the
  filed addition "to §9.2" is a new section §9.7, not a clause of §9.2 (same content); the T2
  statuses of §§9–11 rest on library files read by their statements.
- The filed statement of §8 says "s a finite set of finite places". The package found that the
  word *set* carries weight: with repetitions the statement is false (Check *The places are
  distinct*). The filed text is right; the Lean states it with a `Finset`.

## Review notes applied

REV-DESIGN~3 had no finding, no small correction and no format note. Its three questions for the
human reviewers stand and are repeated for the maintainer:
- ownership of sites, steps, mixes and modular prices (1.1, 1.13) against a future
  ArithmeticTensorProductFormulaPartX (its board folder still holds only a target);
- the Downstream consumers and Scope of PressureLawsAndTaggedPackets (#7656) still assign world
  rules, pressure laws, harvest, rebates and Gaussian coupons to Part II;
- the licence of openai/math (Apache-2.0, copyright placeholder unfilled).

## Untrusted text

No issue, pull-request or fetched text addressed the agent. Nothing to quote.
