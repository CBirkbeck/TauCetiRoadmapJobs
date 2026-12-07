# Review of AutomorphicGaloisRepresentationsPartII (pull request #3925 at dcf512e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines changed since `4fe18be`, and of the pull request's title and description against this head. The two repaired dependency lines are right: §AG2.6.2 now needs §AG2.2.1, whose recipe produces the Hodge multiset it asserts, and no cycle arises; §AG2.1b.1 now cites SmoothRepresentationsOfLocalGroups §SR.0d.1, which is a heading on main and defines the smooth Ext. The description now states the order with #4172 and the six narrowed layer references, and no sentence of it is contradicted by the head. There is no finding; one small correction and two format notes, all on untouched text, are carried over, and three facts are left for the humans.

## C01 — Untouched text: in the sources of §AG2.6.23 (line 2869), "Lemma 5.4.12 and the following paragraph, p.97" should be pp.97–98

In the AHTW v1 PDF, Lemma 5.4.12 begins on p.97; its proof runs onto p.98, and the paragraph after it, which assembles the corollary, is on p.98. The line is untouched by this pull request and may be repaired separately.

## N01 — Untouched text: after "Throughout this target," the next word is lowercased even when it is a name

Lines 963 ("mantovan’s"), 1064 ("shin"), 1375 and 1900 ("cH"), 1469 and 1479 ("hLTT") and 1973 ("aG2.1a") should read Mantovan’s, Shin, CH, HLTT and AG2.1a.

## N02 — Untouched text: "LanglandsParameterStacks LP1.7–LP1.8 and LP4.1–LP4.3" (lines 2393, 2463, 4029) uses a prefix that roadmap's headings do not carry

On main they are §§1.7–1.8 and 4.1–4.3. Writing `LanglandsParameterStacks §§1.7–1.8 and 4.1–4.3` would let the citation resolve.

## Previous findings

