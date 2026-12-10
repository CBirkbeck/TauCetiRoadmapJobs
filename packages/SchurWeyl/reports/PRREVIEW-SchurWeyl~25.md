# Review of SchurWeyl (pull request #5317 at 5c0b808)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 81 changed lines since `32c9f79`. Checked: the two new sections of Layer 7, the guide sentence, the consumer line and the scope line; the module docstring that the change contradicts; and the description. The Littlewood–Richardson rule in `Λ_R` (§7.10) and the reverse-complement law for evacuation (§7.11) are true as stated. Their routes follow from §§7.1–7.2, 7.5 and the pinned declarations, and every Check was recomputed and holds. No finding. Five small corrections and no format note. None blocks: the four names of §§7.10–7.11 in code font are declared nowhere; the docstring's reasons for leaving `Λ_R` and RSK unstated are false at the pin; §7.10 cites the pinned finite rule but counts with a different tableau carrier; one sentence of the description; and one untouched-text duplication. The previous review had no finding. One point of testing is left for the human reviewers.

## C01 — The four theorem names that §§7.10–7.11 set in code font are declared nowhere, although `stableLittlewoodRichardson` can be stated at the pins

A reader who searches for `stableLittlewoodRichardson` (§7.10, lines 844 and 857), `evac_transpose`, `rsk_reverseComplement` or `evac_eq_semistandardEvac` (§7.11, lines 880, 886, 891) finds nothing, and so cannot tell a proposal from a declaration. Elsewhere the roadmap declares each name of its own that it sets in code font (`littlewoodRichardson` and `lrCoefficient` of §7.2 are in `Suggested.lean`). None of the four is in `Suggested.lean`. The first can be stated now: the following elaborates against this file and the pinned Tau Ceti, with only the `sorry` warning (it elaborates over a commutative semiring as well).

```lean
theorem stableLittlewoodRichardson (R : Type*) [CommRing R] {n m : ℕ}
    (μ : n.Partition) (ν : m.Partition) :
    (DirectSum.of (fun k => TauCeti.stableSymmetricSubmodule R k) n (TauCeti.stableSchur R μ) *
        DirectSum.of (fun k => TauCeti.stableSymmetricSubmodule R k) m (TauCeti.stableSchur R ν) :
        TauCeti.SymmetricFunction R) =
      ∑ κ : (n + m).Partition,
        lrCoefficient (YoungDiagram.ofPartition μ) (YoungDiagram.ofPartition ν)
            (YoungDiagram.ofPartition κ) •
          DirectSum.of (fun k => TauCeti.stableSymmetricSubmodule R k) (n + m)
            (TauCeti.stableSchur R κ) := by
  sorry
```

Declare `stableLittlewoodRichardson`, for example as above. For the three names of §7.11, either write them in prose or name §7.11 in the docstring as not statable. The pin has the permutation RSK (`TauCeti.rsk`) and the transpose of standard tableaux (`TauCeti.StandardYoungTableau.transpose`). It has no evacuation, the operation §7.2 defines.

## C02 — The module docstring says the pins have no carrier for `Λ_R` and none for the RSK equivalence; §7.10 cites the first, and Tau Ceti has both

The change contradicts this untouched passage of `Suggested.lean` (lines 50–54): it gives "no inverse-limit carrier of symmetric functions exists at the pins" as the reason for leaving `Λ_R` unstated. For RSK the reason is "no carrier links `TauCeti.rowInsert` on row lists to `TauCeti.StandardYoungTableau`". The *Needs:* line of §7.10 cites `TauCeti.SymmetricFunction`, which is in `TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Algebra.lean`; `TauCeti.stableSchurBasis` is in `Stable/Basic.lean`. The equivalence `TauCeti.rsk : Equiv.Perm (Fin n) ≃ Σ μ, SYT(μ) × SYT(μ)` is in `TauCeti/Combinatorics/Young/RSK.lean`. So a reader is told that statements are out of reach when they are not. Replace the two reasons. Statements in `Λ_R` can be written (C01 gives one). What the RSK–evacuation statements of §§7.2 and 7.11 lack is a carrier for evacuation.

