# Review of CharacterTheory (pull request #6841 at e8d403a)
Folder: `TauCetiRoadmap/RepresentationTheory/CharacterTheory/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 8 changed lines since `bca30b5`. The one added section, §4.8 (nonmodular degree preservation), was checked statement by statement, with its citations, against the roadmaps on main and the pinned Tau Ceti. Its mathematics is correct, but its main object, the dimension-preserving bijection between ordinary irreducibles and irreducibles in characteristic `p ∤ |G|`, is already stated with a source by ModularCharactersAndBlocks §2.4 on main, a consumer of this roadmap, so the object gets a second owner upstream of the first (one P2 finding). There are one small correction and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — The bijection of §4.8 is already owned by ModularCharactersAndBlocks §2.4, which consumes this roadmap

An implementer finds the same theorem planned twice, by two routes, in two roadmaps, and CharacterTheory cannot cite the existing owner without a cycle. ModularCharactersAndBlocks §2.4 on main states (its bullet "When `p ∤ |G|`, for every `p`-modular system", `TauCetiRoadmap/RepresentationTheory/ModularCharactersAndBlocks/README.md` line 492): reduction of stable lattices is a dimension-preserving bijection from the simple `K[G]`-modules to the simple `k[G]`-modules, with Webb, Theorem 9.4.11, p. 155. Its §1.1 gives the splitting system over `ℚ(ζ_e)` at every place over `p`; its §2.3 gives that a field of characteristic `p` containing the roots of unity splits `G` and that scalar extension to an algebraic closure is a bijection on simple classes; its §4.2 bullet (line 766) puts each `e_χ` in `Z(O[G])` with one ordinary character per block when `p ∤ |G|`. Together these are the bijection of §4.8 for every algebraically closed `k` of characteristic `p ∤ |G|` (characteristic 0 is §4.5 here). ModularCharactersAndBlocks needs CharacterTheory §§3.5, 4.3 and 4.5, so it is the later roadmap, and §4.8 restates in the supplier what the consumer already owns.

What §4.8 has that no roadmap states is its last sentence: over an algebraically closed `k` with `char k ∤ |G|`, every irreducible dimension divides `|G|` (and is odd for `|G|` odd). The smallest change: remove §4.8 here; have ArithmeticNicholsRigidity §3.4 cite ModularCharactersAndBlocks §§1.1, 2.3, 2.4 and CharacterTheory §4.3 instead of CharacterTheory §4.8; and state the divisibility consequence either there or as a new unit at the end of Layer 2 of ModularCharactersAndBlocks (`### 2.6`), with *Needs:* its §§1.1, 2.3, 2.4 and CharacterTheory §§4.3, 4.5.

## C01 — The description and the consumer's contract call the new section §4.7; the head has §4.8

The description says "RepresentationTheory.CharacterTheory gains §4.7 for the integer-dimension-preserving nonmodular irreducible comparison", and `TauCetiRoadmap/ArithmeticNicholsRigidity/README.md` line 209 says "The same-PR §4.7 supplies …", while the head adds `### 4.8` and the *Needs:* line of ArithmeticNicholsRigidity §3.4 cites §4.8. Whatever R01 leaves in place, both sentences should name the section as it is at the head (§4.8, or the ModularCharactersAndBlocks sections after the repair of R01).

## N01 — §4.8 asks for "a bijection … that preserves their integer dimensions", which does not say which bijection

For `S₃` the map exchanging the trivial and the sign character preserves dimensions too. If a statement on this bijection is kept anywhere, one clause fixes it: `χ` goes to the simple module on which the image of `e_χ` acts as the identity.

## N02 — Untouched text: two forms in `Suggested.lean` (lines 205–206 and 316)

