# Review of AInfCohomology (pull request #4656 at f740ae1)

**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `34a16fd`: the one finding of the previous review is repaired, since the supplier contract for PadicPeriodRings and the route of *Comparison with rational period rings* now cite that roadmap's sections as they are at this head, and each renumbered citation was read against the cited section. No finding remains, so this folder is ready for a human's final approval. One format note is carried over in reduced form (about 35 single-section locators still written "§§"); it does not block, and nothing is left for a human to decide.

## N01 — About 35 single-section locators are still written "§§"

The repair restored "§" in the locators the previous note quoted, but others the pull request changed from "§x.y" to "§§x.y" remain, where one section is cited: in *B_dR⁺-cohomology in the étale topology and with non-unit coordinates* (§AI.6.6, line 3180) "ČK (arXiv v3), §§6.3, p.61", "§§6.4, p.63" and "CK §§6.4"; elsewhere "§§6.5", "§§8.1", "§§8.3", "§§9.1", "§§9.4", "§§5.2", "§§5.31", "§§1.16", "§§1.17", and "BMS1 (arXiv v3) … §§4.3, printed pp.41–43" (line 510). The README at the merge base has none of these. Restore the single sign where one section is cited.

## Previous findings

- R01 — repaired: lines 4330–4334 now read "Sections 4.1–4.3 supply the canonical `A_cris` envelope and its principal presentation … Sections 5.1–5.6, 6.1–6.3 and 7.1–7.4 supply the general-base period rings … Section 3.1 identifies Mathlib's `BDeRhamPlus`"; lines 506 and 508 cite §§4.1–4.3, 5.1–5.6.
- C01 — repaired: the description's sentence on consumer repairs ("supplier tables, bare prose and backtick-qualified citations") now holds for this folder; no old-numbered PadicPeriodRings citation remains in it.
- N01 — partly repaired: the quoted instances (§6.1, §6.2, §4.4, §1.18, §1.3, §4.7) are fixed; about 35 others remain. Written again as N01.
- N02 — repaired: line 1512 now reads "BMS1 (arXiv v3), §4.4, Lemma 4.30, Proposition 4.32 and Proposition 4.34; printed pp.43–44".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Supplier contract, PadicPeriodRings bullet (lines 4330–4334) | each cited section at this head of PadicPeriodRings | 4.1–4.3: ideal-based `D(I)`, principal presentation, completion; 5.1 carriers and de Rham embeddings, 5.5 `B_st`; 6.1 `D_cris`, `D_st`, `D_dR`; 7.2 regularity; 3.1 `K→B_dR⁺` and Mathlib carriers; 7.1 fixedness | every clause resolves | none |
| *Comparison with rational period rings* (§AI.0:period-comparison.1), route, line 508: the `A_cris` map to `B_dR⁺/ξⁿ` via §§4.1–4.3's principal presentation | `n=1`; `n=2`, `p=2`; `x=aξ` | In `B_dR⁺/ξⁿ`, `j!` is a unit, so `ξʲ/j!=0` for `j≥n`: `n=1` all generators die, map is `θ`; `n=2`, `p=2`: `ξ²/2=0`, only `1, ξ` survive. Supplier 4.1: `D(I)=A[ξⁿ/n!]` | agree | none |
| Same target, line 506: "§§3.1–3.3 (including its finite-`K/ℚ_p` identification) and §§4.1–4.3, 5.1–5.6 for arbitrary perfect residue field" | head sections | 3.1 holds the comparison with Mathlib's `ℂ_p` carrier via §2.1 for an embedded `K`; 5.1 states arbitrary perfect `k`, `K₀=W(k)[1/p]` | resolves | none |
| *Finite de Rham coefficient quotients and flatness*, locator (line 518) | ČK §6.1, §6.2 | §6.1 "the ring `B_dR⁺`" at ck line 2613, §6.2 at ck line 2619: two single sections | supported | none |
| *Continuous Galois descent of BKF pairs* (§AI.2.3), locator (line 1512) | BMS1 §4.4 | §4.4 at bms1 line 2099, Lemma 4.30 line 2107, Prop. 4.32 line 2120, Prop. 4.34 line 2148; printed pp.43–44 as found in the previous review | supported | none |
| *Integral models and power-bounded elements for B_dR⁺-thickenings* (§AI.6.6; seeded sample, adjacent to changed line 3180) | ČK §§6.3–6.4; `O=ℤ_p`, `A₀=O[T]` | §6.3 at ck line 2675, §6.4 (proof of Lemma 6.3.8) at ck line 2758; `O[T]=⊕ O·Tʲ` free, `O⟨T⟩` is not that sum | supported | none |

The rows for the untouched statements stand as in the previous review, of `34a16fd`.

- Source locators checked against the text: 3 (ČK §§6.1–6.2; ČK §§6.3–6.4; BMS1 §4.4 with Lemma 4.30 and Propositions 4.32, 4.34). Of the seeded sample only the §AI.6.6 target lies next to a changed line; the other fourteen are in untouched text.
- Cross-roadmap citations resolved: the eleven section references of the repaired contract and of lines 506 and 508, against `TauCetiRoadmap/PadicPeriodRings/README.md` at this head (42 numbered sections, as the description says).
- Library declarations opened: none; `Suggested.lean` is unchanged.
- Record: against the merge base the folder changes 67 lines of the README; no heading, layer, item or Lean declaration is removed or retitled.
- Dependency check: `depcheck: 45 roadmaps, 200 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed.
- Changes outside the folder: only the pull request's other roadmap folders and their family indexes.
- Open pull requests #4628 and #4629 conflict with this one in other folders' READMEs, not in this folder; the description states the intended order.

Overlap check: read CohomologyComparisons, CrystallineCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; `A_cris(O_C)` is shared in name: its owner is PadicPeriodRings §§4.1–4.3 (general envelopes: DerivedDeRhamCohomology §PD.7), and this roadmap and the four consume it.

Source independence: changed passages only: 3 passages compared with 2 sources (ck, bms1), none shared (the changes are section numbers and one clause of the roadmap's own); largest share ck, about 830 of 1,250 source mentions; contents not compared (the change adds, removes and reorders no layer).

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) for smooth formal schemes over `O_C`, its semistable extension by Česnavičius–Koshikawa (2017), and the THH description of Bhatt–Morrow–Scholze (2018); README summary and sources bms1, ck, bms2.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
