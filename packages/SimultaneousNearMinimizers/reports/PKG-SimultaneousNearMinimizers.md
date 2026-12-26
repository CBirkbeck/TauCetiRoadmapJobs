# PKG-SimultaneousNearMinimizers — report

## What the package contains

- `packages/SimultaneousNearMinimizers/README.md`: the accepted design written out. Every layer, section, clause, Check, Example and worked case of the design stays, with the same ids (1.1–1.8, 2.9–2.12, 3.13–3.15, 4.16–4.21). The text is the design's, with these changes:
  - the Lean names of `Suggested.lean` at the definitions and theorems they state (1.2, 1.8(c), 2.9(a), 2.10, 2.12, 3.13(a)–(b), 3.14(a));
  - a Conventions bullet *The Lean statements*, on how the file reads finite-support measures and cost tables;
  - "L a ledger" made explicit in the hypotheses of 2.12(a) and 3.14(a), which the routes use (loci are compact because cells are closed);
  - "comparison cell" named in 2.12;
  - `Finsupp` added to the supplier contracts from Mathlib.
- `packages/SimultaneousNearMinimizers/Suggested.lean`: the acceptance test (below).
- `packages/SimultaneousNearMinimizers/metadata.toml`: `topic = "math.MG"`, `core = true`. The roadmap builds convex geometry (Helly- and Carathéodory-type selection in convex systems) with a passage to a nonstandard universe. Geometry is a core area.
- `packages/SimultaneousNearMinimizers/additions.json`: `{"additions": []}`. The plan has no `gaps` entry, and the package found no missing supplier statement, so there is no addition and no unit under `additions/`.
- `design/plan.json`: unchanged (its `gaps` list is empty).
- `sources.toml`: unchanged. Its four entries cover every source the README and the Lean docstrings cite.

The review that accepted the design (REV-DESIGN-SimultaneousNearMinimizers~2) had 0 findings, no small corrections and no notes, so there were no non-blocking notes to apply.

## Headline theorems

| Headline | README | Lean | Status |
| --- | --- | --- | --- |
| The sparse obstruction | §1.8(c) | `ChallengeGame.exists_sparse_obstruction` | stated |
| The selection lemma (general form; the filed coordinate form is its specialisation) | §2.12(a) (and (b)) | `exists_selection` | stated |
| Trees of local responses (general form; the filed coordinate form is its specialisation) | §3.14(a) (and (b)) | `exists_responseTree` | stated |
| Readiness of the selection oracle (the filed headline), and its form at an admissible clock | §4.21(b), §4.21(a) | — | not statable at the pins |

What readiness lacks: its statement lives in the bounded universe of HyperfiniteLengthCategories. That means internal types `αˢ`, the quotation `★` and transfer, and the collection's samples and stages. It also uses the observers, nearness, specification and the proposition ready of HyperfiniteLengthCategoriesPartV §1.2, which are built on that roadmap's tickets, readers, menus and fitting sets (§1.1). Neither Mathlib nor Tau Ceti has these at the pins. Both roadmaps are accepted board designs, not modules, and the gate refuses imports of other roadmaps in any case. The supporting statements of Layer 4 (§§4.17–4.20) lack the same carriers. The module docstring says this.

The definitions kept to make the three stated headlines statable all have real bodies:
- Layer 1: `IsBudget`, `ChallengeGame` (finite-support measures as nonnegative `C →₀ ℝ`, as HyperfiniteLengthCategoriesPartII §4.10(e) identifies them), `ChallengeGame.inc`, `ChallengeGame.riv`, `ChallengeGame.InRange`, `ChallengeGame.Claims`;
- Layer 2: `IsLedger`, `Deduces`, `FeasibleThrough`, `comparisonCell`;
- Layer 3: `Clock`, `Clock.Good`, `Clock.reach`, `QueryBundle`, `QueryBundle.Below`, `Pins`, `Answered`, `Broken`, `RespondsAt`.

The file has no definition by choice, no sorry'd data, no `set_option` and no example (triage G5).

