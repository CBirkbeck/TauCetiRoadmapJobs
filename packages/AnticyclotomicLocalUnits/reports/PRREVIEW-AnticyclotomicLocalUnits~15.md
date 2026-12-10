# Review of AnticyclotomicLocalUnits (pull request #5277 at dbe097a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `9c39f15`. They add one section, §4.6, which states Wiles's reciprocity law in dual-exponential form for every element of U∞*⊗_O R, and one sentence that names InertAnticyclotomicCMMainConjecture §2.2 as its consumer. The level-n formula, the character formula, the twisting isomorphism and both Checks were recomputed; they are true and agree with §§1.2–1.4 and with BKO21 (3.5)–(3.6). The section is placed and numbered correctly, its two supplier citations state what it uses, and the build and the dependency check pass. Accepted with no finding. There are three small corrections: the *Needs:* line of §4.6 sends a local law through the CM sections §§4.2–4.3, and two remarks concern untouched text (a supplier layer cited wrongly in §0.2, and the two supplier gaps inherited from `main`, which #4811 closes). There is one format note on untouched text. Nothing is left for a human to decide.

## C01 — The *Needs:* line of §4.6 makes a local law wait for the auxiliary CM field of §4.1 and the CM supplier sections

The statement of §4.6 is local and says that no auxiliary field, CM character or CM coefficient identification enters. Its *Needs:* line (line 630) still lists §4.2 and §4.3. Through them it depends on §4.1 (§4.2's *Needs:*, line 572), which carries the open class-number contract, and on NonordinaryCMSpecialValues NCM.0–NCM.2 and §2.5 (§4.3's *Needs:*, line 587). So someone implementing §4.6 is blocked behind the CM construction. Also, §4.3, which is the special case, could not later be derived from §4.6 without a cycle.

§4.6 takes only two things from those sections. From §4.2 it takes the Kummer map. §4.2 names that map only as its last arrow, "the Kummer comparison", and in the opposite direction, from (lim_m H¹(Φ_m,ℤ_p(1))⊗O*)^Δ onto U∞*⊗R. From §4.3 it takes only the route. Its own route already names every input it uses: §§1.1–1.3, 1.5, 2.1, PadicHodgeRegulators §1.4 and ClassFieldTheory Layer 7. Two repairs would work. One is to drop §§4.2 and 4.3 from the *Needs:* line and say "the Kummer map lim_m P_m⊗O* → lim_m H¹(Φ_m,ℤ_p(1))⊗O*" in the statement, keeping "the route of §4.3" as a prose pointer. The other is to keep both entries and mark them as cited for notation and route only.

## C02 — Untouched text: §0.2 cites “LocalFieldsRamification Layer 1” for facts that roadmap states elsewhere

This was raised in the previous review and is not repaired. A reader who follows the *Needs:* line of §0.2 (line 94) lands on that roadmap's layer about lower breaks of cyclic p-power extensions. That layer says nothing about what the route of §0.2 uses: that norms preserve the principal-unit filtration, and that principal units are pro-p. In LocalFieldsRamification the first fact is §0.2, “The unshifted norm inclusion”. The second is in its Tau Ceti contracts, as `TauCeti.unitFiltration_one_isProP`. The contract paragraph (line 1117) also speaks of “Layers 0–3”, and that roadmap has Layers 0–2. Citing “§0.2 and the Tau Ceti contract” in both places would make the pointer land.

## C03 — Untouched text: two supplier gaps are still declared, in §§4.1, 5.1 and 5.4 and in the contracts

`gap:quadratic-class-number-upper-bound` (lines 547, 638, 1187) and `gap:supersingular-trace-classes` (lines 656, 698, 798, 1163) are inherited from `main`. The repair is the usual one. State the class-number upper estimate as a new section at the end of ImaginaryQuadraticClassNumber H2, and the trace-class counts with their scalar-Frobenius representatives as a new section at the end of EllipticCurves Layer 3, then cite them. The open pull request #4811 does this for this README: its head has no gap token left in it. Nothing is asked of this pull request.

## N01 — Untouched text: README, throughout: locators into a text extraction

58 lines carry a locator of the form “BKO21 line 339” beside the theorem and printed-page locators. This was raised in the previous review and is not repaired. A reader holding the published article cannot resolve them. The new §4.6 has none.

