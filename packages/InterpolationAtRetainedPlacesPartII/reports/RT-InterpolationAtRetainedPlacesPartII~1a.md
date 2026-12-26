<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46561#issuecomment-8098336703 -->
Red team round 1 pass a (claude) of d985b2e

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources, none shared beyond five consecutive words that the mathematics forces; largest share OAI26lib, 35 of 51 locators (OAI26TSF 10, OAI26BSD 6); contents compared with OAI26lib's folders: the sections correspond one to one to its files (Layer 3 to Menu, Layer 4 to Supply, Layer 5 to Offers), in the order the *Needs:* lines force (3.16 → 3.17 → 3.18 → 3.19; 4.20 → … → 4.27; 5.28 → … → 5.34) and the filed text fixes, while Layers 1 and 2 gather files of three folders by subject; reported to the human reviewers, not a finding.

**Research link:** the roadmap states the stage data and supply for Theorem 15.1 "Interpolation at all retained places" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and the corresponding construction of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*; 4.27 is the collection's form of Theorem 8.19 there. Rests on the README Summary and on both texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF, OAI26BSD and OAI26lib, unrefereed preprints and a Lean library of openai/math (read). Field: number theory. No cited author matches the pull request's author. Fit: seventeen of its eighteen supplier roadmaps are not yet on main; Mathlib's number fields lie below them.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) SimultaneousArithmeticRealization, cited for eleven sections in fifteen of the 36 sections, has no roadmap text and no place in the merge order, so none of those citations can be held to a section

   An implementer who opens SimultaneousArithmeticRealization §2.7 for the clauses of a dial, §3.12 for SKUs, items and Supply, or §§4.16–4.17 for Hospitality, Score and Uniform finds nothing: the headline 2.13 and the definitions of 1.2, 1.3, 1.6, 1.7, 3.17, 3.18 and 4.20 rest on carriers that no accepted text states, and this roadmap would reach the roadmap repository citing a folder that does not exist.

   How I know. `merge-order/ORDER.txt` lists SimultaneousArithmeticRealizationPartII, PartIII, PartIV and PartV and no line `SimultaneousArithmeticRealization`. `packages/SimultaneousArithmeticRealization/` holds a filed text, a triage and two design reviews that both ask for changes, and neither a `design/` folder nor a `README.md`; it is not on the roadmap repository's main branch and no open pull request adds it. The other five board-only suppliers (InterpolationAtRetainedPlaces, ObstructionToMixingPartIII, HyperfiniteLengthCategories and its Parts II and V) each have an accepted design and a line in the merge order above this roadmap, and I checked their cited sections there. The dependency check prints no problem, but it has no line for this supplier to compare with; and by the README's own convention (Conventions, "Needs lines and Dependencies", line 50) the ids of this supplier stand only in the `### Dependencies` paragraphs, where the section check does not read them. So no tool will stop the port.

   What I could confirm: the filed text of that roadmap (board issue 41546) states, under the family's numbers §§1, 2, 7, 8, 9, 12, 13, 14, 15, 16 and 17, everything this roadmap uses, with matching hypotheses (the clauses of a dial and N, n ≥ 10^6; base = n·#D/ρ; items with h ≤ G⁴ and 0 ≤ e ≤ G⁴; Quality with the two 1/N slacks; houses, hosts, Hospitality and Uniform under WAPI, Score without it), and its five filed layers put those sections where the ids 1.1, 1.2, 2.7–2.9, 3.12–3.15, 4.16 and 4.17 expect them. So the owner is named and nothing used is unowned; what is missing is the text.

   The smallest repair. No sentence of this README is false and none needs rewriting; re-planning that roadmap's objects here is excluded. The repair is one of order: this package is not ported while SimultaneousArithmeticRealization is absent from the merge order, and when its design is accepted the eleven ids and the name below are resolved against it (the row of the Conventions table at line 40, the five `### Dependencies` paragraphs, the contract at line 863). The name to resolve then: 1.3(b) and 1.7(c) call the mark of a table `gate(g)`, while that roadmap's filed §12(d) calls it `table(G)`. If a repair answers that nothing in this folder can be changed for it, that is right for the text; the hold on the port is the point.

**Summary.** One finding (R01, P2), three small corrections and three format notes. The mathematics of the 36 sections was recomputed and holds; the Lean statement is true as typed and agrees with 3.19(a); the text carries the filed text of board issue 41809 without departure. The one finding is about a supplier, not about a statement: SimultaneousArithmeticRealization has no text at any head and no place in the merge order.

