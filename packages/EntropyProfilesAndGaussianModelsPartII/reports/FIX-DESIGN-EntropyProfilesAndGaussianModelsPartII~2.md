# FIX-DESIGN-EntropyProfilesAndGaussianModelsPartII~2

Repair of the review REV-DESIGN-EntropyProfilesAndGaussianModelsPartII: 2 findings (F01, F02), 4 small corrections (C01–C04) and 2 format notes (N01, N02). All are applied; none is disputed. Files changed: `packages/EntropyProfilesAndGaussianModelsPartII/design/README.md`, `design/plan.json`, `sources.toml`. A design has no `Suggested.lean`, so there was no elaboration or `#check` step.

## F01 (P2) — applied

The Summary's rigidity bullet now carries 8.3's hypotheses: closure conditions on Q, the column axioms and pair for J, (M, F) representing J, F_i into mass-one systems over ℚ, F_i(zero) = const_0, and convergence on Q-admissible systems. Its 8.4 and 8.5 clauses also carry their hypotheses. The plan summary does not repeat the bullet.

## F02 (P2) — applied

The 5.1 Check "mass 1 is forced" now reads: "Two independent families force W = 0 or mass 1 (ContinuousRankLatticesAndFiltrations 13.3(a)), since W ⊠ W = W. Mass 1 gives W ≠ 0. At mass 2, no two families are independent, so 5.5 would hold vacuously." The plan test `mass_one_forced` changed with it.

## C01 (small correction) — applied

The first Check of 4.3 now takes a finite I and an injection with bin(n, 0) = n only on I, other pairs into ℕ ∖ I. Then pull_k x = x and F∞(x) = F(x) for nonnegative x on I. It adds why no injection has bin(n, 0) = n for all n. Plan test mirrored.

## C02 (small correction) — applied

The four lines are corrected: 3.2 and 3.3 now cite TendstoFstNormal.lean, 8.4 SubEqApp.lean, and 10.3 DoubleModel.lean. 4.2 now cites SetoidComap.lean, now read. Rereading the other 27 lines also corrected 1.1, 1.2, 1.3, 2.2, 4.1, 4.3, 8.2, 8.5, 9.3, 9.4, 11.1, 11.2 and 11.3. The table below gives the details.

## C03 (small correction) — applied

Source lines now say where the design goes beyond the source:
- Layer 1: ℝ × ℝ with linear growth there.
- Layer 4: mixed alphabet only.
- Layer 5: over a field.
- 6.4, 6.5(c), 7.1, 7.2, Layer 8: GF assumed there; used clauses named.
- 11.2, 11.3: divisor sets only.

4.1(d): the count holds on every alphabet.

## C04 (small correction) — applied

"Downstream consumers", "Not in this roadmap" and the boundary with GaussianModelsFromPlanarPricesPartII now say "is planned to use / planned for", as the base words them. The binary-model bullet now says that neither this roadmap nor its suppliers construct a binary model, and that the existence chain (4.3, 9.5, 11.4, 11.5) takes one as a hypothesis.

## N01 (format note) — applied

- The numbering column is headed "Numbering cited by the planned consumers", its paragraph worded as in the base.
- "filed §§…" and "That roadmap has no design" are gone from the guide, the Layer 6 opening and Scope; Layer 6 "belongs with a planned second part of RealisationOfMatrixRankFunctionals".
- Plan consumers and gap detail match.

## N02 (format note) — applied

8.3 has two new negative-control Checks:
- "pair is needed": F ≡ const_0, J = icr_F, F_i = const_(−1/i) off zero; J(T(x, zero, 0)) = 0, but pair asks ‖x‖/√(2π).
- "F_i(zero) = const_0 is needed".

Both give rank 0 against 1. Plan tests `pair_needed`, `zero_normalisation_needed`; the Dependencies note base 9.3, 9.4.

## Source rereading (C02, C03)

All 42 source lines were checked against the AAC26 files at commit 91ea0fd. Helpers only located declarations. I read each line named below myself. "ext." is the worker's extraction line. SetoidComap.lean and MemInjInjectiveUnpairData.lean were read as their github.com pages (the raw files are refused), so their numbers are the modules' own lines.

