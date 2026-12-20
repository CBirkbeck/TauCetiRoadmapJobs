# Review of OverconvergentAutomorphicForms (pull request #7285 at c60d14a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `d021023`. The change replaces five whole-layer citations of `LocallyAnalyticDistributions` (three `*Needs:*` lines, one ownership bullet, one row of the contract table) by citations of §§0.0, 0.3, 3.3, 4.1 and 4.15; each new citation was opened in that roadmap at this head and states what the citing section uses. Accepted, with no finding; one small correction (the ownership bullet, the contract table and the `*Needs:*` lines now give three different section lists), not blocking. Nothing is left for a human to decide.

## C01 — The ownership bullet, the contract table and the `*Needs:*` lines name three different lists of `LocallyAnalyticDistributions` sections

A reader who wants to know which sections of that roadmap this one consumes gets three answers. The bullet under "Scope and ownership" (README line 1540) says "§§0.0, 0.3, 3.3 and 4.15"; the row of the contract table (line 1564) says "§§0.0, 0.3, 3.3, 4.1 and 4.15"; the `*Needs:*` lines cite §0.3 and §4.15 (§0.4, line 249), §0.3 (§0.6, line 286), §0.3 and §4.1 (§6.6, line 1098), and, in untouched text, §3.3 and §4.15 (lines 136, 169, 363). So §4.1, which §6.6 needs for complete continuity, is missing from the bullet, and §0.0 is in the bullet and the table but on no `*Needs:*` line.

The smallest repair: add 4.1 to the bullet ("§§0.0, 0.3, 3.3, 4.1 and 4.15"). For §0.0: §0.4 defines the locally analytic induction "as the locally convex colimit over n" and extends it over an affinoid algebra with completed tensor products, which is the subject of that roadmap's §0.0 (*Locally convex limits*, *Projective tensor and separated completion*); if that is the use meant, cite §0.0 on the `*Needs:*` line of §0.4 as well, and otherwise drop §0.0 from the bullet and the table. The schedule is unaffected either way, since the targets of §0.3 themselves need §0.0.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §6.6 complete continuity of strict cuspidal restriction, as its changed `*Needs:*` cites it | one-variable chart, Σaₙ Tⁿ ↦ Σaₙ ρⁿ Tⁿ; ρ = p (radius h → h+1), ρ = 1 | truncation at N: error ≤ \|p\|^N → 0 (supplier §0.3 bound C\|p\|^N; README Check (r/R)^j); ρ = 1: error 1 for all N | Agree; §4.1's criterion (finite-image g with error < ε) is met exactly when \|ρ\| < 1 | none |
| §6.6 use of §4.1 over an affinoid weight algebra A | A = K; A a Noetherian K-Banach algebra; identity on c₀(ℕ, A) | §4.1 is stated for Noetherian K-Banach A; its non-example gives ‖id − g‖ ≥ 1, matching README Check "identity radius change … not completely continuous" | Hypotheses cover the use | none |
| §0.4 analyticity of κ at a common stage, as its changed `*Needs:*` cites §4.15 | one coordinate with ‖t‖ ≤ p⁻¹, p = 3, 5; p = 2 | need ‖(1+t)^(p^h) − 1‖ < p^(−1/(p−1)): p = 3: h = 0 gives 3⁻¹ < 3^(−1/2); p = 2: h = 0 gives 2⁻¹, not < 2⁻¹, h = 1 gives ≤ 2⁻² | §4.15 states a radius h chosen per chart, so p = 2 is covered | none |
| §0.4 and §0.6 analytic charts and restriction, as cited to §0.3 | compact ℚₚ-analytic manifold N̄₁ over finite K; zero unipotent dimension | §0.3 hypothesis (a): K finite over ℚₚ, X compact; dimension 0 gives the line K with finite-dimensional restriction, matching README "stages are A with identity transitions" | Agree for a finite coefficient field; the affinoid extension is this roadmap's own (see C01) | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 | LocallyAnalyticDistributions §0.3 | yes, `### 0.3 Polydiscs, charts and compact manifolds` | yes | *Analytic functions on finitely many polydiscs*, *Compact restriction to a smaller radius*, *A common analytic radius*, compact-type strong duality |
| §0.4 | LocallyAnalyticDistributions §4.15 | yes, `### 4.15 Affinoid families, coefficient actions and compactness` | yes | *Universal-character analyticity at a common radius*, uniform over an affinoid chart |
| §0.4 | AutomorphicBundles Layer 0 and Layer 3 | yes | unchanged from the merge base | not re-read |
| §0.4 | AdicSpacesPartII R0.5 | yes, `### R0.5 completed tensor products of Banach modules` | unchanged from the merge base | not re-read |
| §0.4 | PadicFamilies §§2a.1–2a.14 | yes, `### 2a.1` to `### 2a.14` at this head | unchanged from the merge base | the pull request's change to PadicFamilies renumbers none of them |
| §0.6 | PadicLocalLanglandsForGL2Qp §0.1 | yes | unchanged from the merge base | not re-read |
| §0.6 | LocallyAnalyticDistributions §0.3 | yes | yes | finite-chart stages and atlas independence for compact open H |
| §0.6 | CompletedCohomologyPartII F.1 and F.4 | yes, `### F.1 Integral duality and the admissible Banach category`, `### F.4 Locally analytic vectors and their derived functor` | yes; unchanged from the merge base | admissible unitary Banach category of a compact p-adic analytic group; locally analytic orbit vectors with their topology |
| §0.6 | PhiGammaModulesAndIwasawaCohomology §2.7 | yes, `### 2.7 Compact character spaces and scalar Mellin coordinates` at this head | yes; unchanged from the merge base | rigid space representing continuous characters of Kˣ, unit character space times G_m, uniformizer-independent; the pull request changes that roadmap elsewhere only |
| §6.6 | LocallyAnalyticDistributions §0.3 | yes | yes | *Compact restriction to a smaller radius*: radius h → h+1 completely continuous, tail ≤ C\|p\|^N |
| §6.6 | LocallyAnalyticDistributions §4.1 | yes, `### 4.1 Banach modules, complete continuity and orthonormalizable modules` | yes | *Strict norm approximation by finite-image maps* over a Noetherian K-Banach algebra |

