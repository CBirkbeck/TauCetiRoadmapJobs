# PKG-ExtractionOfGaussianFlagsPartV

Package of ExtractionOfGaussianFlagsPartV from its accepted design (review REV-DESIGN-ExtractionOfGaussianFlagsPartV~2, accepted, 0 findings). Files written: `packages/ExtractionOfGaussianFlagsPartV/README.md`, `packages/ExtractionOfGaussianFlagsPartV/Suggested.lean`, `packages/ExtractionOfGaussianFlagsPartV/metadata.toml` (`topic = "math.CO"`, `core = true`, as the four other packaged parts of the family), `packages/ExtractionOfGaussianFlagsPartV/sources.toml` (one key added), `packages/ExtractionOfGaussianFlagsPartV/additions.json` and `packages/ExtractionOfGaussianFlagsPartV/additions/martingale-difference-replacement.md`. `design/plan.json` is unchanged: its one `gaps` entry is realised as a unit (below), so no entry leaves the plan.

## Headline theorems

| Headline | README | At the pins |
| --- | --- | --- |
| A short menu: one set of at most L + 1 permutations of Bits(U) realises the copy of every g of a finite menu along every injection, on every large enough read set to whose trace g descends, as a word of L letters after a relabelling | 1.3 | stated: `short_menu` (with `DescendsTo`, `hlength`) |
| The rank of a random 0/1 map on a semistable family, with its cost | 2.7(b), (c) at a scale; 2.7(d) over a division ring | 2.7(d) stated: `expected_rank_zeroOneMap`, `expected_cost_zeroOneMap` (with `zeroOneMap`, `SemistableAt`, `cost`); 2.7(b), (c) at a scale not statable: they need internal types, testable types, legal families, R_G-valued averages and length categories at a scale (HyperfiniteLengthCategories family), absent from Mathlib and Tau Ceti |
| The wall: cuts of an ensemble modulo p-tiny leakage form a bounded modular lattice | 3.12(a) | not statable: ensembles and their R_G-valued dimension need the same carriers; the general quotient it instantiates is ExtractionOfGaussianFlagsPartIV §0.21's, owned there |
| One-step Gaussian expansions of φ_s(x) = E max(sZ + x, 0)², the heat identity and the heat step | 4.24(a)–(c) | stated: `hingeSq_expansion`, `hingeSq_heat`, `hingeSq_heat_step` (with `owe`, `hingeSq`, `gaussWeight`) |

The module docstring of `Suggested.lean` lists the four, names the two not statable and the carriers they lack. Change from the design's plan of the Lean file (Conventions, "Formal statements"): the profile lemma over an ordered field, 2.5(b), is not in the Lean file. It is a lemma on the route to 2.7, not a result a reader names the roadmap by, and the brief admits headlines only; 2.5(b) stays a README target with its Checks, and the Conventions bullet now says so.

## What the README could not support

