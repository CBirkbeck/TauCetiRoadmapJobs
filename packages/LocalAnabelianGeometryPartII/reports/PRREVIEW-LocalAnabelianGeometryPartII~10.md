# Review of LocalAnabelianGeometryPartII (pull request #9705 at a5d5675)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `539f589`. Accepted: no finding. The change rewrites one item of the list of what the roadmap does not own and one annotation in the References, so that both name the two roadmaps this pull request adds; it adds no section, target, source or Lean declaration, and what the roadmap must prove is unchanged. There are three small corrections (one on the changed lines: they hand the higher-dimensional analogue of Theorem A to a roadmap that states it in dimension two only; two on untouched text) and two format notes on untouched text, none blocking. Nothing new is left for a human to decide beyond what the bullets at the end record.

## C01 — The new Scope item and References note give LocalAnabelianGeometryPartIII more than it states

A reader of the Scope item (README lines 1310–1312, "the analogue of Theorem A and the higher field of norms […], LocalAnabelianGeometryPartIII") and of the References note (line 1458, "the higher-dimensional sequels, built in LocalAnabelianGeometryPartIII") concludes that the analogue of Theorem A for higher-dimensional local fields has an owner in every dimension. LocalAnabelianGeometryPartIII at this head states it for two-dimensional fields and `p ≥ 3` only (its 4.4, 4.5 and 9.3), and its own Scope says "Theorems 5 and 6 of [Abrashkin 2007] for `N ≥ 3`: not in this roadmap" and "The case `p = 2`: not in this roadmap"; only the field-of-norms functor (its Layers 5–7) is in every dimension. Likewise §§1–3 of [Abrashkin 2007] are built in HigherLocalFieldRamification, not in Part III.

Text that would be right, for the item: "their ramification filtrations, HigherLocalFieldRamification; the analogue of Theorem A for two-dimensional local fields, `p ≥ 3`, and the higher field of norms in every dimension [Abrashkin 2003; Abrashkin 2007], LocalAnabelianGeometryPartIII; the analogue in dimension `≥ 3` is in no roadmap". For the note: "built in HigherLocalFieldRamification and LocalAnabelianGeometryPartIII".

## C02 — Untouched text: the References entry (README lines 1456–1458) gives the 2007 article under the title of the 2003 one

The entry prints one title, that of the Trudy 2003 article, and then "and J. Algebraic Geom. **16** (2007), 671–730", so the 2007 article has no title of its own there. LocalAnabelianGeometryPartIII's References, in this same pull request, give it as *An analogue of the field-of-norms functor and of the Grothendieck conjecture*. The two READMEs would agree if this entry were split in two, each with its title. This is for a separate change; the 2007 article itself was not opened in this review.

## C03 — Untouched text: `Suggested.lean` still copies a definition that the pinned Tau Ceti declares

`Suggested.lean` line 71 defines `localAbsoluteUpperRamificationGroup` in the roadmap's namespace, with the docstring "A copy of ClassFieldTheory's `localAbsoluteUpperRamificationGroup`", and the Conventions (README line 100) say that `Suggested.lean` "keeps a copy". At this head's pin (Tau Ceti `f98bd9c`) the library declares `TauCeti.localAbsoluteUpperRamificationGroup` in `TauCeti/NumberTheory/LocalField/Herbrand/AbsoluteFiltration.lean`, so the two headline theorems are stated on a second copy of a library object. This is the earlier review's C01, which it deferred to the merge of main; this pull request does not touch the file. In a separate change: import that module, state the two theorems with the library's declaration, and drop the copy and the two sentences about it.

## N01 — Untouched text: in Prop. 5.3 of 3.3 (README line 532) `n₁₂` and `n₂₁` are used and not defined; one clause (the residues of `n₁ − n₂` and `n₂ − n₁` in `[0, N₀)`) would do.

## N02 — Untouched text: the Conventions (README line 125) cite "[Abrashkin 2010, §1.4, p. 8]" for a sentence the earlier review read at the foot of p. 7; 1.3 already writes "pp. 7–8".

## Earlier findings (review of the roadmap's first pull request at 00352bb)

That review accepted with no finding. Its remarks, all in text this change does not touch:

