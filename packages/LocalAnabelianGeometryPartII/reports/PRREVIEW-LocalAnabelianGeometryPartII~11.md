# Review of LocalAnabelianGeometryPartII (pull request #9705 at d85e53f)
**Verdict:** accepted

**Summary.** An incremental re-review of 11 changed lines since `a5d5675`. Accepted: no finding. The two changed passages (the Scope item on higher-dimensional local fields and the References entry for the 2003 and 2007 articles) now say what the two roadmaps this pull request adds state, and both small corrections of the previous review on them are repaired. One small correction and two format notes remain, all on text this pull request does not touch, none blocking. Nothing new is left for a human to decide beyond the bullets at the end.

## C01 — Untouched text: `Suggested.lean` (line 71) still copies a definition that the pinned Tau Ceti declares

`Suggested.lean` defines `localAbsoluteUpperRamificationGroup` in the roadmap's namespace, with the docstring "A copy of ClassFieldTheory's `localAbsoluteUpperRamificationGroup`", and the Conventions (README line 100) say that `Suggested.lean` "keeps a copy". At this head's pin the library declares `TauCeti.localAbsoluteUpperRamificationGroup` in `TauCeti/NumberTheory/LocalField/Herbrand/AbsoluteFiltration.lean`, so the two headline theorems are stated on a second copy of a library object. This pull request does not touch the file. In a separate change: import that module, state the two theorems with the library's declaration, and drop the copy and the two sentences about it.

## N01 — Untouched text: in Prop. 5.3 of 3.3 (README line 532) `n₁₂` and `n₂₁` are used and not defined; one clause (the residues of `n₁ − n₂` and `n₂ − n₁` in `[0, N₀)`) would do.

## N02 — Untouched text: the Conventions (README line 125) cite "[Abrashkin 2010, §1.4, p. 8]" for a sentence an earlier review read at the foot of p. 7; 1.3 already writes "pp. 7–8".

## Previous findings

The previous report (of `a5d5675`) had no finding. Its other remarks:

- C01 — repaired: "the analogue of Theorem A for two-dimensional local fields, `p ≥ 3`, and the higher field of norms in every dimension […]; the analogue in dimension `≥ 3` is in no roadmap"; the note names both new roadmaps.
- C02 — repaired: the entry now gives "*An analogue of the field-of-norms functor and of the Grothendieck conjecture*, J. Algebraic Geom. **16** (2007), 671–730", the title LocalAnabelianGeometryPartIII's References give.
- C03 — not repaired, untouched text: C01 above.
- N01, N02 — not repaired, untouched text: N01 and N02 above.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Scope item: analogue of Theorem A for `N = 2`, `p ≥ 3` → LocalAnabelianGeometryPartIII | `N = 2`, `p ≥ 3`; `N = 3`; `p = 2` | Part III 4.4, 4.5, 9.3 state `N = 2`; Conventions "`p ≥ 3` throughout"; its Scope: `N ≥ 3` and `p = 2` "not in this roadmap" | agrees |
| Scope item: higher field of norms "in every dimension" → Part III | general `N` | Part III Layers 5–7 (`B(N)`, `X(𝒦)`, Theorems 2–3) and its Scope "in every dimension `N`" | agrees |
| Scope item: "the analogue in dimension `≥ 3` is in no roadmap" | Part III Scope; HigherLocalFieldRamification Scope | Part III excludes Theorems 5–6 for `N ≥ 3`; HigherLocalFieldRamification owns the `J(N)` filtration only | agrees |
| Scope item: ramification filtrations → HigherLocalFieldRamification | its Layer 2 and Scope | Layer 2 defines `Γ_K^{(j)}`, `j ∈ J(N)`, and `φ_{E/K}`; its Scope owns them | agrees |
| References note: sequels built in both new roadmaps | [2007] §§1–3; §§4–9; [2003] | HigherLocalFieldRamification's References cite [2007] §§1–3; Part III's cite §§4–9 and [2003] | agrees |
| References entry: title of the 2007 article | this README against Part III's References | same title, journal, volume, pages 671–730 in both | agrees |
| Direction of supply | every changed line; Part III's citations of this roadmap | the changed lines stand in Scope and References, not on a `*Needs:*` line; the cited §§0.3, 1.1, 1.2, 1.3, 6.5, 7.1–7.3 are all headings here | no upward edge, no cycle |

