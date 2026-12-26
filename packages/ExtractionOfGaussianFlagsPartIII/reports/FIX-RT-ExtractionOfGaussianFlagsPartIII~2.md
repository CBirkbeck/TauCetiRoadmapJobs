# FIX-RT-ExtractionOfGaussianFlagsPartIII~2

This repairs red-team round 2. Both passes accepted the roadmap with no finding. Pass a raised one small correction and two format notes; pass b raised two small corrections and two format notes. Each note has its own section below, and the two N01 notes share one section. Only `packages/ExtractionOfGaussianFlagsPartIII/README.md` changed. `Suggested.lean`, `sources.toml`, `metadata.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## RT-ExtractionOfGaussianFlagsPartIII~2a/C01 (small correction) — applied

Old → new, Conventions, Numbering: "The other parts of the family cite this roadmap's sections as §1–§17 with clause letters." → "The family's short references number this roadmap's sections §1–§17, with clause letters, and the other parts cite them at the ids of this roadmap's layers."

Same pattern, next bullet: "the one the family cites as §N" → "the one the family's short references number §N".

Verified. ExtractionOfGaussianFlags at its open head writes "ExtractionOfGaussianFlagsPartIII §2.17(c)" (its 2.7 Comparison and its consumer entry). ExtractionOfGaussianFlagsPartIV at its open head cites §§1.1, 1.4, 1.8, 2.9–2.11 and 2.15–2.17, and uses "§17(c) of the third part" only as the family's short name in its own numbering note. The N ↦ k.N mapping of the bullet is unchanged.

## RT-ExtractionOfGaussianFlagsPartIII~2a/N01, RT-ExtractionOfGaussianFlagsPartIII~2b/N01 (format note) — not actionable in this package: the worker renumbers whichever of the two additions merges second, with its citations, and 1.4 is the id its check accepts on main today

No edit. CATZeroSpaces on main (4dc9198) still ends Layer 1 at §1.3, so §1.4 is the next free id, and the worker's check refuses any other. ArithmeticTensorProductFormulaPartV's §1.4 exists only at its open head. Round 1 settled this the same way, and both passes say that reason holds.

## RT-ExtractionOfGaussianFlagsPartIII~2a/N02 (format note) — applied

Old → new. The *Needs:* line of 2.17 "§§1.8, 2.9, …" → "§§1.1, 1.8, 2.9, …". Its Dependencies entry "2.17 uses 1.8, 2.9–2.16, …" → "2.17 uses 1.1, 1.8, 2.9–2.16, …".

Verified. The route of 2.17(a) takes I = masks × vertices as "a type with air, 1.1(a)". The new edge points to an earlier section, so there is no cycle.

Pattern. I scanned every section for own ids in its statement, route and Checks that are missing from its *Needs:* line. Two remain, and both are forward pointers, not needs. 1.1(b) defines Gen as the seeds of "the mixed generator of 1.8". A Check of 2.10 says how 2.15(b) chooses t.

## RT-ExtractionOfGaussianFlagsPartIII~2b/C01 (small correction) — disputed

The suggested change makes the README fail the section check. In a package on the board, that check reads the *Needs:* lines against CATZeroSpaces on main and does not apply this package's addition. I wrote "CATZeroSpaces §1.4" on the line of 1.3 and ran `gate --sections`:

```text
UNRESOLVED: TauCetiRoadmap/ExtractionOfGaussianFlagsPartIII/README.md:107: CATZeroSpaces §1.4: mentioned in the README, never defined
sections: 1 finding(s) against 4dc9198b3802 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

With the layer form restored, the check gives 0 findings (below). The brief makes an `UNRESOLVED:` line a defect of the README, so the *Needs:* line keeps "CATZeroSpaces Layer 1 (its section on the averaged quadrilateral inequality for commuting permutations)". That layer exists on main, and the parenthesis names the one section used. The Dependencies entry, Scope and the contracts keep the id 1.4, which is how `additions.package_problems` finds the citation (it returns `[]`). The layer form also stays right if the unit is renumbered (N01). Once the port has applied the unit to main, the id form resolves.

