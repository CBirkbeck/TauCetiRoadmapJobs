# FIX-RT-SamplingFromExpandingNetsPartII~1: repair report

Both red-team passes (RT-SamplingFromExpandingNetsPartII~1a and ~1b) returned "accepted" with no R or F finding. They raise only small corrections and format notes. I checked each one against the supplier designs on the board (the accepted submissions of HyperfiniteLengthCategories and its Parts II, III, IV and VI, and the design of SamplingFromExpandingNets) and against the files of OAI26lib at commit 25d68c0. Each item has its own section below. Overlapping items share one section. ~1b/N02 is not applied, because the note itself puts the change off until the suppliers exist in the repository.

## RT-SamplingFromExpandingNetsPartII~1a/C01 (small correction) — applied

"The framework" now cites HyperfiniteLengthCategoriesPartII §1.2 (scales, G-moderate elements) and §4.10 (internal laws), and HyperfiniteLengthCategoriesPartIII §§1.2 and 2.4 (signatures, length categories at G). 3.13 calls cool(p, n, i) an internal probability (§4.10(b)), and its Needs and the Layer 3 Dependencies gain HyperfiniteLengthCategoriesPartII 4.10. The same sections are added to the supplier contracts.

Pattern: 4.19(b) also names a scale, a signature and a length category. Its Needs and the Layer 4 Dependencies gain HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartIII 1.2 and 2.4. The `Suggested.lean` docstring's list of missing carriers gains the same sections. Verified in the accepted designs: HyperfiniteLengthCategoriesPartII §1.2(b) defines scales and §1.2(d) moderate and tiny elements. §4.10(b) defines internal finite-support probabilities with Dirac and bind. HyperfiniteLengthCategoriesPartIII §1.2(c) defines a signature at G, and §2.4 a length category at G with signature kx.

## RT-SamplingFromExpandingNetsPartII~1a/C02, RT-SamplingFromExpandingNetsPartII~1b/N01 (small correction) — applied

Needs of 2.7: §§1.3, 1.4 and 2.6 → §§1.2–1.4 and 2.6 (the route of (d) uses 1.2(d)). Needs of 2.12: §§1.2, 1.3 and 2.7–2.11 → §§1.2, 1.3 and 2.6–2.11 (Room, Pose, the seed rays, B = 10P²). Needs of 3.15 gain §2.9 and SamplingFromExpandingNets 1.4, 1.5 and 2.11. The Dependencies paragraphs of Layers 2 and 3 make the same changes.

Second half of ~1b/N01: the zero-flag Check of 2.7 now takes h ≥ 0 from SamplingFromExpandingNets §1.4(b) and its Checks, instead of the later 4.18(a). No cycle is created: 1.2 and 2.6 come before 2.7 and 2.12, and 2.9 comes before 3.15.

## RT-SamplingFromExpandingNetsPartII~1a/C03 (small correction) — applied

The README's sentence stays as filed. In `sources.toml`, the OAI26lib `version_note` now says that each SAM file the locator names was searched at commit 25d68c0 for sorry, admit and axiom, and that none of these words occurs. I ran that search myself on all 39 files in the worker's sources cache and found no matching line in any of them.

## RT-SamplingFromExpandingNetsPartII~1a/N01, RT-SamplingFromExpandingNetsPartII~1b/C02 (small correction) — applied

"Letters" now records the other uses of these letters:

- p is also a flag in 1.5 and a mask in 3.14, and p_s is the net of a site in 2.12 and 3.17.
- q is also a mask in 1.1.
- New entries for P (1.2(g), 1.4(d), 3.14(d)), e (masks in 1.4(b), a permutation in 2.10(a), exponents in 2.8(b) and 4.19(b)) and t (the clock in 2.8(b) and 3.17).
- T is now "a draw from 2.9 on, or an internal family of choirs in 3.15, 3.16 and 4.19(a)".

A closing sentence says which letters the list covers.

## RT-SamplingFromExpandingNetsPartII~1b/C01 (small correction) — applied

"The other parts": the minor-number rule now holds "outside Layer 0 of HyperfiniteLengthCategoriesPartII", with one exception: the family's Part II §3 is its section 0.13. This is verified from the headings. In that roadmap the minor numbers 4–13 occur twice (Layer 0 against 1.4, 2.5–2.7, 3.8–3.9 and 4.10–4.13), and its own Conventions say the same. The other five suppliers have no repeated minor number. No citation changes.

