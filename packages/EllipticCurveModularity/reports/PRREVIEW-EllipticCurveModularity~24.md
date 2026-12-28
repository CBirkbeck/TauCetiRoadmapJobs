# Review of EllipticCurveModularity (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a634f00` (0 lines), so this round read the pull request's title and description against the head. The description's entry for this roadmap now names the corrected library references, which repairs the one small correction of the previous review, and every sentence of the entry agrees with the folder's change against `main`. There is no finding and no small correction; four format notes are carried, none blocking, and nothing is left for the human reviewers to decide.

## N01 — The attachment headlines keep the prefix `IsNewformOf.` in the roadmap's namespace

`IsNewformOf.coeff_int`, `IsNewformOf.localPolynomial_eq`, `IsNewformOf.coeff_eq` and `IsNewformOf.exists_entire_completed_LSeries` are `TauCetiRoadmap.EllipticCurveModularity.IsNewformOf.*`, while their hypothesis is a `WeierstrassCurve.IsNewformOf`, so `h.coeff_int` does not resolve; the README still writes `IsNewformOf E F` (line 465) for the predicate the *In Tau Ceti:* line of §R29.3.2 names in full. A clause at line 465 saying that this is Tau Ceti's `WeierstrassCurve.IsNewformOf` would do.

## N02 — Untouched text: three links into ModularForms point at headings that no longer exist

README lines 492, 583 and 1388: the anchors `#layer-5-strong-multiplicity-one-and-the-eigenform-characterization`, `#layer-8g-galois-stability-the-character-field-and-rationality` and `#layer-7-l-functions` match no ModularForms heading (its Layers 5 and 7 are "cross-level strong multiplicity one" and "sharp L-series convergence").

## N03 — Untouched text: "Scope and ownership" names a consumer that is not a roadmap

README line 1622, "EllipticCurves Layer 7 and RankZeroOneBSD": the roadmap on `main` is RankZeroOneBSDPartII, as line 1510 writes it.

## N04 — The Dependencies of Layer R29.4 do not list the same suppliers as its sections

The paragraph (line 883) lists ArithmeticGaloisRepresentations §§3.1–3.6, ModularCurvesPartII §§16.3–16.6 and FaltingsFinitenessAndIsogenyTheorems §R28.4.7, where the sections name only §3.3, §16.3 and §§R28.4.5–R28.4.6; and it omits EllipticCurves Layers 4 and 4.5a, EllipticCurves §8.4 and ModularForms Layer 4, which §§R29.4.2 and R29.4.4 need. The paragraph would read as the union of the four sections' lines.

## Previous findings

The previous report had no finding (R); its small correction and format notes are accounted for here.

- C01 (previous) — repaired: the entry now ends "Library references follow the pins: the supplier contracts and the `Suggested.lean` docstring name the pinned Mathlib and Tau Ceti … and the docstring adds that Tau Ceti has Artin conductors, through lower ramification groups …".
- N01 (previous) — not repaired: the four theorems keep the prefix; carried as N01.
- N02 (previous) — not repaired: the three anchors stand at lines 492, 583 and 1388; carried as N02.
- N03 (previous) — not repaired: "consumers include EllipticCurves Layer 7 and RankZeroOneBSD" (line 1622); carried as N03.
- N04 (previous) — not repaired: "*Needs:* §§R29.3.2 and R29.3.4 (attachment and rationality); ArithmeticGaloisRepresentations §§2.1, 3.1–3.6, 5.3 and 6.1–6.3; …" (line 883); carried as N04.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Description: the pinned `WeierstrassCurve.IsNewformOf` "unfolds to the same predicate" as the dropped definition | both definitions unfolded through `coeff` and `lCoeff` | dropped: `F.χ = 1 ∧ ∀ᶠ ℓ, ℓ.Prime → coeff F ℓ = (lCoeff E ℓ : ℂ)`; pinned: the same with `(qExpansion 1 F.toCuspForm).coeff ℓ` and `(E.LFunction ℓ : ℂ)`, which are the bodies of `coeff`, `lCoeff` | identical | none |
| Description: "§R29.3.2 names it and four theorems about it on an *In Tau Ceti:* line" | the line's five names against the pinned file | `IsNewformOf` (def), `IsNewformOf.level_eq_and_coe_eq`, `.qExpansion_coeff_eq`, `.eq`, `isNewformOf_congr`: all declared in `Modularity/Newform.lean` | 1 + 4, true | none |
| Description: "R29.1 → 4, R29.3 → 5, R29.4 → 4"; "R29.3.3 needs only the conductor from the next layer" | headings added against the merge base; *Needs:* of §R29.3.3 | 4, 5, 4 numbered headings; §R29.3.3 names §R29.4.2 "for `N_E`" and no other R29.4 id; §R29.4.2 names no R29.3 id | true, no cycle | none |
| Description: "2469 sections in 86 roadmaps … 2421 editorial and 48 strengthened"; "91 READMEs and 15 `Suggested.lean` files" | the record file and the file list against `main` | 85 roadmap entries summing to 2421 (this roadmap: 25, editorial), 48 section entries, one in an 86th roadmap; 91 + 15 + the record = 107 files | true | none |

