# Review of IntegralIwasawaTheoryPartII (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `6dc83a9`, so this round read the pull request's title and description against this head. They agree with it: the counts in the title and the opening bullets were recomputed from the diff, and each clause of the paragraph on this roadmap's eight declarations was checked against the README and the cited supplier sections. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review, of `6dc83a9`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / other side) | Result | Change |
|---|---|---|---|---|
| 2.2, the reversed family `E(χ, 1)`, which the description says is stated for every prime with classical members the series of §2.14(a)–(b) | `F = ℚ`, `p = 5`, `χ = χ_4`, `k = 5` and `k = 1`, `n = 2, 3, 5` | `k = 5`: `0 + 16`, `−1 + 81 = 80`, `χ_4(5) = 1` / `E_5(χ_4, 1)`: 16, 80, 1; `E(1, χ)`: `1`, `1 − 81 = −80`, `1`. `k = 1`: `1, 0, 1` / `E_1(1, χ_S)`: `1, 0, 1` | agree; the two orders of characters differ at `k = 5` | none |
| 2.2b, product of classical forms, which the description says HilbertModularForms §2.3 does not give | HilbertModularForms §2.3 and Summary on `main` | §2.3: `M_k(Γ) × M_k′(Γ) → M_{k+k′}(Γ)` on one `Γ`, "no cusp condition", degree `n ≥ 2` / 2.2b: levels `𝔟`, `𝔠`, characters `η`, `ψ`, expansions at every pair | description and Scope sentence true | none |
| `isIso_coinfNatTrans_app_of_isZero_groupHomology_res` | elaborated type at this head | binders `CommRing k`, `Group G`, `S.Normal`, the vanishing for `0 < q`, conclusion for every `n` / README statement of 0.7 as in the previous review | unchanged | none |

The rows for the other statements stand as in the previous review, of `6dc83a9`; the diff changes no statement and no section, so there is no new supplier citation to tabulate.

- Title and counts, recomputed from the diff against the merge base: 45 distinct `gap:` slugs leave 8 consumer READMEs (12, 2, 13, 1, 3, 4, 8, 2), and `25 + 2 + 1 + 17 = 45`; 35 new units in 16 suppliers, each present at this head and absent from the merge base and from `main`; 24 README files and 8 Lean files changed, all in the pull request's own folders.
- Paragraph on this roadmap: the README at the merge base and on `main` has exactly the eight slugs named and the head has none; NoncommutativeAndEquivariantIwasawa §F.9, PadicFamilies §5.15 and OrdinaryAutomorphicFormsAndModularityLifting §6.16 are new at this head; §§2.13–2.14 are on `main`; 2.2 and 2.2b cite §2.14(a)–(c), the reversed family's *Needs:* line cites §2.14(a)–(b); NoncommutativeAndEquivariantIwasawa precedes OrdinaryAutomorphicFormsAndModularityLifting in the merge order.
- Changes of this folder the text would have to state: none unstated. Against the merge base, 0 headings and 0 layers removed, added or retitled, 0 Lean declarations removed, added or restated, and no supplier added or dropped (the roadmaps cited with a section are the same set, plus one mention of HilbertModularForms §2.3 in Scope as a non-supplier).
- Supplier sections opened at this head: 5 headings resolved (§F.9, §5.15, §6.16, §2.13, §2.14); library declarations opened: none new.
- Source locators: none added or changed; the seeded sample lies wholly in text unchanged since `6dc83a9`.
- Dependency check: `depcheck: 29 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: only `declaration uses sorry` at 66:8.
- The description was read as far as it is quoted; its end, after the table of declarations that are not closed, was cut and is outside this check.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLifting, IntegralIwasawaTheory and PadicFamilies (the closest on `main`; the closest open entries are revisions of these, none dropping an id cited here, and the one other open pull request changing this roadmap merges cleanly). Owners as in the previous review: weight-one spaces and `E_k(φ₁, φ₂)`, `k ≥ 1`: OrdinaryAutomorphicFormsAndModularityLifting §§2.13–2.14; Hilbert families and `ℰ(1, χ)`: NoncommutativeAndEquivariantIwasawa §§F.5, F.9; Hida localization: PadicFamilies §§5.10–5.13, 5.15; the reversed family `E(χ, 1)` and the product of classical forms with level, character and cusp expansions: this roadmap (2.2, 2.2b). The id SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by another open one; it concerns another folder of the pull request (the second to merge renumbers its addition and its citations).

Source independence: changed passages only; the folder has no changed passage (0 passages compared with 0 sources, none shared); largest share DKV16, 60 of about 135 author citations, as in the previous review; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap plans the proof of the Gross–Stark conjecture by Dasgupta–Kakde–Ventullo (2018) for every prime, with the weight-one Eisenstein series entering the semi-cusp family of their (28)–(30), Ventullo's (2013) family and the reversed family `E(χ, 1)`. Rests on the README's Summary and DKV16 §3.2.

## Not verifiable

- Sc93, W86, Br82, AL13: settled as uncertified, cited by locator; none lies in changed or affected text.

## Source issues

- none

## For the human reviewers

- none
