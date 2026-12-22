# Report: TARGET-ControlledPermutationNetworks (triage, run 1)

**Verdict: design**, name `ControlledPermutationNetworks` (the suggested name, unused by any roadmap,
pull request or board package). No reference request: every text the filed statement cites was
read from a legal place.

## What I read

- The whole filed text, `packages/ControlledPermutationNetworks/filed.md` (board issue #41520): nine
  sections in four layers, Not in this roadmap, Why, Known sources.
- The brief's list of open targets and designs. For the targets with no file on the board whose
  statements touch the same vocabulary, I read the full issue texts on the board repository:
  ExtractionOfGaussianFlags Parts I–VI (#42163–#42168), VerticalFluxReduction Parts I–III
  (#42191–#42193), RestrictionToSynchronizedIntervalsPartII (#42328), ObstructionToMixingPartII
  and PartIII (#41707, #41708), SimultaneousFeasibilityOfPricesPartIII and PartIV (#41542,
  #41543), EllipticCurveTorsorPointsPartIV (#42646).
- The supplier roadmaps at their current heads: ComparisonSortingAndSelection (main, Layer 4 and
  Scope and ownership), GraphConnectivityAndFlows (main, §6.9), BooleanCircuitsAndBitArithmetic
  (PR #7729: Conventions, Layer 1, 7.1, Layers 8–10 headings, Scope and ownership), and
  QuantumCircuitsAndFaultTolerance (PR #6810, §3.1) for the one "Toffoli" hit.

## Consolidation (step 0)

- Board issue search for "ControlledPermutationNetworks", "XTR/Lookup", "Lookup Bisect", "CPN",
  "Benes", "borrowed bits", "Toffoli", "rearrangeable": the only other open item that cites this
  target is ExtractionOfGaussianFlagsPartV (#42167, filed after it). Its Layer 1 ("permutation
  menus", §§1–4) cites "CPN" at §§1(d)–(e), 2(c), 4, 5(a), (e), (f), 7, 8(a), 8(c), says of the
  decoder "By CPN §8(a), cited and not proved again", and states the collection's own forms
  (padded to 2n and 4n layers, the length 4n(m + 1)(2m + 1) of Compile.lean:40, the short menu
  inside a larger bit set of Local.lean:179, and the internal forms of H.lean and Rep.lean). That
  is a consumer built on this target, not a second plan of the same theory, so there is no merge;
  merging either way would put a general finite theory inside a six-part restatement of the
  collection's extraction theorem, or the hyperfinite framework inside this roadmap.
- The board triage files of ArithmeticTensorProductFormulaPartIV (line 28), PartVIII (lines 32
  and 304) and NoPatchRuleByDiagonalizationPartV (line 31) already compare themselves with this
  target and find no overlap; I agree (permutation calls with validity and sign sums; Beneš named
  for comparison only; networks checked on a hypercube).
- "Switch" in ObstructionToMixingPartII §17 and PartIII §§8, 10, 13 is a partial bijection of
  slots; in SimultaneousFeasibilityOfPricesPartIII §11 and PartIV §9 an exchange of tickets by a
  motion; in EllipticCurveTorsorPointsPartIV the second request of a reduction. Other objects.
- The "menus" of RestrictionToSynchronizedIntervalsPartII and VerticalFluxReductionPartIII are
  sets of primes and of bands; ExtractionOfGaussianFlagsPartVI §3 uses Part V's menus. No overlap.

## Ownership (step 1)

`roadmaps grep -i` on main and at every open head (results kept in the job's scratch):

| Pattern | Hits |
|---|---|
| Toffoli | QuantumCircuitsAndFaultTolerance (#6810) §3.1, qudit fault-tolerant gadgets only |
| rearrangeable; Bene[sš]; borrowed bit; controlled toggle | none |
| reversible | Markov chains, movie moves (unrelated) |
| permutation network | NetworkCodingAndMulticast (#3358) line 435, a remark on the butterfly |
| switch(ing)? network | BooleanCircuitsAndBitArithmetic 10.1, a historical remark (Batcher) |
| CNOT | only the substring of "Adicnotes" in a URL |
| Lookup/Bisect; XTR/Lookup | none |
| decoder | codes, knot diagrams, group testing; none for address decoders |
| Reed.Muller; local decoding | BarnesWallLattices remarks; BoundsOnCodes (main) lists decoding and Reed–Muller codes as outside its scope |

The pinned Mathlib and Tau Ceti have no reversible gates, controlled toggles or rearrangeable
networks (a case-insensitive search for these words found only the substring "cnot" in
`VecNotation`). Every Mathlib name the filed text cites exists at the pin:
`Equiv.Perm.sign_prodCongrRight` and `sign_permCongr` (GroupTheory/Perm/Sign.lean),
`alternatingGroup`, `Finset.all_card_le_biUnion_card_iff_existsInjective'`
(Combinatorics/Hall/Finite.lean), `GaloisField.card` (Nat.card form, n ≠ 0), `Lagrange.basis`,
`Lagrange.eq_interpolate`, `Module.Projective.exists_dual_eq_one` (LinearAlgebra/Dual/Lemmas.lean).

## Part II or new (step 2)

New roadmap. ComparisonSortingAndSelection Layer 4 treats comparator networks (min/max, not
injective, exchanges decided by the data) and lists other network families as outside its scope;
BooleanCircuitsAndBitArithmetic treats circuits computing functions with free copying. Words of
permutation gates on one bit string continue neither.

## Generality (step 3)

- §8(a) as filed uses GF(2^(m+1)); its route needs only characteristic 2 and m + 1 nonzero nodes.
  target.md adds G1 (any finite field of characteristic 2 with at least m + 2 elements, scratch
  size divisible by |K|^m) beside the filed (a), which stays. With 2^k ≥ m + 2 the scratch of
  §8(b)–(c) shrinks from m(m + 1) to m·k bits.
- The other statements are already in their general form (any set W in §1, any finite X in §5,
  any abelian groups of exponent 2 in §5(e), any gate set in §3(d)).

## Findings for the design

1. **Forward reference across layers.** §3 (Layer 1) needs §6(a)–(b) (Layer 3), as its own Needs
   line says (n = 5, 6 in the outline of §3(b)). §6 needs only §2(b). The design must order §6
   before §3.
2. **The source of §3(b) has small-n gaps.** SPMH03 Theorem 31 is stated "for n > 4" together
   with n = 3 (SPMH03 line 950), and Theorem 33 (line 991) claims all n > 3; its Lemma 20
   (line 482) takes the count 8(n − 5) from Bar95 Corollary 7.4 (SPMH03 lines 479–481), which is
   stated for n ≥ 7 (Bar95 line 779). The filed outline patches n = 4 through Theorem 22 and
   n = 5, 6 through §6. target.md (design note D2) gives a complete route from Mathlib and §6: the
   affine group from transvections (`Matrix.diagonal_transvection_induction_of_det_ne_zero`), the
   C^(n−2)-NOT as a double transposition on an affine plane, (gh)² a 3-cycle for two such on
   planes meeting in one point, 3-transitivity of the affine group, and
   `Equiv.Perm.closure_three_cycles_eq_alternating` (`closure_isSwap` for n ≤ 3). I checked the
   computation gh = (a e b)(c d)(f k) by hand and that the construction of §6(c) gives the
   C^k-NOT with one borrowed bit for every k ≥ 3 (4 and 10 gates for k = 3, 4, as the filed Check
   says). With it §3(b), (c) become T1.
3. **Supplier ids of BooleanCircuitsAndBitArithmetic.** The filed text cites that roadmap's
   filed ids; at PR #7729 they are 1.1 with the Conventions' B_r (filed §1(b)), 1.3 with 1.4
   (filed §2(a)), 7.1 (filed §7(a)) and Layers 8–10. Listed in target.md under Suppliers.
4. **Consumers cite filed ids.** ExtractionOfGaussianFlagsPartV cites the filed ids; if the design
   renumbers it should give the map.

## Mathematics checked by hand

- §5(c): Σ_(j=2..n) 2^(n−j) = 2^(n−1) − 1 switches never set, (2n − 1)·2^(n−1) − 2^(n−1) + 1 =
  (n − 1)·2^n + 1, i.e. 1, 5, 17 for n = 1, 2, 3; ⌈log 2!⌉, ⌈log 4!⌉, ⌈log 8!⌉ = 1, 5, 16. The
  normalisation of the lower bits holds for both values of the higher bits, as the filed route of
  §5(b) needs.
- §5(a) Check counts 1, 3, 6, 9, 12, 15, 20 switches for 2 to 8 points, recomputed from the
  recursion (a half of 2 points inside depth 3 costs 2 switches).
- §6(b): L_(m−1) L_(m−2) has (2m − 3) + (2m − 5) = 4(m − 2) gates and adds 2Δ_j = 0 to c_j for
  j ≤ m − 2; §6(c): 2·4(k_1 − 2) + 2·4(k_2 − 1) = 8(k − 3).
- §3(d): b = 28, 55, 96 for n = 4, 5, 6; (log 16! − 1)/log 29 ≈ 8.9.
- §4 Check (three CNOT gates for the exchange of two bits), §1 Check, §2(c) conjugation law,
  §7(a) and the decoder identity (M2) of §8(a).
- §9(a): ρ = t_1 ⋯ t_s and the input π^(−1) give ρ = π; the odd–even counts 5, 19, 63 match
  ComparisonSortingAndSelection 4.5's Checks.

## Sources (step 6)

All fetched through the sources service; keys in `sources.toml` (`sources check`: 0 problems; the
worker's manifest text check: none).

- SPMH03 (arXiv quant-ph/0207001 v4): Lemma 7 (line 257), Lemma 8 (line 270), Lemma 11
  (line 371), Theorem 12 (line 391), Corollary 13 (line 395), Lemma 19 (line 457), Lemma 20
  (line 482), Lemma 21 (line 490), Theorem 22 (line 528), Theorem 31 (line 950), Theorem 33
  (line 991), Corollary 34 (line 1008). The first-page title is "Synthesis of Reversible Logic
  Circuits"; the arXiv listing title differs (recorded in version_note).
- Bar95 (arXiv quant-ph/9503016 v1): Section 7.1 (line 697), Lemma 7.2 (line 698), the remark on
  bits in any state being reset (lines 739–744), Lemma 7.3 (line 745), Corollary 7.4 (line 779;
  its split m_1 = ⌈n/2⌉, line 781, differs from the filed k_1 = ⌈(k + 1)/2⌉, same count).
- Kan05 (arXiv cs/0309006 v4): Section II (line 104): rearrangeable networks (lines 105–110), the
  Beneš network as two outer stages joined to two half-size networks with 2 log N − 1 stages
  (lines 138–144), called rearrangeable without proof. Kan05 cites Waksman's J. ACM 1968 paper as
  [10] (lines 44, 726); not fetched, see target.md.
- Pip92 (UBC CS Technical Report 92-14): the service refused the department's own web copy (host
  in no licence class; it is a technical-report archive, not an author's page, so I did not vouch
  for it). The operator holds the report locally; fetched by its file name, operator-local,
  certified. Theorem 2.1 (line 86; the 2-regular bipartite multigraph two-coloured, lines
  106–114), Theorem 2.2 (lines 119–124), Section 3 (line 126).
- OAI26lib (openai/math at 25d68c0, the key used by ArithmeticTensorProductFormula and its
  parts): the ten cited files were each read through a scratch manifest; only Bisect.lean is
  recorded. In the extractions the file line L is extraction line L + 4. Every filed locator names
  the declaration described: Bisect 20 `toggle`, 32 `pairing`, 101 `route`, 166 `factors`; Local
  47 `localize`, 60 `move`, 64 `Pres`, 93 `lock`, 179 `small_menu`; Factors 28 `Factors`, 85
  `toggle`, 146 `factors_bucket`; Partition 16 `factors_keeps`, 121 `factors_respects`; Sequence
  13 `Steps`, 66 `Click`, 73 `Mask`; Compile 18 `dirty`, 36 `Gate`, 59 `query`, 70 `layer`, 87
  `compile`, 100 `lookup`; Line 58 `recover`, 105 `field_mask`, 128 `mask`; H 43 `hlookup`; Rep
  117 `scripts`; Gate 25 `Based`, 63 `Gate`, 95 the group instance. No `sorry`, `admit` or
  `axiom` in the ten files.

The operator's folder with Pip92 also holds texts on topics the filed text places outside the
roadmap (the classification of reversible gate sets, catalytic computation, optimal sorting
networks) and copies of SPMH03 and Bar95; none is cited beyond the arXiv copies above.

## Untrusted text

Nothing in the issue texts, roadmaps, Lean files or papers read asked for any action; no
suspicious passage.

## Files written

- `packages/ControlledPermutationNetworks/target.md`
- `packages/ControlledPermutationNetworks/sources.toml`
- `packages/ControlledPermutationNetworks/reports/TARGET-ControlledPermutationNetworks.md`
