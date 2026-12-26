# FIX-RT-InterpolationAtRetainedPlacesPartII~2

Both passes of red-team round 2 return "accepted" with no finding. Pass a raises two format notes (N01, N02); pass b raises three small corrections (C01–C03) and two format notes (N01, N02). Each was checked against the cited text and applied. None overlaps another. The round-1 finding on SimultaneousArithmeticRealization stays settled as "not actionable in this package"; neither pass raises it again. Only `README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-InterpolationAtRetainedPlacesPartII~2a/N01 (format note) — applied

1.1 route "the fit of §1.7(d)" → "the fit of RestrictionSpacesOfStations §1.7(d)"; 5.30(a) route "(§1.6(b))" → "(RestrictionSpacesOfStations §1.6(b))". Pattern: scanning every bare § against this roadmap's ids found one more, in Scope: "masked cap and coat (§2.10(b)–(c))" → "(InterpolationAtRetainedPlaces §2.10(b)–(c))". The bare signs left are cells of the Conventions translation table, each under its supplier.

## RT-InterpolationAtRetainedPlacesPartII~2a/N02 (format note) — applied

On the 3.19 *Needs:* line, "RestrictionSpacesOfStations §§1.1 and 1.2" → "RestrictionSpacesOfStations §§1.1, 1.2 and 1.20". The added section exists at that roadmap's open head as "1.20 The row-sum size of a matrix over a number field". It states N(A), the definition `rowSumSize` writes out. It needs only Mathlib, so the added edge makes no cycle.

## RT-InterpolationAtRetainedPlacesPartII~2b/C01 (small correction) — applied

The 5.32 route now defines dusk = pulse(2·bar), the pulse (RestrictionSpacesOfStationsPartV §1.5) at the discount's depth 2·bar·n. It shows dusk ≥ pulse(bar/4) = rhythm(1) (§1.5(b), bar > 0), then U^dusk·berth(sep) ≤ U^(1)·berth(sep) ≤ plain by §§2.8(b), 3.13, 3.14(f). §2.8 joins the *Needs:* line, the contract, Scope and the table. Conventions now lists U's four meanings.

Evidence: OAI26lib, EllipticRank/Ambient/Offers/PlayerCredit.lean (OAI26lib cache, the file of that URL) lines 45–49 define dusk as ★ of the atlas's dusk and prove dusk_long: rhythm 1 ≤ dusk. RankCircuits/Rectangle/Mail/Price.lean lines 86–91 define the atlas's dusk as c ↦ depth(P_c, 2·b·n, i), and RestrictionSpacesOfStationsPartV §1.5 defines pulse(h) as c ↦ depth(P_c, h·n, i). The element U is u ⊗ 1 of PressureLawsAndTaggedPacketsPartIII §3.7.

## RT-InterpolationAtRetainedPlacesPartII~2b/C02 (small correction) — applied

5.35, "Two-sided hypotheses": "Definition 3.30 (p. 51) adds Δ ≤ C·t·ν·log(2/λ) … and Δ ≥ −μν" → "puts Δ ≥ −μν among the one-sided hypotheses and Δ ≤ C·t·ν·log(2/λ), here coeff·self …, among the two-sided ones". OAI26BSD lines 2490–2493 (p. 51) bear this out: the two-sided hypotheses add only the upper bound. The filed §35 has the same slip.

## RT-InterpolationAtRetainedPlacesPartII~2b/C03 (small correction) — applied

Layer 1 Dependencies: 1.5, 1.6 and 1.7 now use HyperfiniteLengthCategories §§2.4 and 2.5, and their *Needs:* pointer clauses name that roadmap. Pattern: 1.9 (★⌊n/log 2⌋ ∈ ℕˢ) and 2.10 (an internal scale, by transfer) reached neither section either; both now use §§2.4, 2.5 and 3.7. In the board design, §2.4 is internal types and §2.5 transfer and the quotation.

## RT-InterpolationAtRetainedPlacesPartII~2b/N01 (format note) — applied

The SimultaneousArithmeticRealization contract entry "§4.17 (Score(P, K0) and Uniform(K0) under WAPI, its clause (a))" → "§4.17 (Score(P, K0); Uniform(K0), under WAPI; its clause (a))". Pattern: §3.15 → "(PlainSum, Voice, shows with Quality; houses and Audience, under WAPI)" and §4.16 → "(hosts and Hospitality, under WAPI; its clause (a))". Each entry now matches the WAPI bullet of the Conventions.

## RT-InterpolationAtRetainedPlacesPartII~2b/N02 (format note) — applied

5.34 statement: "Stock(e, h) gives Keeps(v, look(e, h), e, h)" → "Stock(e, h) for an advert f gives Keeps(f, v, look(e, h), e, h)". This matches the five-argument definition of Keeps on the line above. The filed §34 writes the same four-argument form, so this is a rewording, not a change of content.

## Checks

`lake env lean packages/InterpolationAtRetainedPlacesPartII/Suggested.lean`, run from the content checkout: elaborates, with one warning, `declaration uses 'sorry'` (line 101, `finite_setOf_commonPrice_lt`). No `TauCeti.*` import, so nothing was built. The Lean file did not change this round. The six `#check @` lines in one scratch copy give the same types as `signatures.md`: `rowSumSize`, `rowHt` and `Clears` over `[Field K] [NumberField K] [Fintype m] [Fintype n]`; `logHouse` over a number field; `commonPrice` with an unconstrained index type; `finite_setOf_commonPrice_lt` with `[Finite σ] [Fintype ι] [Fintype κ]`, all universes free. That is README 3.19(a), and no binder was lost.

