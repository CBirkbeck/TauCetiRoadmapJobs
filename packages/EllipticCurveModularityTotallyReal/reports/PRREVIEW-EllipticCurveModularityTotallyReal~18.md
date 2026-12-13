# Review of EllipticCurveModularityTotallyReal (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 48 lines changed since `a873d03`: accepted, with no finding. The change to the README is three citation lines, which now name ModularCurves' sections by the ids their headings carry (§0.5; Layers 0.8, 3.2, 4.1–4.3 and 5.2); each resolves to the section that states what is used. There is one small correction (the pinned Tau Ceti already proves the §1.1 headline, which the README calls proved here and `Suggested.lean` still states with `sorry`) and one format note, neither blocking. Three questions are left to the humans who approve, as before.

## C01 — The pinned Tau Ceti proves the headline of §1.1, which the README says "is proved here" and `Suggested.lean` restates with `sorry`

An implementer who reads §1.1 or the Lean file takes the CM statement for open work, and the record of what the library contains is incomplete. At the pin, `TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.lean` has `IsCyclotomicExtension.isCMField` (for a totally real field `k`, a number field `K` with `IsCyclotomicExtension {n} k K` and `2 < n`, the field `K` is CM) and `IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield` (under the same hypotheses with `n ≠ 0`, `k⟮ζ + ζ⁻¹⟯.toSubfield = maximalRealSubfield K`). Their conjunction is `realCyclotomic_isCMField` word for word, `n ≠ 0` following from `2 < n`. I decided this by reading the two statements and their section variables; that module's object file is not built here, so it was not elaborated. The pin is the same as at `a873d03`, so this is not an effect of the change.

The smallest repair: keep the item of §1.1 with its statement and add after it the line `` *In Tau Ceti:* `IsCyclotomicExtension.isCMField`, `IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield`. ``; replace "the relative statement over an arbitrary totally real base is proved here" (line 168) and the matching clause of the Mathlib contract (line 1410) by a sentence saying that Tau Ceti has it; and take the sorried restatement out of `Suggested.lean` (line 58), its module docstring naming the two library declarations instead. The README's own name `realCyclotomic_isCMField` (lines 160, 1381, 1410) then becomes prose.

## N01 — Three untouched lines still write ModularCurves' former labels

The Dependencies of Layer 1 (line 556, "ModularCurves §0E") and the contract `From TauCetiRoadmap.ModularCurves` (lines 1450 and 1452, "§0E" and "Layers 3 and 5B") keep the labels that the two changed `*Needs:*` lines replaced. Both forms resolve, through the table of former labels in ModularCurves; one form throughout would spare a reader the lookup.

## Previous findings

- none — the previous report, of `a873d03`, has no finding, no small correction and no format note to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.2, descent of the twisted covers (cites ModularCurves §0.5) | cocycle `a_g = w^{e(g)}`, `w² = 1`, `e` a homomorphism to ℤ/2 | `a_{gh} = w^{e(g)+e(h)} = a_g a_h`, `w` defined over k so `g(a_h) = a_h`: a descent datum; projective curve with canonical bundle: effective by §0.5 | holds | none |
| §2.3, level structures at 5 and 15 (cites Layers 0.8, 3.2, 4.1–4.3, 5.2) | N = 5, 15; N = 2 as control | 5, 15 ≥ 3: Layer 5.2 applies, N = 2 excluded; `|GL₂(ℤ/15)| = 48·480 = 23040 = |GL₂(𝔽₃)|·|GL₂(𝔽₅)|`, the coprime splitting of Layer 0.8 | holds | none |
| §1.1 headline against the pin (C01) | k = ℚ, n = 3; n = 2; n = 4 | n = 3: `ζ + ζ⁻¹ = −1`, L = ℚ, M = ℚ(√−3) CM, real subfield ℚ; n = 2: M = k, not CM, excluded by `2 < n`; n = 4: `ζ + ζ⁻¹ = 0`, L = k, M = k(i) | true; the library's two theorems give it | C01 |

