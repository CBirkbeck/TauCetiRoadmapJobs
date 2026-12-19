# Review of AxKochenErshov (pull request #7234 at 2644f16)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `328cbd6`. Accepted: the change rewrites two passages of `TauCetiRoadmap/AxKochenErshov/README.md` (the overview's sentence on CiFieldsAndArtinsConjecture and that roadmap's entry under Downstream consumers), adds no section, target, source or Lean declaration, and both passages agree with what CiFieldsAndArtinsConjecture at this head takes from sections 0.2, 5.3, 5.5 and 6.1. There is no finding and no small correction; one format note concerns untouched text and does not block. The main source (van den Dries's lectures) is still not legally readable, which is left to the human reviewers.

## N01 — Untouched text: `TauCetiRoadmap/AxKochenErshov/README.md`, section 3.1 (route, lines 249–253)

The route applies Hensel's lemma to `g(Y) = 1 + Y + Σ cᵢYⁱ`, which is not monic, while the henselian axiom of 0.1 and Mathlib's `HenselianLocalRing.is_henselian` (`Mathlib/RingTheory/Henselian.lean`) quantify over monic polynomials. The step is true (apply the axiom to the reversed polynomial `Yⁿ + Yⁿ⁻¹ + c₂Yⁿ⁻² + … + cₙ`, monic with simple residue root `−1`, and invert the unit root); a clause saying so would save an implementer the search. For a separate pull request.

## Previous findings

The previous review on the board read another pull request (the one that added this roadmap) and was an acceptance with no finding. Its small correction concerned that pull request's description and does not apply here. Its format note on the route of 3.1 stands in untouched text (N01 above); its format note on the numbering of Kuhlmann's example (References, "Example 4.16 (p. 434)") is in untouched text and was not rechecked this round.

## Supplier and consumer citations of the changed passages

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| overview (lines 39–42) | CiFieldsAndArtinsConjecture, as a consumer | yes, in this pull request (its overview, §2.5 and "From AxKochenErshov") | yes: it uses 5.3 (residue characteristic `0`) and 6.1 (decidability of `Th(ℚ_p)`) | a consumer, no supplier edge |
| overview (lines 41–42) | LogicAndDefinabilityInNumberTheory, the asymptotic transfer | yes, on main, §1.5 "Finite-formula transfer for large residue characteristic" | yes | named for context; CiFieldsAndArtinsConjecture §2 cites that §1.5 |
| Downstream consumers (lines 532–533) | CiFieldsAndArtinsConjecture §2.5 (uses 0.2, 5.3, 6.1) and the Check of its §1.3 (uses 5.5) | yes: its `*Needs:*` line of §2.5 reads "AxKochenErshov §§0.2, 5.3, 6.1"; the Check of §1.3 cites §5.5 | yes | a consumer, no supplier edge |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Consumer line: 0.2 for the exceptional set | residue relativization of a ring sentence; `φ = ∃x, x² + 1 = 0` | 0.2 gives `φᵏ` with `K ⊨ φᵏ ↔ k ⊨ φ`; `2² = 4 = −1` in `𝔽₅`, squares of `𝔽₃` are `{0, 1}`: true in `ℚ₅`, false in `ℚ₃` | line true; Check of 0.2 true | none |
| Consumer line: 5.3 | `K` henselian, residue characteristic `0`, `Γ` a `ℤ`-group, against `k((t))` | same residue field; `Γ ≡ ℤ` (SaturationAndQuantifierElimination §3.3); 5.3 first bullet gives `K ≡ k((t))` | 5.3 covers the use | none |
| Consumer line and overview: 6.1 | `Th(ℚ_p)`, each `p` | axioms: henselian, characteristic `0`, residue field of `p` elements, `|p|` least below `1`, `ℤ`-group axioms: an enumerable list, complete by 6.1; §4.3 gives decidability | "decidable theory of `ℚ_p`" is what 6.1 states | none |
| Consumer line: 5.5 | `k = 𝔽̄_p`, `A` the completed ring of integers of the maximal unramified extension of `ℚ_p` | `A` complete DVR, maximal ideal `pA`, residue field `𝔽̄_p` perfect: a strict local `p`-ring; the map `𝕎 k → A` is bijective modulo `p` between `p`-adically complete torsion-free rings, so an isomorphism | "Witt vectors of an algebraically closed field" true | none |
| Overview: "residue characteristic `0` theorem … beside the asymptotic transfer" | CiFieldsAndArtinsConjecture overview and §§2.1–2.5 | §§2.1–2.3 use LogicAndDefinabilityInNumberTheory §1.5; §2.5 uses 5.3 and 6.1 | true | none |

- Source locators checked against the text: 0; the change adds none. van den Dries 2014 was asked for again by its DOI and resolves only to a paywalled page.
- Library declarations opened at the pin: `HenselianLocalRing` (`Mathlib/RingTheory/Henselian.lean`, the axiom for monic polynomials), for N01.
- Cross-roadmap citations resolved: 3 (table above); also SaturationAndQuantifierElimination §§3.3, 4.2, 4.3 and LogicAndDefinabilityInNumberTheory §1.5 on main.
- Record: the README at the merge base and at the head have the same 7 layers, the same headings and the same Lean declarations; nothing removed or renumbered.
- Dependency check: `depcheck: 47 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning (11 declarations); no `set_option`. `Suggested.lean` is unchanged, so no one-tactic probe was rerun.
- Changes outside the folder: only the pull request's other two roadmap folders (CiFieldsAndArtinsConjecture, PadicallyClosedFields).
- Pull request text read against the head: the title and the paragraph "Other roadmaps touched" describe this folder's change correctly (the roadmap is no longer called planned; the consumer entry names 0.2, 5.3, 5.5 and 6.1); nothing contradicted.

Overlap check: read PadicallyClosedFields, SaturationAndQuantifierElimination, DefectOfValuedFields and CiFieldsAndArtinsConjecture; the change adds no object, so nothing new is shared; CiFieldsAndArtinsConjecture names AxKochenErshov as owner of `valLang`, the residue-field interpretation, AKE in residue characteristic `0` and the axiomatization of `Th(ℚ_p)`, as this README does.

Source independence: changed passages only: 2 passages compared with 0 sources (they cite none and describe another roadmap's use of this one), none shared; largest share van den Dries 2014, about 71 of 86 locators, its text and table of contents not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the theorems of Ax–Kochen (1965–66) and Ershov (1965) on henselian valued fields and `ℚ_p`, and of Basarab (1978) for finite ramification; Ax–Kochen's work on Artin's conjecture, planned in CiFieldsAndArtinsConjecture, uses them. Rests on the README's references and its Downstream consumers.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are stated in Ax–Kochen (Amer. J. Math. 87, 1965; Ann. of Math. 83, 1966), Ershov (Algebra i Logika 4, 1965) and van den Dries (Springer LNM 2111, 2014); venues as the README's references give them, not re-read at the publishers.

## Not verifiable

- van den Dries 2014 (the locators of 0.2, 5.3 and 5.5, which the changed passages cite by section): the DOI resolves only to a paywalled page; no locator was checked against the text. The sampled targets all lie in untouched text.
- Ax–Kochen II, Ershov 1965 (the locators of 6.1): not read this round; untouched text.

## Source issues

- none

## For the human reviewers

- **Not tested.** van den Dries 2014 carries about 71 of 86 locators of the README and could not be read legally; wording and arrangement were not compared with it. The change under review adds no locator and no layer.
