# PORT-ExtractionOfGaussianFlagsPartIII

- Branch: `roadmap/extraction-of-gaussian-flags-part-iii`
- Head commit: `0371f12a1` "ExtractionOfGaussianFlagsPartIII: roadmap (README, Suggested.lean, metadata)". It sits on `6f9803f58`, the worker's commit that applies the CATZeroSpaces supplier addition (§1.4). That commit sits on origin/main `2db788d5d`.
- Files: `TauCetiRoadmap/ExtractionOfGaussianFlagsPartIII/{README.md,Suggested.lean,metadata.toml}`. Nothing else changed outside the folder beyond the worker's supplier-addition commit.

## Build

`lake build TauCetiRoadmap.ExtractionOfGaussianFlagsPartIII.Suggested`:

```text
⚠ [4117/4118] Built TauCetiRoadmap.ExtractionOfGaussianFlagsPartIII.Suggested (8.3s)
warning: TauCetiRoadmap/ExtractionOfGaussianFlagsPartIII/Suggested.lean:52:8: declaration uses `sorry`
Build completed successfully (4118 jobs).
```

There is one warning, the `sorry` of `exists_sample_abs_sub_tsum_le`, and nothing else.

## Gate

```text
gate ExtractionOfGaussianFlagsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at afc263f)
```

Dependency check (`gate --depcheck … --movable`):

```text
depcheck: 162 roadmaps, 893 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at afc263f)
sections: 0 finding(s) against 2db788d5db68 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

This roadmap serves three arithmetic results, which the source collection's formal proofs reach from named inputs. They are: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those proofs pass through the vertical flux reduction of VerticalFluxReductionPartIII. One of its two inputs is the extraction theorem for Gaussian flags, stated in ExtractionOfGaussianFlags and proved in ExtractionOfGaussianFlagsPartVI from the first half in ExtractionOfGaussianFlagsPartIV. That first half starts from the raw cube theorem proved here.

The setting is the hyperreal framework of HyperfiniteLengthCategories: a scale G with residue field R_G, and an object V of a length category whose flags carry an L² distance and midpoints. The object V has no port: dim V = 1, id + id is injective, and at a clock of the size of ledgerD no permutation net of the port's sizes satisfies the Poincaré inequality for flags. V also has the gossip property: noisy midpoint recursions run up to iterCap steps.

Layer 1 turns this failure into a *charge*. It sizes bit matrices and the seeds of a mixed generator, made of column renamings, the row gates of a file and one-column flips on a piece. It builds a calculus of energies of permutations, with noisy midpoint steps and commuting involutions, and smooths a non-expanding witness along a right lazy walk with midpoint errors. That gives the power law, res(n)·edge ≤ 100·variance, and the charge theorem: a family of flags on bit matrices with a price r, whose renaming and gate energies are at most r/cols⁸ and whose one-column flip energies are at most 2⁸⁰·r. Layer 2 turns a charge into a *raw cube*, by padding masks of columns with a dummy matrix, midpoint runs over random disjoint blocks, stability, the drift of a mean square along random roads, a signal on singletons, and moving blocks by permutations. Two-sided sampling then freezes the pair statistics on a power of V. The raw cube is a cube of flags on a stack of V, indexed by sets of columns, with a signal on singletons, linear growth and small gate, renaming and rectangle errors.

Its Lean file states the standard two-sided sampling lemma against Mathlib, with `PMF` and a finite support. The power law, the charge theorem and the raw cube theorem are named there as not statable at the pins, together with the carriers they lack. The pull request also adds CATZeroSpaces §1.4, the averaged quadrilateral inequality for commuting permutations of a finite set over a linearly ordered field, at the end of that roadmap's Layer 1; §1.3 here cites it.

## Dependencies that are still pull requests or board texts

- Open roadmap pull requests that this roadmap uses (*Needs:* lines, or the Dependencies paragraphs of the layers):
  - SamplingFromExpandingNets (cited on the *Needs:* lines);
  - ExtractionOfGaussianFlags (Conventions, §§2.4 and 2.5);
  - ExtractionOfGaussianFlagsPartII (§§1.2 and 4.15).
- Accepted board designs, not yet pull requests, signed in the Dependencies paragraphs and named in the closing clauses of the *Needs:* lines:
  - HyperfiniteLengthCategories and its Parts II, III, IV and VI.
- Compared only, not dependencies: MetricPoincareInequalities and ArithmeticTensorProductFormulaPartV (open pull requests), at the Comparison lines of 1.3, 1.6 and 1.7.
- On main: CATZeroSpaces (with §1.4 added by this branch) and ApproximateNashEquilibria §3.1.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the required form:

- One headline is statable at the pins, 2.16(c), and it is stated.
- The module docstring names the power law (1.7), the charge theorem (1.8(b)), the raw cube theorem (2.17(c)) and the residue form 2.16(a) as not statable, with the carriers they lack.
- There is no padding, no sorry'd data and no `set_option`.
- The imports are two Mathlib modules: `Mathlib.Analysis.SpecialFunctions.Log.Basic` and `Mathlib.Probability.ProbabilityMassFunction.Basic`.

The file is byte-identical to the package's.

**Signature and imports check.** I appended `#check @TauCetiRoadmap.ExtractionOfGaussianFlagsPartIII.exists_sample_abs_sub_tsum_le` and `#min_imports` to the file and elaborated it once with the build command above. Then I removed both lines and rebuilt.

