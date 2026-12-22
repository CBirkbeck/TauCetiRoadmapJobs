# Review of AxKochenErshov (pull request #7234 at a2d48cc)
**Verdict:** accepted

**Summary.** An incremental re-review of 10 changed lines since `d21e07f`: the route of section 3.1 now applies Hensel's lemma for monic polynomials to the reversed polynomial, and the description was brought up to date. Accepted: the new route is correct (recomputed below, with an instance over `ℚ₇`), the fingerprint record's kind `editorial` is right, and both remarks of the previous review are repaired. There is no finding, no small correction and no format note. The main source (van den Dries's lectures) is still not legally readable, which is left to the human reviewers.

## Previous findings

The previous review, of `d21e07f`, was an acceptance with no finding; its two remarks are accounted for here.

- C01 — repaired: the description now reads "GaloisCharacterizationOfPadicallyClosedFields (#7245) is on main and merged into this branch; neither README calls it or this roadmap planned", and the paragraph on a pending merge order is gone.
- N01 — repaired: section 3.1 (lines 250–255) says "Hensel's lemma, which `HenselianLocalRing` states for monic polynomials, applies to the reversed polynomial `Yⁿg(1/Y) = Yⁿ + Yⁿ⁻¹ + c₂Yⁿ⁻² + … + cₙ`". The repair introduced no new problem.

## Supplier and consumer citations

The changed passage (the route of 3.1) cites no other roadmap; its one library name is Mathlib's `HenselianLocalRing`. The rows are the consumer citations of the passages this pull request changes against main, read again at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| overview (lines 39–42) and Downstream consumers (lines 533–534) | CiFieldsAndArtinsConjecture, as a consumer | yes, in this pull request (§2.5, the Check of §1.3, "From AxKochenErshov") | yes: its `*Needs:*` line is "AxKochenErshov §§0.2, 5.3, 6.1", and §5.5 is used in the Check of §1.3 | a consumer, no supplier edge |
| overview (lines 41–42) | LogicAndDefinabilityInNumberTheory, the asymptotic transfer | yes, on main, §1.5 | yes | named for context |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.1, route: `g(Y) = 1 + Y + Σ cᵢYⁱ` with `cᵢ = f_i(a)(f(a)/f'(a))ⁱ/f(a)` | general; `f = X² − 2`, `a = 3` over `ℚ₇` | `|cᵢ| = |f_i(a)|γⁱ/|f(a)| < 1`; instance: `f(a) = 7`, `f'(a) = 6`, `γ = 1/7`, `c₂ = 7/36` | `g ∈ V[Y]`, residue `1 + Y` | none |
| 3.1, route: reversed polynomial monic with simple residue root `−1` | general `n ≥ 1`; `n = 1`; the `ℚ₇` instance | residue `Yⁿ⁻¹(Y + 1)`, derivative at `−1` is `(−1)ⁿ⁻¹`, a unit; `n = 1`: `Y + 1`; instance `Y² + Y + 7/36`, roots `≡ 0, −1 mod 7` | the monic form of Hensel's lemma applies | none |
| 3.1, route: the inverse of the lifted root is the unique root of `g` in `V`, a unit; roots of `g` in `V` are `(b − a)f'(a)/f(a)` | the `ℚ₇` instance; uniqueness in general | `u = −(3 + √2)/6`, `1/u = −6(3 − √2)/7 ∈ ℤ₇ˣ` (`√2 ≡ 3`), `b = 3 + (7/6)(1/u) = √2`, `|b − a| = 1/7 = γ`; any root of `g` in `V` is `≡ −1`, its inverse a root of the reversal `≡ −1`, unique since the residue root is simple | as stated | none |
| 3.1, statement (Lem. 4.20), which the route serves | `f(a) = 0`; the README's second Check `p⁻²X² + X + p` | `f(a) = 0`: no division, `b = a`; the Check: `|f₂(0)|γ² = 1 ≮ |p|`, not in Hensel configuration, so the route does not apply | consistent with the route | none |

The rows for untouched statements stand as in the previous review, of `d21e07f`.

- Source locators checked against the text: 0. The sampled target 3.1 lies in the changed passage, but the change adds no locator, and its two locators (van den Dries Def. 4.19, Lem. 4.20) are in a text not legally readable (below). The other sampled targets lie in untouched text.
- Library declarations opened at the pin: 1, `HenselianLocalRing` (`Mathlib/RingTheory/Henselian.lean`): its field `is_henselian` quantifies over monic `f`, a residue root `a₀` and a unit derivative, and gives existence of a root congruent to `a₀`; the README's sentence about it is true. Uniqueness of the lift is the usual one-line argument and is not attributed to the class.
- Cross-roadmap citations resolved: 2 (table above); CiFieldsAndArtinsConjecture's citations of §§0.2, 5.3, 5.5 and 6.1 read again at this head.
- Fingerprint record `goals/fingerprint-changes/AxKochenErshov-16a982cb.toml`: one entry for this roadmap, `editorial`, 31 units. Against main the folder changes the overview sentence, the Downstream consumers entry and the route of 3.1; no hypothesis, conclusion, `*Needs:*` line or id changes, and the statement of 3.1 (the root with `|b − a| ≤ γ`, and `|b − a| = γ`) is word for word as before, so `editorial` is right for every unit; the repository's check reads the record as written (31 transitions, none unclassified).
- Record: the README at the merge base and at the head have the same 7 layers, headings and Lean declarations (20 lines changed against main, 11 in, 9 out).
- Dependency check: `depcheck: 80 roadmaps, 292 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 8c9484b1fba1`. The check of citation signs: `signs: 0 problem(s)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged): 11 `sorry` warnings, nothing else; no `set_option`. `metadata.toml` has `core = true`.
- Changes outside the folder: only the pull request's other two roadmap folders and its fingerprint-change record. Pull request text read against the head, for this folder: the sentences on the overview and Downstream consumers, on the route of 3.1, on the fingerprint record and on the dependency (§§0.2, 5.3, 6.1, and 5.5 in a Check) all hold.

Overlap check: read PadicallyClosedFields, SaturationAndQuantifierElimination, GaloisCharacterizationOfPadicallyClosedFields and DefectOfValuedFields; the change adds no object, so nothing new is shared; CiFieldsAndArtinsConjecture names AxKochenErshov as owner of `valLang`, the residue-field interpretation, AKE in residue characteristic `0` and the axiomatization of `Th(ℚ_p)`, as this README does.

Source independence: changed passages only: 1 passage (the route of 3.1) compared with 0 sources, since van den Dries 2014 is not readable; the passage is an elementary computation written out in the README's own terms; largest share van den Dries 2014, about 71 of 86 locators, its text and table of contents not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the theorems of Ax–Kochen (1965–66) and Ershov (1965) on henselian valued fields and `ℚ_p`, and of Basarab (1978) for finite ramification; Ax–Kochen's work on Artin's conjecture, planned in CiFieldsAndArtinsConjecture, uses them. Rests on the README's references and its Downstream consumers.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are stated in Ax–Kochen (Amer. J. Math. 87, 1965; Ann. of Math. 83, 1966), Ershov (Algebra i Logika 4, 1965) and van den Dries (Springer LNM 2111, 2014); venues as the README's references give them, not re-read at the publishers.

## Filed text

Filed text: none found.

## Not verifiable

- van den Dries 2014, Def. 4.19 (p. 108) and Lem. 4.20 (p. 109), the locators of 3.1, and the locators of the other sampled targets: paywalled at the earlier reviews and not asked for again. Whether the new route is also the source's own argument was therefore not compared; its correctness was checked by computation.
- Ax–Kochen II, Ershov 1965 (the locators of 6.1): not read this round; untouched text.
- The description's paragraphs on sources read, existing owners and the other two folders: outside this folder's review, checked in theirs.

## Source issues

- none

## For the human reviewers

- **Not tested.** van den Dries 2014 carries about 71 of 86 locators of the README and could not be read legally; wording and arrangement were not compared with it. The change under review adds no locator and no layer.
