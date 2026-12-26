# Review of QuadraticFormInvariantsPartII (pull request #8690 at 83bf1ce)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `15e52f0`. The change is a supplier addition: §6.6 (for a henselian valuation ring of residue characteristic zero, the coefficient fields are exactly the maximal subfields of the ring, and every subfield of the ring lies in one) and the matching theorem `bijective_residue_iff_maximal` in `Suggested.lean`. The folder's text is the same as at the head the previous review read; the statement, its route, the locator (ADH, Proposition 3.3.8 with Lemma 3.3.9, pp. 117–118) and the four Checks were recomputed and hold, the file elaborates, and the dependency and section checks report nothing. Accepted, with three small corrections and no format note, none blocking: the previous review's three corrections stand unrepaired, one about the lists the addition leaves unrecorded and two about untouched text for a separate pull request. Nothing is left for a human to decide.

## C01 — The References and Downstream consumers lists do not record the addition

The new §6.6 cites Aschenbrenner, van den Dries and van der Hoeven by full title inline (line 1635), but `## References` has no entry for that book, so a reader who looks there for the sources this roadmap uses does not find it or the edition whose page numbers are cited. Likewise `## Downstream consumers` (lines 1760–1771) does not name ValuationsOfOrderedFields, which cites §§6.1 and 6.6 in its 3.3. Two added list lines repair both. Under References, for example: "**adh** — Matthias Aschenbrenner, Lou van den Dries and Joris van der Hoeven, *Asymptotic Differential Algebra and Model Theory of Transseries*, Annals of Mathematics Studies 195, Princeton University Press (2017); read as arXiv:1509.02588v7, whose page numbers are cited. Proposition 3.3.8 and Lemma 3.3.9 (p. 117, proof p. 118)." Under Downstream consumers: "`ValuationsOfOrderedFields` uses coefficient fields (6.1) and their characterisation as the maximal subfields of the valuation ring (6.6) for the fields of representatives of convex valuation rings (its 3.3)."

## C02 — Untouched text: README §3.3 keeps the inherited supplier gap `gap:rost-cycle-modules`

The *Needs* line of 3.3 (lines 943–944) and the sentence "What MotivesAndAlgebraicCycles must provide" under `### From TauCetiRoadmap.MotivesAndAlgebraicCycles` (line 2111) still ask that roadmap for Rost's cycle modules over a perfect field: the cycle complexes with coefficients, their Gersten resolution, homotopy invariance and contraction, and the unramified mod-two Milnor sheaf as a cycle-module sheaf. The repair is to state them in MotivesAndAlgebraicCycles as a new section at the end of its Layer 0, the layer of its §0.5b, and cite that section from 3.3; or to state them in this roadmap if they are special to it. This is for a separate pull request.

## C03 — Untouched text: `Suggested.lean` module docstring: Milnor K-theory of a field is at the pins

The docstring lists `Kₙᴹ(F)/2 ≅ Iⁿ/Iⁿ⁺¹` among the headlines that cannot be stated, on the ground that Milnor K-theory of a field is not at the pins (lines 46–48). The pinned Tau Ceti has `TauCeti.MilnorK` with `symbol` and the graded pieces `degree` (`TauCeti/RingTheory/MilnorK/Basic.lean`) and the quotient by two, `ModTwo` with `ModTwo.mk` (`TauCeti/RingTheory/MilnorK/ModTwo.lean`). So either state the isomorphism sending a symbol to its Pfister class, beside the cohomological form already stated, or correct the docstring's reason. This is for a separate pull request.

## Verified sound

Previous review (at 9d03372, accepted): no finding to repair. Its small corrections C01, C02, C03 are not repaired: the folder's two files are unchanged since that head (the only change since is two lines of `TauCetiRoadmap/ValuationsOfOrderedFields/README.md`), and they are raised again above under the same numbers.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.6 (⇒): coefficient field ⇒ maximal | `ℚ(s)((t))`, `C = ℚ(s + t)`; trivial valuation `O = K` | Image of `C` is `ℚ(s) = κ`; a field `E′ ⊇ C` in `O` injects into `κ`, so `E′ = C`. `O = K`: bijective ⇔ `C = K` ⇔ maximal | holds, uses neither hypothesis | none |
| §6.6 (⇐): maximal ⇒ coefficient field | `ℚ[[t]]`; `ℚ(√2)[[t]]` with `C = ℚ` | `ℚ[[t]]`: only subfield `ℚ`, image `ℚ = κ`. `ℚ(√2)[[t]]`: `X² − 2` has root `√2 ∈ O`, so `ℚ` not maximal, image `ℚ ≠ κ` | holds | none |
| §6.6 route: injectivity on subfields | `c ∈ C∖{0}` | `c⁻¹ ∈ C ⊆ O`, so `c ∈ Oˣ`, residue nonzero | true | none |
| §6.6 route: transcendental step | `x ∈ O`, residue transcendental over `C̄` | `g(x)` has residue `ḡ(x̄) ≠ 0`, a unit; `C(x) ⊆ O` strictly larger | true | none |
| §6.6 route: algebraic step by Hensel | `μ` separable (char `κ = 0`), monic lift `f ∈ C[X]` | simple residual root `ξ` lifts to `y ∈ O`; `C[y]` a field in `O`; maximality gives `y ∈ C`, `ξ ∈ C̄` | true | none |
| §6.6 last clause (Zorn) | `ℚ ⊆ ℚ(s)((t))` | chain union of subfields in `O` is a subfield in `O`; `ℚ` lies in both `ℚ(s)`, `ℚ(s+t)` | true | none |
| Mixed characteristic | `ℤ_p ⊆ ℚ_p` | every subfield contains `1/p ∉ ℤ_p`; residue characteristic `p` is excluded by the hypothesis | consistent | none |
| Check 1 | `ℚ((t))` | a subfield of `ℚ[[t]]` contains `ℚ` and injects into `κ = ℚ`, so equals `ℚ` | true | none |
| Check 2 | `ℚ(s)((t))` | `g(s+t)` has residue `g(s) ≠ 0`; both images `ℚ(s)`; agrees with the Check of 6.1 (line 1498) | true | none |
| Check 3 (henselianity) | `O = ℚ[x]_(x²−2)`, `h = x` | residue `√2`, `q = X² − 2`, `q(x) ∈ 𝔪∖{0}`, inverse ∉ `O`; `ℚ` maximal, image `ℚ ≠ ℚ(√2)`; `√2 ∉ ℚ(x)` | true | none |
| Check 4 (residue char 0) | `p = 2`, `𝔽₂(s)((t))` | `y² = s² + t` impossible: squares are series in `t²`, `t`-coefficient 0 against 1 | true | none |
| Lean ↔ README | elaborated type of `bijective_residue_iff_maximal` | binders `O`, `[HenselianLocalRing O]`, `[CharZero κ]`, `C`, `hC`; Bijective residue on `C` ↔ `Maximal (· ⊆ O) C` | same generality | none |
| One-tactic probe | `simp` on a scratch copy | `simp` made no progress | not padding | none |

