# Port report: PORT-InterpolationAtRetainedPlacesPartIV

- Branch: `roadmap/interpolation-at-retained-places-part-iv`, from main at c76a4b3.
- Head commit: c0783456e8e544c2fccc41bfe2e919d8565de7ec, "InterpolationAtRetainedPlacesPartIV: roadmap (README, Suggested.lean, metadata)". It adds `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIV/{README.md,Suggested.lean,metadata.toml}` and changes nothing outside the folder.
- Build (`lake build TauCetiRoadmap.InterpolationAtRetainedPlacesPartIV.Suggested`, run on the committed tree):

      Build completed successfully (2570 jobs).

  Warnings: 0. The file declares nothing, so there is no `sorry` warning either.
- Gate (on the committed tree):

      gate InterpolationAtRetainedPlacesPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

  (An earlier run, before the commit, failed only on `dirty=1`, the untracked folder.)

## Draft pull request body

This roadmap serves three results that the OpenAI collection derives formally from named inputs: for an elliptic curve over ℚ, every zero of the completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It serves them through InterpolationAtRetainedPlacesPartV, whose performance theorem, the collection's interpolation at all retained places, takes the two theorems of this fourth of five parts as fields of its hall. This part works on a run, a playhouse of InterpolationAtRetainedPlacesPartII with a view and a rack (InterpolationAtRetainedPlacesPartIII), carrying a length category at a scale whose dimensions take values in the residue field R_G, and proves for every run with the working hypotheses OffBook:
- the *sections theorem*: every axis V(x) with x in [0, bar] has dimension unit·res x, integral matrices act on axes under the width rule x + ht A ≲ y, radix joins have full dimension, the run is Starry, its grid motor is a scope law with Canopy at rolls, and some printing of its sheets satisfies the section page of RestrictionSpacesOfStationsPartII (the contract Span of InterpolationAtRetainedPlacesPartIII);
- the *cold-slot theorem*: Guard holds, that is, under NilSale the cold printing jazz(p), whose evaluation, branch actions and restriction are defined as the maps whose graphs are the hulls of the cable relations, satisfies the section, cold and plus pages and the raw sale, with the cable zones as the zones of these graphs and of the cart masks;
- a coloured printing for every such run, and the second isomorphism theorem for zones of a length category at a scale.

On the way it builds radix decoding and the entropy of a radix join of bounded lines on a panel, the strip package with trimming and the stub printing, a doubling bound for flows (Ruzsa's inequality in the flow's form), benches with their filters of late desks and reflection, colours, tints and echoes with detection, and the cold slot maps with their laws, joint evaluation, masks and carts. `Suggested.lean` declares nothing: none of the four headline theorems has its carriers at the pins (length categories at a scale, runs, sheets and pages are all roadmap objects), and its docstring says what each lacks.

## Roadmaps this one depends on that are still pull requests

Read at their heads by the section check: InterpolationAtRetainedPlacesPartII, InterpolationAtRetainedPlacesPartIII, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, ActivationOfProjectedProductsPartII, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartV, GlobalAndLocalRegisters.

Earlier in the merge order but with no text in the repository yet (neither on main nor in an open pull request; board only): HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII (accepted designs) and InterpolationAtRetainedPlaces (accepted package). They are cited on the Needs lines in the unsigned form the Conventions describe, so the section check does not read them; see "Unresolved".

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the rule: one module docstring, the namespace, no declaration, no `set_option`, one Mathlib import. It is kept unchanged. The four headline theorems (2.11 with 5.28(a); 5.26 with 5.28(b); 5.28(c); 0.27) are not statable at the pins, and the docstring names what each lacks. Statable but non-headline facts (1.1(b), 1.3(b), 2.7(b)) stay README targets, as the docstring says. Since nothing is declared, the `#check @name` comparison has nothing to compare. Instead, I checked every Mathlib name the README backticks in the pinned sources (`.lake/packages/mathlib`):
- `ZMod.valMinAbs_spec`: Mathlib/Data/ZMod/ValMinAbs.lean line 82, `[NeZero n]`;
- `Nat.lt_floor_add_one`: Mathlib/Algebra/Order/Floor/Semiring.lean line 63;
- `Filter.atTop_neBot`: Mathlib/Order/Filter/AtTopBot/Basic.lean line 67, an instance;
- `Filter.eventually_atTop`: Mathlib/Order/Filter/AtTopBot/Basic.lean line 80;
- `Matrix.mulVec_injective_iff_isUnit`: Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean line 358, over a field `K`;
- `LinearMap.quotientInfEquivSupQuotient`: Mathlib/LinearAlgebra/Isomorphisms.lean line 116;
- `Chebyshev.isEquivalent_theta_id`: Mathlib/NumberTheory/LSeries/WeakPNT.lean line 104, `θ ~[atTop] id`.