- The elaborated type keeps every binder of README 2.16(c): `[Fintype I]`, `P : PMF J`, `P.support.Finite`, `10 ≤ b`, the bound of `f` on the support, `Real.log (Fintype.card I) ≤ b` and `b ^ 8 ≤ n`.
- The conclusion is the README's: `∃ x : Fin n → J, (∀ k, x k ∈ P.support) ∧ ∀ i, |(∑ k, f i (x k)) / n − ∑' j, (P j).toReal * f i j| ≤ 1 / b`.
- No binder was lost and nothing changed.
- `#min_imports` printed "Imports are minimal."

## Supplier replacements and duplication removals

**No new removals.** These are the existing citations, re-checked at their sources:

- the two recalled inequalities of 2.10, and the bound d² ≤ dim V: SamplingFromExpandingNets §2.8(a) and §2.8(d), at the head afc263f;
- the extension of injections: Mathlib `Equiv.Perm.exists_extending_pair`, `Mathlib/Logic/Equiv/Fintype.lean`;
- the cardinalities: Mathlib `Nat.card_prod` and `Nat.card_fun` (`Mathlib/SetTheory/Cardinal/Finite.lean`, namespace `Nat`, lines 230 and 249), `Fintype.card_finset` (`Mathlib/Data/Fintype/Powerset.lean:29`), `Nat.card_perm` (`Mathlib/Data/Finite/Perm.lean:36`) and `Nat.factorial_le_pow` (`Mathlib/Data/Nat/Factorial/Basic.lean:183`), all at the Mathlib pin 9a422c5.

**Supplier addition.** The general averaged quadrilateral inequality of the filed §3 is CATZeroSpaces §1.4, applied by the worker under the id the package gave it. The *Needs:* line of 1.3 now cites it by id, `CATZeroSpaces §1.4`, in place of the package's description "CATZeroSpaces Layer 1 (its section on …)". The section check resolves it (0 findings).

**Duplication sweep.** I swept by object against main and the open roadmap pull requests with `roadmaps grep`, and read the family packages on the board.

- *Two-sided sampling.*
  - ApproximateNashEquilibria §3.1 (main) states the one-sided form, which 2.16(c) applies to both signs.
  - ObstructionToMixing applies §3.1 inline in its 4.20(a) and states no general two-sided lemma.
  - No Lean declaration on main or at an open head has a finitely supported `PMF` with a supported sample.
  - `library-matches.md` lists only `tsum` and average identities, none of which selects a sample.
  - So 2.16(c) stays owned here.