Dependency check:

```text
depcheck: 160 roadmaps, 850 edges, 0 problem(s)
```

Section check (pull-request numbers and commit ids left out):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations; PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartII; PressureLawsAndTaggedPacketsPartIV; GlobalAndLocalRegisters; SimultaneousFeasibilityOfPrices; ObstructionToMixingPartIII; RestrictionSpacesOfStationsPartII; RestrictionSpacesOfStationsPartIII; PressureLawsAndTaggedPacketsPartIII; PressureLawsAndTaggedPacketsPartXI; RestrictionSpacesOfStationsPartV
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. No gate failures were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 (route) | RestrictionSpacesOfStations §1.7(d) | yes (open head) | yes | ambient data and settings fit when log dg, rd and the kit cost are moderate at u and Ram(p) ⊆ primes |
| 1.5 (Dependencies) | HyperfiniteLengthCategories §§2.4 and 2.5 | yes (board design) | yes | internal types αˢ; transfer and the quotation ★ |
| 1.6 (Dependencies) | HyperfiniteLengthCategories §§2.4 and 2.5 | yes (board design) | yes | as above: ★vol, ★Stereo, ★Raw and transfer of (a) |
| 1.7 (Dependencies) | HyperfiniteLengthCategories §§2.4 and 2.5 | yes (board design) | yes | as above: the transfers of the stencil's definitions |
| 1.9 (Dependencies) | HyperfiniteLengthCategories §§2.4 and 2.5 | yes (board design) | yes | ℕˢ and the quotation ★⌊n/log 2⌋ |
| 2.10 (Dependencies) | HyperfiniteLengthCategories §§2.4 and 2.5 | yes (board design) | yes | an internal scale obtained by transfer of a standard existence statement |
| 3.19 | RestrictionSpacesOfStations §1.20 | yes (open head) | yes | N(A) = the largest row sum Σ_j \|σ(A_ij)\| over σ and rows, 0 with no rows |
| 5.30(a) (route) | RestrictionSpacesOfStations §1.6(b) | yes (open head) | yes | μ/b ≤ ν ≤ μ/a, s.t·ν/2 ≤ self ≤ 2·s.t²/a |
| 5.32 (route) | RestrictionSpacesOfStations §1.7(c) | yes (open head) | yes | the settings give bar > 0 |
| 5.32 | RestrictionSpacesOfStationsPartV §1.5 | yes (open head) | yes | pulse(h) = c ↦ depth(P_c, h·n, i); beat = pulse(bar/4); rhythm(r) = r·beat; (b) pulse(h)(c) ≤ d iff h ≤ height_c(d), and h ≤ height_c(pulse(h)(c)) for h ≥ 0 |
| 5.32 | RestrictionSpacesOfStationsPartV §2.8 | yes (open head) | yes | gusts U^d, strokes U^(r) = U^(rhythm(r)); (b) U^e·K ≤ U^d·K if d ≤ e at every chip |
| 5.32 | RestrictionSpacesOfStationsPartV §§3.13 and 3.14 | yes (open head) | yes | light modes (§3.13); (f) U^(1)·B_s(a) ≤ B_s(a′) for light a, a′; plain(s) = B_s(canon) (§3.10) |
| Conventions (letters) | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | U = u ⊗ 1 in the ring T of a prism |
| Scope (comparison) | InterpolationAtRetainedPlaces §2.10(b)–(c) | yes (board design) | yes | "2.10 Masked caps and the coat": (b) the masked cap, (c) the coat |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.32 route: dusk ≥ rhythm(1) | a chip with freq_c = tick_c = 1, n = 8, bar = 4; the wrong model dusk′ = pulse(bar/8); bar → 0⁺ | pulse(h) = ⌈8h⌉: rhythm(1) = pulse(1) = 8, dusk = pulse(8) = 64 ≥ 8; dusk′ = pulse(0.5) = 4 < 8, so U^(dusk′) is not below U^(1) and the comparison would fail; bar/4 ≤ 2·bar for all bar ≥ 0 | holds; a pulse below the beat would break it | route written out; §2.8 added |
| 5.32 route: the chain to plain | modes sep = (shape 1, shift 0) and canon; load(0) = 0 | both light (load moderate at buoy); U^dusk·B(sep) ≤ U^(1)·B(sep) by §2.8(b); U^(1)·B(sep) ≤ B(canon) = plain by §3.14(f) | holds, as the library's sale_voucher composes it (gust_anti, then one_inward) | as above |
| 5.35 Definition 3.30 line | band (1, 2), t = 1, K0 = 10^12 | ℓ = log 2 = 0.693, ν = 1/2, self = 0.5·log(2/0.693) = 0.530, coeff·self = 10^4·0.530 = 5298; one-sided Δ ≥ −μν = −0.347; source lines 2490–2493 put the upper bound alone among the two-sided hypotheses | the corrected attribution matches the source; the identification with coeff·self stays | sentence |
| Conventions: U | every use of the letter, by search | QS_(2·10^8): 1.1, 2.12, 5.30; items: 1.3, 3.18, 3.19, 5.29, 5.33, 5.36; cell: 1.5, 2.14; u ⊗ 1: 5.32, the RSS V exchange (Conventions table, Scope) | no use left out | sentence added |
| 3.19 needs RSS §1.20 | ℚ(i), A = (1, i) and its transpose; no rows | N = 2 against N = 1; N = 0; agrees with `rowSumSize` (sup over the empty set is 0) | same object as the Lean definition | Needs line |
| HLC §§2.4–2.5 on 1.5–1.7, 1.9, 2.10 | the own graph and the edge to HyperfiniteLengthCategories | HyperfiniteLengthCategories (a board design earlier in the order) cites nothing of this roadmap; §2.5 needs only §2.4 | no cycle; depcheck 0, section check 0 | Dependencies, Needs clauses |
| 5.34 Keeps(f, …) | the definition's five arguments against the statement's | Keeps(f, v, k, e, h); Stock(e, h) reads Print against the advert f (5.29), and look(e, h) = index(f, e, h) (3.18) | consistent | wording |
| Contract §§3.15, 4.16, 4.17 | against the WAPI bullet of the Conventions | under WAPI: houses, Audience, hosts, Hospitality, Uniform(K0); Score WAPI-free | the entries now say exactly that | punctuation |

