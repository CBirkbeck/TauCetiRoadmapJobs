# Review of AxKochenErshov (pull request #7234 at 041b2c1)
**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `2644f16`. Accepted: the one changed sentence of `TauCetiRoadmap/AxKochenErshov/README.md` (the overview now says CiFieldsAndArtinsConjecture uses "the axioms of `Th(ℚ_p)`" where it said "the decidable theory of `ℚ_p`") agrees with what CiFieldsAndArtinsConjecture §2.5 at this head takes from 6.1, namely the axiomatization and no longer the decidability. There is no finding and no small correction; one format note on untouched text is carried and does not block. The main source (van den Dries's lectures) is still not legally readable, which is left to the human reviewers.

## N01 — Untouched text: `TauCetiRoadmap/AxKochenErshov/README.md`, section 3.1 (route, lines 249–253)

The route applies Hensel's lemma to `g(Y) = 1 + Y + Σ cᵢYⁱ`, which is not monic, while the henselian axiom of 0.1 and Mathlib's `HenselianLocalRing.is_henselian` (`Mathlib/RingTheory/Henselian.lean`) quantify over monic polynomials. The step is true (apply the axiom to the reversed polynomial `Yⁿ + Yⁿ⁻¹ + c₂Yⁿ⁻² + … + cₙ`, monic with simple residue root `−1`, and invert the unit root); a clause saying so would save an implementer the search. For a separate pull request.

## Previous findings

The previous review, of `2644f16`, was an acceptance with no finding and no small correction. Its format note N01 (the route of 3.1) is in untouched text and is carried above.

## Supplier and consumer citations of the changed passage

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| overview (lines 39–42) | CiFieldsAndArtinsConjecture, as a consumer | yes, in this pull request (its overview, §2.5 and "From AxKochenErshov") | yes: §2.5 uses 5.3 (residue characteristic `0`) and the first bullet of 6.1 (the axioms of `Th(ℚ_p)`); its `*Needs:*` line no longer lists SaturationAndQuantifierElimination §4.3 | a consumer, no supplier edge |
| overview (lines 41–42) | LogicAndDefinabilityInNumberTheory, the asymptotic transfer | yes, on main, §1.5 | yes | named for context |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Overview: CiFieldsAndArtinsConjecture uses "the axioms of `Th(ℚ_p)`" | its §2.5 at this head: `T₀` (henselian, `ℤ`-group) with `β_p` (`p ≠ 0`, residue field of `p` elements, `p` generates the maximal ideal) | `p ≠ 0` with residue characteristic `p` gives characteristic `0`; `p` a generator is "unramified"; `ℤ`-group ≡ `ℤ` (SaturationAndQuantifierElimination §3.3): the four conditions of 6.1, first bullet | sentence true; decidability bullet of 6.1 no longer used there | none |
| 6.1, first bullet, as the changed sentence cites it | `ℚ₅` against `β₃`; `ℚ_p(√p)` against `β_p` | `3` is a unit of `ℤ₅`, residue field has 5 elements: `β₃` fails; `v(p) = 2·v(√p)`, so `p` does not generate: `β_p` fails | axioms separate `ℚ_p` from both; agrees with the Check of Layer 6 | none |

The rows for untouched statements stand as in the previous review, of `2644f16`.

- Source locators checked against the text: 0; the change adds none.
- Library declarations opened at the pin: none new; the change names no declaration.
- Cross-roadmap citations resolved: 2 (table above), with CiFieldsAndArtinsConjecture §2.5, its `*Needs:*` line "AxKochenErshov §§0.2, 5.3, 6.1; SaturationAndQuantifierElimination §§3.3, 4.2" and its contract "From AxKochenErshov" read at this head; the Downstream consumers entry (0.2, 5.3, 6.1, and 5.5 in the Check of its §1.3) still holds.
- Record: the README at the merge base and at the head have the same 7 layers, headings and Lean declarations.
- Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning (11 declarations); no `set_option`. The file is unchanged since `2644f16`.
- Changes outside the folder: only the pull request's other two roadmap folders (CiFieldsAndArtinsConjecture, PadicallyClosedFields).
- Pull request text read against the head: the title and the paragraphs "Other roadmaps touched" and "Dependencies" describe this folder's change correctly; nothing contradicted.

Overlap check: read PadicallyClosedFields, SaturationAndQuantifierElimination, DefectOfValuedFields and CiFieldsAndArtinsConjecture; the change adds no object, so nothing new is shared; CiFieldsAndArtinsConjecture names AxKochenErshov as owner of `valLang`, the residue-field interpretation, AKE in residue characteristic `0` and the axiomatization and decidability of `Th(ℚ_p)`, as this README does.

Source independence: changed passages only: 1 passage compared with 0 sources (it cites none and describes another roadmap's use of this one), none shared; largest share van den Dries 2014, about 71 of 86 locators, its text and table of contents not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the theorems of Ax–Kochen (1965–66) and Ershov (1965) on henselian valued fields and `ℚ_p`, and of Basarab (1978) for finite ramification; Ax–Kochen's work on Artin's conjecture, planned in CiFieldsAndArtinsConjecture, uses them. Rests on the README's references and its Downstream consumers.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are stated in Ax–Kochen (Amer. J. Math. 87, 1965; Ann. of Math. 83, 1966), Ershov (Algebra i Logika 4, 1965) and van den Dries (Springer LNM 2111, 2014); venues as the README's references give them, not re-read at the publishers.

## Not verifiable

- van den Dries 2014 (the locators of 0.2, 5.3 and 5.5): paywalled at the previous review and not asked for again; the sampled targets all lie in untouched text.
- Ax–Kochen II, Ershov 1965 (the locators of 6.1): not read this round; untouched text.

## Source issues

- none

## For the human reviewers

- **Not tested.** van den Dries 2014 carries about 71 of 86 locators of the README and could not be read legally; wording and arrangement were not compared with it. The change under review adds no locator and no layer.