- Previous review (of another pull request's head, accepted): no finding was open; R01 and R02 of the earlier rounds were recorded there as repaired, and the change touches neither passage.
- Seeded sample: none of the fifteen sampled targets lies in a changed or affected passage (§0.3 cites `LocallyAnalyticDistributions` §4.15 in untouched text, and that section is unchanged by this pull request); no source locator is added or changed, so none was due.
- Record: 9 layers at the merge base, 9 at the head, no heading removed, retitled or added; `Suggested.lean` unchanged (0 declarations).
- Supplier sections opened at this head: `LocallyAnalyticDistributions` §0.0 (12 targets listed), §0.3 (read in full), §3.3 (12 targets listed), §4.1 (read in full), §4.15 (targets listed, the common-radius comparison read in full). The pull request's own change to that roadmap alters only `### Dependencies` paragraphs and the consumers paragraph, no cited target.
- Dependency check: `depcheck: 52 roadmaps, 185 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` with `lake env lean`: no output. The automatic checks all passed; their one note (a bare `import Mathlib`) is not a remark.
- Changes outside the folder: only the seven other roadmap folders that are the pull request's own. `metadata.toml` has `core = true`.
- Pull request text against this folder: the title and the sentence "Replace whole-layer citations to LocallyAnalyticDistributions with the sections that supply each consumer's actual input" hold here; "It updates the supplier summaries to match the individual targets" holds except for the mismatch of C01. The transitive-closure counts concern other folders and were not recomputed.

Overlap check: read HigherHidaAndColemanTheory, PerfectoidShimuraVarieties, PadicFamiliesPartII; nothing shared (the change touches no ownership statement other than the section list of one supplier; no other open pull request changes this roadmap).

Source independence: changed passages only; 5 passages compared with 0 sources (the changed text is section numbers and four short glosses naming supplier targets, with no source locator), none shared; largest share bhw, as in the previous review; contents not compared (no layer added, removed or reordered).

Research link: the roadmap states the comparison of the perfectoid (Birkbeck–Heuer–Williams, 2023) and frame-torsor (Andreatta–Iovita–Pilloni, 2016) constructions of overconvergent Hilbert modular sheaves and the compactness of U_p that Hilbert eigenvarieties rest on; from the README's summary and its references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Birkbeck–Heuer–Williams, Annales de l'Institut Fourier 73 (2023), venue read from the article's own title page; Andreatta–Iovita–Pilloni, Astérisque 382 (2016) and Research in the Mathematical Sciences 3 (2016), as the README's references give them, not re-verified.

## Not verifiable

- The description's counts of prerequisite units (1,295 to 463; 1,391 to 952) are about other folders' targets and were not recomputed here.

## Source issues

- none

## For the human reviewers

- none