`exists_ringOfIntegers_equiv_integralPowerBasis` has `letI` in its signature, and `simple_GL2PrincipalSeries_iff` takes `[Fintype F]` beside `[Field F]` (`[Finite F]` with `Nat.card F` is the usual form). Neither is touched by this change; for a separate pull request.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.8 bijection preserves dimensions (`char k ∤ \|G\|`) | `S₃`, p = 5; `C₃`, p = 2 and 7; trivial group | `S₃`: block ranks 1, 1, 4 = 6, simples 1, 1, 2; `C₃`: three rank-1 blocks over `𝔽₄`, `𝔽₇`; trivial: `R = ℤ`, one rank-1 block | true | R01 (ownership) |
| §4.8 hypothesis `char k ∤ \|G\|` is needed | `S₃`, p = 3 and p = 2 | p = 3: simples 1, 1 (two); p = 2: simples 1, 2 (two); three ordinary of degrees 1, 1, 2; `e_χ` has coefficient 2/6 | hypothesis present | none |
| §4.8 idempotents over `O_K[1/\|G\|]`, ranks `d_χ²` | `S₃`, `K = ℚ(ζ₆)` | `e_triv = (1/6)∑g`, `e_2 = (2/6)(2·1 − c − c²)`; ranks 1 + 1 + 4 = 6; rank constant since `R` is a domain | true | none |
| §4.8 reduced block is one matrix algebra | `C₃` over `𝔽₇`; `S₃` over `𝔽₂₅` | centre dimension 3 = number of blocks, so each block has centre `κ`; central simple over finite `κ` is `M_d(κ)`; d = 1, 1, 2 | true (uses Wedderburn's little theorem or passage to `k̄`) | none |
| §4.8 degree divides `\|G\|`, odd for `\|G\|` odd | `C₇ ⋊ C₃` (order 21); `Q₈` | 21: degrees 1, 1, 1, 3, 3, 3 + 2·9 = 21, all odd divisors; `Q₈`: degree 2, so oddness needs `\|G\|` odd | true | R01 (rehoming) |
| §4.8 Check, traces versus dimensions | trivial group, p = 5 | one copy: trace 1, dim 1; six copies: trace 6 = 1 in `k`, dim 6; agrees with the first Check of §3.4 | true | none |
| §4.8 bijection determined? | `S₃`, swap trivial and sign | dimensions 1, 1, 2 preserved by the swap | not pinned | N01 |

- Source locators checked against the text: 0 (§4.8 cites no source; the seeded sample falls in the change only at §4.8).
- Library declarations opened at the pin: `Representation.finrank_dvd_card` and `FDRep.finrank_dvd_card` in `TauCeti/RepresentationTheory/CharacterTable/Degree/Basic.lean` (both `[IsAlgClosed k] [CharZero k]`, so the characteristic-`p` divisibility is not in the library).
- Cross-roadmap citations resolved: ArithmeticNicholsRigidity §3.4 → CharacterTheory §4.8 (exists at the head); ModularCharactersAndBlocks §§1.1, 2.3, 2.4, 4.2 read on main (unchanged by this pull request); its citations of CharacterTheory §§3.5, 4.3, 4.5 confirm the direction of supply.
- Record: the head keeps all 12 layers and every item of the README at the merge base; the change is 8 added lines, placed after §4.6 and before the layer's Examples. The id 4.8 leaves 4.7 free; the same author's other open revision of this roadmap adds a §4.7 and merges cleanly with this head.
- Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the pull request's own folders.
- Automatic checks: the targeted build passed on this head (`Suggested.lean` is unchanged); the two hits are N02. `#check` comparison of signatures not repeated: no declaration changed.
- Downstream use: ArithmeticNicholsRigidity §3.4 (odd dimensions of simple `k[G]`-modules, `|G|` odd, `char k ∤ |G|`), 3 clauses: bijection to ordinary irreducibles → ModularCharactersAndBlocks §§1.1, 2.3, 2.4 (or §4.8); ordinary degree divides `|G|` → CharacterTheory §4.3, `Representation.finrank_dvd_card`; odd divisor of odd number → arithmetic.

Overlap check: read GlaubermanZStar, ModularCharactersAndBlocks, OddOrderTheorem, InductionRestriction; the dimension-preserving bijection for `p ∤ |G|` is shared with ModularCharactersAndBlocks, owner ModularCharactersAndBlocks §2.4 (R01); nothing else shared.

Source independence: changed passages only; 1 passage (§4.8) compared with 0 sources, since it cites none; Webb, Theorem 9.4.11 was not opened, so the wording was not compared with it; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the README's sources: Isaacs (1976) and Serre (1977) for ordinary character theory and fields of values, Brauer's bound as in Steinberg (2014), and Dixon (1967) and Schneider (1990) for the exact computation of character tables; §4.8 is the `p ∤ |G|` case of Brauer's decomposition theory (Webb 2016, as ModularCharactersAndBlocks cites it).

Scope: mainstream mathematics — the added section is the classical `p ∤ |G|` comparison of ordinary and modular irreducibles (Serre, Linear Representations of Finite Groups, Springer GTM 42, 1977, Part III; Webb, Cambridge University Press, 2016, Theorem 9.4.11 as cited on main); venues from the reference lists on main, not re-read; no statement rests on the pull request author's own work.

## Not verifiable

- Webb, Theorem 9.4.11, p. 155 (the source ModularCharactersAndBlocks §2.4 gives for the bijection): not opened in this review; R01 rests on the text of §2.4, not on the source.
- The sampled targets 1.1, 3.1, 4.2, 4.5, 5.1, 5.2, 6.1, 6.3, 6.6, 7.2, 9.2, 10.1, 10.2, 11.1: untouched and unaffected by the change, so not re-verified.

## Source issues

- none

## For the human reviewers

- none
