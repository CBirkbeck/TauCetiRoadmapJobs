# Review of SolidAnalyticRings (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `66d1f26`. The four changed lines replace citations of the EnhancedDerivedSheaves layer E5:spectra-comparison with the two sections this pull request gives that layer. The tower and carrier comparisons of §6.4 and the GeneralizedCohomology contract now cite .2, and the point-site Eilenberg–Mac Lane equivalence cites .1. Each re-pointed citation names the section that states what is used, so there is no finding. I checked the supplier citations of §6.4, the source locators in the changed lines, the seeded sample where it falls in affected text (§2.1, §2.3), the dependency check and the elaboration. There is one small correction (the two supplier gaps inherited from `main`, in untouched text) and two format notes, none blocking. The scope and licence facts for the human reviewers are unchanged.

## C01 — Untouched text: two supplier gaps inherited from `main` are still declared

gap:light-countable-ab6 (§4.2 Needs, line 409; Layer 4 Dependencies, line 425; contract, line 841) and gap:light-measure-site-comparison (§7.4, lines 747–751; Layer 7 Dependencies, line 775; Scope, line 791; contract, line 839) were already on `main`. This change neither adds nor alters them. A separate change could state each one in VStackSheavesAndLisseCategories as a new section at the end of Layer VS2, after VS2.4, and cite that section here. Alternatively, it could state the law in this roadmap if the law is special to it. For the countable-AB6 law, RC Theorem 2.3.3(1), printed p.12, already asserts countable AB6 for light condensed abelian groups. The README cites that theorem in §2.1 and the References, so the new section can cite it with a locator that is already given.

## N01 — The changed paragraph of §6.4 (line 593) still carries extraction line numbers

"W line 452" and "Bosco line 3459" mean nothing to a reader who holds the arXiv versions. The locators beside them are enough on their own: W paragraph 2.2, p.11, and Bosco Proposition A.3, pp.92–93.

## N02 — Untouched text: extraction and library line numbers elsewhere in the README

The same form recurs in untouched text: "Q line 3688" (§4.1, line 389), "HTT line 18705" (line 833), the line numbers in the References list (lines 847–855), and a library line range after a file name, "Mathlib/Condensed/Light/AB.lean:31–37" (line 806). Each already has a theorem, page or declaration name beside it. This is for a separate change.

## Previous review

The previous AI review of this folder (of `a1420c3`) had no finding. Its remarks:

