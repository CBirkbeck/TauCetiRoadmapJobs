# Review of AlmostPeriodicityAndBohrSets (pull request #8013 at 65875e2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `d6212b7`. Accepted with no finding. The one added section, §5.6 at the end of Layer 5 (`2 ^ #Δ ≤ #F` for a finite dissociated subset `Δ` of a commutative group whose subset products lie in a finite set `F`), is true as written: it was proved again in Lean from Mathlib's `MulDissociated` at the pin, in both notations, and its four Checks were recomputed by exhaustive search. Nothing in Mathlib, Tau Ceti or another roadmap states it already, and it supplies what NoPatchRuleByDiagonalizationPartVI §3.1 cites it for. There is one small correction, on untouched text, and one format note; neither blocks, and nothing is left for a human to decide.

## Previous findings

The previous review of this folder (at `a7eb065`) had no finding. The folder is byte-identical at this head, so its small correction C01 (untouched text) and format note N01 stand as they were and are repeated below.

## C01 — Untouched text: README, Conventions (line 100) and Exact supplier contracts, From Tau Ceti (lines 1454–1458): two Tau Ceti declarations named there are absent at the pinned Tau Ceti

A reader who looks up `TauCeti.isMulLeftInvariant_haarProb` (Conventions, "Measured groups") or `TauCeti.eq_haarProb_of_isHaarMeasure_of_isProbabilityMeasure` (From Tau Ceti) finds nothing: at the Tau Ceti commit of the lake manifest (`f98bd9c`), `RepresentationTheory/Compact/Haar.lean` declares `isProbabilityMeasure_haarProb`, `isHaarMeasure_haarProb`, `isMulRightInvariant_haarProb` and `isInvInvariant_haarProb`, and neither name occurs anywhere in the library. The contracts are dated "At Tau Ceti `2fd255d`", an older pin. Left invariance now comes from `isHaarMeasure_haarProb`, and uniqueness from Mathlib's `MeasureTheory.Measure.isHaarMeasure_eq_of_isProbabilityMeasure`. A separate pull request would name those two and bring the two commit labels up to the pins. `Suggested.lean` uses neither name and elaborates.

## N01 — In §5.6 (line 693) the finite commutative group is called `A`, which throughout Layer 5 is the set of positive measure; the next clause calls the same kind of group `G`

A possible wording: "In particular a dissociated subset `Δ` of a finite commutative group `G` has `2 ^ #Δ ≤ #G`, in multiplicative or additive notation (`MulDissociated`, `AddDissociated`)."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.6: `Δ` finite, `MulDissociated`, every subset product in finite `F` ⇒ `2 ^ #Δ ≤ #F` | `Δ = ∅`; `ℤ/2`, `Δ = {1}`; `ℤ/4`, `Δ = {1}`, `F = {1}` | `1 ≤ #F` (empty product in `F`); `2 ≤ 2`; last: `2 ≤ 1` fails, but `F` lacks the empty sum, so the hypothesis excludes it | true; proved in Lean at the pin by `card_powerset` and `card_le_card_of_injOn` | none |
| §5.6, finite-group corollary, both notations | trivial group; `ℤ/4`; `ℤ/8` | trivial: only `∅` dissociated, `1 ≤ 1`; `ℤ/4`: max size 2, `4 ≤ 4`; `ℤ/8`: max size 3, `8 ≤ 8` | true; additive form proved in Lean with `Fintype.card` | N01 (naming only) |
| §5.6 generality against Mathlib | `MulDissociated` at the pin | `[CommGroup α]`, `s : Set α`, `{t : Finset α \| ↑t ⊆ s}.InjOn (∏ x ∈ ·, x)` | README "commutative group", "distinct finite subsets have distinct products": agree | none |
| §5.6 Check: `{1, 2}` in `ℤ/4` | subset sums | `0, 1, 2, 3`, distinct; `2² = 4 = #(ℤ/4)` | true, bound attained | none |
| §5.6 Check: `{1, 3}` in `ℤ/4` | subset sums | `0, 1, 3, 0`: `{1,3}` and `∅` both give `0` | true (not dissociated) | none |
| §5.6 Check: largest dissociated subsets of `ℤ/8` | all 256 subsets | max size 3; eight such sets, `{1,2,4}` among them; `2³ = 8` | true | none |
| §5.6 Check: empty set | `mulDissociated_empty` | `2⁰ = 1 ≤ #F` as `1 ∈ F` | true | none |
| §5.6 "complements 5.2, which treats dissociated sets of characters" | 5.2, first sentence | 5.2: "a finite `MulDissociated` set `Δ` of continuous characters" | true | none |
| Consumer use: NoPatchRuleByDiagonalizationPartVI §3.1(a)–(b), `2^#u ≤ m^#T` in `(ℤ/m)^T` | `b = 0`, `d = 2`, `#T = 1` | `m = 2⁴ = 16`, `#G = 16 ≤ 2^(2^d) = 16`, so `#u ≤ 4` | §5.6's additive finite-group form gives exactly this | none |
| C01: Tau Ceti names in Conventions and From Tau Ceti | Haar.lean at `f98bd9c` | four `haarProb` instances present; the two cited names absent from the whole library | stale names, untouched text | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.6 | Mathlib `MulDissociated` | yes, `Mathlib/Combinatorics/Additive/Dissociation.lean` | yes | no other roadmap is cited by §5.6 |
| 5.6 | Mathlib `AddDissociated` | yes, same file (`to_additive`) | yes | additive reading |
| NoPatchRuleByDiagonalizationPartVI 3.1 (consumer, same pull request) | AlmostPeriodicityAndBohrSets §5.6 | yes, this head | yes: `2^#u ≤ #G` for dissociated `u` in a finite abelian `G` | its Needs line, Dependencies and supplier contract all name §5.6 |