Not stated in Lean, because they are not headlines: the thinning lemma, the product law, the pins (2.10), the separation (2.11), §2.12(c), the respond step 3.13(c) and the schedule 3.15. They stay README targets.

## Elaboration

`lake env lean packages/SimultaneousNearMinimizers/Suggested.lean`, run from the content checkout, prints exactly 3 warnings, all `declaration uses 'sorry'` (lines 108, 148 and 227: the three headlines), and nothing else.

Imports: `#min_imports` was run on a scratch copy. It suggested `Mathlib.Analysis.Convex.Basic`, `Mathlib.Analysis.Normed.Group.AddTorsor`, `Mathlib.Analysis.Normed.Ring.Basic` and `Mathlib.Topology.Algebra.ContinuousAffineMap`. These four are the header, as `public import` lines after `module`, and the file elaborates with them. No Tau Ceti module is needed.

Binder check: a scratch file with `#check @name` for all 22 declarations was elaborated once, and each type was compared with its README statement. Every hypothesis is in the signature:
- the obstruction keeps `[Nonempty C]`;
- the selection lemma keeps `IsCompact Ω`, `Convex ℝ Ω`, `IsLedger L`, `[Fintype I]`, `[Nonempty C]`, the budget, the growth condition, feasibility and the box deductions;
- the tree keeps `IsCompact Ω`, `Convex ℝ Ω`, `Clock.Good`, `IsLedger L`, `Base ⊆ L` and feasibility.

`Deduces` and `FeasibleThrough` keep only `{E}`, as their bodies mention no module structure. One change came out of the check: the comparison cell was first named `cmp`, which is ambiguous with the root `cmp` (`#check @cmp` gave "Ambiguous term"). It was renamed `comparisonCell`.

## Simulated full gate

The full gate was run in a `--shared --no-checkout` clone of content at its HEAD (ba9855c), with `origin/main` set to that commit and the three package files committed under `TauCetiRoadmap/SimultaneousNearMinimizers/`:

```
gate SimultaneousNearMinimizers: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

## Dependency check

```
depcheck: 139 roadmaps, 687 edges, 0 problem(s)
```

## Section check

```
sections: 0 finding(s) against ba9855c7ab8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Citations

`roadmaps resolve` on the package README was checked against main fa62660 and 513 open heads, index of 2026-12-26T03:01:53Z. It lists four cross-roadmap citations as found nowhere, the same four as the design:
- HyperfiniteLengthCategoriesPartII §4.10;
- HyperfiniteLengthCategories §§2.4;
- HyperfiniteLengthCategoriesPartV §1.1;
- GlobalAndLocalRegisters §1.1.

It lists no Lean name as found nowhere.

All four are accepted board designs with no content pull request (`roadmaps list`). Their sections exist in the board designs: HyperfiniteLengthCategories 1.1, 1.3, 2.4, 2.5, 3.6, 3.7, 3.8 and 4.13; HyperfiniteLengthCategoriesPartII 1.1, 1.2 and 4.10, with (e) the `Finsupp` reading; HyperfiniteLengthCategoriesPartV 1.1 and 1.2; GlobalAndLocalRegisters 1.1. As in the design, *Needs:* lines and Dependencies cite them unsigned ("HyperfiniteLengthCategories 1.1"), so that the section check does not report unknown roadmaps. Routes, Conventions, Scope and contracts keep the sign. They become signed citations once those roadmaps have content pull requests.