- Locators: 1 checked against the text: ADH Proposition 3.3.8 and Lemma 3.3.9 with both proofs (adh lines 6488–6516; the proposition on the page before printed p. 118, where its proof stands). The source proves "maximal ⇒ lift" under "henselian of equicharacteristic zero"; the converse and the Zorn clause are derived in §6.6's route. No locator is flagged unverified; none of the 15 seeded-sample targets lies in or is affected by the change. The locator is the one ValuationsOfOrderedFields' README gives (its 3.3 and References).
- Library declarations opened at the pins: Mathlib `zorn_le_nonempty₀` (`Order/Zorn.lean`), `Subfield.mem_iSup_of_directed` (`Algebra/Field/Subfield/Basic.lean`), `HenselianLocalRing`, `HenselianLocalRing.TFAE` (`RingTheory/Henselian.lean`); Tau Ceti `MilnorK`, `MilnorK.ModTwo.mk`.
- Duplication by object: no coefficient-field or maximal-subfield statement for valuation rings in the pinned Mathlib or Tau Ceti; on main, "maximal subfield" occurs only for division algebras, and AxKochenErshov mentions a lifted residue field without this characterisation.
- Cross-roadmap citations: §6.6 cites none; the citation of §6.6 from ValuationsOfOrderedFields 3.3 resolves at this head. Sign check of the README: 0 problems.
- Automatic checks: all passed. Dependency check: `depcheck: 150 roadmaps, 779 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 15e52f010100 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean`: 20 warnings, all `declaration uses sorry`, no error.
- Record: no layer or item removed, retitled or renumbered; §6.6 follows the Checks of 6.5 and precedes Layer 6's Examples; no fingerprint changes; nothing changes outside the pull request's three folders.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.6 | 6.1 (this roadmap) | yes, Layer 6 | yes: coefficient field = subfield of `O` mapping isomorphically onto `κ` | §6.6 cites no other roadmap |

Downstream use: ValuationsOfOrderedFields 3.3, "a maximal subfield C of a convex henselian valuation ring maps isomorphically onto the residue field", 4 clauses: henselian → ValuationsOfOrderedFields 3.2; residue characteristic 0 → ValuationsOfOrderedFields 2.1; C maximal among subfields in the ring → Mathlib `Maximal`; residue map bijective on C → §6.6.

Pull request's text: the title and description are of ValuationsOfOrderedFields and name this addition correctly ("`TauCetiRoadmap/QuadraticFormInvariantsPartII` §6.6 (new sections at the end of a layer … nothing else in those folders changes)"); the head agrees. The shared-folder paragraph orders the other open change to this folder first.

Overlap check: read LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariants, RealSurfacePeriodIndex (and AxKochenErshov); nothing shared: the first uses coefficient fields of completed local rings of smooth points only, the others state nothing on residue lifts.

Source independence: changed passages only; 7 passages of §6.6 (statement, two halves of the route, two API bullets, the Checks, the Lean docstring) compared with 1 source, ADH pp. 117–118; longest shared run 3 words; largest share of the README's locators ekm, about half; contents not compared, since the change adds, removes and reorders no layer.

Research link: Layer 6 carries Dittmann and Pop's dimension theorem (Dittmann–Pop 2023, Proposition 3.2(3)) for their characterisation of finitely generated fields; the added §6.6 is Aschenbrenner–van den Dries–van der Hoeven 2017, Proposition 3.3.8, used by ValuationsOfOrderedFields for fields of representatives. Rests on the README's Summary and ADH pp. 117–118.

Scope: mainstream mathematics — the added §6.6 is ADH Proposition 3.3.8 (Ann. of Math. Studies 195, Princeton UP, 2017); the headlines rest on Dittmann–Pop (Ann. of Math. 198, 2023), Morel (Rend. Sem. Mat. Univ. Padova 114, 2005) and EKM (AMS, 2008); venues as the previous review verified them from the texts; no author matches CBirkbeck.

## Not verifiable

- The page numbers of the Princeton edition of ADH: not read. The README cites the arXiv v7 numbering and says so.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
