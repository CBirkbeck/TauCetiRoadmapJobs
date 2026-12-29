# Review of LocalAnabelianGeometryPartII (pull request #9705 at afb6f2c)
**Verdict:** accepted

**Summary.** Accepted: this incremental AI review finds no blocking point. The folder is unchanged since the previous review of this head, and the pull request's title and description, read against the head, describe this folder's change correctly: its Scope item and its References entry now name the two new roadmaps, and nothing else in the folder changes. One small correction and one format note remain, both on text this pull request does not touch and both for a separate change. The earlier source-access limits and the question of dimension `≥ 3` are left to the human reviewers.

## C01 — Untouched text: `Suggested.lean`, line 71, duplicates the pinned absolute upper filtration

The headline theorems are stated against a second copy of a library object, so a proof of them would not apply to the library's filtration without a comparison nobody asks for. `TauCetiRoadmap/LocalAnabelianGeometryPartII/Suggested.lean`, line 71, defines `localAbsoluteUpperRamificationGroup`, and the README's Conventions say the file “keeps a copy”. The pin already defines `TauCeti.localAbsoluteUpperRamificationGroup` in `TauCeti/NumberTheory/LocalField/Herbrand/AbsoluteFiltration.lean`; unfolding its finite-level adapter in `TauCeti/NumberTheory/LocalField/Herbrand/FiniteGalois.lean` gives the same intersection over finite Galois subextensions. In a separate change, import the library module, use its declaration in the headline theorems, and drop the copy and the sentence about keeping it.

## N01 — Untouched text: README §3.3, line 532, uses two undefined residue indices

`n = min(n₁₂, n₂₁)` is written without saying what `n₁₂` and `n₂₁` are. Define them as the representatives of `n₁ − n₂` and `n₂ − n₁` in `[0, N₀)`, as in [Abrashkin 2010, §5.2, before Prop. 5.2].

## Previous findings

The previous review, of this same head, had no findings. Its two minor remarks:

- C01 — not repaired: `Suggested.lean` still defines the copy at line 71; untouched text, carried as C01 above for a separate change.
- N01 — not repaired: §3.3 still writes `n = min(n₁₂, n₂₁)` with neither index defined; untouched text, carried as N01 above.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.5 (cited by the description as what Part III takes from here): a filtered `G` is conjugation by `ẽ` | `E = E′ = 𝔽_p((t))`, `p = 2, 3`; `G = id`, `ẽ = id` | Left `G(τ) = τ`; right `ẽ ∘ τ ∘ ẽ⁻¹ = τ`; `ẽ(E) = E`; `G(G_E(v)) = G_E(v)` | Holds, both primes | none |
| Scope item (the pull request's own text): dimension two with `p ≥ 3` in Part III, dimension `≥ 3` in no roadmap | Part III Conventions and Scope at this head | Part III: “`p ≥ 3` throughout”; Scope: Theorems 5 and 6 for `N ≥ 3` “not in this roadmap”; `p = 2` “not in this roadmap” | Agrees | none |
| C01: the two absolute upper filtrations | identity automorphism, any finite Galois `M`, any `v` | Both membership conditions read `∀ M, τ∣M ∈ G_M(v)`; `1` lies in both | Same subgroup | separate change |
| N01: residue indices | `N₀ = 5`: `(n₁, n₂) = (0, −1)` and `(0, 0)` | Residues `(1, 4)`, minimum `1`; residues `(0, 0)`, minimum `0` | Proposed definition gives the intended values | separate change |

The rows for untouched statements stand as in the previous review, of `afb6f2c`.

- Incremental diff: 0 lines since `afb6f2c`. Against the merge base `539f589`: 8 insertions, 4 deletions, all in the Scope item on higher-dimensional local fields and one References entry; 12 layers and all 6 Lean declarations kept; no heading removed or added. No file changes outside the pull request's three roadmap folders; `core = true` is present.
- Pull request text: 4 statements about this folder checked against the head. (1) “Scope item … and its References entry … now point to the two new roadmaps”: the two hunks of the diff, and nothing else. (2) Part III takes `§§0.3, 1.1, 1.3, 6.5, 7.1–7.3`: all eight headings exist here with the subjects the description gives (class-two Lie algebras; freeness; Witt–Artin–Schreier coordinates; the absolute form for every `p`; special bases, class-two identification, ramification ideals modulo `C₃`), and they are exactly the ids of Part III's supplier list for this roadmap. (3) “modelled on LocalAnabelianGeometryPartII 5.1/6.5”: §5.1 (first invariants) and §6.5 exist. (4) The title names the two added roadmaps; the revision of this roadmap is stated in the description. No sentence is contradicted, and no removed section, declaration or supplier goes unstated, because none is removed.
- Cross-roadmap citations resolved: 8 ids of this roadmap cited from LocalAnabelianGeometryPartIII (plus §1.2 in a comparison sentence there), all present; the two roadmap names the changed passages cite are folders of this pull request. No changed section has a `*Needs:*` line citing another roadmap, so no citation table is owed.
- Dependency check: `depcheck: 168 roadmaps, 1151 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 539f589b7ccd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: exit 0, three `sorry` warnings (lines 101, 128, 174), nothing else. No fingerprint of the folder changes.
- Overlap facts: one other open pull request changes this roadmap's neighbourhood and the two heads merge cleanly; no cited id is dropped, none is defined only by an open revision, none of this roadmap's ids is dropped.
- Filed text: none found.

Overlap check: read FieldOfNorms, FilteredLocalGaloisGroups, LocalAnabelianGeometry and RamificationOfCompleteDiscretelyValuedFields (ownership as recorded by the previous review, unchanged with a 0-line diff), and the two companion roadmaps of this pull request; higher ramification is owned by HigherLocalFieldRamification and the two-dimensional analogue by LocalAnabelianGeometryPartIII, to which this roadmap now defers; nothing shared.

Source independence: changed passages only: 0 new passages and 0 new source comparisons since `afb6f2c`; the earlier comparison stands. Largest share remains Abrashkin 2010, 50 of 106 locators as recorded previously. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Theorem A of Abrashkin (2010) and Theorems A′ and B of Abrashkin (2000), the local analogue of the Grothendieck conjecture, extending Mochizuki (1997), with Deligne's (1984) truncated equivalence as input; Abrashkin (2003, 2007) continue it in higher dimension. Rests on the README and Abrashkin 2010's abstract.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Abrashkin, J. Théor. Nombres Bordeaux 22 (2010), read as arXiv 0907.3035 (journal copy read by the earlier review); Abrashkin, Internat. J. Math. 11 (2000), venue from the README only, text not readable.

## Not verifiable

- Abrashkin 2000 and Deligne 1984: the earlier legal-access limits remain; no changed passage rests on them.
- Abrashkin 2003 and 2007: not opened in this review; the Scope and References pointers were checked against the two companion READMEs, which have reviews of their own.
- The printed page of the Conventions locator “§1.4, p. 8” of [Abrashkin 2010]: only the arXiv version, with other pagination, was readable.

Automatic checks set aside as false positives: the scan for TeX-only syntax flags the fenced formula for `F_γ` in §2.1 and the multi-line code spans of the Layer 4 sign Check and the Layer 10 quotient Check; every flagged expression is inside code.

## Source issues

- none

## For the human reviewers

- **Not tested.** [Abrashkin 2000] (Layers 7–9 and 11) and [Deligne 1984] (Layer 10) remain unread, as the earlier reviews recorded; this change does not touch those layers.
- **Scope.** The analogue of Theorem A for local fields of dimension `≥ 3` is owned by no roadmap, as the README's Scope item now says (LocalAnabelianGeometryPartIII, Scope: “not in this roadmap”); whether that is wanted is for the maintainers.
