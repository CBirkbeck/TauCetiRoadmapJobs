# Review of RationalAnalyticPrismatization (pull request #4656 at 97abea8)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `0898baf`. The change replaces nine citations of PadicPeriodRings (§1.3 by §1.6, §1.4 by §1.9) and nothing else; each was resolved against PadicPeriodRings at this head and points to the section that states what is cited (Tate's normalized traces in §1.6, Tate's calculation of H⁰ and H¹(G_K, C_K(i)) in §1.9). Accepted: no finding, no small correction, one format note on untouched text, not blocking. The human reviewers' decision on the new PadicPeriodRings numbering was applied; nothing else is left for a human beyond the standing scope remark.

## N01 — Untouched text: the README cites sources by line numbers of a text extraction

Throughout `TauCetiRoadmap/RationalAnalyticPrismatization/README.md` (for example in 10.10, "ALRS Assumption 5.7.1, p. 126, ALRS line 6855") locators carry a second reference of the form "ALRS line N", 617 times on 172 lines. A reader holding the paper cannot resolve a line number of a private extraction; the theorem number and printed page beside each one already suffice. For a separate pull request: drop the "line N" parts. This pull request did not write them and need not touch them.

## Previous findings

- none: the previous review of this folder (at the head that added the roadmap) was an acceptance with no finding open.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 10.10 proof route and *Needs:* line: normalized Tate traces, now PadicPeriodRings §1.6 | R_n on K_n; trace-zero element of K_{n+1}; unramified ℤ_p-tower | R_n = [K_m : K_n]⁻¹Tr is the identity on K_n; trace-zero elements lie in ker R_n; unramified tower: norm p^{m−n}, unbounded | §1.6 at this head states `tate_normalizedTrace` with exactly these; citation resolves |
| 11.2 statement and Check: H^i(Gal_K, C_p(n)) ≅ H^i(K →ⁿ K), compared with PadicPeriodRings §1.9 | n = 0, 1, −1; i = 0, 1, 2 | n ≠ 0: multiplication by n on K is bijective, all groups 0. n = 0: H⁰ = H¹ = K, H² = 0. §1.9: H⁰ = K, H¹ = K·log χ for i = 0; 0 otherwise | agree in degrees 0, 1; §1.9 is silent on degree 2, as the README says |
| Generality of the citation of §1.9 | K/ℚ_p finite against §1.9's base field | §1.9 is stated for every complete discretely valued K with perfect residue field; finite K/ℚ_p is an instance, with C_K the completion of ℚ̄_p | the README's "for K/ℚ_p finite" is within what §1.9 states |
| Supplier contract "From TauCetiRoadmap.PadicPeriodRings" and the scope sentence | each of the nine changed citations | §§1.6, 1.9 for traces and the Tate–Sen calculation; §1.9 alone for Tate's calculation (11.2, the Layer 11 dependencies, the `continuousCohomology` contract) | all nine consistent with one another and with the head's §1.6 and §1.9 |
| Merge-base numbering against the head | main §1.3, §1.4 of PadicPeriodRings | main §1.3 "Normalized cyclotomic traces and almost trace surjectivity" = head §1.6 (same title); main §1.4 "Tate cohomology and the cyclotomic Banach calculation" = head §1.9 (same title) | no cited statement lost in the new division |

- Source locators checked against the text: 0 new; the diff adds or changes no source locator, and none of the fifteen sampled targets (0.1, 1.1, 1.8, 2.3, 2.5, 2.6, 2.8, 4.2, 4.3, 5.2, 7.4, 9.1, 9.2, 10.11, 12.5) lies in a changed or affected passage. The README flags no locator as unverified.
- Library declarations opened: none new; the changed text names only Mathlib `continuousCohomology`, unchanged from main.
- Cross-roadmap citations resolved: 9 of 9 citations of PadicPeriodRings, against its README at this head (§1.6 and §1.9 exist, with the cited statements); no citation of the old numbers §1.3, §1.4 remains.
- Record: 13 layers at the merge base, 13 at the head, no heading removed, retitled or added; `Suggested.lean` unchanged (it declares nothing, so the signature comparison and the one-tactic probe have nothing to test).
- Automatic checks: all pass on this head. Dependency check: `depcheck: 47 roadmaps, 196 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: exit 0, no message.
- Other changes of the pull request: 50 files, all in roadmap folders the pull request owns; none elsewhere.
- Pull-request text: the description says the consumer repairs cover RationalAnalyticPrismatization and its correspondence table maps §1.3 to §1.6 and §1.4 to §1.9, which is what the head does; no sentence is contradicted.
- Declared gaps: unchanged by the diff and not re-examined.

Overlap check: read AnalyticStacks, MotivesAndAlgebraicCyclesPartII, PrismaticCohomologyPartIII (scope and ownership of each); nothing shared in the changed passages. The objects the changed text names, Tate's normalized traces and Tate's calculation of H^i(G_K, C_K(i)), are owned by PadicPeriodRings (§1.6, §1.9) and cited here, not restated; none of the three states them.

Source independence: changed passages only; 9 passages compared, 0 sources involved (each change is a section number of another roadmap, with no wording taken from a source); largest share ALRS, as on main; contents not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap plans the rational analytic prismatization of Anschütz–Le Bras–Rodríguez Camargo–Scholze (2026), built on analytic de Rham stacks of Fargues–Fontaine curves (Anschütz–Bosco–Le Bras–Rodríguez Camargo–Scholze, 2025); its headline targets recover Tate's and Sen's theory and Scholze's (2013) de Rham comparison; from the README's summary and sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Decision applied: the new PadicPeriodRings numbering stands; the nine citations here were checked by subject against §1.6 and §1.9 at this head, and the change does nothing beyond renumbering them.
- Scope, unchanged from main: the main sources (ALRS, Gest) are 2026 texts on author pages, and ABLB, RCSolid and Hauck are arXiv preprints; the manifest records no published versions.