Downstream use: NoPatchRuleByDiagonalizationPartVI §3.1(a)–(b), 4 clauses: finite abelian group `(ℤ/m)^T` → Mathlib `ZMod` and pi `Fintype`; dissociated `u` → Mathlib `AddDissociated`; `u` finite → `Finset`; `2^#u ≤ #G` → §5.6, additive form. This roadmap's own headline statements are unchanged.

Overlap check: read FourierAnalyticAdditiveCombinatorics, GowersUniformityNorms, CompactGroups (and SidonSetsAndLinearEquations, the only other roadmap that names Mathlib's dissociated sets); nothing shared. A search of every roadmap on main and at the open heads for `MulDissociated`, `AddDissociated` and dissociated sets finds no statement of the size bound outside this roadmap and its consumer; Mathlib's `Dissociation.lean` has no cardinality bound; Tau Ceti's only "dissociated" is the unrelated notion for exchangeable arrays. Owner of §5.6: this roadmap. The other open pull request that changes this roadmap merges cleanly with this one and adds no §5.6.

Source independence: changed passages only; 6 passages of §5.6 (statement, proof sentence, four Checks) compared with 2 sources (Mathlib's `MulDissociated` docstring as read now; Sanders2013, proof of Lemma 5.2, as recorded by the previous review of the identical text), none shared beyond the definition of dissociation; largest share of locators Sanders2012, as before; no layer added, removed or reordered, so contents not compared again.

Research link: §5.6 is the subset-sum count used inside Chang-type covering arguments (Chang 2002; Sanders 2013, proof of Lemma 5.2), beside the Croot–Sisask lemma (2010) and Sanders' Bogolyubov–Ruzsa bound (2012) that the roadmap's headlines state; rests on the README's References and Sanders 2013 as read in the previous round.

Scope: mainstream mathematics — §5.6 is the counting step of Sanders, Bull. Amer. Math. Soc. 50 (2013) 93–127, proof of Lemma 5.2 (with `S = {0}`); the roadmap's headlines rest on Sanders, Anal. PDE 5 (2012) 627–655. Venues read from the arXiv journal references; no cited author matches the pull request's author.

- Filed text: none found.
- Scope of the change: §5.6 is a statement the roadmap's subject (dissociated sets and Chang's lemma, 5.2–5.3) uses and refereed literature the README cites contains; a maintainer has also decided the pull request is in scope.
- Placement: §5.6 follows the last Check of 5.5 and precedes `## Layer 6`; the README at the merge base mentions no `5.6`; no old line changes (23 insertions, 0 deletions); no line is added to the README's lists; it has a `*Needs:*` line, no record line and no source line, and its route (subsets inject into `F` by their products) derives it from the Mathlib definition alone.
- Library declarations opened at the pins: Mathlib `Combinatorics/Additive/Dissociation.lean` (`MulDissociated`, `mulDissociated_empty`, `mulDissociated_singleton`, `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated`), `MeasureTheory/Measure/Haar/Unique.lean` (`isHaarMeasure_eq_of_isProbabilityMeasure`); Tau Ceti `RepresentationTheory/Compact/Haar.lean`.
- Automatic checks: all passed at this head. Dependency check, rerun: `depcheck: 138 roadmaps, 679 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check, rerun: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`. Outside the pull request's three roadmap folders the diff against `main` is empty.
- Elaboration: `Suggested.lean` (unchanged) gives 20 `sorry` warnings and nothing else. A probe stating and proving §5.6 in multiplicative form and its additive finite-group corollary elaborates with no message. The seeded sample falls in no changed or affected passage; the README flags no locator as unverified.
- Fingerprints: no unit of this folder changes fingerprint; no record is needed. `metadata.toml` has `core = true` and is unchanged.
- Pull request text: the description says this folder receives §5.6 as a new section at the end of a layer, with nothing else in it changing, and states the bound as the README does; the head agrees.

## Filed text

Filed text: none found.

## Not verifiable

- Sanders 2013, Lemma 5.2: not reopened this round; the text of §5.6 is unchanged since the round that read it, and §5.6 carries no source line.
- That the two names of C01 exist at Tau Ceti `2fd255d`: that commit was not opened this round.

## Source issues

- none

## For the human reviewers

- none