- C01 (previous), the two inherited gaps: not repaired. The text is untouched and the change does not affect it. Written again as C01.
- N01 (previous), "HTT line 18705" at line 833: not repaired. The text is untouched. Folded into N02.
- N02 (previous), "Q line 3688" at line 389: not repaired. The text is untouched. Folded into N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Line 593: orthogonality and Moore-tower comparison use E5:spectra-comparison.2 | X = H𝔽_p, r ≥ 1, at p = 2, 3 | p^r = 0, so X/p^r = X⊕ΣX. The (p, id) transition is id on X and 0 on ΣX, and the limit is X. Same as the Check of .2 (line 1947) and of §6.4 | citation correct; .1 has no tower | none |
| Line 601: `symmetricSpectra_towerComparison` is in E5:spectra-comparison.2 | Hℤ; Hℤ[1/p] | Hℤ: tower ℤ/p^r with quotient maps, limit ℤ_p, unit ℤ→ℤ_p. ℤ[1/p]: tower 0. Matches the §6.4 Checks (L_pδH(ℤ[1/p]) = 0; π₀ = ℤ₂ at p = 2) | declaration under .2 (line 1942) | none |
| Line 823: "abstract carrier comparison is … .2" | .1 against .2 | .2 constructs DK(SpΣ, W_st) ≃ Sp (*symmetricSpectra_equiv_spectra*, line 1930). .1 relates only the abstract Sp to D(R) and has no concrete carrier | .2 is right; .1 would be wrong | none |
| Line 831: .1 supplies the point-site Eilenberg–Mac Lane equivalence | R = ℤ; H𝔽_p ∧_Hℤ H𝔽_p at p = 2, 3 | Mod_Hℤ(Sp) ≃ D(ℤ), Hℤ ↦ ℤ[0]; π_i = Tor_i^ℤ(𝔽_p, 𝔽_p) = 𝔽_p for i = 0, 1 and 0 for i ≥ 2. Matches the Check of §2.3 | citation correct | none |
| §2.3 first-homotopy detection (named by line 831) | X = δ𝕊, b = 0; X = ΣδH𝔽₂, b = 1; X = 0 | π₀: ℤ → ℤ is an iso, while π₁: ℤ/2 → 0 is not (π_b only is claimed). π₁: 𝔽₂ → 𝔽₂ is an iso. Zero object: vacuous | statement holds | none |
| §6.4 headline e_p(X)⊗■e_p(Y) ≃ e_p((X⊗Y)^∧_p) (route changed) | X = Y = 𝕊 at p = 2, 3; X = 𝕊, Y = H𝔽_p | π₀(*) = ℤ_p on both sides; π₁A_p(*) = ℤ/2 at p = 2 and 0 at p = 3, as π₁𝕊 ⊗ ℤ_p gives. Unit law: π₀(*) = 𝔽_p on both sides | consistent with the §6.4 Checks | none |
| Inherited gap light-countable-ab6 (C01) | B_j = ℚ with subgroups (1/n!)ℤ | The independent colimit is all of ∏ℚ. The diagonal colim_n ∏(1/n!)ℤ omits (1/(j+1)!)_j | the gap states the independent form, as RC 2.3.3(1) gives | C01 |
| Sample §2.1 locators | RC Thm 2.3.3(1)–(3); Prop 4.6.2(2); Ex. 4.6.4(1); Thm 3.2.4(6) | Printed pp.12–13 (RC line 537), p.43 (line 2092), p.44 (line 2123), p.17 (line 764). Countable AB4*/AB6, internal projectivity, internal compactness, cohomological solidity | supported | none |
| Sample §2.3 locators | MW paragraph 4.1; RC Thm 3.2.4(9)–(11) | MW p.41 (line 1748): D(ℤ■) := Mod_ℤ(Sp■) at line 1763. RC p.17 (lines 769–772): D(Solid) ≃ D(CondAb)■, derived solidification and derived tensor | supported | none |
| Line 593 locators | W paragraph 2.2; Bosco Prop. A.3 | W printed p.11 (lines 452–462): fully faithful completed discrete functor, tensor closure for bounded-below p-complete objects. Bosco pp.92–93 (line 3459): derived p-complete solid ring, bounded-above complexes | supported | N01 (form only) |
| Headlines of `Suggested.lean` | elaboration at head | exit 0; only `sorry` warnings, at lines 124, 137, 148, 160; file unchanged since `66d1f26` | sound | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4 (Needs, line 603) | GeneralizedCohomology G3.8–G3.9 | yes, on main, unchanged here (G3.9 at line 2387) | yes: E/p^r with (p, id) transitions, holim completion, orthogonality to every Σ^j S[1/p], Moore/telescope duality | orthogonality and Moore tower of line 593 |
| §6.4 (Needs) | EnhancedDerivedSheaves E4.1 | yes, line 2636 | yes: derived complete sheaves and the completion reflector | integer model |
| §6.4 (Needs) | EnhancedDerivedSheaves E4.4 | yes, line 2777 | yes: completed tensor and complete internal Hom | integer model |
| §6.4 (Needs) | EnhancedDerivedSheaves E5:spectra-comparison | yes, the layer this pull request divides into .1 and .2 | yes, through .2 | layer citation reaches both sections |
| §6.4 (Needs) | EnhancedDerivedSheaves E5:abstract.3 | yes, line 1495 | yes: tensor-compatible localization from BordismFormalGroups F6.5 | L_p(M⊗■N) ≃ L_p(L_pM⊗■N) |
| §6.4 (line 593) | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes, heading added by this pull request (line 1926) | yes: G3.9 localization and the p-power cofibre tower with (p, id), with the completion unit | |
| §6.4 (line 601) | EnhancedDerivedSheaves E5:spectra-comparison.2, *symmetricSpectra_towerComparison* | yes | yes: tower, transitions, completion unit | |
| From GeneralizedCohomology (line 823) | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes | yes: *symmetricSpectra_equiv_spectra* | |
| From EnhancedDerivedSheaves (line 831) | EnhancedDerivedSheaves E5:spectra-comparison.1 | yes, line 1910 | yes: *moduleSpectra_equiv_derived*, Mod_HR(Sp) ≃ D(R) | point-site input of §2.3 |

- Change: README lines 593, 601, 823 and 831, each a citation token only. No heading, layer, statement or Lean declaration was removed, renamed or added against the merge base; every id other roadmaps cite here (§§1.5–7.4) still exists.
- Seeded sample: §2.1 and §2.3 lie in affected text, since they cite the divided supplier layer; their seven locators were checked at the printed pages. The other thirteen targets lie in unaffected text and were not re-checked. No locator is flagged as unverified.
- Source locators checked against the text: 11 (W 1, Bosco 1, MW 1, RC 8 counting theorem parts).
- Supplier sections opened at the head: 9 (the table above). No other open head defines a sub-id of E5:spectra-comparison; #5417 leaves this README as on `main` and merges cleanly with this pull request.
- Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Changes outside the pull request's own folders: none (87 READMEs, all listed folders).
- Automatic checks: all passed. The notes were a bare `import Mathlib` (not raised) and the two inherited gaps (C01). Elaboration: exit 0, `sorry` warnings only.
- Overlap check: read HabiroRings, AnalyticStacks, EnhancedDerivedSheaves. AnalyticStacks consumes §1.5 and §7.2 and HabiroRings consumes §§1–6, both owned here. EnhancedDerivedSheaves owns E5:spectra-comparison, consumed here. Nothing else shared.
- Source independence: changed passages only; 4 passages (lines 593, 601, 823, 831) compared with 2 sources (W paragraph 2.2, Bosco Appendix A.1), longest shared run 4 words, none copied. Largest share RC, 22 of 68 locators by my count. No layer added, removed or reordered, so the arrangement was not compared.
- Research link: solid spectra on the light site extend Clausen–Scholze's solid and analytic theory (CS 2019, AG 2020, AS 2023) and Rodríguez Camargo's notes (RC 2026). The completed-sum and p-complete comparisons are the inputs of Wagner's Habiro and q-de Rham work (Q 2025, W 2025) and of Meyer–Wagner (MW 2026). This rests on the README's overview and its sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Scope.** RC (Rodríguez Camargo, Notes on Solid Geometry, 2026), the source with the most locators, is an unpublished arXiv preprint. CS and AG are lecture notes and AS is a contributors' transcript. The changed lines cite only W and Bosco, both arXiv preprints.
- **Licence.** MW is read from an author version and AS is a contributors' transcript; neither licence status was settled here. This change cites neither.
