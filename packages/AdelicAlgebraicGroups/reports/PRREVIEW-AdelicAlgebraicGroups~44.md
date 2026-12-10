# Review of AdelicAlgebraicGroups (pull request #5162 at 46dbfa0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `5556c3e`, together with the pull request's title and description read against this head. The two repairs are correct: the compact open clause of §1.6 no longer carries the unneeded hypothesis `p_v(U) = U_v`, and the three passages that name the continuity lemma of the local projection name a declaration that exists at the pin in the namespace they say. The title and description agree with the head. There is no finding: accepted, with one small correction (an id shared with eight open pull requests, already handled by the description) and three format notes carried from the previous review, none blocking; nothing is left for a human to decide.

## C01 — Eight open pull requests also add a `§1.6` and a `§5.4` to this README, with other subjects; the second to merge renumbers its addition and its citations.

The tree-wide revisions #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each give this README headings `1.6` and `5.4` over text it already has, so the two ids would name different things after either merge. The description states the order (this pull request is the one rebased, its sections taking the next free ids of their layers). Nothing more is needed here than that the citations of AA.5.2 and AA.5.4 in HilbertModularForms §§6.5–6.6 follow the renumbering when it happens.

## N01 — The Checks and remarks of §1.6 point forward to AA.4.2, AA.4.4, AA.4.5, AA.5.2 and AA.5.3, and no *Needs* line says they are used by Checks and remarks only.

These are the levels of AA.5.2 (lines 1193, 1237), the coset count of AA.4.5 (line 1271), the identifications with AA.4.4 and AA.4.2 (line 1114) and the quaternion remark (line 1225). They must not enter a *Needs* line (§5.4 needs §1.6); a short "(used by the Checks only)" would tell a reader so.

## N02 — The downstream-consumer table has no row for HilbertModularForms §§6.5–6.7, which consume AA.5.2, AA.5.4, AA.3.1 and AA.3.6.

A row in the table's own form, naming the arithmetic groups, the component sets and the one-prime cosets of AA.5.4, would record it.

## N03 — The guide to the layers (line 56) still says Layer 5 works out "`GL₁`, `GL₂` over `ℚ` and definite quaternion groups".

Adding "and `GL₂` over a number field" would cover §5.4.

## Previous findings

The previous review, of `5556c3e`, had no finding (no R-numbered point). Its other remarks:

- C01 (id shared with open pull requests) — stands as before; written again above. The description's paragraph on open pull requests covers it.
- C02 (unneeded hypothesis in the compact open clause of §1.6) — repaired: line 1164 now reads "if `U` is compact open, then `U_v` is compact open in `G(F_v)` and `U^{(v)}` is compact open in `G^{(v)}`". The repair introduces no problem: the clause follows from the closed embedding `ι_v` and the closed kernel of `p_v` of the preceding target, without any product condition.
- N01, N02, N03 — not changed; written again above.
- The scanner's false positive of the previous round (the Tau Ceti continuity lemma read as a name of this roadmap) no longer arises: the three passages now give the lemma's short name and say it lies in the namespace of `TauCeti.AdelicPoints.finiteLocalProjection`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.6 product levels, compact open clause (line 1164): `U` compact open ⇒ `U_v`, `U^{(v)}` compact open | `G_m/ℚ`, `U = ker χ_3χ_5 ≤ ℤ̂^×`, `v = 3`; `U = G^{(v)}`-free case `GL₂(ℤ̂)` | `p_3(U) = ℤ_3^× ≠ U_3 = 1+3ℤ_3`, and `U_3` is compact open of index 2 in `ℤ_3^×`; `GL₂(ℤ̂)`: `U_v = GL₂(ℤ_v)` | holds without `p_v(U) = U_v`; the old hypothesis excluded a true instance |
| 1.6 same clause, non-compact control | `U = G(𝔸_{F,f})` for `G = G_m` | `U_v = ℚ_v^×` open, not compact; hypothesis "compact" fails, conclusion fails | compactness is used; clause not vacuous |
| 1.6 local components: `p_v` continuous, by the named Tau Ceti lemma | lemma opened at the pin | `continuous_finiteLocalProjection (v) : Continuous (finiteLocalProjection R K H v)` inside `namespace TauCeti … namespace AdelicPoints` | name, namespace and statement as the README says |

The rows of the previous review for the untouched statements of §1.6 and §5.4 stand as in the previous review, of `5556c3e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.6, local components (*Needs* line changed) | GlobalNumberFields Layer 4 | yes (`Completed/GlobalNumberFields/README.md`, "Layer 4: finite adeles") | yes: finite adeles and their placewise API | citation itself unchanged by the diff |

- Changed lines read: all 10 (lines 1070, 1127–1128, 1164, 6027 of `TauCetiRoadmap/AdelicAlgebraicGroups/README.md`); `Suggested.lean` unchanged.
- Library declarations opened at the pin: `TauCeti.AdelicPoints.finiteLocalProjection` and `TauCeti.AdelicPoints.continuous_finiteLocalProjection`, both in `TauCeti/NumberTheory/NumberField/Global/AdelicPoints/Basic.lean`, the file the contract row gives.
- Source locators: the diff adds or changes none; the seeded sample's targets other than §1.6 lie in untouched text, and in §1.6 the changed lines carry no source locator.
- The pull request's text against the head: fourteen sections (2 + 9 + 3) counted against the headings of the three READMEs; "README files only (3)" against the diffstat (three READMEs, no Lean file); the new citations of this roadmap by HilbertModularForms (6.5: §§5.2, 5.4; 6.6: §5.4; 6.7: §§3.1, 3.6) against the *Needs* lines at lines 1911, 2042 and 2209 of that README; the pins `9a422c5` and `f98bd9c` against `lake-manifest.json`; the eight conflicting pull requests and #3027 against their heads. No sentence contradicted; the three lines of this folder's README that the diff against `main` deletes each return with a sentence added at their end, as the description says.
- The roadmap as a record: no layer, item or id removed or retitled against the merge base `d53a00b` (two headings added, none removed).
- Dependency check: `depcheck: 34 roadmaps, 160 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: exit 0, 19 `sorry` warnings, nothing else. The worker's automatic checks all passed. No change outside the pull request's three folders.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; hyperspecial subgroups are owned by ReductiveGroupsPartII §RG2.3.1 and cited here; nothing else shared.

Source independence: changed passages only; 4 passages compared (the four changed sentences), with no source, since none of them restates a source and each is the roadmap's own deduction or a library name; the diff adds no locator (largest share unchanged from the previous review); arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 3–4 are the adelic reduction and approximation theory of Borel (1963) and Rapinchuk (2012); the new AA.5.4 gives the adelic `GL₂` levels, arithmetic groups and narrow-class components that Hilbert modular forms at general level use, the groups of Dasgupta–Kakde (2020), §7.2.1. Rests on the README and [Dasgupta–Kakde] §7.2.1.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