## C01 — The Conventions sentence that every definition of Layers 3 and 4 is free of WAPI contradicts the sentence before it

In the bullet "WAPI and PrismAPI" (line 55) the README first says that the choreography of 3.19(c) is defined under WAPI, since it contains Premises, and then that "every definition of Layers 3 and 4" is WAPI-free. Choreography(Φ) is a definition of Layer 3 and 3.19(c) opens it with "Assume WAPI". A reader deciding which instance arguments a Layer 3 declaration carries gets two answers. Write "every other definition of Layers 3 and 4".

## C02 — The Check "ℚ" of 1.2 speaks of a scenery with no primes, which is not a scenery

The second Check of 1.2 (line 120) says "for primes = ∅, retain = ∅ and the bound #retain·wt_K ≤ l holds". By 1.2(a) the set primes contains the marked prime q, so it is never empty. The case is a true boundary case of clause (c), which takes any finite set Π. Write "for Π = ∅ in (c), there are no places and both counts are 0".

## C03 — With one input and a positive integer denominator, form(A, d, σ) of 3.16(a) is the twist of InterpolationAtRetainedPlaces §3.14, and 3.16 does not say so

InterpolationAtRetainedPlaces §3.14 defines, for A : Gal → K^(L×L) and d ∈ ℕ with d > 0 and every d·A(σ) integral, twist(A, d, σ)(p₁, p₂) = d·p₂ − act(d·A(σ))(p₁). At J a point and d a positive integer this is form(A, d, σ)(x, y) = d·y − act(d·A_σ)(x) of 3.16(a), and Denom(A, d) is "common denominator". The README records the parallel for the roller (4.23), the guest ceiling (4.26) and the curtain (Scope, line 830) but not for the object they are all built on, so an implementer would define it twice. Add to 3.16, or to that Scope bullet, one sentence: with one input and d ∈ ℕ, form and common denominators are that roadmap's twist and Denom; here the inputs are indexed by J and d ranges over O_K.

## N01 — Six suppliers are cited with ids only in the Dependencies paragraphs

The *Needs:* lines name InterpolationAtRetainedPlaces, SimultaneousArithmeticRealization, ObstructionToMixingPartIII and the three HyperfiniteLengthCategories roadmaps without ids and point to the layer's Dependencies paragraph. The pointer is readable, and I resolved every such id by hand (table below), but the section check reads *Needs:* lines only. When those roadmaps have heads the tools can read, move their ids onto the *Needs:* lines in the form the other suppliers already have.

## N02 — Two worked values use n = 0 and n = 1, which no dial has

"tix is never 0" (line 62) and the second Example of Layer 3 (line 448) evaluate tix at n = 0 and n = 1; a dial has n ≥ 10^6 (SimultaneousArithmeticRealization, statement on dials, as 4.27 itself says). They are values of the formula (n + 1)^(−2), not instances of a flyer; say so, or use n = 10^6.

## N03 — OAI26BSD Definition 3.29 runs over two pages

5.35 and the References give "Definition 3.29 (p. 50)"; the part cited (K internally finite and Galois, the moderate bounds, the listed primes) is on p. 51 of the printed text. RestrictionSpacesOfStations §1.1 cites the same definition as pp. 50–51.

## Questions for the author

- The Downstream consumers bullet on RestrictionToSynchronizedIntervalsPartII, PartIII and PartVIII names sections of this roadmap that they use. Those three have only filed texts, whose "Part II §n" I could not tell apart from their own family's Part II; which sections do they cite?

## Supplier citations

