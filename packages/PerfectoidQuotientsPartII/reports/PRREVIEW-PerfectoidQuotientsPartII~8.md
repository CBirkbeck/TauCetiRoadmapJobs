# Review of PerfectoidQuotientsPartII (pull request #10737 at 81f2590)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `46c633c`. It checked the rewritten route of Q6.6 against PerfectoidQuotients §0.2, PerfectoidSpaces §P1.25 and BMS1 Lemma 3.9, the revised P1.25 contract entry against the supplier's Lean statement, the new `*Needs:*` line, the fingerprint record and the description. Both findings of the previous review are repaired and no finding remains: accepted, with two small corrections on untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: Conventions (lines 106–107) and the P1.24 entry of the supplier contracts (lines 1902–1905) attribute to PerfectoidSpaces P1.24 the roots of a unit multiple of `p`

Both passages credit P1.24 with compatible `p`-power roots of a unit multiple of `p`. P1.24 states them only for a unit multiple of an admissible `π`; the `p` half is PerfectoidQuotients §0.2 (BMS1 Lemma 3.9, the "moreover" clause, p. 22), which is where Q6.6 now takes it from. A separate change would point both passages to §0.2.

## C02 — Untouched text: several `*Needs:*` and Dependencies lines list PerfectoidSpaces sections after a bare opener

Examples are the Layer Q6 Dependencies (line 658, "PerfectoidSpaces P1.25, P3.7 and P4.15.2"), line 1056 ("PerfectoidSpaces P1.15 and P1.24") and line 1325 ("PerfectoidSpaces P1.24 and P4.15.4"). The repository's citation reader can drop a listed id with no sign of its own if this README ever defines that id. Q6.6's own line now has the safe form (`PerfectoidSpaces §P1.25`); a separate change would write the others with `§§`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Q6.6 route: a unit multiple of `p` has a `p`-th root in `V_𝔭`, from PerfectoidQuotients §0.2 (changed) | `𝒪_C`; completed `ℤ_3[ζ_{3^∞}]`; §0.2's hypotheses on `V_𝔭` | `ϖ = p^{1/p}`, `v = 1`; `ϖ = (1−ζ_9)²`, `v(ϖ) = 1/3`, `ϖ³ = unit·3`; `V_𝔭` is `π`-complete with `π^p ∣ p`, Frobenius onto on `V_𝔭/p` | true; §0.2 states it (BMS1 Lemma 3.9) | none |
| "non-zero non-unit because `p` is" (changed) | mixed char; char `p` | `v(ϖ) = v(p)/p ∈ (0, ∞)`; char `p` gives `p = 0`, `ϖ = 0`, excluded by "of mixed characteristic" | true | none |
| `ϖ` is a pseudo-uniformizer of `V_𝔭[1/p]` with `ϖ^p ∣ p` (changed) | `ϖ^p = vp` | `ϖ⁻¹ = ϖ^{p−1}v⁻¹p⁻¹`; `ϖ^{pn} = vⁿpⁿ ∈ pⁿV_𝔭 → 0`; `p = v⁻¹ϖ^p` | true | none |
| Converse of P1.25 applied to `R = V_𝔭[1/p]`, `R⁺ = V_𝔭` (changed) | rank one; supplier's counterexample `(∏𝒪_{ℂ_p})[1/t]` | `R° = V_𝔭` bounded, complete and separated by Q6.5; in the counterexample `p` is not topologically nilpotent, here `pⁿ → 0` | hypotheses met | none |
| P1.25 contract entry (changed) | supplier's `isPerfectoidTateRing_iff_integral`; `ℂ_p` | right side: bounded ∧ integral perfectoid ∧ ∃ `ϖ : P.plus`, pseudo-uniformizer, `ϖ^p ∣ p`; `ϖ = p^{1/p}` for `ℂ_p` | entry agrees with supplier | none |
| `*Needs:*` line of Q6.6 (changed) | each item against its heading | `PerfectoidQuotients §0.2` and `PerfectoidSpaces §P1.25` each carry the roadmap's name and a sign; section check resolves both | safe form | none |

