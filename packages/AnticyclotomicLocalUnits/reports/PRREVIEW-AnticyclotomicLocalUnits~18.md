# Review of AnticyclotomicLocalUnits (pull request #5277 at 4d3c1d3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `5eb64da`, together with the pull request's title and description. The change repairs the one point of the previous report that concerned this pull request's own text: §4.6 now writes out its Kummer map and its *Needs:* line no longer passes through the auxiliary CM field of §§4.1–4.3. The new sentences were recomputed and are correct, and the title and description agree with this head for this folder. Accepted with no finding; two small corrections and one format note, all on untouched text carried from the previous report, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: §0.2 cites “LocalFieldsRamification Layer 1” for facts that roadmap states elsewhere

The *Needs:* line of §0.2 (line 94) and the Scope bullet (line 1086) send the reader to that roadmap's layer on lower breaks of cyclic p-power extensions, which says nothing about what §0.2 uses: that norms preserve the principal-unit filtration and that principal units are pro-p. In LocalFieldsRamification the first is its §0.2, “The unshifted norm inclusion”, and the second is `TauCeti.unitFiltration_one_isProP` in its Tau Ceti contracts. The contract paragraph (line 1117) also speaks of “Layers 0–3” of a roadmap that has Layers 0–2. Citing “§0.2 and the Tau Ceti contract” would make the pointer land. For a separate pull request.

## C02 — Untouched text: two supplier gaps are still declared, in §§4.1, 5.1 and 5.4 and in the contracts

`gap:quadratic-class-number-upper-bound` (lines 547, 638, 1187) and `gap:supersingular-trace-classes` (lines 656, 698, 798, 1163) are inherited from `main`. The repair is the usual one: state the class-number upper estimate as a new section at the end of ImaginaryQuadraticClassNumber H2 and the trace-class counts with scalar-Frobenius representatives as a new section at the end of EllipticCurves Layer 3, and cite them. The open pull request #4811 changes this README for that purpose and merges cleanly with this head in this folder. Nothing is asked of this pull request.

## N01 — Untouched text: README, throughout: locators into a text extraction

58 lines carry a locator of the form “BKO21 line 339” beside the theorem and printed-page locators; a reader holding the published article cannot resolve them. §4.6 has none.

## Previous findings

The previous review had no finding (R); its other remarks are accounted for here.

- C01 (the *Needs:* line of §4.6) — repaired: line 630 reads “§0.2; §0.4; §1.1; §1.2; §1.3; §1.5; §2.1; PadicHodgeRegulators §1.4; ClassFieldTheory Layer 7”, and the statement defines the Kummer map itself. No new problem introduced.
- C02 (§0.2's supplier layer) — not repaired, untouched text; kept as C01.
- C03 (the two inherited gaps) — unchanged, untouched text; kept as C02.
- N01 (extraction-line locators) — not repaired, untouched text; kept as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.6, identification Ũ∞*⊗_O R ≅ (lim_m P_m)⊗_ℤp O*⊗_O R | unfold §0.2 and §0.4; M=O | §0.2: Ũ∞≅(lim P_m)⊗_ℤp O; §0.4: M*=Hom_O(T,M)≅M⊗_O O* (T free of rank 1); so (lim P_m)⊗_ℤp O⊗_O O*⊗_O R | holds; U∞*=(Ũ∞*)^Δ⊆Ũ∞* by §0.4 | none |
| §4.6, Kummer map P_m→H¹(Φ_m,ℤ_p(1)), u↦[g↦gα/α] | cocycle identity; change of root; u=1; norm N: P_(m+1)→P_m | (ghα/α)=(gα/α)·g(hα/α); α↦ζα changes it by the coboundary gζ/ζ; u=1, α=1 gives 0; Kummer(N u)=cor(Kummer u) | well defined, compatible with the transition maps, so the limit exists | none |
| §4.6, source of the map on principal units | P_m pro-p | lim_k P_m/p^k=P_m, so no completion is lost and the value lies in H¹(Φ_m,ℤ_p(1))=lim_k H¹(Φ_m,μ_(p^k)) | consistent | none |
| §4.6, *Needs:* line | closure through §§0.2, 0.4 | §0.2 needs Tau Ceti and PadicMeasuresIwasawaAlgebras; §0.4 needs §0.2 and LubinTate LT.2; no path to §4.1, §2.5 or NonordinaryCMSpecialValues | the local law no longer waits for the CM construction; §4.3 can be deduced from §4.6 without a cycle | none |
| §4.6, level-n and character formulas (cited by the changed text) | p=5, n=0, χ=1 | Tr δ_0=(π−1)δ=−6δ; π⁻¹·(−6)=6/5=1+p⁻¹ | unchanged by the diff, agrees with the Check | none |

The rows of the previous report for untouched statements stand as in the previous review, of `5eb64da`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | PadicHodgeRegulators §1.4 | yes, on main (“1.4 Kato's dual exponential”) | yes: `dualExp K V` into Fil⁰D_dR(V), kernel H¹_g, the adjunction | K=Φ_n, V=O*(1)[1/p] |
| §4.6 | ClassFieldTheory Layer 7 | yes, on main (§7.1) | yes: the absolute local Artin map and `geometricArtinMap` as precomposition with inversion | converts the geometric identity to Art_Φ |

- Source locators checked: none new; the diff adds no locator. Of the seeded sample only §4.6 lies in the changed text, and its two locators (Kato93 II 2.1.7, uncertified; BKO21 (3.5)–(3.6)) are untouched and were checked at `5eb64da`.
- Internal citations resolved: §0.2 (line 71) and §0.4 (line 114) state the two identifications the new sentence uses.
- Cross-roadmap citations resolved: 2, both opened on main.
- Record: no layer or item removed or retitled against the merge base; `Suggested.lean` unchanged (one declaration).
- Dependency check, run as prescribed: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass (a note on the bare `import Mathlib`, not a remark; the two inherited gaps are C02). `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` at line 62 the only warning.
- Pull request text against this head: the folder changes by 17 lines against the base, one heading added (§4.6), no declaration changed; the description's table row “AnticyclotomicLocalUnits | §4.6 | InertAnticyclotomicCMMainConjecture” holds (that roadmap's §2.2 applies §4.6; this README's Downstream consumers names it); the table sums to 24 units in 11 suppliers; 19 READMEs and three Lean files are changed, as stated; “#4811 edits … AnticyclotomicLocalUnits” and “none … conflicts with this one in AnticyclotomicLocalUnits” hold (a trial merge with #4811's head conflicts only in Polylogarithms); nothing outside the pull request's own folders is changed. The title describes the pull request as a whole; nothing in it concerns this folder beyond the above.

Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; the Lubin–Tate dual-exponential law for local units is owned here and consumed by InertAnticyclotomicCMMainConjecture; the other two do not state it. No cited id is dropped by an open pull request; #4628 and #4811 also change this folder, with the order stated in the description.

Source independence: changed passages only; 2 passages (the identification sentence and the Kummer-map sentence of §4.6) compared with 1 source (BKO21 §3.0.2), none shared beyond forced notation; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); §4.6 is Wiles's explicit reciprocity law (1978) in Kato's form (1993), which they use for their (3.6). Rests on the README's Summary and BKO21 §3.0.2.

## Not verifiable

- Kato93, Chapter II, Theorem 2.1.7: settled as uncertified; the π^(−n−1) normalization was checked against BKO21 (3.6) and §1.3, not against Kato's text.

## Source issues

- none

## For the human reviewers

- none