- *Averaged quadrilateral inequality.* Owned by CATZeroSpaces §1.4 and cited. Its translation case is in ArithmeticTensorProductFormulaPartV's addition, compared only.
- *Midpoint averaging, Jensen along a walk, and the witness form of a Poincaré inequality.* MetricPoincareInequalities §§2.5–2.7 and 3.9 and SamplingFromExpandingNets §§2.8–2.9 state them for exact midpoints and real or flag values. Here they carry midpoint errors and residue values, compared only, as the package had them.
- *The other objects.* Charges, smoothings, runs over masks, roads, prints and raw cubes have no other owner. ExtractionOfGaussianFlagsPartIV consumes them, citing 1.1, 1.4, 1.8, 2.9–2.11 and 2.15–2.17, all of which exist here.

Nothing was removed.

**Ownership against open pull requests.** Checked:

- against the 166 open roadmap pull requests listed for this job, through `roadmaps grep`;
- by reading the heads of SamplingFromExpandingNets, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartIV, MetricPoincareInequalities, ArithmeticTensorProductFormulaPartV and ObstructionToMixing.

No object stated here has another owner. No declaration of `Suggested.lean` shares a fully qualified name with a declaration of a readable roadmap.

## Changes made in the port (each a reviewer-style fix)

1. *Needs:* line of 1.3: `CATZeroSpaces Layer 1 (its section on the averaged quadrilateral inequality for commuting permutations)` → `CATZeroSpaces §1.4`. The unit is now applied on this branch, so the id resolves, as the package's report said it would.
2. Summary, end-goal chain. The package wrote "VerticalFluxReduction carries the extraction theorem on to the arithmetic statements". VerticalFluxReduction's accepted design says otherwise: it does not treat the vertical flux reduction, which VerticalFluxReductionPartIII states with the extraction theorem as one of its two inputs. The Summary now names that chain.
3. Summary, length and hypotheses. Shortened, and the power law now carries its real hypotheses: testable nonempty vertex and seed types, with testable draws and tosses of length n, as 1.7 has them. The raw cube's object is named as a stack of V. No claim was added.
4. Downstream consumers. ExtractionOfGaussianFlagsPartIV cites 2.15 and 2.16 as wholes, besides 2.15(a) and 2.16(a), so the entry now lists 2.15 and 2.16.

The review's remark C01 (the §1.4 collision) needs no change at the port. It is recorded under Unresolved. The review gave no format notes.

## Adversarial mathematics pass

