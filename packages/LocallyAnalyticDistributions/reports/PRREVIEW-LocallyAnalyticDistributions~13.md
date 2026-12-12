# Review of LocallyAnalyticDistributions (pull request #5289 at 82c8fb4)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a9e64ea`, so this round reads the pull request's title and description against this head. What they say about this folder agrees with it, and the sentence the previous review corrected is repaired; one quotation of the consumer's contract is not that contract's wording. No finding; accepted, with one small correction (the quotation) and one format note (carried over), neither blocking. Nothing is left for a human to decide.

## C01 — The description quotes the consumer's contract as asking for "lattice-barrelled if and only if Mathlib's `BarrelledSpace`", and the contract does not say that

The note "A contract that asked for a false equivalence" puts those words in quotation marks as what LocallyAnalyticRepresentationsOfLocalGroups asks. A reader who opens the contract to see the false request finds no "if and only if": its sentence (`TauCetiRoadmap/LocallyAnalyticRepresentationsOfLocalGroups/README.md`, the entry for `gap:barrelled-banach-steinhaus` under *From TauCetiRoadmap.LocallyAnalyticDistributions*, line 1679) asks for "the comparison of barrelledness in the lattice sense (every closed O_E-lattice is open) with Mathlib's `BarrelledSpace` over E". The equivalence is what the consumer's uses need (it applies Mathlib's theorem to a general barrelled space), not what the contract states, and the unit added here is a comparison, so it answers the contract as worded.

The text that would be right: "LocallyAnalyticRepresentationsOfLocalGroups asks for the comparison of lattice barrelledness with Mathlib's `BarrelledSpace`, and its uses need the two to be equivalent. One direction fails: …", with the heading "A contract whose uses need a false equivalence".

## N01 — *Barrelled spaces* and *Banach–Steinhaus for barrelled spaces* could carry the standard locator beside "derived"

Both units still give a source sentence of the form "Source: derived from …" only (README lines 201 and 221). The definition, the theorem and the Baire and inductive-limit examples are in Schneider's notes, §6 (the definition before Proposition 6.15, Proposition 6.15 and the Examples after Corollary 6.16, pp. 39–40), which §0.0 already cites; the locator could be added to each source sentence.

## Previous findings

The previous review, of `a9e64ea`, had no finding (no R01); its two remarks:

- C01 — repaired: the description now reads "with target in the nonarchimedean locally convex category; its second Check shows that barrelledness of the source cannot be dropped", which is what the second Check of the unit (README line 233) shows.
- N01 — not applied: "Source: derived from *Barrelled spaces*." (line 221) and the like sentence of line 201. Written again as N01 above; a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: K^(I), I uncountable, every lattice open, is lattice-barrelled but Σ\|x_i\| is lower semicontinuous and not continuous (second Check of *Barrelled spaces*) | p=Σ\|x_i\|; lattice L∋c_ie_i | on x+{\|y_i\|<\|x_i\| on supp x}: p≥p(x). Some N has infinitely many \|c_i\|≥1/N; N+1 of them give p≥(N+1)/N>1 inside L | Pass | none |
| Description: "its second Check shows that barrelledness of the source cannot be dropped" | f_n(x)=c^(−n)x_n on finitely supported sequences, sup norm | f_n(x)=0 beyond the support: pointwise bounded; ‖e_n‖=1, \|f_n(e_n)\|=\|c\|^(−n)→∞: not equicontinuous | Pass | none |
| Description: the quoted "if and only if" contract | consumer's contract entry, line 1679 | contract: "the comparison of … with Mathlib's `BarrelledSpace`"; no "if and only if" in the entry | Quotation not the contract's wording | C01 |
| Description: "in five places" | consumer's uses of `PolynormableSpace.banach_steinhaus` on a general barrelled space | §0.2 statement (line 87) and *Needs:* (94), §0.3 (118), §0.5 (157), Layer 0 Dependencies (241): 5 | Pass | none |
| Description: compact-type tensor "supplied only in part" | API of *Exactness of the compact-type completed tensor* | unit: right map strict surjection, left map "a continuous injection onto the closed kernel"; no homeomorphism claimed | Pass | none |
| Title "41"; "35 new units in 12 supplier roadmaps"; "24 README files" | the description's bullets and table; the change against the base | 32+2+2+5=41; 11+6+3+3+2+1+2+1+1+3+1+1=35 in 12 rows; 28 files changed: 24 READMEs and 4 `Suggested.lean` | Pass | none |
| Description, table row for this folder: three units at the end of §0.0, consumer's tokens kept | README headings; consumer at this head | the three units are lines 201, 221, 236, the last before `### 0.1` (line 254); consumer unchanged by this pull request, still carries both tokens (lines 94, 118, 157, 214, 222) | Pass | none |

The rows for the untouched statements stand as in the previous review, of `a9e64ea`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.0 *Exactness of the compact-type completed tensor* (untouched since `a9e64ea`) | AdicSpacesPartII §R0.18 (*banach-completed-tensor-field-exactness*) | yes, on main, "R0.18 supporting results"; this pull request does not change that folder | yes, as in the previous review | unchanged |

- Change since `a9e64ea`: none in the folder (0 lines); against the base, 56 insertions and 1 changed line in the README (three units at the end of §0.0, one sentence in the downstream consumers, one sentence appended to the AdicSpacesPartII entry of the supplier contracts); no heading, layer or Lean declaration removed, added or restated. The seeded sample falls outside any changed passage and was not re-read.
- Changes outside the folder, against the base: only the 23 other roadmap folders the pull request names as its own.
- Cross-roadmap facts resolved: the consumer's five uses and its two tokens; `strict-countable-derived-limits` still declared against this roadmap in CstConjectureForDaggerVarieties (its §§ at lines 379, 719, 733), with no unit here, as the description says; AdicSpacesPartII §R0.18 on main.
- Dependency check: `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else.
- Overlap check: read CompactOperators, PadicFunctionalAnalysis, RestrictedPowerSeries (main) and LocallyAnalyticRepresentationsOfLocalGroups (this head); nothing shared beyond what the previous reviews record (lattice barrelledness, its Banach–Steinhaus and compact-type tensor exactness: owner LocallyAnalyticDistributions). The open pull request that marks the core roadmaps also changes this folder and merges cleanly with this head. No id this README cites is dropped by an open pull request, and this pull request drops none.
- Source independence: changed passages only; no passage changed since `a9e64ea`, so none compared; the largest share of the locators is unchanged; no layer added, removed or reordered, contents not compared.
- Research link: the roadmap supplies the distribution and Fredholm analysis behind p-adic L-functions and eigenvarieties (Colmez; Coleman 1997; Buzzard), and its §0.0 the functional analysis of locally analytic representation theory (Schneider–Teitelbaum; Emerton 2017), which the new units serve; this rests on the README's summary, its downstream consumers and its references.

## Not verifiable

- The part of the description after the cut of the quoted text (it breaks off in the notes for review): outside this check.

## Source issues

- none

## For the human reviewers

- none