## Supplier replacements and duplication removals

None.

**Duplication sweep, by object.** I searched main and the open roadmap pull requests (`roadmaps grep`, at their heads), and read the sibling checkouts of InterpolationAtRetainedPlacesPartII and Part III at their current heads:
- the second isomorphism theorem for zones: no match for "second isomorphism" near length categories, and none for `(Y ⊔ T)/T`;
- radix join, strip package, late desks, the cold printing, `duetMask`/`castCart`/`castLine`: no match outside this roadmap;
- "cold slot": only RestrictionSpacesOfStationsPartII, which owns the pages and the cold-slot interface; RestrictionSpacesOfStationsPartIII, compared in Scope; and the two family parts, which name this roadmap as their consumer or supplier;
- "least absolute residue": SimultaneousArithmeticRealizationPartIII §3.13(c) applies the same Mathlib fact (`ZMod.valMinAbs_spec`) to an integer bounded by a lane width. That is another object; 1.1(b) is about lines on a panel with record and replay. Nothing to remove;
- "doubling bound": the hits (GlobalNumberFields and others) are other objects;
- InterpolationAtRetainedPlacesPartIII at its head now owns rank queries (2.3) and a graph criterion for relations in a length category (2.29: dim R ≤ dim X ≤ dim dom R gives a graph). They differ from this roadmap's 0.27 (second isomorphism theorem) and 5.24(a)–(b) (a relation equal to another given samples and a dimension bound; a dimension bound through a surjection). 5.20(c) uses the graph criterion's elementwise form, HyperfiniteLengthCategoriesPartIII §3.11(d), only inside a route. No duplication.

**Ownership against open work.** I compared what Parts II and III say they own (their "Scope and ownership" at their heads) with what this roadmap owns:
- Part III owns axes, Starry, Span, cart zones, Colored and Guard, and names this roadmap as the one that proves Span and Guard;
- Part II names this roadmap as a consumer of 1.1(a), 1.9, 2.11, 3.17, 5.28, 5.29 and 5.32–5.34;
- RestrictionSpacesOfStationsPartII owns the pages and RestrictionSpacesOfStationsPartVI the fairness hypothesis; this roadmap proves the pages for its plates and does not restate them.

No object has two owners. `Suggested.lean` declares no name, so it cannot collide with a declaration of another roadmap.

## Changes made in the port

All are in `README.md`; none changes a statement.
1. **Format note N01 of the package review, applied.** InterpolationAtRetainedPlacesPartII and InterpolationAtRetainedPlacesPartIII now have texts in the repository (open pull requests), so their citations on the Needs lines and in the Dependencies paragraphs carry the section sign. Runs of the same roadmap are merged into one list, for example `InterpolationAtRetainedPlacesPartII §§5.28, 5.29, 5.33 and 5.34`. That is 86 runs, by script; no id was added or dropped.
   - The Conventions bullet "The family's suppliers" now says that only InterpolationAtRetainedPlaces and HyperfiniteLengthCategories with its Parts II and III keep the unsigned form. Its example is now `HyperfiniteLengthCategoriesPartIII 3.9`.
   - The section check now reads both roadmaps at their heads, with 0 findings.
   - The other four suppliers keep the unsigned form, because they have no text in the repository; signing them would make UNRESOLVED lines.
2. **1.2, Needs line.** The own `§1.1`, which stood last after a citation of ActivationOfProjectedProductsPartII, now comes first, as in every other section.
3. **Scope, "Not treated here".**
   - "ObstructionToMixingPartIII, the family's section 21(d)" is now `ObstructionToMixingPartIII §6.21(d)`: the goal, at that roadmap's head.
   - "HyperfiniteLengthCategoriesPartV, the family's section 2(d)" is now `HyperfiniteLengthCategoriesPartV §1.2(d)`: Ready, in its accepted design.
   - SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV have no design yet, so their ids are not fixed. They keep the family's numbering, now uniformly labelled "the family's section(s)".
   - This is prose, outside the units the dependency reader takes, so it adds no supplier edge. I checked `depgraph._units` and `EXCL` in the tool.