| section | old locator | holds the statement | change |
| --- | --- | --- | --- |
| 1.1 | CLM/OfNormedAddCommGroupContinuous | CLM/CastGtNeSec ext. 23, 33, 55 (weighted law on ℝ × ℝ); the old file has Lévy continuity (ext. 20, 73) | relocated, ℝ × ℝ clause |
| 1.2 | TendstoGtAtTop, MemLpStrongDual | CastGtNeSec ext. 90 (linear growth, ℝ × ℝ), with OfNormed… ext. 73 | files added, clause |
| 1.3 | CastGtNeSec | plus MemLpStrongDual ext. 15 (p, q, r), 123 | file added, clause |
| 2.1 | IoiIicInterIoi | ext. 19, 21, 23 (e_J, ≥ 0, e(Y, Y) = 0) | clause |
| 2.2 | IoiIicInterIoi, SetoidComap | SetoidComap line 61 `sizeLeCompletionIdentity`; PP/ExistsContContinuous ext. 141 | relocated |
| 3.2, 3.3 | RepresentsColumnFunctional (structures only, ext. 23, 38, 41) | TendstoFstNormal ext. 49, 56, 84 | relocated |
| 4.1 | ApproxDivLeDivRight, PP/Coord, TendstoGtDist | ApproxDivLeDivRight ext. 18–47, 54, 95, 191; SetoidComap line 152–154 (pull); mixed alphabet only | PP/Coord replaced, clause |
| 4.2 | ExistsContContinuous, IoiIicInterIoi, IsHomogeneousSubalgebraCondition | SetoidComap line 81 `distBound_82` (every N′, every filtration on I); input lemma IoiIicInterIoi ext. 155 | relocated, clause |
| 4.3 | TendstoGtDist, LimValid, NonemptyMixed… | plus IsHomogeneousSubalgebraCondition ext. 107, 139, 160, 168 (4.3(c)); binary to mixed only (NonemptyMixed… ext. 20) | file added, clause |
| 5.1–5.5 | GM/GaussianGeometry | same file, `structure GaussianGeometry (K) [Field K]` ext. 27 | field clause |
| 6.4 | five SRI files | statement CoordLeWithZero ext. 24 `uZero`, under GF | clause |
| 6.5 | DirectSumSubmodules2, CoordLeWithZero | CoordLeWithZero ext. 130 (every one-row two-column system), 166 (under GF) | clause |
| 7.1 | GenClosure, SRI/SubEqApp | SubEqApp ext. 149; GF included (ext. 46) but unused in ext. 149–170 | clause |
| 7.2 | nine files | IdealBound ext. 106, under GF | clause |
| 8.1, 8.3 | SRI/SubEqApp | ext. 47–104, 113; section variable GF (ext. 28) | clause |
| 8.2 | SRI/SubEqApp | one-sided bound CoordLeWithZero ext. 170; comparison SubEqApp ext. 89 | file added |
| 8.4 | CoordLeWithZero | SubEqApp ext. 141 | relocated |
| 8.5 | SubEqApp, CoordLeWithZero | SubEqApp ext. 171, FM/GenClosure ext. 106 | CoordLeWithZero replaced |
| 9.3 | StepsClosed, ExistsLogCard, EvalSub | SRI/UpTopStart ext. 61, 83, 109, 121 | relocated |
| 9.4 | CardBound2, SubLeCard, InfiniteExists… | plus StepsClosed ext. 120, 143, EvalSub ext. 68 (from 9.3) | files added |
| 10.3 | PowerInvariantGaussianModel (definitions), CLM/LimValid (10.2) | DoubleModel ext. 112–169; last sentence NonemptyPowerInvariantGaussianModel ext. 20 | relocated |
| 11.1 | MemInj…, MoveMulCarry | MoveMulCarry ext. 132; MemInj… holds divisor sets and weights | MemInj… dropped |
| 11.2 | ExistsUltrafilterFilter, ExistsSubalgebra… | MemInj… lines 22–62, 97–133 (divisor sets of (i!)^i only) | relocated, clause |
| 11.3 | PowerInvariant…, MemInj…, MoveMulCarry | statement ExistsUltrafilterFilter ext. 128 (one sequence); matching MemInj… line 143–150 | file added, clause |

The lines of 1.2 (partly), 3.1, 3.4, 6.1–6.3, 9.1, 9.2, 9.5, 10.1, 10.2, 11.4 and 11.5 were confirmed as they stand.

## Further repairs in the same pass