Every section is new, so every citation is listed: the items of each *Needs:* line that cite another roadmap, then the items of the layer's Dependencies paragraph for that section. "Board design" is the accepted design of a roadmap that is in the merge order and has no pull request yet.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §§1.4, 1.5, 1.6 and 1.7 | yes (open head) | yes | §1.5 station fields are Galois; §1.7(c)–(d) settings and fit as used |
| 1.1 | HyperfiniteLengthCategories §§2.4 and 3.6 | yes (board design) | yes | heading and subject read, clauses not opened |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 4.12 and 5.14 | yes (board design) | yes | §5.14(b)–(e) gaps recomputed; §4.12(a) light sets; §1.2(e) testable |
| 1.2 | RestrictionSpacesOfStations §§1.4 and 1.5 | yes (open head) | yes |  |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | yes |  |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (open head) | yes | heading and subject read, clauses not opened |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes (open head) | yes |  |
| 1.2 | SimultaneousArithmeticRealization §§1.1, 2.7, 2.8 and 2.9 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 1.3 | SimultaneousFeasibilityOfPrices §1.6 | yes (open head) | yes |  |
| 1.3 | GlobalAndLocalRegisters §§1.2 and 1.3 | yes (open head) | yes | heading and subject read, clauses not opened |
| 1.3 | SimultaneousArithmeticRealization §§3.12, 3.13, 3.14 and 3.15 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 1.3 | InterpolationAtRetainedPlaces §6.20 | yes (board design) | yes |  |
| 1.4 | HyperfiniteLengthCategories §2.5 | yes (board design) | yes |  |
| 1.4 | ObstructionToMixingPartIII §6.21 | yes (board design) | yes |  |
| 1.5 | GlobalAndLocalRegisters §2.5 | yes (open head) | yes | heading and subject read, clauses not opened |
| 1.5 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes |  |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes |  |
| 1.5 | HyperfiniteLengthCategoriesPartII §§1.2 and 4.12 | yes (board design) | yes |  |
| 1.5 | HyperfiniteLengthCategoriesPartV §§1.1 and 1.2 | yes (board design) | yes |  |
| 1.6 | GlobalAndLocalRegisters §§3.7 and 3.8 | yes (open head) | yes | heading and subject read, clauses not opened |
| 1.6 | SimultaneousArithmeticRealization §§2.7, 2.8 and 3.14 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | yes |  |
| 1.7 | SimultaneousFeasibilityOfPrices §1.3 | yes (open head) | yes | heading and subject read, clauses not opened |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes |  |
| 1.7 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | heading and subject read, clauses not opened |
| 1.7 | SimultaneousArithmeticRealization §§1.1, 1.2, 3.13, 3.14 and 3.15 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 1.8 | GlobalAndLocalRegisters §5.15 | yes (open head) | yes | (b) zooms, (d) deliveries |
| 1.8 | SimultaneousArithmeticRealization §2.7 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 1.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 1.9 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | heading and subject read, clauses not opened |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | yes | heading and subject read, clauses not opened |
| 1.9 | HyperfiniteLengthCategories §3.7 | yes (board design) | yes |  |
| 2.10 | SimultaneousFeasibilityOfPrices §1.5 | yes (open head) | yes | (a): the five inequalities of a scale, H = M^(J^4) |
| 2.10 | ObstructionToMixingPartIII §6.20 | yes (board design) | yes | N0 = n^128, n = 2^bit, bit = Qbits_K/2^20 exact |
| 2.10 | HyperfiniteLengthCategories §3.7 | yes (board design) | yes |  |
| 2.10 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 5.14 | yes (board design) | yes |  |
| 2.10 | HyperfiniteLengthCategoriesPartV §1.1 | yes (board design) | yes | (c): width = exp(exp((17/16)·log log H)) |
| 2.11 | ObstructionToMixingPartIII §6.20 | yes (board design) | yes | env(L) components and (c) Large(Ej_j), j > 4 |
| 2.11 | SimultaneousArithmeticRealization §§1.1 and 2.7 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 2.11 | HyperfiniteLengthCategories §§2.5 and 3.7 | yes (board design) | yes |  |
| 2.11 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 2.12 | HyperfiniteLengthCategories §3.6 | yes (board design) | yes | heading and subject read, clauses not opened |
| 2.12 | HyperfiniteLengthCategoriesPartII §§1.2, 4.12 and 5.14 | yes (board design) | yes |  |
| 2.13 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 2.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | yes |  |
| 2.13 | SimultaneousArithmeticRealization §§1.1, 2.7, 3.15, 4.16 and 4.17 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 2.13 | ObstructionToMixingPartIII §§6.20 and 6.21 | yes (board design) | yes | §6.21(b) Veto, (c) Can, (d) the goal |
| 2.13 | HyperfiniteLengthCategories §2.5 | yes (board design) | yes |  |
| 2.14 | GlobalAndLocalRegisters §§1.1, 1.2, 1.3 and 1.4 | yes (open head) | yes | §1.1(b)–(c) levels; §1.2 spines; §1.4 existence of readers |
| 2.14 | PressureLawsAndTaggedPackets §§1.1, 1.4 and 2.1 | yes (open head) | yes |  |
| 2.14 | SimultaneousArithmeticRealization §§3.12 and 3.15 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 2.15 | GlobalAndLocalRegisters §5.15 | yes (open head) | yes |  |
| 2.15 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 2.15 | HyperfiniteLengthCategoriesPartII §§1.2 and 5.14 | yes (board design) | yes |  |
| 2.15 | HyperfiniteLengthCategoriesPartV §§1.1 and 1.2 | yes (board design) | yes |  |
| 3.16 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | (a): act uses the entrywise coeff, 0 on non-integral entries |
| 3.17 | SimultaneousArithmeticRealization §3.12 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 3.18 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes |  |
| 3.18 | SimultaneousArithmeticRealization §3.12 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 3.19 | RestrictionSpacesOfStations §§1.1 and 1.2 | yes (open head) | yes | §1.2(c): a clearing scalar below the price, finite nonempty family |
| 3.19 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 3.19 | DiophantineApproximationAndTranscendence §0.3 | yes (main) | yes | names `TauCeti.finite_setOf_absMulHeight₁_le`, present at the pin |
| 3.19 | HyperfiniteLengthCategories §2.5 | yes (board design) | yes |  |
| 4.20 | PressureLawsAndTaggedPackets §§1.9 and 2.3 | yes (open head) | yes | §2.3 has the image clause |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.20 | SimultaneousArithmeticRealization §§3.12 and 3.15 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 4.20 | InterpolationAtRetainedPlaces §§1.1, 1.3, 2.6 and 2.10 | yes (board design) | yes |  |
| 4.21 | PressureLawsAndTaggedPackets §§2.3 and 2.12 | yes (open head) | yes |  |
| 4.21 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.21 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes |  |
| 4.21 | InterpolationAtRetainedPlaces §§1.3, 3.12 and 3.13 | yes (board design) | yes | §3.12(b) both clauses, (c); §3.13(a) |
| 4.22 | RestrictionSpacesOfStations §§1.1 and 1.4 | yes (open head) | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | (b): surcharge = log[K:ℚ] + cost + 1 and the three comparisons |
| 4.23 | PressureLawsAndTaggedPackets §§2.3 and 2.12 | yes (open head) | yes |  |
| 4.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.23 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes |  |
| 4.23 | InterpolationAtRetainedPlaces §§1.3, 2.7, 3.12 and 3.13 | yes (board design) | yes | §3.13: wheel, dutyB, the spin (b) |
| 4.24 | PressureLawsAndTaggedPackets §§1.7, 2.3 and 2.12 | yes (open head) | yes |  |
| 4.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.24 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes | (a): e_k = e_x − H_x(f), ht_k + r ≤ ht_x |
| 4.24 | InterpolationAtRetainedPlaces §§1.3, 2.6, 2.7, 2.11, 3.12 and 3.13 | yes (board design) | yes | §2.11(a)–(b) chunks and their cost |
| 4.25 | PressureLawsAndTaggedPackets §§1.7 and 2.3 | yes (open head) | yes |  |
| 4.25 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.25 | InterpolationAtRetainedPlaces §§2.6, 2.11, 3.13 and 5.19 | yes (board design) | yes | §5.19 Discount with nine arguments, as used; §2.11(c) |
| 4.26 | PressureLawsAndTaggedPackets §§2.3 and 2.6 | yes (open head) | yes |  |
| 4.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.26 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes |  |
| 4.26 | InterpolationAtRetainedPlaces §§1.3, 2.6, 2.9 and 2.10 | yes (board design) | yes | §2.9 slush and (b); §2.10 mcap, (a) |
| 4.27 | PressureLawsAndTaggedPackets §§2.3, 2.6 and 2.12 | yes (open head) | yes |  |
| 4.27 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.27 | InterpolationAtRetainedPlaces §§3.12, 3.13 and 5.19 | yes (board design) | yes |  |
| 5.28 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 5.28 | SimultaneousArithmeticRealization §4.17 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 5.28 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 5.29 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes |  |
| 5.29 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes |  |
| 5.29 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 5.30 | RestrictionSpacesOfStations §§1.5 and 1.6 | yes (open head) | yes | §1.6(b) the five inequalities; §1.5 dg ≥ 1 |
| 5.30 | RestrictionSpacesOfStationsPartII §§1.1, 1.2 and 1.3 | yes (open head) | yes |  |
| 5.30 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes | discFactor 1 or 4; the height bound of Packets |
| 5.30 | HyperfiniteLengthCategoriesPartII §§1.2 and 5.14 | yes (board design) | yes |  |
| 5.30 | InterpolationAtRetainedPlaces §§2.9, 3.12 and 3.13 | yes (board design) | yes |  |
| 5.31 | PressureLawsAndTaggedPackets §§2.5, 2.6 and 2.12 | yes (open head) | yes |  |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 5.31 | SimultaneousArithmeticRealization §4.17 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 5.32 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes |  |
| 5.32 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes |  |
| 5.32 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 5.32 | RestrictionSpacesOfStationsPartIII §§1.2 and 1.6 | yes (open head) | yes | §1.2(d) sum of diff(p) is rd; §1.6(d) sepBill |
| 5.32 | RestrictionSpacesOfStationsPartV §§1.5, 3.10, 3.11, 3.12, 3.13 and 3.14 | yes (open head) | yes | §1.5 rhythm; §3.11 clearing; §3.14 has (f) |
| 5.32 | RestrictionSpacesOfStationsPartII §§1.1, 1.2 and 3.13 | yes (open head) | yes | §1.2(a) load(e) = e/n; §3.13 booking = ⌈floorWide·n⌉ |
| 5.32 | InterpolationAtRetainedPlaces §5.19 | yes (board design) | yes |  |
| 5.33 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes |  |
| 5.33 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 5.33 | RestrictionSpacesOfStationsPartII §§1.1, 1.2 and 5.19 | yes (open head) | yes |  |
| 5.33 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes | (b): clients, bought families, cashBound |
| 5.34 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 5.34 | SimultaneousArithmeticRealization §3.15 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |
| 5.34 | HyperfiniteLengthCategories §§4.9, 4.10 and 4.11 | yes (board design) | yes | heading and subject read, clauses not opened |
| 5.34 | HyperfiniteLengthCategoriesPartII §§1.2 and 5.14 | yes (board design) | yes |  |
| 5.36 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws contains Grading |
| 5.36 | SimultaneousArithmeticRealization §4.17 | no text at any head | not checkable | R01; the family-numbered section of its filed text states what is used |

