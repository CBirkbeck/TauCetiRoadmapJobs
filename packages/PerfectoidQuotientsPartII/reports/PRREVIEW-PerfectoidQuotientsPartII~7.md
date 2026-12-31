# Review of PerfectoidQuotientsPartII (pull request #10737 at b5af3e8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 12 changed lines since `46c633c`. It checked the rewritten route of Q6.6 against PerfectoidSpaces §§P1.24–P1.25, PerfectoidQuotients §0.2 and BMS1 Lemmas 3.9 and 3.20. It also checked the revised P1.25 contract entry against the supplier's Lean statement, the new `*Needs:*` line as the repository's tools read it, the fingerprint record and the description. The new route's mathematics is right, but two things need changing. First, it takes the `p`-th root of a unit multiple of `p` from PerfectoidSpaces §P1.24, which states such roots only for a unit multiple of an admissible `π` (R01). Second, its new `*Needs:*` line lists P1.25 in a bare form that the tools can drop (R02). There are three small corrections, two of them on untouched text; nothing is left for a human to decide.

## R01 (P2) — The route of Q6.6 cites PerfectoidSpaces §P1.24 for a `p`-th root of a unit multiple of `p`, but P1.24 states such roots only for a unit multiple of an admissible `π`

This step is what the corrected converse of P1.25 needs, but an implementer who opens P1.24 for it will not find it. The route, lines 552–553, says "a unit multiple of `p` has a `p`-th root `ϖ ∈ V_𝔭` (PerfectoidSpaces P1.24)".

- **What P1.24 states.** PerfectoidSpaces §P1.24 (supplier README, *integral-perfectoid-rings*) gives compatible `p`-power roots of a unit multiple of an element `π` with `π^p | p` for which the ring is `π`-adically complete. In `V_𝔭`, `p` is not such an element: `V_𝔭` is a `p`-torsion-free domain and `p` is a non-unit, so `p^p ∤ p` (`v(p^p) = p·v(p) > v(p)`).
- **Where the `p` case is stated.** BMS1 Lemma 3.9, its "moreover" clause, p. 22: `uπ` and `vp` both have roots (BMS1 line 1040). Among this roadmap's suppliers it is PerfectoidQuotients §0.2, which states that unit multiples of `ϖ` and of `p` admit compatible `p`-power roots. Q6.6's `*Needs:*` line does not cite §0.2.
- **The rest of the route holds.** With `ϖ^p = vp`, `ϖ` is non-zero and a non-unit, it is a unit of `V_𝔭[1/p]`, `ϖ^{pn} = vⁿpⁿ → 0`, and `ϖ^p | p` in `V_𝔭`.

There are two smallest repairs:

- cite "(PerfectoidQuotients §0.2)" for that clause and add PerfectoidQuotients §0.2 to the `*Needs:*` line of Q6.6; or
- keep P1.24 and take for `ϖ` the element `π` with `π^p | p` that its definition provides. That `π` is non-zero because `p ≠ 0` in `V_𝔭`, and a non-unit because the nonzero `V_𝔭` is `π`-adically complete, so no root is needed.

The description's clause "a `p`-th root of a unit multiple of `p`, from PerfectoidSpaces §P1.24" should follow whichever repair is made. The record entry for Q6.6 then takes the new fingerprint.

## R02 (P2) — The new `*Needs:*` line of Q6.6 lists P1.25 after a bare opener, so the content repository's tools may read it as this roadmap's own id

The line at 556 reads "PerfectoidSpaces P1.24 and P1.25".

- **How the tools read it.** The repository's citation reader takes `P1.25` as a list item with no sign of its own. It drops that item whenever this README defines an id `P1.25` by a heading or a bold label.
- **When the edge would be lost.** Today the edge to P1.25 is kept, but only because the contract entry `- P1.25:` (line 1909) is a plain list item. The fingerprint tool already counts that entry as a unit of this roadmap. If it were ever written as a bold label, Q6.6 would lose, without any warning, its edge to the very section this change is about.
- **What I ran.** I passed both forms through the repository's reader. With `P1.25` counted as an own id, the bare form keeps only P1.24. The form with `§§` keeps both.

The repair is "PerfectoidSpaces §§P1.24 and P1.25". Combined with R01's first option, the line becomes "PerfectoidQuotients §0.2; PerfectoidSpaces §§P1.24 and P1.25".