## RT-ExtractionOfGaussianFlagsPartIII~2b/C02 (small correction) — applied

Old → new, Comparison of 1.8: "§13.2.3 (p. 357) bounds the costs of generators and of refreshes by smaller powers of k times the variance." → "§13.2.3 (p. 357) bounds the squared cost of each listed generator and of refreshing a column by the variance times k^(−47) and k^(−0.9) respectively, up to constant factors."

Verified at OAI26TSF lines 17799–17800, p. 357: the bounds are O(V·k^(−47)) for a listed generator and O(V·k^(−0.9)) for refreshing a uniformly chosen column. The filed comparison of §8 states the same two exponents, so the sentence is now closer to the filed text. The next sentence, with r/cols⁸ and 2^80·r against the variance cols·r, is unchanged.

## RT-ExtractionOfGaussianFlagsPartIII~2b/N02 (format note) — applied differently

Old → new, in the Dependencies entries:
- 1.1: "HyperfiniteLengthCategories §§2.5 and 3.8" → "§§2.5, 3.6 and 3.8";
- 1.2 and 2.16: "HyperfiniteLengthCategories §2.5" → "§§2.5 and 4.9–4.12";
- 1.3: "HyperfiniteLengthCategories §§3.6 and 4.9–4.12" added, and that roadmap named in the closing clause of its *Needs:* line;
- 1.5: "§2.5" → "§§2.5, 3.6 and 4.9–4.12".

Why not only 1.1 and 1.3. 1.1 uses internal maps, internal finite subsets and permutations (HyperfiniteLengthCategories §3.6(a)–(c)), but no legal family. 1.2 (legal F), 1.5 (legal f, m, a, b) and 2.16 (legal f, F) use legality and reach neither 1.1's nor 1.3's legality through their own needs. With these five entries, every section that uses §3.6 or §§4.9–4.12 reaches one of them:
- 1.4, 1.6–1.8, 2.9, 2.10, 2.12, 2.14 and 2.15 through 1.3;
- 2.11 and 2.13 through 1.5;
- 2.17 through 1.8.

I checked these sections in the board design of HyperfiniteLengthCategories: §3.6 covers internal maps, predicates and finiteness, and §§4.9–4.12 cover spaces and legal elements, legality on internal types, the closure rules and packing. The Scope list already names exactly these sections, and so do the contracts and the notation bullet of the Conventions. No other Scope-listed section was missing from every Dependencies entry. The roadmap-level edge already existed: `depgraph.supplier_edges` gains only line 107 for HyperfiniteLengthCategories.

## Adversarial pass on the changed text

