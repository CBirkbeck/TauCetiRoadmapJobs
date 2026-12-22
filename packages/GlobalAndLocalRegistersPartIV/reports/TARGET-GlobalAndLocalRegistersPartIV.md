# Triage report: TARGET-GlobalAndLocalRegistersPartIV (board issue #41569)

Verdict: **part-ii**. Name GlobalAndLocalRegistersPartIV, base GlobalAndLocalRegisters. The brief
is `packages/GlobalAndLocalRegistersPartIV/target.md`. The manifest is
`packages/GlobalAndLocalRegistersPartIV/sources.toml` (two entries, `sources check`: 0 problems).
No text is missing, so there is no `needs-references.toml`.

## What was read

- The whole filed text (`filed.md`): §§1–21 in six layers, "Why it matters", "Known sources",
  name and licence.
- The four sibling targets of the family, read as data from their board issues:
  - #41566 (Part I), #41567 (Part II), #41568 (Part III), #41571 (Part V);
  - Part I's submitted triage, `packages/GlobalAndLocalRegisters/target.md` at the head of board
    pull request #42951 (7c888db439), for its id scheme (C1) and its split of the calculus of
    tests (C3).
- The supplier triages and filed texts on the board, for their recommended README ids and for the
  clauses this part cites:
  - HyperfiniteLengthCategories Parts I, II, III, V;
  - SimultaneousFeasibilityOfPrices;
  - PressureLawsAndTaggedPacketsPartIV;
  - RestrictionSpacesOfStations, and RestrictionSpacesOfStationsPartV for the format;
  - the README of PressureLawsAndTaggedPackets in its board package (1.6).