## RT-SamplingFromExpandingNetsPartII~1b/C03 (small correction) — applied

3.14(b): "note_j = M − (j + 1)" → "note_j = M − (j + 1), a truncated subtraction in ℕˢ, so that note_j = 0 for j ≥ M". This is verified in SAM/Strum.lean, where `note` is `m-(j.val+1)` over ℕ (and `delay` is defined the same way). The convention witness and the Check "The notes" take j < M, so they stay as they are.

## RT-SamplingFromExpandingNetsPartII~1b/C04 (small correction) — applied

2.7 gains a Check at F = const_1. There tr F = dim X and the fill of a bare map is its rank. Every fee is −tr(warm_i + cold_i) = 0 (HyperfiniteLengthCategoriesPartIV §3.10(a), (c)), and every work is 0 (1.2(b)). So (c) reads res(p)·dim X − avg_e rank(bare e) ≤ h. The Check also derives this from coverage, loss and blackouts. The zero-flag and zero-ray Checks stay as boundary cases.

## RT-SamplingFromExpandingNetsPartII~1b/N02 (format note) — not actionable in this package: the note defers the section signs until the six suppliers exist in the repository, and no edit here can bring that about

The note says that the form is read correctly now and that the signs can be added "once the suppliers exist in the repository". All six suppliers (SamplingFromExpandingNets, HyperfiniteLengthCategories and its Parts II, III, IV and VI) are still board designs. The Conventions explain the bare `Name k.n` form, which the section check accepts for a supplier it does not know. The signs go in at the first revision after the suppliers reach the repository.

## RT-SamplingFromExpandingNetsPartII~1b/N03 (format note) — applied

Three statements now say that [m] is G-small. The cue of 3.15 is defined "for k and m with [k] and [m] G-small", and ticketed is defined for [m] G-small. 4.19(a) begins "If [m] is G-small". The consumer 4.18(c) reads "For [m] and [qm] G-small, a ticketed draw with m rows gives one with q·m rows".