- none: the previous report (of `4fe18be`) had no finding. Its small corrections and format notes are accounted for here:
- C01 (order with #4172) — repaired: the description's section "Order with #4172" says this pull request merges after #4172, is rebased on it, and has its ids recomputed at that layout.
- C02 (§AG2.6.2 omits §AG2.2.1) — repaired: line 1975 ends "…§AG2.1a.4 (projector degree identity); §AG2.2.1 (Shin-regular geometric existence)."
- C03 (§AG2.1b.1 supplier label) — repaired: line 965 cites "SmoothRepresentationsOfLocalGroups §SR.0d.1 (derived category of smooth representations and its Ext)".
- C04 (description counts two narrowings, six made) — repaired: the description now reads "Six layer references whose text says which sections are meant now name those sections", and names §AG2.6.5.
- C05, N01, N02 — not repaired, untouched text: carried above as C01, N01, N02.

<details><summary>What was checked</summary>

- The diff since `4fe18be` is two `*Needs:*` lines of the README; nothing else in the folder and nothing outside it changed.
- The title and every checkable sentence of the description were read against this head, the README on main and the head of #4172 (counts and values under "Verified sound").
- The seeded sample (§AG2.6.23 and §AG2.6.24) does not fall in a changed passage; its locators stand as checked in the review of `4fe18be`.
- Automatic checks on this head all pass. The dependency check reports no upward or cyclic supplier. `Suggested.lean` is unchanged and elaborates with `sorry` as its only warning.
- Not verifiable: the description's sentence on `umbrellas/` statistics and its reference to #3533 (see below).

</details>

## Verified sound

| Statement (head line) | Instance tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §AG2.6.2 Hodge multiset, now needing §AG2.2.1 (1969, 1975; 1056–1060) | `m=3`, `a_π=(2,1,0)` | §AG2.2.1: `a_σ=(0,−1,−2)`, degrees `k−1−a_{σ,k}={0,2,4}`; §AG2.6.2: `{a_i+n−i}={4,2,0}` | equal; the edge supplies the datum |
| §AG2.6.2 → §AG2.2.1 creates no cycle | section graph of 144 headings, 143 `*Needs:*` paragraphs | §AG2.2.1 needs {0.10, 0.11, 1b.6}; its closure has 24 sections, in Layers P, 0, 1a, 1b only; §AG2.6.2 not among them; sections on a cycle: none | no cycle |
| §AG2.6.2's consumers (description: "which needs it") | who lists §AG2.6.2 | §§AG2.6.3, AG2.6.4, AG2.6.7 | §AG2.6.4 (Hodge comparison by descent) does need it |
| §AG2.1b.1 `Ext^i_{J_b(ℚ_p)}` against SmoothRepresentationsOfLocalGroups §SR.0d.1 (965) | README on main; pinned Mathlib | heading `### SR.0d.1` present; its item *derived-smooth-category* takes `CategoryTheory.Abelian.Ext` on `SmoothRep A G`, G locally profinite, A commutative; its Check: `Ext⁰` of trivial with itself is `A`; `Ext` declared in `Mathlib/Algebra/Homology/DerivedCategory/Ext/Basic.lean` | the citation resolves and names the object used |
| Description: ids per layer | headings counted | P 6, 0 13, 1a 8, 1b 6, 2 5, 3 14, 4 14, 5 19, 6 42, 7 17; sum 144; 0 dotted ids unresolved | agrees |
| Description: four bare layer needs | `*Needs:*` paragraphs | 6.25→AG2.4, 6.40→AG2.2, 6.42→AG2.2, 7.15→AG2.5 | agrees |
| Description: "untouched in all 20 places"; "46 roadmaps that cite this one" | counts at head and on main | 20 occurrences of the §§6.24–6.29 block at head and at the base; 46 other READMEs on main name this roadmap, none with a dotted id | agrees |
| Description: moves in #4172 | layer of each heading, base against #4172's head | P.6→6, 2.4→3, 3.14→6, 6.2→1a, 6.4→3; one section added in AG2.0; there §AG2.6.2's section precedes §AG2.2.1's; READMEs at #4186, #4189, #4349, #4355, #4396 identical to #4172's | agrees |

The rows of the previous review for untouched statements (§AG2.6.23, §AG2.6.24, the two headlines of `Suggested.lean`, the 375 rewritten references) stand as in the previous review, of `4fe18be`.

- Source locators checked against the text: 0 new (no locator changed; the sample is outside the changed passages).
- Library declarations opened: 1 (`CategoryTheory.Abelian.Ext`, `Mathlib/Algebra/Homology/DerivedCategory/Ext/Basic.lean`, at the pin).
- Cross-roadmap citations resolved: 2 in changed lines (SmoothRepresentationsOfLocalGroups §SR.0d.1, on main and earlier in the merge order; EndoscopicTransferAndUnitaryTraceComparison §§7.6–7.10, unchanged in the line).
- Record: no heading, layer or item changed since `4fe18be`; against main all 10 layers and 144 items remain.
- Automatic checks: all pass. The dependency check with `--movable` prints `depcheck: 51 roadmaps, 286 edges, 0 problem(s)`: no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicGaloisRepresentationsPartII/Suggested.lean` gives `sorry` warnings at lines 42 and 89 and nothing else; the file is unchanged, its 3 elaborated types lose no binder.
- Overlap check: read PotentialAutomorphyInfrastructure, ModularityAndLanglandsExtensions, IgusaVarietiesAndTorsionConcentration, PotentialAutomorphyInfrastructurePartII (main) and this roadmap's README at the head of #4172 (identical at #4186, #4189, #4349, #4355, #4396); nothing shared. The change adds no object; the conflicting heads change this roadmap itself, and the description now states the order (after #4172).

Source independence: changed passages only. 2 passages compared (the two rewritten `*Needs:*` lines, which are lists of section ids and glosses) with 0 sources, none shared; largest share ACC+, 28 of 151 source parentheticals; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap constructs the Galois representations of regular algebraic cuspidal `GL_n` representations over CM and totally real fields and their local–global compatibility: Harris–Lan–Taylor–Thorne, Chenevier–Harris, Shin, Caraiani, Varma, ACC+ (2023), AHTW (2026). PotentialAutomorphyInfrastructure and ModularityAndLanglandsExtensions consume it. Rests on the README's summary and bibliography and on AHTW §5.2.

## Not verifiable

- The description's sentence that `gen_umbrella.py --stats` prints the same before and after: the script was not run in this review.
- The description's sentence that reviewers of #3533 asked for finer sections: that pull request was not read.
- ACC+ printed pages 935–938 (journal pagination), as in the previous review: only the arXiv version was read.

## Source issues

- none

## For the human reviewers

- **Scope.** The comparisons at the coefficient prime in Layer AG2.6 rest on AHTW, arXiv:2607.11763v1 (July 2026), which the README calls an unrefereed preprint (`README.md` line 35 and its bibliography); 16 source parentheticals cite it.
- **Scope.** AutomorphicGaloisRepresentations, the GL₂/Hilbert roadmap this one is Part II of, is on main and cites this roadmap's Layer AG2.P as a supplier (its README lines 222, 1030, 1128); this roadmap never names it.
- **Merge order.** The description says this pull request merges after #4172 and is rebased on it, with all ids recomputed; its generated dependency block says "none". The README accepted here is the one before that rebase.
