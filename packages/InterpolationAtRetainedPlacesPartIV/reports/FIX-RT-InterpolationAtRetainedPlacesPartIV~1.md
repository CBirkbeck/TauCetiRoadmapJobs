# FIX-RT-InterpolationAtRetainedPlacesPartIV~1: repair of red-team round 1

Both passes (RT-InterpolationAtRetainedPlacesPartIV~1a and ~1b) accept the roadmap and raise no finding (no R or F item). Between them they raise six small corrections (a/C01, a/C02, b/C01–b/C04), one format note (a/N01) and one question for the author (b). I verified each correction against the supplier text it names, and all six are true. I applied all six, including every other place with the same construction. The note asks for nothing that can be done now (section below). I answered the question with a citation. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. Every change is in `packages/InterpolationAtRetainedPlacesPartIV/README.md`.

## RT-InterpolationAtRetainedPlacesPartIV~1a/C01 (small correction) — applied

Conventions, Words with other meanings: "the integer box of InterpolationAtRetainedPlaces §2.8" → "§2.7". In the accepted design of InterpolationAtRetainedPlaces, §2.7 is "Boxes of integers" (side(x) = ⌈e^x⌉, X(x) = {0, …, side(x) − 1}) and §2.8 is "Small decks and cubes". I checked the other homonym locators on the same line against that design, and they are right: §5.17 duo, §1.1 marks, §1.2 dyes of shades, §6.21 paints.

## RT-InterpolationAtRetainedPlacesPartIV~1a/C02 (small correction) — applied

- 2.7: InterpolationAtRetainedPlacesPartII 2.11 added to the Needs line and to the Layer 2 Dependencies. That section defines k = logUnit(n)·rolls and W = k·log 2/n, which 2.7(b) and its route use. The supplier contract for §2.11 now reads "the dial's k = logUnit(n)·rolls and the width W = k·log 2/n (1.1, 2.7)".
- 2.10: RestrictionSpacesOfStationsPartII §1.2 added to the Needs line, to the Dependencies and to the §1.2 contract line. Its (b) defines Pass(x, y, A), used in 2.10(a)–(b). Its (c) gives ht(natMat m) ≤ logSize m, used in the route of (b).

## RT-InterpolationAtRetainedPlacesPartIV~1b/C01 (small correction) — applied

- 2.10 and 5.20: HyperfiniteLengthCategories 4.11 added to both Needs lines and Dependencies, and "5.20" added to the §4.11 contract line. HyperfiniteLengthCategories §4.11(b) states that a definition by cases on a decidable condition whose condition and branches are plots is a plot. The conditions of vx and vy₂ (Ready, membership in the menu) and of castLine (Lamp, Strip, Handy) are internal predicates, so the rule applies.
- 0.27, 2.9 and 5.24: "HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only)" added to the three Needs lines and their Dependencies. This is the supplier's own form, which its §§2.7, 3.9, 3.10 and 3.11 use. The contract line for §2.22(c) was already there.
- 3.13: "PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 (for the Checks only)" added to the Needs line and the Dependencies. Four contract lines and one clause in Scope were added. At the open head the four sections give what the Check uses:
  - §1.1: positive cells, which avoid 0;
  - §1.3: the unit law e_(F,U)(1) = 0 when 0 ∉ U;
  - §1.4: the lifted projection e^W_(F,U)(x)(j) = e_(F,p^j U)(x(j));
  - §1.5: proj_(F,U)(g) = e^W_(F,U)(wval g).
- Pattern: no other definition by cases is said to be legal without a citation. 4.16 defines read(a) by cases but claims no legality. 2.8 (tail) and 5.23 (resX) are not definitions by cases.

## RT-InterpolationAtRetainedPlacesPartIV~1b/C02 (small correction) — applied

