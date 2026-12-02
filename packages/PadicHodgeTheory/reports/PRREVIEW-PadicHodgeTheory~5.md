# Review of PadicHodgeTheory (pull request #3429 at 17964de)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 13 changed lines since `059d4e2`. The two rewritten paragraphs of §0.5 (the maximal period rings and the injectivity of `K⊗_(K₀)B_max⁺→B_dR⁺` and `K⊗_(K₀)B_cris→B_dR`, now imported from PadicPeriodRings §4.1) were checked against the supplier's text at this head, against Colmez and Brinon–Conrad at their locators, and against the untouched passages that use these rings; every imported object is stated where it is cited, the supply runs one way, and no statement is false. Accepted, with three small corrections and one format note, none blocking; the previous review had no finding to repair. One point is left for the human reviewers: an object of the record on `main` changes owner.

## C01 — §0.5 no longer says what `A_max` is, although its Checks compute with `ξ/p`

The README on `main` defined `A_max` as the p-completion of `A_inf[ξ/p]`; the head keeps `B_max⁺=A_max[1/p]` and `B_max=B_max⁺[1/t]` but drops that clause (line 178). The three Checks that follow (lines 188–190: `(ξ/p)^n∈A_max`, `γ_n(ξ)↦(p^n/n!)(ξ/p)^n`, `ξ∈pA_max`) and the ramified construction from `([π^♭]−π)/π` are then read against an object this section never describes, and the record of §0.5 loses the one clause that fixed it. A parenthesis would do: "the `A_max` (the separated p-adic completion of `A_inf[ξ/p]`), `B_max⁺=…` of PadicPeriodRings §4.1". This agrees with the supplier's wording at its §4.1, *Maximal periods*.

## C02 — The same Colmez locators are attributed to two different papers by §0.5 and by the section it now imports

Section 0.5 cites "Colmez §8.5, pp.61–62, Remark 8.13" and "Colmez Prop. 8.14, p.62" without a title (lines 184, 193). These numbers are those of *Espaces de Banach de dimension finie* (the References entry of that title): §8.5 opens at the foot of p.61, Remark 8.13 and Proposition 8.14 are on p.62, and the `θ_v` expansion is on p.60. PadicPeriodRings §4.1, which a reader is now sent to, gives the same numbers under the title *Théorie d'Iwasawa des représentations de de Rham d'un corps local*; that paper is numbered by Roman chapters and treats `B_max` in III.2, p.24, with no §8.5. A reader following the import finds the statement in neither place as cited. Here, write the title once in §0.5 ("Colmez, *Espaces de Banach de dimension finie*, §8.5 …"), since this README also cites the other paper by name in §4.1; the supplier's *Maximal-period source* line needs the same title.

## C03 — The description says the ownership transfer is explicit at the consumers; one consumer still cites this roadmap for the transferred map

"The related roadmap edits make this ownership transfer explicit at both supplier and consumers." At this head ShortGRH/PadicComparisonForFunctorCohomology, 7.7(b) (line 1348), still reads "induced by `A_cris → A_max` of PadicHodgeTheory §0.5", while §0.5 now only uses that map and PadicPeriodRings §4.1 constructs it. Either repoint that citation to PadicPeriodRings §4.1 or weaken the sentence of the description. For this folder the description's bullet is accurate: §0.5 consumes the supplied carriers and keeps the ramified rings and the logarithm.

## N01 — The supplier contract does not list what §0.5 now consumes

`### From PadicPeriodRings` (line 1509) says §§4.1–4.3 supply "the topological de Rham/crystalline/semistable carriers"; add the maximal carriers `A_max`, `B_max⁺`, `B_max`, their Frobenius and the injective maps `K⊗_(K₀)B_max⁺→B_dR⁺`, `K⊗_(K₀)B_cris→B_dR`.

## Questions for the author

- Colmez's proof of Proposition 8.14 (the injectivity now owned by PadicPeriodRings §4.1) runs through the ramified ring: it takes `v=([π^♭]−π)/π` and identifies `B_max,K⁺` with a Tate algebra by `θ_v`, using the inclusions of Remark 8.13. That ring and `B_max,K⁺≅K⊗_(K₀)B_max⁺` stay here in §0.5, downstream. Is the supplier meant to prove the injectivity by another route, or should the ramified ring and Remark 8.13 move with the theorem? The supplier names no dependency on this roadmap, so there is no cycle as written; I did not find a route in its text that avoids the ramified ring.

## Verified sound

