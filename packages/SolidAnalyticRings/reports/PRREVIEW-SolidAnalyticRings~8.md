# Review of SolidAnalyticRings (pull request #4629 at 8a065db)

**Verdict:** accepted

**Summary.** An incremental re-review of 48 changed lines since `0c812c7`. All of them come from the merge of `main`: the generated progress and status files and the line `core = true` of `metadata.toml`. `README.md` and `Suggested.lean` are identical to the head the previous review read, and against `main` the folder still differs only by the four citations re-pointed to EnhancedDerivedSheaves E5:spectra-comparison.1 and .2. The merge also changed three supplier READMEs; I re-opened the cited sections and each still states what is used. There is no finding. One small correction (two supplier gaps inherited from `main`, in untouched text) and two format notes are carried, none blocking. Nothing new is left for a human to decide.

## C01 — Untouched text: two supplier gaps inherited from `main` are still declared

gap:light-countable-ab6 (§4.2 Needs, line 409; Layer 4 Dependencies, line 425; contract, line 841) and gap:light-measure-site-comparison (§7.4, lines 747–751; Layer 7 Dependencies, line 775; Scope, line 791; contract, line 839) were on `main` before this pull request, which neither adds nor alters them. A reader of §4.2 or §7.4 is still told that a statement is owed by another roadmap and cannot find it there.

For a separate pull request: state each in VStackSheavesAndLisseCategories as a new section at the end of Layer VS2 and cite that section here, or state it in this roadmap if it is special to it. For the countable-AB6 law, RC Theorem 2.3.3(1), printed p.12, which §2.1 and the References already cite, gives a locator the new section can use.

## N01 — The changed paragraph of §6.4 (line 593) carries extraction line numbers

"W line 452" and "Bosco line 3459" name places in a text extraction a reader does not hold. The locators beside them suffice: W paragraph 2.2, p.11, and Bosco Proposition A.3, pp.92–93.

## N02 — Untouched text: extraction and library line numbers elsewhere in the README

The same form recurs in untouched text, for example "Q line 3688" (§4.1, line 389), "HTT line 18705" (line 833), the References list (lines 847–855), and a line range after a library file, "Mathlib/Condensed/Light/AB.lean:31–37" (line 806). Each has a theorem, page or declaration name beside it. For a separate pull request.

## Previous findings

The previous review, of `0c812c7`, had no finding (no R01). Its other remarks:

- C01 (previous), the two inherited gaps: not repaired; untouched text. Written again as C01.
- N01 (previous), extraction line numbers at line 593: not repaired. Written again as N01.
- N02 (previous), line numbers in untouched text: not repaired. Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §1.5 Check, line 181 (cited by the new progress text): ℤ■[ℕ∪{∞}] ≅ ℤ×∏_ℕℤ, P■ ≅ ∏_ℕℤ, P not solid | C = ℕ∪{∞}; b_n = e_n in P | C(C,ℤ) = ℤ ⊕ ⊕_ℕℤ, dual ℤ×∏_ℕℤ; killing ∞ leaves ∏_ℕℤ. P(*) = ⊕_ℕℤ; the solution x₀ = Σe_m is all-ones, absent | holds; agrees with the progress text (unit ↦ unit vectors) | none |
| Progress text: ∏_ℕR projective for a quotient R of ℤ (§1.5) | R = ℤ, ℤ/2, ℤ/3, R = 0 | R = ℤ: ∏_ℕℤ = P■, a retract of ℤ■[C] = ℤ×∏_ℕℤ. R = ℤ/n: P■/n. R = 0: zero module, trivially projective | consistent with §1.5; generated text of `main`, not this pull request's | none |
| Line 593: Moore-tower comparison uses E5:spectra-comparison.2 (re-read after the merge) | X = H𝔽_p, r ≥ 1, p = 2, 3 | p^r = 0 on X, X/p^r = X ⊕ ΣX; (p, id) is id on X, 0 on ΣX; limit X | .2 still states tower, transitions, completion unit (supplier line 1963) | none |
| Line 831: .1 supplies Mod_HR(Sp) ≃ D(R) | R = ℤ; H𝔽_p ∧_Hℤ H𝔽_p | π_i = Tor_i^ℤ(𝔽_p,𝔽_p) = 𝔽_p for i = 0, 1; 0 for i ≥ 2 | .1 still names *moduleSpectra_equiv_derived* (supplier lines 1933–1935) | none |
| Headlines of `Suggested.lean` | elaboration at this head | exit 0; `sorry` warnings only, lines 124, 137, 148, 160; file identical to `main`'s | sound | none |