5.35 cites no roadmap.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `finite_setOf_commonPrice_lt` (Lean) and 3.19(a) | K = ℚ, 1×1, σ a point, r = 1; σ empty, r = 1 and r = 0; ι empty; r ≤ 0 with σ nonempty | r = 1: b ∈ {±1, ±2} (3 > e), b·a ∈ {0, ±1, ±2}, so a ∈ {0, ±1, ±2, ±1/2}, 7 families; σ empty: the set of levels is ℝ, `sInf` = 0, one family, 0 < 1 true, 0 < 0 false; ι empty: one family; r ≤ 0, σ nonempty: every level is ≥ logHouse b ≥ 0, so price ≥ 0 and the set is empty | finite in every case | none |
| `commonPrice` junk values | σ infinite (not allowed by `[Finite σ]`) | A_k = (2^(−k)): no b clears all, the set of levels is empty, `sInf ∅` = 0 < 1, infinitely many families | `[Finite σ]` is needed and present | none |
| `Clears` without b ≠ 0 | b = 0, A = (1/2) | logHouse 0 = 0, rowHt 0 = 0: would clear at 0 | the conjunct is present | none |
| 1.2(c) count of places | ℚ(i), Π = {2, 3}; ℚ(∛2); Π = ∅ | 2·2 = 4, weights 1/2, group sums 1; 3·#Π; 0 | as stated; prime ideals would give 2 | C02 (the label of the Π = ∅ case) |
| 1.1 order of scales | indices 2, 3, 4·10^8 < K − 1 = 509999999; Slack_(6·10^8) ≤ Slack_0 = Q_K = Ej_0 | Q_(4·10^8) < Q_(K−1) ≺ Slack_i; 7·10^8 > K + 1 so T above every power of Ej_54; wrong variant T = QN_(4·10^8) < Q_(K−1) fails 1 ≺ T | holds | none |
| 2.10 drum | N0 = 2^(Qb/2^13), Qb = Qbits_K | 5/2^13 = 0.00061035 ≥ 0.00057; exponent 4: 0.00048828 < 0.00057; (2·N0^5)^(17/16) = 2.09·N0^5.3125 ≤ N0^6/2; log H = J^5·log 2 = N0^30·log 2; 32·Qb^16 ≤ Qb^17; 64·Qb^56 ≤ 2^(6Qb/2^13) | holds; 5 is the least exponent | none |
| 2.11 pitch | logUnit at x = 2, 10 | ⌊2.885⌋ = 2, 2·log 2 = 1.386 ∈ [1, 2]; ⌊14.427⌋ = 14, 9.704 ∈ [9, 10]; nearest integer at 2 gives 2.079 > 2; W ∈ [(n−1)/n·rolls, rolls]; 300000·Qb^21 ≤ Qb^76; 100000·N0^200·bell^20 ≤ bell^30 | holds | none |
| 2.12 capacities | Slack_(6.3·10^8) against N0^40 | 2^(Qb/idx^i) ≤ 2^(40·Qb/8192) once idx^i ≥ 205; Ej_14·Cloud_(6.4·10^8)² ≤ Cloud_(6.3·10^8) | holds | none |
| 2.13 premises | ℚ(√−3); bell = Ej_4 | no i, Uniform silent; 1 ≺_(Ej_4) Ej_4 false, Large fails | the hypotheses are used; the statement matches the library's `premises` binder for binder | none |
| 3.16(a) forms | ℚ, A = (1/2), (x; y) = (2; 1), d = 2 and d = 1 | d = 2: 2·1 − act((1))(2) = 0; d = 1: act((1/2)) = 0 by the entrywise coeff, form = y ≠ y − x/2 | the denominator is needed | C03 (pointer to the one-input owner) |
| 3.18 regret | U = {u, w}, (1, 1), (0, 0), ask (1, 1/2) | regret u = 1/2, regret w = 1; height alone picks w with entropy shortfall 1 > 1/2 + tix | as stated | none |
| 3.19(b) boxes | ε = 1/2, x = ±0.4; ε = 1/4, b = 1 | −1 and 0; values −4…4, box(1) = 4; equal boxes give \|x − y\| < ε; the band chain log b.a ≤ log s_y.a ≤ log s_x.a + tix | holds | none |
| 4.20(iii) and its Check | base = n·#D/ρ with D = Pad × L × Arch K, ρ = pad | n·pad·#L·deg/pad = n·rods = par; rent = par·n = base·n | par is the base | none |
| 4.22(b) curtain | ℚ, kit (1), A_j = (1), u = v = q = 0, x_j = −1, y = 1 | surcharge = 1; form = 1 + #J; bound (#J + 1)·e^8; without log(#J + 1): e^8 = 2980.96 < 1 + #J at #J = 2980 | the term is needed; J empty gives (a) | none |
| 4.22(c)–(d) blurring | A = (2), (1), m = 2, x = 3; ℚ(∛2) | 6 ∈ 2ℤ, 3 ∉ 2·O_K; coordinates 3·#I·#L against C·D·#I = 9·#I·#L | holds for every field, as the library states Blurred | none |
| 4.24(i), (iv), (v), (vii) | g = 1; W = curtain(top, g) | 2 ≤ e^4; 1 + 2/e = 1.736 > e^(1/e) = 1.445; e_k/#I ≥ C(Σu + v − bill) − 2CD·e^(−g) + gap; W ≥ top + g + 10 ≥ 11 | holds | none |
| 4.25(i) | h·H(supplement) + #I·h·m·log p·D²·#L | = h·#I·C·D·(W + 2e^(−g)), as D²·#L = C·D; needs g ≤ W − m·log p, true as m·log p ≤ top | holds | none |
| 4.26 utility | A = 0, u = v = 0, coordinates in {−1, 0, 1} | entropy #J·C·log 3 against C·(2·#J + slush) | the term 2·#J is the one that grows with #J | none |
| 4.27(iv) | substitute gap ≤ rods·(boxOffice − entry) | price ≤ rods·due(y) + #primes·depth·rods·(boxOffice − entry) − Σsave·rent; equals the library's `rebate_back` | holds | none |
| 5.28 | n = Ej_74 in place of Q_(10^9) | tix ≈ 2^(−2·Qb^75) > trim = 2^(−100·Qb^76) | n far above fader is needed | none |
| 5.29 | x = y = 0, band (1, 2), thickness 1 | μ = log 2, ν = 1/2, earn = −0.693, total = 0 | as stated | none |
| 5.30(a) | n = 10, s.t = 1/4 | m = 3, m/n − s.t = 0.05 ∈ [0, 0.1); due/n² and s.t·(w·μ_b + s.t·κ) agree term by term; ℓ·log(2/ℓ) ≤ 0.735 on (0, log 2] | holds | none |
| 5.30(d)–(e) | dutyB and slush of the supplier | W = overhead + curtain(n·w, fader) = n·w + 3·overhead + hlog(\|Pod\|ₕ + 1) + fader + 10; X = 4 + overhead + n·y + 2(n·s.t + 1) ≤ (n + 1)·M | holds | none |
| 5.31(iii)–(iv) | y ≥ 1; dyadic slot | v = n(y − 2·fold) ≥ 0; fare(y) − s.t·ν·rd/2 = y·ν + coeff·self = cash | holds | none |
| 5.32 lint | normalise the supplier's lint by area = dg·\|L\|ₕ·n² | D·(m/n)·(2·bar·log p + 1/n)·e^(−n), the README's formula with m = sepBill | holds | none |
| 5.36 | a = max(min(e, r/par), 0), b = max(p/rent, h) | 0 ≤ a ≤ max(r/par, 0); e − a ≲ 0; 0 ≤ b − h ≲ 0 | holds | none |
| Conventions, WAPI | Choreography(Φ) of 3.19(c) | defined with Premises, under WAPI | the sentence "every definition of Layers 3 and 4" is wrong for it | C01 |