| Statement | Instances | Values | Result |
|---|---|---|---|
| §0.5 import of `A_max`, `B_max⁺`, `B_max`, Frobenius, Galois action, de Rham maps, `A_cris→A_max` (lines 178–179) | supplier §4.1 *Maximal periods*; `p=2` | each object stated there; `φ(ξ/2)=(ξ²+4ξ+2)/2=γ₂(ξ)+2ξ+1∈A_cris`, so `φ(A_max)⊆A_cris` | holds |
| Check `γ_n(ξ)↦(p^n/n!)(ξ/p)^n` (line 189) | `p=2`, `n=2,4` | `4/2=2`; `16/24`, valuation `4−3=1≥0`; in general `v_p(n!)≤(n−1)/(p−1)<n` | holds |
| Check `ξ∈pA_max`, `ξ∉pA_cris` (line 190) | PD presentation mod p | `ξ=p·(ξ/p)`; mod p, `ξ↦p^♭≠0` in `O_C^♭/(p^♭)^p` | holds |
| `B_max,K⁺≅K⊗_(K₀)B_max⁺` (lines 180–181) | `K=K₀`, `π=p`; `e=2`, `π²=p` | `([p^♭]−p)/p=ξ/p`, same ring; `([π^♭]/π)²=[p^♭]/p` up to a unit, `[π^♭]/π=(π/p)[π^♭]∈p⁻¹(O_K⊗A_inf)` | holds (Colmez Rem. 8.13) |
| Imported injectivity of `K⊗_(K₀)B_max⁺→B_dR⁺` and `K⊗_(K₀)B_cris→B_dR` (line 192) | `K=K₀`; tensor over `ℚ_p` instead of `K₀≠ℚ_p` | `K=K₀`: `B_max⁺⊂B_dR⁺`; over `ℚ_p`, `K₀⊗K₀` has zero divisors mapping to a field, not injective: `K₀` is needed | holds; supplier §4.1 states both |
| Graded isomorphism onto `B_HT` and injectivity on `K⊗Frac(B_cris)` (lines 193–194) | BC Thm. 9.1.5 and the sentence after its proof | theorem gives injectivity and graded isomorphism for the subspace filtration; `B_dR` a field gives the fraction-field form | holds |
| `potentiallyMultiplicativeTwistReduction` (`Suggested.lean`, unchanged) | elaborated at head | signature as on `main`; `declaration uses sorry` the only diagnostic | unchanged |

- Source locators read at the text, 6: Colmez, *Espaces de Banach de dimension finie*, its text lines 2558 (`θ_v`, p.60), 2605–2609 (§8.5, p.61), 2612–2617 (ramified ring, p.62), 2636–2655 (Remark 8.13), 2656–2663 (Prop. 8.14 and its proof); Brinon–Conrad, its text lines 5517–5530 (Thm. 9.1.5, p.131). Colmez, *Théorie d'Iwasawa…*, contents and line 1236 read for C02.
- Seeded sample: none of the fifteen sampled sections lies in or is affected by the changed passage; they are untouched and stand as reviewed before.
- Cross-roadmap citations of the changed passage resolved at this head, 2: PadicPeriodRings §4.1 *Maximal periods* (README lines 409–421) and its `K⊗_{K₀}B_cris→B_dR` sentence (line 431, already on `main`). Affected untouched passages read, 5: lines 67–152 (other §4.1 imports), 221, 737, 1052, 1509.
- Record against the merge base: 10 layers, none removed, retitled or added; §0.5 keeps its id, heading, Checks and each statement, now as an import; no heading or Lean declaration changed.
- Earlier findings: the previous review had none.
- Automatic checks at this head: all passed. `lake env lean TauCetiRoadmap/PadicHodgeTheory/Suggested.lean`: exit 0, `declaration uses sorry` (line 70) the only diagnostic; the file is identical to `main`'s, so signatures, headline list and the padding probe stand.
- Dependency check: `depcheck: 42 roadmaps, 368 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings names PadicHodgeTheory §0.5 only as the downstream owner of the ramified extensions (line 421), not as a need. Changes outside the pull request's own folders: none.
- Overlap check: read PhiGammaModulesAndIwasawaCohomology, FiniteFlatGroupsAndIntegralPadicHodgeTheory, CohomologyComparisons; nothing shared (none mentions the maximal rings). After this change the unramified `A_max`, `B_max⁺`, `B_max` have the single owner PadicPeriodRings §4.1, the ramified `B_max,K⁺` stays with §0.5 here, and ShortGRH/CrystallineRepresentationsAndKisinModules §1.3 consumes the supplied rings.
- Source independence: changed passages only; 2 passages compared with 2 sources (Colmez, *Espaces de Banach de dimension finie*; Brinon–Conrad), none shared beyond formulas; largest share Brinon–Conrad as in the earlier reviews; arrangement not compared (the diff adds, removes and reorders no layer).
- Research link: the roadmap states Fontaine's period-ring formalism and its admissibility theorems (Colmez–Fontaine), Berger's differential equation of a de Rham representation (2002), Fontaine–Laffaille and Scholze's comparison for rigid-analytic varieties (2013), as prerequisites of the comparison layers; README summary and references.

## Not verifiable

- The items of the earlier reviews stand unchanged (Kottwitz 1986, Fontaine 1982, the printed pages of Gleason–Lim–Xu, Heuer, Qian and Nakamura); the diff touches none of them.

## Source issues

- none

## For the human reviewers

- Ownership: the unramified `A_max`, `B_max` and the injectivity of `K⊗_(K₀)B_max⁺→B_dR⁺`, defined and proved in §0.5 on `main`, become imports from PadicPeriodRings §4.1 (README lines 178–194). The section, its Checks and statements stay; whether the record may change owner is yours.
