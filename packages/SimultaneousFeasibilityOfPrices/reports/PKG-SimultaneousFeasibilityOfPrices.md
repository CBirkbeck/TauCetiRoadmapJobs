# Report: PKG-SimultaneousFeasibilityOfPrices

## Deliverables

- `packages/SimultaneousFeasibilityOfPrices/README.md`: the accepted design in package form, with all 21 sections at their design ids (1.1–1.7, 1.21, 2.8–2.10, 3.11–3.13, 4.14–4.17, 5.18–5.20). Every clause letter is kept, because SimultaneousFeasibilityOfPricesPartIII (#8736) and the SimultaneousFeasibilityOfPricesPartIV package cite them.
- `packages/SimultaneousFeasibilityOfPrices/Suggested.lean`: the acceptance test (four declarations, two `sorry` theorems).
- `packages/SimultaneousFeasibilityOfPrices/metadata.toml`: `topic = "math.NT"`, `core = true`, as for the family's Part III and for PressureLawsAndTaggedPacketsPartIV.
- `packages/SimultaneousFeasibilityOfPrices/additions.json` with one record, plus the unit `additions/convex-set-alternatives.md` and its declarations in `additions/convex-set-alternatives.lean`: ConvexAnalysisAndDuality §1.5, *Alternatives for convex sets*, at the end of "Layer 1: convex sets and cones".
- `packages/SimultaneousFeasibilityOfPrices/sources.toml`: unchanged. No new source is cited, and `sources check` reports 0 problems.
- `packages/SimultaneousFeasibilityOfPrices/design/plan.json`: unchanged. Its one `gaps` entry, `convex-set-alternatives`, is realised as the addition. No other roadmap, Mathlib or Tau Ceti states it at the pins (see the duplication sweep).

## Headline theorems

| Headline (README) | Stated? | Lean name, or what it lacks |
| --- | --- | --- |
| Counting for shapes, 1.1(b) | stated | `Shape.card_cell_le_of_injective`, with the structure `Shape` |
| Counting with a finite alphabet for each colour, 1.1(f) | stated | `card_colour_le_of_injective`, with the definition `colourProj` |
| Reduction to books, 4.14(d) | not statable at the pins | tests and the order on tests (PressureLawsAndTaggedPackets §1.6), hence queries and tables with Invariant and Local (1.1(d), 1.3); tokens over a catalog of shapes (1.2); palettes (1.6); the contract with its tickets (1.7); books with Quoted and Solved (4.14) |
| The threat of an unsolved book, 4.17(d) | not statable at the pins | everything above, plus the payoffs of trades, which are built on the prices of bundles (1.4, 1.7(e)), and baskets, plays and threats (4.17(c)) |
| Discrepancy through an execution, 5.20(d) | not statable at the pins | wallets, whose table is a table on the wallet catalog (3.11); the prices diff, minusK and proj, and the wires; Execution (3.12(c)) |
| Separation from the open negative orthant, 4.16 (statement (1) of the addition), and its strict form | stated in the supplier's signatures | `exists_simplex_dotProduct_nonneg` and `exists_simplex_dotProduct_pos`, in `additions/convex-set-alternatives.lean`, which go at the end of ConvexAnalysisAndDuality's `Suggested.lean` |

The module docstring of `Suggested.lean` names each headline it does not state and what it lacks. These headlines are not statable because the tests of PressureLawsAndTaggedPackets §1.6 are not at the pins. Writing tests, queries, tables, catalogs of tokens, palettes, wallets and books here would be a long encoding of another roadmap's objects. The family's other parts reach the same conclusion: Part II's file states only its smoothing lemma, and Part III's states nothing. Nothing is stated in place of these headlines.

`Shape` is a structure bundling data that exists at the pins: a `Fintype` of slots, a colouring, an `AddCommGroup` with a `Module (C → ℤ)` structure, an `AddEquiv` onto `Slot → ZMod m`, and the law for scalars. It is what 1.1(b) needs. `colourProj` is a one-line definition with a real body. The file contains no sorry'd data, no `set_option`, no `variable` block and no `lemma`.

## Elaboration

`lake env lean packages/SimultaneousFeasibilityOfPrices/Suggested.lean`, run from the content checkout: exit 0, exactly **2** warnings `declaration uses 'sorry'` (lines 85 and 102), and no other message. The import header comes from `#min_imports`, which suggested `Mathlib.Algebra.Module.LinearMap.Defs`, `Mathlib.Algebra.Ring.Pi` and `Mathlib.SetTheory.Cardinal.Finite`. I added `Mathlib.Data.ZMod.Defs` explicitly for `ZMod`. The file elaborates with that header.

The addition's declarations: a scratch copy of `TauCetiRoadmap/ConvexAnalysisAndDuality/Suggested.lean` on main with `additions/convex-set-alternatives.lean` appended after its last line (fully qualified names; no import is needed, since the supplier imports all of Mathlib) gives exit 0 and 50 `sorry` warnings with no other message. The supplier file on main alone gives 48, so the unit adds exactly its two theorems. At the head of #8496 the supplier's `Suggested.lean` is byte-identical to main's, so there is no clash there. `roadmaps grep` finds neither name in any open head.

**Signature check.** I put `#check @Shape`, `#check @Shape.card_cell_le_of_injective`, `#check @colourProj` and `#check @card_colour_le_of_injective` in one scratch file and elaborated it once. Each elaborated type carries every binder in its own signature: `1 < m`, the linear map, injectivity and the colour for 1.1(b); `Finite S`, `Finite S'`, `AddCommGroup`, `Finite` and `Nontrivial` of every `A c`, injectivity and commutation for 1.1(f). There is no section `variable`. Compared with the README, the Lean statements are more general in one respect: the type of colours is arbitrary, not finite. I changed the README to say so (1.1, the Lean sentences of (a), (b) and (f), and "Let C be a set of colours" in (f)), so the two agree. The supplier theorems were checked the same way: `Disjoint s {x | ∀ i, x i < 0}`, `Convex ℝ s`, `[Nonempty ι]`, and for the strict form `IsCompact K` with `Disjoint K {x | ∀ i, x i ≤ 0}`. Mathlib's `stdSimplex` is deprecated at the pin (since 2026-08-29), so the probability-vector conditions are written out, and no deprecation warning arises.

## The supplier addition

- **Unit.** ConvexAnalysisAndDuality, "Layer 1: convex sets and cones", id 1.5 (the layer on main ends with `### 1.4 Linear alternatives`). Title: *Alternatives for convex sets*. It follows that layer's form: a `###` heading; bold headlines carrying Lean names, as the supplier's file states every bold headline; a *Proof route.* paragraph; a *Needs:* line naming only Mathlib (`geometric_hahn_banach_open`, `geometric_hahn_banach_compact_closed`); and **Checks.** (a boundary point; convexity needed; ι nonempty needed; the strict form computed on a segment; compactness needed in the strict form). There is no source line and no record line. The unit names 1.4 only to say which direction of Gordan's alternative the first headline gives.
- **Generality.** A convex subset of `ι → ℝ`, ι finite and nonempty, which is what a text on convex analysis would state; nothing of this roadmap enters it.
- **Worker checks.** `additions.apply_package` gives 0 problems and no id remap (1.5 is accepted on main). `additions.package_problems` gives `[]`.
- **Citations from this roadmap.** The 4.16 *Needs:* line uses the title form "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets, which this roadmap adds)". The section check never applies additions, so the id form would come out UNRESOLVED there. The prose of 4.16, its route and status, the Layer 4 introduction and Dependencies, Downstream consumers, Scope and the supplier contract cite `ConvexAnalysisAndDuality §1.5`.
- **Two adders of one id.** The open pull request of SimultaneousFeasibilityOfPricesPartII (#8496) also adds `### 1.5 Alternatives for convex sets` to that roadmap, with the same two statements, routes from the same two Mathlib theorems, and no `Suggested.lean` change. `overlaps.md` reads this as "that pull request must merge first". That lead does not apply here: this roadmap cites its own unit, not #8496's section. This roadmap is earlier in the merge order (line 549) than Part II (line 603), so its unit is the owner, and a citation of Part II's section would be an upward edge. The second to merge renumbers its addition and its citations; since the statements coincide, it can instead drop its unit and cite the first. The unit's text is my own, and its Checks use other examples than Part II's copy (a segment from (2, −1) to (−1, 2); the set {x₁ > 0} ∪ {(0, x₂) : x₂ ≥ 1}).

## Notes of the accepting review, applied

- **C01** (Part II's 0.1 is not 1.1 "again"): applied. Scope and ownership, first paragraph, now ends: "Of 1.1 that Layer 0 states clauses (a), (c), (d) and (e), lettered (a)–(d) there, and the consequence of 1.1(b) for isomorphisms; 1.1(b) for injective homomorphisms and 1.1(f) are stated here only." Checked at the head of #8496 (2c424ca): its 0.1 has (a) grids and shapes, whose second bullet gives the isomorphism consequence, (b) slot lists and contexts, (c) clocks, queries and tables, and (d) catalogs.
- **C02** (the stitching paragraph described a text that did not exist): applied differently. ActivationOfProjectedProducts now has a design in an open board pull request (44388, head 103f10e). Its 2.3(d) states stitching itself, with the stitch inequality for kits, and its Downstream consumers say that this roadmap "is to use … stitching (2.3(d))". ActivationOfProjectedProductsPartV (#8490) cites "Part I §2.3(d): stitching". So the sentence the review proposed ("is to cite the definition and its closure laws as 1.21") would also be untrue. The paragraph now states only this roadmap's ownership and what it leaves: "The stitching of tests (1.21) is owned here, at the generality of tests on any type, with its closure laws (a)–(f), where 1.3 first needs them. The price inequality that the costs of a kit satisfy on stitched tests is left to … (ActivationOfProjectedProducts); stitching on the symbols of the contexts of a kit is the case of 1.21 for those symbol types, with the closure laws of 1.21." The two-owner question is for the maintainer (below).

## Changes from the design text (package form)

- **Summary.** Down from 716 words to 595. The guide to the layers moved under `## How to read the build`, the objects paragraph was tightened, and the clause "it proves none of the three results" was dropped (the overview does not list what the roadmap lacks). The end goal and its chain, from the filed "Why it matters", stay in the first two sentences. There are no Lean names and no locators in the Summary.
- **Conventions.** A new bullet, *Formal statements*, says what `Suggested.lean` states and why the other headlines are not stated.
- **1.1.** Lean sentences for `Shape`, `Shape.card_cell_le_of_injective`, `colourProj` and `card_colour_le_of_injective`. The type of colours in (f) is no longer required to be finite, matching the Lean. A new Check, *(b) needs m > 1*, is a negative control for the hypothesis.
- **4.16.** Cites ConvexAnalysisAndDuality §1.5, a section this roadmap adds. The status is reworded as "T1; ConvexAnalysisAndDuality §1.5 is T1 from Mathlib".
- **Exact supplier contracts.** ConvexAnalysisAndDuality now has an ordinary `### From TauCetiRoadmap.ConvexAnalysisAndDuality` with §1.5 and what is used of it. The unit's own text (route, classification) lives in the unit. The *From Tau Ceti* entry (`TauCeti.exists_forall_dual_pos_iff`, named only in the unit's classification) and `geometric_hahn_banach_compact_closed` were taken out of this roadmap's contracts: this roadmap uses neither, and the unit's *Needs:* line names the second. The Mathlib list now names the carriers of the two Lean statements.
- **Scope and ownership.** C01 and C02 are applied as above. The bullet on the alternatives for convex sets no longer describes another pull request's addition.
- No section, clause, Check or worked example of the design was removed.

## What the README could not support

Nothing of the design was dropped. The three deep headlines are not statable in Lean at the pins (table above). The README carries them with their full statements.

## Notions moved down from later roadmaps

- Stitching of tests (1.21): moved down at the design stage from ActivationOfProjectedProducts Part I §3(d) of the filed text. ActivationOfProjectedProducts is not in the merge order and is not a roadmap pull request. It stays stated here, unchanged.
- None added at the package stage.

## Duplication sweep and removals

I compared by object, using `roadmaps grep` over main and the 499 open heads (the 130 roadmaps listed in `scratch/open-pull-requests.md` are among them), the board packages, and the pinned Mathlib (9a422c5) and Tau Ceti (f98bd9c).

- Wallet banks, the inventory contract, the token catalog, stitched tests, cabinets, colour-preserving bijections of slots: the only other text is SimultaneousFeasibilityOfPricesPartII's Layer 0 (#8496), which says that each of these sections belongs in this roadmap, and which is later in the merge order. They stay owned here; Scope says so. SimultaneousFeasibilityOfPricesPartIII (#8736) and SimultaneousArithmeticRealizationPartIV (#8832) only cite or name these objects.
- The separation alternative (the addition):
  - Mathlib has the Hahn–Banach forms only.
  - Tau Ceti has Gordan's alternative (`TauCeti.exists_forall_dual_pos_iff`), Tucker's (`TauCeti.exists_nonneg_sum_smul_eq_zero_and_forall_coeff_add_dual_pos`), Stiemke's for submodules (`Submodule.exists_pos_dotProduct_eq_zero_iff`), all in TauCeti/Geometry/Convex/Cone/Alternative.lean, and a private lemma in TauCeti/Statistics/Decision/CompleteClass.lean (`exists_supporting_risk_weights`) that needs a point of the set. None of these is statement (1) or (2).
  - Among the roadmaps, ParetoEfficiencyAndScalarization (#4756, another author's open pull request, not in the merge order) states in its 2.3 Geoffrion's weighted-sum theorem for weak efficiency (convex upper image). That is a consequence of statement (1) applied to `upperImage S f − {f x}`, a set containing 0, and a different statement about Pareto efficiency. DiscreteTimeFinance on main records Stiemke's alternative for subspaces, which is also a different statement.
  - The only copy of (1) and (2) is #8496's addition to the same roadmap (above).
- Counting of slots by colour: nothing in Mathlib or Tau Ceti states it. It rests on `Nat.card_fun` and `Fintype.card_le_of_injective`.
- **Removals:** none. No target of the design is stated elsewhere. The one `gaps` entry was written, not removed.

Ownership against open pull requests was checked for every object above, at the heads given by `roadmaps grep` and `roadmaps show` (index of 2026-12-25T06:43:05Z). No declaration of `Suggested.lean` shares a fully qualified name with a declaration of a readable roadmap.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, #7656 at 4300cfd | yes | ports, reads, tests, determination, Can and ≤ |
| 1.21 | PressureLawsAndTaggedPackets §1.6 | yes, #7656 at 4300cfd | yes | Can, ≤, pull-backs |
| 1.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, #8422 at 9924448 | yes | clause (o): transitivity, sum rule, shifts, ex(d, f) ≤ T iff T determines f at depth d |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as above |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o) |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as above |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o), including 0 ≤ T |
| 4.16 | ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets, which this roadmap adds) | the unit of this package, id 1.5 | yes | statement (1) for a finite nonempty ι |

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `Shape.card_cell_le_of_injective` (1.1(b)) | m = 2, α with two slots of colour c, β with one; m = 1; m = 0; a colour with no slot of α; C empty | 4 > 2 signals, so no injection; m = 1: signal groups of size 1^2 = 1, zero map injective, 2 > 0; m = 0 (outside a grid): true by rank over ℤ; 0 ≤ anything; C empty forces empty slot types, 0 ≤ 0 | holds for m > 1; fails for m = 1 | hypothesis `1 < m` kept; Check "(b) needs m > 1" added |
| `colourProj` (1.1(f)) | S = {s₁ of colour c, s₂ of colour c′}, A = ℤ/2, x = (1, 1) | e_c x = (1, 0), e_(c′) x = (0, 1), e_c ∘ e_c = e_c | real body, determines e_c | none |
| `card_colour_le_of_injective` (1.1(f)) | A_c = ℤ/3, 2 slots of colour c into 3; A_c trivial, 2 into 1; identity of ℤ/2 from colour c to colour c′; A_c = ℚ, one colour | 9 ≤ 27, padding by 0 injective and commuting; 1 ≤ 1 yet 2 > 1; F ∘ e_c = F ≠ 0 = e_c ∘ F; an injection ℚ² → ℚ fixing 0 commutes with e_c = id, yet 2 > 1 | holds; Nontrivial, commutation and Finite all needed | none (the README Checks cover the first two) |
| Unit headline (1), `exists_simplex_dotProduct_nonneg` | s = {(−1, 0)}; s = {(−2, 1), (1, −2)}; ι empty; s empty; s = {(1, −1)} | p = (0, 1), value 0; max over p of −p₁ is 0; grid over p₁ ∈ [0, 1] at step 1/1000: no feasible p; empty ι: empty sum 0 ≠ 1; any p; p = (1, 0) gives 1 | holds; convexity and ι nonempty needed | Checks |
| Unit headline (2), `exists_simplex_dotProduct_pos` | segment (2, −1) to (−1, 2); K = {(1, −1)}; {x₁ > 0} ∪ {(0, x₂) : x₂ ≥ 1} | closed orthant met at 0 of 301 grid points; p = (a, 1 − a) strict iff 1/3 < a < 2/3 (grid 101/300 to 199/300), a = 1/3 gives 0 and 1; K = {(1, −1)}: 2a − 1 > 0 iff a > 1/2; non-compact: a = 99/100 gives 1/100 at (0, 1) and −999901/100 at (1, −10^6), a = 1 gives 0 at (0, 1) | holds; compactness needed | Checks |
| Unit route (2) | the chain of reals | u < v < 0, so h = −f > −u > −v > 0 on K; Q a cone gives h ≤ 0 on Q, so h(e_i) = −h(−e_i) ≥ 0 | sound | none |
| Unit route (1) | the chain of reals | 0 ≤ u from 0 in the closure; a = (u + 1)/g_i < 0 if g_i < 0, value u + 1 > u; all g_i = 0 gives 0 < u ≤ 0 | sound | none |
| Unit, Gordan remark | A = [[1, −1]] (one row, ι a point), range ℝ | some A x is negative, so the hypothesis fails; A = 0: p = 1 and Aᵀ p = 0 | consistent with Tau Ceti's direction (RHS ⇒ LHS by contraposition) | none |
| 4.16 citation | README statement against unit (1) | Σ_i p_i·x_i = p ⬝ᵥ x; "no point all of whose coordinates are negative" = disjoint from {x : ∀ i, x i < 0} | same statement | wording only |
| Summary, discrepancy headline | against 5.20(d) | RHS − LHS ≥ (G² − 2G)·we(a) + (G² − 2G + 10)·we(b) + (G² − 2G − 10)·(we(k) + we(i)) + (G² − 12G)·fee; G = 11: (99, 109, 89, −11); G = 12: (120, 130, 110, 0); G = 10^6: all positive | holds for G ≥ 12, and every scale has G ≥ 10^6 | reworded only |
| Summary, threat headline | against 4.17(c), (d)(iii) | play: T ≤ count ≤ 2T; threat: debts(h) + bulk/G² ≤ earnings(p) for all Quoted p and capped h | same statement | none |
| Summary, counting headline | against 1.1(b), (f) and the Lean | the A_c trivial counterexample is excluded by "at least two elements"; the colour projections are named | agrees | none |
| Scope, C01 sentence | Part II's 0.1 at 2c424ca | clauses (a)–(d) = 1.1(a), (c), (d), (e); isomorphism consequence in a bullet of its (a); no 1.1(f) | true | added |
| Scope, C02 paragraph | AOP design 2.3(d) at 103f10e; AOP Part V at #8490 | 2.3(d) defines stitching for a test at v and an exact test, with the stitch inequality; Part V cites "Part I §2.3(d)"; 1.21 is for tests on any type | the new paragraph claims only this roadmap's ownership | rewritten |
| Conventions, scale witness (recomputed) | J = l = 2^30; J = 10^6 | 30·32 = 960, 960·32 = 30720, 30720·64 = 1966080 ≤ 2^30 = 1073741824; 65536·log₂(10^6) ≈ 1306000 > 10^6 | exists; none at J = 10^6 | none |

Context (item 2): `Suggested.lean` has no `variable` block, and every binder is in its declaration (see the signature check). Generality (item 3): the Lean statements of 1.1 hold for an arbitrary type of colours; the README now says so. Vacuity (item 6): both theorems mention `Shape` or `colourProj`, and every hypothesis is used (the first three rows). Statements carried unchanged from the accepted design were recomputed by its three review rounds, whose tables carry values; I recomputed the rows above where the Summary or the Conventions restate them.

## Checks run

Dependency check, in full:

    depcheck: 126 roadmaps, 595 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. An earlier run of the same README gave 128 roadmaps and 602 edges, also with 0 problems; the counts follow the refreshed index of open pull requests. The roadmap is in the merge order at line 549, after its last supplier PressureLawsAndTaggedPacketsPartIV (line 548).

Section check, in full:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)
    sections: 0 finding(s) against b0255c57b2f0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks:
- **Citation resolver:** no cross-roadmap citation and no Lean name found nowhere.
- **Full gate** on a scratch copy of the folder: every count is 0 (readme-ids-missing, latex, tex, residue, imports, statement-hygiene, metadata, layer-ids, target-ids, depcheck and the rest), except `git=1`. That failure is only because the scratch copy is not a git repository. The section check is skipped there, as the scratch copy has no script; it was run above.
- **Worker checks:** `depgraph.sign_problems` 0; `additions.package_problems` []; `additions.apply_package` 0 problems; `board.file_problems` [] for README.md, Suggested.lean, metadata.toml, sources.toml and additions.json; every `gates.scan_*` clean on the README and on `Suggested.lean` (`scan_no_imports` fires on the README only, which is Markdown).
- **Code spans:** none breaks across a line.
- **Manifest:** `sources check`: 0 problems.

## Overlap with open pull requests

`overlaps.md` lists one item, "ConvexAnalysisAndDuality §1.5 … #8496 defines it … that pull request must merge first". It is answered under *Two adders of one id* above: §1.5 here is this package's own unit, so this roadmap does not depend on #8496. No open pull request changes this roadmap, and none drops an id it cites. The closest roadmaps are #8496 (Part II, the Layer 0 recorded in Scope) and #8736 (Part III, which cites this roadmap and shares no object). SimultaneousArithmeticRealizationPartIV and PressureLawsAndTaggedPacketsPartII/IV were read at the design stage: they have like-named but different objects.

## Sources

The design's three entries cover every citation. The unit cites no source (its statements follow from the two Mathlib theorems on its *Needs:* line), and the Lean docstrings cite only OAI26lib, already recorded. No `needs-references.toml` was written.

New with the collection's texts: the whole vocabulary of Layers 1–5 (shapes with hidden repetitions, tokens and forks, tables on queries, the laws Invariant and LocalCore, bundles and their prices, scales, coupons and palettes, the contract, wallets and wallet banks, books, plays and threats) and the statements about them. Classical facts are cited to Mathlib (Hahn–Banach), to Tau Ceti and ConvexAnalysisAndDuality §1.4 (Gordan), and to Tao10 (the Ruzsa distance).

## For the maintainer

- **Two owners of stitching.** The ActivationOfProjectedProducts design (board pull request 44388) states stitching and its closure laws in its 2.3(d). This roadmap, accepted and in the merge order, owns the same definition at greater generality (1.21). When that design is repaired, its 2.3(d) should cite SimultaneousFeasibilityOfPrices §1.21 for the definition and its closure laws, and keep the stitch inequality for kits.
- **Part II's Layer 0** still states 19 sections of this roadmap. Its own sentences say each section belongs here, and this README says they are owned here; when the order is settled, that Layer 0 becomes citations of these ids, with 0.1's clause letters following 1.1's.
- **ConvexAnalysisAndDuality §1.5** is added by this package and by #8496 with the same statements. The second to merge should cite the first rather than add a second copy.
- I found no suspicious passage in the inputs.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope paragraphs, "Two banks", statuses, "Owned elsewhere", notation | Summary, How to read the build, Conventions, Scope and ownership | reworded; the two banks in Conventions; the citations of PressureLawsAndTaggedPackets §2(a) and PressureLawsAndTaggedPacketsPartIV §1 follow those texts to their present ids, §1.6 and §1.1(o) |
| §1 Grids, shapes, contexts, clocks, tables, catalogues | 1.1 (a)–(e) | reworded; (b) is also stated in Lean, `Shape.card_cell_le_of_injective` |
| §2 Tokens and forks | 1.2 | reworded |
| §3 Laws on tables | 1.3 | reworded; its citation of ActivationOfProjectedProducts Part I §3(d) for stitching is carried as 1.21, moved down at the design stage (no such roadmap in the merge order) |
| §4 Blocks and bundles | 1.4 | reworded |
| §5 The tower of scales | 1.5 | reworded |
| §6 Rolls, coupons, palettes | 1.6 | reworded; the *Needs:* line adds 1.5, which clause (c) uses |
| §7 The inventory contract | 1.7 | reworded |
| §8 Slot lists, bags and sums | 2.8 | reworded |
| §9 Same blocks, piles, reindexings | 2.9 | reworded |
| §10 Tapes, scenes, clamps, data processing | 2.10 | reworded; the *Needs:* line adds 1.7 (Clamp); the stitching citation is 1.21 |
| §11 Stamps, ports, wallets, availability, moves | 3.11 | reworded |
| §12 Production, execution, the wallet laws, wallet banks | 3.12 | reworded |
| §13 The inventory theorem, recalled | 3.13 | reworded; recalled without a status, as filed |
| §14 Cabinets, books, reduction to books | 4.14 | reworded |
| §15 Probes and atoms | 4.15 | reworded |
| §16 Separation from the open negative orthant, with its addition | 4.16; the addition as ConvexAnalysisAndDuality §1.5 (`additions/convex-set-alternatives.md`) | same statement; cited: ConvexAnalysisAndDuality §1.5, statement (1). The filed addition "to ConvexAnalysisAndDuality §1.4" is carried as filed: a new section placed directly after §1.4 at the end of that roadmap's Layer 1, with both statements, both routes, the filed Check and the classification. The filed status "T1, with the addition T1 from Mathlib" is reworded |
| §17 Excess, blending, the threat of an unsolved book | 4.17 | reworded |
| §18 Subadditivity, starts, rates, marginal bounds | 5.18 | reworded |
| §19 Substitution | 5.19 | reworded |
| §20 Discrepancy and risk | 5.20 | reworded; the pointer to PressureLawsAndTaggedPacketsPartV §2 and its addition to EntropyAndSourceCoding Layer 1 is in Scope and ownership |
| Why it matters (end goal) | Summary, first two sentences | reworded; the three end goals with their roadmaps, through SimultaneousArithmeticRealizationPartV, SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIV |

No filed statement is corrected by a finding (no `corrected:` row in the package's reports), and none is NOT CARRIED.

## Beyond the filed text

- The acceptance test: `Shape`, `colourProj`, and the theorems `Shape.card_cell_le_of_injective` and `card_colour_le_of_injective`. The unit's Lean declarations `exists_simplex_dotProduct_nonneg` and `exists_simplex_dotProduct_pos`.
- In the unit: the Checks on the nonemptiness of ι, the strict form on a segment, and compactness in the strict form, and the matrix form of the Gordan remark.
- In 1.1: the Check "(b) needs m > 1" and the arbitrary type of colours in (f).
- The Conventions bullet *Formal statements* and `## How to read the build`.
- The Scope sentences on Part II's 0.1 (C01) and on stitching (C02).
- Unchanged from the design: 1.1(f), 1.21, the comparisons, the Checks, the Shannon route in 5.20 and the Tao10 citations.

## Doubts about the filed text

None. The statements and statuses are carried as filed. "Proved in the collection's Lean development" was checked by reading the named files at 25d68c0 at the design stage, not by building them. No plain slip was found at this stage.