## Checks run

Dependency check:

```text
depcheck: 157 roadmaps, 827 edges, 0 problem(s)
```

Section check (pull-request numbers and commit ids left out):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations; PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartII; PressureLawsAndTaggedPacketsPartIV; GlobalAndLocalRegisters; SimultaneousFeasibilityOfPrices; RestrictionSpacesOfStationsPartII; RestrictionSpacesOfStationsPartIII; PressureLawsAndTaggedPacketsPartIII; PressureLawsAndTaggedPacketsPartXI; RestrictionSpacesOfStationsPartV
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. Neither check sees the supplier of R01.

## Verified sound

- **Lean.** 6 declarations read (5 definitions with real bodies, 1 theorem with `sorry`). The file has no `variable` line: each declaration carries every binder in its own signature, so none can be lost. `finite_setOf_commonPrice_lt` is true as typed, at the README's generality (any universes, `[Finite σ]`). The five definitions are word for word those of RestrictionSpacesOfStations' own Lean file in another namespace, so the price stated here is that roadmap's. No `set_option`, no `lemma`, no sorry'd data, one Mathlib module imported. Headline theorems: the premises 2.13, finite menus 3.19(a), Retail and the choreography 3.18–3.19(b)–(c), the four supplies 4.27, stock at a playhouse 5.31 with 5.36, 5.32 and 5.34. One is statable at the pins and is stated; the module docstring names the others with the carriers they lack, and I agree with each. Nothing is padding: the theorem is not one library lemma (it needs the clearing scalar and a quotient of two finite sets).
- **Targets.** 36 sections read, every statement, route and Check; 32 Checks and 4 convention witnesses recomputed, none false, none vacuous (each names the wrong variant it excludes).
- **Library at the pins.** 8 declarations opened: Mathlib `NumberField.Embeddings.card`, `NumberField.Embeddings.finite_of_norm_le` (with `[NormedField A] [IsAlgClosed A] [NormedAlgebra ℚ A]`, as the contract says), `PadicComplex.isAlgClosed`, `PadicComplex.charZero`, `IsGalois.card_aut_eq_finrank`, `NumberField.house`; Tau Ceti `TauCeti.finite_setOf_absMulHeight₁_le` and `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` in TauCeti/NumberTheory/Height/Absolute.lean. The pins have no `commonPrice`, `rowHt`, `logHouse` or `rowSumSize`.
- **Supplier citations.** 122 rows above: 107 found and stating what is used (11 of them read at the level of heading and subject), 15 of the supplier of R01. Named under Downstream consumers only and found: SimultaneousArithmeticRealizationPartV §5.24, SimultaneousNearMinimizers §4.21, RestrictionSpacesOfStationsPartVI §1.2, PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(c)–(d), RestrictionSpacesOfStationsPartII §§3.8 and 3.9.
- **Locators.** 11 of 11 manuscript locators found at the printed number and page: OAI26TSF Section 8.2 (p. 171), Theorem 8.19 (p. 175, with λ ≤ .61 in 8.2.1, the three conditions, ε∗ = exp(−n^.25) and n^(−.5)), Section 15.1.1 (p. 398), Theorem 15.1 (p. 399), Section 15.1.4 (p. 401, the mesh 1/n, Z ≥ 6tR and the kernel height), the paragraph on the discriminant (p. 412); OAI26BSD Definitions 3.29 (N03), 3.30 (p. 51), Section 3.5.1 (p. 62), Definition 3.42 and Proposition 3.43 (p. 63). Of the library, 5 files read at commit 25d68c0: AM/Premises.lean, AM/Scenery.lean, AM/Menu/Baskets.lean, AM/Supply/Supply.lean, AM/Supply/MuteSign.lean; every declaration name the README gives for them is there, and `premises`, `baskets`, `cube_back`, `direct_back`, `generic_back`, `rebate_back` and the four blurring statements say what 2.13, 3.19(a), 4.27 and 4.22(c)–(d) say, with the same hypotheses and instance arguments.
- **Ownership.** Soundstage, scenery, playhouse, flyer, Retail, roller, loom, guest ceiling, nil sale: no other roadmap on main or at an open head states them (search by object). The merge order lists this roadmap last, after every supplier it lists.
- **Policy.** No pull-request number, process word, machine path or source line number in the README or the Lean file; every section has a locator and a *Needs:* line; the package adds nothing to a supplier and declares none planned.
- Filed text: 35 sections compared; departures: none. The theorem of the filed §29 stands as 5.36 (moved, with the reason given); 1.2(c), 4.22(d), the Checks and the written-out routes are additions and were checked as the rest.