## C03 — §7.10 cites the pinned finite rule but states its own rule with §7.2's `lrCoefficient`, and nothing identifies the two coefficients

The *Needs:* line (line 855) lists `TauCeti.diagramSchurPoly_mul_diagramSchurPoly_eq_sum_natCard_lrTableau`. Its coefficient is `Nat.card (TauCeti.LRTableau lam (ofPartition ν) μ)`, built on Tau Ceti's `SkewSemistandardYoungTableau` with `readingWord.IsLatticeWord` (`TauCeti/Combinatorics/Young/LittlewoodRichardson/Basic.lean`). The coefficient of §7.10 is `lrCoefficient μ ν κ`, which counts the roadmap's own `LRTableau` on its own `SkewSemistandardYoungTableau` (`Suggested.lean`, lines 155–180), a different type. The conventions agree (rows from the top, each from right to left; lattice word; content `rowLen`), so the counts are equal. But an implementer who uses the pinned theorem, as the *Needs:* line suggests, must first prove that, and no section states it. As written, the route goes through `littlewoodRichardson` of §7.2, which is unproved. Two repairs would close the gap. One is to write the coefficient of §7.10 as `Nat.card (TauCeti.LRTableau μ κ ν)`; the route is then the pinned theorem, `TauCeti.SymmetricFunction.specialization_of` and `TauCeti.stableSymmetricProj_injective`, with nothing left open. The other is to add the identification of the two counts to §7.2 and to the *Needs:* line of §7.10.

## C04 — The description says the remaining supplier changes are entries in the suppliers' lists and the Scope line, but SchurWeyl also gains a sentence in "How to read the build"

The description says the other changes to suppliers are "entries added to their own lists", and its note on existing lines names only the Scope line of SchurWeyl. The head also adds lines 118–119 to "How to read the build", which place §§7.10–7.11 in the order of construction. Add to that note: "and a sentence at the end of SchurWeyl's *How to read the build* placing §7.10 after §7.5 and §7.11 after §7.2".

## C05 — Untouched text: §7.2 and `Suggested.lean` restate the tableau carriers and the finite Littlewood–Richardson rule that the pinned Tau Ceti defines and proves