- C01 (the copy of the absolute upper filtration; "A copy of ClassFieldTheory's `localAbsoluteUpperRamificationGroup`" is still the docstring): not repaired; C03 above.
- C02 (a clause of that pull request's description): does not apply to this pull request.
- N01 ("`n = min(n₁₂, n₂₁)`" still undefined at line 532): not repaired; N01 above.
- N02 ("[Abrashkin 2010, §1.4, p. 8]" still at line 125): not repaired; N02 above.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Scope item: ramification filtrations of higher local fields → HigherLocalFieldRamification | its §2.3 and its Scope at this head | §2.3 defines `I_{E/K, j}`, `j ∈ J(N)`, Herbrand `φ_{E/K}`; its Scope owns "the ramification filtration indexed by `J(N)`" | sound |
| Scope item: analogue of Theorem A → LocalAnabelianGeometryPartIII | `N = 2`, `p ≥ 3`; `N = 3`; `p = 2` | 4.4, 4.5 (char `p`), 9.3 (char `0`) for `N = 2`, `p ≥ 3`; `N ≥ 3` and `p = 2` excluded by its Scope | C01 |
| Scope item: higher field of norms → LocalAnabelianGeometryPartIII | `N` general; `N = 1` | Layers 5–7: `B(N)`, `X(𝒦)`, Theorems 2–3 in every `N`; `N = 1` cited there from FieldOfNorms | sound |
| References note: "sequels, built in LocalAnabelianGeometryPartIII" | [2003]; [2007] §§1–3; §§4–9 | [2003] → Part III Layers 0–4; [2007] §§1–3 → HigherLocalFieldRamification Layers 0–2; §§4–9 → Part III Layers 5–9 | C01 |
| Direction of supply after the change | every `*Needs:*` line of Part II; Part III's citations of Part II | Part II names the two new roadmaps only in Scope and References; Part III cites Part II §§0.3, 1.1, 1.3, 6.5, 7.1–7.3, all headings present | sound, no cycle |
| Other owner of the handed-over objects | search of main and the open heads for higher-dimensional local fields, Abrashkin 2003/2007 | only the three roadmaps of this pull request; FieldOfNorms line 680 names the sequels as applications, owns none | sound |
| Theorem A (5.4, 6.4), which the item's "analogue" refers to | README and Lean at merge base and head | no line of 5.4, 6.4 or `Suggested.lean` in the diff; file elaborates, three `sorry` warnings | unchanged |
| Kind of the fingerprint change (the unit holding the Scope and References) | text on `main` against head | `main`: item excludes higher-dimensional fields, citing [2003; 2007]; head: same exclusion, owners named; no hypothesis or conclusion moves | editorial is right |
| Layers against the merge base | 12 layers, headings, Lean declarations | 0 removed, 0 retitled, 0 added; 0 declarations removed, added or restated | record kept |

- The changed sections cite no other roadmap on a `*Needs:*` line, so no supplier-citation table is owed; the two roadmaps named are consumers, added by this pull request.
- Cross-roadmap names resolved at this head: 2 (HigherLocalFieldRamification, LocalAnabelianGeometryPartIII), both present with the sections the item describes; 7 section ids of this roadmap that Part III cites, all present.
- Library declaration opened at the pin (Tau Ceti `f98bd9c`): `localAbsoluteUpperRamificationGroup`, `TauCeti/NumberTheory/LocalField/Herbrand/AbsoluteFiltration.lean`.
- Dependency check: `depcheck: 179 roadmaps, 1070 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 539f589b7ccd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` at this head: three `sorry` warnings (lines 101, 128, 174), nothing else. No `set_option`; `metadata.toml` has `topic = "math.NT"`, `core = true`.
- Changes outside the folder: only the two roadmap folders this pull request adds and its fingerprint-change record; nothing else.
- Seeded sample: none of the fifteen sampled targets lies in a changed or affected passage; none was re-read. The description's sentence on this roadmap (that its Scope item and References entry now point to the new roadmaps) agrees with the head.
- Filed text: none found.

Overlap check: read FieldOfNorms, FilteredLocalGaloisGroups, LocalAnabelianGeometry (their scope for higher-dimensional fields), HigherLocalFieldRamification, LocalAnabelianGeometryPartIII; nothing shared: the ramification filtration of higher local fields is HigherLocalFieldRamification's, the two-dimensional analogue and the higher field of norms are LocalAnabelianGeometryPartIII's, and this roadmap owns neither. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only: 2 passages compared with 1 source (Abrashkin 2010, the only text at hand), none shared: the changed lines are a list of roadmap names and a bibliographic note; largest share Abrashkin 2010, as in the earlier review (50 of 106 locators); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Theorem A of Abrashkin (2010) and Theorems A′ and B of Abrashkin (2000), the local analogue of the Grothendieck conjecture, extending Mochizuki (1997), with Deligne's (1984) truncated equivalence as input; Abrashkin (2003, 2007) continue it in higher dimension. Rests on the README and Abrashkin 2010's abstract.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Abrashkin, J. Théor. Nombres Bordeaux 22 (2010), read as arXiv 0907.3035 (journal copy read by the earlier review); Abrashkin, Internat. J. Math. 11 (2000), venue from the README only, text not readable.

## Not verifiable

- [Abrashkin 2003] and [Abrashkin 2007], named on the changed lines: not opened; what the changed lines say of them was checked against the READMEs of the two new roadmaps only, which have reviews of their own.
- [Abrashkin 2000] and [Deligne 1984]: not readable legally, as in the earlier review; no changed passage rests on them.

Automatic checks set aside as false positives: the scan for TeX syntax flagged the displayed formula for `F_γ` in 2.1, which stands in a fenced block indented under a list item, and two code spans that wrap across a line break (the Check on the sign of `π` in Layer 4 and the Check on `𝒪_F/p` in Layer 10); all are untouched text and already inside code.

## Source issues

- none

## For the human reviewers

- **Not tested.** [Abrashkin 2000] (Layers 7–9 and 11) and [Deligne 1984] (Layer 10) remain unread, as the earlier review recorded; this change does not touch those layers.
- **Scope.** The analogue of Theorem A for local fields of dimension `≥ 3` is owned by no roadmap after this change (LocalAnabelianGeometryPartIII, Scope: "not in this roadmap"); whether that is wanted is for the maintainers.