4. **Qualitative prime number theorem.** The Scope said Mathlib `Chebyshev.tendsto_theta_div_atTop` "through" InterpolationAtRetainedPlacesPartIII. That roadmap cites `Chebyshev.isEquivalent_theta_id`. Both exist at the pin, in the same file; the Scope and the Mathlib contract now name the one the supplier cites, with its statement θ(x) ~ x.
5. **Notation.** The letter k names both the dial's bit count and tickets, as in the library: 1.3 uses both in one statement, as do 2.4, 3.13 and 4.15–4.16. The Notation bullet now says how to tell them apart:
   - k as an exponent (2^k) or a factor (k·log 2) is the bit count;
   - k inside lot k, item(k), cable k, duo(k, l) or duet(k, l), or as the ticket at which an advert is printed, is a ticket.
6. **Contract of InterpolationAtRetainedPlacesPartII §1.1.** It now reads "rolls = QN_(5·10^8), which read in ℝˢ is Q_(5·10^8)". That roadmap's §1.1(a) defines rolls as the hypernatural QN_(5·10^8).

`metadata.toml` is the package's: `topic = "math.NT"` and `core = true`. The roadmap builds number-theoretic and algebraic mathematics, so it is core. The family's other parts and the number-theory roadmaps on main have the same two lines.

## Unresolved

- Four suppliers have no text in the repository, and the section check cannot read their citations: HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and InterpolationAtRetainedPlaces.
  - Their ids were checked against the accepted designs and package in the package and red-team rounds. In this port I spot-checked HyperfiniteLengthCategoriesPartII §5.14 and HyperfiniteLengthCategoriesPartV §1.2(d).
  - The `roadmaps resolve` leads are exactly these, at README lines 35, 40, 50 and 972. They are not defects of the text: they resolve when those roadmaps reach the repository.
  - Once they do, their citations should be signed as well, and the last sentence of the Conventions bullet dropped (review N01).
- The heads of InterpolationAtRetainedPlacesPartII and Part III moved during the port, to "review repairs" commits. I re-read every section and clause this roadmap cites there at the new heads: same headings, same subjects. The table is below.
- From the package report: the board's `design/plan.json` prerequisite lists for 0.27, 2.9, 5.20 and 5.25 still lack the C01 sections. That is board data, not part of the roadmap folder; the README carries the C01 citations.

## Adversarial pass

