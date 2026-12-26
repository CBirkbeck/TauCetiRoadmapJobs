# Review of DerivedDeRhamCohomology (pull request #9165 at 3bb30fc)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 26 changed lines since `8afd7be`. The change is the one added section, §0.27 (the p-rank in finite and algebraic extensions), byte for byte the text the previous review read at 0051fba. Its statement, route and Check are correct, but the previous finding is not repaired: clause (f) of *p-bases of rings*, which ResolutionInPositiveCharacteristicPartII adds to the same layer and which merges first, states all of it, and at this head no roadmap of the pull request cites §0.27 any more (one finding, P2). There are two small corrections and no format notes, none blocking. Nothing is left for a human to decide.

## R01 (P2) — §0.27 restates clause (f) of *p-bases of rings*, which merges into this layer first, and no section of this pull request cites it

Not repaired since the previous review: the folder at this head is identical to the one read at 0051fba (the section was taken out in 933d305 and put back in 3bb30fc). What changed is the consumer. ResolutionInPositiveCharacteristicPartVI 5.4 now cites clause (f) of *p-bases of rings* (its README lines 819, 841, 871, 1872–1880 and 2061–2069), and a search of every roadmap folder of this pull request finds no citation of DerivedDeRhamCohomology §0.27. So the section is a supplier addition with no consumer, and once both pull requests merge, Layer 0 states the p-rank in extensions twice; a later correction to one copy would not reach the other.

Clause (f), read at the head of #9181 (7699a7e, `TauCetiRoadmap/DerivedDeRhamCohomology/README.md` line 453, route at lines 493–500), contains all of §0.27:

- `[L : L^p] = [K : K^p]` for every finite `L/K`: this is (a), with the same Frobenius and tower-law route.
- `[L : L^p] ≤ [K : K^p]` for every algebraic `L/K`; its route says in so many words that for `[K : K^p] = p^r` a finite p-independent family of `L` has at most `r` members: the first clause of (b).
- `L/K` is separable exactly when a p-basis of `K` stays p-independent in `L`, and a separable algebraic extension carries p-bases to p-bases: together the second clause of (b), without the finiteness of `[K : K^p]`.

The order is fixed: the description lists #9181 among the suppliers that merge first, and its order for this folder is #7897 → #9170 → #9181 → this pull request → #9143. The description itself says of §0.27: "It duplicates clause (f) and is to be taken out of this pull request."

The smallest repair is to remove §0.27 (README lines 409–434, the 26 added lines) and nothing else: no line of ResolutionInPositiveCharacteristicPartVI or of any other folder has to change, since none cites it. This folder then carries no change in this pull request.

## C01 — Five open pull requests add a §0.27 to this layer: #7897, #9143, #9170, #9181 and this one

Each adds a different section, and the second to merge renumbers its addition and its citations; the description says so. Once R01 is repaired by removing this pull request's §0.27, the point no longer applies to it.

## C02 — Untouched text: §0.23 (README lines 296–334) and two `Suggested.lean` declarations restate with `sorry` what the pinned Tau Ceti proves

The declarations are `pBasis_kaehler_basis` and `kaehler_finiteDimensional_iff` (`Suggested.lean` lines 63 and 73). The pinned Tau Ceti has, in `TauCeti/RingTheory/Kaehler/PBasis.lean`, `TauCeti.IsPBasis.linearIndependent_D` and `TauCeti.IsPBasis.kaehlerBasis` (the basis `db_i` for every p-basis) and `TauCeti.finiteDimensional_kaehlerDifferential_iff` with `TauCeti.finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential` (the finiteness criterion and `[k : k^p] = p^(dim Ω¹)`).