The rows of the previous review, of `a634f00`, stand for the untouched statements; the folder changed by no line.

- Changed passages: none in the folder (the diff since `a634f00` is empty); no section, target, source or Lean declaration added, so no table of supplier citations is owed.
- Pull request text, read sentence by sentence against the folder's change from the merge base: the title and the entry for this roadmap agree with the head (section counts, the moved 37a1 Check, the dropped `IsNewformOf`, the *In Tau Ceti:* line, the three renamed library references, the docstring sentence on Artin conductors). The narrowing of "EllipticCurves Layer 3" to §3.4 falls under the description's general sentence on citations.
- Library declarations opened at the pin: `WeierstrassCurve.IsNewformOf` and the four theorems (`AlgebraicGeometry/EllipticCurve/Modularity/Newform.lean`); `normCoeff_eq_sum_absNormFiber` (used in `NumberTheory/LFunctions/Hecke/Orthogonality.lean`); the files `Newforms/StrongMultiplicityOne/Basic.lean` and `EllipticCurve/LFunction/Basic.lean` exist.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and no error; no `set_option`, no sorry'd data; `metadata.toml` has `core = true`.
- Dependency check: `depcheck: 165 roadmaps, 1045 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Outside the folder: every file the pull request changes is a README or `Suggested.lean` of one of its own roadmap folders, or its fingerprint-change record. The 14 READMEs changed since `a634f00` alter no section this roadmap cites (AutomorphicGaloisRepresentations §§1.5, 3.10, 6.1, 6.4 keep their headings).
- Overlaps: one other open pull request changes this roadmap and the two merge cleanly; no cited id is dropped and none is defined only by an open revision; this pull request drops no id of this roadmap; no layer of the README at the merge base is removed or retitled.
- Filed text: none found.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AlgebraicModularFormsAndSerreWeights, EllipticCurveModularityTotallyReal; the change adds no object and nothing is owned twice.

Source independence: changed passages only: no passage of the folder changed, so 0 passages compared with 0 sources and none shared. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the modularity theorem for elliptic curves over ℚ with its equivalent forms (newform of level N_E, J₀ quotient, parametrisation, functional equation), as in Serre 1987 §4.6 and Darmon–Diamond–Taylor 2007 §3.6; existence is the `K=ℚ` case of EllipticCurveModularityTotallyReal §4.4. Rests on the README and that supplier's text.

Scope: mainstream mathematics — number theory; the pull request revises a roadmap on main and adds no section, target or source. The attachment relation and the newform formulation are Serre, Duke Math. J. 54 no. 1 (1987), §4.6 (journal and year read from the article's first page); no cited author is the pull request's author; the pinned Tau Ceti already has the predicate.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds the pull request's fingerprint-change record gives to this roadmap's units (25 sections, entered as editorial): no fingerprint report could be made for this head, which conflicts with `main` in PadicHodgeTheory and SchemeAndStackFoundations (not in this folder), and the kinds were not guessed.
- The description's count "Thirty-nine layers of more than 8,000 characters": it concerns the whole pull request; its list of divided layers shows forty "layer → sections" entries, and the lengths of the layers on `main` were not measured here.

## Source issues

- none

## For the human reviewers

- none
