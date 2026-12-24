# Review of EtaleDualityAndPerverseSheaves (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `b25317f`. The one changed sentence, in the Checks of §6.5, narrows the consumer citation of AutomorphicGaloisRepresentationsPartII from the layer AG2.1a to its section §AG2.1a.6; that section exists on `main`, is the contracting Hecke-correspondence trace formula, and applies §6.5's formula as the sentence says. No statement, heading, layer or Lean declaration changes, the Lean file elaborates, and the dependency and section checks are clean. Accepted with no finding; two format notes, none blocking, and nothing is left for a human to decide.

## N01 — The label `contracting-hecke-trace-formula` after §AG2.1a.6 matches nothing in AutomorphicGaloisRepresentationsPartII

In the consumer bullet of §6.5 (README line 7019) the id §AG2.1a.6 now resolves to a heading, but the slug after it is no heading, anchor or target name of that README, whose heading reads "Contracting Hecke-correspondence trace formula". The slug could go, or be replaced by the heading's words.

## N02 — The same bullet stands under **Checks.** but checks nothing

It says which roadmaps use the formula. It would sit better in the prose of §6.5 or under `## Downstream consumers`.

## Previous findings

The previous report, of `70f8b4d`, raised no finding (P1 or P2). Its other remarks at this head:

- N01 (the slug after §AG2.1a.6) — not repaired: "§AG2.1a.6 / contracting-hecke-trace-formula" stands at line 7019; carried as N01.
- N02 (a consumer note under **Checks.**) — not repaired; carried as N02.
- N03 (§8.2 names the two library definitions without namespace) — repaired: the bullets that define `χ` and `Δ` say `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta` (lines 7740, 7744), and §8.2 carries *In Tau Ceti:* lines (lines 7750, 7802). This is `main`'s text, taken by merging it.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.5, Check beside the changed sentence: identity correspondence gives Grothendieck–Lefschetz for all `n ≥ 1` | `X₀ = P¹`, `F = Λ`; `X₀ = Spec 𝔽_q` | `Tr(Frⁿ ∣ RΓ) = 1 + qⁿ`, `#P¹(𝔽_{qⁿ}) = qⁿ + 1`; `1` and `1` | agree; `c₂ = id` is étale so `ram = 1` and `qⁿ > 1` for `n ≥ 1` | none |
| §6.5, changed sentence: §AG2.1a.6 applies the formula with `U = X` on smooth proper special fibres | AutomorphicGaloisRepresentationsPartII §AG2.1a.6 as on `main` | it asks for smooth proper special fibres, `c₁` proper, `c₂` quasi-finite, a bound `ram(c₂)` and `q^r` above it, then applies §6.5's `fujiwaraVarshavskyTraceFormula` | matches §6.5's hypotheses with `X ∖ U = ∅` (the vanishing of `F` there is vacuous) | none |
| §6.5 hypotheses against the cited use, degenerate `U = X` | `X` proper, `U = X` | `RΓ_c(X, F) = RΓ(X, F)`; no boundary components, every fixed component meets `c₂⁻¹(U)` and is a point for `qⁿ > ram` | consistent with the statement | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.5 (Checks, consumer sentence) | AutomorphicGaloisRepresentationsPartII §AG2.1a.6 | yes (`main`, heading "AG2.1a.6 Contracting Hecke-correspondence trace formula"; that folder is unchanged by this pull request) | yes: it applies §6.5's formula to Hecke and coefficient correspondences on compact PEL/Kuga-power special fibres with a common Frobenius bound | a consumer, not a supplier: §6.5's *Needs:* line is `§6.3; §6.2; §6.1` and is unchanged; §AG2.1a.7 there needs this roadmap's §§6.1–6.5, so the direction is one way |
| §6.5 (contracting local terms, *Needs:* line; untouched) | GL2AutomorphicRepresentationsAndTransfer §R17.6.3b | yes (`main`, heading "R17.6.3b Contracting correspondences and local terms") | yes: for a correspondence contracting near a closed `Z` on a neighbourhood of `Fix(c)` it proves `Tr_β(u) = Tr_β(u|_Z)` and equality of integrated local terms for proper `β`, nonreduced fixed schemes included | the curve case that §6.5's general statement adapts; the line is unchanged by this pull request |
| §6.5 (compact-support Frobenius trace formula, *Needs:* line; untouched) | InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T2–IG.0.T4 | yes (`main`, headings "IG.0.T2 Finite-coefficient Grothendieck–Lefschetz", "IG.0.T3 Rational constructible trace formula for all powers", "IG.0.T4 Constant-sheaf point count for every finite extension") | yes: separated finite type `X/k`, `k` finite, every `r ≥ 1`, descended finite, rational and constant coefficients, with compact support; these are the ranges §6.5 says its Weil-descent extension agrees with | the line is unchanged by this pull request |
| §6.5 (compact-support Frobenius trace formula, *Needs:* line; untouched) | EtaleCohomologyFoundations §§G.1–G.3, F.10.1–F.10.3 | yes (`main`, headings G.1, G.2, G.3, F.10.1, F.10.2, F.10.2b, F.10.3) | yes: Nagata compactification of a separated finite-type map over a qcqs base and common refinements (the compactification over `𝔽_q`), rational-point fixed points, geometric Frobenius on cohomology, perfect-complex traces | the line is unchanged by this pull request; the Check's §§F.10.2–F.10.2b lies inside this range |

