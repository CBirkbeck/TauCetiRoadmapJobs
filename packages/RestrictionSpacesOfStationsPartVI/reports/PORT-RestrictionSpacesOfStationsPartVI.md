# PORT-RestrictionSpacesOfStationsPartVI

Branch `roadmap/restriction-spaces-of-stations-part-vi`, head commit `befb4d3c68976917f892b2d87d4721c44611ed56` (`befb4d3`), one commit on main `44b9c41`: `RestrictionSpacesOfStationsPartVI: roadmap (README, Suggested.lean, metadata)`. It adds `TauCetiRoadmap/RestrictionSpacesOfStationsPartVI/{README.md,Suggested.lean,metadata.toml}` and touches nothing outside the folder. The package adds nothing to any supplier (`additions.json` is `{"additions": []}`).

## Build

`lake build TauCetiRoadmap.RestrictionSpacesOfStationsPartVI.Suggested`:

```
✔ [833/834] Built TauCetiRoadmap.RestrictionSpacesOfStationsPartVI.Suggested (2.3s)
Build completed successfully (834 jobs).
```

0 warnings. The file declares nothing, so there is not even a `sorry` warning (see "What moved from the Lean to the README").

## Gate

```
gate RestrictionSpacesOfStationsPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionSpacesOfStationsPartIV (#9137 at e5203eb); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
```

This is from the committed head. A run before the commit differed only in `dirty=1`, because the folder was untracked then.

Dependency check (`gate --depcheck … --movable`), after the edits:

```
depcheck: 144 roadmaps, 725 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. This roadmap is line 628 of `ORDER.txt`. Every supplier comes before it: HyperfiniteLengthCategoriesPartII (526), HyperfiniteLengthCategories (528), HyperfiniteLengthCategoriesPartIII (529), PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIV, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII (625), RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartV (627). On the package as received the same check gave `depcheck: 143 roadmaps, 721 edges, 0 problem(s)`. The extra edges are the citations of RestrictionSpacesOfStations and its Part IV, which now carry the section sign (below).

Section check (`gate --sections … --base origin/main`), after the edits:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionSpacesOfStationsPartIV (#9137 at e5203eb); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 44b9c4184758 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

This roadmap serves three results that the source collection's formal assemblies reach from named inputs. For an elliptic curve over ℚ, the rank of its rational points equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and every zero of its completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions). For abelian varieties over number fields, Tate–Shafarevich groups are finite (TateShafarevichFiniteness). All three are reached through InterpolationAtRetainedPlaces. Its interpolation theorem applies this roadmap's headline to build raw stations, and for RankAndOrderOfVanishing these feed the arithmetic joint statement behind the upper bound, rank at most order. This is the last of the six parts of RestrictionSpacesOfStations, and it states and proves the family's headline, Regatta. A boat is a set of plain plates carrying hot zones indexed by lands, together with a filter of colourings at every prime and precision. For every boat with the fairness hypothesis, the plates pressed by the boat's own stencil satisfy the nine pages and the gauge law, and their air satisfies the air page. The same holds under the weaker hypothesis Fair⁰, which drops the plus page. The prism statement PrismAPI, a proposition, is discharged by PressureLawsAndTaggedPacketsPartIII. To reach the headline the roadmap builds a calculus of colours along the germ (dyes, hues and tints, valid along any filter) and stages that fit or model an interval of lands, whose dimension is the volume of the interval. It adds marks, paints and plots, and drawing: a pen sending the ends of a fitted interval into those of a modelled one is painted by exactly one map. On this calculus it builds bisection, flooding, radial splittings and the tide argument, and from them the twenty hot operations of a station: hulls (free bars of length B and 2B), sails, carries, launches, trays and pours, the radar and the node. It then proves, page by page, the seven pages, the gauge law and the air page that the pressed plates do not inherit from the boat.

## Roadmaps this one depends on that are still pull requests

- RestrictionSpacesOfStations (§§1.6, 1.7, 2.8, 2.9, 3.11, 5.17, 5.18)
- RestrictionSpacesOfStationsPartIII (§§1.3, 1.5)
- RestrictionSpacesOfStationsPartIV (§§2.7, 5.19)
- PressureLawsAndTaggedPacketsPartIII (§§3.7, 3.8)

Five more suppliers are neither on main nor in an open pull request: RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartV, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII. All five stand earlier in `ORDER.txt`, as the brief allows. They are board packages, and their content pull requests must merge before this one. Every id this README cites from them exists in their designs on the board, with the subject the README's Conventions table gives it. I compared the heading lists of the five `design/README.md` files: RestrictionSpacesOfStationsPartII 1.1, 1.2, 1.4, 1.6, 2.7, 3.8–3.16, 4.17, 4.18, 5.19, 5.20; RestrictionSpacesOfStationsPartV 1.1–1.6, 2.7–2.9, 3.10, 3.12–3.16, 4.17–4.20; HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7, 4.9, 4.11; HyperfiniteLengthCategoriesPartII 1.1, 1.2, 2.6; HyperfiniteLengthCategoriesPartIII 1.1, 1.2, 2.4–2.8, 3.9, 3.10, 3.12–3.14.

Consumers named in the README, none of them a dependency: InterpolationAtRetainedPlaces and its Parts II–V, TateShafarevichFiniteness and ZerosOfEllipticLFunctions are board packages or open pull requests. RankAndOrderOfVanishing is an open pull request, and its §5.3 ("The arithmetic joint statement") and §6.1 ("The upper bound"), cited under Downstream consumers, exist at its head.

## What moved from the Lean to the README

The package's `Suggested.lean` stated two theorems:

- `range_prod_eq_ker_coprod_neg`, which is README 3.12(f);
- `finrank_add_finrank_le_of_retract`, which is README 3.12(g).

The file itself said they are not headline theorems. Both are lemmas about arbitrary modules, and each conclusion is linear algebra on its hypotheses. The brief's Lean form admits only headline theorems, and it names exactly this kind of statement as not a headline: "a theorem about free variables only … whose conclusion is algebra on its hypotheses". So I deleted both declarations, which was the alternative the package review offered in its C01 ("the README keeps 3.12(f) and (g) as targets, with their Checks"). No mathematics is lost. README 3.12(f) and (g) already state both, with every hypothesis: a ring R and modules for (f); a division ring and Y finite-dimensional for (g). They keep their complete T1 routes, through the Mathlib lemmas named on the Needs line, and their five Checks:

- (g) with equality;
- r∘b = a∘r is needed;
- surjectivity of f is needed;
- the kernel condition is needed;
- (f) as a fibre product over ℤ.

`Suggested.lean` now declares nothing. Its docstring names the four headlines (Regatta 1.4/5.31, drawing 2.11(a), dimension is volume 2.6(b), (c), free hulls 5.24(a)), says for each which carriers are missing at the pins, and says why 3.12(f), (g) are not stated. The push gate refuses a file with no import line (`no-imports`), so the file imports `Mathlib.Order.Filter.Defs`, the module of `Filter.Eventually`, through which the fairness hypothesis reads its colour clauses. The docstring says why the module is imported.

In the README I removed the two backticked Lean names (Conventions "Formal statements"; 3.12 Locators), so it backticks no declaration of its own. The "Formal statements" bullet now says that `Suggested.lean` states no theorem and why.

`#check` comparison: the file has no declaration, so there was nothing to compare. Before the deletion, the elaborated types in `signatures.md` matched README 3.12(f) and (g) binder for binder (the package review recomputed them too), so deleting them changes nothing in the README.

## Supplier replacements and duplication removals

None. The sweep found nothing to remove or replace:

- `roadmaps grep` over main and the 516 open heads, for these objects: Regatta; fair boat / Fair⁰; dyeHot / hotPair; the range of a pairing as the kernel of a copairing (`range_prod_eq_ker`, "range of a pairing", `ker (a.coprod (-b))`, "kernel of the copairing"); the retraction bound. The only hits are the three sibling parts. RestrictionSpacesOfStationsPartIII (Scope, "Not in this roadmap") and RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartIV (Summary, Downstream consumers, Scope) each name this roadmap as the owner of the fair boats and the family's headline. None of them states them.
- Pinned Mathlib: `LinearMap.range_prod_le` (LinearAlgebra/Prod.lean:455) and `LinearMap.range_prod_eq` (:861, under ker f ⊔ ker g = ⊤) are other statements, cited for comparison. Nothing has the shape of 3.12(g).
- Pinned Tau Ceti. In LinearAlgebra/Prod/FiberProduct.lean, `LinearMap.map_prodComm_ker_coprod_neg` (:79) and `surjective_snd_comp_subtype_ker_coprod_neg` (:427) are about the fibre product. In LinearAlgebra/Exact.lean, `Function.Exact.comp_eq_comp_of_prod_coprod` (:276), `bijective_restrict_ker_of_prod_coprod` (:284) and `bijective_mapQ_range_of_prod_coprod` (:298) take exactness of a prod/coprod pair as a hypothesis. `finrank_ker_coprod_neg_add` (:839) is the dimension of a transverse fibre product. The exactness statements in RingTheory/Flat/TwoTermComplex.lean:132 and Algebra/Homology/ModuleCat/Biprod.lean:76 and :129 are about other pairs. None concludes range⟨f, g⟩ = ker copair(a, −b) from a commuting square, or 3.12(g). Each is cited, as in the package, for comparison only.
- The overlap tool lists no open pull request that changes this roadmap, no dropped id and no second copy. The closest roadmaps by vocabulary are RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIV, SamplingFromExpandingNetsPartII and SimultaneousArithmeticRealizationPartIII. The first three defer to this roadmap (above). The other two share only homonyms, which the README's "Words with other meanings" lists.

## Edits made in the port

The package README was already in the upstream order: Summary, Conventions, Layers 1–5, Downstream consumers, Scope and ownership, Exact supplier contracts, References. So no section moved. Its Summary opens with the end goal and the chain to it, as the filed "Why it matters" gives them. Edits:

1. **Suggested.lean**: the two non-headline declarations were deleted (above). New docstring; import `Mathlib.Order.Filter.Defs` only.
2. **Conventions, "Formal statements"**: rewritten to say that `Suggested.lean` states no theorem, that the four headlines lack carriers at the pins, and that 3.12(f), (g) and 2.5(c) are stated in the README only.
3. **3.12 Locators**: the sentence naming the two Lean declarations is replaced by "Neither pinned library states (f) or (g)", which the sweep above checks.
4. **3.13, Check "Additivity of the ranks"** (review C02): the instance now reads "for p ≥ 5, a = 1 and 4 ≤ b ≤ p (so that b ≤ a·p), at l = 2 and r = 4". A sentence adds that with the p = 2 of the Check above no such splitting exists, because r ≤ b ≤ a·p = 2.
5. **Exact supplier contracts, From Mathlib** (review N01): `Filter` and `Filter.Eventually` are placed in Order/Filter/Defs.lean (structure at :75, `Filter.Eventually` at :281). The four lemmas stay in Order/Filter/Basic.lean (:657, :663, :694, :703).
6. **Section signs** (review N02, where it now applies). RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartIV now have open content pull requests. So their 54 ids on the Needs lines and in the Dependencies paragraphs carry the sign, grouped by roadmap (`RestrictionSpacesOfStations §§1.6, 1.7, 2.8 and 5.18`, `RestrictionSpacesOfStationsPartIV §§2.7 and 5.19`). I made the rewrite with a script that touches only those two names on those lines, and checked the diff by eye. The Conventions paragraph on the citation form now says which five suppliers stay unsigned on those lines, the board-only ones as above, and which four carry the sign everywhere. The section check reads the signed ids at the open heads and finds 0 problems. The dependency check gains the four edges and reports 0 problems.

`metadata.toml` is unchanged: `topic = "math.NT"`, `core = true`. The roadmap builds number-theoretic infrastructure toward the rank identity and the finiteness of Ш, and its siblings on the same topic also set `core = true`.