## Beyond the filed text

The filed text lists neither the HyperfiniteLengthCategories §§2.4 and 2.5 entries for 1.5, 1.6, 1.7, 1.9 and 2.10, nor RestrictionSpacesOfStations §1.20 on the 3.19 *Needs:* line. The definition of dusk in the 5.32 route, with RestrictionSpacesOfStationsPartV §2.8 (the family's RSS V §8) on its *Needs:* line, in the contract, in Scope and in the translation table, is also new. So is the Conventions sentence on the four meanings of U.

## Doubts about the filed text

The filed §35 attributes Δ ≥ −μν to the two-sided hypotheses of OAI26BSD Definition 3.30. The source puts it among the one-sided ones. Corrected here after C02 (row below).

## Filed text

| Filed section | Here | Comparison |
| --- | --- | --- |
| §1 | 1.1, route | same statement; the route's sign "§1.7(d)" now names RestrictionSpacesOfStations |
| §5 | 1.5, *Needs:* and Dependencies | same statement; HyperfiniteLengthCategories §§2.4 and 2.5 (HLC I §§4–5) added |
| §6 | 1.6, *Needs:* and Dependencies | same statement; HyperfiniteLengthCategories §§2.4 and 2.5 added |
| §7 | 1.7, *Needs:* and Dependencies | same statement; HyperfiniteLengthCategories §§2.4 and 2.5 added |
| §9 | 1.9, Dependencies | same definitions; HyperfiniteLengthCategories §§2.4 and 2.5 added beside §3.7 |
| §10 | 2.10, Dependencies | same statement; HyperfiniteLengthCategories §§2.4 and 2.5 added beside §3.7 |
| §19 | 3.19, *Needs:* | same statement; RestrictionSpacesOfStations §1.20 added |
| §30 | 5.30(a), route | same statement; the sign "(§1.6(b))" (filed "RSS-I §6(b)") now names RestrictionSpacesOfStations |
| §32 | 5.32, route and *Needs:* | same statement and theorem; the route's dusk is defined as pulse(2·bar) and its comparison with rhythm(1) written out; RestrictionSpacesOfStationsPartV §2.8 (RSS-V §8) added to the needs |
| §34 | 5.34, statement | reworded: the advert f written as the first argument of Keeps, as the definition has it |
| §35 | 5.35, "Two-sided hypotheses" | corrected: RT-InterpolationAtRetainedPlacesPartII~2b/C02. Filed: "M1 Definition 3.30's two-sided hypotheses add Δ ≤ Ctν·log(2/λ), here coeff·self …, and Δ ≥ −μν". Now: Δ ≥ −μν among the one-sided hypotheses, Δ ≤ C·t·ν·log(2/λ) among the two-sided ones |
| Notation (unnumbered) | Conventions, "Letters with two meanings" | the sentence on the meanings of U added |

## For the maintainer

No name that another roadmap cites changed, and no section id changed. The new edges point to roadmaps already among this roadmap's suppliers: HyperfiniteLengthCategories (board design), RestrictionSpacesOfStations (open head) and RestrictionSpacesOfStationsPartV (open head). Neither check changes. Ownership against open pull requests was checked through the sibling heads listed for this job. The round-1 hold on SimultaneousArithmeticRealization (no accepted design, no line in the merge order) is unchanged.
