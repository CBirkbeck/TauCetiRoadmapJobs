# Review of DerivedDeRhamCohomology (pull request #9165 at 0051fba)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 26 changed lines since `8afd7be`. The change adds one section, §0.27, the p-rank in finite and algebraic extensions. Its statement, route and Check are correct, and every library name it cites exists at the pins. But clause (f) of *p-bases of rings* already states it in full, and more. That section is the one ResolutionInPositiveCharacteristicPartII adds to the same layer, and it merges into this folder before this pull request. Once both merge, Layer 0 would state the result twice, with consumers split between the two copies (one finding, P2). There are three small corrections and no format notes, none blocking. Nothing is left for a human to decide.

## R01 (P2) — §0.27 restates clause (f) of *p-bases of rings*, which ResolutionInPositiveCharacteristicPartII adds to this layer ahead of this pull request, so Layer 0 would hold two owners of one result

Two owners of one statement split its consumers:

- ResolutionInPositiveCharacteristicPartVI 5.4 would cite §0.27 (its *Needs:* line, README line 840, and its DerivedDeRhamCohomology contract, line 2059).
- ResolutionInPositiveCharacteristicPartVII already cites clause (f) for the same facts (its README lines 251, 421, 424, 987 and 1421, at the head of #9143).

A later correction to one copy would not reach the other.

**Clause (f) contains all of §0.27.** It stands at the head of #9181 (776b120), in `TauCetiRoadmap/DerivedDeRhamCohomology/README.md` line 453, section *p-bases of rings*:

- It states `[L : L^p] = [K : K^p]` for every finite `L/K`. This is (a).
- It states `[L : L^p] ≤ [K : K^p]` for every algebraic `L/K`. A p-independent family of `m` members in `L` gives `p^m ≤ [L : L^p] ≤ p^r`. This is the first clause of (b).
- It states that `L/K` is separable exactly when a p-basis of `K` stays p-independent in `L`, and that separable algebraic extensions carry p-bases to p-bases. Together these give the second clause of (b).
- Clause (f) does not need `[K : K^p]` finite, so (b) is a special case of it.

**The order is fixed.** The merge order puts ResolutionInPositiveCharacteristicPartII before ResolutionInPositiveCharacteristicPartVI. The description's own folder order for this roadmap is #7897 → #9170 → #9181 → this pull request → #9143, and it lists #9181 among the suppliers that merge first.

**Clause (f) is the only other statement.** No roadmap on main states the p-rank in extensions; GlobalFields states only `[K : K^p] = p` for a global function field. The pinned Tau Ceti has only `TauCeti.IsPBasis.finrank_fieldRange_frobenius`, `[k : k^p] = p^|b|` for a single field. The description already says §0.27 "duplicates clause (f) and is to be taken out of this pull request".

**The smallest repair** is to remove §0.27 (README lines 409–433) from this pull request. ResolutionInPositiveCharacteristicPartVI 5.4 then cites clause (f) of *p-bases of rings*, in the form it already uses for clause (d), on these lines of its README:

- its *Needs:* line, line 840;
- the Layer 5 Dependencies, line 869;
- the Scope bullet on p-bases, lines 1869–1878;
- the DerivedDeRhamCohomology contract, line 2059.

Step 1 of its route already writes out the case it needs, and clause (f) covers that case: a finite p-basis of `H`, p-independent in an algebraic `L ⊇ H`, makes `L/H` separable and so is a p-basis of `L`.

## C01 — The description says that no section cites §0.27 and that §0.27 is taken out, but at this head both are false

The description says: "No section of the roadmap cites §0.27. It duplicates clause (f) and is to be taken out of this pull request." It also says clause (f) "is used in 5.4". At 0051fba, §0.27 is still in this folder, and ResolutionInPositiveCharacteristicPartVI 5.4 cites it rather than clause (f), at its README lines 819, 840, 869, 1869–1878 and 2059.

The description describes the state after the repair R01 asks for, so that repair makes it true. If the author keeps §0.27 instead, the paragraph would say that 5.4 takes the p-rank from DerivedDeRhamCohomology §0.27.

## C02 — Five open pull requests add a §0.27 to this layer: #7897, #9143, #9170, #9181 and this one

Each adds a different section, and the second to merge renumbers its addition and its citations. The description already says so. Once R01 is repaired by removing this pull request's §0.27, the point no longer applies to it.

## C03 — Untouched text: §0.23 (README lines 296–334) and two `Suggested.lean` declarations restate with `sorry` what the pinned Tau Ceti proves

The two declarations are `pBasis_kaehler_basis` and `kaehler_finiteDimensional_iff` (lines 63 and 73). The pinned Tau Ceti proves:

- `TauCeti.IsPBasis.linearIndependent_D` and `TauCeti.IsPBasis.kaehlerBasis` give the basis `db_i` for every p-basis. This holds over any base ring whose image lies in `k^p`, and `ZMod p` qualifies.
- `TauCeti.finiteDimensional_kaehlerDifferential_iff` and `TauCeti.finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential` give the finiteness criterion and the formula `[k : k^p] = p^(dim Ω¹)`.

All four are in `TauCeti/RingTheory/Kaehler/PBasis.lean`. The roadmap's `DerivedDeRham.IsPBasis` on `Fin r` agrees with `TauCeti.IsPBasis` by `TauCeti.isPBasis_iff_fintype`.

For a separate pull request: keep §0.23, name these declarations on an *In Tau Ceti:* line, and drop the two restatements from `Suggested.lean`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.27(a): `[L : L^p] = [K : K^p]`, `L/K` finite | `K = 𝔽_p(t)`: `L = K(t^(1/p))`; `L = K(s)`, `s² = t`, `p` odd; `𝔽_p ⊂ 𝔽_{p²}`; `K = 𝔽_p(t₁, t₂, …)`, `L = K(t₁^(1/p))`; `p = 2` | `p = p`; `p = p` (`L^p = 𝔽_p(s^p)`); `1 = 1`; `∞ = ∞`; `2 = 2` | true; route cancels the finite nonzero `[L : K]` | none |
| (a) without "finite" | `K = 𝔽_p(t)`, `L` its perfect closure | `[L : L^p] = 1`, `[K : K^p] = p` | fails, so the hypothesis is needed and is stated | none |
| §0.27(b), first clause: at most `r` p-independent members | `K = 𝔽_p(t)`, `r = 1`: `L = K(t^(1/p))`; perfect closure; transcendental `L = K(u)` | `1 ≤ 1`; `0 ≤ 1`; `(t, u)` p-independent, `2 > 1` | true for algebraic `L`; algebraicity needed and stated | none |
| §0.27(b), second clause: p-basis of `K` p-independent in `L` is a p-basis of `L` | `x = (t)`: `L = K(s)`, `s² = t`, `p` odd; `L = K(t^(1/p))`; `r = 0`, `K` perfect | `s² ∉ 𝔽_p(s^p)`, `L^p(t) = 𝔽_p(s)`: p-basis; `t ∈ L^p`, hypothesis fails; empty family is a p-basis of perfect `L` | true | none |
| Check of §0.27 | `K = 𝔽_p(t)`, `L = K(t^(1/p))` | `[L : L^p] = p = [K : K^p]`; `t = (t^(1/p))^p ∈ L^p`; `(t^(1/p))` is a p-basis of `L = 𝔽_p(t^(1/p))` | true; separates (b) from its form without p-independence | none |
| Clause (f) of *p-bases of rings* (#9181 head) against §0.27 | the instances above | finite equality = (a); algebraic `≤` gives `p^m ≤ p^r`; separable ⇔ p-basis stays p-independent, then p-basis of `L` | (f) implies (a) and both clauses of (b), without finite `[K : K^p]` | R01 |
| ResolutionInPositiveCharacteristicPartVI 5.4 step 1 (consumer) | `H = 𝔽_p(t)`, `x = (t)` p-independent in `M ⊇ L = H(s)`, `s² = t` | `L^p ⊆ M^p` gives p-independence in `L`; §0.27(b) and clause (f) both give a p-basis of `L` | both supply the step | covered by R01's repair |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.27 | §0.23 (this roadmap) | yes, line 296 | yes: finite `[K : K^p] = p^r` gives a p-basis with `r` members | — |
| 0.27 | Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPBasis.finrank_fieldRange_frobenius` | yes, `TauCeti/FieldTheory/Frobenius/PBasis.lean` | yes: `[k : k^p] = p^card` for a finite p-basis | statement uses p-independence, `TauCeti.IsPIndependent`, which the *Needs:* line does not name |
| 0.27 | Mathlib `frobenius`, `Module.finrank_mul_finrank`, `rank_mul_rank` | yes, `Algebra/CharP/Lemmas.lean`, `LinearAlgebra/Dimension/Free.lean` | yes: tower law for free modules, fields included | — |
| ResolutionInPositiveCharacteristicPartVI 5.4 | DerivedDeRhamCohomology §0.27 | yes, at this head | yes: the second clause of (b) | clause (f) of *p-bases of rings* states it too (R01) |

- **Changed passage:** §0.27 read whole: statement, route, *Needs:* line and Check. It is placed after §0.26 and before Examples. The diff has 26 insertions and 0 deletions, and adds no list line.
- **Library names:** 9 opened at the pins: `TauCeti.IsPBasis`, `TauCeti.IsPIndependent`, `TauCeti.IsPBasis.finrank_fieldRange_frobenius`, `TauCeti.isPBasis_iff_fintype`, the four Kähler declarations of C03, and Mathlib `frobenius`, `rank_mul_rank`, `Module.finrank_mul_finrank`.
- **Cross-roadmap reads:**
  - The §0.27 of #7897, #9170, #9143 and #9181 at their heads. Only #9181 (clause (f)) states the p-rank; #9143 re-derives (a) inside a route.
  - ResolutionInPositiveCharacteristicPartVI's 5 citations of §0.27.
  - ResolutionInPositiveCharacteristicPartVII's 5 citations of clause (f).
  - A search of main and of the open heads for `[L : L^p]` and `[K : K^p]`.
- **Automatic checks:**
  - Dependency check: `depcheck: 155 roadmaps, 801 edges, 0 problem(s)`.
  - Section check: `sections: 0 finding(s) against 8afd7be9a1db`.
  - Gate rerun: no gap and no supplier-gap hit. It flagged one Tau Ceti name as undeclared (set aside below). It flagged three files as outside the folder; they are ResolutionInPositiveCharacteristicPartVI's own new folder, which this pull request adds.
- **Elaboration:** `Suggested.lean`, which the change leaves alone, elaborates with `sorry` as the only warning (8 declarations). A Lean probe states §0.27(a) and the second clause of (b) on `TauCeti.IsPBasis` and `TauCeti.IsPIndependent`. It elaborates once `K` and `L` share a universe, since `Module.rank` compares cardinals.
- **Seeded sample:** none of the 15 sampled targets lies in, or depends on, the changed passage, so none was checked again.
- **Downstream use:** ResolutionInPositiveCharacteristicPartVI 5.4 step 1 (a finite p-basis `x` of `H`, p-independent in `M`, is a p-basis of each `L` between `H` and its relative algebraic closure), 4 clauses:
  - `[H : H^p] = p^|x|` → `TauCeti.IsPBasis.finrank_fieldRange_frobenius`;
  - `L/H` algebraic → Mathlib `algebraicClosure`;
  - `x` p-independent in `L` → `L^p ⊆ M^p` with `TauCeti.IsPIndependent`;
  - `x` a p-basis of `L` → §0.27(b), equally clause (f) of *p-bases of rings*.
- **Overlap check:** searched CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology (main and open), PrismaticCohomologyPartII and AInfCohomology for the p-rank of extensions; none states it. The one shared object is the p-rank in finite and algebraic extensions. It is shared with clause (f) of *p-bases of rings*, which ResolutionInPositiveCharacteristicPartII adds to this layer, and its owner is that addition (R01).
- **Filed text:** none found.

Source independence: changed passages only. 3 passages compared (the statement, route and Check of §0.27); they cite no source. They were compared with the closest text, clause (f) of *p-bases of rings* and its route: nothing shared beyond the formula `[L : L^p] = [K : K^p]` and the tower-law computation the mathematics forces. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the README's Summary and [Bhatt12] say derived de Rham cohomology (Illusie's construction, Bhatt 2012) describes `A_cris` and `B_dR⁺` and feeds integral p-adic Hodge theory ([BMS], Bhatt–Morrow–Scholze). The added section is the p-basis input of ResolutionInPositiveCharacteristicPartVI 5.4. Rests on the README.

Scope: mainstream mathematics — the roadmap on main rests on Avramov, Math. Ann. 228 (1977) and Roby, Ann. Sci. ÉNS 80 (1963), venues read from the cached GDZ and Numdam texts, and on Bhatt's 2012 arXiv preprint. The change adds classical p-basis theory of fields. No cited source is by the author.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that every backticked name presented as this roadmap's own is declared in `Suggested.lean` flagged `TauCeti.IsPBasis.finrank_fieldRange_frobenius` on §0.27's *Needs:* line. It is a pinned Tau Ceti declaration (`TauCeti/FieldTheory/Frobenius/PBasis.lean`), not a name this roadmap claims to declare.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
