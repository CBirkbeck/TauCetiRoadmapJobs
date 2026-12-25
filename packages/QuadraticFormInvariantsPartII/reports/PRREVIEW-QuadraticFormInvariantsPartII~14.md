# Review of QuadraticFormInvariantsPartII (pull request #8690 at 9d03372)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `15e52f0`. The change is a supplier addition. It adds §6.6 to this roadmap: for a henselian valuation ring whose residue field has characteristic zero, the coefficient fields are exactly the maximal subfields of the ring, so every subfield of the ring lies in a coefficient field. It also adds the matching theorem `bijective_residue_iff_maximal` to `Suggested.lean`. Both are correct and in this roadmap's generality. The locator (ADH, Proposition 3.3.8 with Lemma 3.3.9, pp. 117–118) supports the statement as written, and all four Checks hold when computed. The new theorem elaborates, no one-tactic proof closes it, and Mathlib, Tau Ceti and the other roadmaps do not state it already. Accepted, with three small corrections and no format note, none of them blocking: one asks for the reference and consumer lines the addition leaves out of this roadmap's own lists, and two concern untouched text and are for a separate pull request. Nothing is left for a human to decide.

## C01 — The References and Downstream consumers lists do not record the addition

The new §6.6 cites Aschenbrenner, van den Dries and van der Hoeven by full title inline, but `## References` (lines 2142–2190) has no entry for that book. So a reader who looks up the sources this roadmap uses there does not find it, and does not learn which edition's page numbers are cited. Likewise, `## Downstream consumers` (lines 1760–1771) does not name ValuationsOfOrderedFields, which cites §§6.1 and 6.6 in its 3.3. Two added list lines would fix both. Under References, for example: "**adh** — Matthias Aschenbrenner, Lou van den Dries and Joris van der Hoeven, *Asymptotic Differential Algebra and Model Theory of Transseries*, Annals of Mathematics Studies 195, Princeton University Press (2017); read as arXiv:1509.02588v7, whose page numbers are cited. Proposition 3.3.8 and Lemma 3.3.9 (p. 117, proof p. 118)." Under Downstream consumers: "`ValuationsOfOrderedFields` uses coefficient fields (6.1) and their characterisation as the maximal subfields of the valuation ring (6.6) for the fields of representatives of convex valuation rings (its 3.3)."

## C02 — Untouched text: README §3.3 keeps the inherited supplier gap `gap:rost-cycle-modules`

The *Needs* line of 3.3 (lines 943–944) and the sentence "What MotivesAndAlgebraicCycles must provide" under `### From TauCetiRoadmap.MotivesAndAlgebraicCycles` (line 2111) still ask that roadmap for Rost's cycle modules over a perfect field: the cycle complexes with coefficients, their Gersten resolution, homotopy invariance and contraction, and the unramified mod-two Milnor sheaf as a cycle-module sheaf. No section of MotivesAndAlgebraicCycles on main states them, and no other roadmap on main or at an open head does either. The repair is to state them in MotivesAndAlgebraicCycles as a new section at the end of its Layer 0, the layer of its §0.5b Gersten residues, and cite that section from 3.3; or to state them in this roadmap if they are special to it. This is for a separate pull request.

## C03 — Untouched text: `Suggested.lean` module docstring: Milnor K-theory of a field is at the pins, so Milnor's original form is statable

