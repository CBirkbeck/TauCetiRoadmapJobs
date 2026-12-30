# Review of EllipticCurveModularity (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines changed since `5ec944d`: all of them are in the generated `STATUS.md` and `PROGRESS.md`, brought in by a merge of `main`, and the head's copies equal `main`'s; `README.md` and `Suggested.lean` did not change. The previous review had no finding and none arises here; the description's counts for the fingerprint record were updated and agree with the record at this head. Four format notes are carried, none blocking, and nothing is left for the human reviewers to decide.

## N01 — The attachment headlines keep the prefix `IsNewformOf.` in the roadmap's namespace

`IsNewformOf.coeff_int`, `IsNewformOf.localPolynomial_eq`, `IsNewformOf.coeff_eq` and `IsNewformOf.exists_entire_completed_LSeries` are `TauCetiRoadmap.EllipticCurveModularity.IsNewformOf.*`, while their hypothesis is a `WeierstrassCurve.IsNewformOf`, so `h.coeff_int` does not resolve; the README still writes `IsNewformOf E F` (line 465) for the predicate the *In Tau Ceti:* line of §R29.3.2 names in full. A clause at line 465 saying that this is Tau Ceti's `WeierstrassCurve.IsNewformOf` would do.

## N02 — Untouched text: three links into ModularForms point at headings that no longer exist

README lines 492, 583 and 1388: the anchors `#layer-5-strong-multiplicity-one-and-the-eigenform-characterization`, `#layer-8g-galois-stability-the-character-field-and-rationality` and `#layer-7-l-functions` match no ModularForms heading (its Layers 5 and 7 are "cross-level strong multiplicity one" and "sharp L-series convergence", and its former Layer 8G is §8.2).

## N03 — Untouched text: "Scope and ownership" names a consumer that is not a roadmap

README line 1622, "EllipticCurves Layer 7 and RankZeroOneBSD": the roadmap on `main` is RankZeroOneBSDPartII.

## N04 — The Dependencies of Layer R29.4 do not list the same suppliers as its sections

The paragraph (line 883) lists ArithmeticGaloisRepresentations §§3.1–3.6, ModularCurvesPartII §§16.3–16.6 and FaltingsFinitenessAndIsogenyTheorems §R28.4.7, where the sections name only §3.3, §16.3 and §§R28.4.5–R28.4.6; and it omits EllipticCurves Layers 4 and 4.5a, EllipticCurves §8.4 and ModularForms Layer 4, which §§R29.4.2 and R29.4.4 need. The paragraph would read as the union of the four sections' lines.

## Previous findings

The previous report had no finding (R) and no small correction; its format notes are accounted for here.

- N01 (previous) — not repaired: the four theorems keep the prefix (`Suggested.lean` lines 100, 107, 113, 135); carried as N01.
- N02 (previous) — not repaired: the three anchors stand at README lines 492, 583 and 1388; carried as N02.
- N03 (previous) — not repaired: "consumers include EllipticCurves Layer 7 and RankZeroOneBSD" (line 1622); carried as N03.
- N04 (previous) — not repaired: "*Needs:* §§R29.3.2 and R29.3.4 (attachment and rationality); ArithmeticGaloisRepresentations …" (line 883); carried as N04.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §R29.1.1, `ℤ → End_ℚ(E)` bijective (cited by the merged status text as partly realised) | `y² = x³ − x` with `[i](x, y) = (−x, iy)`; `[n]` | `[i]*(dx/y) = d(−x)/(iy) = i·dx/y`, scalar `i ∉ ℚ`, so `[i]` is not ℚ-defined; `[n]*ω = nω`; `ℚ ∩ ℤ̄ = ℤ` | consistent; CM curve is no counterexample | none |
| §R29.1.1 owes no *In Tau Ceti:* line at this pin | search of the pinned Tau Ceti for `rat_intCastRingHom_bijective`, `LFunction_eq_eulerProduct_padic` | 0 occurrences of either in the pinned sources | the pin predates them; nothing to name | none |
| Description: "2470 sections in 86 roadmaps … 2422 editorial and 48 strengthened" | the record file at this head | 85 roadmap entries, all editorial, summing to 2422 (this roadmap: 25); 48 section entries, one in an 86th roadmap; 2422 + 48 = 2470 | true | none |

The rows of the previous review, of `5ec944d`, stand for the untouched statements; the diff changes no statement.

- Changed passages: `STATUS.md` (35 lines) and `PROGRESS.md` (7 lines), both generated and identical to `main`'s copies at this head; the folder's difference from `main` is `README.md` and `Suggested.lean` alone, as at `5ec944d`. No section, target, source or Lean declaration added, so no table of supplier citations is owed and no seeded-sample target falls in the change.
- Suppliers changed by the merge and cited here (AbelianSchemesAndArithmeticModuli, AlgebraicModularFormsAndSerreWeights, AutomorphicGaloisRepresentations, ModularCurves, ModularForms): 17 cited ids resolved at this head (A0.2, A1.6, A4.1, A6.5; 1.5, 3.10, 6.1, 6.2, 6.4; Layers 4, 5, 10C and §8.2; ModularCurves 1.3; 6.1, 6.2, 7.5), all present with their subjects.
- Pull request text: title and this roadmap's entry read against the head; every sentence agrees (section counts, the moved 37a1 Check, the dropped `IsNewformOf`, the *In Tau Ceti:* line, the renamed library references), and the record counts are as computed above.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and no error; no `set_option`, no sorry'd data; `metadata.toml` has `core = true`.
- Dependency check: `depcheck: 168 roadmaps, 1168 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Outside the folder: the 107 files the pull request changes are 91 READMEs and 15 `Suggested.lean` files of its own roadmap folders and its fingerprint-change record.
- Overlaps: one other open pull request changes this roadmap and the two merge cleanly; no cited id is dropped and none is defined only by an open revision; this pull request drops no id of this roadmap; no layer of the README at the merge base is removed or retitled.
- Filed text: none found.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AlgebraicModularFormsAndSerreWeights, EllipticCurveModularityTotallyReal; the change adds no object and nothing is owned twice.

Source independence: changed passages only: the changed passages are generated status text citing no source, so 0 passages compared with 0 sources and none shared. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the modularity theorem for elliptic curves over ℚ with its equivalent forms (newform of level N_E, J₀ quotient, parametrisation, functional equation), as in Serre 1987 §4.6 and Darmon–Diamond–Taylor 2007 §3.6; existence is the `K=ℚ` case of EllipticCurveModularityTotallyReal §4.4. Rests on the README and that supplier's text.

Scope: mainstream mathematics — number theory; the pull request revises a roadmap on main and adds no section, target or source. The attachment relation and the newform formulation are Serre, Duke Math. J. 54 no. 1 (1987), §4.6 (journal and year read from the article's first page); no cited author is the pull request's author; the pinned Tau Ceti already has the predicate.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds the pull request's fingerprint-change record gives to this roadmap's units (25 sections, entered as editorial): no fingerprint report could be made for this head, and the kinds were not guessed.
- The description's count "Thirty-nine layers of more than 8,000 characters": it concerns the whole pull request, and the lengths of the layers on `main` were not measured here.

## Source issues

- none

## For the human reviewers

- none
