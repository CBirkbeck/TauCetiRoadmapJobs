# Review of AxKochenErshov (pull request #7234 at 82a9a7b)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `041b2c1`; this round reads the pull request's title and description against the head. Accepted: the folder is unchanged, and what the description says of it (the overview and Downstream consumers no longer call CiFieldsAndArtinsConjecture "planned" and name the sections it uses; the dependency on §§0.2, 5.3, 6.1, and 5.5 in a Check) agrees with `TauCetiRoadmap/AxKochenErshov/README.md` and with CiFieldsAndArtinsConjecture at this head. There is no finding; one small correction to the description and one carried format note, neither blocking. The main source (van den Dries's lectures) is still not legally readable, which is left to the human reviewers.

## C01 — The description's sentence "GaloisCharacterizationOfPadicallyClosedFields is still called planned there" holds for one of the two roadmaps it names

The paragraph "Other roadmaps touched" opens with "AxKochenErshov and PadicallyClosedFields", so "there" reads as both. `TauCetiRoadmap/AxKochenErshov/README.md` does not mention GaloisCharacterizationOfPadicallyClosedFields anywhere, and no line of it says "planned" any more; only `TauCetiRoadmap/PadicallyClosedFields/README.md` (overview, lines 32–33, and Downstream consumers, line 501) calls it planned. A reader checking the sentence against AxKochenErshov finds nothing. "… is still called planned in PadicallyClosedFields" would be right.

## N01 — Untouched text: `TauCetiRoadmap/AxKochenErshov/README.md`, section 3.1 (route, lines 249–253)

The route applies Hensel's lemma to `g(Y) = 1 + Y + Σ cᵢYⁱ`, which is not monic, while the henselian axiom of 0.1 and Mathlib's `HenselianLocalRing.is_henselian` (`Mathlib/RingTheory/Henselian.lean`) quantify over monic polynomials. The step is true (apply the axiom to the reversed polynomial `Yⁿ + Yⁿ⁻¹ + c₂Yⁿ⁻² + … + cₙ`, monic with simple residue root `−1`, and invert the unit root); a clause saying so would save an implementer the search. For a separate pull request.

## Previous findings

The previous review, of `041b2c1`, was an acceptance with no finding and no small correction. Its format note N01 (the route of 3.1) is in untouched text and is carried above.

## Supplier and consumer citations

The folder did not change since `041b2c1`, so no changed section cites another roadmap; the rows are the consumer citations the description relies on, read again at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| overview (lines 39–42) and Downstream consumers | CiFieldsAndArtinsConjecture, as a consumer | yes, in this pull request (§2.5, the Check of §1.3, "From AxKochenErshov") | yes: its `*Needs:*` line is "AxKochenErshov §§0.2, 5.3, 6.1", and 5.5 is used in the Check of §1.3, as the Downstream entry says | a consumer, no supplier edge |
| overview (lines 41–42) | LogicAndDefinabilityInNumberTheory, the asymptotic transfer | yes, on main, §1.5 | yes | named for context |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.3, first bullet, as CiFieldsAndArtinsConjecture §2.5 uses it | a model `V` of its theory `T` against `k((t))`; `ℚ_p` against `𝔽_p((t))` | `V`: residue field `k` of characteristic `0`, value group a `ℤ`-group, so `≡ ℤ`; `k((t))`: `k`, `ℤ`; hence `V ≡ k((t))`. `ℚ_p`, `𝔽_p((t))`: same `𝔽_p`, `ℤ`, but `p ≠ 0` against `p = 0` | used inside its hypothesis; equicharacteristic `0` excludes the second pair, as it must | none |
| 6.1, first bullet, as §2.5 and the description cite it | `ℚ₅` against `β₃`; `ℚ_p(√p)` against `β_p` | `3` is a unit of `ℤ₅` and the residue field has 5 elements: `β₃` fails; `v(p) = 2·v(√p)`, so `p` does not generate the maximal ideal: `β_p` fails | the four conditions are `T₀` with `β_p`; both non-examples excluded | none |
| 5.5, as the Check of CiFieldsAndArtinsConjecture §1.3 cites it | `k = 𝔽̄_p` (perfect, characteristic `p`); `k = 𝔽_p` | completion of the maximal unramified extension of `ℚ_p` has ring `W(𝔽̄_p)`; `W(𝔽_p) = ℤ_p`, residue field not algebraically closed | hypothesis "perfect of characteristic `p`" covers the use | none |

The rows for untouched statements stand as in the previous review, of `041b2c1`.

- Source locators checked against the text: 0; nothing changed in the folder.
- Library declarations opened at the pin: none new; the description names none for this folder.
- Cross-roadmap citations resolved: 2 (table above); sections 0.2, 5.3, 5.5 and 6.1 of this README read against CiFieldsAndArtinsConjecture's contract "From AxKochenErshov" at this head; each states what the contract says.
- Record: the README at the merge base and at the head have the same 7 layers, headings and Lean declarations; the folder's change against the base is 5 lines in, 5 out (the overview sentence and the Downstream consumers entry).
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning (11 declarations); no `set_option`. The file is unchanged since `2644f16`.
- Changes outside the folder: only the pull request's other two roadmap folders (CiFieldsAndArtinsConjecture, PadicallyClosedFields).
- Pull request text read against the head, for this folder: the title names the roadmap added and the description states that AxKochenErshov is revised (two passages, no section, target or declaration removed or renumbered, no supplier added or dropped); "all on main" holds for AxKochenErshov; one sentence imprecise (C01).

Overlap check: read PadicallyClosedFields, SaturationAndQuantifierElimination, DefectOfValuedFields and CiFieldsAndArtinsConjecture; nothing changed in the folder, so nothing new is shared; CiFieldsAndArtinsConjecture names AxKochenErshov as owner of `valLang`, the residue-field interpretation, AKE in residue characteristic `0` and the axiomatization and decidability of `Th(ℚ_p)`, as this README does.

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change), none shared; largest share van den Dries 2014, about 71 of 86 locators, its text and table of contents not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the theorems of Ax–Kochen (1965–66) and Ershov (1965) on henselian valued fields and `ℚ_p`, and of Basarab (1978) for finite ramification; Ax–Kochen's work on Artin's conjecture, planned in CiFieldsAndArtinsConjecture, uses them. Rests on the README's references and its Downstream consumers.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are stated in Ax–Kochen (Amer. J. Math. 87, 1965; Ann. of Math. 83, 1966), Ershov (Algebra i Logika 4, 1965) and van den Dries (Springer LNM 2111, 2014); venues as the README's references give them, not re-read at the publishers.

## Not verifiable

- van den Dries 2014 (the locators of 0.2, 5.3 and 5.5): paywalled at the earlier reviews and not asked for again; the sampled targets all lie in untouched text.
- Ax–Kochen II, Ershov 1965 (the locators of 6.1): not read this round; untouched text.
- The description's paragraphs on sources read, existing owners and the other two folders: outside this folder's review, checked in theirs.

## Source issues

- none

## For the human reviewers

- **Not tested.** van den Dries 2014 carries about 71 of 86 locators of the README and could not be read legally; wording and arrangement were not compared with it. The change under review adds no locator and no layer.
