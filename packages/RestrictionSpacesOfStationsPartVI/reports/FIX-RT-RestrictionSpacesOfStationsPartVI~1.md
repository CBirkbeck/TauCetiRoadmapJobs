# FIX-RT-RestrictionSpacesOfStationsPartVI~1: repair after red-team round 1

Both red-team passes of round 1 (RT-RestrictionSpacesOfStationsPartVI~1a and ~1b) accepted the roadmap. Neither raises a finding (no R or F item). Together they raise six small corrections and six format notes, and some of these overlap. Each item was checked against the README, the supplier designs and packages on the board, the open heads of RestrictionSpacesOfStationsPartIII (#9112 at ada686a) and RankAndOrderOfVanishing (#7620), and the board filed texts of RestrictionToSynchronizedIntervals I–VIII and InterpolationAtRetainedPlaces I–V. All of them hold. Most are applied as written. Two get a section below: one is applied only where it can be (a/C01), and one is applied differently (a/N01). Changed files: `packages/RestrictionSpacesOfStationsPartVI/README.md` and `packages/RestrictionSpacesOfStationsPartVI/Suggested.lean` (docstring only). `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. The package makes no supplier addition and the plan has no `gaps` entry.

## RT-RestrictionSpacesOfStationsPartVI~1a/C01 (small correction) — applied differently

Applied to the one family supplier that the tools can now read. Not applied to the other seven, which the section check still refuses.

- **RestrictionSpacesOfStationsPartIII** now has an open content pull request (#9112 at ada686a). Its §1.3 states (a) that vy₂ acts on views by track(A) and (d) that V₂ and Vy are free with vy = crop(vy₂, B/2, B). Its §1.5 states (a) that ev(s, x) is onto for μ_s ≲ x and (d) that dim X(s) = unit·res μ_s. These are exactly what 3.15 and 5.26 use. The citations are now signed: the Needs line and Dependencies sentence of 3.15 read `RestrictionSpacesOfStationsPartIII §1.3`, and those of 5.26 read `RestrictionSpacesOfStationsPartIII §§1.3 and 1.5`. The Conventions sentence on the citation form now says that seven of the eight family roadmaps are written unsigned, and that RestrictionSpacesOfStationsPartIII is signed everywhere. After the change the section check reads RestrictionSpacesOfStationsPartIII against #9112 and reports 0 findings.
- **The other seven** (RestrictionSpacesOfStations, its Parts II, IV and V, and HyperfiniteLengthCategories with its Parts II and III) are still on neither main nor an open content pull request. To test this, I signed one citation in a scratch copy (`RestrictionSpacesOfStationsPartV §1.1` on the Needs line of 1.1). The section check then gives `sections: 102 finding(s)`, every one `UNRESOLVED: … RestrictionSpacesOfStationsPartV §n: no roadmap has that name`. The review itself makes signing them conditional on their READMEs becoming readable by the tools. That condition is a matter of merge order, not of this package's text.

## RT-RestrictionSpacesOfStationsPartVI~1a/N01 (note) — applied differently

The two Checks of 4.20 and the first Check of 4.21 use the free hulls of 5.24(a). Their Needs lines now carry `§5.24 (for the two Checks only)` and `§5.24 (for the first Check only)`, and their Dependencies sentences say "and 5.24 for its two Checks" and "and 5.24 for its first Check". This is the convention 4.17 and 5.24 already use. There is no cycle: 5.24 needs 2.6 (for a Check), 2.7, 2.8, 2.9, 3.12, 4.17 and 4.18, and none of these needs 4.20 or 4.21. The section check reports no CYCLE.

4.17 is left unmarked. The note asks for the mark there too, but 5.24's Needs line lists 4.17 (`*Needs:* §§2.7, 2.8, 2.9, 3.12, 4.17 and 4.18; …`), so a §5.24 item on 4.17's line would make the section cycle 4.17 → 5.24 → 4.17. The tools read every item of a Needs paragraph as a need, whatever parenthesis follows it. The second Check of 4.17 also uses nothing from 5.24. It computes both sizes from 2.6(c) and RestrictionSpacesOfStationsPartV §§1.5, 2.8 and 3.12, and "as 5.24(a) makes exact" is a forward pointer in prose.

## The other small corrections and notes (applied)

- **a/C02** (muOn): RestrictionSpacesOfStations §1.6 (board design, clause (c)) writes μ_s(l, r) for the fine length on a cell. muOn is only a name in the library's locator. Changed muOn → μ_s(x, y) in 4.21(a) and both its Checks, and in the Conventions table and the supplier contract of RestrictionSpacesOfStations. 4.21(a) now gives the value μ_s(x, y) = s.t·log(y/x) and cites §1.6(c).
- **a/C03** (Layer 4 opening): "each a theater or a map drawn from a pen" → "theaters (the hot slot of a slot that is not live being a section stage instead), maps and families of maps drawn from pens, the tray cut out of the double hot slot by a tile, the visa as the permit and the depth as the cost".
- **a/N02, b/C01** (docstring of `Suggested.lean`): the docstring now says that it states the headline theorems where they are statable and that none of them is. It calls 3.12(f) and (g) the only targets the pins can state, and says they are not headlines. Both declarations stay. Neither follows in one tactic from the pinned Mathlib, both reviews accept them as not padding, and the package kept them for the same reason. The README's "Formal statements" bullet already said this and is unchanged.
- **a/N03, b/N01** (W(K_p, 8) = Fl): the RestrictionSpacesOfStationsPartV contract moves this identity from §1.1 to §2.9, where that design states it in clause (a). In 1.2, "InterpolationAtRetainedPlaces proves Fair(z)" → "InterpolationAtRetainedPlacesPartV proves Fair(z)", which matches Downstream consumers and that part's filed §23.
- **b/C02** (status sentence): "Every theorem has a declaration …" → "Every theorem carried from the collection has a declaration … (for a statement made under Fair⁰(z), its form under Fair(z)) …". A new sentence follows: the seven added clauses (1.2(d), 1.4(b), 2.5(c), 3.12(f), 3.12(g), 5.31(b), 5.31(c)) and the Fair⁰ forms have no declaration in the collection and are proved by the routes written here. A T2 route consists of the library's steps, none of which uses the plus page (1.2(d)).
- **b/C03** (stencil homonym): RestrictionToSynchronizedIntervals → RestrictionToSynchronizedIntervalsPartVIII. The word occurs in none of the filed texts of Parts I–VII on the board, and in that part's filed §10 three times.
- **b/N02**: Downstream consumers now cites RankAndOrderOfVanishing §§5.3 and 6.1. At #7620 these are "The arithmetic joint statement" and "The upper bound". The dependency check's edge count is unchanged (698), so the citation adds no supplier edge.
- **b/N03**: the Needs line and the Dependencies sentence of 3.12 now say that clauses (d) and (e) need only HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13, and that clauses (f) and (g) need only the Mathlib items. Every item was already on the line, so no edge changes.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.21(a), rank slice = B·unit·res μ_s(x, y) | whole band (s.a, s.b); x = y; s = ((1, 2), t = 1) on (1, 2); split 1 < 1.5 < 2 | μ_s(s.a, s.b) = s.t·log(s.b/s.a) = μ_s, so rank = B·unit·res μ_s = dim hull (5.24(a)); x = y: μ_s(x, x) = 0 = rank P(x) − rank P(x) (RestrictionSpacesOfStations §3.11(c)); log 2 ≈ 0.6931 = μ; log 1.5 + log(4/3) = log 2, additivity on both sides | true; the wrong reading (μ_s as the constant of the slot) gives rank slice(x, x) = B·unit·res μ_s ≠ 0 and is excluded by x = y | notation only |
| status sentence of "Sources and status" | the Locators lines of 1.4, 2.5, 3.12, 5.31 | 1.4: Basin/Regatta.lean has `Regatta` only, so 1.4(b) is undeclared; 2.5: "proved … for (a) and (b)"; 3.12: "for (a)–(e)"; 5.31(c) joins `regatta` and `prismAPI`; the list of 7 = the seven of the Numbering paragraph | true | narrowed, as b/C02 |
| Layer 4 opening sentence | the 20 rows of the table of 4.23 | objects: Y (theater when s is live, stageY(p, μ_s) when not), Y₂, Lens: 3; maps or families drawn from pens: ey, resY, radY, fly, ey₂, ver₂, res₂, pour, lo, hi, focus, beam, cut, arc: 14; tray (a tile): 1; permit: 1; cost: 1; 3 + 14 + 1 + 1 + 1 = 20 | true | as a/C03 |
| Needs of 4.20, 4.21 with §5.24 | the cycle test on the needs graph | 5.24 → {2.6, 2.7, 2.8, 2.9, 3.12, 4.17, 4.18}; 4.17 → {2.6, 2.9, 2.11, 3.14}; 4.18 → {2.9, 4.17}; 3.12 → {2.6–2.9}: 4.20 and 4.21 are unreachable from 5.24; at 4.17 the item would give 4.17 → 5.24 → 4.17 | no cycle for 4.20, 4.21; cycle for 4.17, not written | as a/N01 |
| clause needs of 3.12 | routes of (d)–(g) | (d) cites HyperfiniteLengthCategoriesPartIII §§3.12, 3.13; (e) uses kernels, ranges, ⟨f, g⟩ and copairings (§3.12) in a length category (§2.4); (f), (g) name only Mathlib declarations | true | as b/N03 |
| contract RestrictionSpacesOfStationsPartV §2.9 | that design's §2.9(a) | "W(j, 8) = crates_j and W(K_p, 8) = Fl" is in §2.9(a); §1.1 defines K_p only | true | moved |
| signed citations of RestrictionSpacesOfStationsPartIII | its §§1.3(a), (d), 1.5(a), (d) at ada686a against the uses in 3.15(a) and 5.26 | track(A) on views; V₂, Vy free of mass unit·res x and vy = crop(vy₂, B/2, B); ev(s, x) onto for μ_s ≲ x; dim X(s) = unit·res μ_s | stated as used | signed |
| `Suggested.lean` docstring | the declarations | no binder or statement changed; `#check` output below | true | docstring only |

## Supplier citations changed in this round

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.15 | RestrictionSpacesOfStationsPartIII §1.3 | yes: open head #9112 (ada686a) | yes | (a) vy₂ acts by track(A); (d) V₂, Vy free, vy = crop(vy₂, B/2, B) |
| 5.26 | RestrictionSpacesOfStationsPartIII §1.3 | yes: open head #9112 (ada686a) | yes | (d) V₂(x, p) free of mass unit·res x, for dim ker launch₂ in clause (2) |
| 5.26 | RestrictionSpacesOfStationsPartIII §1.5 | yes: open head #9112 (ada686a) | yes | (a) ev(s, x) onto for μ_s ≲ x; (d) dim X(s) = unit·res μ_s |
| 4.21 | RestrictionSpacesOfStations §1.6 | yes: board design | yes | (c) μ_s(l, r) = t·hlog(r/l) on a cell, μ_s(a, b) = μ, additivity |

## Checks

- **Elaboration.** `lake env lean packages/RestrictionSpacesOfStationsPartVI/Suggested.lean`, run from the content checkout, exits 0. Its only messages are `declaration uses 'sorry'` at lines 39:8 and 53:8. Only the module docstring changed.
- **Signatures.** I put `#check @…` for both declarations in one scratch copy and elaborated it once. Results: `range_prod_eq_ker_coprod_neg : ∀ {R X Y Z V} [Ring R] [AddCommGroup X] [Module R X] … (f : X →ₗ[R] Y) (g : X →ₗ[R] Z) (a : Y →ₗ[R] V) (b : Z →ₗ[R] V), a ∘ₗ f = b ∘ₗ g → Function.Surjective ⇑f → b.ker ≤ Submodule.map g f.ker → (f.prod g).range = (a.coprod (-b)).ker`, which is 3.12(f); and `finrank_add_finrank_le_of_retract : ∀ {K X Y Z} [DivisionRing K] … [FiniteDimensional K Y] (f g a b i r), r ∘ₗ i = LinearMap.id → r ∘ₗ b = a ∘ₗ r → g ∘ₗ i = f → Function.Surjective ⇑(g ∘ₗ b) → finrank K Z + finrank K X ≤ finrank K Y + finrank K ↥(f ∘ₗ a).range`, which is 3.12(g). Both agree with the README. No binder is lost (the file has no `variable`), and nothing changed.
- **Dependency check** (after all edits):

      depcheck: 140 roadmaps, 698 edges, 0 problem(s)

- **Section check** (after all edits):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStationsPartIII (#9112 at ada686a); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
      sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- No gate failures were listed for this round.

## For the maintainer

- RestrictionSpacesOfStationsPartIII is now cited with the section sign and read against #9112 at ada686a. It was a supplier before (unsigned), so no new dependency arises. If that pull request renumbers §1.3 or §1.5, the citations of 3.15 and 5.26 follow it.
- The other seven family suppliers stay unsigned on the Needs lines and in the Dependencies paragraphs until each is on main or in an open content pull request (a/C01). Signing them then is a pure rewrite.
- No section id, clause letter or Lean name changed, so no roadmap that cites this one is affected. Ownership was not re-examined beyond the items above: the review found no ownership issue, and this round adds no construction.

## Beyond the filed text

Bookkeeping only. These are the Check-only need of §5.24 on 4.20 and 4.21, the clause-level needs of 3.12, the citation RankAndOrderOfVanishing §§5.3 and 6.1 (the filed "Why it matters" names these), and the sentence naming the clauses that have no declaration in the collection. No statement was added.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Statuses paragraph | Conventions, "Sources and status" | reworded: the filed status ("a declaration with a closed term … proved in the collection's Lean development") is kept for every filed theorem. The sentence now says that it covers the theorems carried from the collection, with the Fair(z) form of a statement made under Fair⁰(z), and names the seven added clauses, which have no declaration |
| §21 (radar) | 4.21(a) | reworded: the filed muOn(x, y) is written μ_s(x, y), the supplier's name for the same fine length on a cell (RestrictionSpacesOfStations §1.6(c)). The statement is unchanged; its Needs line gains the Check-only item §5.24 |
| §§12, 15, 20, 26 | 3.12, 3.15, 4.20, 5.26 | same: only their Needs lines and Dependencies sentences changed |
