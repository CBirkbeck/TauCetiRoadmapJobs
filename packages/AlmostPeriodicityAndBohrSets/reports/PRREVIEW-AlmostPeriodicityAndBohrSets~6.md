# Review of AlmostPeriodicityAndBohrSets (pull request #8013 at a7eb065)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `d6212b7`. Accepted with no finding. The one added section, §5.6 at the end of Layer 5, states `2 ^ #Δ ≤ #F` for a finite dissociated subset `Δ` of a commutative group whose subset products all lie in a finite set `F`. It is true as written: a four-line Lean proof from Mathlib's `MulDissociated` elaborates at the pin, and its four Checks hold when recomputed. Mathlib, Tau Ceti and the other roadmaps do not already state it, and it gives NoPatchRuleByDiagonalizationPartVI §3.1 exactly what that section cites it for. There is one small correction, on untouched text (two Tau Ceti names absent at the current pin), and one format note. Neither blocks, and nothing is left for a human to decide.

## Previous findings

The previous review of this folder had no finding, no small correction and no format note, so there is nothing to repair.

## C01 — Untouched text: README, Conventions (line 100) and Exact supplier contracts, From Tau Ceti (lines 1454–1458): two Tau Ceti declarations named there do not exist at the pinned Tau Ceti

A reader who looks up `TauCeti.isMulLeftInvariant_haarProb` (Conventions, "Measured groups") or `TauCeti.eq_haarProb_of_isHaarMeasure_of_isProbabilityMeasure` (From Tau Ceti) finds nothing. At the Tau Ceti commit in the lake manifest (`f98bd9c`, the same at the merge base), `RepresentationTheory/Compact/Haar.lean` declares `isProbabilityMeasure_haarProb`, `isHaarMeasure_haarProb`, `isMulRightInvariant_haarProb` and `isInvInvariant_haarProb`, and neither name occurs anywhere in the library. Both do exist at `2fd255d`, the commit the contracts name ("At Tau Ceti `2fd255d`", Haar.lean there), so the contracts describe an older pin. Left invariance now comes from `isHaarMeasure_haarProb`. Uniqueness comes from Mathlib's `MeasureTheory.Measure.isHaarMeasure_eq_of_isProbabilityMeasure`, which the opening of Layer 5 already uses. The fix, in a separate pull request, would name those two declarations and update "At Tau Ceti `2fd255d`" and "At Mathlib `1b1ccf4b`" to the pinned commits. `Suggested.lean` does not use either name and elaborates.

## N01 — In §5.6 (line 693) the finite commutative group is called `A`, while throughout Layer 5 `A` is the set of positive measure (`A ⊆ G`); the next clause then calls the same kind of group `G`

Suggested wording: "In particular a dissociated subset `Δ` of a finite commutative group `G` has `2 ^ #Δ ≤ #G`, in multiplicative or additive notation (`MulDissociated`, `AddDissociated`)."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.6: `Δ` finite, `MulDissociated`, every subset product in finite `F` ⇒ `2 ^ #Δ ≤ #F` | `Δ = ∅`; `ℤ/2`, `Δ = {1}`; `ℤ`, `Δ = {1,2,4}`, `F = {0,…,7}`; `ℤ/4`, `Δ = {1}`, `F = {1}` | `1 ≤ #F` (`F` holds the empty product); `2 ≤ 2`; `8 ≤ 8`; last: `2 ≤ 1` fails, `F` lacks the empty sum: hypothesis needed, stated | true; the Lean statement with `[CommGroup α]` is proved at the pin by `card_powerset` and `card_le_card_of_injOn` | none |
| §5.6, the finite-group corollary in both notations | trivial group; `ℤ/4`; `(ℤ/2)ⁿ` | trivial: only `∅` is dissociated (`mulDissociated_singleton` needs `a ≠ 1`), `1 ≤ 1`; `ℤ/4`: maximum 2, `4 ≤ 4`; `(ℤ/2)ⁿ`: dissociated = independent, `2ⁿ = #G` | true; the additive form is also proved in Lean | N01 (naming only) |
| §5.6 generality: README "commutative group" against Mathlib | `#check @MulDissociated`, `@AddDissociated` at the pin | `[CommGroup α] → Set α → Prop`, `[AddCommGroup α] → Set α → Prop` | agree | none |
| §5.6 Check: `{1, 2}` in `ℤ/4` | subset sums | `∅:0, {1}:1, {2}:2, {1,2}:3`, all distinct; `2² = 4 = #(ℤ/4)` | true; the bound is attained | none |
| §5.6 Check: `{1, 3}` in `ℤ/4` not dissociated | subset sums | `0, 1, 3, 0`: `{1,3}` and `∅` both sum to `0` | true | none |
| §5.6 Check: in `ℤ/8` the largest dissociated sets have 3 elements, `{1,2,4}` among them | exhaustive search over all subsets | maximum size 3 (8 such sets, `{1,2,4}` included, sums `0…7`); `2³ = 8` | true | none |
| §5.6 Check: the empty set | Mathlib `mulDissociated_empty` | `2⁰ = 1 ≤ #F`, since `1 ∈ F` | true | none |
| Consumer use: NoPatchRuleByDiagonalizationPartVI §3.1(b), `2^#u ≤ m^#T` for rows in `(ℤ/m)^T` | `b = 0`, `d = 2`, `#T = 1` | `(b+d+2)·#T = 4 ≤ 2^d = 4`; `m = 16`, `#G = 16`, so `#u ≤ 4 = 2^d` | §5.6's additive finite-group form gives exactly this | none |
| C01: Tau Ceti names in Conventions and From Tau Ceti | Haar.lean at the pin `f98bd9c` and at `2fd255d` | pin: only `isProbabilityMeasure_`, `isHaarMeasure_`, `isMulRightInvariant_`, `isInvInvariant_haarProb`; `2fd255d`: the two names present | stale names in untouched text | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.6 | Mathlib `MulDissociated` | yes, `Combinatorics/Additive/Dissociation.lean` | yes: finite subsets with distinct products, `[CommGroup α]` | the definition the statement is about |
| 5.6 | Mathlib `AddDissociated` | yes, same file (`to_additive`) | yes | additive reading |
| NoPatchRuleByDiagonalizationPartVI 3.1 (consumer, same pull request) | AlmostPeriodicityAndBohrSets §5.6 | yes, this head | yes: `2^#u ≤ #G` for dissociated `u` in finite abelian `G` | §5.6 cites no other roadmap |