- Source locators checked against the text: 0 in the changed passage, which cites no source. The README flags no locator as unverified. Seeded sample: none of the 15 targets holds changed or affected text.
- Cross-roadmap citations resolved: 4 (the table above: the changed sentence and the three supplier citations of §6.5's *Needs:* lines), against `main` at the merge base and at this head.
- Record: against the merge base 0 headings, 0 layers and 0 Lean declarations are removed, added or retitled; the README's 9 layers keep their ids and titles.
- Elaboration of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/Suggested.lean` with `lake env lean`: 2 `sorry` warnings (the two theorems), no error; no `set_option`, no sorried data. The two "lost binder" leads are the universe-annotated `Category` instance, which is present in both elaborated types. The file is unchanged by this pull request.
- Dependency check: `depcheck: 113 roadmaps, 520 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed; the bare `import Mathlib` is form and not raised.
- The pull request's text: "Citations elsewhere of a single section's title or object name that section" covers this folder's one line; "Against `main` this pull request changes 91 READMEs" matches the diff (91). The description's shared-folder block names the two other open pull requests that change this folder and states that whichever merges second is rebased.
- Downstream use: not repeated; this is a review of a change that alters no statement.
- Filed text: none found.

Overlap check: read EtaleCohomologyFoundations, LefschetzPencilsAndVanishingCycles, FourierDeligneTransform (scope sections, on `main`) and, for the changed sentence, AutomorphicGaloisRepresentationsPartII; nothing shared. The change moves no ownership: the trace formula is §6.5's and §AG2.1a.6 applies it by name.

Source independence: changed passages only. 1 passage (the consumer sentence of §6.5) compared with 1 source (Varshavsky-LV-2007 §2.3); none shared: it is a citation of a roadmap section. Largest share of locators: [BBD-1982], as in the earlier reviews; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: §6.5's Fujiwara–Varshavsky formula (Varshavsky 2007, Theorem 2.3.2, generalising Fujiwara's proof of Deligne's conjecture) is what AutomorphicGaloisRepresentationsPartII §AG2.1a.6 and EndoscopicTransferAndUnitaryTraceComparison §7.10a apply to PEL and Igusa Hecke correspondences. Rests on the README and those consumers' text.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more. Headlines rest on Beilinson–Bernstein–Deligne, Astérisque 100 (SMF, 1982), and Varshavsky, Geom. Funct. Anal. 17 (2007); venues as the README's reference list gives them, not re-verified at the publishers in this round.

## Filed text

Filed text: none found.

## Not verifiable

- The kind the pull request's fingerprint-change record gives this roadmap: the worker's fingerprint report could not be made at this head, so the record was not checked against a computed change.

## Source issues

- none

## For the human reviewers

- none
