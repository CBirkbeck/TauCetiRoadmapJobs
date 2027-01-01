# Review of PerfectoidQuotientsPartII (pull request #10737 at 81f2590)
**Verdict:** accepted

**Summary.** An incremental re-review at an unchanged head: the folder has 0 changed lines since the previous review, so this round read the pull request's title and description against the change from `main` (12 lines of the README: the route and `*Needs:*` line of Q6.6 and the contract entry for PerfectoidSpaces P1.25). Every sentence of the description agrees with the head, and no finding remains: accepted, with two small corrections on untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: Conventions (lines 106–107) and the P1.24 entry of the supplier contracts (lines 1902–1905) attribute to PerfectoidSpaces P1.24 the roots of a unit multiple of `p`

Both passages credit P1.24 with compatible `p`-power roots of a unit multiple of `p`. P1.24 states them only for a unit multiple of an admissible `π`; the `p` half is PerfectoidQuotients §0.2 (BMS1 Lemma 3.9, the "moreover" clause, p. 22), which is where Q6.6 takes it from. A separate change would point both passages to §0.2.

## C02 — Untouched text: several `*Needs:*` and Dependencies lines list PerfectoidSpaces sections after a bare opener

Examples are the Layer Q6 Dependencies (line 658, "PerfectoidSpaces P1.25, P3.7 and P4.15.2"), line 1056 ("PerfectoidSpaces P1.15 and P1.24") and line 1325 ("PerfectoidSpaces P1.24 and P4.15.4"). The repository's citation reader can drop a listed id with no sign of its own if this README ever defines that id. Q6.6's own line has the safe form (`PerfectoidSpaces §P1.25`); a separate change would write the others with `§§`.

## Previous findings

- The previous report (of `81f2590`, this same head) had no finding (no R01). Its two small corrections, both on untouched text, stand unchanged and are written again above as C01 and C02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Q6.6 route, cited by the description: a `p`-th root `ϖ` of a unit multiple of `p` is a pseudo-uniformizer of `V_𝔭[1/p]` with `ϖ^p ∣ p` | `ϖ^p = up`, `u` a unit; `p = 2`; `𝒪_C` with `ϖ = p^{1/p}`; characteristic `p` | `v(ϖ) = v(p)/p ∈ (0, ∞)`; `ϖ⁻¹ = ϖ^{p−1}u⁻¹p⁻¹ ∈ V_𝔭[1/p]`; `ϖ^{pn} = uⁿpⁿ → 0`; `p = u⁻¹ϖ^p`; `p = 2`: `v(ϖ) = 1/2`; char `p`: `ϖ = 0`, excluded by "mixed characteristic" | true | none |
| P1.25 contract entry, cited by the description, against the supplier | `isPerfectoidTateRing_iff_integral` on main; supplier's control `(∏𝒪_{ℂ_p})[1/t]`, `t = (pⁿ)` | right side: bounded ∧ integral perfectoid ∧ ∃ `ϖ : P.plus`, pseudo-uniformizer, `ϖ^p ∣ p`; in the control `p` is a unit, not topologically nilpotent, so the third clause fails | entry agrees with the supplier | none |

The rows of the previous review, of `81f2590`, for the other statements stand as they are: the folder has not changed since.