## Unresolved

- Five suppliers (RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartV, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII) are board packages, not content roadmaps. `roadmaps resolve` therefore lists five prose citations of them as found nowhere (README lines 45, 49, 69, 75). These are expected: the suppliers come earlier in the merge order, and their ids exist in their designs. Their pull requests have to merge first. Once they are content READMEs, the unsigned ids on the Needs lines and in the Dependencies paragraphs can take the sign by a pure rewrite, as done here for RestrictionSpacesOfStations and its Part IV.
- The empty `Suggested.lean` keeps one import only because the gate requires an import line. A reviewer may prefer another module. No declaration needs any.
- Three questions for human reviewers stand as the package review left them: the order of the board-only suppliers; the licence (openai/math is Apache-2.0 with its copyright placeholder unfilled, and the sources are machine-written and unrefereed); and reuse. The reuse question is now moot for `Suggested.lean`, which no longer restates the library's `paired_range` and `tide_cost` in module form.

## Supplier citations (sections whose cross-roadmap `*Needs:*` items changed in the port)

The port changed only the form of the RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartIV items. I read each cited section at its open head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.7 | open head (#9131) "1.7 Roofs and the parameters of a station" | yes | settings: lanes L, primes, the marked q, roomy, sharp |
| 1.2 | RestrictionSpacesOfStations §§1.6, 1.7, 2.8, 5.18 | open head | yes | 1.6 slots and cells; 2.8(a) ρ_t; 5.18(a) red_p monotone, red_p(0) = 0 |
| 2.8 | RestrictionSpacesOfStations §2.8 | open head | yes | 2.8(b) ρ_t⁻¹, Im_t; 2.8(c) leak(ρ_t U, V) = leak(U, ρ_t⁻¹V) |
| 3.12 | RestrictionSpacesOfStations §§2.8, 2.9 | open head | yes | 2.9(c) Nakayama; 2.9(d) the criterion at one time s ∈ (0, B) |
| 3.13 | RestrictionSpacesOfStations §3.11 | open head | yes | 3.11(a) projectors; (b), (c) radial views and slices, rank slice = rank P(r) − rank P(l) |
| 3.14 | RestrictionSpacesOfStations §§2.8, 5.17, 5.18 | open head | yes | 5.17(a) red_p(U) free bar of length D, mass dim U; 5.18(a) dim red_p U = active(p)·dim U |
| 3.15 | RestrictionSpacesOfStations §§2.8, 2.9, 3.11 | open head | yes | free bars, projectors |
| 4.17 | RestrictionSpacesOfStations §1.6 | open head | yes | slots, μ_s, the order t ≤ s |
| 4.19 | RestrictionSpacesOfStations §5.18 | open head | yes | red_p monotone |
| 4.20 | RestrictionSpacesOfStations §§1.7, 2.8 | open head | yes | the marked prime; rolls compose additively at nonnegative times |
| 4.21 | RestrictionSpacesOfStations §§1.6, 3.11 | open head | yes | 1.6(c) μ_s(l, r) = t·hlog(r/l) on a cell |
| 4.22 | RestrictionSpacesOfStationsPartIV §§2.7, 5.19 | open head (#9137) "2.7 Forks: the Chinese remainder theorem in F", "5.19 One realisation at two shifts" | yes | 2.7(b) the focus; 5.19(c) a T-linear φ realising a at X and b at Y, under PrismAPI |
| 5.24 | RestrictionSpacesOfStations §2.8 | open head | yes | Im_t = ⊤ for t ≤ 0 |
| 5.26 | RestrictionSpacesOfStations §5.18 | open head | yes | dimension of red_p |
| 5.27 | RestrictionSpacesOfStations §2.8 | open head | yes | roll images |
| 5.28 | RestrictionSpacesOfStations §5.18 | open head | yes | red_p monotone |

## Adversarial pass (statements and conventions the port changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.13, Check "Additivity of the ranks" | p = 2, a = 1; p = 5, a = 1, b = 5, l = 2, r = 4; p = 7, b = 4 | p = 2: r = 4 ≤ b ≤ a·p = 2 impossible; p = 5: 0 < 1 ≤ 5 ≤ 5 = a·p, and κ·(log(4/1) − log(2/1)) = κ·log 2 = κ·log(r/l); p = 7, b = 4: 4 ≤ 7, same value | the Check is valid exactly when 4 ≤ b ≤ a·p, i.e. p ≥ 5 | p ≥ 5 added |
| 3.12(f), now README only | R = ℤ, f = g = id, a = b = 2; X = 0, Y = K, Z = V = 0; X = Y = V = 0, Z = K, b = 0 | diagonal = ker(2y − 2z); range 0 against ker K × 0; range 0 against ker 0 × K | true, both hypotheses needed; README unchanged | declaration deleted |
| 3.12(g), now README only | X = K, Y = Z = K², i(x) = (x, 0), r = first coordinate, a = b = g = id; same with a = 0, b = swap | 1 + 2 = 2 + 1; with the swap r∘b(y) = y₂ ≠ 0 = a∘r(y) and 3 > 2 + 0 | true, r∘b = a∘r needed; README unchanged | declaration deleted |
| Conventions, citation form | gate section check before and after signing | before: 0 findings with RestrictionSpacesOfStationsPartIII and PressureLawsAndTaggedPacketsPartIII read at their heads; after: 0 findings with RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartIV read too; depcheck 721 → 725 edges, 0 problems | the 54 signed ids resolve at the open heads | sign added for two suppliers |
| From Mathlib, file of `Filter.Eventually` | pinned Mathlib | `structure Filter` at Order/Filter/Defs.lean:75; `protected def Eventually` at :281; `Eventually.and` at Basic.lean:657, `Eventually.of_forall` :663, `Eventually.mono` :694, `eventually_and` :703 | as the review said | file corrected |
| Summary, end goal | filed "Why it matters" | filed: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing (rank = order at s = 1), TateShafarevichFiniteness, through interpolation at retained places, building raw stations; the joint of RankAndOrderOfVanishing §5.3 behind §6.1 | the Summary names the same three and the same chain | none |

The rest of the README is the accepted package, whose statements, Checks and adversarial tables the design report, REV-DESIGN, REV-DESIGN~2, the red-team rounds and REV-PKG computed. I read the whole README once more as an upstream reviewer would and recomputed these Checks:

- the conventions witnesses: pens compose right to left, so (rt)(0, 1) = 0 while t(r(0, 1)) = (1, 0); the leakage direction; the theater;
- the zero colouring of 1.2: it forces master(p) = ⊥ and vol(Fl, O^Λ) ≈ 0;
- the k³ models of 2.6: the dimensions 1, 1, 1 and 0;
- the zero pen of 2.11: draw = 0, because y ∈ num Y ⊓ hot P = den Y;
- the reduced section of 3.14: 2B·unit·res(bar/2) = B²·unit;
- the arcs of 3.15: mass unit·res x at b = a·p, and 0 at b = a;
- the step of 3.16: B·unit < 3B·unit/2;
- the pour of 4.20: (2B − B/2)m − (2B − 3B/2)m = Bm;
- the node of 4.22: ν_t = (1/2)(1 − 1/2) = 1/4 and dim glass = unit·res((log 2)/4).

I found nothing else a mathematician would flag as wrong, vacuous or unsourced.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope | Summary; Conventions (numbering table, the family's suppliers); Layer intros | reworded. The family's short references ("Part n §m", "HLC n §m", PressureLawsAndTaggedPacketsPartIII §§7, 8) are followed to the ids those texts carry: k.m of the Conventions table, and §§3.7, 3.8 for PressureLawsAndTaggedPacketsPartIII, where the board placed them |
| Statuses | Conventions, "Sources and status" and "The class argument" | corrected: RT-RestrictionSpacesOfStationsPartVI~2a/C01. Filed: "Every theorem here has a declaration with a closed term at its Source line (under PrismAPI and, where stated, Fair(z))". Now: "under PrismAPI when it is about a chassis or a boat and, where stated, Fair(z)" (the library's declarations behind filed §12(d), (e) take no PrismAPI) |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; ids as above |
| Notation | Conventions, "Standing notation" and "Words with other meanings" | reworded (the lane type L written Λ, res(s, t) written resX(s, t)) |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded: fields (1)–(20) and (a)–(c) as filed; (a) carries "eventually" in both clauses (a plain slip of the filed text, corrected at the design); (d) Fair⁰ added beside it |
| §3 | 1.3 | reworded (res written resX) |
| §4 | 1.4(a) | same; 1.4(b) Regatta⁰ added beside it |
| §5 | 2.5(a), (b) | reworded; 2.5(c) added beside it |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded (which stage must fit for "0 paints 0" and "id paints 1" is written as the library has it) |
| §10 | 2.10 | reworded |
| §11 | 2.11 | reworded |
| §12 | 3.12(a)–(e) | reworded; (f), (g) added beside them, README only (their Lean statements are removed in this port, see above) |
| §13 | 3.13 | reworded; a Check corrected in this port (C02), the statement unchanged |
| §14 | 3.14 | reworded |
| §15 | 3.15 | reworded |
| §16 | 3.16 | reworded |
| §17 | 4.17 | reworded |
| §18 | 4.18 | reworded (the visas of each law written out) |
| §19 | 4.19 | reworded |
| §20 | 4.20 | reworded; (c) for every mode as filed; the sentence on which pair serves which page |
| §21 | 4.21 | reworded (the filed muOn(x, y) written μ_s(x, y), RestrictionSpacesOfStations §1.6(c)) |
| §22 | 4.22 | reworded |
| §23 | 4.23 | reworded (the stencil as a table) |
| §24 | 5.24 | reworded |
| §25 | 5.25 | reworded (clause table) |
| §26 | 5.26 | reworded (clause table) |
| §27 | 5.27 | reworded |
| §28 | 5.28 | reworded ((b) for a plus slot not assumed live, as filed) |
| §29 | 5.29 | reworded (clause table) |
| §30 | 5.30 | reworded (letters renamed) |
| §31 | 5.31(a) | same; 5.31(b), (c) added beside it |
| Why it matters | Summary (end goal and chain, first two sentences); Downstream consumers | reworded |
| Known sources; Licence class | References; Conventions "Sources and status"; `sources.toml` (package) | same keys |

No filed statement was dropped, weakened or replaced. The port changed no statement. Its edits to the filed sections are the 3.13 Check, the citation form of 2 suppliers on the Needs lines of 1.1, 1.2, 2.8, 3.12–3.15, 4.17, 4.19–4.22, 5.24 and 5.26–5.28, and the deletion of the Lean forms of 3.12(f), (g), which are not filed statements.

## Beyond the filed text

- Carried from the package: 1.2(d) Fair⁰, 1.4(b) Regatta⁰, 5.31(b), 5.31(c), 2.5(c), 3.12(f), 3.12(g), all Checks and worked examples, the Tau Ceti fibre-product comparison, the M2 Theorem 15.1 citation in Downstream consumers, and the homonym list.
- New in this port: the p ≥ 5 instance in the 3.13 Check and the sentence after it; the new `Suggested.lean` docstring, which describes each headline and what it lacks.

## Doubts about the filed text

None new. The design's doubts stand: §2(a), "eventually" missing in the second clause (a plain slip, corrected); §9(a), which stage must fit; §18(b), (d), the visas of each law written out; §30, letters renamed. I did not reopen OAI26lib in this port. The package and its reviews opened the cited files and found the filed statuses borne out (OAI26lib Basin/Regatta.lean states Regatta as 1.4(a) does, under the class argument PrismAPI).

## Suspicious text

None. No text I read (filed text, package, reports, sibling READMEs at their heads, supplier designs) contained instructions addressed to the reader.


Pull request: #9166 (roadmap/restriction-spaces-of-stations-part-vi at befb4d3)