The docstring lists `Kₙᴹ(F)/2 ≅ Iⁿ/Iⁿ⁺¹` among the headlines that cannot be stated, on the ground that Milnor K-theory of a field is not at the pins (lines 47–49). The pinned Tau Ceti has `TauCeti.MilnorK`, with `TauCeti.MilnorK.symbol` and the graded pieces `TauCeti.MilnorK.degree` (`TauCeti/RingTheory/MilnorK/Basic.lean`), and the quotient by two, `TauCeti.MilnorK.ModTwo` with `ModTwo.mk` (`TauCeti/RingTheory/MilnorK/ModTwo.lean`). So either state the isomorphism that sends a symbol to its Pfister class, beside the cohomological form already stated, or correct the docstring's reason. This is for a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.6 (⇒): coefficient field ⇒ maximal | `K = ℚ(s)((t))`, `C = ℚ(s + t)`; trivial valuation `O = K` | Image of `ℚ(s+t)` is `ℚ(s) = κ`. A field `E′ ⊇ C` inside `O` injects onto `κ`, so `E′ = C`. For `O = K`: bijective ⇔ `C = K` ⇔ maximal | holds, needs neither hypothesis | none |
| §6.6 (⇐): maximal ⇒ coefficient field | `O = ℚ[[t]]`; `O = ℚ(√2)[[t]]` with `C = ℚ` | `ℚ[[t]]`: the only subfield is `ℚ`, image `ℚ = κ`. `ℚ(√2)[[t]]`: `ξ = √2`, `X² − 2` has root `√2 ∈ O`, so `ℚ` is not maximal (image `ℚ ≠ κ`) | holds | none |
| §6.6 route: residue map injective on subfields of `O` | `c ∈ C∖{0}` | `c⁻¹ ∈ C ⊆ O`, so `c` is a unit and its residue is nonzero | true | none |
| §6.6 route: algebraic case by Hensel | `μ` separable since char `κ = 0` | Monic lift `f`, simple root `ξ`; `HenselianLocalRing.TFAE` (2) gives `y ∈ O` with residue `ξ`; `C[y] = C(y) ⊆ O` | true | none |
| §6.6 Zorn clause | `C₀ = ℚ` in `ℚ(s)((t))`; chains | A chain's union of subfields inside `O` is a subfield inside `O`; `ℚ` lies in both `ℚ(s)` and `ℚ(s+t)` | true; `zorn_le_nonempty₀` gives a maximal element above `C₀` | none |
| Mixed characteristic (excluded) | `ℤ_p ⊆ ℚ_p` | Every subfield contains `ℚ ∋ 1/p ∉ ℤ_p`: no subfield lies in `O`; `[CharZero κ]` excludes this | consistent | none |
| Check 1 | `ℚ((t))` | A subfield of `ℚ[[t]]` injects into `ℚ` and contains `ℚ`, so it equals `ℚ`; bijective and maximal | true | none |
| Check 2 | `ℚ(s)((t))` | `g(s+t)` has residue `g(s) ≠ 0`, so `ℚ(s+t) ⊆ O`; both images are `ℚ(s)` | true | none |
| Check 3 (henselianity needed) | `O = ℚ[x]_(x²−2)`, `h = x` | Residue `√2`, `q = X² − 2`, `q(x) ∈ m∖{0}`, `1/(x²−2) ∉ O`; maximal `ℚ` has image `ℚ ≠ ℚ(√2)`; `√2 ∉ ℚ(x)` | true | none |
| Check 4 (residue char 0 needed) | `p = 2`, `𝔽₂(s)((t))` | `𝔽₂(s²+t) ⊆ O`; `y² = s² + t` is impossible: a square `Σaᵢ²t²ⁱ` has `t`-coefficient 0, while `s² + t` has 1 | true | none |
| Lean ↔ README | elaborated type of `bijective_residue_iff_maximal` | Binders `O`, `[HenselianLocalRing ↥O]`, `[CharZero κ]`, `C`, `hC`; conclusion is Bijective residue on `C` ↔ `Maximal (· ⊆ O) C` | same generality as the README | none |
| One-tactic probe | `simp`, `aesop` on a copy | `simp`: no progress; `aesop`: both directions left open | not padding | none |