For a separate pull request: keep §0.23, name these declarations on an *In Tau Ceti:* line, and drop the two restatements from `Suggested.lean`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.27(a): `[L : L^p] = [K : K^p]`, `L/K` finite | `K = 𝔽_p(t)`: `L = K(t^(1/p))`; `L = K(s)`, `s² = t`, `p` odd; `𝔽_p ⊂ 𝔽_{p²}`; `p = 2`, `L = K(t^(1/2))` | `p = p` (`L = 𝔽_p(t^(1/p))`, `L^p = 𝔽_p(t)`); `p = p` (`L^p = 𝔽_p(s^p)`); `1 = 1`; `2 = 2` | true; route cancels the finite nonzero `[L : K]` | none |
| (a) without "finite" | `K = 𝔽_p(t)`, `L` its perfect closure | `[L : L^p] = 1`, `[K : K^p] = p` | fails; hypothesis needed and stated | none |
| §0.27(b), first clause | `K = 𝔽_p(t)`, `r = 1`: `L = K(t^(1/p))`; perfect closure; transcendental `L = K(u)` | `1 ≤ 1`; `0 ≤ 1`; `(t, u)` p-independent, `2 > 1` | true for algebraic `L`; algebraicity needed and stated | none |
| §0.27(b), second clause | `x = (t)`: `L = K(s)`, `s² = t`, `p` odd; `L = K(t^(1/p))`; `r = 0`, `K` perfect | `L^p(t) = 𝔽_p(s^p, s²) = 𝔽_p(s)`: p-basis; `t ∈ L^p`, hypothesis fails; empty family is a p-basis of perfect `L` | true | none |
| Check of §0.27 | `K = 𝔽_p(t)`, `L = K(t^(1/p))` | `[L : L^p] = p = [K : K^p]`; `t = (t^(1/p))^p ∈ L^p`; `(t^(1/p))` p-basis of `L` | true; separates (b) from its form without p-independence | none |
| Clause (f) of *p-bases of rings* (head of #9181) against §0.27 | the instances above | finite equality = (a); algebraic `≤` gives `p^m ≤ p^r`; separable ⇔ p-basis stays p-independent, then p-basis of `L` | (f) implies (a) and both clauses of (b), without finite `[K : K^p]` | R01 |
| ResolutionInPositiveCharacteristicPartVI 5.4 step 1 (the former consumer) | `H = 𝔽_p(t)`, `x = (t)`, `L = H(s)`, `s² = t` | step writes out `[H′ : H′^p] = [H : H^p] = p^1` itself and cites clause (f); 0 citations of §0.27 in the pull request | §0.27 unused | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.27 | §0.23 (this roadmap) | yes, line 296 | yes: finite `[K : K^p] = p^r` gives a p-basis with `r` members | — |
| 0.27 | Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPBasis.finrank_fieldRange_frobenius` | yes, `TauCeti/FieldTheory/Frobenius/PBasis.lean` | yes: `[k : k^p] = p^card` for a finite p-basis | — |
| 0.27 | Mathlib `frobenius`, `Module.finrank_mul_finrank`, `rank_mul_rank` | yes, `Mathlib/Algebra/CharP/Lemmas.lean`, `Mathlib/LinearAlgebra/Dimension/Free.lean` | yes: the tower law | — |

- Changed passage: §0.27 read whole (statement, route, *Needs:* line, Check); placed after §0.26 and before Examples; 26 insertions, 0 deletions, no list line added; identical to the folder at 0051fba.
- Previous findings: R01 not repaired (above); the previous correction about the description is settled, since the description's sentence "No section of the roadmap cites §0.27" is now true at this head.
- Library names opened at the pins: 10 (`TauCeti.IsPBasis`, `TauCeti.IsPIndependent`, `TauCeti.IsPBasis.finrank_fieldRange_frobenius`, the four Kähler declarations of C02, Mathlib `frobenius`, `rank_mul_rank`, `Module.finrank_mul_finrank`).
- Cross-roadmap reads: clause (f) and its route at the head of #9181; ResolutionInPositiveCharacteristicPartVI's citations of clause (f) at this head; ResolutionInPositiveCharacteristicPartVII's citations of clause (f) at the head of #9143; a search of all seven folders of this pull request for citations of §0.27 (none).
- Automatic checks: dependency check `depcheck: 164 roadmaps, 885 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 8afd7be9a1db`; no other file outside the roadmap folders of the pull request changes.
- Elaboration: `Suggested.lean`, which the change leaves alone, elaborates with `sorry` as the only warning (8 warnings).
- Seeded sample: none of the 15 sampled targets lies in, or depends on, the changed passage; none was checked again. Fingerprints: no unit of the folder changes.
- Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology, PrismaticCohomologyPartII; none states the p-rank of extensions. The one shared object, the p-rank in finite and algebraic extensions, is owned by clause (f) of *p-bases of rings*, the addition of ResolutionInPositiveCharacteristicPartII to this layer (R01).
- Filed text: none found.

Source independence: changed passages only. 3 passages compared (statement, route and Check of §0.27); they cite no source and were compared with the closest text, clause (f) of *p-bases of rings* and its route: nothing shared beyond the formula `[L : L^p] = [K : K^p]` and the tower-law computation the mathematics forces. No layer added, removed or reordered, so the arrangement was not compared.

Research link: the README's Summary and [Bhatt12] say derived de Rham cohomology (Illusie's construction, Bhatt 2012) describes `A_cris` and `B_dR⁺` and feeds integral p-adic Hodge theory ([BMS], Bhatt–Morrow–Scholze). The added section is classical p-basis theory with no consumer at this head. Rests on the README.

Scope: mainstream mathematics — the roadmap on main rests on Avramov, Math. Ann. 228 (1977) and Roby, Ann. Sci. ÉNS 80 (1963), venues read from the cached GDZ and Numdam texts, and on Bhatt's 2012 arXiv preprint. The change adds classical p-basis theory of fields. No cited source is by the author.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that every backticked name presented as this roadmap's own is declared in `Suggested.lean` flagged `TauCeti.IsPBasis.finrank_fieldRange_frobenius` on §0.27's *Needs:* line; it is a pinned Tau Ceti declaration (`TauCeti/FieldTheory/Frobenius/PBasis.lean`), not a name this roadmap claims to declare.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