Downstream use: NoPatchRuleByDiagonalizationPartVI §3.1(a)–(b), the bound for a dissociated set of rows. Its 4 clauses: finite abelian group `(ℤ/m)^T` → Mathlib `ZMod` with the product `Fintype`; dissociated `u` → Mathlib `AddDissociated`; `u` finite → `Finset`; `2^#u ≤ #G` → §5.6 (additive finite-group form). The roadmap's own headline statements are unchanged.

Overlap check: read the dissociation passages of FourierAnalyticAdditiveCombinatorics and SidonSetsAndLinearEquations on main (both list Mathlib's dissociated sets as unused and not restated). Searched GowersInverseTheorem, GowersUniformityNorms, CompactGroups, NilsequenceEquidistribution, BanachSpaceTheory and every roadmap on main and at the open heads for dissociated sets and subset-sum bounds: none states the size of a dissociated set. Mathlib has `Finset.subsetSum` but no cardinality bound for dissociated sets, and Tau Ceti uses neither `MulDissociated` nor `AddDissociated`. Owner of §5.6: this roadmap; nothing shared. No other open pull request changes this roadmap or adds a §5.6 to it.

Source independence: changed passages only. Compared 6 passages of §5.6 (the statement, the proof sentence, four Checks) with 2 sources: Sanders2013, proof of Lemma 5.2 (Sanders2013 lines 505–518), and Mathlib's `MulDissociated` docstring. Nothing is shared beyond the definition of dissociation, which the mathematics forces. The largest share of locators is Sanders2012's, as in the earlier reviews. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: §5.6 is the subset-sum count inside Chang's covering lemma (Chang 2002; Sanders 2013, proof of Lemma 5.2, the case `S = {0}`). It sits beside the Croot–Sisask lemma (Croot–Sisask 2010) and Sanders' Bogolyubov–Ruzsa and Freiman–Ruzsa bounds (Sanders 2012, 2013). This rests on the README's References and on Sanders 2013 as read.

Scope: mainstream mathematics — §5.6 is the counting step of Sanders, Bull. Amer. Math. Soc. 50 (2013) 93–127, proof of Lemma 5.2 (with `S = {0}`); the roadmap's headlines rest on Sanders, Anal. PDE 5 (2012) 627–655. Venues read from the arXiv journal references; no cited author matches the pull request's author.

- Filed text: none found.
- Scope of the change: §5.6 is a statement the roadmap's subject (dissociated sets and Chang's lemma, 5.2–5.3) uses, and refereed literature the README cites states it (Sanders 2013, as above). It is not of the contributor's own devising.
- Placement: §5.6 follows the last Check of 5.5 and precedes `## Layer 6`. `5.6` is the next free id: the README at the merge base mentions no `5.6`. No existing unit is renumbered, and the README's lists, other files and `Suggested.lean` are unchanged. It carries a `*Needs:*` line and no record line. Its route (subsets inject into `F` by their products) is visible and uses only the Mathlib definition.
- Source locators checked against the text: Sanders 2013, Lemma 5.2 and its proof (arXiv v1, p. 13). Sanders 2012 §6 and Green–Ruzsa 2007 were searched for an explicit statement (neither has one). The seeded sample falls in no changed or affected passage and was not reopened. The README flags no locator as unverified.
- Library declarations opened at the pins: Mathlib `Combinatorics/Additive/Dissociation.lean` (`MulDissociated`, `mulDissociated_empty`, `mulDissociated_singleton`, `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated`), `Combinatorics/Additive/SubsetSum.lean`; Tau Ceti `RepresentationTheory/Compact/Haar.lean` at the pin and at `2fd255d`.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 83 roadmaps, 326 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d6212b789d01`. No file outside the pull request's three roadmap folders changes.
- Elaboration of `Suggested.lean` (unchanged): 20 `sorry` warnings and nothing else. A Lean probe stating and proving §5.6 (multiplicative and additive forms) elaborates with no warning.
- Fingerprints: no unit of this folder changes fingerprint, so no record is needed.
- Pull request text: the description says that this folder receives a supplier addition (a new section at the end of a layer, with nothing else in the folder changing). The head agrees. No sentence about this folder is contradicted.

## Filed text

Filed text: none found.

## Not verifiable

- Tao–Vu, *Additive Combinatorics*, §4.5, to which Sanders 2013 refers for dissociativity: no legal copy sought (a Cambridge book); not needed, since Sanders 2013 carries the count.
- The consumer's locator into openai/math (`D/PatchCut.lean`, `dissociated_size`): not opened. §5.6 has no Lean declaration, so there is no shape to compare.

## Source issues

- **Misprint** in Sanders2013 at Lemma 5.2, remark after the proof, p. 13 (arXiv v1): the source sends the reader to Tao–Vu §4.5 or "the book" of Rudin and then again to Rudin; it should name Rudin's book once; affects nothing.

## For the human reviewers

- none
