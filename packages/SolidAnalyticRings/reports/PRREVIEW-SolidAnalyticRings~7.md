# Review of SolidAnalyticRings (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `66d1f26`. The four changed lines re-point citations of the EnhancedDerivedSheaves layer E5:spectra-comparison to the two sections this pull request divides it into: the tower and concrete-carrier comparisons (§6.4 and the GeneralizedCohomology contract) to .2, and the point-site Eilenberg–Mac Lane equivalence to .1. I opened both sections at this head and each states what the citing sentence uses, so there is no finding. I also checked the supplier citations of §6.4, the source locators in the changed lines, the seeded sample where it falls in affected text (§2.3), the dependency check and the elaboration. There is one small correction (two supplier gaps inherited from `main`, in untouched text) and two format notes, none blocking. Nothing new is left for a human to decide; the scope and licence facts are listed at the end.

## C01 — Untouched text: two supplier gaps inherited from `main` are still declared

gap:light-countable-ab6 (§4.2 Needs, line 409; Layer 4 Dependencies, line 425; contract, line 841) and gap:light-measure-site-comparison (§7.4, lines 747–751; Layer 7 Dependencies, line 775; Scope, line 791; contract, line 839) were on `main` before this change, which neither adds nor alters them. A reader of §4.2 or §7.4 is still told that a statement is owed by another roadmap and cannot find it there.

For a separate pull request: state each in VStackSheavesAndLisseCategories as a new section at the end of Layer VS2 and cite that section here, or state it in this roadmap if it is special to it. For the countable-AB6 law, RC Theorem 2.3.3(1), printed p.12, which §2.1 and the References already cite, gives a locator the new section can use.

## N01 — The changed paragraph of §6.4 (line 593) carries extraction line numbers

"W line 452" and "Bosco line 3459" name places in a text extraction a reader does not hold. The locators beside them suffice: W paragraph 2.2, p.11, and Bosco Proposition A.3, pp.92–93.

## N02 — Untouched text: extraction and library line numbers elsewhere in the README

The same form recurs in untouched text, for example "Q line 3688" (§4.1, line 389), "HTT line 18705" (line 833), the References list (lines 847–855), and a line range after a library file, "Mathlib/Condensed/Light/AB.lean:31–37" (line 806). Each has a theorem, page or declaration name beside it. For a separate pull request.

## Previous review

The folder is unchanged since the head the previous AI review read (`ff785d3`). That review had no finding. Its remarks:

- C01 (previous), the two inherited gaps: not repaired; untouched text the change does not affect. Written again as C01.
- N01 (previous), extraction line numbers at line 593: not repaired. Written again as N01.
- N02 (previous), line numbers in untouched text: not repaired. Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Line 593: orthogonality and Moore-tower comparison use E5:spectra-comparison.2 | X = H𝔽_p, r ≥ 1, p = 2, 3 | p^r = 0 on X, so X/p^r = X ⊕ ΣX; (p, id) transition is id on X, 0 on ΣX; limit X. Equals the Check of .2 | citation correct; .1 states no tower | none |
| Line 593: kernel of L_p is {M : M/p = 0}, a tensor ideal; L_p(M⊗■N) ≃ L_p(L_pM⊗■N) | M = δH(ℤ[1/p]); M = δHℤ; F = fib(M→L_pM) | ℤ[1/p]: M/p = 0, tower 0, L_pM = 0. Hℤ: M/p = 𝔽_p ≠ 0, L_pM has π₀ = ℤ_p. F/p = 0 gives (F⊗■N)/p = 0, so L_p(F⊗■N) = 0 | holds | none |
| Line 601: `symmetricSpectra_towerComparison` identifies the p-power tower, (p, id) transitions and completion unit | Hℤ; Hℤ[1/p] | Hℤ: tower ℤ/p^r, quotient transitions, limit ℤ_p, unit ℤ → ℤ_p. ℤ[1/p]: all terms 0 | named under .2 (supplier README line 1942), stating these three | none |
| Line 823: "The abstract carrier comparison is … .2" | .1 against .2 | .2 constructs DK(SpΣ, W_st) ≃ Sp carrying concrete HR to the abstract one; .1 relates only abstract Sp to D(R) | .2 is the right section | none |
| Line 831: .1 supplies the point-site Eilenberg–Mac Lane equivalence | R = ℤ; H𝔽_p ∧_Hℤ H𝔽_p, p = 2, 3 | Mod_Hℤ(Sp) ≃ D(ℤ), Hℤ ↦ ℤ[0]; π_i = Tor_i^ℤ(𝔽_p, 𝔽_p) = 𝔽_p for i = 0, 1, zero for i ≥ 2; matches the §2.3 Check | citation correct | none |
| §2.3 first-homotopy detection (the statement line 831 feeds) | X = δ𝕊, b = 0; X = ΣδH𝔽₂, b = 1; X = 0 | π₀: ℤ → ℤ iso (π₁: ℤ/2 → 0 is not, and is not claimed); π₁: 𝔽₂ → 𝔽₂ iso; zero object vacuous | holds | none |
| §6.4 headline e_p(X)⊗■e_p(Y) ≃ e_p((X⊗Y)^∧_p) (its route is changed text) | X = Y = 𝕊 at p = 2, 3; X = 𝕊, Y = H𝔽_p | π₀ at the point: ℤ_p both sides; π₁: ℤ/2 at p = 2, 0 at p = 3 both sides. Unit law: 𝔽_p both sides | consistent with the §6.4 Checks | none |
| Inherited gap light-countable-ab6 (C01) | B_j = ℚ with subgroups (1/n!)ℤ | independent colimit is all of ∏ℚ; the diagonal colim_n ∏(1/n!)ℤ omits (1/(j+1)!)_j | the gap states the independent form | C01 |
| Sample §2.3 locators | MW paragraph 4.1; RC Theorem 3.2.4(9)–(11) | MW line 1748–1763: D(ℤ■) := Mod_ℤ(Sp■). RC printed p.17, lines 769–772: D(Solid) ≃ D(CondAb)■, derived solidification, derived tensor | supported | none |
| Line 593 locators | W paragraph 2.2; Bosco Proposition A.3 | W lines 452–462 (after the foot of printed p.10): fully faithful on p-complete objects, tensor closure for bounded-below. Bosco line 3459, printed pp.92–93: derived p-complete solid ring, bounded-above complexes | supported | N01 (form) |
| Headlines of `Suggested.lean` | elaboration at this head | exit 0; `sorry` warnings only, at lines 124, 137, 148, 160; file identical to the merge base | sound | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4 (Needs, line 603) | GeneralizedCohomology G3.8–G3.9 | yes, on main (headings 3.8 and 3.9), untouched by this pull request | yes: E/p^r with (p, id) transitions, holim completion, orthogonality to every Σ^j S[1/p], Moore/telescope duality | orthogonality and Moore tower of line 593 |
| §6.4 (Needs) | EnhancedDerivedSheaves E4.1 | yes | yes: derived complete sheaves, completion reflector | integer model |
| §6.4 (Needs) | EnhancedDerivedSheaves E4.4 | yes | yes: completed tensor | integer model |
| §6.4 (Needs) | EnhancedDerivedSheaves E5:spectra-comparison | yes, the layer, now holding .1 and .2 | yes, through .2 | a layer citation reaches both sections |
| §6.4 (Needs) | EnhancedDerivedSheaves E5:abstract.3 | yes | yes: tensor-compatible localization | L_p(M⊗■N) ≃ L_p(L_pM⊗■N) |
| §6.4 (line 593) | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes, heading added by this pull request | yes: G3.9 completion and the p-power cofibre tower with (p, id), completion unit | |
| §6.4 (line 601) | EnhancedDerivedSheaves E5:spectra-comparison.2, *symmetricSpectra_towerComparison* | yes | yes: tower, transitions, completion unit | |
| From GeneralizedCohomology (line 823) | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes | yes: *symmetricSpectra_equiv_spectra* | |
| From EnhancedDerivedSheaves (line 831) | EnhancedDerivedSheaves E5:spectra-comparison.1 | yes | yes: *moduleSpectra_equiv_derived*, Mod_HR(Sp) ≃ D(R) | point-site input of §2.3 |