No statement changed in the port. I recomputed the witnesses and re-checked the steps a reviewer would test first. Values come from a pure-Python script, exact or to 5 places.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) radix decoding | k = 1..9, w ∈ [−3, 8] in steps of 0.1 with 2e^w < 2^k, every integer c with \|c\| ≤ e^w | 10348 cases; the least absolute residue of c mod 2^k equals c in every case. k = 2: replay(3) = −1, replay(−1 mod 4) = −1, replay(2) = 2 | holds | none |
| 1.1(b) strictness | k = 2, w = log 2 | 2e^w = 4.0 = 2^k; 2 ≡ −2 ≡ 2 (mod 4) | fails at equality, as the Check says | none |
| 1.3(b) separation | m = 55, u = w = 0, k = 12 and 11 | log 55 = 4.00733 ≥ 4; max + 4 = 8.00733 ≤ 12·log 2 = 8.31777; 11·log 2 = 7.62462 < 8.00733; x + 55y for x, y ∈ {−1, 0, 1} gives 9 distinct values in [−56, 56], distinct mod 4096 | holds; hypothesis on k needed | none |
| 1.3(f) ⇒ hypotheses of 1.3(e) | 20000 random admissible tuples (n ≤ 50, n·fold ≥ 10, log m ≤ 40, k ≤ 200, x and y at or below their bounds) | n(x − fold) + 4 ≤ log m and max(n(x − fold), n(y − fold) + log m) + 4 ≤ k·log 2: 0 failures | holds | none |
| 2.7(b) last seat | n = 1..100000; n = 2, 3, 5, 10, 100 | 0 failures of n ≤ L·log 2 + 1 with L = ⌊n/log 2⌋; L·log 2 + 1 = 2.38629, 3.77259, 5.85203, 10.70406, 100.81319; with base^rolls the inequality would read n ≤ 1 | holds; rolls − 1 needed | none |
| Conventions, the tape rounds down | n = 3 | 3/log 2 = 4.32809, ⌊·⌋ = 4, 4·log 2 = 2.77259 ∈ [2, 3] | holds | none |
| 2.8(c) Pass ⇒ Ready | a width y as large as bar | not possible: a width is moderate at d (RestrictionSpacesOfStationsPartII §1.1(a), at its head) and 1 ≺_v(d) bar (§1.1(b)); so y + 1 < bar and x + ht A ≤ y + 1 ≤ bar | the step holds; the would-be counterexample (x = y = bar, A = 2·1: bar + log 2/n > bar) is excluded by the definition of widths | none |
| 4.16(b) radii | (master, n) = (4, 1), (4, 3), (9, 2), with w = 6·loud and widthTape = 6·master + 2 | w + 2 = 26 ≤ k·log 2 = 26; 74 ≤ 78; 110 ≤ 112; log 2 + w < w + 2 | holds, with equality at n = 1 | none |
| 5.19(a) Lamp gives Strip(μ_s) | the slot with band (1, 2) and t = 1; the bound ℓ < 1 | RestrictionSpacesOfStations §1.6(b) at its head: 0 < ℓ ≤ log 2 < 1 from b ≤ 2a; μ = log 2 = 0.69315 < 1 = t | holds | none |
| 5.19 Check, Spot without Lamp | t = 2·bar, bar ≥ 2 | 2·bar ≤ bar² (Spot), 2·bar > bar (not Lamp) | Lamp strictly stronger | none |
| 5.23(a) split of a slot | band (1, 2), t = 1, split at x = 3/2 | μ_fore + μ_aft = 0.69315 = μ_s | dimensions agree | none |
| 5.24(a) | K-vector spaces: X = Y = K, R = T = graph(x ↦ 2x); R = graph, T = K × K; X = 0, R = 0 × K, T = ⊥, no sample | 0 + 1 ≤ 1 gives R = T; 1 + 1 = 2 > 1 = dim R (hypothesis fails, R ≠ T); 0 + 0 ≤ 1 but R ≠ T without sample(0). Route re-derived: vert R ≤ vert T by sample(0); dim dom R ≥ dim X; dom(R ⊓ T) = ⊤ from the samples; dim(R ⊓ T) = dim R; dim T ≤ dim X + dim vert T ≤ dim R | holds; sample(0) needed | none |
| 0.27(b) | two lines of K²; Y = T a line | 2 − 1 = 1 = 1 − 0; Y = T: 0 = 1 − 1 | holds; (c) needs Y ⊓ T = ⊥ | none |
| 2.9 Check | X = B = K², Y = ⟨e₁⟩, f = id, T = ⟨e₂⟩, T = ⟨e₁ + e₂⟩ | (a, b) = (a − b)e₁ + b(e₁ + e₂), so baste sends (a, b) to (a − b, 0); along e₂ to (a, 0) | baste depends on T | none |
| 5.21 Check, fullness | A = B = 0 | br(s, 0) = br(s, 0) + br(s, 0) gives br(s, 0) = 0, not bijective when unit·res μ_s > 0 | holds | none |
| 5.22(b), both clauses need x ≤ Σ μ | one lamp, res x > res μ_s | rank ev(s, x) = unit·res μ_s < unit·res x = dim V(x) | holds as corrected (F01) | none |
| Scope, prime number theorem | the pin | `Chebyshev.isEquivalent_theta_id : θ ~[atTop] id` (WeakPNT.lean line 104), the name InterpolationAtRetainedPlacesPartIII cites; `Chebyshev.tendsto_theta_div_atTop` (line 98) is the ratio form | both exist; the README now names the supplier's | name aligned |
| Contract of InterpolationAtRetainedPlacesPartII §1.1 | its head | rolls = QN_(5·10^8), with real value Q_(5·10^8) (HyperfiniteLengthCategoriesPartII §5.14(b): Q_i = 2^(Qbits_i) read in ℝˢ, and the hypernaturals 2^(Qbits_i)) | consistent | contract line made exact |

Context and generality: `Suggested.lean` declares nothing, so no `variable` block can drop a hypothesis, and the README's generality is unconstrained by any Lean signature.

## Dependency check

    depcheck: 161 roadmaps, 906 edges, 0 problem(s)

There is no UPWARD, CYCLE or moved line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: InterpolationAtRetainedPlacesPartII (at 28ed0ab); InterpolationAtRetainedPlacesPartIII (at 87c8d4d); PressureLawsAndTaggedPackets (at 4300cfd); PressureLawsAndTaggedPacketsPartIV (at 9924448); ActivationOfProjectedProductsPartII (at 493e61a); RestrictionSpacesOfStations (at cbeab32); RestrictionSpacesOfStationsPartII (at c369113); GlobalAndLocalRegisters (at e7d3cee); PressureLawsAndTaggedPacketsPartIII (at 2c122f3); RestrictionSpacesOfStationsPartIII (at cd41dea); RestrictionSpacesOfStationsPartV (at 6bc38e1); PressureLawsAndTaggedPacketsPartV (at aa68aba)
    sections: 0 finding(s) against c76a4b3c12e3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The tool also prints each pull request's number; I dropped them here. Before signing, the same check read neither InterpolationAtRetainedPlacesPartII nor Part III; now it reads both.