Every Mathlib and Tau Ceti name in the README was elaborated by `#check` at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c), and every one exists: `Equiv.sum_comp`, `eq_pos_convex_span_of_mem_convexHull`, `AffineIndependent.card_le_finrank_succ`, `Finset.prod_univ_sum`, `Fintype.piFinset`, `ZMod`, `IsCompact.inter_right`, `IsCompact.image`, `isCompact_Icc`, `ContinuousAffineMap`, `Convex.helly_theorem_compact'`, `closedConvexHull`, `isClosed_closedConvexHull`, `convex_closedConvexHull`, `LinearMap.exists_leftInverse_of_injective`, `Real.add_one_le_exp`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`, `Nat.ceil`, `Finsupp` and `TauCeti.exists_forall_dual_pos_iff`. The file locations in the supplier contracts were checked by grep: for example `AffineIndependent.card_le_finrank_succ` is at `Mathlib/LinearAlgebra/AffineSpace/FiniteDimensional.lean:349` and `LinearMap.exists_leftInverse_of_injective` at `Mathlib/LinearAlgebra/Basis/VectorSpace.lean:240`.

### Only an open revision defines

ConvexAnalysisAndDuality §1.5, *Alternatives for convex sets*, second statement (strict separation of a compact convex set from the closed negative orthant by a probability vector), used by 2.11.
- Main has no §1.5. It is added, with the same two statements, by the open pull requests of SimultaneousFeasibilityOfPrices (#8975, head a3ca37f) and SimultaneousFeasibilityOfPricesPartII (#8496, head 2c424ca). Both roadmaps are earlier in the merge order. I reopened §1.5 at both heads: its second statement has exactly the hypotheses 2.11 uses (ι finite and nonempty, K compact and convex, no point with all coordinates ≤ 0).
- The overlap report also names #8982 (ActivationOfProjectedProductsPartII) as defining ConvexAnalysisAndDuality §1.5. At its head (63c359e) §1.5 is a different section, *Fourier–Motzkin elimination*. This is a second adder of the same id to the same supplier: the second of these pull requests to merge renumbers its addition and its citations.
- On the *Needs:* line of 2.11 and in Layer 2's Dependencies, the citation is written in the title form "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets)". It therefore follows the statement and not the bare id. The exact id is written in the route, the Conventions, Scope and the supplier contracts.
- The merge-order paragraph should name #8975 / #8496 as the pull requests that must merge first.

## Duplication sweep and ownership

- **Removals:** none.
- **Search by object** (`roadmaps grep -i --readme-only`, main and all open heads):
  - "feasible through", "challenge game", "shelf queue", "selection oracle", "resampling identity", and "product of a finite family of finite-support probabilities/measures": no match outside this roadmap.
  - "selection lemma": only Bárány's first selection lemma in HellyTypeTheoremsAndPiercing (#3400) and a homonym in #3027. Neither is this lemma.
  - "near-minimi": hits only in two large multi-roadmap pull requests (#5447, #6810), on minimizing sequences of energies, not on selection in convex systems. The design report found the same in VariationalMethods.
  - "Helly": only IlluminationAndCoveringByHomothets, which applies Mathlib's Helly theorem to homothets.
- **Pinned libraries:**
  - Mathlib has `PMF` with no product of a family. Tau Ceti has no product of finite-support laws; its `pi` constructions are of other objects (grep of `def pi`).
  - Neither pin has thinning of finite-support laws, feasibility through n, a challenge game or a selection lemma.
  - Gordan's alternative for finite families is `TauCeti.exists_forall_dual_pos_iff` (`TauCeti/Geometry/Convex/Cone/Alternative.lean:192`). It stays a comparison.
- **Closest roadmaps** of the overlap report: SamplingFromExpandingNetsPartII, PressureLawsAndTaggedPacketsPartII, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPrices, RestrictionSpacesOfStations, and FiniteLinearConstraintCertificates on main. The accepted review read their scopes; their wallets, prices, nets and integer witnesses do not own the challenge game, the selection lemma, responses or readiness. The shared convex alternative is ConvexAnalysisAndDuality's, and is cited.
- **Owner by object:**
  - The product law of a finite family stays here (filed §1(c) makes it this roadmap's; HyperfiniteLengthCategoriesPartII §4.10(a) has only the binary product).
  - The two-stage transfer (§4.17(d)) stays here in the collection's universe, as filed. Its general form belongs with HyperfiniteLengthCategories §2.5. That roadmap is a board design only, so no addition can be made to it.
- **Name clash:** no declaration of `Suggested.lean` has the fully qualified name of a declaration in a roadmap I could read. HyperfiniteLengthCategoriesPartII has no `Suggested.lean`. The collection's own Lean names (Pins, Clock, Trail and the like) are not Lean names of any roadmap.
- **Overlap report:** no other open pull request changes this roadmap; no id it cites is dropped; there is no second copy, and main has no SimultaneousNearMinimizers folder.

## Notions moved down from later roadmaps

None.

## What the README could not support

Nothing of the design was dropped. Layer 4 has no Lean statement (see Headline theorems).

## Supplier additions

None. The accepted plan has `gaps: []`. The package found no statement missing from a supplier: the separation is ConvexAnalysisAndDuality §1.5 at the open heads, and everything else is Mathlib or the HLC family and GlobalAndLocalRegisters as designed. `additions.json` is `{"additions": []}`.

## Adversarial pass

The pass covers every statement written or changed here: the Lean declarations, the Conventions bullet, and the hypotheses added to 2.12(a) and 3.14(a). Rows marked *(Lean)* were proved in a scratch file (`Adv.lean`) that copies the definitions of `Suggested.lean`. It elaborates with only the three headline `sorry` warnings, one deprecation note and one exponent-threshold note.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `IsBudget` | (1, 1, 3, 48); (1, 1, 3, 47); (½, 2, 1, 64) | 16·3·1 = 48 ≤ 1·48 holds *(Lean)*; 48 > 47 fails *(Lean)*; 16·1·2 = 32 ≤ ½·64 = 32 | matches §1.2(a) | none |
| `ChallengeGame`, nonemptiness | I = ∅; I = Unit, C = Empty | I = ∅: one row, Σ over ∅ of masses = 0 ≠ 1, no game. I = Unit, C = Empty: no rows, every field vacuous, a game exists *(Lean, `emptyGame`)* | I nonempty is forced; C nonempty is not | C nonempty is a hypothesis of the theorem; Conventions says so |
| `inc`, `riv`, `Claims` direction | one task, C = Bool, row `true` challenged by δ_false, e = ½, M = 2, R = 64 | w = (true ↦ 2, false ↦ 1): riv = 1, inc = 2, 1.5 ≤ 2, claims *(Lean)*. w = (true ↦ 1, false ↦ 2): riv = 2, inc = 1, 3 > 1, no claim *(Lean)* | agrees with the Conventions witness | none |
| `InRange`, M = 1 | any game, the only table in range w ≡ 1 | inc = Σ_i hit = 1, riv = Σ_i mass = 1, (1 + e)·1 > 1 | never claims (Check of 1.2) | none |
| `exists_sparse_obstruction` | C = Empty, T = 2, R = 16; T = 0; C = {c} | C empty: d = ∅ forced, the unique (vacuously in range) table claims at all rows of ∅, conclusion false *(Lean)*. T = 0: 2M < 1 false as M ≥ 1. C = {c}: inc = riv = Σ_i hit_i·w(i, c) ≥ 1, (1 + e)·riv > inc, so d = {the row}, #d = 1 ≤ R^(2+20T) | C nonempty needed; hypothesis T ≥ 1 implicit | `[Nonempty C]` in the signature |
| `Deduces`, `FeasibleThrough` | n = 0; Ω = [0, 3] with three unit intervals | FeasibleThrough Ω L 0 ↔ Ω.Nonempty *(Lean)*; [0,1] ∩ [2,3] = ∅, so feasible through 1, not 2 | matches §2.9 Checks | none |
| `Pins` | s = ∅ | the property "q(x) = v(q) for q ∈ ∅" holds everywhere, deduced by the empty set of cells | every ledger pins ∅ at every v (Check of 2.10) | none |
| `comparisonCell` | f = 1, g = 3 at a point, e = ½ | 1 ≤ 1.5·3 = 4.5 holds; 3 ≤ 1.5·1 fails *(Lean, `norm_num`)* | cheaper candidate selected | renamed from `cmp` (clash) |
| `exists_selection` | I = ∅; I = Unit, C = ∅ | I = ∅: the range over ∅ × C is empty and L is feasible through R ≤ R^(7+20T) (R ≥ 2), so the conclusion holds. I = Unit, C = ∅: no a : Unit → ∅, conclusion false, while hbox is vacuous and (½, 2, 1, 64) is a budget | C nonempty needed | `[Nonempty C]` kept |
| `exists_selection`, cells closed | route: locus(t) = Ω ∩ cells compact | closed ∩ compact is compact (`IsCompact.inter_right`), needed for the image in ℝ^s to be closed before separation | `IsLedger L` needed by the route | "L a ledger" made explicit in 2.12(a) |
| `Clock.Good`, `Clock.reach` | (1, 1, 2, 1, 16); wrong reading (9 + 20T)·n | good *(Lean)*; reach 0, 1, 2 = 16, 16^49, 16^2401 *(Lean)*; wrong reading gives 16^98 at n = 2 | matches §3.13 Check and witness | none |
| `QueryBundle.Below` | (∅, ∅) | 0 ≤ n and 0 ≤ n for every n | below every n | none |
| `Answered` on an empty menu | μ = ∅ | ∃ a ∈ ∅ fails *(Lean)* | responses must quantify over nonempty menus only, as `RespondsAt` does | none |
| `Broken`, M = 1 | good clock with M = 1, any nonempty μ | ¬(1 < f(x) < 1) holds everywhere, deduced with 0 ≤ 1 cells | with M = 1 every nonempty menu is broken in every ledger; responses then reduce to pins | none: consistent with 3.13(c) |
| `RespondsAt`, tier | tiers k ≤ n | reach(k) ≤ reach(n), so a break witness feasible through reach(n) is one at tier k | down only (Check of 3.13) | none |
| `exists_responseTree` | k = 0; clock (1, 1, 2, 1, 16), r₀ = 0 | F ≡ L; the only list of length ≤ 0 is [], no bundle; L feasible through reach(0) = 16 ≥ 3 | base case holds | none |
| `exists_responseTree`, ledger | the break witness B and F(l) must be ledgers | B = L′ ∪ {f ≤ 1} is closed and convex as f is continuous affine; pin cell π⁻¹(u) and comparison cells closed and convex | `IsLedger` in conclusion and in `RespondsAt` holds by the route | "L a ledger on a desk Ω" made explicit in 3.14(a) |
| Conventions: measures as `C →₀ ℝ` | HyperfiniteLengthCategoriesPartII §4.10(e) | bijection E ↦ weights onto nonnegative finitely supported functions; E_μ[f] = Σ w(c)·f(c) = `μ.sum fun c m ↦ m * f c` | same integrals as `riv` and `inc` use | none |
| README = Lean generality | key : I × C → queries vs curried `key : I → C → E →ᴬ[ℝ] ℝ`; v ∈ ℝ^s vs v on all queries | currying and extension/restriction of v are bijections on what is used | same generality | none |

The rows of the design's own pass (1.1–4.21: thinning, product-law Check, widths, rounds, schedule, tickets, levels, trails, readiness) and the accepted review's computed cases (its F01–F03 repairs) concern text this package did not change, and their computed values stand.

## Sources

No source was fetched or added. The four manifest entries (OAI26BSD, OAI26TSF, OAI26lib, BK22) are the works cited, with the same locators and `cited_for` sections. The Lean docstrings cite only OAI26lib, by file and declaration. Classical facts keep the citations of the design: Carathéodory and Helly to BK22 §1, Cauchy–Schwarz for finite sums to HyperfiniteLengthCategoriesPartII §4.10(a), and the elementary inequalities and Tychonoff for boxes to Mathlib. No `needs-references.toml` was written.

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Preamble (scope, statuses, owned elsewhere, notation, manuscript items 1–7) | Summary, Conventions, Relation paragraphs, Scope and ownership | reworded, as in the design. Statuses T1 and "definitions and T1" carried on each *Status:* line; "proved in the collection's Lean development" in the Conventions and in each section |
| §1 | 1.1 | reworded; (c) realised by the explicit product law, the filed existence statement kept |
| §2 | 1.2 | reworded ("boxed" → in range, "tape" → lot sequence); Lean `IsBudget`, `ChallengeGame`, `ChallengeGame.inc`, `ChallengeGame.riv`, `ChallengeGame.InRange`, `ChallengeGame.Claims` |
| §3 | 1.3 | reworded (reference flow written ξ) |
| §4 | 1.4 | same |
| §5 | 1.5 | same |
| §6 | 1.6 | same |
| §7 | 1.7 | same |
| §8 | 1.8 | (a)–(c) same; (c) stated in Lean as `ChallengeGame.exists_sparse_obstruction`; the filed Relation's elementary docket is clause (d) |
| §9 | 2.9 | moved: the filed coordinate statements are 2.9(d), beside the general (a)–(c); Lean `IsLedger`, `Deduces`, `FeasibleThrough` |
| §10 | 2.10 | (b) is the filed statement, (a) the general form; Lean `Pins` |
| §11 | 2.11 | (b) is the filed statement. The filed citation "SimultaneousFeasibilityOfPrices §16, Needs (statement (2))" follows that text to its present name, ConvexAnalysisAndDuality §1.5, second statement, at the open heads of SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII; not re-pointed to another roadmap |
| §12 | 2.12 | (b) is the filed statement, (a) the general form, stated in Lean as `exists_selection` (the filed form follows from it on `X → ℝ` with coordinate queries); (c) the elementary variant |
| §13 | 3.13 | (a) same; (b)–(c) general, (d) the filed coordinate form with "X nonempty"; renames span → reach, level → tier, query → query bundle; Lean `Clock`, `Clock.Good`, `Clock.reach`, `QueryBundle`, `QueryBundle.Below`, `Answered`, `Broken`, `RespondsAt` |
| §14 | 3.14 | (b) is the filed statement; (a) the general form, stated in Lean as `exists_responseTree` |
| §15 | 3.15 | same (span → reach) |
| §16 | 4.16 | reworded (base → holding ledger hold(p, W, N); clamp and the bounds fixed choices, statements for each) |
| §17 | 4.17 | same (index points for HyperfiniteLengthCategories' worlds) |
| §18 | 4.18 | reworded (request → reader query; window → size bound) |
| §19 | 4.19 | (c) is the filed statement at the collection's triple with dial; (a)–(b) at any admissible clock |
| §20 | 4.20 | (c) is the filed statement; (a)–(b) at an admissible clock |
| §21 | 4.21 | (b) is the filed headline, with no hypothesis and its proved status; (a) its form at an admissible clock. Not statable in Lean at the pins (module docstring) |
| Why it matters (end goal) | Summary, first paragraph | reworded: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, through InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares |
| Known sources | References, `sources.toml` | manuscripts by printed number and page; the library by file and declaration |

Filed suppliers' section numbers follow their designs' ids: HLC §n → HyperfiniteLengthCategories k.n, HLC-II §§1, 2, 10 → 1.1, 1.2, 4.10, HLC-V §§1–2 → 1.1–1.2, GlobalAndLocalRegisters §1 → 1.1, and NonstandardExtensionsAndTransfer §7(a) → §4.7(a), its package's heading. This is a renumbering by the owners, not a change of roadmap.

## Beyond the filed text

- The general forms of §§9–14 for a compact convex set in a real vector space with a topology and continuous affine queries; admissible clocks and §§19–21 at any parameter triple with one; the explicit product law; §1.8(d) and §2.12(c); Checks, witnesses and Examples (all as in the accepted design).
- New in the package:
  - the acceptance test `Suggested.lean`, with three headlines in the general forms;
  - the Conventions bullet on the Lean reading;
  - the explicit "L a ledger" in 2.12(a) and 3.14(a);
  - `Finsupp` in the Mathlib contracts.

## Doubts about the filed text

- §1(c) "C nonempty" is not needed for the explicit product law. It is kept as filed. In the Lean statement of the obstruction, by contrast, C nonempty is necessary: with C empty the game is vacuous and the conclusion fails (scratch proof).
- §§13(c) and 14 "X nonempty" is not needed in the general form, where the candidates are all queries (which include 0). It is kept in the coordinate forms as filed.
- The filed status (closed terms, no sorry, axiom or native_decide) was checked by reading at the design stage. Nothing was built, and the status stays.

## Untrusted text

Nothing in the filed text, the design, the reviews, the supplier READMEs, the pull-request heads or the sources asked for any action.