## C01 — The Layer Q6 Dependencies paragraph (line 658) does not list PerfectoidSpaces P1.24, which Q6.6 now cites

Q6.6 is the only section of Layer Q6 that cites P1.24, so the layer's summary of its needs is now incomplete. No order changes, since P1.24 is still reached through "Layer Q5" (Q5.3 needs it). Add P1.24 there in the same form, or whatever R01's repair leaves on Q6.6's line.

## C02 — Untouched text: Conventions (lines 106–107) and the P1.24 entry of the supplier contracts (lines 1902–1905) attribute to PerfectoidSpaces P1.24 the roots of a unit multiple of `p`

Both passages credit P1.24 with compatible roots of a unit multiple of `p`. P1.24 states them only for a unit multiple of an admissible `π`. The `p` half is PerfectoidQuotients §0.2 (BMS1 Lemma 3.9). Point both passages to §0.2 in a separate change.

## C03 — Untouched text: lines 384, 658, 1056, 1325, 1394 and 1489 list PerfectoidSpaces sections after a bare opener

An example is "PerfectoidSpaces P1.25, P3.7 and P4.15.2". This is the form R02 describes, and a separate change would write these lines with `§§`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Q6.6 route: a unit multiple of `p` has a `p`-th root in `V_𝔭` (changed) | `𝒪_C`; completed `ℤ_3[ζ_{3^∞}]`; P1.24 read with `π = p` | `ϖ = p^{1/p}`, `v = 1`; `v(1−ζ_9) = 1/6`, `ϖ = (1−ζ_9)²`, `ϖ³ = unit·3`; `v(p^p) = p > 1 = v(p)`, so `p` is not admissible | true (BMS1 Lemma 3.9); P1.24 does not state it | R01 |
| "non-zero non-unit because `p` is" (changed) | mixed char; char `p` | `v(ϖ) = v(p)/p ∈ (0, ∞)`; char `p`: `p = 0` forces `ϖ = 0`, which the added "of mixed characteristic" excludes | true | none |
| `ϖ` is a pseudo-uniformizer of `V_𝔭[1/p]` with `ϖ^p | p` (changed) | `ϖ^p = vp` | `ϖ⁻¹ = ϖ^{p−1}v⁻¹p⁻¹`; `ϖ^{pn} = vⁿpⁿ ∈ pⁿV_𝔭 → 0`; `p = v⁻¹ϖ^p` | true | none |
| Converse of P1.25 applied to `R = V_𝔭[1/p]`, `R⁺ = V_𝔭` (changed) | rank one; the supplier's counterexample `(∏𝒪_{ℂ_p})[1/t]` | `R° = V_𝔭` bounded; complete and separated by Q6.5; counterexample is not a domain, `p` not topologically nilpotent there | hypotheses met | none |
| Alternative `ϖ = π` admissible from P1.24 (repair of R01) | `π = 0`; `π` a unit | `π = 0` gives `p = 0`, against mixed characteristic; `π` a unit gives `V_𝔭 = lim V_𝔭/πⁿ = 0` | `π` is a pseudo-uniformizer with `π^p | p` | offered |
| P1.25 contract entry (changed) | supplier Lean `isPerfectoidTateRing_iff_integral`; `ℂ_p`; `(∏𝒪_{ℂ_p})[1/t]` | right side is bounded ∧ integral perfectoid ∧ ∃ `ϖ : P.plus` pseudo-uniformizer, `ϖ^p ∣ p`; `ϖ = p^{1/p}` for `ℂ_p`; third clause fails in the product | entry agrees with supplier | none |
| `*Needs:*` line of Q6.6 (changed) | repository reader, own ids `{}` and `{P1.25}` | bare form: P1.24 always kept, P1.25 dropped with `{P1.25}`; `§§` form keeps both | fragile form | R02 |
| BMS1 Lemma 3.20 converse (the supplier's correction) | `A = ∏𝒪_{ℂ_p}`, `t = (pⁿ)`, `R = A[1/t]` | `R° = A` (power-bounded forces `v(x_n) ≥ 0`); `ϖ^k ∈ tA` needs `k·v(ϖ_n) ≥ n` with `v(ϖ_n) ≤ 1/p` | source converse false as stated; P1.25 right | source issue |

- Previous review of this folder (of another pull request): no finding, small correction or format note, so nothing to check for repair.
- Source locators checked against the text: 3. These are BMS1 Lemma 3.9, p. 22 (BMS1 lines 1033–1041), BMS1 Lemma 3.20 with its proof, pp. 26–27 (lines 1263–1298), and CS24 proof of Proposition 2.1.9 and Remark 2.1.10, p. 15 (CS24 lines 567–593). The seeded sample ("Theorem" targets) does not fall in the changed passages, which state no theorem.
- Supplier citations resolved, three in all, recorded in the table below. PerfectoidSpaces P1.24 and P1.25 were read on main. PerfectoidQuotients §0.2 was read on main and at the head of its open revision #8415, which keeps the `p` half.

  | section | cites | found | states what is used? | note |
  |---|---|---|---|---|
  | Q6.6 | PerfectoidSpaces §P1.24 | yes | no: roots of a unit multiple of an admissible `π` only | R01 |
  | Q6.6 | PerfectoidSpaces §P1.25 | yes | yes: the converse with bounded `R⁺` and `ϖ ∈ R⁺`, `ϖ^p ∣ p` | hypotheses met |
  | Q6.6 (route, uncited) | PerfectoidQuotients §0.2 | yes | yes: unit multiples of `ϖ` and of `p` have compatible roots | not on the `*Needs:*` line |

- Record: against the merge base, no heading, layer or Lean declaration is removed, retitled or added. `Suggested.lean` is unchanged. The fingerprint record classes Q6.6 and the P1.25 entry as `strengthened`. That is right, because both lost the earlier converse they rested on.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 160 roadmaps, 1124 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 46c633c7ae03 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` with `lake env lean`: 16 warnings, each `declaration uses sorry`; exit 0.
- Files changed outside the folder: only `TauCetiRoadmap/CrystallineCohomology/README.md` and the record file, both the pull request's own.
- Downstream use: Q6.6, "`V_𝔭[1/p]` is a perfectoid field with ring of integers `V_𝔭`", 5 clauses:
  - `V_𝔭` integral perfectoid → Q6.6 first clause (Q6.1, Q6.4, Q5.3);
  - `V_𝔭` `p`-complete → Q6.5;
  - `V_𝔭[1/p]` complete Hausdorff Tate with `V_𝔭` bounded → Q6.5 and Mathlib `ValuationRing`;
  - `ϖ` with `ϖ^p | p` → PerfectoidQuotients §0.2, or P1.24's `π` (not as cited: R01);
  - perfectoid → PerfectoidSpaces §P1.25.
- Filed text: none found.

Overlap check: read PerfectoidQuotients (main, and the head of #8415, §0.2), PerfectoidSpaces (main, §§P1.24–P1.25), and the copy of this README at the head of #6810, which is identical to the merge base and merges cleanly. The change moves no ownership. The roots of a unit multiple of `p` are owned by PerfectoidQuotients §0.2, the Tate comparison by PerfectoidSpaces §P1.25, and nothing else is shared.

Source independence: changed passages only. 3 passages (the Q6.6 route, its `*Needs:*` line and the P1.25 contract entry) were compared with 2 sources (BMS1 Lemmas 3.9 and 3.20, and CS24 p. 15), and none shares wording. The largest share is CS24, with 59 of about 130 source mentions. Contents were not compared, since the diff adds, removes or reorders no layer.

Research link: Layers Q5–Q9 are the structure theory of integral perfectoid rings and the ind-syntomic André lemma of Česnavičius–Scholze (2024, §§2.1–2.3), which that paper uses for purity of flat cohomology. Q6.6 is the localization step of their Proposition 2.1.9 and Remark 2.1.10. Q10 connects to Bhatt (2018) and Heitmann–Ma (2017). This rests on the README's overview and CS24 p. 15.

Scope: mainstream mathematics — the change corrects a route and adds no section, target or source. The headline targets rest on Česnavičius–Scholze, Annals of Mathematics 199 (2024) 51–180 (publisher's listing checked), and BMS1, Publ. Math. IHÉS 128 (2018) (as cited). No cited work is the pull request author's.

## Not verifiable

- none

## Source issues

- **Error** in BMS1 at Lemma 3.20, p. 26: the source says that a complete Tate ring whose ring of integral elements is bounded and perfectoid is perfectoid in Fontaine's sense. It should also require a topologically nilpotent unit `ϖ ∈ R⁺` with `ϖ^p | p`; `(∏𝒪_{ℂ_p})[1/t]`, `t = (pⁿ)`, fails without it. Affects a stated result.

## Filed text

Filed text: none found.

## For the human reviewers

- none