Values were computed with exact rationals, and random tests on the line where stated. B stands for res(β), which exceeds every standard number. I re-read every section; the table lists the computations.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) sizes | exponents in β | \|Row\| = 2^60·β^1500; h = cols·chunks·height = 2^60·β^1600; \|Gen\| exponent 2 + cols² + cols + 2·height ≤ 3·height since cols² + cols + 2 ≤ β^500 | holds | none |
| 1.1(c) room | s = (3β^500 + 1)β^1100 | 2^40·s ≤ 2^42·β^1600 ≤ 2^60·β^1600 = h; at n = 2^20·ℓ, s > 2^20·β^1600 gives 2^40·s > h (Check) | holds; the Check fails as it says | none |
| 1.2 dyadic padding | J = {a, b, c}, K = [4] | avg_J = 1/3, avg_K = 1/4; 1/3 ≤ 2·(1/4) = 1/2 and 1/3 > 1/4 | the factor 2 is needed; 50 from 100 | none |
| 1.3(a) perturbation | dim V = 4, t = 1/4 | e(x, y) − e(z, w) = 7/4 > 2ε = 1; (1 + dim V)·ε = 5/2 ≥ 7/4 | dim V = 1 needed; (f) holds | none |
| 1.3(b) step | X = (0, 1), swap, exact midpoints | var X = 1/2, E = 1, var Y = 0 = 1/2 − 1/2 | equality | none |
| 1.3(c) commutation | S₃: g = (0 1), h = (1 2) on 0, 1, 2 | E(g) = E(h) = 2/3; gh = 0→1→2→0, E(gh) = 2 > 4/3; second claim 2 ≤ 8/3 | the hypothesis is needed | none |
| 1.3(c) / CATZeroSpaces §1.4 | unit square, coordinate flips | E(g) = E(h) = 1, E(gh) = 2: equality in (ii) and (iii) | holds | none |
| 1.4(a) conjugation | A = ren p, B = cflip | E(ABA⁻¹) ≤ 2(2E(A) + 2E(B)) + 2E(A) = 6E(A) + 4E(B) | holds | none |
| 1.4(c) | one bit | var = e/2 = (0 + e)/2 | holds | none |
| 1.5(c) right walk | (0 1)∘(1 2) at 2 | right: 2 → 1 → 0; left (SamplingFromExpandingNets §2.9 at afc263f, increasing order): 2 → 2 → 1 | conventions are distinct, as stated | none |
| 1.7 potential | u(t) = N + 20t | per-step slack W/50 + 84W/10000 = 71W/2500 ≤ W; T(n) ≤ 2W/21; 8/21 + 6/50 + 12/10000 = 26363/52500 ≈ 0.50215 < 1; constant weight gives 10307/2500 = 4.1228 > 1 | contradiction holds; the weight is needed | none |
| 1.7(a) every object | ε = W/(5000(1 + dim V)N) | 2(1 + dim V)ε·21N = 84W/10000; 6N(1 + dim V)ε = 12W/10000 | same constants | none |
| 1.8(a) | generator weights; transposition (i₀ j) | 1/2 + 1/4 + 1/4 = 1; 6·8p + 4·4·4·res(chunks)p ≤ 112·res(chunks)p ≤ 200·res(chunks)p | holds | none |
| 1.8(b) bills | p = 100r/res(cols)^10 | 8p ≤ r/res(cols)⁸ iff res(cols)² ≥ 800; res(chunks)·200p = 20000·2^60·r, with 20000 ≤ 2^20 = 1048576 | holds | none |
| 2.9(b) slots | 4 columns, S = {0}, T = {1}, p = (0 1) | pad_S = (x0, y1, y2, y3); pad_T(ren p x, y) = (y1, x0, y2, y3); with σ_T = 1, y0 appears | holds; the slot is needed | none |
| 2.10 soft comparison | 20000 random reals, t ∈ (0.01, 10); x = z = 0, y = 1, w = 1 + s | always ≤; at t = 1/s, 3s + 2s² + s³ ≥ 2s + s² | holds | none |
| 2.10 midpoint bound | 1000 random quadruples on the line | d(mid(x, w), mid(y, z))² = (D(x, y) + D(w, z))/2 − Γ/4 exactly; Γ(0, 1, 0, 1) = 4, Γ(0, 0, 1, 1) = 0 | identity, sign and 1/4 correct | none |
| 2.12 error budget | res(rounds)·4φ/δ | 4/B^150 | ≤ 1 | none |
| 2.13(c) drift | x = B = 10 | (4/x^46 + 16/x^1000)/(1/x^45) = 0.4 | ≤ 1 | none |
| 2.14(c), (d) | constants | 2(4/100 + 6/1000) = 23/250 = 0.092 ≤ 0.112; (1/100 − 6/10000)/24 = 47/120000 ≈ 0.000392 ≥ 1/100000 | holds | none |
| 2.15(b), (c) | res(cols) = x = 10, B = 10 | 2/x² + 6/x⁴ = 103/5000 ≤ 1/10; ((x³ + 1)²/x^45 + 6/x^100)/(1/x^38) ≈ 0.1002 | holds already at 10 | none |
| 2.16(c) | b = 10, n = 10⁸ | ε = 1/200, 2nε² = 5000 = b⁴/2 > log 2 + 10 ≈ 10.693; one-sided bound of (b ± f)/(2b), times 2b, gives 1/b | holds | none |
| 2.17 rectangles | deck columns u ≠ v | shape of ({u, v}, {v}, ∅, {u}) is S = {u}, T = ∅, A = {v}, B = ∅; orthonormal gap 1 + 1 + 1 + 1 − 2 − 2 = 0; ({u}, {v}, {u}, {v}) has gap 8 | holds | none |
| Conventions witnesses | Γ cyclic order; S3 | Γ(0, 1, 1, 0) = 0, Γ(0, 1, 0, 1) = 4; cols·chunks = 2^60·β^1100 = 2^60·ℓ | holds | none |
| Supplier statements | SamplingFromExpandingNets §§1.6(c), 2.8(a), 2.8(d), 2.9 at afc263f; ExtractionOfGaussianFlags §§2.4(b), 2.5(c) and ExtractionOfGaussianFlagsPartII §§1.2(d), 4.15(c) at their heads; ApproximateNashEquilibria §3.1 on main | read; each states what is used, with the hypotheses used (Port as an existential over sizes, so its failure covers the padded K of 1.2) | holds | none |