- Locators: 1 checked against the text: ADH, Proposition 3.3.8 and Lemma 3.3.9 with their proofs, printed pp. 117–118 of arXiv v7 (ADH lines 6488–6516). The hypothesis "henselian of equicharacteristic zero" matches "residue characteristic zero". No locator is flagged as unverified, and none of the 15 seeded-sample targets lies in or is affected by the change.
- Library declarations opened at the pins: Mathlib `zorn_le_nonempty₀` (`Order/Zorn.lean`), `Subfield.mem_iSup_of_directed` (`Algebra/Field/Subfield/Basic.lean`), `HenselianLocalRing` and `HenselianLocalRing.TFAE` (`RingTheory/Henselian.lean`), `IsLocalRing.ResidueField` and `IsLocalRing.residue` (`RingTheory/LocalRing/ResidueField/Defs.lean`); Tau Ceti `TauCeti.MilnorK` and `TauCeti.MilnorK.ModTwo.mk`.
- Duplication by object: no coefficient-field or residue-lift statement in Mathlib or Tau Ceti. AxKochenErshov Layer 4 states only that a lift exists. No roadmap on main, at an open head or in a board package states the characterisation by maximal subfields.
- Cross-roadmap citations: §6.6 cites none. The one citation of §6.6, from ValuationsOfOrderedFields 3.3, resolves at this head.
- Automatic checks: all passed. Dependency check: `depcheck: 124 roadmaps, 571 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 15e52f010100 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 20 warnings, all `declaration uses sorry`, including one at the new theorem (line 401). The new theorem lies inside the file's public section. Its elaborated type was compared with §6.6: no binder is lost.
- Record: no layer or item removed, retitled or renumbered. §6.6 follows the Checks of 6.5 and precedes Layer 6's Examples. The README at the merge base mentions no id 6.6. Nothing changes outside the three folders of this pull request.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.6 | 6.1 (this roadmap) | yes, Layer 6 | yes: a coefficient field is a subfield of `O` mapping isomorphically onto `κ` | only the term is used; §6.6 cites no other roadmap |
| ValuationsOfOrderedFields 3.3 | QuadraticFormInvariantsPartII §6.6 | yes, at this head | yes: henselian, residue characteristic 0, maximal ⇔ coefficient field | consumer's use; its 3.2(a) and 2.1(d) supply the hypotheses |

Downstream use: ValuationsOfOrderedFields 3.3(b), "a maximal subfield C of a convex henselian valuation ring A maps isomorphically onto the residue field", has 4 clauses. A henselian → ValuationsOfOrderedFields 3.2(a); residue characteristic 0 → ValuationsOfOrderedFields 2.1(d); C maximal among subfields inside A → Mathlib `Maximal`, `zorn_le_nonempty₀`; π restricted to C bijective → QuadraticFormInvariantsPartII §6.6.

Overlap check: read LogicAndDefinabilityInNumberTheoryPartII (main, #7211, #6810), QuadraticFormInvariants (main, #5447, #6810, #7831), RealSurfacePeriodIndex (main), and also AxKochenErshov. Nothing is shared. LogicAndDefinabilityInNumberTheoryPartII uses coefficient fields of complete regular local rings (Cohen's theorem), AxKochenErshov Layer 4 states only that a lift exists, and the other two have no statement on residue lifts. #7211 changes §6.3 and Layer 6's Dependencies but not the place where §6.6 is inserted, and the description orders it first.

Source independence: changed passages only. 7 passages of §6.6 (the statement, the two halves of the route, the two API bullets, the four Checks taken together, the Lean docstring) were compared with 1 source, ADH pp. 117–118. The longest shared run is 3 words ("transcendental over C̄"), and the Checks have no counterpart in the source. Largest share of the README's locators: ekm, about 47 of about 90. Contents not compared: the change adds, removes and reorders no layer.

Research link: Layer 6 carries Dittmann and Pop's dimension theorem (Dittmann–Pop 2023, Proposition 3.2(3)), the key step of their characterisation of finitely generated fields by one sentence. The added §6.6 is Aschenbrenner–van den Dries–van der Hoeven 2017, Proposition 3.3.8, which ValuationsOfOrderedFields uses for fields of representatives of convex valuation rings. Rests on the README's Summary and ADH pp. 117–118.

Scope: mainstream mathematics — the added §6.6 is ADH Proposition 3.3.8 (Ann. of Math. Studies 195, Princeton UP, 2017); the headlines rest on Dittmann–Pop (Ann. of Math. 198, 2023), both verified from arXiv journal references, Morel (Rend. Sem. Mat. Univ. Padova 114, 2005, its first page), and EKM (AMS, 2008); no author matches CBirkbeck.

## Not verifiable

- The page numbers of the Princeton edition of ADH: not read. The README cites the arXiv v7 numbering and says so.
- LeanSearch was not available for the new declaration's docstring. Mathlib and Tau Ceti were searched by text at the pins instead.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
