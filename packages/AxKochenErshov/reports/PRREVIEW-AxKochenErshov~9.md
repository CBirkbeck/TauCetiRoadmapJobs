# Review of AxKochenErshov (pull request #7234 at d21e07f)
**Verdict:** accepted

**Summary.** An incremental re-review of 1 changed line since `82a9a7b`: `TauCetiRoadmap/AxKochenErshov/metadata.toml` gained `core = true` (it came with the merge of main), and the pull request added its fingerprint-change record. Accepted: the key is right for a roadmap in logic, the record's kind `editorial` is right for all 31 units, and the README and `Suggested.lean` are unchanged. There is no finding; one small correction to the description, which the merge of main has made out of date, and one carried format note, neither blocking. The main source (van den Dries's lectures) is still not legally readable, which is left to the human reviewers.

## C01 — Two passages of the description describe the state before GaloisCharacterizationOfPadicallyClosedFields reached main

"GaloisCharacterizationOfPadicallyClosedFields is still called planned there" is false at this head for both roadmaps it refers to: `TauCetiRoadmap/AxKochenErshov/README.md` never mentions that roadmap, and `TauCetiRoadmap/PadicallyClosedFields/README.md` (overview, lines 32–33, and Downstream consumers, line 501) now names it as an existing roadmap, with no "planned" left in either file. The paragraph "Merge order with #7245" speaks of a merge still to come ("Whichever of the two merges second will be rebased on the first"), while GaloisCharacterizationOfPadicallyClosedFields is on main and this branch has merged it. A reader would look for a pending rebase that is already done.

Delete the sentence, and replace the paragraph by one line such as "GaloisCharacterizationOfPadicallyClosedFields is on main and merged into this branch; neither README calls it or CiFieldsAndArtinsConjecture planned."

## N01 — Untouched text: `TauCetiRoadmap/AxKochenErshov/README.md`, section 3.1 (route, lines 249–253)

The route applies Hensel's lemma to `g(Y) = 1 + Y + Σ cᵢYⁱ`, which is not monic, while the henselian axiom of 0.1 and Mathlib's `HenselianLocalRing.is_henselian` (`Mathlib/RingTheory/Henselian.lean`) quantify over monic polynomials. The step is true (apply the axiom to the reversed polynomial `Yⁿ + Yⁿ⁻¹ + c₂Yⁿ⁻² + … + cₙ`, monic with simple residue root `−1`, and invert the unit root); a clause saying so would save an implementer the search. For a separate pull request.

## Previous findings