Supplier citations of the changed section (the pull request's own text, unchanged since `81f2590`):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Q6.6 | PerfectoidQuotients §0.2 | yes (main, heading "0.2 Naturality, finite Witt maps and Fontaine generators") | yes: under the Frobenius-surjectivity equivalences, unit multiples of `ϖ` and of `p` admit compatible `p`-power roots | `V_𝔭` integral perfectoid meets the hypotheses |
| Q6.6 | PerfectoidSpaces §P1.25 | yes (main, heading "P1.25 perfectoid Tate rings and integral perfectoid rings") | yes: the converse for `R⁺` integral perfectoid, bounded, with a pseudo-uniformizer `ϖ ∈ R⁺` of `R`, `ϖ^p ∣ p` | hypotheses produced by the route |

- Pull request text against the head, sentence by sentence: the title ("users of PerfectoidSpaces P1.25 state the corrected comparison") matches the two folders changed; the CrystallineCohomology bullet matches its diff (the PerfectoidSpaces entry under *Exact supplier contracts*, and the label in the `*Needs:*` line of §CR.4.4; no statement changed); the PerfectoidQuotientsPartII bullet matches (contract entry for P1.25; route of Q6.6 takes the root from PerfectoidQuotients §0.2; the `*Needs:*` line reads "Q6.5, Q6.4, Q6.1, Q5.3; PerfectoidQuotients §0.2; PerfectoidSpaces §P1.25"); the record bullet matches the record file (110 `editorial` entries for CrystallineCohomology, `strengthened` for `Q6.6` and `P1.25` of this roadmap). The corrected P1.25 is on main, as the description says. No section, heading, headline or Lean declaration is removed or renumbered, and no supplier is dropped; the one supplier section added to a `*Needs:*` line (PerfectoidQuotients §0.2) is stated.
- Record: against the merge base `46c633c` no heading, layer or Lean declaration is removed, retitled or added; `Suggested.lean` is unchanged. The record classes Q6.6 and the P1.25 entry as `strengthened`, and the check reads both so; right, since both lost the unconditional converse they rested on.
- Automatic checks at this head: all passed. Dependency check, run again: `depcheck: 160 roadmaps, 1124 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against 46c633c7ae03 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/PerfectoidQuotientsPartII/Suggested.lean` with `lake env lean`, run again: 16 warnings, each `declaration uses sorry`; exit 0.
- Files changed outside the folder: only `TauCetiRoadmap/CrystallineCohomology/README.md` and `goals/fingerprint-changes/CrystallineCohomology-a52d92b9.toml`, both the pull request's own.
- Library and supplier declarations opened: `isPerfectoidTateRing_iff_integral` in `TauCetiRoadmap/PerfectoidSpaces/Suggested.lean` on main. `metadata.toml` has `core = true` (topic `math.AG`).
- Seeded sample: the "Theorem" targets do not fall in changed passages (none changed since `81f2590`); source locators newly checked this round: 0.
- Filed text: none found.

Overlap check: read PerfectoidQuotients (main, §0.2), PerfectoidSpaces (main, §P1.25) and the other open pull request that touches this folder, which merges cleanly with this one; the roots of a unit multiple of `p` are owned by PerfectoidQuotients §0.2, the Tate comparison by PerfectoidSpaces §P1.25; nothing else shared.

Source independence: changed passages only. No passage changed since `81f2590`; the previous comparison stands (3 passages compared with 1 source, BMS1 Lemma 3.9, none shared); largest share CS24, 59 of about 130 source mentions; contents not compared again, since no layer is added, removed or reordered.

Research link: Layers Q5–Q9 are the structure theory of integral perfectoid rings and the ind-syntomic André lemma of Česnavičius–Scholze (2024, §§2.1–2.3), which that paper uses for purity of flat cohomology. Q6.6 is the localization step of their Proposition 2.1.9 and Remark 2.1.10. Rests on the README's overview and CS24 p. 15.

Scope: mainstream mathematics — the change corrects a route and adds no section, target or source. The headline targets rest on Česnavičius–Scholze, Annals of Mathematics 199 (2024) 51–180 (publisher's listing checked), and BMS1, Publ. Math. IHÉS 128 (2018) (as cited). No cited work is the pull request author's.

## Not verifiable

- none

## Source issues

- **Error** in BMS1 at Lemma 3.20, p. 26: the source says that a complete Tate ring whose ring of integral elements is bounded and perfectoid is perfectoid in Fontaine's sense; it should also require a topologically nilpotent unit `ϖ ∈ R⁺` with `ϖ^p | p`, since `(∏𝒪_{ℂ_p})[1/t]`, `t = (pⁿ)`, fails without it; affects a stated result.

## Filed text

Filed text: none found.

## For the human reviewers

- none