Previous findings at this head:

- R01 (route cited PerfectoidSpaces §P1.24 for the root of a unit multiple of `p`): repaired. Line 552–553 now reads "a unit multiple of `p` has a `p`-th root `ϖ ∈ V_𝔭` (PerfectoidQuotients §0.2)", and §0.2 is on the `*Needs:*` line.
- R02 (bare `P1.25` in a list on the `*Needs:*` line): repaired. Line 556 reads "PerfectoidQuotients §0.2; PerfectoidSpaces §P1.25".
- C01 (Layer Q6 Dependencies lacked P1.24): no longer applies; Q6.6 does not cite P1.24, and line 658 already lists PerfectoidQuotients §0.2 and PerfectoidSpaces P1.25.
- C02 and C03 (untouched text): unchanged, as a repair should leave them; carried above as C01 and C02.

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Q6.6 | PerfectoidQuotients §0.2 | yes (main) | yes: for `R` `ϖ`-complete, `ϖ^p ∣ p`, under the Frobenius-surjectivity equivalences, unit multiples of `ϖ` and of `p` admit compatible `p`-power roots | `V_𝔭` integral perfectoid meets the hypotheses |
| Q6.6 | PerfectoidSpaces §P1.25 | yes (main) | yes: the converse with `R⁺` bounded, integral perfectoid, and a pseudo-uniformizer `ϖ ∈ R⁺`, `ϖ^p ∣ p` | hypotheses met by the route |

- Source locators checked against the text: 1 (BMS1 Lemma 3.9, p. 22, BMS1 lines 1033–1041: `uπ` and `vp` both have systems of `p`-power roots). The seeded sample ("Theorem" targets) does not fall in the changed passages, which state no theorem.
- Library and supplier declarations opened: `isPerfectoidTateRing_iff_integral` in `TauCetiRoadmap/PerfectoidSpaces/Suggested.lean` on main.
- Record: against the merge base no heading, layer or Lean declaration is removed, retitled or added; `Suggested.lean` is unchanged. The fingerprint record classes Q6.6 and the P1.25 contract entry as `strengthened`, with the fingerprints of this head; right, since both lost the earlier unconditional converse they rested on.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 160 roadmaps, 1124 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 46c633c7ae03 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` with `lake env lean`: 16 warnings, each `declaration uses sorry`; exit 0.
- Files changed outside the folder: only `TauCetiRoadmap/CrystallineCohomology/README.md` and the record file, both the pull request's own.
- Pull request text: title and description agree with this head (the root is taken "from PerfectoidQuotients §0.2", the `*Needs:*` line "gains PerfectoidQuotients §0.2 and cites the supplier section as `PerfectoidSpaces §P1.25`", both entries `strengthened`).
- Downstream use: Q6.6, "`V_𝔭[1/p]` is a perfectoid field with ring of integers `V_𝔭`", 5 clauses: `V_𝔭` integral perfectoid → Q6.6 first clause (Q6.1, Q6.4, Q5.3); `p`-complete → Q6.5; complete Hausdorff Tate with `V_𝔭` bounded → Q6.5 and Mathlib `ValuationRing`; `ϖ` with `ϖ^p ∣ p` → PerfectoidQuotients §0.2; perfectoid → PerfectoidSpaces §P1.25.
- Filed text: none found.

Overlap check: read PerfectoidQuotients (main, §0.2), PerfectoidSpaces (main, §P1.25) and the other open pull request that touches this folder, which merges cleanly with this one. The change moves no ownership: the roots of a unit multiple of `p` are owned by PerfectoidQuotients §0.2, the Tate comparison by PerfectoidSpaces §P1.25; nothing else shared.

Source independence: changed passages only. 3 passages (the Q6.6 route, its `*Needs:*` line and the P1.25 contract entry) compared with 1 source (BMS1 Lemma 3.9), none shared; largest share CS24, as in the previous review (59 of about 130 source mentions); contents not compared, since the diff adds, removes or reorders no layer.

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