No statement, Check or Lean declaration changed. The pass covers the changed sentences and the new needs.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Numbering: section N is k.N, clause letters kept | §17(c), §10(a), §1(a), against the citations at the open heads | N = 17 lies in §§9–17, so Layer 2 → 2.17(c), which ExtractionOfGaussianFlags writes; N = 10 → 2.10, which ExtractionOfGaussianFlagsPartIV cites; N = 1 → 1.1(a), which ExtractionOfGaussianFlagsPartIV cites | the mapping holds | wording only |
| Suppliers' sections: minor id N is the family's §N | HyperfiniteLengthCategoriesPartII §12(d); ExtractionOfGaussianFlagsPartII §15(c); ExtractionOfGaussianFlags §5(c) | the layer tables in ExtractionOfGaussianFlagsPartIV's Conventions give HLC-II Layer 4 = §§10–13 → 4.12; EGF-II Layer 4 = §§12–15 → 4.15; EGF Layer 2 = §§3–9 → 2.5 | the examples of the bullet hold | wording only |
| 1.8 Comparison: exponents −47 and −0.9 | OAI26TSF p. 357; the roadmap's own bills | manuscript: V·k^(−47) for a generator, V·k^(−0.9) for a refresh; here r/cols⁸ = variance·cols^(−9) for renamings and gates, 2^80·r = 2^80·variance·cols^(−1) for a flip | both are negative powers of the size times the variance; the comparison the next sentence draws now has its terms | applied |
| 2.17 ← 1.1 | the route of 2.17(a) | it uses \|masks × vertices\|ₕ with air: (internal finite subsets of Col, from a type small at ρ) × Vertex, by 1.1(a) and (b) | the need is used; 1 < 17 | applied |
| 1.1 ← HLC §3.6 | internal maps Col × … → Bit (Vertex), internal finite subsets, internal permutations | §3.6(a) internal maps, §3.6(c) finiteness; the permutations come from HyperfiniteLengthCategoriesPartII §5.14(f), already listed | the need is used | applied |
| 1.2, 1.3, 1.5, 2.16 ← HLC §§4.9–4.12 | legal F (1.2); legal γ, η (1.3(d)); legal f (1.5(a)), legal m, a, b (1.5(b)); legal f, F (2.16(a), (b)) | each statement says "legal", and legality is HLC §4.10(b) (internal maps are legal) with the closure rules of §4.11 | the need is used | applied |
| 1.3, 1.5 ← HLC §3.6 | internal predicates on J (1.3(d)); Draw_n(J) as internal maps [n] → J (1.5) | §3.6(b) predicates, §3.6(a) internal maps | the need is used | applied |
| Section graph after the edits | own edges | every own need points to an earlier section; the new external entries are to a roadmap that was already a supplier | section check 0 findings, depcheck 0 problems | none |

## Supplier citations of the changed sections