No statement was found false and none was changed.

## Unresolved

1. **CATZeroSpaces §1.4 is claimed twice.** ArithmeticTensorProductFormulaPartV's open pull request also adds a §1.4 to CATZeroSpaces: the translation case, real-valued. The second of the two to merge renumbers its addition and its citations. If that pull request merges first, this branch's unit becomes §1.5 and these citations follow it: the *Needs:* line and Comparison of 1.3, the Layer 1 Dependencies, Scope and ownership, and the supplier contract. Until then the README names their addition only by description ("the section … that ArithmeticTensorProductFormulaPartV adds at the end of CATZeroSpaces Layer 1"), so neither text cites the other's id.
2. **HyperfiniteLengthCategories and its Parts II, III, IV and VI are accepted board designs only.**
   - They are neither on main nor in a pull request, and `roadmaps resolve` lists them as found nowhere (the five leads of `citations.md`).
   - I checked every cited id against their designs on the board, and each exists with the cited subject: HLC §§2.5, 3.6, 3.8 and 4.9–4.12; HLC-II §§1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.13 and 5.14; HLC-III §§2.4, 3.9, 4.15–4.17; HLC-IV §§1.2–1.4; HLC-VI §§3.10, 4.11 and 4.13.
   - As in the package, these are signed in the Dependencies paragraphs and named in a closing clause on the *Needs:* lines. A signed citation on a *Needs:* line would be UNRESOLVED for a board-only roadmap.