## Previous findings

The previous review read the head of #4811, not this branch. It had no finding.

- C01, on #4811's description: does not apply to this pull request.
- C02: not repaired, in untouched text; carried over as C02.
- N01, on the labels of §4.1's class-number citation: written against #4811's text, which this head does not have; does not apply.
- N02: not repaired; carried over as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.6, level-n formula exp*(κ_n(x)) = π^(−n−1)δ_n(x)·ω_F | Kato's indexing K_n=Φ(F[π^n]) against Φ_n=Φ(F[π^(n+1)]); r=1; p=5, n=0,1 | Kato's factor π^(−n) at K_n becomes π^(−(n+1)) at Φ_n; coefficient −1/5 at n=0 and 1/25 at n=1, as in §§1.3 and 4.3 | agrees with BKO21 (3.6) through §1.3 | none |
| §4.6, character formula | Galois equivariance of exp*; levels n and n+1 | Σ_g χ(g)g(π^(−n−1)δ_n)ω_F = δ_χ ω_F by §1.3; Tr δ_(n+1)=πδ_n gives π^(−n−2)·π = π^(−n−1), independent of n | holds; weight χ(g), matching BKO21 p.949 | none |
| §4.6, twisting isomorphism (BKO21 (3.5)) | p=5; k=1,2; m=0,1 | F[π] is fixed over Φ_0 (Δ of order 24); F[π²] is moved over Φ_0 by a group of order 25 and fixed over Φ_1; so m≥k−1 | correct threshold; projection formula gives compatibility in m | none |
| §4.6, Check 1 | p=5, n=0, χ=1, x∈U∞* | Σ_(w∈F[π]) h(w)=πh(0) gives Tr δ_0=(π−1)δ=−6δ; π⁻¹(−6)=6/5=δ_1/δ; π⁰ gives −6; 5⁻¹ gives −6/5 | true; δ_0(x)=−δ(x)/4∈Φ is consistent | none |
| §4.6, Check 2 | x=(σ−1)y; χ(σ)=1 and χ(σ)=ζ_5 | δ_χ((σ−1)y)=(χ(σ)⁻¹−1)δ_χ(y): 0, then ζ_5⁴−1≠0 | true; the law lives on U∞*⊗R | none |
| §4.6, degenerate and coefficient cases | x=0; R=O[ζ_5] ramified | both sides 0; ζ_5⊗1−1⊗ζ_5≠0 is kept by the tensor-valued derivatives of §1.5 | no scalar collapse | none |
| §4.6, *Needs:* line (C01) | transitive needs through §§4.2, 4.3 | they reach §4.1 (with the class-number contract), NCM.0–NCM.2 and §2.5; the route itself names only §§1.1–1.3, 1.5, 2.1, PadicHodgeRegulators §1.4 and ClassFieldTheory Layer 7 | over-inclusive, no cycle | C01 |
| §4.2, relied on for the Kummer map | BKO21 §3.0.2, pp.952–953 | the composite ends in (lim H¹(Φ_n,ℤ_p(1))⊗T^(−1))^Δ ≅ U∞*⊗R, “from the Kummer map” | locator correct | none |
| Downstream consumers sentence (line 1066) | InertAnticyclotomicCMMainConjecture at this head | §2.2 is titled “Special values of the primitive class”; its *Needs:* (line 294) lists AnticyclotomicLocalUnits §4.6 | true; names only the consumer | none |
| §0.2 citation (C02) | Completed LocalFieldsRamification | Layer 1 is lower breaks (its line 367); §0.2 is the norm inclusion (line 321); `TauCeti.unitFiltration_one_isProP` is in its contracts (line 179); it has Layers 0–2 | pointer misses | C02 |
| Headline `exists_auxiliaryQuadraticField` (unchanged) | p=5 with ℚ(√−7); p=2 | X²−X+2 ≡ X(X−1) mod 2; −7≡3 mod 5 is a nonsquare (the squares are 1 and 4); h=1; no field works at p=2 | elaborates; type matches §4.1 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | PadicHodgeRegulators §1.4 | yes, on main | yes: dualExp K V : H¹(K,V)→Fil⁰D_dR(V) for a p-adic field and de Rham V, kernel H¹_g, the ordered positive adjunction for finite K/ℚ_p; geometric reciprocity fixed in its Conventions | K=Φ_n, V=O*(1)[1/p] de Rham |
| §4.6 | ClassFieldTheory Layer 7 | yes, on main (§7.1) | yes: absolute local Artin map; χ_cyc(Art_K(u))=N(u)⁻¹; `geometricArtinMap` as precomposition with inversion | used to convert rec_geo to Art_Φ |
| consumer line | InertAnticyclotomicCMMainConjecture §2.2 | yes, at this head | yes: applies §4.6 to ξ̃∈U∞*⊗_O R, then descends δ_χ by §§0.5, 1.4 | changed by this pull request |

