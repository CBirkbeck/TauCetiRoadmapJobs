# FIX-RT-ArakelovDegreesOnArithmeticGaussianGeometries~2

There were two red-team reviews:

- RT-ArakelovDegreesOnArithmeticGaussianGeometries~2a, with C01–C04 and N01–N03;
- RT-ArakelovDegreesOnArithmeticGaussianGeometries~2b, with C01, C02 and N01.

Both accept the package, and neither raises a finding (F or R). They overlap once: 2a/N02 and 2b/C01 are the same item (Step B of 6.3), and it is settled once below. Eight items are applied and one is disputed (2a/N01).

Three files changed, plus this report:

- `packages/ArakelovDegreesOnArithmeticGaussianGeometries/README.md`;
- `packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean`: a comment moved and one docstring changed; no signature changed;
- `packages/ArakelovDegreesOnArithmeticGaussianGeometries/sources.toml`: the `version_note` only.

`metadata.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged. No section id, heading, layer or Lean name changed.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~2a/C01 (small correction) — applied

Route of 1.4, old → new: "§3.2(c) there, … §3.2(d) with (A13), … §3.2(a)" now reads "ArithmeticGaussianGeometriesPartII §3.2(c), … ArithmeticGaussianGeometriesPartII §3.2(d) with (A13) of ArithmeticGaussianGeometriesPartII §5.1, … ArithmeticGaussianGeometriesPartII §3.2(a)".

Same pattern: 1.1 and 1.3 *Needs:* had "and §7.2 in a Check", a number this roadmap also uses; the roadmap name is now repeated there.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~2a/C02 (small correction) — applied

7.1 gains a last Check, *(Sp) at a line*: e_[L_q] = (image) of (q, 1)ᵀ on W + (step) of W, and −e_[L_q] = (neg). Each kind is needed, by Σ c(b)·rank b (for (neg), (step)) and N(S) = Σ_i rank(π_i S) − rank S (for (image)). Its uses are recorded in Needs, Dependencies and contract.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~2a/C03 (small correction) — applied

First Check of 4.2, old: "must carry every chain to itself. It does so exactly when …".

New: "with μ empty the only chain of (U, (0)) is (X, y) = (0, 0) (3.1, Checks), so the transport of the definition forces E((U), (0)) − B ≤ 0, and under this inequality every chain serves as its own image."

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~2a/C04 (small correction) — applied

End of 1.1: "This layer belongs … in a layer of its own" becomes "This section belongs … in a section of its own".

1.4 needs ArithmeticGaussianGeometriesPartII Layer 5, so it stays here. 1.2 and 1.3 already said "section", and the Scope and contract lines already say 1.1–1.3.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~2a/N01 (format note) — disputed

The name is kept, for three reasons:

- `IsArakelovDegree` lives in the namespace `Alphabet.IsArithmeticGaussianGeometry`, and a statement about its solution set is named `convex_setOf_<predicate>` there.
- The proposed name takes no `IsArakelovDegree` argument either, so it gives no dot notation.
- `design/plan.json` (line 1022) records the present name, and only its `gaps` may change.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~2a/N02, RT-ArakelovDegreesOnArithmeticGaussianGeometries~2b/C01 (small correction) — applied

6.3, Step B: "If val ≥ 0, then for all k ∈ ℕ, …" becomes "For all k ∈ ℕ, …".

I recomputed the step (table below). The surplus is L^k·H ≥ 0 whatever the sign of val. Step C still assumes val > 0. No Lean statement carries the hypothesis.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~2a/N03 (format note) — applied

Scope, "Not in this roadmap", second bullet. Old ending: "…, which belong to later roadmaps of the family".

New ending: "… These lie outside this roadmap and are the subjects of HeightsOfFilteredBinaryForms, PrimePowerFiltrationSystemsPartII and RankDimensionComparisonAndPrimeVanishingPartIII, planned roadmaps of the family named under Downstream consumers above".

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~2b/C02 (small correction) — applied

`sources.toml` `version_note`: "the 30 other cited files" becomes "the 28 other cited files".

By script count, the README names 29 distinct files under MDD, LSD and SRI, LSD/ArakelovDegree.lean among them. `Suggested.lean` names no further file. The note stays at 993 characters.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~2b/N01 (format note) — applied

In `Suggested.lean`, the comment `/-! ## Layer 2: Arakelov degrees -/` moves from above `totalImageDefect` to below it, so the definition now stands under Layer 1.

