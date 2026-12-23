# FIX-RT-TwistedBundlesAndHermitianPencilsPartIV~1

Repair after red-team round 1 on the board's pull request, two passes:

- RT-TwistedBundlesAndHermitianPencilsPartIV~1a: findings F01 and F02; small corrections C01–C04;
  format note N01.
- RT-TwistedBundlesAndHermitianPencilsPartIV~1b: no finding; small corrections C01–C05; format notes
  N01–N02; one question for the author.

Where the passes overlap, the point is settled once:

- ~1a/F02 = ~1b/C01 (the signs on Part III);
- ~1a/C02 = ~1b/C02 (the Locator of 0.4);
- ~1a/C03 = ~1b/C03 (the Scope sentence on EtaleCohomologyFoundations);
- ~1a/N01 = ~1b/N01 (shared ids).

## RT-TwistedBundlesAndHermitianPencilsPartIV~1a/F01 (P1) — not actionable in this package: the supplier's acceptance and its line in the merge order are a staging decision, and the in-folder alternative would plan a filed supplier a second time

The facts in the finding are right:

- RankTestsAndBlockApproximationPartII is not on main and is the folder of no open roadmap pull
  request (`roadmaps resolve`: "no roadmap RankTestsAndBlockApproximationPartII on main or in an open
  pull request").
- It has no line in `merge-order/ORDER.txt`.
- On the board its folder holds the target, `sources.toml` and fourteen design reviews, and no
  accepted design.

The finding offers two repairs, and neither is an edit this package can make or should make.

- **(i) Hold this package.** The review recommends this. It waits until that roadmap's design is
  accepted, the intake gives it a line in the merge order, and it reaches a content pull request.
  That is a decision about merge order and staging, outside this folder. Its last suppliers are on
  main or are RankTestsAndBlockApproximation (ORDER line 526). So the intake will place it before this
  roadmap (line 533), and the edge will point down.
- **(ii) Restate the definitions here.** The filed text names RankTestsAndBlockApproximationPartII as
  the owner of corners, setups, codes, goodness, framing, agreement, extractors and the extraction
  statement. See filed.md: "Owned elsewhere … RankTestsAndBlockApproximationPartII (RT II) §1 …, §3 …,
  §4 …, §5 …, §6 …, §13". Citations as filed are carried as filed. The binding principle also says
  that what another roadmap plans is imported by name and section, never planned again. Stating those
  definitions in a section of this roadmap would give the same objects two owners. The next review
  would rightly raise that as duplication.

This is not a gap in the sense of the rule on supplier additions. The statements are stated by their
owner's design, and the defect is only that the owner is not yet a supplier this roadmap may read.

The 60 citations of that roadmap (31 on `*Needs:*` lines, 29 in Dependencies paragraphs) stay
unsigned. I measured the signed form on a scratch copy of the present README with only those
citations signed: the section check reports 30 findings, each of them
`UNRESOLVED: … RankTestsAndBlockApproximationPartII §3.1: no roadmap has that name` or the like, against 0
for the README as it stands. The signs go back when that roadmap reaches a content pull request, or
at the port. The ids follow its accepted numbering then.

The same holds for the item of both passes under "For the human reviewers", which asks for no edit.

## RT-TwistedBundlesAndHermitianPencilsPartIV~1a/F02, RT-TwistedBundlesAndHermitianPencilsPartIV~1b/C01 (P2) — applied

Re-raised C02 of FIX-PKG~2. Its reason was that Part III was in no content pull request. That no
longer holds: TwistedBundlesAndHermitianPencilsPartIII is the folder of an open roadmap pull request
(head 0f6964b) and is line 310 of the merge order.

Every unsigned citation of Part III now carries its sign: 50 ids in 30 runs, on the `*Needs:*` lines
of 1.2, 2.1, 2.3, 2.4, 3.1, 3.2, 4.3, 7.3, 7.4, 8.1, 8.2, 8.4, 9.2, 9.3 and 12.1, and in the
Dependencies paragraphs of Layers 1–4. A list was merged into one citation, for example
"TwistedBundlesAndHermitianPencilsPartIII 20.2, TwistedBundlesAndHermitianPencilsPartIII 20.4 and
TwistedBundlesAndHermitianPencilsPartIII 24.1" → "TwistedBundlesAndHermitianPencilsPartIII §§20.2,
20.4 and 24.1".

The section check now reads Part III at its open head (below). The cited sections are at that head
and state what is used (table below).

## RT-TwistedBundlesAndHermitianPencilsPartIV~1a/C01 (small correction) — applied differently

The suggestion was to make 5.3 and the Summary bullet "given clause (i)" and 6.2 "given (i) and
(iv)". That would remove hypotheses from filed statements. The filed §5(c) and §6(b) read "Statement
(given the extraction statement)". The correction shows nothing false, so the filed hypothesis stays.

Instead, the statements now say what the routes use:

- 5.3: "Of Extract(k) the route uses clause (i) alone, goodness from layers, which that roadmap proves
  over every field."
- 6.2: the same for clauses (i) and (iv).
- Summary bullet: "(only its first clause, goodness from layers, is used)".

The reader can now see that the conclusion needs clause (i) only, as the 12.2 Check listing the uses
already said.

## RT-TwistedBundlesAndHermitianPencilsPartIV~1b/N02 (format note) — applied, with one need removed

- 6.3(ii) route: "Iter(code_R Q, b, code_R B) (6.2)" → "Q is strong of rank j·a (6.2), and
  Iter(code_R Q, b, code_R B) by 4.2(ii), B ⊗ H^s being an iterated extension of b copies of Q ⊗ H^s
  (1.2, API)". §1.2 is added to the `*Needs:*` and Dependencies of 6.3.
- 0.6(c) route: "g^n = 1 and g|_Z = 1 give g|_(Z′) = 1 by (L2) of RankGapsOnThickCrosses §2.8" →
  "Z → Z′ is a homeomorphism, so the inclusion of Z′ in X has its image in Z, and g|_(Z′) = 1 by the
  fourth clause of 0.3".
  - RankGapsOnThickCrosses §2.8 is then no longer used by 0.6. It leaves 0.6's `*Needs:*` line, its
    Dependencies sentence and the list of users in the contract for §2.8.
  - §2.8 stays a need of 2.3 and 7.1, which use (L2) and calmness.

## Small corrections applied (no dispute)

- **~1a/C02 = ~1b/C02.** The Locator of 0.4 now names `br_zero_generic` and says that it stands under
  the class Fld.Generic (FinitelyGeneratedFields/Generic.lean), the generic-point injectivity stated
  in TwistedBundlesAndHermitianPencils §3.1, taken as a hypothesis. It also says that the class is
  closed by Fld.Generic.functionBSD in Assembly/TateSurface.lean. Evidence:
  - OAI26lib Gerbes/GenericClass.lean, extraction lines 18–23: the section variable
    `[Fld.Generic]` and the lemma.
  - FinitelyGeneratedFields/Generic.lean, extraction lines 19–25: the class, for smooth integral
    k-schemes of finite type over an algebraically closed k.
  - Assembly/TateSurface.lean, extraction lines 181–188: the closed term.
  - The Status "proved in the collection's Lean development" therefore stands, as for 2.4.
- **~1a/C03 = ~1b/C03.** Scope and ownership: "and which cites the gerbes and the derived
  classification of AlgebraicModuliForArithmeticGeometry Layer 4" → "and the added section cites
  AlgebraicModuliForArithmeticGeometry §4.20 for gerbes and their classes". Unit F.9's `*Needs:*`
  line cites exactly that section.
- **~1a/C04.** The first Check of 6.3 now reads: "a tuple is approximable with error e ≥ 1 as soon as
  some tuple of the same dimension is approximable with error e − 1, any two tuples of equal dimension
  being 1-near with S = 0 (RankTestsAndBlockApproximation §1.2, Checks, and the nearness rule of
  §1.3)". "Says nothing" became "says little". Over the empty repertoire every approximable tuple has
  dimension 0, as each rule of §1.3 keeps dimension 0.
- **~1b/C04.** In the unit for HeightsRationalPointsAndObstructions §2.30
  (`additions/gm-banded-twisted-modules.md`), two changes:
  - A clause defines a quasi-coherent module on a gerbe over the small étale site: a quasi-coherent
    F(T) on U for each object T over an étale U, with isomorphisms from pullbacks along morphisms,
    compatible with composition.
  - The route replaces "descent along an étale presentation" with étale descent on X from an étale
    cover over which 𝒢 has an object T. There a module of weight w is its value F(T), with the
    automorphisms acting through t ↦ t^w.
- **~1b/C05.** 2.4's `*Needs:*` line and its Dependencies sentence add
  "TwistedBundlesAndHermitianPencilsPartII Conventions (i)", the definition of "trivial along D". It is
  at that roadmap's open head, under "(i) Schemes and line bundles".
- **~1b, question for the author on 7.2.** The closing term is Gabber.functionBSD (OAI26lib,
  Assembly/TateSurface.lean, extraction lines 150–154). It is a theorem with no class binder of its
  own. It applies Gabber.inst to the closed terms EtIntegralBC.functionBSD in universes 0 and 1. Those
  are proved in a file of the collection that I did not open. The Locator of 7.2 now names
  Gabber.functionBSD, as 2.4 and 3.1 name theirs.
- **~1a/N01 = ~1b/N01.** No edit. The ids 2.26 and 2.30 are the next free ones on main, which is the
  id rule for units. The second roadmap to merge renumbers its addition and its citations (below, for
  the maintainer).

## The adversarial pass on what changed

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.6(c), new route | Z = D, Z′ = D_m on a panel; Z = ∅; Z = X | D_m has the space of D, so the inclusion D_m → X has image in D and h^*g = 1 by 0.3. Z = ∅: a homeomorphism ∅ → Z′ forces Z′ = ∅, empty statement. Z = X: Z′ = X and g = 1 (0.3, Checks) | holds; (L2) not needed | route; §2.8 dropped from the needs of 0.6 |
| 5.3, remark on clause (i) | the route step by step | Nakayama, WeightedBlowUps §6.2, (small), (lift), then "good of rank r by clause (i)"; no step uses (ii)–(v) | holds | remark |
| 6.2, remark on (i) and (iv) | both bullets | first bullet: 5.3 (clause (i)), 4.2(ii)–(iii), clause (iv) for the rank a·r; second: the first bullet with (layers); no product (iii) and no extractor (v) | holds | remark |
| 6.3(ii), Iter by 4.2(ii) | node of C_(j,m); ranks | x^m = 0 at every site (4.3). Q ⊗ H^s is suitable (Q strong). B ⊗ H^s is an iterated extension of b copies of Q ⊗ H^s (1.2, API: tensor with a line bundle). Rank of code_R B = b·(j·a) = j·b·a, that of model_i | holds | citation; §1.2 added to needs |
| 6.3, first Check | e = 5, N = 1; the empty repertoire; a repertoire with a template of dimension 1 | t of dim D approximable with error 4 and 1-near u of dim D (S = 0: dim V ≤ 0 + 1·dim V) gives u with error 4 + 1 = 5. Empty repertoire: every rule of §1.3 keeps dimension 0, so only dimension 0 is approximable and the error-5 conclusion is not empty for D > 0. Dimension-1 template: products give every dimension with error 0, so error ≥ 1 holds for every tuple | Check true as reworded; "nothing" was too strong | wording |
| HeightsRationalPointsAndObstructions §2.30 (unit), definition and route | B𝔾_m over X with T the trivial object; the quaternion gerbe on Spec ℝ | B𝔾_m: weight-w modules ↔ quasi-coherent modules on X, units acting by t^w; weight 0 gives descent. ℝ: no object over Spec ℝ, one over Spec ℂ; weight-one modules are ℂ-modules with a descent datum twisted by the cocycle, ranks 2, 4, …, as the Checks of §7.16 say | holds; no étale presentation is used | definition clause; route |
| 0.4, 7.2 Locators | the closed terms | Fld.Generic.functionBSD := instGeneric applied to five closed terms; Gabber.functionBSD := Gabber.inst applied to EtIntegralBC.functionBSD in universes 0 and 1 | as stated | Locators |
| 2.4 Needs | "trivial along D" | defined in TwistedBundlesAndHermitianPencilsPartII Conventions (i) at its open head | resolves | Needs |
| Scope sentence (C03) | EtaleCohomologyFoundations on main | no occurrence of AlgebraicModuliForArithmeticGeometry there; unit F.9's needs cite AlgebraicModuliForArithmeticGeometry §4.20 | new sentence true | wording |
| Summary bullet | as 5.3 | same hypotheses as 5.3, with the same remark | agrees with 5.3 | wording |

No Check or worked example uses an object whose definition changed. The Checks of 0.6 and of 6.3 were
re-evaluated against the new routes, and the 12.2 Check listing the uses of the extraction statement
agrees with the remarks of 5.3 and 6.2.

## Supplier citations changed in this round

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 2.1, 2.3, 2.4, 3.1, 4.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head (0f6964b) | yes: paths, jets X_j, the product path (Checks) | sign added |
| 3.2 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | open head | yes: dilated families, the constant family (Checks) | sign added |
| 7.3, 7.4 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4, 24.1 (7.4 also 24.2) | open head | yes: ample bundle on the total space, travels with deg Δ ≤ κ·e, deformation data, sufficiency with its two clauses | sign added |
| 8.1, 8.2 | TwistedBundlesAndHermitianPencilsPartIII §§20.1–20.4 | open head | yes: ι_j cut out by (π^*t_c)^j, ι_j^*π^*δ = 1, travels at distinct points | sign added |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIII §20.4 | open head | yes: deg Δ ≤ κ·e | sign added |
| 9.2 | TwistedBundlesAndHermitianPencilsPartIII §20.3 | open head | yes | sign added |
| 9.3 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | open head | yes: ν bijective on local rings at the 2d marked points | sign added |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | open head | yes | sign added |
| 2.4 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | open head | yes: line bundles trivial along a closed subscheme | added (C05) |
| 0.6 | RankGapsOnThickCrosses §2.8 | open head | no longer used by 0.6 | removed (N02) |

## Checks

**Elaboration.** `lake env lean packages/TwistedBundlesAndHermitianPencilsPartIV/Suggested.lean`, run
from the content checkout, exits 0 with no message. `Suggested.lean` is unchanged and declares
nothing, so the `#check @name` comparison has nothing to compare. No Tau Ceti module needed building.

**Dependency check:**

    depcheck: 90 roadmaps, 379 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

**Section check:**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartIII (#8113 at 0f6964b); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7)
    sections: 0 finding(s) against 6201a0a4f46a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Part III is now among the heads read.

**Other checks:**

- Signs (`signs … --names ORDER.txt --own TwistedBundlesAndHermitianPencilsPartIV`): 0 problems.
- `sources check`: 0 problems.
- Citation leads (`roadmaps resolve`): the three expected ones.
  - RankTestsAndBlockApproximationPartII §3.1 (F01).
  - EtaleCohomologyFoundations §F.9 and PurityForFlatCohomology §7.16, units this package adds.

No gate failures were listed for this round.

## Sources

No new key, and `needs-references.toml` is not written. I read three files of OAI26lib, all at commit
25d68c0, from the worker's cache under the existing key:

- Gerbes/GenericClass.lean;
- FinitelyGeneratedFields/Generic.lean;
- Assembly/TateSurface.lean.

The `version_note` of OAI26lib in `sources.toml` now lists them.

## For the maintainer

- **F01 is for a person.** The 60 citations of RankTestsAndBlockApproximationPartII stay unsigned on
  the `*Needs:*` lines and in the Dependencies paragraphs. When that roadmap's design is accepted and it
  reaches a content pull request, restore the signs (`RankTestsAndBlockApproximationPartII §3.1`, and
  `§§…` for lists) and check the ids against its accepted numbering. Do this no later than the port.
- **Shared ids (N01).** Other open pull requests and board packages also add SchemeAndStackFoundations
  §2.26 and HeightsRationalPointsAndObstructions §2.30. The second to merge renumbers its addition
  and its citations. Here that is the citations of §2.26 in 1.1, 8.3, Downstream consumers, Scope
  and the contracts, and of §2.30 in 0.5, 7.5, Downstream consumers, Scope and the contracts.
- **No name that other roadmaps cite changed.** Section ids and headings are unchanged. 0.6 no longer
  needs RankGapsOnThickCrosses §2.8; 6.3 newly lists §1.2.

## Beyond the filed text

- The remarks in 5.3, 6.2 and the Summary bullet on the clauses of the extraction statement that the
  routes use.
- The declaration names in the Locators of 0.4 (br_zero_generic, Fld.Generic, Fld.Generic.functionBSD)
  and 7.2 (Gabber.functionBSD).
- The reworded first Check of 6.3.
- In the unit for HeightsRationalPointsAndObstructions §2.30: the clause defining quasi-coherent
  modules on a gerbe over the small étale site, and the étale-descent route.

## Filed text

| filed section | in the roadmap | result |
|---|---|---|
| §1 | 1.2 (`*Needs:*`, Dependencies) | same; Part III citations signed |
| §2 | 2.1, 2.3, 2.4 (`*Needs:*`, Dependencies) | same; Part III citations signed; 2.4 adds TwistedBundlesAndHermitianPencilsPartII Conventions (i), which the filed "Owned elsewhere" names (Part II Conventions (i)) |
| §3 | 3.1, 3.2 (`*Needs:*`, Dependencies) | same; Part III citations signed |
| §4 | 4.3 (`*Needs:*`, Dependencies) | same; Part III citation signed |
| §5 | 5.3 | same statement, filed hypothesis "given the extraction statement" kept; a sentence says which clause the route uses |
| §6 | 6.2, 6.3 | same statements; 6.2 gains the sentence on clauses (i) and (iv); 6.3(ii) route cites 4.2(ii) for Iter, and its first Check is reworded |
| §7 | 7.2 (Locator), 7.3, 7.4 (`*Needs:*`), unit HeightsRationalPointsAndObstructions §2.30 (the filed §7 Needs addition) | same; the unit's statement is unchanged, with a defining clause and the route reworded |
| §8 | 8.1, 8.2, 8.4 (`*Needs:*`, Dependencies) | same; Part III citations signed |
| §9 | 9.2, 9.3 (`*Needs:*`, Dependencies) | same; Part III citations signed |
| §12 | 12.1 (`*Needs:*`, Dependencies) | same; Part III citations signed |
| Part I §6, carried as Layer 0 | 0.4 (Locator), 0.6(c) (route, `*Needs:*`) | same statements; Locator names the declaration and its class; the route of 0.6(c) uses 0.3 |