Source independence: 12 passages compared with 3 sources, none shared beyond five consecutive words that the mathematics forces; largest share OAI26lib, 35 of 51 locators (OAI26TSF 10, OAI26BSD 6); contents compared with OAI26lib's folders: the sections correspond one to one to its files (Layer 3 to Menu, Layer 4 to Supply, Layer 5 to Offers), in the order the *Needs:* lines force (3.16 → 3.17 → 3.18 → 3.19; 4.20 → … → 4.27; 5.28 → … → 5.34) and the filed text fixes, while Layers 1 and 2 gather files of three folders by subject; reported to the human reviewers, not a finding.

Research link: the roadmap states the stage data and supply for Theorem 15.1 "Interpolation at all retained places" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and the corresponding construction of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*; 4.27 is the collection's form of Theorem 8.19 there. Rests on the README Summary and on both texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF, OAI26BSD and OAI26lib, unrefereed preprints and a Lean library of openai/math (read). Field: number theory. No cited author matches the pull request's author. Fit: seventeen of its eighteen supplier roadmaps are not yet on main; Mathlib's number fields lie below them.

## Not verifiable

- The eleven sections of SimultaneousArithmeticRealization (R01): no text to open.
- GlobalAndLocalRegistersPartV §6.16(d), named once under Downstream consumers: that package has a filed text only; its filed layers put §16 in a sixth layer.
- The remaining library files (some forty-five under EllipticRank/Ambient, Arrow and Dense): not in the sources cache; their declaration names and the status "proved in the collection's Lean development" for the sections they carry were not opened.
- Whether the Lean file elaborates: no build was run in this pass; the statement was read against the pinned sources only.
- Ownership against board packages that have no text yet (the later parts of this family).

## Source issues

- none

## For the human reviewers

- **Licence.** `commonPrice`, `rowHt` and the statement of `finite_setOf_commonPrice_lt` (binders K, ι, κ, σ, r) agree with `commonPrice`, `rowHt` and `baskets` of openai/math, lean/OAI/NumberTheory (RankCircuits/Square, EllipticRank/Ambient/Menu/Baskets.lean); Apache-2.0 per the filed text.
- **Licence.** The README's sections correspond one to one to files of that library, as the filed text of board issue 41809 prescribes; whether a module tree is an arrangement to avoid is yours to say.
- **Not tested.** OAI26lib carries 35 of 51 locators; 5 of its roughly 50 cited files were read, so wording and statements were compared for 2.13, 1.2, 3.19(a), 4.22(c)–(d) and 4.27 only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d985b2ec4dc068d12388ed4349a84560b3b5e5d2", "job": "RT-InterpolationAtRetainedPlacesPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