- On main: EntropyAndSourceCoding (Conventions, 1.1) and ProbabilisticAndMetricNumberTheory
  (5.1a) for the comparisons of §10; RankAndOrderOfVanishing (open pull request #7620) for the end
  goal (§5.3).
- Sources through the sources service:
  - OAI26TSF, the manuscript PDF at commit 25d68c0;
  - OAI26lib, all 24 files of `lean/OAI/NumberTheory/EllipticRank/FQ/Forge` at the same commit.
    The manifest key is Motor.lean; the other 23 were fetched into the cache without a manifest
    entry.

## Searches (duplicate and merge checks)

- `roadmaps grep -i` over main and the open roadmap pull requests. Patterns: `FQ/Forge`,
  `GlobalAndLocalRegisters`, `free firing`, `charge of a guard`, `motor of a`,
  `market and the motor`, `admissible guard`, `smelt`, `depicts`, `projected observation`,
  `Definition 10\.18`, `Theorem 10\.14`, `Categories of global and local`. Results:
  - no match except unrelated objects with the same words;
  - "smelted kimberlites" in DiamondsAndVStacksPartII (#4629);
  - "Theorem 10.14" of other books (MetzlerMatricesAndPositiveSystems, ShimuraVarieties and others);
  - "Definition 10.18" of WrappedFukayaCategoriesDictionary.
- Board packages (`packages/*/target.md`, `filed.md`):
  - nobody restates the forge;
  - the mentions of this family are supplier triages that list this part as a consumer: HLC V
    (§2(d)), SFP (§§1, 3, 4, 6(c), 7, 9), PL-IV (Notation, §1), HLC III (§§1, 2, 4, 6–17);
  - the board's index of packages under review is empty.
- Open board issues mentioning the family: a search of the board repository for
  `GlobalAndLocalRegisters` gave 20 issues; for `GlobalAndLocalRegistersPartIV`, only #41569.
  Outside the family:
  - nobody cites Part IV;
  - InterpolationAtRetainedPlaces I–V cite the delivery (Part I §15(d), Part V §16(d));
  - the other issues cite Part I §§1, 11, 12 (levels of cardinality, programs).
- The open roadmap pull requests: none in the family (list of 82 names, and `roadmaps list`).
- The pinned Tau Ceti library: no market, motor, firing, charge of a guard or length category.
  The hits for "charge" are charge conjugation (spin^c) and representation-theoretic sums.
- The pinned Mathlib:
  - `DFinsupp` (Data/DFinsupp/Defs.lean), `Finset`, `AddMonoidHom` (Algebra/Group/Hom/Defs.lean);
  - `LinearMap.pi` and `LinearMap.proj` (Algebra/Module/Pi.lean);
  - `Pi.single` (the additive form of `Pi.mulSingle`, Algebra/Notation/Pi/Basic.lean).
  All exist.

Comparison by object with the open targets and designs:

- **Part II.** Owns the syntax, budgets, markets, layouts, motors, knowledge, silence, cards,
  zones, the model and rolls. Part IV constructs one budget (§3), one layout (§3) and, for every
  lab, one market and one motor (§10). Its plan operations (§11(a)) are Part II's card operations
  under new names. No overlap of ownership.
- **Part III.** Owns reads, stages, beds, links, prices and the substitution inequalities. Part IV
  applies §§12–16 there and restates none.
- **Part V.** Consumes Part IV (Consumers in the brief); it restates nothing of it.
- **HLC, SFP, PL, PL-IV, RSS.** Suppliers only.
- **Same words, other objects** (C6): PL-IV's labs; the stocks of ObstructionToMixingPartII and
  SimultaneousArithmeticRealizationPartIII; the racks of HLC V §13 and
  InterpolationAtRetainedPlacesPartIII.

No target or design plans the same theory, so there is no merge. No roadmap or library owns the
objects, so it is not a duplicate. It is Part IV of a family whose Part I is triaged as a design
(#42951), and it continues it in the direction of supply. So the verdict is `part-ii` on base
GlobalAndLocalRegisters, as the family's other triages arrange their parts.

## Library locators

A script compared each named locator `name :N` of the filed Source lines with line N of the fetched
file (commit 25d68c0).

- 164 of 164 named declarations are at the line the filing gives.
- The four reported mismatches were parser artefacts. Two were ranges: `cold, hot :101–102`
  (Method) and `:72–117`, `:133–145` (Plan). One was an unnamed range, `:66–120` (Picture).
- `FG/Method.lean:130` is the proof line inside `legal_charge` (OAI26lib, Method.lean,
  extraction line 134): the legality of v ↦ charge for a fixed admissible guard, as §5(b) says.
- None of the 24 files contains `sorry`, `axiom` or `native_decide` (grep of the extractions).
- `Motor.lean`, `market`: the `shear` field introduces the apartness hypothesis and does not use
  it, so the construction supplies the shear law for every two sockets, as §10(b) says
  (OAI26lib, Motor.lean, extraction lines 103–106).

## Manuscript locators (OAI26TSF)

Printed pages equal page positions (running heads read). Witnesses:

| Item | Page | Witness |
| --- | --- | --- |
| §10.2.1 | p. 277 | OAI26TSF line 13827 |
| the four laws | pp. 278–279 | lines 13889–13912 |
| §10.2.2 | p. 279 | line 13936 |
| Theorem 10.14 | p. 280 | line 13949 |
| Definitions 10.18 and 10.19 | p. 282 | lines 14061, 14078 |
| §10.2.3 | p. 283 | line 14107 |
| "The effect of deleting an input" and "Substitution into an additive test" | p. 283 | lines 14110, 14123 |
| the identity arrow and the addition of arrows | p. 284 | lines 14157–14172 |
| "Realizing positive primitive formulas" | p. 284 | line 14173 |
| Definition 10.21 | p. 285 | line 14185 |
| "Graphs and substitutions" | p. 286 | line 14248 |
| conclusion of the proof of Theorem 10.14 | p. 290 | line 14438 |

The six differences of §21, each checked against the text:

1. The manuscript's laws include joint convexity in the positions and positive homogeneity
   (pp. 278–279). Its triangular inequality uses convexity (p. 283).
2. There are global and local categories, local at a retained place (Theorem 10.14, Definition
   10.19).
3. The global category uses observations at depth one on [0, 1] (p. 284).
4. Definition 10.18 gives the length |x| + Q(A(0, y)) − Q(A(x, y)) (p. 282).
5. Invertible arrows whose inverse is an arrow preserve test values, "in particular the shears"
   (p. 284).
6. Definition 10.19 reduces by the identity on native labels (p. 282).

All six are accurate as summaries. The brief keeps them as comparisons only.

## Supplier clauses checked

Each clause was read in the supplier's filed text.

- **Part I.**
  - §2(a) (qualified tests) and §2(d) (admits).
  - §3(c) (frames, depth 0 ≤ D ≤ B, weighted groups of places).
  - §5: the input. Statement (a) 0 ≤ J ≤ l ≤ L and (c) 0 ≤ D ≤ B ≤ l, which give the filing's
    0 ≤ D ≤ l ≤ L.
  - §7 (registers, Map(a, b)); §9(c) (Ore(a)); §10 and §10(b) (namings with cast∘code = id;
    valid commands: additive, bounded by 0, qualified; wait).
  - Notation (an eye is an observer whose fullness is ready; the homonym with eye(A) of a layout).
- **Part II.**
  - §2(b) (post, peek, ▷, shift, move), §2(e) (idx(s)), §3(a)–(c) (budgets; "renamed open keys
    are open" in its Route).
  - §4(a)–(c): the ten laws are exactly those §10(b) lists. Law (10) asks apart sockets. Its
    Relation names Part IV §§6(c), 7(c), 8(b), 10(b).
  - §5(b) (L, R apart), §6(a) (K_o, and "c(g ⊔ h) ≤ c(g) gives K_o(g, h)", which §17(b) uses),
    §9(b)–(c) (silence of unions), §10(b) (full, lock), §12(b) (dim as a width), §12(d) (locked
    tests).
  - §13 and §14 Rules; §15(c) (pull(d, U, push(d, V)) = U ⊓ (V ⊔ ker(d, U ⊔ V)), as §11's route
    uses); §16.
- **Part III.**
  - Notation (the two derived rules); §1(c)–(d) (reads, blends); §2(a) (modes cold and hot(v)).
  - §6(c) (records); §8(a)–(c); §9(a)–(b) (variables with code and peel, peel∘code = id; plays).
  - §§11–16. §12(c) (the zero link, pairs); §13 (flat beds, products); §14(a)–(c) (tests, prices,
    ⊠); §15(b)–(c) (shifts, tiny shifts); §16(a), (d), (e) (deleting an input, substitution,
    three-input substitution).
- **HLC.**
  - HLC I §8(b) (testable: |A| ≤ horizonN^n) and §13(b) (std(n) < horizonN, so horizonN ≥ 2).
  - HLC II §10(c) (slim; measures on testable types are slim; Dirac measures), §11(a) (moderate
    mass, images), §11(c) (residue integral) and §11(e) (monotone, additive, homogeneous,
    ∫ c = res(mass)·c).
  - HLC III §7(a) (D(U, V) = 0 iff U ≤ V), §8 (leakage), §15 (Π).
  - HLC V §2(d) (ready), §4(e) (blends).
- **SFP.** §3(a) (reindexings); §4(a)–(b) (blocks; bundles with Ω = Label); §6(c) (wt ≥ 0,
  Σ wt ≤ l); §7(b) (Blanket contains Invariant); §9(a) (reindexing of the context of a product to
  the product of contexts); §9(b) (Same blocks have equal costs under Invariant).
- **PL 1.6** (reads, tests, determination, ≤). "T ≤ T shifted by e ≥ 0" follows from it: every
  read moves to a greater depth, and an exact read determines its map at every lower depth.
- **PL-IV.** Triage G9 (§1(o), including "a pull-back along a constant map is ≤ every test") and
  the definitions of bounded, shifted and additive tests.
- **RSS I §8(a).** Rolling actions with push and pull, as the filing paraphrases them.

None of the filing's supplier citations points at a missing clause. The filing asks no addition.

## Hand checks of the filed mathematics

- **§1(b).** At hot(i), ping(s, d + e) is s(i) shifted by D + d + e, which is ping(s, d) shifted
  by e. Shifts commute with pull-backs. Monotonicity follows from T ≤ T shifted by e − d ≥ 0. At
  the cold mode, δ = 0 and ping does not depend on d.
- **§2(b), render along post and peek.** post(i, d)x has the value x(j) at ren(i, d)j and 0 off
  the range. So the render of post(i, d)x is the sum over j of amp(x(j))∘p(ren(i, d)j), which is
  render(inner(p, i, d))(x). For peek(i), the sum runs over the keys k with value
  x(ren(i, 0)k). Reindexed over the range of i, this is render(outer(p, i, 0))(x), outer being 0
  off the range.
- **§5(c).** The lift f of q has Agree(s, pre(p, f), q), and root(g) ⊆ s. So panel(q, g) =
  panel(p, g)∘f. Part III §16(d) applies: f is admissible and the panel is good on the ready bed.
- **§6(c), both directions.** Part III §15(b) (price is invariant under shift by a moderate d)
  with the panel identity for move in §2(c).
- **§8(b) (triangle).** The terms match Part III §16(a):
  - x is the room of cut(U) ▷ h, ready; t = panel(join, h) on x ⊔ y; u = panel(q, g) on y;
  - t∘ι₁ = panel(cut(p, U), h) ≈ panel(p, cut(U) ▷ h);
  - t + u∘snd ≈ panel(join, h ⊔ g), using g on Uᶜ and §8(a);
  - the free maximum bounds the last price by charge(g ⊔ h).
- **§8(c) (separation).** join(U, p, p) is free on root(g ⊔ h). The panel splits as a ⊠ of the two
  panels, and prices add under ⊠ (Part III §14(c)). Each panel's price is the charge, by the
  equality clause of §5(c).
- **§9(a).** horizonN^(n+1) ≥ 2·horizonN^n ≥ horizonN^n + 1 from horizonN ≥ 2 (HLC I §13(b)) and
  horizonN^n ≥ 1.
- **§10(a) (close).** 0 ≤ d + |d|, and ping(s, d + |d|) = ping(s, d) shifted by δ_v(|d|). That
  shift is tiny and ≥ 0, so Part III §15(c) and the free maximum give the inequality. The Lean
  `close` follows the same steps.
- **§10(b), laws (3)–(5) and (11).**
  - Each adds a claim whose probe lies under the panel. This is the Lean's `add_claim`.
  - (3): the render of 0 is constant.
  - (4): ping is additive, so t∘(φ − ψ) ≤ S (Part III's derived rule).
  - (5): ping is monotone in the offset.
  - (11): render(patch(f)x) = wire(f)∘render(x), and §1(c)'s wire inequality.
- **§11, pre.** For a tick d, H = move(F, −d) has push(d, zone H) = zone(F) (Part II §15(b)–(c)).
  pull(d, U, push(d, V)) = U ⊓ (V ⊔ ker(d, U ⊔ V)) is Part II §15(c). The plan pre(E, d, F) =
  both(E, either(H, lost(either(E, H), d))) has exactly that zone by the rules for both, either and
  lost. Set-theoretically: x ∈ U and ρ(x) ∈ ρ(V) iff x − v ∈ ker ρ for some v ∈ V, and that
  difference lies in U ⊔ V.
- **§12(c)–(d).** The zones of both give U ⊓ V at every mode, and apply is linear on legal
  families. So dim and D integrate. D = 0 at every place integrates to 0, and D = 0 iff ≤
  (HLC III §7(a)).
- **§16(c).** map(pair(m, m), add) shows both U ⊔ W and W ⊔ W = W, so dim(U ⊔ W) = dim W. By
  modularity, D(U, W) = dim U − dim(U ⊓ W) = dim(U ⊔ W) − dim W = 0, so U ≤ W, and symmetrically.
- **§18(a), hear of the eye.** The render of the spark at the rod sends n to (cast n, cast n), and
  cast∘code = id. So hear is ex(1, id) at the cold mode and ex(D + d, id) at hot(i), that is
  ex(hurdle(v) + δ_v(d), id).
- **§20(c).** t(i) is bounded by 0, so t(i) shifted by D is bounded by D. Its pull-back along
  code_r is ≤ ex(D, id) by Part III's second derived rule, since code_r is a function of the
  label.

The other clauses were read for consistency, not re-derived. The design checks them (C7).

## Consistency with the consumer (Part V)

Each Part IV id that Part V cites exists. Part V uses it for what the filed clause states:

- the span of a mode is ★hurdle (§1(b), §4(a));
- a clear batch sings (§18(b));
- the raw plan is depicted by the batch's scene (§18(c));
- the lost plan is depicted by the glass at depth D − d (§18(c));
- the three rules of molten (§20(c));
- the cold depiction of every plan through load, probe and read (§19(b));
- the local-to-ambient comparison (§12(d)).

## Observations for the design (all in the brief)

- **Homonyms.** The depth D and the leakage D occur in the same part (§1(b) and §12(c)).
  "probe" has four meanings in the family and its suppliers. seed, send, cross, lock, line, slot,
  source, input, read, query and pre each have two (C6).
- **Notation, not new objects.** §11(a)'s plan operations and §12(a)'s lockup are abbreviations
  of Part II's card operations and full (C5).
- **Generality.** The market of a lab is an average of the single-mode markets.
  - G1 states the closure of markets and motors under any finite-support measure of moderate mass
    on the modes. Such measures are slim, since the modes are testable. The point mass gives
    single(v) by HLC II §11(e).
  - The filed constructions are its instances and stay final targets.
- **Acceptance test.** Constructions become existence statements. Only §2's rendering calculus is
  statable from Mathlib alone (C8).

## Suspicious text

None of the fetched pages, issues or files told me to do anything. One command was refused by a
hook: it piped a network search result into an interpreter. I reran it with `gh`'s own `--jq`
into a file in the scratch directory and read that file. No content was executed.