The pin has `TauCeti.SkewSemistandardYoungTableau` (`Combinatorics/Young/SkewTableau.lean`) and `TauCeti.LRTableau` (`Combinatorics/Young/LittlewoodRichardson/Basic.lean`). It also has `TauCeti.diagramSchurPoly_mul_diagramSchurPoly_eq_sum_natCard_lrTableau` (`RingTheory/MvPolynomial/Symmetric/Schur/LittlewoodRichardson.lean`). That theorem is `diagramLittlewoodRichardson` of `Suggested.lean` up to the carrier. §7.2 keeps its statements and names these declarations on an *In Tau Ceti:* line. `Suggested.lean` drops the restatement it proves with `sorry`. This is text on `main`, for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §7.10 rule in `Λ_R` | `μ = ν = (1)`; `μ = ∅`; `μ = ν = (2,1)`, `κ = (3,2,1)` over `ℤ`, `𝔽₂` | `s₁² = s₂ + s₁₁`, both coefficients `1`; `s_∅ s_ν = s_ν` (one ballot filling, row `k` holds `k`); coefficient `2` in `Λ_ℤ`, `0` in `Λ_𝔽₂` | holds; three Checks true |
| §7.10 route | `d = n + m`; `d = 1` at `n = m = 1`; pinned lemmas | `specialization_of`, `coe_stableSymmetricProj_stableSchur`: `s_λ ↦ schurPoly (Fin d) R λ`; injectivity needs `n+m ≤ d`, `CommRing`; `d = 1` loses `s₁₁` | sound; ring hypothesis matches the lemma |
| §7.10 coordinate bullet | `TauCeti.stableSchurBasis R n`; `κ` of size `≠ n+m` | product lies in degree `n+m`; coordinate `(c : R)` at `κ ⊢ n+m`, `0` elsewhere | holds |
| §7.10 in Lean (C01) | the statement given in C01, over `CommRing` and `CommSemiring` | both elaborate; only `sorry` warnings | statable at the pins |
| §7.11 conventions | `n = 3`, `σ = 1 0 2` | reverse `2 0 1 = σw₀`; complement `1 2 0 = w₀σ`; `σ^♯ = 0 2 1`, `σ^♯(i) = 2 − σ(2 − i)` | agrees with §7.2's Check |
| §7.11 item 1 | `T = 0 2 3 / 1`; ties | `evac(0 1 / 2 / 3) = 0 3 / 1 / 2 = (0 1 2 / 3)ᵗ`; with distinct entries no tie arises; the lower-on-ties rule needs standardness | holds |
| §7.11 item 2 route | §7.2: `RSK(σ⁻¹) = (Q, P)`, `RSK(rev σ) = (Pᵗ, evac(Q)ᵗ)` | `(w₀σ)⁻¹ = rev(σ⁻¹)`; `RSK(w₀σ) = (evac(P)ᵗ, Qᵗ)`; `RSK(σ^♯) = (evac P, evac(Qᵗ)ᵗ) = (evac P, evac Q)` | sound |
| §7.11 item 2 values | `1 0 2`; `1 0 2 3`; identity; `n = 0` | `0 2 / 1 ↦ 0 1 / 2`; `0 2 3 / 1 ↦ 0 1 2 / 3`, `σ^♯ = 0 1 3 2`; one row fixed; empty | four Checks true |
| §7.11 item 3 | `T = 0 2 / 1`, `d = 3`; `d = 4` | skew rows `· 1 / 0 2` rectify to `0 1 / 2 = evac T`; with `d = 4` entries shift by one, so `d = n` is needed and fixed | holds |
| Evacuation in Check 1 of §7.11 | `0 2 / 1` | cells `(1,0), (0,1), (0,0)` vacated, labels `2, 1, 0`, giving `0 1 / 2` | true |
| Docstring (C02) | `TauCeti.SymmetricFunction`, `TauCeti.rsk` at the pin | docstring: neither carrier exists; pin: both declared | docstring false |
| Coefficient carriers (C03) | `lrCoefficient` vs `Nat.card (TauCeti.LRTableau μ κ ν)` | same conventions, distinct types, no stated identification | correction |
| Consumer citations | TensorProductCombinatorics §§6.5, 8.2 at this head | §6.5 needs §§7.5, 7.10 (rule in `Λ_ℤ`); §8.2 uses §§7.2, 7.11 as a comparison with its crystal involution | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.10 | SchurWeyl §7.2 (`littlewoodRichardson`, `lrCoefficient`) | yes | yes, finite rule over commutative semirings | internal |
| §7.10 | SchurWeyl §7.5 (`Λ_R`, specialisations, injectivity for `d ≥ n`) | yes | yes | realised at the pin |
| §7.10 | Tau Ceti `SymmetricFunction`, `SymmetricFunction.specialization`, `stableSchur`, `stableSymmetricProj_injective` | yes, `Stable/Algebra.lean`, `Stable/Basic.lean` | yes; injectivity needs `CommRing`, `n ≤ d` | |
| §7.10 | Tau Ceti `diagramSchurPoly_mul_diagramSchurPoly_eq_sum_natCard_lrTableau` | yes, `Schur/LittlewoodRichardson.lean` | its coefficient is `TauCeti.LRTableau`, not `lrCoefficient` | C03 |
| §7.11 | SchurWeyl §§7.1–7.2 | yes | yes: slides, transposes, `evac`, both permutation identities, `evac_d` law | internal |
| §7.11 | Tau Ceti `TauCeti.rowInsert` | yes, `Schensted/Basic.lean` | yes | |
| Downstream consumers | TensorProductCombinatorics §6.5, §8.2 | yes, at this head | they cite §§7.5, 7.10 and §§7.2, 7.11 | consumer |

Downstream use: TensorProductCombinatorics §6.5, Grassmannian structure constants as Littlewood–Richardson coefficients, 4 clauses: `Λ_ℤ` → `TauCeti.SymmetricFunction ℤ` (§7.5); `s_λ` → `TauCeti.stableSchur`; product expansion → §7.10; `c^κ_(μ,ν)` → `lrCoefficient` (§7.2), or `TauCeti.LRTableau` (C03).