3. **ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII are now open pull requests.** Their sections (§§2.4, 2.5; §§1.2, 4.15) could move from the closing clause onto the *Needs:* lines, signed. I kept the accepted form, which passes every check. The move is optional and would make scheduling finer.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope paragraph | Summary; Scope and ownership | reworded |
| What the statuses mean | Conventions (Statuses and sources); the Status lines | reworded |
| Owned elsewhere; notation | Conventions (The suppliers' sections; Notation); Exact supplier contracts | reworded; supplier ids at the ids of their layers |
| Conventions (e, E_X, D, Γ, sizes) | Conventions (Energies; Sizes) | same; steps renamed ℓ |
| §1 Sizes and the room of a clock | 1.1 | same (Route_n renamed Seeds_n) |
| §2 The witness of a failed port | 1.2 | same |
| §3 Energies along permutations | 1.3, with 1.3(f) added; the general addition in CATZeroSpaces | (a), (b) first claims cited: SamplingFromExpandingNets §2.8; the rest same; the general addition cited: CATZeroSpaces §1.4, on this branch with every filed clause; the *Needs:* line of 1.3 cites it by id |
| §4 Flips and grains | 1.4 | same (single and grain renamed cflip and pflip) |
| §5 Draws and the lazy walk | 1.5 | same (walk renamed right walk) |
| §6 Trails | 1.6, with 1.6(e) added | same (trail renamed smoothing) |
| §7 The power law | 1.7, with 1.7(a) added | same |
| §8 Files and the charge | 1.8 | same (Difference as Comparison, printed pages for the lines of build/main.tex) |
| Layer 2 preamble (φ, δ, μ) | Conventions (Sizes) | same |
| §9 Padding | 2.9 | same |
| §10 Mean squares and padding costs | 2.10, with 2.10(c) added | the two opening inequalities cited: SamplingFromExpandingNets §2.8(a); the rest same |
| §11 The board and good runs | 2.11 | same (span and Pair renamed Col[a, b) and Lengths) |
| §12 Stability | 2.12 | same |
| §13 Roads and drift | 2.13 | same (weight and toll renamed pot and fare) |
| §14 The signal | 2.14 | same |
| §15 Moving blocks | 2.15 | corrected: F02 (repair of the design, FIX-DESIGN-ExtractionOfGaussianFlagsPartIII~2). Filed (b) and (c) had no run in scope; carried with "let Y be good for (f, X, r); in (b), let j ∈ Time and w be a stream" |
| §16 Freezing on a stack | 2.16, with the standard form as 2.16(c) | same; the standard form is a clause, stated in `Suggested.lean` |
| §17 Prints and the raw cube | 2.17 | same |
| Why it matters (end goal) | Summary, first paragraph; Downstream consumers | reworded |
| Known sources | References; `sources.toml` | same (printed pages for build/main.tex lines) |

The port touched §3 (the *Needs:* line of 1.3) and the end-goal paragraph (the Summary). Both rows above are their final state. No other filed section was touched.

## Beyond the filed text

- The clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c) state the dim V = 1 results for every object. 2.16(c) states the standard form as a clause.
- The Conventions: numbering, sizes with (S1)–(S3), the direction witnesses, and the renamings of homonyms.
- All Checks except the one filed Check of 1.4.
- The comparisons of 1.2, 1.5 and 1.6 with SamplingFromExpandingNets.
- The fourth Summary headline (two-sided sampling).
- In the CATZeroSpaces addition: its Checks and the Lean form of (ii) and (iii).
- In the Summary, the chain through the vertical flux reduction of VerticalFluxReductionPartIII, taken from VerticalFluxReduction's accepted design on the board ("Those proofs reach it through the vertical flux reduction of VerticalFluxReductionPartIII, which derives the flux theorem … from two inputs: the strictification theorem … and the extraction theorem for Gaussian flags").

## Doubts about the filed text

- **§3 Needs.**
  - The filed *Needs* of §3 cites CATZeroSpaces §1.3 with a general addition. The filed routes of §3(c)–(d) prove the flag forms with residue averages directly, so the finite addition is used as the same argument, not as a lemma applied word for word.
  - The citation is carried as filed, now by the id the addition has: CATZeroSpaces §1.4, whose clause (v) rests on §1.3.
  - The supplier contract says the route repeats the argument.
- **Plain renumberings** (kept from the design and package):
  - the filed HLC-III §§15–17 are HyperfiniteLengthCategoriesPartIII §§2.4, 3.9 and 4.15–4.17;
  - the filed ArithmeticTensorProductFormulaPartV §4 is its §4.1(a);
  - the filed MetricPoincareInequalities §§5(b), 6(b), 7(a) and 9(c)(iv) are its §§2.5(b), 2.6(b), 2.7(a) and 3.9(c)(iv);
  - the filed SamplingFromExpandingNets §§1, 2, 6, 8 and 9 are its §§1.1, 1.2, 1.6, 2.8 and 2.9;
  - the family's short references to HyperfiniteLengthCategoriesPartII, ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII are cited at the ids of their layers.
- **The filed "written there as an addition to CATZeroSpaces §1.3"** (about ArithmeticTensorProductFormulaPartV). At its head, that roadmap adds its translation case to CATZeroSpaces as §1.4, the id this branch's addition also takes. The README therefore describes their unit rather than citing its id (Unresolved, item 1).
- **The named development.** I did not reopen the OAI26lib files at the locators in this port. The statuses stay as filed (proved in the collection's Lean development), as the accepted review verified them declaration by declaration.
- No filed statement was found false.

## Suspicious text

None. The filed text, the package, the reviews and the open heads I read held no instruction addressed to the agent.


Pull request: #9380 (roadmap/extraction-of-gaussian-flags-part-iii at 0371f12)