- Source locators checked: 5. BKO21 (3.4) and (3.5) on printed p.952 (BKO21 lines 422–434); (3.6) on p.953 with the citation of [17, Th. 2.1.7, Ch. II] (lines 467–469); [17] is Kato93 (line 965); the δ_χ definition on p.949 (lines 287–294). The seeded sample lies outside the change except §4.2, which §4.6 relies on (row above).
- Cross-roadmap citations resolved: 3 rows, every one opened at `main` or at this head. Duplication search: no other roadmap on `main` or in this pull request states the Lubin–Tate dual-exponential law. NonordinaryCMSpecialValues §2.5 is the CM theta-function case, and PadicHodgeRegulators §2.4 is the cyclotomic case.
- Placement: §4.6 follows §4.5's *Needs:* line, before Layer 4's Examples, at the same heading level. “4.6” occurs nowhere in the README at the merge base. No old line changed except line 1066, which grew at its end inside Downstream consumers. No gap, HTML comment, hidden character or link was added.
- Record: no layer or item of the README at the merge base is removed or retitled. `Suggested.lean` is unchanged, with one declaration, and its elaborated type was compared with §4.1.
- Dependency check, run as prescribed: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`. There is no UPWARD or CYCLE line.
- Automatic checks: all pass, with one note on the bare `import Mathlib`, which is not a remark. Elaboration of `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean` with `lake env lean`: exit 0, with `sorry` the only warning (line 62).
- Nothing is changed outside the folders that the brief names as this pull request's own. The pull request text was read against this head: the row of the New units table, the count of 23 units in 9 suppliers, “Every cited roadmap is on `main`”, and no conflict with #4811 in this folder (that pull request conflicts only in Polylogarithms). All of them hold.

Downstream use: InertAnticyclotomicCMMainConjecture §2.2's identification of the χ-weighted sum with δ_χ(ξ̃)·ω, 6 clauses: ξ̃∈U∞*⊗_O R → §§0.2, 0.4 and the consumer's §2.1; R the integer ring of a finite L/Φ → §4.6's hypothesis; χ finite on Γ⁻, inflated → §§1.3, 4.6; Σ_g χ(g)exp*(gκ_n(ξ̃)) = δ_χ(ξ̃)ω_F → §4.6; ω_F ↔ ω → the consumer's §0.4; δ_χ(ξ̃)=δ_χ(ξ) → §§0.5, 1.4.

Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts and ModularIwasawaMainConjecturesPartII. The one object added here, the Lubin–Tate dual-exponential reciprocity law for local units, is owned here; InertAnticyclotomicCMMainConjecture consumes it, and the other two do not state it. No cited id is dropped by an open pull request, and no other pull request adds a §4.6 here.

Source independence: changed passages only; 4 passages (the statement, the route, the two Checks) compared with 2 sources (BKO21; Kato93 cited by locator, unread), none shared beyond forced notation; largest share BKO21, 108 of 182 source mentions; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap's end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021). §4.6 is the explicit reciprocity law of Wiles (1978) in Kato's form (1993) that those authors use for their (3.6). Rests on the README's Summary and BKO21 §3.0.2.

## Not verifiable

- Kato93, Chapter II, Theorem 2.1.7: settled as uncertified. The π^(−n−1) normalization and the sign were checked against BKO21's use of it in (3.6) and against §1.3's δ_χ, not against Kato's text.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap's folder (it keeps other roadmaps from being edited unreviewed), run by hand without the list of this pull request's own folders, reported the sixteen other roadmap folders it adds or changes; each is one of this pull request's own roadmaps with a review of its own, so none is a change outside the folder, and the automatic run that knows them passed.

## Source issues

- none

## For the human reviewers

- none