Words with other meanings, last bullet:
- "RestrictionSpacesOfStationsPartVI (clips; …" → "(clip, as in its clipHull, not the clips of 2.5; …". At its open head that roadmap has clipHull, clipHull₂ and "the degenerate clip", and no "clips".
- "and SimultaneousArithmeticRealizationPartIV (bench)" is dropped. At its open head that roadmap has only "benchmarks", twice. A search of the open heads, main and the board's packages finds "bench" elsewhere only as the file name Pr/Bench.lean on a Locators line of ArithmeticTensorProductFormulaPartVII.
- "HyperfiniteLengthCategoriesPartV (clips)" is kept: its design has "clamps and clips".

## RT-InterpolationAtRetainedPlacesPartIV~1b/C03 (small correction) — applied

5.26: one sentence added after the list: "InterpolationAtRetainedPlacesPartIII §5.25(b) numbers these conclusions in five clauses: (1) and (2) together are its clause 1, and (3)–(6) are its clauses 2–5." The numbering (1)–(6), which the family cites, is unchanged. I compared the two lists item by item against the accepted design of InterpolationAtRetainedPlacesPartIII. Its Check's "clause 4 of Colored" (cart zones) is 5.26(5).

## RT-InterpolationAtRetainedPlacesPartIV~1b/C04 (small correction) — applied

0.27, opening paragraph: "carries Y into Y ⊔ T and Y ⊓ T into T, so it descends … and, when Y ⊓ T = ⊥, from Y to (Y ⊔ T)/T" → "carries Y into Y ⊔ T, and both Y ⊓ T and ⊥ into T, so it descends … and, for all Y and T, from Y to (Y ⊔ T)/T". The descent condition of HyperfiniteLengthCategoriesPartIII §3.10(a) is id(Y) ≤ Y ⊔ T and id(⊥) = ⊥ ≤ T, so it holds for every Y and T. Only bijectivity, (c), needs Y ⊓ T = ⊥. Statements (a)–(c) are unchanged. The second Check now uses a map the paragraph defines, and this agrees with 2.9, which states the descent without a hypothesis.

## RT-InterpolationAtRetainedPlacesPartIV~1a/N01 (format note) — not actionable in this package: the change it describes waits on those six roadmaps reaching the roadmap repository

The note is accurate: the 147 citations of the six suppliers that exist only as board designs are written without the section sign, and the section check reads none of them today. Its only change is conditional: "when those six roadmaps are readable", the citations would take the sign and the sentence in the Conventions would go. Until then the bare form is the one the Conventions describe and the section check accepts (0 findings below). I checked every citation I added in this round by hand (table below).

## Question of RT-InterpolationAtRetainedPlacesPartIV~1b (the internal sum)

The question: which supplier section defines the internal sum Σ_i μ(s_i) of 4.18 and 5.22(b)? The answer is HyperfiniteLengthCategoriesPartII §4.10(b): hsum_s f = ∫f d count(s) for a hyperfinite set s on an internal type, and here s is all of the hyperfinite type I. The README now says so in 4.18 ("the hyperfinite sum over all of I (HyperfiniteLengthCategoriesPartII §4.10(b))") and in 5.22(b). It also adds HyperfiniteLengthCategoriesPartII 4.10 to both Needs lines and the Layer 4 and Layer 5 Dependencies, a §4.10(b) contract line, and "hyperfinite sums" in Scope. Σ res = res Σ stays cited to §4.12(b), which states Σ_s(res ∘ g) = res hsum_s g for g moderate on s.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (board design) | yes | (c) finite-dimensional vector spaces as an algebraic length category; Checks only |
| 2.7 | InterpolationAtRetainedPlacesPartII 2.11 | yes (board design) | yes | k = logUnit(n)·rolls, W = k·log 2/n |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (board design) | yes | (c); Checks only |
| 2.10 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | (b) Pass(x, y, A); (c) ht and price of natMat(m) at most logSize(m) |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | (b) a definition by cases with plot condition and branches is a plot |
| 3.13 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | yes | positive cells avoid 0; t·U is a cell for t > 0; Checks only |
| 3.13 | PressureLawsAndTaggedPackets §1.3 | yes (open head) | yes | (unit) e_(F,U)(1) is 0 when 0 ∉ U; Checks only |
| 3.13 | PressureLawsAndTaggedPackets §1.4 | yes (open head) | yes | lifted projection e^W_(F,U)(x)(j) = e_(F,p^j U)(x(j)); ghost_j(wval g) = val(ghost_j ∘ g); Checks only |
| 3.13 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes | proj_(F,U)(g) = e^W_(F,U)(wval g); Checks only |
| 4.18 | HyperfiniteLengthCategoriesPartII 4.10 | yes (board design) | yes | (b) hyperfinite sets, hsum_s f = ∫f d count(s) |
| 5.20 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | (b) definition by cases |
| 5.22 | HyperfiniteLengthCategoriesPartII 4.10 | yes (board design) | yes | (b) hsum |
| 5.24 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (board design) | yes | (c); Checks only |