- Source locators checked: none in the changed passages (§§7.10–7.11 cite no source).
- Library declarations opened at the pin (12): `TauCeti.SymmetricFunction`, `SymmetricFunction.specialization`, `specialization_of` (`Stable/Algebra.lean`); `stableSchur`, `stableSymmetricProj_injective`, `stableSchurBasis` (`Stable/Basic.lean`); `diagramSchurPoly_mul_diagramSchurPoly_eq_sum_natCard_lrTableau`; `LRTableau`; `SkewSemistandardYoungTableau`; `rowInsert`; `rsk` (`Young/RSK.lean`); `StandardYoungTableau.transpose`. No evacuation at the pin.
- Cross-roadmap citations resolved: TensorProductCombinatorics §§6.5, 8.2 and its former contracts on `main` (the §7.10 rule and the RSK reverse-complement law were what it asked for); SymmetricFunctions' scope paragraph on `main`; NonabelianLevelStructures §5.1's contract.
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folders the pull request owns. Automatic checks: every check passed; one line set aside (below).
- Elaboration of `Suggested.lean` (unchanged by the diff): 51 `declaration uses sorry` warnings, no error, no other warning. The five §10.12 definitions flagged for dropped instances are untouched, and their bodies need none of them.
- Pull request text against the head: title, the counts (7 units in 5 suppliers, 7 READMEs), the SchurWeyl row of the table, the merge order for `SchurWeyl` (this → #4172 → #3027, matching the conflict with #3027): as the head has them, except C04.
- Previous review (of another pull request's head): no finding. Its year-only Procesi and Domokos–Kuzmin–Zubkov citations remain in untouched Layer 10 text. `TauCeti.partitionEquivYoungDiagram` no longer appears.

Overlap check: read SymmetricFunctions, ModularSchurWeyl and ClassicalGroups (on `main`). SymmetricFunctions leaves the Littlewood–Richardson rule, evacuation and RSK to SchurWeyl Layer 7, so §§7.10–7.11 have one owner; nothing else is shared. Of the 30 open checkouts given, only the RepresentationTheory family checkout mentions evacuation: an older copy of SchurWeyl without §§7.10–7.11. The tree-wide open pull requests listed as closest (ClassicalGroups at their heads) were not given as checkouts, so ownership against them was not checked.

Source independence: changed passages only; 6 passages compared (the statement and route of §7.10, items 1–3 of §7.11 with their routes, the Checks of both, the guide sentence, the consumer line) with 0 sources. None cites or paraphrases a source, and each route is derived from §§7.1–7.2, 7.5 and pinned declarations. The largest share of the README's locators is Procesi (17 mentions in the layers), uncertified and not read. The diff adds two sections and no layer, so the arrangement was not compared.

Research link: §§7.10–7.11 are the Littlewood–Richardson rule in `Λ` and Schützenberger's evacuation under RSK (Fulton 1997; Macdonald I.9; Stanley EC2 A1). TensorProductCombinatorics uses them for Grassmannian structure constants and its crystal involution (Henriques–Kamnitzer). The roadmap's Layer 10 states the Procesi–Razmyslov, Donkin and Zubkov matrix-invariant theorems. Rests on the README's references and consumer list.

## Not verifiable

- Seeded targets 4.4, 7.3, 7.7, 7.8, 8.2, 8.3, 9.3, 9.7, 9.8, 9.9, 10.3, 10.4, 10.10 and 10.13 lie in text the change neither touches nor affects, so their locators were not re-read. Seeded target 7.11 is a changed section and cites no source.
- Procesi 1976, Procesi 1984 and Domokos–Kuzmin–Zubkov 2002 are uncertified (paywalled), so they were not read.

Automatic checks set aside as false positives: the supplier gap reported as inherited from `main`. The `gap:` token in §10.10 and in the consumer list names a gap that NonabelianLevelStructures declares against LanglandsParameterStacks and that §10.10 meets. This roadmap declares no gap.

## Source issues

- none

## For the human reviewers

- Not tested: Procesi (1976, 1984) has the largest share of the README's locators but is uncertified and was not read. The changed passages cite no source, so their comparison did not need it.