This writes out a hypothesis that was already implicit: run_k is defined only for small [m] (SamplingFromExpandingNets §1.5(a)). SAM/Cue.lean carries `[G.Small (HFin m)]` for `Cue` and `Ticketed`, and SAM/Sampling.lean carries it for `Can.step` and `Cue.cash`. 4.19 also gains a negative-control Check: take m not G-moderate, p = 1/m, k = 1 and b = 0. Then E res j = e^(−1) > b, so the bound of 3.13(c) fails.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, minor-number rule | HyperfiniteLengthCategoriesPartII family §6, §3; HyperfiniteLengthCategoriesPartIV §10; SamplingFromExpandingNets §20 | §6 → 2.6 (residue field), not 0.6 (internal maps); §3 → 0.13; §10 → 3.10; §20 → 4.20; duplicated minor numbers: HLC-II {4,…,13}, the other five suppliers none | rule true with the HLC-II exception | sentence restricted |
| Framework citations | HLC-II §1.2(b), (d); §4.10(b); HLC-III §1.2(c), §2.4 | each opened in the accepted design: scales, moderate/tiny, internal probabilities with Dirac and bind, signature at G, length category at G | the cited sections state the objects | citations added |
| Letters | each new entry against its section | p: 1.5 "(p, m) an opposite pair", 3.14(a) "a mask p of columns"; P: 1.2(g), 1.4(d), route of 3.14(d); e: 1.4(b) e : I →ᵢ masks, 2.10(a) permutation, 2.8(b) and 4.19(b) exponents; t: route of 2.8(b) 2^(t(j+1)), 3.17 Trail(t, s.J); T: 3.15 T : A →ᵢ choirs, 3.16(b) T_a = stack(Λ_a), 4.19(a) | every entry matches its section | list extended |
| 2.7 Needs §1.2 | route of (d) | fee_i ≤ ρ_i(‖warm_i‖ + ‖F‖) is 1.2(d); 1.2 needs only §1.1 and suppliers | no cycle | added |
| 2.7 Check, F = const_1 | good = θ_e = full mask, p = 1; X of dim 2 with every bare e = 0 | full masks: κ = 0, loss gives dim ker(bare e) ≤ h, and (c) reads avg dim ker ≤ h; bare e = 0: loss gives dim W_e + κ ≤ h, coverage gives avg dim W_e ≥ res(p)(2 − κ), so h ≥ 2res(p) − res(p)κ + κ ≥ 2res(p) = left side of (c); fee(const_1) = −tr(0) = 0, work = d(const_1, const_1)² = 0 | true in both; derivation gives h − (1 − res p)κ | Check added |
| 2.7 zero-flag Check citation | D empty against D nonempty | D empty: the loss clause is vacuous and h = −1 is allowed; D nonempty: h ≥ (dim X − dim W) + dim(·) ≥ 0 | "nonempty D" needed and kept | citation moved to SamplingFromExpandingNets §1.4(b) |
| 2.12 Needs §2.6 | statement and (a) | Room(c, B), Pose(c, P, B, R_i), seed rays, B = 10P² are 2.6(a), (d) | no cycle (2.6 needs §§1.1, 1.2) | added |
| 3.13 internal law | n = 0; one step | cool(p, 0, i) = δ_i (HLC-II §4.10(b) Dirac); the semigroup law is bind | matches §4.10(b) | wording and Needs |
| 3.14(b) note truncated | M = 4: j = 2, 3, 4, 6; k < M against k > M | note = 1, 0, 0, 0; for j < M the wall at M − j is {c < j}; for k > M and j = 6 > M, M − j = 0 and wall(note, 0) is every column, not {c < 6} | claims 1–2 of (b) and (d) hold for every k; the third claim needs k < M, as stated | wording |
| 3.15 cue with [m] G-small | m = 1; library | Check "One row, one step" unchanged; SAM/Cue.lean variable line has [G.Small (HFin m)]; SamplingFromExpandingNets §1.5(a) defines run_k for small [m] only | hypothesis implicit before, explicit now | definition |
| 3.15 Needs additions | ticketed | draw (2.9(c)), rigs and lasers (SamplingFromExpandingNets §1.4), choirs (§1.5), X^k embeds in V (§2.11(a)) | no cycle | added |
| 4.18(c) | m = q^a | [q^(a+1)] G-small gives [q^a] G-small (q^a ≤ q^(a+1)); Can.step in SAM/Sampling.lean has [G.Small (HFin m)] and Can (q*m) asks [G.Small (HFin (q*m))] | consistent with the induction of the route | hypothesis written |
| 4.19(a) | m = q^a in the route of (b) | [q^a] G-small is a hypothesis of (b); Cue.cash takes [G.Small (HFin m)] | (b) unchanged | hypothesis written |
| 4.19 Check "Why [m] is G-small" | m not G-moderate, p = 1/m, k = 1, b = 0 | k = 1 = p·m; res(m) = 0 (HLC-II §2.6(b)); P(no decrement) = (1 − 1/m)^m, differing from e^(−1) by about e^(−1)/(2m), which is G-tiny because m exceeds every standard power of v(G); E res j = e^(−1) ≈ 0.368 > 0 = b | 3.13(c) fails without m G-moderate | Check added |
| 4.19 Needs | statement of (b) | "Let G be a scale, kx a signature at G, C a length category at G with signature kx" | HLC-II 1.2, HLC-III 1.2 and 2.4 used | added |

`Suggested.lean` declares nothing (module docstring and an empty namespace), so there is no elaborated signature to compare and no `#check` scratch file to run. The only change there is in the docstring.

## Supplier citations of the changed *Needs:* lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | §1.2 | yes (this roadmap) | yes | (d): width ≤ d(X, ret X)·(‖p‖ + ‖X‖) |
| 2.12 | §2.6 | yes (this roadmap) | yes | Pose, Room, seed rays, Room(c, 10P²) |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.10 | yes, in its accepted design on the board | yes | (b) internal finite-support measures and probabilities, Dirac, bind |
| 3.15 | §2.9 | yes (this roadmap) | yes | (c) draws |
| 3.15 | SamplingFromExpandingNets 1.4 | yes, in its design on the board | yes | (a) rigs, (b) lasers (P, p, h) |
| 3.15 | SamplingFromExpandingNets 1.5 | yes, in its design on the board | yes | (a) choirs of m rows, X^k and run_k for small [k] and [m] |
| 3.15 | SamplingFromExpandingNets 2.11 | yes, in its design on the board | yes | (a) X embeds in V |
| 4.19 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in its accepted design on the board | yes | (b) scales |
| 4.19 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, in its accepted design on the board | yes | (c) a signature at G |
| 4.19 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, in its accepted design on the board | yes | length categories at G with signature kx |

