# Review of GanGrossPrasadUnitaryGroups (pull request #4352 at 09a63da)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `9a637b9`. The change replaces "moment-map geometry" by "momentum map geometry" in one sentence of the downstream-consumers list; it alters no statement, locator, layer or Lean declaration, the sentence stays true, and the term now agrees with the consumer's and the symplectic supplier's text at this head. No finding; one small correction about untouched text on the same line, no format note. One point is left for a human: the pull request also edits a completed roadmap's README that no folder review covers.

## C01 — Untouched text: the consumer entry for QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups names a label "G8" and a section §7.4 that the consumer does not use

In `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/README.md`, the third bullet of "Downstream consumers" (line 1399, and "the microlocal G8 obligation" at the end of §2.7, line 410) points a reader to "G8" of the consumer. That roadmap's README at this head has no item with that label (its layers are Layer 0 to Layer 9, sections §k.n; the string "G8" does not occur in it), and it cites this roadmap for §§2.6, 2.7, 3.3, 4.2, 5.1a and 6.2 (its §4.5, §6.1, §6.3, §9.1 and its scope paragraph), never for §7.4. A reader following the pointer finds nothing, and the list of consumed sections is not the consumer's.

This is not part of the rename and does not block it. For a separate change: name the consumer's sections instead of "G8" (§4.5 for §§2.6, 2.7, 3.3, 5.1a; §§6.1 and 6.3 for §§6.2 and 2.7; §9.1 for §§2.6, 3.3, 4.2, 5.1a), and replace "§§4.2, 7.4" by "§4.2".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed sentence: this roadmap "does not supply … momentum map geometry" to the microlocal consumer | Occurrences of "moment"/"momentum" in this folder; owner of the notion at this head | Folder: 1 occurrence (line 1399), 0 in `Suggested.lean`; consumer Layer 5 "Stable Hamiltonian reduction for GGP pairs" takes momentum maps from SymplecticGeometry/HamiltonianReduction R1 (heading "smooth actions, momentum maps and equivariance") | True; term agrees with both | none |
| Rename is complete and uniform | Base line vs head line; "moment map"/"moment-map" in consumer and HamiltonianReduction READMEs at head | Base "moment-map geometry", head "momentum map geometry" (unhyphenated, as the description says); 0 and 0 remaining occurrences | Consistent | none |
| §2.6 multiplicity ≤ 1 (cited by the changed line), Check and Examples | U(2) standard restricted to U(1), bilinear pairing with weight k = −1, 0, 1 | std restricted = χ₁ ⊕ χ₀; invariants of (χ₁ ⊕ χ₀)⊗χ_k: dim 1, 1, 0 | Check and Examples agree; "≤ 1" not "= 1" | none |
| §2.7 adjacent integrability (cited), Checks | U(1) in U(2) with inverse weights; split GL₂×GL₁ with trivial representations | Integrand χ(t)χ⁻¹(t) = 1, I(1,1) = vol(U(1)) finite; ∫ over F× of 1 = ∞ | Checks true; temperedness needed | none |
| §4.2 factorization (cited) | Change of base vector f⁰ → f¹ with P(f¹) ≠ 0 | ℓ′_v = ℓ_v/ℓ_v(f¹_v); P(f¹)∏ℓ′_v(f_v) = P(f⁰)∏ℓ_v(f_v) since P(f¹) = P(f⁰)∏ℓ_v(f¹_v) | Formula self-consistent; needs §2.6 as listed | none |
| §7.4 coefficient 2^(−(r_n+r_(n+1))) (cited) | (r_n, r_(n+1)) = (1,1), (2,1); source's group order | 1/4, 1/8; bpcz Theorem 1.1.6.1 has the inverse order of S_Π = S_(Π_n)×S_(Π_(n+1)), equal to 4 for cuspidal Π (bpcz line 191–195) | Agrees | none |
| C01: consumer's use of this roadmap | Occurrences of "G8" and of this roadmap's §7.4 in the consumer's README at head | 0 and 0; cited sections there: §§2.6, 2.7, 3.3, 4.2, 5.1a, 6.2 | Pointer not resolvable | small correction (untouched text) |