The citations a changed section already had are unchanged. Both passes opened all of them, at the same heads and designs.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.27 opening: id descends from (A, Y, ⊥) to (A, Y ⊔ T, T) for all Y, T | K²: Y = T a line; Y, T distinct lines; Y = ⊥; T = ⊥; Y ≤ T | Y = T: id(Y) = Y ≤ Y, id(⊥) = 0 ≤ T; induced map Y → Y/Y = 0 is the zero map of a line (dim 1 → 0). Distinct lines: Y → K²/T, dims 1 → 1, kernel Y ∩ T = 0, bijective as (c) says. Y = ⊥: 0 → T/T = 0. T = ⊥: Y → Y/⊥ = Y is the identity. Y ≤ T: Y → T/T = 0, and (c) applies only when Y = Y ⊓ T = ⊥ | true for all Y, T; bijectivity needs Y ⊓ T = ⊥, as in (c) and the second Check | opening reworded (b/C04) |
| 5.26 numbering sentence | the five clauses of InterpolationAtRetainedPlacesPartIII §5.25(b) against (1)–(6) | clause 1 = pages + Sale = (1) + (2); clause 2 ev zone = (3); clause 3 br zone = (4); clause 4 maskCols = (5); clause 5 MM = (6); 1 + 4 = 5 clauses, 2 + 4 = 6 items | matches; the supplier's Check "clause 4" is (5) here | sentence added (b/C03) |
| 4.18, 5.22(b): Σ_i μ(s_i) = hsum over all of I | I empty; one slot s; two apart lamps s, t | ∫f d count(∅) = 0, so (d) applies only at x = 0, as the 4.18 Check says; count({s}) gives μ_s, and 5.22 Check at x = μ_s has x ≤ μ_s; count({s, t}) gives μ_s + μ_t = x in 5.22(d), with dim V(x) = unit·(res μ_s + res μ_t) | consistent with every Check of 4.18 and 5.22 | citation added (question) |
| 5.22(c) route: Σ res = res Σ | μ(u_i) = s.t·ℓ with 0 < ℓ < 1, s.t ≤ bar | μ(u_i) moderate at G, so HyperfiniteLengthCategoriesPartII §4.12(b) (g moderate on s) applies | true | none |
| 2.7(b) with k from InterpolationAtRetainedPlacesPartII §2.11 | n = 3, L = logUnit(3) = ⌊4.328⌋ = 4 | k = 4·rolls; base^rolls = 2^(4·rolls) = 2^k; W = k·log 2/3 = rolls·4·log 2/3; inequality 3 ≤ 4·log 2 + 1 ≈ 3.773 | true; matches the Check of 2.7 | Needs only |
| 2.10 with Pass from RestrictionSpacesOfStationsPartII §1.2 | Pass(x, w, 1); Pass(y, w, natMat m) at m = 1 | ht(1) = 0, x ≤ x + y ≈ w; ht(natMat 1) ≤ logSize 1 = 0 and y ≈ w; the radix Check at m = 1 (x ≈ 0, dim V(x) = 0) | true | Needs only |
| legality by HyperfiniteLengthCategories §4.11(b) | vx: condition Ready (internal: 0 ≤ x ≤ bar, 0 ≤ y ≤ bar, OK A, x + ht A ≤ bar); castLine: Lamp (Spot, s.t ≤ bar), Strip (0 ≤ x ≤ bar), Handy (priceB A ≤ master) | each condition is a conjunction of internal comparisons, hence a plot; branches baste/0 and the graph map/0 are legal (2.9, 5.20(c)) | rule applies; the supplier's own negative Check (a non-internal condition) is not our case | Needs only |
| 3.13 Check via PressureLawsAndTaggedPackets §§1.1–1.5 | constant c, positive cell U = slab (a > 0) | ghost_j(wval c) = val(c) = c·1; e_(F,p^j U)(c·1) = c·e_(F,p^j U)(1) = c·0 = 0, as p^j U is positive and avoids 0 | Off(d, 0) for every d, as the Check says | Needs only |
| Words with other meanings (clip, bench) | the heads of RestrictionSpacesOfStationsPartVI and SimultaneousArithmeticRealizationPartIV | "clip" 3 times (clipHull, "degenerate clip"), "clips" 0 times; "bench" 0 times, "benchmarks" 2 times | entries now name words those roadmaps have | b/C02 |