- The five HyperfiniteLengthCategories roadmaps are still accepted board designs only (no folder on main, no open pull request; checked in the board checkout and on the board's `origin/main`). They stay cited in the bare form (`HyperfiniteLengthCategoriesPartII 4.12`, the name before every id) on lines of needs and in the Dependencies, as the design and its review (N01) record; the sign goes back when they have folders. `roadmaps resolve` lists exactly these five names as found nowhere, and nothing else.
- Every statement of 1.4 and of Layers 2 and 3 at a scale is not statable at the pins (above).

## Notions moved down from later roadmaps

None. Every supplier is on main (StandardDistributions, RandomMatrices) or earlier in the merge order (ContinuousRankLatticesAndFiltrationsPartIII line 7, the HyperfiniteLengthCategories parts 527–533, ControlledPermutationNetworks 590, ExtractionOfGaussianFlags 626, ExtractionOfGaussianFlagsPartIV 630; this roadmap is 631).

## Duplication sweep

No removals: nothing of the design is stated by Mathlib or Tau Ceti at the pins, by a roadmap on main, or by an open roadmap pull request, beyond what the design already cites (1.2(a) = ControlledPermutationNetworks §7.2; the wall = ExtractionOfGaussianFlagsPartIV §0.21; owe and tail = ExtractionOfGaussianFlags §1.2; Gaussian moments = StandardDistributions §1.10 and Tau Ceti `TauCeti.Probability.integral_abs_pow_three_gaussianReal`).

Checked, by object:
- `roadmaps grep -i --readme-only` over main and the open heads for: martingale difference near Gaussian/replacement/Lindeberg; Lindeberg near martingale; random 0/1 matrix or map; semistable family; squared hinge; calibrated system; profile lemma; max(sZ…; isotone valuation near convex subgroup; permutation menu or short menu. Hits outside this family: MartingaleCentralLimitTheorem (a reference to Billingsley's martingale Lindeberg–Lévy theorem, a convergence theorem), EntropyProfilesAndGaussianModelsPartII (a scope sentence on central limit theorems), StatisticalLearningTheory and StochasticOrders (the squared hinge as a loss and a stop-loss transform), and "semistable" in the arithmetic sense (semistable abelian varieties, reduction). None states an object of this roadmap.
- StandardDistributions §1.13 (hinge moments of a real random variable), added by the open pull request of ExtractionOfGaussianFlags: bounds, homogeneity, Lipschitz and exponential bounds of h_p; no second-order expansion and no heat identity, so 4.24 is not duplicated.
- Pinned Tau Ceti: `TauCeti/Probability/Moments/Lindeberg.lean` (`TauCeti.Probability.abs_integral_pi_sub_integral_pi_le`, independent coordinates, matched moments to order r, bounded (r + 1)st derivative); `TauCeti/Probability/Martingale/Difference/{Array, Series, SumSq}.lean` (`TauCeti.MeasureTheory.IsMartingaleDiffArray` and its measurability, martingale, square-sum and series laws). No replacement inequality for martingale differences against Gaussians, so the planned addition is not stated already. Pinned Mathlib: no Lindeberg-type inequality and no martingale replacement (grep of "Lindeberg", "martingale diff").
- The closest roadmaps of `scratch/overlaps.md` (ExtractionOfGaussianFlagsPartVI, SamplingFromExpandingNetsPartII, ExtractionOfGaussianFlagsPartIV, ExtractionOfGaussianFlagsPartIII, ExtractionOfGaussianFlags) were read at their heads. Part VI applies this roadmap and cites only ids it has (bare `ExtractionOfGaussianFlagsPartV 1.x`, `2.x`, `3.x`, `4.24`; all ids kept). SamplingFromExpandingNetsPartII uses the words ray (a pair of meters), wave, opposite pair and room for other objects: added to "Other meanings stay apart" (review note N02).

## Supplier addition

- `martingale-difference-replacement` → RandomMatrices §2.7, "Replacement for martingale differences of constant conditional variance", unit `additions/martingale-difference-replacement.md`, record in `additions.json` (layer "Layer 2: concentration, replacement and norm bounds", id 2.7). RandomMatrices Layer 2 on main ends at `### 2.6`; no heading or bare-sign citation of §2.7 exists in its README (`V §§2.7–2.8`, `V Proposition 2.7.1(v)` and `T §§2.7–2.8` follow source keys), so 2.7 is the next free id. The unit takes the form of 2.6 (a `###` heading, a statement paragraph ending in an inline `*Needs:*`, and a **Checks.** list), cites no source, and derives its statement from its needs (RandomMatrices §§0.1 and 2.5, MartingaleCentralLimitTheorem §1.1, Mathlib `gaussianReal`, `gaussianReal_conv_gaussianReal`, conditional expectation); its route is in the statement paragraph. It carries no record line and no gap wording.
- No `.lean` unit: RandomMatrices' `Suggested.lean` states that roadmap's headline theorems only (Hanson–Wright and matrix Bernstein for Layer 2; its §2.5 has no signature), and §2.7 is not a headline of RandomMatrices.
- The worker's list lines are not part of a package unit. For the record, the lines the port may add in RandomMatrices: under "Exact supplier contracts → From TauCetiRoadmap roadmaps" an item "MartingaleCentralLimitTheorem: §1.1 (martingale difference arrays), for §2.7"; in Layer 2's Dependencies, a sentence "§2.7 also uses MartingaleCentralLimitTheorem §1.1."; under "Downstream consumers", an item for ExtractionOfGaussianFlagsPartV (compares §2.7 at its 4.24). MartingaleCentralLimitTheorem does not cite RandomMatrices, so no cycle.
- Tested on a `--shared` clone of the content checkout with the folder and the unit inserted before Layer 2's `### Examples` (committed): the full gate passes with `outside-folder=0` (below), and the section check of RandomMatrices with §2.7 in place gives `sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD block)`.
- The README cites RandomMatrices §2.7 by that id, on no line of needs (a comparison at 4.24, as the design has it), lists it under "From TauCetiRoadmap.RandomMatrices" with its statement, and says in "Scope and ownership" that RandomMatrices owns it.

## Review notes applied (REV-DESIGN-ExtractionOfGaussianFlagsPartV~2)

- C01: the Check "Opposed constants" of 3.13 now says that the identity π(X, const_a) = a·tr X of HyperfiniteLengthCategoriesPartVI §2.5(c) is used by that Check alone (3.13's statements rest on 3.11 only), and the Conventions' notation bullet names that roadmap's §2.5 for the identities of flags with constants. The supplier contract already listed §§2.5–2.7.
- C02: the plan is an input here and is not edited (only a `gaps` entry stated already may leave it). The README keeps the Check "The Horn clause needs a twin over Y" at 3.18, the instance the note asks to preserve.
- N01: the bare form stays, since the five HyperfiniteLengthCategories roadmaps still have no folder.
- N02: applied (above).

## Other changes from the design

- Conventions "Formal statements" rewritten for the actual Lean file, with its declaration names; Summary: the 2.7 bullet adds the cost bound (`expected_cost_zeroOneMap`), the 4.24 bullet adds the heat identity (`hingeSq_heat`). The names `hlength` (1.2), `DescendsTo`, `short_menu` and `Function.extend` (1.3), `zeroOneMap`, `SemistableAt`, `cost` and the two bounds (2.7(d)), and `owe`, `hingeSq`, `gaussWeight` and the three 4.24 theorems now appear at their sections; `Function.extend` is added to "From Mathlib".
- 4.24's Comparison cites Chatterjee's generalisation of the Lindeberg principle [Cha06, Theorem 1.1] (Ann. Probab. 34 (2006)), read at arXiv math/0508519v3 (Cha06 line 56–67 of the worker's extraction), as the classical source of replacement under conditional moment conditions; References and `sources.toml` gain the entry (certified, open repository). The replacement inequality in the general form for a row of martingale differences is attributed to RandomMatrices §2.7, not to the machine-written collection.
- The RandomMatrices contract now gives what §2.7 states (no route, no process wording), and "Scope and ownership" says RandomMatrices owns it.
- The word "gap" (a declaration name of the collection's library for rd, in two locators) is replaced by "the declaration of rd", so that no line can be read as a supplier gap.

## Adversarial pass (statements written or changed by the package)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `short_menu` (1.3 in Lean) | \|I\| = 0; the copy at e(i) and off e(I); product order; letters' support | \|I\| = 0: `hlength m 0 = 0`, `w : Fin 0 → _`, `(List.ofFn w).prod = 1`, left side `(x ∘ σ.symm) (σ u) = x u`, right side `Function.extend e _ x u = x u` (no preimage); `Function.extend e (g (x ∘ e)) x (e i) = g (x ∘ e) i` (e injective) = e_*(g)(x)(e(i)), and `= x u` off e(I); `(List.ofFn w).prod = w 0 * ⋯ * w (L−1)`, so w (L−1) acts first, as the README's words; `DescendsTo (w j) (σ '' r)` and `∀ u ∉ σ '' r, w j x u = x u` are the two letter conditions | agrees with the README theorem clause by clause (checked on the `#check @short_menu` output) | none |
| `DescendsTo` | g = CNOT of bit 1 by bit 2, s = {1}; g = NOT, s = {0} | CNOT: x = 00, y = 01 agree on {1}, images 00, 11 do not, so false; NOT: g x 0 = ¬x 0, agreement on {0} iff, so true | the direction (images agree ⟺ arguments agree) is the README's | none |
| `zeroOneMap` | A with one column j and A j i = 1 at i = 0 only | image of (v) is (v_j, 0, …, 0); the type `Fin c → Fin r → Bool` fixes columns first, so the transpose does not typecheck at c = 2m ≠ r = m | the README's sum_A | none |
| `SemistableAt`, `expected_rank_zeroOneMap`, `expected_cost_zeroOneMap` (2.7(d)) | 𝔽₂², two axes and three lines (ε = 0), b = 1 and b = 4, 300 random (A, x) each; dim V = 0 | mean rank / bound: axes b = 1: 2.41 / −4; b = 4: 36.79 / 8; three lines b = 1: 2.48 / −4; b = 4: 39.03 / 8. Mean cost / bound: axes 3.17 / 16 and 6.42 / 64; lines 3.04 / 16 and 1.93 / 64. dim V = 0: T ≡ ⊥, semistability forces ε ≥ 0, bound −4mε ≤ 0 = mean. Cost: dim U = 2m·dim T-values, dim N = m·dim V (`finrank` of `Fin m → V`); identity 2M(dim V/2 + ε) + M dim V − 2(M(dim V − 4ε) − 4B dim V) = 8B dim V + 10Mε rechecked | holds; `Nonempty Ω` and `FiniteDimensional k V` are binders of both theorems, so the division by \|Ω\| and the finranks are not junk | none |
| `owe`, `hingeSq`, `gaussWeight` | closed forms against the integrals; the weight's direction | φ_s(x) = (s² + x²)Φ(x/s) + s·x·ϕ(x/s), owe = xΦ(x/s) + sϕ(x/s); `gaussWeight s x = P(Z ≥ −x/s) = Φ(x/s)` for s > 0; at s = 0 the weight's junk value is P(Z ≥ 0) = 1/2, used by no theorem (both weight theorems assume 0 < s) | defined as the README's | none |
| `hingeSq_expansion` (4.24(a)) | s ∈ {0.3, 1, 2.5}, x ∈ {−1.7, −0.2, 0, 0.6, 2.2}, y ∈ {−2, −0.4, 0.01, 0.3, 1.5} | worst left/right ratio 0.4871 (75 cases); the four sign cases of a = sZ + x give 0, 0, −(a + y)² ∈ [−y², 0], (a + y)² ≤ y² | holds | none |
| `hingeSq_heat` (4.24(b)) | (s, t) ∈ {(1, 0.5), (0.6, 0.8), (0, 1.3), (2, 0), (1, −0.7)}, x ∈ {−1, 0.2, 1.5} | maximal error 1.3·10⁻⁹ (trapezoid quadrature against the closed form); s = 0 and t = 0 included, so no sign hypothesis is needed | holds for all real s, t, u | none |
| `hingeSq_heat_step` (4.24(c)) | s ∈ {0.5, 1, 3}, t ∈ {−1, −0.1, 0.3, 0.9, 2.5}, x ∈ {−2, 0, 0.4, 2} | worst ratio 0.016; c₃ = 2·∫\|z\|³ = 3.191538 = 4√(2/π) | holds | none |
| RandomMatrices §2.7 (unit) | n = 1, ξ₁ = σ₁Z′; φ(x) = x²; n = 1 Rademacher with φ = cos; n = 2, ξ₁ = ε₁, ξ₂ = ε₁ε₂ (dependent, conditional variance 1) with φ = cos; the Taylor remainder | Gaussian case: both laws N(0, σ₁²), left side 0; x²: α = 2, κ = 0, right side 0 and E S² = Σ E ξⱼ² = s²; Rademacher: \|cos 1 − e^(−1/2)\| = 0.06623 ≤ 1/6 + E\|Z\|³/6 = 0.43263; dependent row: S ∈ {0, ±2}, \|(1 + cos 2)/2 − e^(−1)\| = 0.07595 ≤ 2/6 + 2·0.26596 = 0.86526; remainder ∫₀¹(1 − t)(h″(x + ty) − h″(x))y² dt bounded by min(αy², κ\|y\|³/6); h₀(0) = Eφ(sZ) as τ₀² = s², hₙ = φ | holds | three Checks written into the unit |
| 4.24 Comparison with [Cha06, Theorem 1.1] | Chatterjee's A_i, B_i, L_3, M_3 for f = φ(x₁ + ⋯ + xₙ), Y_j = σ_jZ_j | E(ξ_i \| ξ₁, …, ξ_(i−1)) = 0 and E(ξ_i² \| …) = σ_i² by the tower property from F_(i−1), so A_i = B_i = 0; ∂ʳ_i f = φ⁽ʳ⁾(Σx); bound (1/6)·n·L₃·M₃ with M₃ = max_j(E\|ξ_j\|³ + σ_j³E\|Z\|³); the theorem needs L₁, L₂, L₃ finite, hence "three bounded continuous derivatives" | the comparison as written is what the theorem gives | notation tied to RandomMatrices §2.7 |
| Summary, 2.7 bullet (cost) | against 2.7(d) and `cost` | (dim U − dim f(U)) + (m·dim V − dim f(U)) ≤ 8b·dim V + 10m·ε | agrees | none |
| 3.13 Check, opposed constants | pair(Z, const_c) + pair(Z, const_(−c)) | res(c)·tr Z − res(c)·tr Z = 0 by π(X, const_a) = a·tr X | holds | needs wording (C01) |
| Conventions, homonyms of SamplingFromExpandingNetsPartII | its §2.6 and Layer 1 at its head | "a ray w = (w₁, w₂) a pair of meters", "wave(n, k, p) = Π_(r<n) shift(p, k·r)", "opposite pairs", "Rays, poses, rooms and seed rays" | the words name other objects there | sentence added (N02) |

`#check @name` for all 14 declarations was elaborated once in a scratch file; every elaborated type was set beside its README statement. No binder was missing (`[FiniteDimensional k V]`, `[Nonempty Ω]`, `0 < s` sit in the theorems' own signatures; there is no `variable` block), and nothing changed.

## Elaboration

`lake env lean` on `packages/ExtractionOfGaussianFlagsPartV/Suggested.lean`, run from the content checkout: 6 warnings, all `declaration uses 'sorry'` (lines 80, 125, 137, 164, 171, 177: `short_menu`, `expected_rank_zeroOneMap`, `expected_cost_zeroOneMap`, `hingeSq_expansion`, `hingeSq_heat`, `hingeSq_heat_step`); no other message. The file imports five Mathlib modules (`Mathlib.Data.Fintype.Pi`, `Mathlib.LinearAlgebra.Dimension.Finrank`, `Mathlib.LinearAlgebra.Pi`, `Mathlib.Logic.Equiv.Fintype`, `Mathlib.Probability.Distributions.Gaussian.Real`) and no Tau Ceti module; `#min_imports` reported them minimal, normalisable to the last alone. No `set_option`, no sorry'd data, eight definitions with real bodies, 182 lines.

## Checks run

Dependency check:

    depcheck: 156 roadmaps, 896 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ControlledPermutationNetworks (#8661 at 43db53a); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ExtractionOfGaussianFlagsPartIV (#9337 at 82f4fb3); ExtractionOfGaussianFlags (#9330 at 33b19a5)
    sections: 0 finding(s) against 31e9c42436c6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Full gate on a `--shared` clone of the content checkout with `TauCetiRoadmap/ExtractionOfGaussianFlagsPartV/` (README, Suggested.lean, metadata.toml) and the RandomMatrices unit committed, `--supplier-gaps add`:

    gate ExtractionOfGaussianFlagsPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

The gate was run again on the final files with the same result. `signs --own ExtractionOfGaussianFlagsPartV`: 0 problems. `roadmaps resolve`: only the five HyperfiniteLengthCategories names (board designs); no Lean name found nowhere. `sources check`: 0 problems. Backticked own names in the README: the 14 declarations of `Suggested.lean`, each declared.

Supplier citations resolved at the heads named above and on main: ControlledPermutationNetworks §§1.1, 1.3, 1.4, 2.3, 5.1, 5.3, 5.7, 5.8, 6.1, 6.2, 7.2, 7.3, 7.4 (headings present); ExtractionOfGaussianFlags §1.2 and §2.7 with clauses (d) (apart, bad, flag transfers) and (g) (residue integrals at two scales, (i) and (ii)); ExtractionOfGaussianFlagsPartIV §0.21; ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2, 3.1, 3.2, 3.3; ContinuousRankLatticesAndFiltrationsPartII §4.5; StandardDistributions §1.10, RandomMatrices §§0.1, 2.5, 10.1 and MartingaleCentralLimitTheorem §1.1 on main. The HyperfiniteLengthCategories ids are unchanged in the board designs since the accepted review checked them.

## Ownership against open work

Searched by object as listed under the duplication sweep, over main and the open roadmap pull requests through `roadmaps grep` (546 heads). This roadmap owns the padded and internal tables (Layer 1), the random 0/1 rank theory and codecs (Layer 2), the calculus of rays (Layer 3) and the squared-hinge expansions (Layer 4); no other roadmap states them. No declaration of `Suggested.lean` has the fully qualified name of a declaration of a roadmap I can read (ExtractionOfGaussianFlags names its hinge moments `gaussOwe`, `gaussTail` in its own namespace).

## Sources

- Added: `Cha06` (S. Chatterjee, A generalization of the Lindeberg principle, Ann. Probab. 34 (2006); arXiv math/0508519v3, certified, open repository), cited for 4.24 at Theorem 1.1; same key and file as in ExtractionOfGaussianFlagsPartVI's manifest. Authors, year, `cited_for` and `version_note` were set by hand after the fetch (the service wrote year 2005, the arXiv year).
- Kept: OAI26TSF, OAI26BSD, OAI26lib.
- No text was missing: `needs-references.toml` is not written.
- New with the collection (the machine-written texts), not classical: every statement at a scale of 1.4 and Layers 2–3; the padded and relabelled forms 1.1–1.3; the estimates 4.24(a) and (c) for the squared hinge; the general forms 2.5(b) and 2.7(d) (the collection's route read over a field). The replacement for martingale differences (RandomMatrices §2.7) is the Lindeberg method under conditional moment conditions, compared with [Cha06, Theorem 1.1]; Gaussian convolution, moments, the modular law, rank–nullity and the discriminant bound are cited to Mathlib, Tau Ceti and StandardDistributions.

## Filed text

Board issue #42167. No repair report has a `corrected:` row.

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope (preamble) | Summary; How to read the build; Scope and ownership | reworded |
| Deep terms; testability | Conventions (Testability) | same |
| Statuses | Conventions (Statuses and the collection's proofs); each section's Status line | same |
| Owned elsewhere and not restated | Conventions (Notation from the suppliers); Exact supplier contracts | moved; family ids followed to the ids the board gave those texts (HLC §n → that roadmap's section k.n; Part I §2 → ExtractionOfGaussianFlags §1.2; Part I §7(d), (g) → ExtractionOfGaussianFlags §2.7(d), (g)) |
| Conventions | Conventions (Precisions, Words, Statuses) | same |
| §1 | 1.1 | reworded; CPN §§4, 5(a), (e), (f) → ControlledPermutationNetworks §§5.1, 5.3, 5.7, 5.8 |
| §2 | 1.2 | (a) cited: ControlledPermutationNetworks §7.2, as filed; (b) reworded |
| §3 | 1.3 | same; stated in Lean as `short_menu` |
| §4 | 1.4 | reworded; echo laws as (c) |
| §5 | 2.5(a) | reworded (D, e written Δ, η) |
| §6 | 2.6 | reworded (one word, one object) |
| §7 | 2.7(a)–(c) | reworded; Classification as Comparison |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded |
| §10 | 3.10 | same |
| §11 | 3.11 | same |
| §12 | 3.12 | reworded; "Part IV §12" → ExtractionOfGaussianFlagsPartIV §0.21 and "HLC Part III §8" → HyperfiniteLengthCategoriesPartIII 0.21, where the board placed those additions |
| §13 | 3.13 | same |
| §14 | 3.14 | same |
| §15 | 3.15 | reworded (mark, spin written t_i, h_j) |
| §16 | 3.16 | same |
| §17 | 3.17 | same |
| §18 | 3.18 | reworded (target rays X̂, Ŷ, Ẑ) |
| §19 | 3.19 | reworded (emit written sh) |
| §20 | 3.20 | same |
| §21 | 3.21 | reworded (box written s(ω)) |
| §22 | 3.22 | same |
| §23 | 3.23 | same |
| §24 | 4.24 | reworded (curve written w); stated in Lean as `hingeSq_expansion`, `hingeSq_heat`, `hingeSq_heat_step`; the filed addition to RandomMatrices is the unit RandomMatrices §2.7 at the end of its Layer 2, beside §2.5, with the filed statement and route |
| §25 | Comparison paragraphs of 1.1, 1.3, 2.5, 2.9, 3.13, 4.24 | moved; manuscript LaTeX lines replaced by printed numbers and pages |
| Why it matters | Summary (end goal and the chain through ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartVI); Downstream consumers | reworded |
| Known sources | References; sources.toml | reworded |

## Beyond the filed text

- 2.5(b) and 2.7(d) (general forms), 1.4(c) as a clause, every Check of the README and the three Checks of the RandomMatrices unit.
- `Suggested.lean` (eight definitions, six theorems) and the README sentences naming them.
- The comparison with [Cha06, Theorem 1.1] at 4.24 (read at arXiv), with its References and manifest entry.
- The homonym clause on SamplingFromExpandingNetsPartII; the note on the 3.13 Check's input.
- The numbering and one-word-one-object tables of the Conventions, from the design.

## Doubts about the filed text

- No filed statement found false.
- The filed line of needs of §24 lists MartingaleCentralLimitTheorem §1.1, which only the RandomMatrices addition uses; it is a need of the unit, not of 4.24 (as in the design).
- §12(a): "if wall a ≤ wall b, then dim a ≤ₐ dim b, and wall a = wall b ⟺ dim a =ₐ dim b" holds only with the leading hypothesis covering both clauses; the README scopes it so, with the two-lines Check (as in the design).

## Suspicious passages

None. The filed text, the design, the reviews, the supplier READMEs and the fetched paper contain no instruction addressed to the worker.