The rows for the untouched statements stand as in the previous review, of `0c812c7`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4 (line 593) | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes, heading at supplier line 1947 | yes: G3.8 tower limits, (p, id) transitions, G3.9 completion | merge changed only its Needs line (E4.1 and E4.2 named apart) |
| §6.4 (line 601) | EnhancedDerivedSheaves E5:spectra-comparison.2, *symmetricSpectra_towerComparison* | yes, line 1963 | yes | |
| §6.4 (Needs, line 603) | GeneralizedCohomology G3.8–G3.9 | yes | yes; the merge added G2.12 and later text, G3.8–G3.9 untouched | |
| §6.4 (Needs) | EnhancedDerivedSheaves E4.1, E4.4, E5:abstract.3, E5:spectra-comparison | yes | yes; untouched by the merge (E5:abstract gained .6 after .5) | |
| From GeneralizedCohomology (line 823) | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes | yes: *symmetricSpectra_equiv_spectra*, line 1951 | |
| From EnhancedDerivedSheaves (line 831) | EnhancedDerivedSheaves E5:spectra-comparison.1 | yes, line 1931 | yes: point-site Eilenberg–Mac Lane equivalence | the merge added four items to its Needs line only |

- Change since `0c812c7`: `PROGRESS.md` (+9), `STATUS.md` (+23, −15), `metadata.toml` (+1, `core = true`; the roadmap builds condensed and solid algebra, a core area). No section, target or source added. Against `main` the folder differs by README lines 593, 601, 823, 831 only; 0 headings and 0 Lean declarations removed or added.
- Suppliers re-opened after the merge: EnhancedDerivedSheaves (E5:spectra-comparison.1 and .2 statements unchanged; new E5:abstract.6 and E2.10 are additions), GeneralizedCohomology (G3.8–G3.9 untouched), VStackSheavesAndLisseCategories (VS2.1–VS2.2 untouched; only its VectorBundlesAndIsocrystals citations changed).
- Library at the pin: the declarations the progress text links (`TauCeti.projective_lightSolidPi`, `TauCeti.lightSolidificationNullSeqIso`) are not in the pinned Tau Ceti, so §1.5 owes no *In Tau Ceti:* line at this pin.
- Dependency check: `depcheck: 77 roadmaps, 272 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 3f881611a266 (CYCLE, UNRESOLVED and HELD block)`.
- Pull request text against this head: 91 READMEs and 15 `Suggested.lean` files changed plus the classification file (counted: 91, 15, 1); 2421 editorial + 47 strengthened = 2468 sections in 86 roadmaps (counted in the record file); "EnhancedDerivedSheaves: E5:spectra-comparison → 2" and the **Citations.** paragraph describe this folder's change. No sentence is contradicted. Nothing outside the listed folders and the record file changes.
- Automatic checks: all passed (a bare `import Mathlib` noted, not raised; the two inherited gaps are C01). Elaboration: exit 0, `sorry` warnings only. Seeded sample: no sampled target lies in a changed passage; the README flags no locator as unverified.
- Overlap check: read HabiroRings, AnalyticStacks, EnhancedDerivedSheaves; HabiroRings consumes §§1.1–6.3 and AnalyticStacks §§1.5, 2.3, 7.1–7.4, all owned here; EnhancedDerivedSheaves owns E5:spectra-comparison, consumed here; nothing else shared. No other open pull request changes this folder.
- Filed text: none found.

Source independence: changed passages only; the change since `0c812c7` adds no prose with a source locator (generated progress and status text, one metadata key), so 0 passages were compared; largest share RC, about 22 of 68 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: light solid spectra extend Clausen–Scholze's condensed and analytic theory (CS 2019, AG 2020, AS 2023) and Rodríguez Camargo's notes (RC 2026); the completed-sum and p-complete comparisons are inputs of Wagner (Q 2025, W 2025) and Meyer–Wagner (MW 2026). Rests on the README's overview and its sources.

Scope: mainstream mathematics — a revision of a roadmap on `main` that adds no section, target or source (four citations re-pointed; generated files and a metadata key merged from `main`), so it passes without more. Field: condensed mathematics (math.CT). Venues not re-verified; HTT is Princeton University Press, 2009.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds in the pull request's fingerprint-change record: the fingerprint report could not be made for this head, so the entry for this roadmap (one section, editorial) was not checked against a computed list.
- The printed page number of MW paragraph 4.1 ("p.41", untouched text): the page of the text that holds it shows no printed number; it is the 41st page of the file and the paragraph is there.

## Source issues

- none

## For the human reviewers

- **Sources (carried; no scope flag for this change).** RC (Rodríguez Camargo, Notes on Solid Geometry, 2026), the source with the most locators, is an unpublished preprint; CS and AG are lecture notes and AS a contributors' transcript. The lines this pull request changes cite only W and Bosco, both arXiv preprints.
- **Licence.** MW is read from an author version and AS is a contributors' transcript; neither licence status was settled here. This change cites neither.
