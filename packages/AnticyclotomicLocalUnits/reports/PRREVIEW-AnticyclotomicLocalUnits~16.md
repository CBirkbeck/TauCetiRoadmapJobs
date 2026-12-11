# Review of AnticyclotomicLocalUnits (pull request #5277 at 5eb64da)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `9c39f15`. They add one section, §4.6 (Wiles's reciprocity law in dual-exponential form for every element of U∞*⊗_O R), and one sentence naming InertAnticyclotomicCMMainConjecture §2.2 as its consumer; the folder's text is the same as at the head read before. The level-n formula, the character formula, the threshold of the twisting isomorphism and both Checks were recomputed and agree with §§1.2–1.4, §4.3 and BKO21 (3.5)–(3.6); the two supplier citations state what the section uses; the build and the dependency check pass. Accepted with no finding; three small corrections (one on the *Needs:* line of §4.6, two on untouched text) and one format note on untouched text, none blocking. Nothing is left for a human to decide.

## C01 — The *Needs:* line of §4.6 makes a local law wait for the auxiliary CM field of §4.1 and the CM supplier sections

§4.6 says of itself that no auxiliary field, CM character or CM coefficient identification enters, yet its *Needs:* line (line 630) lists §4.2 and §4.3. Through §4.2's *Needs:* (line 572) it then depends on §4.1 and its class-number contract, and through §4.3's (line 587) on NonordinaryCMSpecialValues NCM.0–NCM.2 and on §2.5. An implementer of §4.6 is therefore held behind the CM construction, and §4.3, the special case, could not later be deduced from §4.6 without a cycle.

What §4.6 takes from the two sections is small: from §4.2 the Kummer map (which §4.2 names only as its last arrow, in the opposite direction), and from §4.3 the route. The route of §4.6 already names its real inputs: §§1.1–1.3, 1.5, 2.1, PadicHodgeRegulators §1.4 and ClassFieldTheory Layer 7. Either drop §§4.2 and 4.3 from the *Needs:* line and write the Kummer map out in the statement ("the Kummer map lim_m P_m⊗O* → lim_m H¹(Φ_m,ℤ_p(1))⊗O*"), keeping "the route of §4.3" as a pointer in prose, or keep both entries and mark them as cited for notation and route only.

## C02 — Untouched text: §0.2 cites “LocalFieldsRamification Layer 1” for facts that roadmap states elsewhere

The *Needs:* line of §0.2 (line 94) sends the reader to that roadmap's layer on lower breaks of cyclic p-power extensions, which says nothing about what §0.2 uses: that norms preserve the principal-unit filtration and that principal units are pro-p. In LocalFieldsRamification the first is its §0.2, “The unshifted norm inclusion”, and the second is `TauCeti.unitFiltration_one_isProP` in its Tau Ceti contracts. The contract paragraph (line 1117) also speaks of “Layers 0–3” of a roadmap that has Layers 0–2. Citing “§0.2 and the Tau Ceti contract” in both places would make the pointer land. For a separate pull request.

## C03 — Untouched text: two supplier gaps are still declared, in §§4.1, 5.1 and 5.4 and in the contracts

`gap:quadratic-class-number-upper-bound` (lines 547, 638, 1187) and `gap:supersingular-trace-classes` (lines 656, 698, 798, 1163) are inherited from `main`. The repair is the usual one: state the class-number upper estimate as a new section at the end of ImaginaryQuadraticClassNumber H2 and the trace-class counts with scalar-Frobenius representatives as a new section at the end of EllipticCurves Layer 3, and cite them. The open pull request #4811 does so for this README (its head has no gap token left in it, and it merges cleanly with this head in this folder). Nothing is asked of this pull request.

## N01 — Untouched text: README, throughout: locators into a text extraction

58 lines carry a locator of the form “BKO21 line 339” beside the theorem and printed-page locators; a reader holding the published article cannot resolve them. The new §4.6 has none.

