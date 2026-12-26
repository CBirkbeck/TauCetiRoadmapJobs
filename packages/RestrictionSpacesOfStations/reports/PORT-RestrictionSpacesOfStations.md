# PORT-RestrictionSpacesOfStations

Branch `roadmap/restriction-spaces-of-stations`, head `6d21986e8` ("RestrictionSpacesOfStations: roadmap (README, Suggested.lean, metadata)"), on top of `d665f1f` (the supplier addition ClassicalArithmeticCompletion §3.68, applied by the worker before the port). The commit adds `TauCetiRoadmap/RestrictionSpacesOfStations/{README.md,Suggested.lean,metadata.toml}` and nothing else.

## Checks

**Build.** `lake build TauCetiRoadmap.RestrictionSpacesOfStations.Suggested`:

```
Build completed successfully (6368 jobs).
```

4 warnings, all `declaration uses 'sorry'` (lines 75, 82, 90, 98: the four theorems). No other message.

**Gate.**

```
gate RestrictionSpacesOfStations: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

**Dependency check** (`gate --depcheck … --movable`):

```
depcheck: 136 roadmaps, 680 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

**Section check** (`gate --sections … --base origin/main`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartV; SimultaneousArithmeticRealizationPartII
sections: 0 finding(s) against f72d124025c6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

(Pull-request numbers and commit ids removed from the first line.)

**Binders.** I appended `#check @name` for all nine declarations to the module, built it once, and then restored the file byte for byte. The elaborated types match the README statements:
- `rowSumSize`, `rowHt`, `Clears`: `[Field K] [NumberField K]`, with `[Fintype m] [Fintype n]`.
- `logHouse`: `[Field K] [NumberField K]`.
- `commonPrice`: the same, with α arbitrary.
- `rowHt_mul_le`, `rowHt_add_le`: `Fintype` on every index type.
- `exists_clears_of_commonPrice_lt`, `commonPrice_mul_le`: `[Finite α] [Nonempty α]`, the hypotheses of 1.2(c).

The file has no section variables, and nothing changed.

**Library names.** In the same way, with temporary imports of Mathlib and of `TauCeti.NumberTheory.Height.House` and `TauCeti.NumberTheory.Height.Matrix`, I `#check`ed every library name the README cites: 34 names, all found, then the file was restored and rebuilt. Three statements were confirmed against the README's wording:
- `round_eq_zero_iff` is `x ∈ Ico (−1/2) (1/2)`.
- `Matrix.linfty_opNorm_def` is the largest row sum of `‖·‖₊`.
- `IsLocalization.exist_integer_multiples_of_finite` gives a common integral multiple of a finite family.

`roadmaps resolve` gives the same 4 leads as before, all expected:
- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII exist only as accepted board designs, at lines 526–529 of the merge order, above this roadmap.
- ClassicalArithmeticCompletion §3.68 is on this branch through the supplier addition, but not yet on the remote main.

## Draft pull request body

Three results are reached in the source collection's formal assemblies from named inputs, and each of those assemblies uses, in one step, the headline of the RestrictionSpacesOfStations family:
- every zero of the completed L-function of an elliptic curve over ℚ lies on Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

That headline is stated in RestrictionSpacesOfStationsPartVI: for every fair boat, some printing of its sheets gives hoisted plates that satisfy the nine pages and the gauge law of RestrictionSpacesOfStationsPartII and carry an air satisfying its air page. This first part is the vocabulary that Parts II–VI and the family's other roadmaps apply. Over a number field it defines:
- row heights and clearing prices of matrices;
- guards and the rounding of real matrices;
- kits (integral bases with a bounded Hartley matrix), station fields, slots and station parameters.

On a length category at a scale G, it defines:
- rolling actions with times in the residue field R_G;
- free bars and their exactness;
- radial and sized views.

For the decks of a flow it defines gaps, kernels and a regularised height. It also defines gauges, heights graded against reductions into a hot category. Its headline theorems are:
- the product and sum laws of the row height, common clearing denominators above the common price, and subadditivity of common prices (stated in `Suggested.lean`);
- concavity of depth, and the criterion for a free bar at one time;
- the height inequality for kernels of decks in a good flow;
- the grading on pairs for every weight and for the height of a gauge.

## Dependencies that are still pull requests

- PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartV and SimultaneousArithmeticRealizationPartII are open pull requests that add new roadmaps. They are cited at their heads.
- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are not pull requests. They are accepted board designs, earlier in the merge order. See Unresolved.
- ClassicalArithmeticCompletion is on main. Its §3.68 is the supplier addition on this branch.

## Moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfies the rule:
- it states the one statable headline (sizes and prices), with the five definitions it needs, all with real bodies;
- it names the three unstatable headlines in its docstring, with the missing carriers;
- it has no padding, no sorry'd data and no `set_option`.

It is kept byte for byte, including its imports (`Mathlib.Analysis.CStarAlgebra.Classes`, `Mathlib.NumberTheory.NumberField.House`). No headline that is statable at the pins is missing.

## Supplier replacements and duplication removals

**Supplier replacements: none.** The restatements were already cited at the package stage:
- the house and its submultiplicativity, from Mathlib `NumberField.house` and `NumberField.house_mul_le`;
- the ℓ^∞ operator norm, from `Matrix.linfty_opNorm_def` and `Matrix.linfty_opNNNorm_mul`;
- the regular representation, from `Algebra.leftMulMatrix`;
- common denominators, from `IsLocalization.exist_integer_multiples_of_finite`.

**Duplication removals: none.** I swept by object, over main (`TauCetiRoadmap/` and `Completed/`) and the 511 open roadmap pull requests at their heads (`roadmaps grep`). The objects searched were:
- the row-sum size and `linfty_opNorm`, row heights, clearing and common prices, guards;
- the Hartley coordinates, the regular representation and `basis_repr_norm_le_const_mul_house`;
- coordinates against conjugates;
- rolling actions, free bars, radial views, resolutions of the identity and `CompleteOrthogonalIdempotents`;
- submodularity, the Ruzsa inequality, gaps, quotes, kernels of decks and gauges.

What the sweep found:
- **Main.** The `linfty_opNorm` hits are EffectiveDiophantineMethods and CertifiedModularFunctionComputation, both on real matrices. LinearFormsInLogarithms §3.2 has the house of numbers, not of matrices. "Row height" elsewhere is the height of a row of a linear-form system. No roadmap on main states the row-sum size over the embeddings, row heights of matrices over a number field, clearing prices, or coordinates against conjugates for an arbitrary ℚ-basis with explicit constants.
- **Open pull requests.** "Rolling action" and "free bar" in this sense, radial views and gauges occur only in this family.
- **RestrictionSpacesOfStationsPartIII.** This open consumer cites this roadmap's §§1.1–1.7, 4.15, 5.18 and 5.19 and restates none of them.
- **PressureLawsAndTaggedPacketsPartIV.** Its §2.2 "quotes of a reel" is another object. It is now in the homonym list (below).

**Ownership against open work.** Checked through the tools above:
- No `Suggested.lean` on main or at an open head declares a name in `TauCetiRoadmap.RestrictionSpacesOfStations`.
- The board's list of packages under review is empty.
- This roadmap owns 1.20 and 1.21 because their natural home, LinearFormsInLogarithms, may not be cited as a supplier. Each section says where it belongs.

## Review remarks applied (REV-PKG)

- **C01 (applied).**
  - The comparison of 1.4 now reads "M2 Definition 16.2 and the paragraph after it (pp. 437–438) compare costs through B = (τ(ω_i))".
  - The References entry now reads "16.1.2 and Definitions 16.1–16.2, pp. 437–438".
  - The comparison of 1.1 keeps p. 437, where the definition begins, as the remark allows.
- **C02 (applied in the three places).** PressureLawsAndTaggedPackets §1.10 is now described as "batches and excess, whose first bullet identifies K ⊗ ℝ with ℝ^(Arch K) by the Hartley coordinates and gives the sum of squares at σ and σ̄". The three places are the Conventions, the Scope and the supplier contract. I checked the description against that roadmap's open head: its §1.10 heading is "Batches and excess", and its first bullet holds the identification and 2|σ(y)|².
- **C03 (applied).**
  - The *Needs:* line of 2.9 now reads "ClassicalArithmeticCompletion §§3.4, 3.41 and 3.68".
  - The Layer 2 Dependencies paragraph is unified to the same form.
  - §3.68 is on this branch. It states (i)–(iv) as the contract says, under the hypotheses the README uses (R a PID, π prime, M finitely generated and killed by a power of π).
- **N01 (not applied, unchanged reason).** I signed one id in a scratch copy (`HyperfiniteLengthCategoriesPartII §3.9` on the 2.9 line). The section check then gives `sections: 14 finding(s)`, all `UNRESOLVED: … HyperfiniteLengthCategoriesPartII §…: no roadmap has that name`. The three roadmaps are still board designs with no pull request (`roadmaps resolve`, the open-pull-request index), so the unsigned form and the Conventions sentence that announces it stay.
- **Question for the author (CAC §3.68 Lean declaration).** Not addressed: the port edits no other folder.

## Fixes from the reviewer's read

- **Summary, second paragraph.** It said "Over a number field it measures matrices (row heights, clearing prices …, guards, rounding)". Guards and rounding are about matrices over a normed ring and real matrices, not over a number field (1.3). It now reads "measures matrices by their row heights and their clearing prices …; it bounds real matrices by guards and rounds them; and it defines kits …". No claim was added.
- **Needs of 1.4.**
  - The filed Needs of §4 is "PL §3", which the filed "Owned elsewhere" defines as the PressureLawsAndTaggedPackets Conventions, where the Hartley coordinate is defined.
  - The package had replaced it by §1.10 alone. The *Needs:* line and the Layer 1 Dependencies now cite "PressureLawsAndTaggedPackets Conventions; PressureLawsAndTaggedPackets §1.10".
  - The depcheck and the section check are clean after the change (above).
- **Words with other meanings.** "a *quote* (4.15) is not a quote of a trip" now continues "nor a quote of a reel of PressureLawsAndTaggedPacketsPartIV §2.2". I read that homonym at its open head: a quote of a reel is a shot. It is a comparison only and adds no edge.

Nothing else a mathematician would flag was found: every Check and worked example I evaluated holds (table below). The Summary is about 570 words, at the top of the range for a roadmap of nineteen sections. The overview could still be tightened, but it states only what the layers state.

## Unresolved

- **Unsigned citations.** HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are cited without the section sign on the *Needs:* lines and in the Dependencies paragraphs. The reason is that they have no roadmap pull request, so signing blocks the section check (above). Once they have pull requests, sign their ids on those lines and drop the Conventions sentence that announces the bare form.
- **The collection's library was not opened in this port.** The status "proved in the collection's Lean development" stays as filed. See Doubts.
- **Main has moved.** Main is now at 9546b4a, past the branch base f72d124. The worker rebases at submission.

## Supplier citations changed by this port

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | PressureLawsAndTaggedPackets Conventions | yes (open head) | yes | "Embeddings": Arch K and the Hartley coordinate har_σ(x) = Re σ(x) + Im σ(x) |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes (open head) | yes | titled "Batches and excess"; its first bullet identifies K ⊗ ℝ with ℝ^(Arch K) and gives the sum of squares 2\|σ(y)\|² |
| 2.9 | ClassicalArithmeticCompletion §3.4 | yes (main) | yes | uniqueness of invariant factors over a PID |
| 2.9 | ClassicalArithmeticCompletion §3.41 | yes (main) | yes | structure theorem in invariant-factor form |
| 2.9 | ClassicalArithmeticCompletion §3.68 | yes (this branch, at the end of that roadmap's Layer 3) | yes | (i) d_M concave with the ratio form; (ii) Nakayama; (iii) type (B^m) by d_M and at one time for B ≥ 2; (iv) exactness |

## Adversarial pass

Every value below was recomputed in this port.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions witnesses | logHouse(1/2), logHouse(3); (1, i) over ℚ(i); ⌊±1/2⌉; har on ℚ(i); m(3) at t = 1/2; leakage of ⊤ and 0 | 0 and log 3 = 1.0986; rowHt = log 2 = 0.6931 against 0 for the largest entry; round(1/2) = 1, round(−1/2) = ⌊0⌋ = 0; har_id(i) = 1, har_conj(i) = −1, har(1 + i) = 2 > √2 = 1.414; ⌈1.5⌉ = 2; leak(⊤, 0) = dim X, leak(0, ⊤) = 0 | all hold | none |
| 1.20 N | (1, i) and its transpose; (1, i)·(1, 1)ᵀ; (1, i) + (1, −i); I = J = ∅; (1 + i) as a 1×1 matrix | N = 2 and 1; N(1 + i) = 1.414 ≤ 2·1; N((2, 0)) = 2 ≤ 2 + 2; N(1) = 0 on ∅, 1 otherwise; N = H(1 + i) = 1.414 | holds; rows, not columns, pinned | none |
| 1.1(a)–(b), `rowHt_mul_le`, `rowHt_add_le` | AB above; A = B = (1) over ℚ; x = 3 and x = 1/2 with A = (1, i); empty inner index | 0.3466 ≤ 0.6931 + 0; log 2 = 0.6931 ≤ 0 + 1 with 0.6931 > 0 = max (constant needed); log 6 = 1.7918 = 1.0986 + 0.6931 (sharp); (1/2, i/2): 0 ≤ 0 + 0.6931; empty inner index: AB = 0, 0 ≤ two nonnegatives | holds; sum-law constant needed | none |
| 1.2(b) | a = b = 2 clearing (1/2) at log 2; sum and product | 4·((1/2) + (1/2)) = (4): rowHt 1.386 ≤ 2·0.693 + 1 = 2.386, logHouse(4) = 1.386 ≤ 2.386; product (1/4): 4·(1/4) = (1), rowHt 0 ≤ 1.386 | holds | none |
| 1.2(c), `exists_clears_of_commonPrice_lt`, `commonPrice_mul_le` | α = Unit with (1/2), r = 0.7; α = ∅; α = ℕ with A_n = (1/n); (1/2)·(1/2); b = 0 | set [log 2, ∞), b = 2 works at 0.7; α = ∅: set ℝ, sInf = 0 (`Real.sInf_of_not_bddBelow`), the claim vacuous; α = ℕ: set empty (no b divisible by every n), sInf ∅ = 0 < 1 and no b, so finiteness is needed; log 4 = 1.3863 = 0.6931 + 0.6931; without b ≠ 0, b = 0 clears at 0 | holds; `[Finite α]` needed; `[Nonempty α]` kept as filed (see Doubts) | none |
| 1.3(a)–(b) | weight(1/2 + 1/2), weight(2·1/2); A = B = (1/2), u = v = 0; A = (1/2, 1/2) (u = log 2) times C = (1/2; 1/2) (v = 0); u = −1 | 1 ≤ 1 + 1; 1 ≤ 2·1; weight(1) = 1 ≤ e¹ = 2.718; weight(1/2) = 1 ≤ e^(log 2) = 2; e^(−1) = 0.368 < 1 forces A = 0 | holds | none |
| 1.3(c) | d = 1, A = B = (1/2); the identities of the route expanded; M = (2), x = (3); d = 0 | ⌊1⌉ − ⌊1/2⌉ − ⌊1/2⌉ = −1, weight 1 ≤ e²; ⌊1/2⌉² − ⌊1/4⌉ = 1, weight 1 ≤ e³; bracket expands to d²AB − ⌊dA⌉⌊dB⌉, total ⌊dA⌉⌊dB⌉ − d⌊d(AB)⌉; \|Mx\| = 6 = e^(log 2 + log 3); at d = 0 every matrix is 0 | holds | none |
| 1.4 kits | ℚ; ℚ(i) with b = (1, i); x = 1 + i; the identity of squares at σ = a + bi | H = H′ = (1), scaleCost(ℚ) = 2; H = [[1, 1], [1, −1]], H·H = 2·1, scaleCost = 2 + log 2 + log 2 = 3.386; c = (1, 1), Hc = (2, 0), H′(2, 0) = (1, 1); \|har\| = 2 ≤ 2·1·1, \|σx\| = 1.414 ≤ 2; ((a + b)² + (a − b)²)/2 = a² + b²; s ≥ 2 gives 11s² ≤ s⁶ (16 ≥ 11) | holds; constant 2 in the last bound needed (2 > 1.414) | none |
| 1.21 | basis (1, i) of ℚ(i) | Ω = [[1, i], [1, −i]], ΩᵀΩ = [[2, 0], [0, −2]] = (Tr(ω_jω_k)), det = −4 = d; Ω⁻¹ = [[1/2, 1/2], [−i/2, i/2]], ‖Ω‖ = 2, ‖Ω⁻¹‖ = 1; x = 1 + i: 1.414 ≤ 2·1 and 1 ≤ 1·1.414; R(i) = [[0, −1], [1, 0]], entries ≤ 2 | holds | none |
| 1.5 | num(p) = 2 and 3; ★ℚ(i) | log 2 = 0.6931 and log 3 = 1.0986 lie in [1/2, num p]; dg = 2, rd = log 4/2 = 0.6931, Ram only at 2 (d = −4) | holds | none |
| 1.6 | ((1, 2), t = 1); cell (1, 3/2); band (1, 3); m(n) at t = 1/2 | ℓ = μ = 0.6931, ν = 0.5, self = 0.5·log 2.8854 = 0.5298; 0.3466 ≤ 0.5 ≤ 0.6931 and 0.25 ≤ 0.5298 ≤ 2. On the cell: μ_s = 0.4055, ν_s = 0.3333; t(r − l) = 0.5 ≤ 0.6082 = rμ_s; lμ_s = 0.4055 ≤ 0.5; 0.3333 ≤ 0.4055 ≤ 0.5 = rν_s; μ_s ≤ 0.5. log 3 = 1.0986 > 1. nt = 1.5 ≤ 2 < 2.5 | holds; b ≤ 2a needed for ℓ < 1 | none |
| 1.7 | r ≤ u; dg = 2, \|L\|ₕ = 1, n = N | bar moderate at r would be moderate at u, against 1 ≺_v(u) bar; ent = 2N, area = 2N² | holds | none |
| 2.8 | ℤ/p³, ρ_1 = p; U = 0 and U = p²ℤ/p³; shift on k² | Ker_1 length 1, Im_1 length 2, 1 + 2 = 3; dim ρ_1⁻¹(0) = 1 = 3 − leak(Im_1, 0) = 3 − 2; dim ρ_1⁻¹(p²ℤ/p³) = 2 = 3 − (2 − 1); the shift moves the zone k(1, 0) to (0, 1) | holds; stability of zones excludes the shift | none |
| 2.9(a)–(b) | (ℤ/p³)²; ℤ/p ⊕ ℤ/p³; U ⊓ Ker_t against ρ_(B−t)U for t ≤ 0, t ∈ [0, B], t ≥ B | dim ρ_t = 2(3 − t), depth(1) = 2; depth 0, 2, 3, 4, 4 with increments 2, 1, 1, 0; both sides 0, both of dimension tm, both U | holds; concave | none |
| 2.9(c)–(d) | ℤ/p ⊕ ℤ/p⁵ (B = 3, m = 2, s = 1); ℤ/q, q ≠ p; the identity of the one-time route | ℓ = 6, ℓ(pM) = 4 ≥ 4, but p³M ≠ 0; pM = M ≠ 0 with no B; (B − t)sm − (s − t)Bm = t(B − s)m, at B = 5, s = 2, t = 1, m = 1: 8 − 5 = 3 | ρ_B U = 0 needed in both | none |
| 2.10 | (ℤ/p²)² → ℤ/p², (x, y) ↦ x; ·p on ℤ/p²; X/U for U = ℤ/p² ⊕ 0; ℤ/p³ modulo Im_1; B = 0 | kernel (2, 1), image (2, 1) = (2, 2 − 1); kernel of length 1 with dim ρ_1 = 0 ≠ 1/2, so not free of length 2; X/U ≅ ℤ/p², free (2, 1); ℤ/p free (1, 1); dim U = 0 gives Free(U, 0, m) for every m | holds; kernel hypothesis needed | none |
| 3.11 | diag([x ≥ 1], [x ≥ 2], [x ≥ 3]); max instead of min; first projection of k² with U = k(1, 1); e_x on ℝ³ at 0 ≤ 1 ≤ 3 | slice(1, 2) = diag(0, 1, 0), rank 2 − 1 = 1; with max, id = P(a)P(b) = 0; 1 + 1 − 1 = 1 = leak(p(U), U); (1, 0, 0) and (0, 1, 1) are orthogonal idempotents with sum 1; (e_r − e_l)² = e_r − 2e_l + e_l | holds; min pinned | none |
| 3.12 | g > G; exact split; slot ((1, 2), 1), k = 1 | leakage tiny at G is 0, so ⊆ₐ is ≤; leakage 0 gives exact additivity; dim X = res(0.6931) | holds | none |
| 3.13 | zones U < V; f = 0, w = dim | (A, U, 0) is lucid and not whole; w(f(U)) = 0 < dim U, and no retraction exists | retraction needed | none |
| 4.14 | point decks; gap_0(point 0, y) with ent y = log 2; gap_m(x, 0) | all 0; −0.6931 < 0; 2 ent x − ent x − 0 = ent x | m ≥ 1 needed for gap ≥ 0 | none |
| 4.15 | S = 0; point(a); concavity at a = a′ = 1/2 | b⁰ = 0 through the quote (0, ent x); b(point a) = 0, and (c) reads 0 ≤ 0; the infimum of h + Sd is concave in S | holds | none |
| 4.16 | point(5) and the fresh packet on {0, 1} over ℤ | point(5) ≤ x, but 5 ∉ support | "under" is strictly stronger than ≤ | none |
| 5.17 | labels = ∅, ρ_t = id, ht = dim, δ = 0, lip = 1; D = 0 | dim pull = dim(U ⊓ V) = dim U − leak(U, V); the grading is rank–nullity; a free bar of length 0 has dim 0 | a gauge exists, so the definition is not vacuous | none |
| 5.18 | p ∉ labels; p ∈ labels, D = 2 | both sides 0; dim red_p U = 2 dim U; each rebate term ≥ 0 | holds | none |
| 5.19 | w = dim² on two lines of a plane; w = dim; f = id | dim² obeys the grading (a² + b² ≤ (a + b)²) but fails the product law (4 > 1 + 1) and gives 0 + 4 > 1 + 1; dim gives 0 + 2 = 1 + 1 (modular law); fst maps ker(U × V, g) onto where(U, f, V) | product axiom needed; holds for weights | none |

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Statement: Scope (six parts; the headline of Part VI under PrismAPI; fairness; this part is the vocabulary; Layers 1–5) | Summary; Downstream consumers; Scope and ownership; Layers 1–5 | reworded |
| What the statuses mean | Conventions (Sources and status); every *Status* line and Locators line | same |
| Owned elsewhere (HLC I–III, PL, PL-V, SAR-II, Mathlib) | Conventions; Scope and ownership; Exact supplier contracts | cited: HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9–4.11; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.9, 4.12; HyperfiniteLengthCategoriesPartIII §§1.1, 1.2, 2.4, 2.6–2.8, 3.9, 3.10, 3.12–3.14, 4.15, 4.17 (the filed short §n followed to the section L.n those designs have now); PressureLawsAndTaggedPackets Conventions, §§1.7, 1.8, 1.10 (the filed "PL §2" followed to §§1.7–1.8); PressureLawsAndTaggedPacketsPartV §§1.1–1.2; SimultaneousArithmeticRealizationPartII §§1.1–1.2 |
| Notation and conventions | Conventions | reworded (the filed "house" is logHouse here; the two "trim"s are named apart) |
| §1 | 1.1(a)–(b) | reworded. The filed citation "LinearFormsInLogarithms §3.2" for the house is carried as cited: Mathlib `NumberField.house`, `NumberField.house_mul_le`, because that roadmap may not be cited as a supplier |
| §1, the addition (row-sum size) | 1.20, recalled by 1.1(c) | moved: stated in this roadmap, because its filed home may not be cited as a supplier; the section says where it belongs |
| §2 | 1.2(a)–(c) | reworded. The filed common denominator "LinearFormsInLogarithms §3.3" is carried as cited: Mathlib `IsLocalization.exist_integer_multiples_of_finite`, the declaration the filed route names for the Lean |
| §3 | 1.3 | reworded |
| §4 | 1.4(a) | reworded. The filed Needs "PL §3" (the Conventions, by the filed Owned-elsewhere line) is cited as PressureLawsAndTaggedPackets Conventions and §1.10; this port restored the Conventions on the *Needs:* line |
| §4, the addition (coordinates against conjugates; regular representation) | 1.21, recalled by 1.4(b) | moved, as for §1's addition |
| §5 | 1.5 | reworded |
| §6 | 1.6 | reworded |
| §7 | 1.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9(a)–(d) | reworded |
| §9, Classification (classical half) | 2.9, the classical half | corrected: RT-RestrictionSpacesOfStations~1b/F01. Filed: "for M of the addition (finitely generated, π^n M = 0)". The package had "a module of finite length". The repair wrote "a finitely generated module M killed by a power of π", the filed hypothesis |
| §9, the addition (torsion lengths, type (B^m), (i)–(iv)) | ClassicalArithmeticCompletion §3.68, on this branch | moved: placed at the end of that roadmap's Layer 3, not "after §3.41", by the placement rule; the statement is as filed |
| §10 | 2.10 | reworded |
| §11 | 3.11 (with the added 3.11(d)) | reworded |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded |
| §14(a), (b), (e) | 4.14 | reworded |
| §14(c) | 4.14(c) | corrected: REV-DESIGN-RestrictionSpacesOfStations/F03. Filed: "(c) gap_m(x, 0) = ent x; …". Now: "(c) Under the flow laws: gap_m(x, 0) = ent x; …". The filed parenthesis "(no laws needed)" names the facts its proof uses (RT-RestrictionSpacesOfStations~2b/C01) |
| §14(d) | 4.14(d) | corrected: REV-DESIGN-RestrictionSpacesOfStations/F03. Filed: "(d) For x full and m ≥ 1: …". Now: "(d) Under the flow laws, for x full and m ≥ 1: …" |
| §15 | 4.15 | reworded |
| §16 | 4.16 | reworded |
| §17 | 5.17 | reworded |
| §18 | 5.18 | reworded |
| §19 | 5.19 (with the added 5.19(d)) | reworded |
| Why it matters (supplier roadmap; end goals) | Summary, first two sentences; draft pull request body | reworded: the end goals (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) and the chain through RestrictionSpacesOfStationsPartVI and RestrictionSpacesOfStationsPartII are carried |
| Known sources | References | reworded (printed numbers and pages for the LaTeX line numbers) |

## Beyond the filed text

Carried from the package:
- 1.1(c) and 1.4(b), which recall 1.20 and 1.21;
- 3.11(d), resolutions of the identity in a ring;
- 5.19(d), the grading on pairs for every weight;
- the witnesses in the Conventions and every Check;
- the Lean statements of the sizes-and-prices headline and their five definitions;
- in ClassicalArithmeticCompletion §3.68: the Tau Ceti and Mathlib citations of its route, and its negative Check for π^B M = 0;
- the homonyms gap, roll and kernel.

Added in this port:
- the homonym "a quote of a reel of PressureLawsAndTaggedPacketsPartIV §2.2";
- PressureLawsAndTaggedPackets Conventions on the *Needs:* line of 1.4 (the filed "PL §3");
- the description of PressureLawsAndTaggedPackets §1.10 by its heading and first bullet.

## Doubts about the filed text

- **§3(c).** With Mathlib's log 0 = 0, all five matrices are 0, and so guarded, at d = 0, not only the first and the fourth. The filed sentence is true as it stands and is carried as filed.
- **§2(c) and the 1.2(c) clauses stated in Lean.** "α nonempty" is not needed for the attainment or the product law. For α empty the price is the junk value 0, and both hold. The hypothesis is kept as filed.
- **The status "proved in the collection's Lean development".**
  - I did not open the collection's library in this port. No file of it was fetched.
  - The accepting review read 8 of its 29 cited files, and found every declaration name it checked there.
  - The status stays as filed in every Locators line.
- **LinearFormsInLogarithms.** The filed text cites it (§§3.2–3.3) and files two additions to it. That roadmap may not be cited as a supplier. So the additions stand as 1.20 and 1.21 here, each saying where it belongs, and the house and the common denominators are cited from Mathlib. This was recorded at the package stage as well, for the humans to decide.

## Suspicious text

None. The supplier READMEs, the open heads and the package reports read in this job contain no instruction addressed to the worker.


Pull request: #9131 (roadmap/restriction-spaces-of-stations at 6d21986)