The rows for untouched statements stand as in the previous review, of `a5d5675`.

- The changed passages cite no other roadmap on a `*Needs:*` line, so no supplier-citation table is owed; the two roadmaps named are consumers that this pull request adds.
- Cross-roadmap names resolved at this head: 2 (HigherLocalFieldRamification, LocalAnabelianGeometryPartIII); 8 section ids of this roadmap that Part III cites, all present.
- Library declaration opened at the pin: `localAbsoluteUpperRamificationGroup`, `TauCeti/NumberTheory/LocalField/Herbrand/AbsoluteFiltration.lean`.
- Dependency check: `depcheck: 161 roadmaps, 1039 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 539f589b7ccd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` at this head: three `sorry` warnings (lines 101, 128, 174), nothing else; no `set_option`; the file is unchanged since the merge base. `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Changes outside the folder against `main`: none besides the two roadmap folders this pull request adds; the fingerprint-change record of the earlier head is gone, and no unit of this folder changes fingerprint.
- Layers against the merge base: 12 layers, 0 removed, retitled or added; 0 Lean declarations removed, added or restated. Seeded sample: none of the fifteen sampled targets lies in a changed or affected passage. The description's sentence on this roadmap (its Scope item and References entry now point to the two new roadmaps) agrees with the head.
- Filed text: none found.

Overlap check: read FieldOfNorms, FilteredLocalGaloisGroups, LocalAnabelianGeometry, HigherLocalFieldRamification, LocalAnabelianGeometryPartIII; nothing shared: the ramification filtration of higher local fields is HigherLocalFieldRamification's, the two-dimensional analogue and the higher field of norms are LocalAnabelianGeometryPartIII's, and this roadmap owns neither. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only: 2 passages compared with 1 source (Abrashkin 2010, the only text at hand), none shared: the changed lines are a list of roadmap names and a bibliographic entry; largest share Abrashkin 2010, as in the earlier review (50 of 106 locators); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Theorem A of Abrashkin (2010) and Theorems A′ and B of Abrashkin (2000), the local analogue of the Grothendieck conjecture, extending Mochizuki (1997), with Deligne's (1984) truncated equivalence as input; Abrashkin (2003, 2007) continue it in higher dimension. Rests on the README and Abrashkin 2010's abstract.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Abrashkin, J. Théor. Nombres Bordeaux 22 (2010), read as arXiv 0907.3035 (journal copy read by the earlier review); Abrashkin, Internat. J. Math. 11 (2000), venue from the README only, text not readable.

## Not verifiable

- [Abrashkin 2003] and [Abrashkin 2007], named on the changed lines: not opened; the title and pages of the 2007 article and what the lines say of both were checked against the READMEs of the two new roadmaps, which have reviews of their own.
- [Abrashkin 2000] and [Deligne 1984]: not readable legally, as in the earlier reviews; no changed passage rests on them.

Automatic checks set aside as false positives: the scan for TeX syntax flagged the displayed formula for `F_γ` in 2.1, which stands in a fenced block indented under a list item, and two code spans that wrap across a line break (the Check on the sign of `π` in Layer 4 and the Check on `𝒪_F/p` in Layer 10); all are untouched text and already inside code.

## Source issues

- none

## For the human reviewers

- **Not tested.** [Abrashkin 2000] (Layers 7–9 and 11) and [Deligne 1984] (Layer 10) remain unread, as the earlier reviews recorded; this change does not touch those layers.
- **Scope.** The analogue of Theorem A for local fields of dimension `≥ 3` is owned by no roadmap, as README line 1313 now says (LocalAnabelianGeometryPartIII, Scope: "not in this roadmap"); whether that is wanted is for the maintainers.