The previous review, of `82a9a7b`, was an acceptance with no finding. Its small correction C01 (the description's "still called planned there") is not repaired and is now false for both roadmaps: written again as C01 above. Its format note N01 is in untouched text and is carried above.

## Supplier and consumer citations

No changed section cites another roadmap (the change is one line of `metadata.toml`); the rows are the consumer citations of the passages this pull request changes against main, read again at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| overview (lines 39–42) and Downstream consumers (lines 532–533) | CiFieldsAndArtinsConjecture, as a consumer | yes, in this pull request (§2.5, the Check of §1.3, "From AxKochenErshov") | yes: its `*Needs:*` line is "AxKochenErshov §§0.2, 5.3, 6.1", and §5.5 is used in the Check of §1.3 | a consumer, no supplier edge |
| overview (lines 41–42) | LogicAndDefinabilityInNumberTheory, the asymptotic transfer | yes, on main, §1.5 | yes | named for context |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.3, first bullet, which the changed overview sentence names ("the residue characteristic `0` theorem") | `ℂ((t))` against `ℂ((s))((t))` with its rank-2 valuation | residue fields `ℂ`, `ℂ`; value groups `ℤ` and `ℤ×ℤ` (lexicographic): `Γ/2Γ` has 2 and 4 elements, so `Γ ≢ Γ'`; square classes `K^×/K^×²`: 2 and 4, so `K ≢ K'` | both sides fail together, as the equivalence requires | none |
| 6.1, which the changed Downstream entry names (the axioms of `Th(ℚ_p)`) | `ℚ₂` against `ℚ₃`; `ℚ₃` against `ℚ₃(√3)` | residue fields of 2 and 3 elements: `β₂` holds in the first only; `v(3) = 2·v(√3)`, so `3` does not generate the maximal ideal of the second: `β₃` fails there | `T₀` with `β_p` separates each pair | none |
| `metadata.toml`, `core = true` | the topic `math.LO`; what the roadmap builds | model theory of henselian valued fields: logic and algebra, both core areas | the key is right | none |

The rows for untouched statements stand as in the previous review, of `82a9a7b`.

- Source locators checked against the text: 0; the README and `Suggested.lean` are unchanged, so no sampled target lies in a changed passage.
- Library declarations opened at the pin: none new.
- Cross-roadmap citations resolved: 2 (table above); §§0.2, 5.3, 5.5 and 6.1 of this README read against CiFieldsAndArtinsConjecture §2.5 and its contract "From AxKochenErshov" at this head.
- Fingerprint record `goals/fingerprint-changes/AxKochenErshov-16a982cb.toml`: one entry for this roadmap, `editorial`, 31 units. The folder's change against main is the overview sentence (lines 39–42) and the Downstream consumers entry (lines 532–533); no hypothesis, conclusion, `*Needs:*` line or id changes, so `editorial` is right for every unit; the repository's check reads the record as written.
- Record: the README at the merge base and at the head have the same 7 layers, headings and Lean declarations (10 lines changed, 5 in, 5 out).
- Dependency check: `depcheck: 68 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 8c9484b1fba1`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 11 `sorry` warnings, nothing else; no `set_option`.
- Changes outside the folder: only the pull request's other two roadmap folders and its fingerprint-change record. Pull request text read against the head, for this folder: the dependency sentence (§§0.2, 5.3, 6.1, and 5.5 in a Check; on main) holds; two passages are out of date (C01).

Overlap check: read PadicallyClosedFields, SaturationAndQuantifierElimination, GaloisCharacterizationOfPadicallyClosedFields and DefectOfValuedFields; the README did not change, so nothing new is shared; CiFieldsAndArtinsConjecture names AxKochenErshov as owner of `valLang`, the residue-field interpretation, AKE in residue characteristic `0` and the axiomatization of `Th(ℚ_p)`, as this README does.

Source independence: changed passages only: 0 passages compared with 0 sources (the change is a metadata key), none shared; largest share van den Dries 2014, about 71 of 86 locators, its text and table of contents not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the theorems of Ax–Kochen (1965–66) and Ershov (1965) on henselian valued fields and `ℚ_p`, and of Basarab (1978) for finite ramification; Ax–Kochen's work on Artin's conjecture, planned in CiFieldsAndArtinsConjecture, uses them. Rests on the README's references and its Downstream consumers.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are stated in Ax–Kochen (Amer. J. Math. 87, 1965; Ann. of Math. 83, 1966), Ershov (Algebra i Logika 4, 1965) and van den Dries (Springer LNM 2111, 2014); venues as the README's references give them, not re-read at the publishers.

## Filed text

Filed text: none found.

## Not verifiable

- van den Dries 2014 (the locators of 0.2, 5.3 and 5.5): paywalled at the earlier reviews and not asked for again; the sampled targets all lie in untouched text.
- Ax–Kochen II, Ershov 1965 (the locators of 6.1): not read this round; untouched text.
- The description's paragraphs on sources read, existing owners and the other two folders: outside this folder's review, checked in theirs.

## Source issues

- none

## For the human reviewers

- **Not tested.** van den Dries 2014 carries about 71 of 86 locators of the README and could not be read legally; wording and arrangement were not compared with it. The change under review adds no locator and no layer.