Changed sections: 1.1, 1.2, 1.3, 1.5, 2.16 and 2.17 (Dependencies entries, and the *Needs:* lines of 1.3 and 2.17), and 1.8 (its Comparison, which cites the manuscript, not a roadmap). The table has a row for each citation in these sections. HyperfiniteLengthCategories and its Parts II, III, IV and VI, and ExtractionOfGaussianFlags, were read in their board designs. SamplingFromExpandingNets was read at afc263f, the head of its open pull request, which has moved since round 2 read it; §§1.1, 1.2, 1.6, 2.8 and 2.9 are all there. ExtractionOfGaussianFlagsPartII was read at the head of its open pull request, and ApproximateNashEquilibria and CATZeroSpaces on main. CATZeroSpaces §1.4 is this package's addition.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SamplingFromExpandingNets §1.1 | yes, head afc263f | yes | clocks, q = 2^L |
| 1.1 | SamplingFromExpandingNets §1.2 | yes, head afc263f | yes | decks (draws), write, cap |
| 1.1 | HyperfiniteLengthCategories §2.5 | yes, design | yes | transfer of the cardinalities |
| 1.1 | HyperfiniteLengthCategories §3.6 | yes, design | yes | internal maps (a), predicates (b), finiteness (c) |
| 1.1 | HyperfiniteLengthCategories §3.8 | yes, design | yes | the horizon, testable types |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes, design | yes | moderate (d), testable as \|I\|ₕ ≼_H 1 (e) |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design | yes | small types (a) |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes, design | yes | log 2 ≤ 1 (a), Q_i (c), Slack_i and Cloud_i (d) |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, design | yes | bits, packets, tapes (e) |
| 1.2 | SamplingFromExpandingNets §1.1 | yes, head afc263f | yes | d = res q |
| 1.2 | SamplingFromExpandingNets §1.6 | yes, head afc263f | yes | nets, edge, Port(c, V) (c) |
| 1.2 | HyperfiniteLengthCategories §2.5 | yes, design | yes | transfer |
| 1.2 | HyperfiniteLengthCategories §§4.9–4.12 | yes, design | yes | legal F; internal maps are legal (4.10(b)) |
| 1.2 | HyperfiniteLengthCategoriesPartII §1.1 | yes, design | yes | laws of ≤ₐ (b) |
| 1.2 | HyperfiniteLengthCategoriesPartII §2.7 | yes, design | yes | internal approximation (b) |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design | yes | sums (b), averages (d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9 | yes, design | yes | length categories, objects |
| 1.2 | HyperfiniteLengthCategoriesPartIV §§1.2–1.4 | yes, design | yes | flags within [0, 1] |
| 1.3 | SamplingFromExpandingNets §2.8 | yes, head afc263f | yes | display, (a), (d) |
| 1.3 | CATZeroSpaces Layer 1, its section on commuting permutations (§1.4 in the Dependencies) | yes, this package's unit | yes | finite form only; the route proves the residue forms |
| 1.3 | HyperfiniteLengthCategories §3.6 | yes, design | yes | internal predicates on J (b) |
| 1.3 | HyperfiniteLengthCategories §§4.9–4.12 | yes, design | yes | legal γ and η |
| 1.3 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 4.13 | yes, design | yes | square roots (c); reindexing (d); telescoping (d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9 | yes, design | yes | length categories, dim |
| 1.3 | HyperfiniteLengthCategoriesPartIV §§1.2–1.4 | yes, design | yes | flags, const_a |
| 1.3 | HyperfiniteLengthCategoriesPartVI §§3.10 and 4.13 | yes, design | yes | d; triangle (a), CN (b), quadGap (c) |
| 1.5 | SamplingFromExpandingNets §1.2 | yes, head afc263f | yes | cap, the refreshing law, the average over Bit (b) |
| 1.5 | HyperfiniteLengthCategories §2.5 | yes, design | yes | transfer of the recursion |
| 1.5 | HyperfiniteLengthCategories §3.6 | yes, design | yes | Draw_n(J) as internal maps (a) |
| 1.5 | HyperfiniteLengthCategories §§4.9–4.12 | yes, design | yes | legal f, m, a, b |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design | yes | averages (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9 | yes, design | yes | objects |
| 1.5 | HyperfiniteLengthCategoriesPartIV §§1.2–1.4 | yes, design | yes | flags within [0, 1] |
| 1.5 | HyperfiniteLengthCategoriesPartVI §§3.10 and 4.13 | yes, design | yes | d and mid |
| 1.5 | ExtractionOfGaussianFlags, Conventions | yes, design | yes | iterCap |
| 1.5 | ExtractionOfGaussianFlagsPartII §4.15 | yes, open head | yes | Gossip (c) |
| 2.16 | SamplingFromExpandingNets §2.8 | yes, head afc263f | yes | d² ≤ dim V within [0, 1] (d) |
| 2.16 | ApproximateNashEquilibria §3.1 | yes, main | yes | one-sided sampling, values in [0, 1], log\|J\| < 2kε², support condition |
| 2.16 | HyperfiniteLengthCategories §2.5 | yes, design | yes | transfer of (c) |
| 2.16 | HyperfiniteLengthCategories §§4.9–4.12 | yes, design | yes | legal f, F |
| 2.16 | HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 3.8, 4.10, 4.11 and 4.12 | yes, design | yes | val, res; approximation (b); moderate bound (c); probabilities (b); expectations (c)–(d); averages |
| 2.16 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 4.15 and 4.17 | yes, design | yes | products and their dim (4.17(d)) |
| 2.16 | HyperfiniteLengthCategoriesPartIV §§1.2–1.4 | yes, design | yes | flags |
| 2.16 | HyperfiniteLengthCategoriesPartVI §§3.10 and 4.11 | yes, design | yes | d(pi x, pi y)² = Σ (b) |
| 2.16 | ExtractionOfGaussianFlags §2.4 | yes, design | yes | closure of stacks under powers (b) |
| 2.17 | SamplingFromExpandingNets §1.2 | yes, head afc263f | yes | balanced maps (a) |
| 2.17 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 5.14 | yes, design | yes | res; averages; (S3) |
| 2.17 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, design | yes | Rect (d), pure (e) |
| 2.17 | ExtractionOfGaussianFlags §§2.4 and 2.5 | yes, design | yes | stacks; NoPort (c) |
| 2.17 | ExtractionOfGaussianFlagsPartII §4.15 | yes, open head | yes | Gossip (c) |

## Checks

Elaboration of `Suggested.lean` (`lake env lean`, run from the content checkout; the file is unchanged):

```text
packages/ExtractionOfGaussianFlagsPartIII/Suggested.lean:52:8: warning: declaration uses `sorry`
```

Binder check. I elaborated a scratch copy of the file with `#check @TauCetiRoadmap.ExtractionOfGaussianFlagsPartIII.exists_sample_abs_sub_tsum_le` appended. Every binder printed is in place: `[Fintype I] (P : PMF J)`, `P.support.Finite`, `{b : ℝ}`, `10 ≤ b`, `f : I → J → ℝ`, the bound on the support, `Real.log ↑(Fintype.card I) ≤ b`, `{n : ℕ}`, `b ^ 8 ≤ ↑n`. The conclusion is that of 2.16(c). Nothing changed, and the file has no section `variable`.

Dependency check:

```text
depcheck: 164 roadmaps, 892 edges, 0 problem(s)
```

Section check, final README:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at afc263f)
sections: 0 finding(s) against 4dc9198b3802 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. The single UNRESOLVED line quoted under ~2b/C01 came from the trial of that change, and it went away when the change was reverted.

I also ran the worker's own checks locally. `depgraph.sign_problems` gives `[]`. `depgraph.supplier_edges` gives the same supplier roadmaps as at the previous head; its one difference is the new line 107 for HyperfiniteLengthCategories. `additions.package_problems` gives `[]`. The README scans `scan_latex`, `scan_layer_ids`, `scan_pr_numbers`, `scan_private_paths`, `scan_process_residue`, `scan_tex_residue`, `scan_target_ids` and `scan_long_fences` all give `[]`. No gate failures were listed for this round.

## For the maintainer

- **Shared id in CATZeroSpaces** (N01): no change since round 1. If the section of ArithmeticTensorProductFormulaPartV reaches main first, the worker renumbers this unit and its citations follow. The *Needs:* line of 1.3 names the layer and the subject, so it needs no change at that renumbering.
- Once the unit is on main, the *Needs:* line of 1.3 can carry the id, as ~2b/C01 asks.
- No Lean name, section id or clause letter changed. The citations of ExtractionOfGaussianFlagsPartIV and ExtractionOfGaussianFlags are unaffected.
- The head of SamplingFromExpandingNets is now afc263f, and every section cited from it still exists there.
- Ownership: this round adds no construction, so ownership was not re-checked beyond the sections cited above.

## Beyond the filed text

New needs:
- the Dependencies entries HyperfiniteLengthCategories §3.6 (1.1, 1.3, 1.5) and §§4.9–4.12 (1.2, 1.3, 1.5, 2.16), where the filed needs do not list them;
- the own need 2.17 ← 1.1.

Also the wording of the Numbering convention. All of these are checked above.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §1 Types with air, bit matrices, the room | 1.1 | same; needs gain HyperfiniteLengthCategories §3.6 |
| §2 The witness of a failed port | 1.2 | same; needs gain HyperfiniteLengthCategories §§4.9–4.12 |
| §3 Energies along permutations | 1.3; the general addition is CATZeroSpaces §1.4 | same; needs gain HyperfiniteLengthCategories §§3.6 and 4.9–4.12; the *Needs:* line keeps the layer form for the addition (~2b/C01) |
| §5 Draws and the lazy walk | 1.5 | same; needs gain HyperfiniteLengthCategories §§3.6 and 4.9–4.12 |
| §8 Files and the charge | 1.8 | same; the Comparison now carries the filed exponents −47 and −0.9 of §13.2.3 (~2b/C02) |
| §16 Freezing on a stack | 2.16 | same; needs gain HyperfiniteLengthCategories §§4.9–4.12 |
| §17 Prints and the raw cube | 2.17 | same; needs gain 1.1 (~2a/N02) |
