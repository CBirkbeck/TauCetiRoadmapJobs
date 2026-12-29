# Review of SolidAnalyticRings (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `8a065db`: the folder is identical to the head the previous review read, and against `main` it still differs only by the four citations re-pointed to EnhancedDerivedSheaves E5:spectra-comparison.1 and .2. This round read the pull request's title and description against this head: their counts and what they say of this folder hold, and no sentence is contradicted. There is no finding. One small correction (two supplier gaps inherited from `main`, in untouched text) and two format notes are carried, none blocking. Nothing new is left for a human to decide.

## C01 — Untouched text: two supplier gaps inherited from `main` are still declared

gap:light-countable-ab6 (§4.2 Needs, line 409; Layer 4 Dependencies, line 425; contract, line 841) and gap:light-measure-site-comparison (§7.4, lines 747–751; Layer 7 Dependencies, line 775; Scope, line 791; contract, line 839) were on `main` before this pull request, which neither adds nor alters them. A reader of §4.2 or §7.4 is still told that a statement is owed by another roadmap and cannot find it there.

For a separate pull request: state each in VStackSheavesAndLisseCategories as a new section at the end of Layer VS2 and cite that section here, or state it in this roadmap if it is special to it. For the countable-AB6 law, RC Theorem 2.3.3(1), printed p.12, which §2.1 and the References already cite, gives a locator the new section can use.

## N01 — The changed paragraph of §6.4 (line 593) carries extraction line numbers

"W line 452" and "Bosco line 3459" name places in a text extraction a reader does not hold. The locators beside them suffice: W paragraph 2.2, p.11, and Bosco Proposition A.3, pp.92–93.

## N02 — Untouched text: extraction and library line numbers elsewhere in the README

The same form recurs in untouched text, for example "Q line 3688" (§4.1, line 389), "HTT line 18705" (line 833), the References list (lines 847–855), and a line range after a library file, "Mathlib/Condensed/Light/AB.lean:31–37" (line 806). Each has a theorem, page or declaration name beside it. For a separate pull request.

## Previous findings

The previous review, of `8a065db`, had no finding (no R01). Its other remarks:

- C01 (previous), the two inherited gaps: not repaired; untouched text. Written again as C01.
- N01 (previous), extraction line numbers at line 593: not repaired. Written again as N01.
- N02 (previous), line numbers in untouched text: not repaired. Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Line 831: E5:spectra-comparison.1 supplies Mod_HR(Sp) ≃ D(R) (the citation the pull request re-points) | R = ℤ; M = N = ℤ/p, p = 2, 3 | H𝔽_p ∧_Hℤ H𝔽_p: π₀ = 𝔽_p ⊗ 𝔽_p = 𝔽_p, π₁ = Tor₁^ℤ = 𝔽_p, π_i = 0 for i ≥ 2; supplier Check gives the same | .1 states the equivalence and *moduleSpectra_equiv_derived* (supplier heading, line 1931) | none |
| Line 593: the Moore-tower comparison uses E5:spectra-comparison.2 | E = H𝔽_p, r ≥ 1 | p^r = 0 on E, so E/p^r = E ⊕ ΣE; transition (p, id) is id on E and 0 on ΣE; limit E, the completion unit an equivalence | .2 states tower, transitions (p, id) and completion unit (*symmetricSpectra_towerComparison*) | none |
| Headlines of `Suggested.lean` | elaboration at this head | exit 0; `sorry` warnings only, lines 124, 137, 148, 160; file identical to `main`'s | sound | none |

The rows for the untouched statements stand as in the previous review, of `8a065db`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4 (line 593) | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes, heading at supplier line 1947 | yes: G3.8 tower limits, (p, id) transitions, G3.9 completion | supplier README unchanged since `8a065db` |
| §6.4 (line 601) | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes | yes: *symmetricSpectra_towerComparison* | |
| From GeneralizedCohomology (line 823) | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes | yes: *symmetricSpectra_equiv_spectra* | |
| From EnhancedDerivedSheaves (line 831) | EnhancedDerivedSheaves E5:spectra-comparison.1 | yes, line 1931 | yes: point-site Eilenberg–Mac Lane equivalence | |

- Change since `8a065db`: none in the folder (0 insertions, 0 deletions); the READMEs of EnhancedDerivedSheaves, GeneralizedCohomology and VStackSheavesAndLisseCategories are unchanged as well (only generated progress and status files of EnhancedDerivedSheaves moved). Against `main` the folder differs by README lines 593, 601, 823, 831 only; 0 headings and 0 Lean declarations removed or added. `metadata.toml` has `core = true`.
- Pull request text against this head, counted: 91 READMEs, 15 `Suggested.lean` files and the one classification file changed against `main`, as stated; the record file holds 48 strengthened section entries and 2421 editorial sections, 2469 in 86 roadmaps, as stated. "EnhancedDerivedSheaves: E5:spectra-comparison → 2" and the **Citations.** paragraph ("in the other changed READMEs only citations change") describe this folder's change exactly. No sentence is contradicted by this folder; nothing is removed, renumbered or added here that the text would have to state.
- Changes outside the folder: every changed path lies in one of the roadmap folders the pull request lists as its own or is the classification file; nothing else.
- Dependency check: `depcheck: 169 roadmaps, 1169 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed (a bare `import Mathlib` noted, not raised; the two inherited gaps are C01). Elaboration: exit 0, `sorry` warnings only. Seeded sample: no sampled target lies in a changed passage; the README flags no locator as unverified.
- Overlap check: read HabiroRings, AnalyticStacks, EnhancedDerivedSheaves; HabiroRings consumes §§1.1–6.3 and AnalyticStacks §§1.5, 2.3, 7.1–7.4, all owned here; EnhancedDerivedSheaves owns E5:spectra-comparison, consumed here; nothing else shared. One other open pull request changes this folder (the one specifying braid-computation and fault-tolerance suppliers); the two heads merge cleanly.
- Filed text: none found.

Source independence: changed passages only; nothing changed since `8a065db`, so 0 passages were compared; largest share RC, about 22 of 68 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: light solid spectra extend Clausen–Scholze's condensed and analytic theory (CS 2019, AG 2020, AS 2023) and Rodríguez Camargo's notes (RC 2026); the completed-sum and p-complete comparisons are inputs of Wagner (Q 2025, W 2025) and Meyer–Wagner (MW 2026). Rests on the README's overview and its sources.

Scope: mainstream mathematics — a revision of a roadmap on `main` that adds no section, target or source (four citations re-pointed; generated files and a metadata key merged from `main`), so it passes without more. Field: condensed mathematics (math.CT). Venues not re-verified; HTT is Princeton University Press, 2009.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds in the pull request's fingerprint-change record: this head conflicts with `main` (in four other folders, not this one), so no merge exists to compute the fingerprint changes from, and the entry for this roadmap (one section, editorial) was not checked against a computed list.
- The printed page number of MW paragraph 4.1 ("p.41", untouched text): the page of the text that holds it shows no printed number; it is the 41st page of the file and the paragraph is there.

## Source issues

- none

## For the human reviewers

- **Sources (carried; no scope flag for this change).** RC (Rodríguez Camargo, Notes on Solid Geometry, 2026), the source with the most locators, is an unpublished preprint; CS and AG are lecture notes and AS a contributors' transcript. The lines this pull request changes cite only W and Bosco, both arXiv preprints.
- **Licence.** MW is read from an author version and AS is a contributors' transcript; neither licence status was settled here. This change cites neither.