## Checks run

- Elaborate `Suggested.lean` (`lake env lean`, from the content checkout): exit 0, no output. The file declares nothing (no `#check @name` comparison is possible), and it is unchanged.
- Dependency check:

      depcheck: 158 roadmaps, 835 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at c369113); GlobalAndLocalRegisters (#9167 at e7d3cee); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba)
      sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- No gate failures were listed for this round.

## Notes for the maintainer

- No name that another roadmap cites changed. No section id, layer id, heading or section tag changed. The only new text in a statement is the reworded opening of 0.27 and the new sentence in 5.26. Every other change is a citation.
- The new citations of PressureLawsAndTaggedPackets (§§1.1, 1.3, 1.4, 1.5), RestrictionSpacesOfStationsPartII (§1.2), HyperfiniteLengthCategories (§4.11), HyperfiniteLengthCategoriesPartII (§4.10) and HyperfiniteLengthCategoriesPartIII (§2.22) go to roadmaps this roadmap already cites. They add no new supplier and no new edge between roadmaps (depcheck count unchanged at 835).
- No source was fetched or added; `sources.toml` is unchanged.
- Ownership against open pull requests was not re-examined: this round adds no construction, only citations of existing supplier sections.

## Beyond the filed text

- The Needs entries listed in the sections above, the §4.10(b) citation for the internal sum in 4.18 and 5.22, and the five-versus-six numbering sentence in 5.26. None changes a filed statement.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Notation | Conventions, Words with other meanings | reworded, as in the package; the homonym entries changed here (the §2.7 locator, clip, the dropped bench) are not filed text |
| §7 | 2.7 | reworded; statement unchanged; Needs gains InterpolationAtRetainedPlacesPartII 2.11 (a/C02) |
| §10 | 2.10 | reworded; statement unchanged; Needs gains RestrictionSpacesOfStationsPartII §1.2 and HyperfiniteLengthCategories 4.11 (a/C02, b/C01) |
| §13 | 3.13 | reworded; statement unchanged; Needs gains PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 for the Check (b/C01) |
| §18 | 4.18 | reworded; statement unchanged; the internal sum cited to HyperfiniteLengthCategoriesPartII §4.10(b) |
| §20 | 5.20 | reworded; statement unchanged; Needs gains HyperfiniteLengthCategories 4.11 (b/C01) |
| §22 | 5.22 | corrected: F01 (from the earlier repair; carried as corrected). Filed: "(b) I hyperfinite: x ≤ Σ_i μ(u_i) and ev(u_i, x)p = 0 for all i give p = 0; and Strip y, x ≤ y give unit·res x ≤ rank Π_i ev(u_i, y)". Here, as before this round: the hypothesis x ≤ Σ_i μ(u_i) governs both clauses of (b). This round only cites the internal sum to HyperfiniteLengthCategoriesPartII §4.10(b) |
| §24 | 5.24 | reworded; statement unchanged; Needs gains HyperfiniteLengthCategoriesPartIII 2.22 for the Checks (b/C01) |
| §26 | 5.26 | same statement, reworded; fields (1)–(6) kept; a sentence maps them to the five clauses of InterpolationAtRetainedPlacesPartIII §5.25(b) (b/C03) |