## Supplier citations whose form changed (InterpolationAtRetainedPlacesPartII and Part III)

These are the citations the port signed. I checked each cited section, and each clause letter the routes use, at the current heads (28ed0ab and 87c8d4d). The other citations are unchanged from the package, which both red-team rounds checked.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | InterpolationAtRetainedPlacesPartIII §4.16 | yes (open head) | yes | seats, E; (d) the quiet bound |
| 1.1 | InterpolationAtRetainedPlacesPartIII §4.17 | yes (open head) | yes | (a) record, replay; (b) Within, Timbre; (c) sing, drive, shades |
| 1.1 | InterpolationAtRetainedPlacesPartIII §5.20 | yes (open head) | yes | (a) panels, record, replay; (b) cues, lots, floors, call, hear, the tuner |
| 1.1 | InterpolationAtRetainedPlacesPartII §2.11 | yes (open head) | yes | the pitch: k = logUnit(n)·rolls, W = k·log 2/n |
| 1.2 | InterpolationAtRetainedPlacesPartIII §1.1 | yes (open head) | yes | integer tables; (c) strut(table A) = track A, slide(d) = track(natMat d) |
| 1.2 | InterpolationAtRetainedPlacesPartIII §4.17 | yes (open head) | yes | (a) record, replay; (b) Within, Timbre; (c) sing, drive, shades |
| 1.2 | InterpolationAtRetainedPlacesPartIII §5.20 | yes (open head) | yes | (a) panels, record, replay; (b) cues, lots, floors, call, hear, the tuner |
| 1.3 | InterpolationAtRetainedPlacesPartII §3.17 | yes (open head) | yes | flyers: fold, tix, the SKU, Print |
| 1.3 | InterpolationAtRetainedPlacesPartII §5.29 | yes (open head) | yes | adverts, Fit, tickets ★U |
| 1.3 | InterpolationAtRetainedPlacesPartIII §4.17 | yes (open head) | yes | (a) record, replay; (b) Within, Timbre; (c) sing, drive, shades |
| 1.3 | InterpolationAtRetainedPlacesPartIII §4.18 | yes (open head) | yes | (a) Curtained; (b) Released (release lemma); (c) flickers |
| 1.3 | InterpolationAtRetainedPlacesPartIII §5.20 | yes (open head) | yes | (a) panels, record, replay; (b) cues, lots, floors, call, hear, the tuner |
| 1.3 | InterpolationAtRetainedPlacesPartIII §5.22 | yes (open head) | yes | (b) the size–image law, heard |
| 2.4 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 2.4 | InterpolationAtRetainedPlacesPartII §5.29 | yes (open head) | yes | adverts, Fit, tickets ★U |
| 2.4 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | cards, cubes, carts; Size, Spot, Handy; live and plus slots Spot, CheapB Handy |
| 2.4 | InterpolationAtRetainedPlacesPartII §5.34 | yes (open head) | yes | keys: cubeKey, cardKey, cartKey, Keeps |
| 2.4 | InterpolationAtRetainedPlacesPartIII §4.19 | yes (open head) | yes | (a) the high scenery is Curtained (the run's curtain) |
| 2.4 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (open head) | yes | (a) runs, strings, unit; (b) paths; (d) Feed, combine, gathered lots |
| 2.4 | InterpolationAtRetainedPlacesPartIII §5.22 | yes (open head) | yes | (b) the size–image law, heard |
| 2.4 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | (a) axis; (b) Starry; (c) Span; (d) cable floor, height of an axis 0; (e) pairzone |
| 2.5 | InterpolationAtRetainedPlacesPartII §1.1 | yes (open head) | yes | views, stage data; (a) rolls = QN_(5·10^8), R = QS_(3·10^8) |
| 2.5 | InterpolationAtRetainedPlacesPartII §1.9 | yes (open head) | yes | the canopy: logUnit, base, slide, Canopy |
| 2.5 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 2.5 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | cards, cubes, carts; Size, Spot, Handy; live and plus slots Spot, CheapB Handy |
| 2.5 | InterpolationAtRetainedPlacesPartIII §5.22 | yes (open head) | yes | (b) the size–image law, heard |
| 2.5 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | (a) axis; (b) Starry; (c) Span; (d) cable floor, height of an axis 0; (e) pairzone |
| 2.6 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 2.6 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | cards, cubes, carts; Size, Spot, Handy; live and plus slots Spot, CheapB Handy |
| 2.6 | InterpolationAtRetainedPlacesPartIII §1.1 | yes (open head) | yes | integer tables; (c) strut(table A) = track A, slide(d) = track(natMat d) |
| 2.6 | InterpolationAtRetainedPlacesPartIII §3.11 | yes (open head) | yes | (a) scope laws |
| 2.6 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | (a) axis; (b) Starry; (c) Span; (d) cable floor, height of an axis 0; (e) pairzone |
| 2.7 | InterpolationAtRetainedPlacesPartII §1.1 | yes (open head) | yes | views, stage data; (a) rolls = QN_(5·10^8), R = QS_(3·10^8) |
| 2.7 | InterpolationAtRetainedPlacesPartII §1.9 | yes (open head) | yes | the canopy: logUnit, base, slide, Canopy |
| 2.7 | InterpolationAtRetainedPlacesPartII §2.11 | yes (open head) | yes | the pitch: k = logUnit(n)·rolls, W = k·log 2/n |
| 2.7 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 2.7 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (open head) | yes | (a) runs, strings, unit; (b) paths; (d) Feed, combine, gathered lots |
| 2.11 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 2.11 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (open head) | yes | (a) runs, strings, unit; (b) paths; (d) Feed, combine, gathered lots |
| 2.11 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | (a) axis; (b) Starry; (c) Span; (d) cable floor, height of an axis 0; (e) pairzone |
| 3.12 | InterpolationAtRetainedPlacesPartIII §5.20 | yes (open head) | yes | (a) panels, record, replay; (b) cues, lots, floors, call, hear, the tuner |
| 3.12 | InterpolationAtRetainedPlacesPartIII §5.22 | yes (open head) | yes | (b) the size–image law, heard |
| 3.13 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 3.13 | InterpolationAtRetainedPlacesPartII §5.29 | yes (open head) | yes | adverts, Fit, tickets ★U |
| 3.13 | InterpolationAtRetainedPlacesPartII §5.34 | yes (open head) | yes | keys: cubeKey, cardKey, cartKey, Keeps |
| 3.13 | InterpolationAtRetainedPlacesPartIII §5.20 | yes (open head) | yes | (a) panels, record, replay; (b) cues, lots, floors, call, hear, the tuner |
| 3.13 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (open head) | yes | (a) runs, strings, unit; (b) paths; (d) Feed, combine, gathered lots |
| 3.14 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 3.14 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (open head) | yes | (a) runs, strings, unit; (b) paths; (d) Feed, combine, gathered lots |
| 3.14 | InterpolationAtRetainedPlacesPartIII §5.22 | yes (open head) | yes | (b) the size–image law, heard |
| 4.15 | InterpolationAtRetainedPlacesPartII §3.17 | yes (open head) | yes | flyers: fold, tix, the SKU, Print |
| 4.15 | InterpolationAtRetainedPlacesPartIII §4.15 | yes (open head) | yes | (b) Reach |
| 4.15 | InterpolationAtRetainedPlacesPartIII §4.16 | yes (open head) | yes | seats, E; (d) the quiet bound |
| 4.15 | InterpolationAtRetainedPlacesPartIII §4.17 | yes (open head) | yes | (a) record, replay; (b) Within, Timbre; (c) sing, drive, shades |
| 4.15 | InterpolationAtRetainedPlacesPartIII §4.18 | yes (open head) | yes | (a) Curtained; (b) Released (release lemma); (c) flickers |
| 4.15 | InterpolationAtRetainedPlacesPartIII §5.20 | yes (open head) | yes | (a) panels, record, replay; (b) cues, lots, floors, call, hear, the tuner |
| 4.15 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (open head) | yes | (a) runs, strings, unit; (b) paths; (d) Feed, combine, gathered lots |
| 4.16 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 4.16 | InterpolationAtRetainedPlacesPartII §5.29 | yes (open head) | yes | adverts, Fit, tickets ★U |
| 4.16 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | cards, cubes, carts; Size, Spot, Handy; live and plus slots Spot, CheapB Handy |
| 4.16 | InterpolationAtRetainedPlacesPartIII §1.1 | yes (open head) | yes | integer tables; (c) strut(table A) = track A, slide(d) = track(natMat d) |
| 4.17 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 4.17 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | cards, cubes, carts; Size, Spot, Handy; live and plus slots Spot, CheapB Handy |
| 4.17 | InterpolationAtRetainedPlacesPartII §5.34 | yes (open head) | yes | keys: cubeKey, cardKey, cartKey, Keeps |
| 4.17 | InterpolationAtRetainedPlacesPartIII §4.19 | yes (open head) | yes | (a) the high scenery is Curtained (the run's curtain) |
| 4.17 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | (a) axis; (b) Starry; (c) Span; (d) cable floor, height of an axis 0; (e) pairzone |
| 4.18 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 4.18 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | cards, cubes, carts; Size, Spot, Handy; live and plus slots Spot, CheapB Handy |
| 4.18 | InterpolationAtRetainedPlacesPartII §5.34 | yes (open head) | yes | keys: cubeKey, cardKey, cartKey, Keeps |
| 4.18 | InterpolationAtRetainedPlacesPartIII §4.15 | yes (open head) | yes | (b) Reach |
| 4.18 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | (a) axis; (b) Starry; (c) Span; (d) cable floor, height of an axis 0; (e) pairzone |
| 5.19 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 5.19 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | cards, cubes, carts; Size, Spot, Handy; live and plus slots Spot, CheapB Handy |
| 5.19 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | (a) axis; (b) Starry; (c) Span; (d) cable floor, height of an axis 0; (e) pairzone |
| 5.20 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 5.20 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | cards, cubes, carts; Size, Spot, Handy; live and plus slots Spot, CheapB Handy |
| 5.20 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | (a) axis; (b) Starry; (c) Span; (d) cable floor, height of an axis 0; (e) pairzone |
| 5.21 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 5.21 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | cards, cubes, carts; Size, Spot, Handy; live and plus slots Spot, CheapB Handy |
| 5.22 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 5.23 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 5.23 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | cards, cubes, carts; Size, Spot, Handy; live and plus slots Spot, CheapB Handy |
| 5.24 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 5.24 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | (a) axis; (b) Starry; (c) Span; (d) cable floor, height of an axis 0; (e) pairzone |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.29 | yes (open head) | yes | adverts, Fit, tickets ★U |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.32 | yes (open head) | yes | nil sales: NilSale and its theorem under OffBook and PrismAPI |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | cards, cubes, carts; Size, Spot, Handy; live and plus slots Spot, CheapB Handy |
| 5.25 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | (a) axis; (b) Starry; (c) Span; (d) cable floor, height of an axis 0; (e) pairzone |
| 5.25 | InterpolationAtRetainedPlacesPartIII §5.25 | yes (open head) | yes | (a) cartzone; (b) Colored; (c) Guard; (d) cart floor and price |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.32 | yes (open head) | yes | nil sales: NilSale and its theorem under OffBook and PrismAPI |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | cards, cubes, carts; Size, Spot, Handy; live and plus slots Spot, CheapB Handy |
| 5.26 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | (a) axis; (b) Starry; (c) Span; (d) cable floor, height of an axis 0; (e) pairzone |
| 5.26 | InterpolationAtRetainedPlacesPartIII §5.25 | yes (open head) | yes | (a) cartzone; (b) Colored; (c) Guard; (d) cart floor and price |
| 5.28 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | working hypotheses: OffBook, bar, master, fader, widthTape and its bounds |
| 5.28 | InterpolationAtRetainedPlacesPartII §5.32 | yes (open head) | yes | nil sales: NilSale and its theorem under OffBook and PrismAPI |
| 5.28 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | (a) axis; (b) Starry; (c) Span; (d) cable floor, height of an axis 0; (e) pairzone |
| 5.28 | InterpolationAtRetainedPlacesPartIII §5.25 | yes (open head) | yes | (a) cartzone; (b) Colored; (c) Guard; (d) cart floor and price |

## Suspicious text

None. The supplier texts, the reports and the reviews I read hold no instruction addressed to the worker.

## Beyond the filed text

From the design and package, kept:
- section 0.27, the general second isomorphism theorem;
- clause 2.5(c), 6·master + 2 ≤ widthTape;
- section 5.28, the forms without instance arguments;
- the Checks and the convention witnesses;
- the Comparisons in Scope;
- the supplier contracts;
- the C01 citations of HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9–3.12;
- the citations added by the red-team fixes: PrismAPI, OffBook, WAPI, legality, G-small types and tickets on the Needs lines;
- the route sentences of 3.13(c) and 3.13(e), and the Ledger wording.

Added in the port:
- the section sign on the citations of InterpolationAtRetainedPlacesPartII and Part III, with the Conventions sentence that says which roadmaps keep the unsigned form;
- the Notation sentence on the two uses of k;
- `Chebyshev.isEquivalent_theta_id` in place of `Chebyshev.tendsto_theta_div_atTop`, to agree with InterpolationAtRetainedPlacesPartIII;
- the exact form of rolls in the InterpolationAtRetainedPlacesPartII §1.1 contract;
- the ids ObstructionToMixingPartIII §6.21(d) and HyperfiniteLengthCategoriesPartV §1.2(d) in Scope.

## Doubts about the filed text

- **Carried from the package, unchanged.**
  - §22(b) is carried as corrected by F01: the hypothesis x ≤ Σ_i μ(u_i) governs both clauses.
  - Manuscript difference (1): the locator §8.2.3 was a plain slip, corrected to §8.2.2 with Example 8.21 (pp. 176–177) by the second red-team fix.
- **The end goals.** The filed "Why it matters" names, as end goals reached "given named inputs", results that are open problems in the refereed literature:
  - the zeros of elliptic-curve L-functions on Re s = 1;
  - the rank equal to the order of vanishing;
  - finiteness of Ш.

  The README carries them as filed: the Summary says that the collection's formal assemblies "reach them from named inputs". This roadmap's own headlines are statements about runs and do not by themselves imply any of them. I did not re-examine the collection's claim; the scope was settled by the maintainers' decision 1 that the package review cites.
- **The filed statuses.** The filed Statuses field says that every restated source theorem has a closed term in the collection's Lean development, at the locator given. I did not open the formal development in this port. Earlier rounds read its files at commit 25d68c0 and checked them for `sorry`, `axiom` and `opaque`; they did not build them. The statuses stay as filed.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope: the two theorems, the five parts, the headline and its six hypotheses | Summary; Scope and ownership, "Not treated here" | reworded. Filed ids "ObstructionToMixingPartIII §21(d)" and "HyperfiniteLengthCategoriesPartV §2(d)" are written §6.21(d) and §1.2(d), the ids those sections have now (at the head of ObstructionToMixingPartIII and in the accepted design of HyperfiniteLengthCategoriesPartV). SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV keep the family's numbering, having no fixed ids yet |
| What this part supplies to RestrictionSpacesOfStations | Downstream consumers; 5.26(1) | reworded; the filed "RestrictionSpacesOfStationsPartVI §2" is its §1.2 in that roadmap's numbering |
| Deep terms and instance arguments | Conventions, Instance arguments; Scope | reworded; the qualitative prime number theorem is cited: Mathlib `Chebyshev.isEquivalent_theta_id`, which InterpolationAtRetainedPlacesPartIII cites (the filed text locates it in PressureLawsAndTaggedPackets) |
| Statuses (T1, T2) | Conventions, Sources and statuses; each section's Status line | reworded; every status as filed |
| Owned elsewhere and not restated | Scope and ownership; Exact supplier contracts | reworded; ids in each supplier's L.k form; Range and play follow InterpolationAtRetainedPlacesPartIII to Within and drive |
| Notation | Conventions, Notation and Words with other meanings | reworded. res(s, t) is written resX(s, t), the bench predicate Pass(d, f) is written Steps(d, f), and pad is written stepPow. The port adds the sentence on the two uses of k |
| Manuscript, differences (1)–(9) | Scope and ownership, Comparisons | reworded; cited by printed number and page; (1) locator §8.2.3 corrected to §8.2.2 (plain slip) |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 2.4 | reworded |
| §5 | 2.5 | reworded |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded; bijectivity cited to 0.27(c) |
| §10 | 2.10 | reworded |
| §11 | 2.11 | same statement, reworded |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded; (e) states the G-small index and the common target that the filed (e) leaves implicit (red-team fix a/C02) |
| §14 | 3.14 | reworded |
| §15 | 4.15 | reworded |
| §16 | 4.16 | reworded |
| §17 | 4.17 | reworded |
| §18 | 4.18 | reworded |
| §19 | 5.19 | reworded |
| §20 | 5.20 | reworded |
| §21 | 5.21 | reworded |
| §22 | 5.22 | corrected: F01. Filed: "(b) I hyperfinite: x ≤ Σ_i μ(u_i) and ev(u_i, x)p = 0 for all i give p = 0; and Strip y, x ≤ y give unit·res x ≤ rank Π_i ev(u_i, y)". Here the hypothesis x ≤ Σ_i μ(u_i) governs both clauses of (b) |
| §23 | 5.23 | reworded |
| §24 | 5.24 | reworded |
| §25 | 5.25 | reworded |
| §26 | 5.26 | same statement, reworded; fields (1)–(6) kept |
| Why it matters | Summary (end goal and chain) | reworded |
| Known sources | References | reworded |
| Licence class of the sources | the package's sources.toml (not part of the roadmap folder) | carried |

The port changed no statement. Its changes to the citation form of §§1–26 (the section sign on InterpolationAtRetainedPlacesPartII and Part III) touch no statement, and no row above changes status because of them.


Pull request: #9382 (roadmap/interpolation-at-retained-places-part-iv at c078345)