## Previous findings

The previous review of this folder had no finding.

- C01 (the *Needs:* line of §4.6): not repaired; line 630 still reads “§4.2; §4.3; §1.1; …”. Kept as C01.
- C02 (§0.2's supplier layer): not repaired, untouched text; kept as C02.
- C03 (the two inherited gaps): unchanged, untouched text; kept as C03.
- N01 (extraction-line locators): not repaired, untouched text; kept as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.6, level-n formula exp*(κ_n(x)) = π^(−n−1)δ_n(x)·ω_F | p=5, n=0,1; x=0; comparison with §4.3 and §1.3 | coefficient (−5)⁻¹=−1/5 at n=0, (−5)⁻²=1/25 at n=1, the values of §4.3's Check; both sides 0 at x=0 | agrees with §§1.3, 4.3 and BKO21 (3.6) | none |
| §4.6, character formula | Galois equivariance of exp* with ω_F fixed; levels n, n+1 | Σ_g χ(g)·g(π^(−n−1)δ_n(x))ω_F is §1.3's δ_χ(x)ω_F; Tr δ_(n+1)=πδ_n gives π^(−n−2)·π=π^(−n−1) | holds, independent of n; weight χ(g) as in BKO21 p.949 | none |
| §4.6, twisting isomorphism | k=1,2; m=0,1 with Φ_m=Φ(F[π^(m+1)]) | T/π^k=F[π^k] is fixed by G_(Φ_m) exactly when m+1≥k; F[π²] is not fixed over Φ_0 | threshold m≥k−1 correct | none |
| §4.6, Check 1 | p=5, n=0, χ=1 | |F[π]∖0|=24=|Δ|; Σ_(w≠0)h(w)=(π−1)h(0)=−6δ; π⁻¹·(−6)=6/5=1+p⁻¹; with π⁰: −6; with p⁻¹: −6/5 | true, and it separates the two wrong normalizations | none |
| §4.6, Check 2 | x=(σ−1)y; χ(σ)=1; χ(σ)=ζ of order 5 | δ_χ(σy)−δ_χ(y)=(χ(σ)⁻¹−1)δ_χ(y): 0, then (ζ⁴−1)δ_χ(y), ζ⁴≠1 | true | none |
| §4.6, coefficients | R=O; R=O[ζ_5] | reduction to R=O by R-linearity; tensor-valued δ_χ of §1.5 keeps ζ_5⊗1−1⊗ζ_5≠0 | no scalar collapse | none |
| §4.6, *Needs:* line (C01) | closure through §§4.2, 4.3 | reaches §4.1, NCM.0–NCM.2, §2.5; the route names only §§1.1–1.3, 1.5, 2.1 and the two suppliers | over-inclusive, no cycle | C01 |
| §4.2 (sampled; §4.6 relies on its Kummer map) | BKO21 §3.0.2 | composite ends at the Δ-invariants ≅ U∞*⊗R “from the Kummer map” (BKO21 lines 438–464); (3.5) on printed p.952 | locator correct | none |
| §4.3 (sampled; §4.6 extends it) | BKO21 (3.4)–(3.6) | (3.4) p.952 (BKO21 line 423); (3.6) p.953 with Wiles's law via [17, Th. 2.1.7, Ch. II] = Kato93 (lines 467–469, 965) | locators correct | none |
| Downstream consumers sentence (line 1066) | InertAnticyclotomicCMMainConjecture at this head | its §2.2 “Special values of the primitive class” applies §4.6 to ξ̃ (line 286); *Needs:* (line 294) lists §4.6 | true; names only the consumer and the section | none |
| §0.2 citation (C02) | Completed LocalFieldsRamification | Layer 1 = lower breaks (its line 367); §0.2 = norm inclusion (line 321); pro-p declaration in contracts (line 179); Layers 0–2 only | pointer misses | C02 |
| Headline `exists_auxiliaryQuadraticField` (unchanged) | p=5, ℚ(√−7) | −7≡1 mod 8 so 2 splits; −7≡3 mod 5, a nonsquare, so 5 inert; h=1 | elaborated type matches §4.1 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | PadicHodgeRegulators §1.4 | yes, on main | yes: `dualExp K V` for a p-adic field K and de Rham V, kernel H¹_g, the ordered adjunction Q_W(x,exp*(y))=P_W(exp x,y) | K=Φ_n, V=O*(1)[1/p] |
| §4.6 | ClassFieldTheory Layer 7 | yes, on main (§7.1) | yes: absolute local Artin map, χ_cyc(Art_K(u))=N(u)⁻¹, `geometricArtinMap` as precomposition with inversion | converts rec_geo to Art_Φ |
| consumer line | InertAnticyclotomicCMMainConjecture §2.2 | yes, at this head | yes | changed by this pull request |

- Source locators checked against the text: 5 (BKO21 (3.4), (3.5), (3.6), the Kato reference [17], the δ_χ definition on p.949, BKO21 lines 287–294). Of the seeded sample only §§4.2 and 4.3 lie in text the change affects; both are rows above.
- Cross-roadmap citations resolved: 3, each opened on `main` or at this head. Duplication by object: NonordinaryCMSpecialValues §2.5 (height-one theta-function law) and §2.8 (the global class, BKO21 (3.4)) and PadicHodgeRegulators §2.4 (cyclotomic Kummer classes) do not state the Lubin–Tate law for an arbitrary local unit.
- Placement: §4.6 follows §4.5's *Needs:* line, before Layer 4's Examples, at the level of §4.5; “4.6” occurs nowhere else in the README. The only old line changed is line 1066, grown at its end inside Downstream consumers. No gap, HTML comment or record line is added; both source locators of §4.6 are ones §4.3 already gives.
- Record: no layer or item of the README at the merge base is removed or retitled; `Suggested.lean` is unchanged (one declaration).
- Dependency check, run as prescribed: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass (one note on the bare `import Mathlib`, not a remark). `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` at line 62 the only warning.
- Pull request text against this head: the table row “AnticyclotomicLocalUnits | §4.6 | InertAnticyclotomicCMMainConjecture” holds; the table sums to 24 units in 11 suppliers as the text says; “#4811 edits … AnticyclotomicLocalUnits … none conflicts” holds (a trial merge with #4811's head conflicts only in Polylogarithms). Nothing outside the pull request's own folders is changed.

Downstream use: InertAnticyclotomicCMMainConjecture §2.2, Σ_g χ(g)exp*(g·κ_n(ξ̃)) = δ_χ(ξ̃)·ω, 6 clauses: ξ̃∈U∞*⊗_O R → §§0.2, 0.4 and the consumer's §2.1; R the integer ring of a finite L/Φ → §4.6's hypothesis; χ finite on Γ, inflated → §§1.3, 4.6; the identity → §4.6; ω_F ↔ ω → the consumer's §0.4; δ_χ(ξ̃)=δ_χ(ξ) → §§0.5, 1.4.

Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; the one object added, the Lubin–Tate dual-exponential law for local units, is owned here and consumed by InertAnticyclotomicCMMainConjecture; the other two do not state it. No cited id is dropped by an open pull request and no other pull request adds a §4.6 here.

Source independence: changed passages only; 4 passages (statement, route, two Checks) compared with 2 sources (BKO21 read; Kato93 by locator, unread), none shared beyond forced notation; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); §4.6 is Wiles's explicit reciprocity law (1978) in Kato's form (1993), which they use for their (3.6). Rests on the README's Summary and BKO21 §3.0.2.

## Not verifiable

- Kato93, Chapter II, Theorem 2.1.7: settled as uncertified. The π^(−n−1) normalization was checked against BKO21's use of it in (3.6) and against §1.3's definition of δ_χ, not against Kato's text.

## Source issues

- none

## For the human reviewers

- none