- Change: README lines 593, 601, 823, 831, each a citation token only. No heading, layer, statement or Lean declaration is removed, renamed or added against the merge base; the ids other roadmaps cite (§§1.1–7.4) all stand.
- Seeded sample: §2.3 lies in affected text (it rests on the divided supplier layer); its two locators were read. The other fourteen targets lie in unaffected, untouched text and were not re-read. The README flags no locator as unverified.
- Source locators read against the text: 4 (W 1, Bosco 1, MW 1, RC 1 with three parts).
- Supplier sections opened at this head: 9 rows above (EnhancedDerivedSheaves .1 and .2 read in full; G3.9 read).
- Dependency check: `depcheck: 34 roadmaps, 146 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Pull request text: "EnhancedDerivedSheaves: E5:spectra-comparison → 2" and "Citations elsewhere that name a single section's title or object now name that section" describe this folder's change; "it changes 87 READMEs" matches the diff (87 files, all in the listed folders, none elsewhere).
- Automatic checks: all passed (a bare `import Mathlib` noted, not raised; the two inherited gaps are C01). Elaboration: exit 0, `sorry` warnings only.
- Overlap check: read HabiroRings, AnalyticStacks, EnhancedDerivedSheaves; HabiroRings consumes §§1.1–6.3 and AnalyticStacks §§1.5, 2.3, 7.1–7.4, all owned here; EnhancedDerivedSheaves owns E5:spectra-comparison, consumed here; nothing else shared. #5417 also changes this folder and merges cleanly with this head.
- Source independence: changed passages only; 4 passages (lines 593, 601, 823, 831) compared with 2 sources (W paragraph 2.2, Bosco Appendix A), none shared beyond standard names; largest share RC, about 22 of 68 locators; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: light solid spectra extend Clausen–Scholze's condensed and analytic theory (CS 2019, AG 2020, AS 2023) and Rodríguez Camargo's notes (RC 2026); the completed-sum and p-complete comparisons are inputs of Wagner (Q 2025, W 2025) and Meyer–Wagner (MW 2026). Rests on the README's overview and its sources.

## Not verifiable

- The printed page number of MW paragraph 4.1 ("p.41", untouched text): the page of the text that holds it shows no printed number; it is the 41st page of the file and the paragraph is there.

## Source issues

- none

## For the human reviewers

- **Scope.** RC (Rodríguez Camargo, Notes on Solid Geometry, 2026), the source with the most locators, is an unpublished preprint; CS and AG are lecture notes and AS a contributors' transcript. The changed lines cite only W and Bosco, both arXiv preprints.
- **Licence.** MW is read from an author version and AS is a contributors' transcript; neither licence status was settled here. This change cites neither.