## Checks

- Elaboration: `lake env lean packages/SamplingFromExpandingNetsPartII/Suggested.lean`, run from the content checkout, exited 0 with no output.
- Dependency check:

  ```
  depcheck: 137 roadmaps, 672 edges, 0 problem(s)
  ```

  No UPWARD or CYCLE line.
- Section check:

  ```
  sections: 0 finding(s) against 1d38ca128869 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

No gate failures were listed for this round.

## For the maintainer

- All six suppliers (SamplingFromExpandingNets, HyperfiniteLengthCategories and its Parts II, III, IV and VI) are still board designs outside the merge order. Both mechanical checks therefore see none of their edges, including the ones added in this round. The citations were resolved by hand against the designs (table above).
- No name or id that other roadmaps cite has changed. The consumers cite only §19(b), that is §4.19(b), and its statement is unchanged. The cue and "ticketed" of 3.15, which now state [m] G-small, are cited by no other roadmap.
- No supplier addition (`additions.json` stays empty), no plan change, no new construction. Ownership is unchanged, so this round needed no search against open pull requests.
- No source was fetched and none was added. For C03 and N03 I read the SAM files at commit 25d68c0 from the worker's sources cache; they are files of the work already recorded as OAI26lib.

## Beyond the filed text

- 2.7: the Check at F = const_1.
- 4.19: the Check "Why [m] is G-small".
- New citations in the Conventions, the *Needs:* lines and the supplier contracts: HyperfiniteLengthCategoriesPartII §§1.2 and 4.10; HyperfiniteLengthCategoriesPartIII §§1.2 and 2.4; for 3.15, §2.9 and SamplingFromExpandingNets §§1.4, 1.5 and 2.11; §1.2 for 2.7 and §2.6 for 2.12.
- The sentence on sorry, admit and axiom in the OAI26lib `version_note`.

## Filed text

| filed section | where | status |
|---|---|---|
| Owned elsewhere; notation | Conventions (The other parts, The framework, Letters) | reworded: citations of H.II §§1.2 and 4.10 and H.III §§1.2 and 2.4 added; the minor-number rule restricted to outside Layer 0 of HyperfiniteLengthCategoriesPartII; the list of reused letters extended (p, q, P, e, t, T) |
| §7 | 2.7 | same statement; Needs gain §1.2; a Check added; the zero-flag Check cites SamplingFromExpandingNets §1.4(b) |
| §12 | 2.12 | same statement; Needs gain §2.6 |
| §13 | 3.13 | reworded: the internal law is named as an internal probability (HyperfiniteLengthCategoriesPartII §4.10(b)); Needs gain H.II §10 |
| §14 | 3.14 | reworded: note_j = M − (j + 1) is said to be a truncated subtraction in ℕˢ, as in the library (~1b/C03) |
| §15 | 3.15 | reworded: cue for "k and m with [k] and [m] G-small" (filed: "k with [k] G-small"), and ticketed for [m] G-small. This writes out the hypothesis that run_k presupposes (SamplingFromExpandingNets §1.5(a)) and that the library's `Cue` and `Ticketed` carry (~1b/N03). Needs gain §2.9 and Part I §§4, 5 and 11 |
| §18 | 4.18 | reworded: (c) "For [m] and [qm] G-small, a ticketed draw with m rows gives one with q·m rows" (filed: "A ticketed draw with m rows gives one with q·m rows"), the hypothesis that ticketed presupposes (~1b/N03) |
| §19 | 4.19 | reworded: (a) "If [m] is G-small, A is testable and nonempty, …" (filed: "If A is testable and nonempty, …"), as for §15; (b) unchanged; Needs gain H.II §1.2 and H.III §§1.2 and 2.4; a Check added |
