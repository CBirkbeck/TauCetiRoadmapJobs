# Review of WeilRepresentationsOnBanachSpacesOfData (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/WeilRepresentationsOnBanachSpacesOfData/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `ec29acc`, so this round reads the pull request's title and description against this head. Accepted with no finding: every sentence of the description about this roadmap agrees with the head, except one example line that drops the rank condition on the proper inclusion (one small correction). One format note is carried over; neither blocks. One fact about the family's main source is left to the human reviewers.

## C01 — The description's example line on this roadmap says the Schwartz–Bruhat space is a proper subspace of the space of data without the rank condition

Under "Examples of what the comparison sections state" the description reads: "The Schwartz–Bruhat space sits densely in the space of data, which sits densely in `L²`, the first inclusion being proper". In rank zero the three spaces are all `ℂ` and the inclusion is an equality; 10.2 (e) (README line 2776) states properness under "Let `n` be nonempty", and the description's own bullet on this roadmap higher up says "proper when the rank is at least one". Adding "when the rank is at least one" after "proper" in the example line makes the two agree.

## N01 — In 10.8 (b), line 3044, `m(a)` and `n(0, z)` are 5.1's `m(a, g₀)` and `n(c, b)` with empty core and `c = 0`; saying so once would help a reader coming from 5.1. (Carried from the previous two reviews; the line is unchanged.)

## Previous findings

The previous review, of `ec29acc`, had no finding (no R-numbered point) and no small correction. Its format note:

- N01 — not repaired: 10.8 (b), line 3044, still writes `ω_V(m(a))` and `ω_V(n(0, z))` without relating them to 5.1's `m(a, g₀)`, `n(c, b)`. Written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| 10.2 (e), cited by the description's bullet and example line on this roadmap | rank 0 (`n` empty); rank ≥ 1 with `z_k` at one finite place leaving every compact set | rank 0: `S(𝒳(𝔸)) = 𝒮(V) = L² = ℂ`, inclusion not proper. Rank ≥ 1: `‖Σ 2^{−k}ϱ(z_k)vac‖ ≤ Σ 2^{−k}‖vac‖ = ‖vac‖`, converges in `𝒮(V)`; support not compact in `𝒳(𝔸_f)`, so not Schwartz–Bruhat | README holds as stated ("Let `n` be nonempty"); the description's example line lacks the condition (C01) |
| 10.2 (b), chain `S(𝒳(𝔸)) ⊂ 𝒮(V) ⊂ L²(𝒳(𝔸))` (description: "dense … and is dense in the Hilbert space") | continuity of the second inclusion | `⟨f, f⟩ ≤ ‖f‖²` from `|f°| ≤ ‖f‖` (1.2 (a)); image of `S` contains the translates `ϱ(y)vac`, dense by 1.2 (b) | holds; description agrees |
| Description's counts read against the head | all 22 folders of the family | comparison-layer sections: 122 computed / 122 stated; paragraphs beginning "In standard terms." at line start: 243 computed / 243 stated; this folder: 9 sections (10.1–10.9), 17 paragraphs | agree |

The rows of the earlier reviews for the statements of the folder stand as in the previous review, of `ec29acc`: the folder is unchanged since.

- Changed passages in the folder: none (0 lines since `ec29acc`; `Suggested.lean` and README byte-identical).
- The pull request's text against this head, sentence by sentence for this roadmap: the title (22 roadmaps, this one among them); the summary bullet (10.1–10.9 matched against the ten added headings and the statements of 10.2 (a), (b), (e), 10.3, 10.4, 10.5, 10.6 (b), 10.7, 10.8, 10.9); the sentence on its three new suppliers and the sections cited (each id found in the README, as in the previous review; README unchanged); the sentence on the corrected 6.15 (c); "no Lean declaration is added, removed or restated" and "no `metadata.toml` is touched" (the folder's change against the base is the README only, 687 insertions and 23 deletions, 0 headings removed, 9 layers kept, Layer 10 added). One sentence at odds with the head: C01.
- The renaming this head brings to four sibling roadmaps ("even cocycles", "reduced theta function", "`ℤ`-adically profinite") was checked against this README: it uses none of the three old names, and its two citations of DivisibilityOfThetaDerivatives §4.4 (b) (lines 906, 3120) still resolve at this head (heading "4.4 Jet series along lines" present; no heading of that roadmap changed). No changed line of the siblings mentions this roadmap.
- Files changed since `ec29acc` outside the folder: seven, all in the pull request's own folders of the family or its index; nothing outside the family.
- Library declarations opened: none; `Suggested.lean` declares no theorem (its docstring names the headlines as not statable at the pins), so no one-tactic probe applies.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no output.

Overlap check: read ThetaKernelsForUnitaryDualPairs, MetaplecticAutomorphicForms and DeterminantsOfThetaLiftChains on `main`, and ThetaLiftChainsAndTheSeesawIdentity, SiegelWeilAndRallisFormulasOnUnitaryGroups and HolomorphicDiscreteSeriesOfUnitaryGroups at this head, as in the previous reviews; the folder is unchanged, so nothing new is shared. Owners unchanged: the global Weil representation of a unitary pair, its Siegel-parabolic formulas, the unramified correspondence and the Fock model belong to ThetaKernelsForUnitaryDualPairs; the Schrödinger model, theta kernel and global theta lift to MetaplecticAutomorphicForms; this roadmap cites both and states only comparisons. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. The folder has no changed passage since `ec29acc`, so 0 passages were compared this round and no layer was added, removed or reordered; the largest share of the README's locators is [ShortProof] (62 file lines, all in Layers 1–9), not opened this round.

Research link: Layer 10 identifies the route's space of data, Weil representation, theta kernels and lifts with the Schrödinger model, the global Weil representation of unitary pairs (Kudla 1994; Harris–Kudla–Sweet 1996) and global theta lifts (Weil 1964), and 9.3 with the split unramified correspondence (Rallis 1982; Mínguez 2008); rests on the README's overview and Origin lines.

## Not verifiable

- [ShortProof] and the external works on the Origin lines: not opened; nothing in the folder changed.
- The seeded targets (1.3, 3.1, 3.2, 3.9, 4.3, 5.1, 5.7, 6.3, 6.4, 6.11, 6.15, 9.2, 10.2, 10.4, 10.5): in text unchanged since the accepted head, outside an incremental re-review; 10.2 was read where the description cites it, and the Origin and Route lines of 10.4 and 10.5 were read against the description's bullet.
- The description's figures on the umbrella goal (areas, roadmaps and items entering or leaving it) concern the family as a whole and another pull request; not recomputed here.

## Source issues

- none

## For the human reviewers

- The family's route source is [ShortProof] (README, References), a Lean repository rather than a refereed publication; the family's scope was decided when it merged. Layer 10, added here, ties the route's objects to the published theory.
