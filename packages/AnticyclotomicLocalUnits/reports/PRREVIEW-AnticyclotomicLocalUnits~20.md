# Review of AnticyclotomicLocalUnits (pull request #5277 at 21ea728)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `010f360`, so this round reads the pull request's title and description against this head. What they say of this folder holds: against `main` it changes only by §4.6 and one sentence under Downstream consumers, no layer, item or Lean declaration is removed, and InertAnticyclotomicCMMainConjecture §2.2 cites §4.6. Accepted with no finding; one small correction (a sentence of the description on #4628 and #4629 that the heads no longer bear out) and one format note carried over, neither blocking. Nothing is left for a human to decide.

## C01 — The description still says #4628 and #4629 stop on conflicts in AnticyclotomicLocalUnits; at their present heads they do not

In the note “Other open pull requests that edit these READMEs” the description says “In AnticyclotomicLocalUnits, a trial merge of #4628 or #4629 with this head does stop on conflicts, but they are conflicts with `main` itself”. That was right when it was written and is out of date: a trial merge of this head with #4628 at `f5fdcf5` conflicts only in `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`, and with #4629 at `1a9bcd5` only in `TauCetiRoadmap/ComplexMultiplicationAndExplicitReciprocity/README.md` and `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`; neither conflicts with `main` at all. A reader is told of a conflict in this folder that is not there, and is not told where the two do conflict with this pull request. The earlier sentence of the same note, that none of the listed pull requests conflicts with this one in AnticyclotomicLocalUnits, is true as it stands.

Text that would be right: “#4628 and #4629 merge with this head without conflict in AnticyclotomicLocalUnits; #4628 conflicts with it in EllipticCurveModularityPartII, and #4629 in ComplexMultiplicationAndExplicitReciprocity and EllipticCurveModularityPartII; whichever merges second is rebased on the first.”

## N01 — README, throughout: locators into a text extraction

49 lines carry a locator of the form “BKO21 line 270” beside the theorem and printed-page locators (for example under §1.4); a reader holding the published article cannot resolve them. Untouched text; §4.6 adds none.

## Previous findings

The previous review had no finding (R); its other remarks are accounted for here.

- C01 (the description's paragraph on other open pull requests) — partly repaired: the description now says #4811 “is on `main`, which is merged into this pull request”; its sentence on #4628 and #4629 in this folder is again out of date (C01 above).
- N01 (extraction-line locators) — not repaired, untouched text; kept as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.6 level formula against §1.4 (the unit the description names for this folder) | p=5, π=−5, n=0, χ=1, Δ of order 24 | Trace: (π−1)δ=−6δ; π⁻¹·(−6)=6/5; §1.4: 1−π⁻¹=1+1/5=6/5. Wrong models: π⁰ gives −6; p⁻¹ gives −6/5 | both sides 6/5·δ(x)ω_F; the Check separates both wrong normalisations | none |
| §4.6 character formula on (σ−1)y | χ trivial on Γ⁺; χ(σ)=ζ≠1 | (χ(σ)⁻¹−1)δ_χ(y): 0 when χ(σ)=1, (ζ⁻¹−1)δ_χ(y) otherwise | agrees with the descent of §1.4; statement is on U∞*, not only V∞* | none |
| `exists_auxiliaryQuadraticField` (§4.1; the one Lean declaration) | p=3; p=2 | d=−7: −7≡2 mod 3, a nonsquare; −7≡1 mod 8 so 2 splits; h=1, 3∤1; p=2 excluded by hypothesis | elaborates; type as in the README | none |

The rows of the previous reports for untouched statements stand as in the previous review, of `010f360`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | PadicHodgeRegulators §1.4 | yes, on main (“1.4 Kato's dual exponential”) | yes: the dual exponential, for K any complete discretely valued field as its general-base paragraph says | unchanged since `010f360` |
| §4.6 | ClassFieldTheory Layer 7 | yes, on main under `Completed/` (“Layer 7: the absolute local Artin map, its normalizations, and conductors”) | yes: Art_Φ and its normalisations | unchanged since `010f360` |
| Downstream consumers | InertAnticyclotomicCMMainConjecture §2.2 | yes, at this head (its route cites AnticyclotomicLocalUnits §4.6 for the special values) | yes | the description's table row for this folder |

- Folder against `010f360`: 0 lines changed. Against the merge base: 17 lines (16 added, 1 replaced), one heading added (§4.6), no layer or item removed or retitled, `Suggested.lean` untouched.
- Pull request text against this head: the table row “AnticyclotomicLocalUnits | §4.6 | InertAnticyclotomicCMMainConjecture” holds; the table sums to 31 units in 15 suppliers; 23 README files and three Lean files are changed, as stated; no change outside the folders the pull request names; the sentence on #4628 and #4629 is C01.
- Source locators checked: none new; the folder is unchanged, and the seeded sample falls in no changed passage.
- Library declarations opened at the pin: none new.
- Cross-roadmap citations resolved: 3 (table above); no gap token or “must provide” contract in the README.
- Dependency check, run as prescribed: `depcheck: 37 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass (a note on the bare `import Mathlib`, not a remark). `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` at line 62 the only warning.
- Trial merges (in memory) of this head with #4628 and #4629 at the heads named in C01, and of each with `main`.

Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; the Lubin–Tate dual-exponential law for local units is owned here and consumed by InertAnticyclotomicCMMainConjecture; the supersingular trace classes and the class-number bound are owned by EllipticCurves and ImaginaryQuadraticClassNumber and cited here. No cited id is dropped by an open pull request; no other open pull request conflicts with this one in this folder.

Source independence: changed passages only; the folder is unchanged since `010f360`, so 0 passages compared with 0 sources this round; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); §4.6 is Wiles's explicit reciprocity law (1978) in Kato's form (1993), which they use for their (3.6). Rests on the README's Summary and BKO21 §3.0.2.

## Not verifiable

- Kato93, Chapter II, Theorem 2.1.7: settled as uncertified; untouched by this change.

## Source issues

- none

## For the human reviewers

- none