- Previous review (of this folder when it was added, at `a73dc0c`): accepted with no finding, so nothing to carry over.
- Record against the merge base: 7 layers at base, 7 at head; 0 headings removed, added or retitled; 0 Lean declarations removed, added or restated. The folder is identical on current `main` and at the merge base, and a trial merge of the head with `main` is clean.
- Source locators checked against the text: 1 (bpcz Theorem 1.1.6.1, for the table). The diff adds or changes no locator; the README flags none as unverified; the seeded sample (§§1.2, 2.1a, 2.5, 3.1, 3.6, 3.7, 4.1, 4.3, 4.4, 5.1, 6.1, 6.1a, 6.4, 7.1, 7.3) falls in no changed or affected passage.
- Library declarations opened: 0 (`Suggested.lean` is unchanged and declares nothing: empty namespace, lines 59–61, single `import Mathlib`, no `sorry`, no `set_option`).
- Cross-roadmap citations resolved: the consumer's citations of this roadmap (its lines 683–688, 950, 978, 1292, 1382) and HamiltonianReduction R1 at this head; the resolver lists 0 unresolved citations and 0 unresolved Lean names for this README.
- Automatic checks, run again on this head: every counter 0 except changes outside the folder (21 files: 20 in the pull request's other roadmap folders and the SymplecticGeometry family index, 1 in `Completed/AnalyticToricGeometry/README.md`). Elaboration of `Suggested.lean`: exit 0, no diagnostic.
- Dependency check: `depcheck: 51 roadmaps, 257 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The changed line is in "Downstream consumers" and is no supplier citation; the consumer is later in the merge order (line 320 against 272).
- Pull request's text against the head: title and description read; 0 sentences wrong for this folder (it is listed among the renamed roadmaps; "written without a hyphen, also when used as a modifier" matches line 1399; no Lean identifier, section or supplier of this folder changes).
- Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII (main); nothing shared. Unitary relevant pairs, Bessel data and periods: owner GanGrossPrasadUnitaryGroups, imported by TwistedAutomorphicDescents (its lines 17, 59, 65, 73) and used by AutomorphicSpectralTheoryPartII (line 1545); the third names neither this roadmap nor a Bessel model. No other open pull request changes this roadmap; no cited id is dropped.
- Declared gaps: untouched (34 slugs); the acceptance is conditional on them as before.
- Source independence: changed passages only: 1 passage (two words) compared with 0 sources, since it cites none; none shared; largest share ggp, 54 of 236 locators, as counted in the previous review and not recounted; arrangement not compared, no layer added, removed or reordered.
- Research link: The roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture of Gan–Gross–Prasad (2009) with multiplicity one (Aizenbud–Gourevitch–Rallis–Schiffmann 2007, Sun–Zhu 2009) and Beuzart-Plessis's tempered theorem (2012, 2015), and the global period identity of Harris (2012) proved by Beuzart-Plessis–Liu–Zhang–Zhu (2019) and Beuzart-Plessis–Chaudouard–Zydor (2020); from the README's summary and sources.

## Not verifiable

- xue-bessel is waived and cited by its recorded locator only; no changed passage cites it.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders reports `Completed/AnalyticToricGeometry/README.md`; that one-word rename in a scope sentence ("symplectic momentum maps … are outside the roadmap") is the pull request's stated purpose, is named in its description, and is not a change this folder's review can ask its author to undo. It is passed to the human reviewers below.

## Source issues

- none

## For the human reviewers

- **Scope of the pull request.** `Completed/AnalyticToricGeometry/README.md` line 48 changes "symplectic moment maps" to "symplectic momentum maps". The description names it, but a completed roadmap has no folder review, so no AI review reads that line.
- **Terminology.** The description says the Lean identifiers (`IsMomentMap`, `momentCocycle`, …) keep "moment" until Tau Ceti renames them; whether prose and identifiers should differ in the meantime is a project decision. This folder has no such identifier.
- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