- **4.2.** SetoidComap line 81 states this for every filtration on I. The README's "nonnegative" narrowed the statement below the source, so it is dropped: x∘A ignores levels at t ≤ 0. The route divided by T, which is 0 at x = zero, so it now uses ε/max(T, 1). Plan 4.2 mirrored.
- **7.2, step 3** (the reviewer's question). The source takes the *greatest closed lower bound* of o ∩ scale_(ξβ)(U(D_ξ x)), and that family *decreases* in ξ: SubUZero ext. 47–49, ClosedSubmoduleSystem ext. 49–54, SubmoduleSystemIdentity2 ext. 36. The step said "least closed upper bounds". It now cites LatticeSystemsWithRealScalingAndPlaces 5.1(a), whose (a) is exactly this.
- **9.4** (the reviewer's question). The analytic lemma is now stated: the rank lost through the chain is ≤ Σ_j 2ξ·card(κ)·μ([g_j ± 2ξ/ϱ)), and this tends to 0 because μ has no atom (CardBound2 ext. 93, 113). Base 10.3 was added to the Needs line, the plan and the Dependencies.
- `sources.toml`: the version note now says 61 files are cited (PP/Coord and CLM/ExistsSubalgebraAlgebraicIndependent are no longer cited), all of them read and free of sorry. It also says which two files were read as repository pages.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1 Check | ContinuousRankLatticesAndFiltrations 13.3(a) | yes | yes | "W = 0 or the mass is 1"; its Check "Mass 2" |
| 7.2 step 3 | LatticeSystemsWithRealScalingAndPlaces 5.1(a) | yes (board design, accepted on board main) | yes | greatest closed lower bound of a decreasing family |
| 8.3 Checks | base 9.3 | yes | yes | icr((1 1), (y, y′), (0, ϑ)) = ∫ max(s, t + ϑ) dν |
| 8.3 Checks | base 9.4 | yes | yes | Lipschitz bound Σ d(y_i, y′_i) |
| 9.4 | base 10.3 | yes | yes | rank((F x)_b) = P(‖x‖Z ≥ b) under the chain law |
| Summary, 8.3–8.5 | base 8.3–8.5, 9.7 | yes | yes | unchanged citations, hypotheses now in the Summary |

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary rigidity (new) | (1) F ≡ const_0, F_i = const_(−1/i) off zero; (2) F_i(zero) = const_(−1/i); constant sequence | (1) J(T(x, zero, 0)) = 0 vs pair G(‖x‖, 0) = ‖x‖/√(2π) > 0, so it is excluded; (2) F_i(zero) ≠ const_0, excluded; constant: trivially true | holds | F01 |
| 5.1 Check (new) | W = 0; mass 2; mass 1 | mass = mass² gives 0 or 1; at 2 no pair is independent | true | F02 |
| 4.3 Check (new) | I = {0, 1}, bin(0, 0) = 0, bin(1, 0) = 1; k = 1, 2 | approx_k(ω)(n) = ⌊2d_k/2^k⌋ = ω(n) for n ∈ I; pull_k x = x (⊥ for t ≤ 0, the same comap for t > 0) | true; global bin(n, 0) = n hits bin(0, 1) | C01 |
| 4.1(d) (reworded) | s = 3, k = 2; s = 2 | intervals [0, 4/3), [4/3, 8/3), [8/3, 4) hold 2, 1, 1 integers, between ⌊4/3⌋ = 1 and ⌈4/3⌉ = 2; s = 2: 2^(k−1) each | true | C03 |
| 4.2 (widened) | x = zero (T = 0); x non-nonnegative on I | zero∘A = zero, d = 0, ε/max(0, 1) = ε; x∘A is ⊥ at t ≤ 0, so it is supported on J by π_J ≤ comap A π_I | true | 4.2 |
| 7.2 step 3 (corrected) | scale_t(o) family (LSRSP 5.1 Check) | decreasing, greatest closed lower bound 0 | consistent with 5.1(a) | 7.2 |
| 8.3 Checks (new) | the two N02 instances | abs(icr_(F_i) − J) ≤ card(κ)/i; rank (x, 0): 0 vs 1; rank (zero, 0): 0 vs 1 (const_c is W at a ≤ c) | true | N02 |
| 9.4 analytic lemma | K = ∅; ϱ → ∞ | K = ∅ gives μ = δ_0 (an atom), so the lemma needs K nonempty, as stated; interval half-width 2ξ/ϱ → 0 | true | 9.4 |
| Source clauses, Layer 8 | GF fields used in SRI/SubEqApp | diag ext. 42, pair ext. 67 and 98, move ext. 185 | "uses only CA and pair" holds | C03 |

## Checks run

- Dependency check, after the edits:

      candidate: EntropyProfilesAndGaussianModelsPartII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartII (the intake inserts it when its design is accepted)
      depcheck: 41 roadmaps, 145 edges, 0 problem(s)

  This is the same as on the unedited README. Against a scratch copy of board main's `merge-order/ORDER.txt`, which lists the base: placed after EntropyProfilesAndGaussianModels, 41 roadmaps, 146 edges, 0 problem(s). No UPWARD or CYCLE line.
- `design.validate_plan`: `[]`. Design summary: 11 layers, 42 targets, 68 tests, 1 gap (1 for suppliers).
- `roadmaps resolve`: unchanged. It flags only "LatticeSystemsWithRealScalingAndPlaces Layers 4", a board design accepted on board main (ORDER line 7), so this is a false positive.
- The `sources.toml` text check (`manifest_text_problems`): `[]`.
- Ownership: there are no new constructions. Ownership against the open pull requests was checked through `roadmaps grep` for the planned consumers (none exists).

## For the maintainer

- Nothing that other roadmaps cite was renamed. The citing roadmaps are planned and have no text yet.
- The two AAC26 files the review could not read are now in the sources cache, as repository pages.
- The package has no `additions.json`. This brief did not let this job write one, so the worker should add `{"additions": []}` or a record for `closed-system-realisation` (supplier: this roadmap) if its check needs one.