The rows for the statements the change does not touch stand as in the previous review, of `a873d03`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | ModularCurves §0.5 | yes, "0.5 Effective descent and spreading out" | yes: effective descent with cocycle and uniqueness | former label 0E, same section |
| §1.2 | EllipticCurveModularityImaginaryQuadratic §§1.1–1.3 | yes | yes: parameter open, principal function, covers with dihedral symmetry | unchanged citation |
| §1.2 | EllipticCurves Layer 5 | yes, "Layer 5: twists" | yes | unchanged citation |
| §1.2 | JacobianChallenge Layers D–F | yes | yes: Jacobian scheme, abelian varieties, Abel–Jacobi | unchanged citation |
| §2.3 | ModularCurves Layers 0.8, 3.2, 4.1–4.3, 5.2 | yes, all six headings | yes: full sets and coprime product decompositions (0.8), naive and Drinfeld level structures (3.2, 4.1–4.3), full ordered bases with fixed pairing for N ≥ 3 (5.2) | former labels 3 and 5B map to exactly these |
| §2.3 | EllipticCurveModularityImaginaryQuadratic §0.2 | yes | yes: `fixed_pairing_twist`, `fixed_pairing_twist_rational` both stated there | unchanged citation |
| §2.3 | ModularCurvesPartII §4.10 | yes | yes: `fixedPairingGeometricConnectedness` | unchanged citation |
| §2.3 | InverseGaloisAndArithmeticFundamentalGroups IG.2.4, IG.2.6, IG.2.7 | yes | yes: Hilbert irreducibility, full-group specialization, local conditions | unchanged citation |
| §2.3 | ArithmeticGaloisRepresentations §6.2 | yes, "6.2 Weil pairing and determinant" | yes | unchanged citation |
| Layer 2 Dependencies | the same ModularCurves, EllipticCurveModularityImaginaryQuadratic §0.2, ModularCurvesPartII §4.10 and IG.2 citations | yes | yes, as above | sentence re-wrapped with the new ids |

- Source locators checked against the text: 0; the change adds no locator and no sampled target's statement changed (the sampled targets 1.2 and 2.3 change only in a `*Needs:*` line).
- Library declarations opened at the pin: 3 (`IsCyclotomicExtension.isCMField`, `IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield` and the section variables they stand under, in `TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.lean`). The Tau Ceti pin is the same as at `a873d03`.
- Cross-roadmap citations resolved: the 10 rows above; besides, the headings of every supplier whose README changed since `a873d03` were compared: renamed headings occur only in AutomorphicGaloisRepresentationsPartII, EllipticCurves, EtaleCohomologyFoundations and HilbertModularForms, and the ids cited here (Layer AG2.P; Layers 4, 4.5a and 5; §0.11) are still headings there.
- Record against `main`: 4 layers, 0 removed or retitled; 1 heading added (the LocalGaloisDeformationRings contract); 0 Lean declarations changed. Against `main` the folder's change is the README alone; the status and progress files are `main`'s.
- Dependency check: `depcheck: 35 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with two `declaration uses sorry` warnings (lines 58 and 80) and nothing else; the change does not touch it. No file outside the pull request's own folders differs from `main`.
- Pull request text: the sentences of the description on this roadmap (GL2ModularityLifting §5.19 with alternative (b) stated in §2.2; §2.4 proving residual modularity mod 3 in parallel weight two; ComplexMultiplicationAndExplicitReciprocity §1.4) describe this head, which has no gap token; the three renumbered citations are `main`'s text and nothing in the description speaks of them.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared beyond the imports recorded in the scope (as in the previous review; the change adds no object). No cited id is dropped by an open pull request and this pull request drops none; the one open pull request whose head conflicts with this one does so in another folder; SmoothRepresentationsOfLocalGroups §SR.5.4, added by two open pull requests, is not cited here (the second to merge renumbers its addition and its citations).

Source independence: changed passages only; 0 passages compared, since the change to the roadmap's text is three citation lines of supplier section ids with no wording from a source; largest share LeHung26, 18 of 51 linked locators; contents not compared, since no layer is added, removed or reordered.

Research link: The endpoint extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to all totally real fields through the prime switch of Le Hung 2026 and OpenAI 2026, with the lifting theorems of Breuil–Diamond 2014 and Kisin 2009 and Wiles' 1988 ordinary families; over ℚ it recovers Breuil–Conrad–Diamond–Taylor 2001. Rests on the README and on LeHung26, FLHS15, Kisin09, Wiles88 as read.

## Not verifiable

- C01 was decided by reading the two library statements; the module that holds them has no object file here, so the one-line proof was not elaborated.
- Dieulefait–Freitas, Lemma 4.2, as FLHS15 quote it: not among the texts recorded for this roadmap; untouched by the change.

## Source issues

- none

## For the human reviewers

- Scope: the most cited source, LeHung26, is a discussion draft of 7 October 2026 whose Theorem 1.1 rests on OpenAI26, also an unrefereed 2026 preprint; its §3.4 takes the mod-five seed from FLHS15, Theorem 3, with no witness condition.
- Published theorem in question: alternative (b) of §2.2 adds a witness hypothesis to FLHS15, Theorem 2 at p = 5 (published), and its route lowers the level of the witness by an argument written in this roadmap, not taken from a source.
- Licence: OpenAI26 is read from a file in a public code repository; no licence is stated in the copy read.
