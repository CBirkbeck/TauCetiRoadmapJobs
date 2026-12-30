# Review of SolidAnalyticRings (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review found no blocking defect. The 41 changed lines are generated progress and status updates inherited from `main`; the README and Lean file are identical to those reviewed at `5ec944d`, and the four supplier citations changed by this pull request still resolve. One small correction and two format notes are carried forward, none blocking. The earlier source and licence questions for human reviewers remain unchanged.

## C01 — Untouched text: README §§4.2 and 7.4 still declare two inherited supplier gaps

The contracts in `TauCetiRoadmap/SolidAnalyticRings/README.md`, lines 839–841, still request the common-light-presentation comparison and countable AB6 law from VStackSheavesAndLisseCategories. Its VS2.2 states compatible size-bounded site realizations but not the full marked-diagram contract here; VS2.1 does not state the light countable AB6 law. These gaps predate this pull request, which neither adds nor alters them.

For a separate pull request, state each missing interface at the end of the appropriate supplier layer and cite it here, or state it here if special to this roadmap. RC Theorem 2.3.3(1), printed p.12, supplies the countable AB6 locator already cited by the contract.

## N01 — Extraction line numbers in README §6.4 are not public locators

In `TauCetiRoadmap/SolidAnalyticRings/README.md`, line 593, “W line 452” and “Bosco line 3459” refer to an extraction. The accompanying locators suffice: W paragraph 2.2, p.11, and Bosco Proposition A.3, pp.92–93.

## N02 — Untouched text: extraction and library line numbers elsewhere in the README

The same form remains in `TauCetiRoadmap/SolidAnalyticRings/README.md`, for example §4.1, line 389, the supplier contracts, lines 806 and 833, and References, lines 847–855. For a separate pull request, retain the source locators and library declaration names without extraction or library line numbers.

## Previous findings

The review of `5ec944d` had no R findings. Its other remarks remain:

- C01 — not repaired: README lines 839–841 still contain both inherited supplier contracts; carried as C01 for a separate pull request.
- N01 — not repaired: README §6.4, line 593, still includes the two extraction locators; carried as N01.
- N02 — not repaired: the untouched references and supplier contracts still include extraction and library line numbers; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §6.4's cited Moore-tower comparison, EnhancedDerivedSheaves E5:spectra-comparison.2 | E = Hℤ and Hℤ[1/p]; p = 2, 3 | Hℤ: both give ℤ/2, ℤ/4 or ℤ/3, ℤ/9, then limit Hℤ_p. Hℤ[1/p]: both give zero cofibers and zero limit. | Quotient transitions and completion units agree | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`. No statement in the two reviewed files changed since that head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4, line 593 | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes, line 1947 | yes | Concrete/abstract towers, completion unit and (p, id) transitions. |
| §6.4, line 601 | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes | yes | The named symmetricSpectra_towerComparison retains every projection and transition. |
| GeneralizedCohomology contract, line 823 | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes | yes | Symmetric monoidal concrete-spectrum comparison; GeneralizedCohomology G3.8–G3.9 still state the tower and completion inputs. |
| EnhancedDerivedSheaves contract, line 831 | EnhancedDerivedSheaves E5:spectra-comparison.1 | yes, line 1931 | yes | Point-site HR-module/derived equivalence; the sheafwise comparison remains §2.3's target. |

- Changes checked: 0 README or Lean lines since `5ec944d`; 41 generated lines agree exactly with merge-base `main`. Against that base, four citation replacements, no removed or added headings or declarations; `core = true` remains present.
- Sources reopened: 3 locators, W paragraph 2.2, Bosco Proposition A.3 and RC Theorem 2.3.3(1); no newly changed target meets the seeded sample, and no new unverified locator appears.
- Pinned library definitions opened: `LightProfinite` and `LightProfinite.of` in Mathlib/Topology/Category/LightProfinite/Basic.lean, lines 45 and 59; countable AB4* in Mathlib/Condensed/Light/AB.lean, line 35; `IsFinitelyPresentable` in Mathlib/CategoryTheory/Presentable/Finite.lean, line 49.
- Citations resolved: all 4 replacements against the supplier at this head; G3.8–G3.9 and VS2.1–VS2.2 reopened. The intervening changes to GeneralizedCohomology and EnhancedDerivedSheaves do not alter the cited comparisons.
- Pull-request text: the title and “In the other changed READMEs only citations change” accurately cover this folder. The stated 91 README and 15 Lean files match the diff; no change here is omitted or contradicted.
- Outside-folder check: all 107 changed paths against the merge base belong to the explicitly listed roadmap folders or the pull request's fingerprint-change record; generated updates since the earlier head came from `main`.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check; independent dependency and section checks passed as quoted below. Direct Lean elaboration and a separate `#check @name` probe of all 10 actual declarations exited 0 with only four `sorry` warnings; no binder discrepancy. No Lean target changed, so the earlier padding assessment stands.
- Filed text: none found.

Dependency and section outputs:

```text
depcheck: 169 roadmaps, 1169 edges, 0 problem(s)
sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read HabiroRings, AnalyticStacks, EnhancedDerivedSheaves and RefinedTraceMethods. SolidAnalyticRings owns their shared light solid foundations and spectral coefficient comparisons; EnhancedDerivedSheaves owns the concrete/abstract spectrum adapters. HabiroRings owns the Habiro specialization, AnalyticStacks its analytic geometry, and RefinedTraceMethods trace and nuclearity constructions. No new overlap was introduced; the other open change to this folder, #6810, merges cleanly. The two reported addition-id collisions concern other folders, whose reviews cover them.

Source independence: changed passages only; no README or Lean prose changed since `5ec944d`, so 0 new passages required comparison. Three source locators were reopened for the carried remarks. The previous largest share remains RC, about 22 of 68 locators; no layer was added, removed or reordered, so arrangement was not compared again.

Research link: light solid spectra extend Clausen–Scholze's condensed and analytic theory (CS 2019, AG 2020, AS 2023) and Rodríguez Camargo's notes (RC 2026); the completed-sum and p-complete comparisons are inputs of Wagner (Q 2025, W 2025) and Meyer–Wagner (MW 2026). Rests on the README's overview and its sources.

Scope: mainstream mathematics — a revision of a roadmap on `main` that adds no section, target or source (four citations re-pointed; generated files and a metadata key merged from `main`), so it passes without more. Field: condensed mathematics (math.CT). Venues not re-verified; HTT is Princeton University Press, 2009.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint-change classifications: the automatic fingerprint report could not be made; its kinds were not inferred or independently certified.
- Carried from the previous review: MW paragraph 4.1's printed page number in untouched text was not certified; the extraction places it on the file's 41st page without a visible printed number.

## Source issues

- none

## For the human reviewers

- **Sources (carried; no scope flag for this change).** RC is unpublished; CS and AG are lecture notes, and AS a contributors' transcript. This pull request's changed paragraph cites W and Bosco, both arXiv preprints in the cited versions.
- **Licence.** MW is read from an author version and AS is a contributors' transcript; neither licence status was settled here. This change cites neither.