Its docstring now opens "README 1.4 (ArithmeticGaussianGeometriesPartII 5.1):", in the form of `imageDefect`'s. No signature changed.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.4 route, ArithmeticGaussianGeometriesPartII §§3.2(a), (c), (d) and (A13) | AGG2 README at its open head, §3.2 lines (a), (c), (d); §5.1 clause (A13) | (a): ldef = 0 when st = 1 over A; (c): ldef(diag(t, t₁), S ⊕ S₁) = ldef(t, S) + ldef(t₁, S₁); (d): needs a_γ(r(S)) = r(γ·S), which is (A13), a^ℓ_g(r_ℓ(S)) = r_ℓ(g·S) | each cited part states the use | names written out |
| 4.2, first Check | μ = ∅; U = W; rank U = 1/2 | the only chain on one coordinate with weight 0 and counter 0 is (0, 0·rank U − log 1) = (0, 0). The transport needs 0 + d ≤ 0 with d = h(rank U) − B. U = W: least B = h(1) = 0; rank 1/2: least B = log 2 | holds; the identity serves for every μ once d ≤ 0 | reason replaced |
| 6.3 Step B without val ≥ 0 | general k; L = 1; k = 0; val = −1, L = 2, k = 1 | Step A at N = L^k, q = L − 1 and s = (α − r)L^k·rank S + val·A_k gives α·L^(k+1)·rank S + val·(L^(k+1) + (L − 1)A_k) + L^k·H, with A_(k+1) = L^(k+1) + (L − 1)A_k. L = 1: A_k = 1 for k ≥ 1, surplus H. k = 0: A_0 = 0, law (i). val = −1: Cert(S², α, 2α·rank S − 2), weaker than (v) applied to (i) | holds for every real val | hypothesis dropped |
| 6.3 Step C | val > 0, L = 2k | Σ_(j<k) (L − 1)^j·L^(k−j) ≥ k·L^k/2, so val·k/2 ≤ B for all k | still the only use of the sign | none |
| 7.1, new Check (Sp) | b = [L_q], q ≠ 0 | (image) of (q, 1)ᵀ on W: c = e_[L_q] − e_[W]; (step) of W: (e_[W], −h(1) = 0); the sum is e_[L_q]; (neg): −e_[L_q] | holds | Check added |
| (neg) needed | functional Σ c(b)·rank b | (step) rank U ≥ 0; (add), (sub) 0; (image) rank gS − rank S = 0; (cut) rank flat S + rank pr S − rank S = 0; −e_[L_q] gives −1 | holds | — |
| (step) needed | the same functional | (neg) −rank b ≤ 0, others 0; e_[L_q] gives +1 | holds | — |
| (image) needed | N(S) = Σ_i rank(π_i S) − rank S | N(W) = 0; N(L_q) = 1 + 1 − 1 = 1; N((1, 1)·W) = 1; N(W ⊕ W) = 0. Cut of L_q: pr = W, flat = 0, so 0 + 0 ≤ 1. Cut of (0, 1)·W: pr = 0, flat = W, so 0 + 0 ≤ 0. (neg) −N ≤ 0, (step) 0, (add), (sub) 0 | holds | — |
| Scope bullet | the three names | they appear in `## Downstream consumers` and in the target text as consumers of this roadmap, each named for the subject listed | holds | names written |
| manifest count | README file names | 29 distinct MDD/LSD/SRI files, ArakelovDegree.lean among them, so 28 others | holds | 30 → 28 |

## Citations touched by this round

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 (route) | ArithmeticGaussianGeometriesPartII §3.2(a), (c), (d) | yes, open head | yes | zero defect with a left inverse over A; direct sums; invariance |
| 1.4 (route) | ArithmeticGaussianGeometriesPartII §5.1 (A13) | yes, open head | yes | a^ℓ_g(r_ℓ(S)) = r_ℓ(g·S) |
| 1.1, 1.3 (*Needs:*) | LatticeSystemsWithRealScalingAndPlaces §7.2 | yes, open head | yes | determinants, used in Checks; the name was only repeated |
| 7.1 (Check) | EntropyProfilesAndGaussianModelsPartII §5.3 and the Conventions, *Step subspaces at zero* | yes, open head | yes | W is a step subspace; the same citation as in the Checks of 6.1 |
| 7.1 (Check) | ContinuousRankLatticesAndFiltrations §10.2 | yes, open head | yes | rank–nullity, used for the cut |

## Checks run

- **Elaboration.** I ran `lake env lean` on `Suggested.lean` from the content checkout, using the existing Tau Ceti olean for `TauCeti.InformationTheory.LabelEntropy`. It took 2.2 s with no errors. The only messages are the 8 "declaration uses `sorry`" warnings, on the eight headline theorems (lines 912, 1004, 1051, 1089, 1101, 1117, 1151 and 1194).
- **Binders.** I put a `#check @…` for each of the 73 named declarations in one scratch copy of the file and elaborated it once: no errors. After normalising whitespace, I compared the elaborated types with the recorded signatures of this head. All 73 are identical: no binder was lost or changed.
- **Dependency check** (the brief's command): `depcheck: 47 roadmaps, 160 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line, and the counts are the same as before the round.
- **Sign check.** `depgraph.sign_problems` on the README, against the old README, reports no problem in the changed lines and none overall.
- **Scratch gate.** I ran the package gate in a scratch repository, with the old files as base and the new ones as head. Every count is 0 and the result is OK.
- **Citation resolver.** It lists only "ArithmeticGaussianGeometries §2.1", as before this round: that roadmap is a board package, neither on main nor an open pull request, and both reviews read §2.1 there. It finds no Lean name missing.

## For the maintainer

- No Lean name, section id or layer changed, so the citations of this roadmap made by other roadmaps and by the design of ArakelovDegreesOnArithmeticGaussianGeometriesPartII are unaffected.
- No new construction is stated, so ownership was not checked again. The supplier additions are unchanged: five records, all with this roadmap as supplier.
- 2a/N01 was disputed because `design/plan.json` fixes the Lean name of 7.3. If a later round renames it, the plan entry has to change too, and this repair may not edit it.
