# Review of TateShafarevichFiniteness (pull request #9248 at a0e4521)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 46 changed lines since `bd054d8`. Accepted with no finding: the new sections 2.5 and 3.6 were read again against the OpenAI collection's Lean at openai/math 25d68c0 (all 54 files they name exist; the twist model, the predicates (J), (B) and (LF+) with their class arguments, the digit, both collision classes, both detection bounds and the zeta-zero statements agree with the text), and the Mathlib and Tau Ceti names and the supplier sections they cite exist at the pins and on main. The head is the one the previous review read, so its three small corrections and three format notes stand unrepaired and are written again; none blocks, and nothing new is left for a human beyond the licence question carried from earlier reviews.

## C01 — Sections 2.5 and 3.6 are scheduled as units of work but ask for none

A section is the unit the project cites, schedules and marks done, so a goal that assigns 2.5 or 3.6 hands an implementer nothing to prove: 2.5 says "The model, the classes named below and the deductions are the collection's and are not planned here" (line 202), and 3.6 says the same of its statements (line 334). What the two sections hold is an accurate map of OAI26lib's route, which the repository's README (Porting existing work) asks to sit in a clearly secondary provenance section.

Either repair would do. One is to say in each section what Tau Ceti is to prove: in 2.5 at least the comparison of (e), that (LF+) is (i) of 2.1 in the lowest universe, and the deductions (J) ⇒ (B) ⇒ (LF+) with their hypotheses stated rather than named (SAV.PV.CubeLaw is only named). The other is to move the two descriptions to an unnumbered section after the layers, beside Downstream consumers; no roadmap on main or in an open pull request cites TateShafarevichFiniteness §2.5 or §3.6, so no citation would have to follow.

## C02 — The description calls (i) of 2.1 "the period bound" and says the roadmap follows the formal development

The description's first bullet reads "The formal development that the roadmap follows reaches the period bound, (i) of 2.1, through predicates stated on its own model". (i) of 2.1 is the finiteness of every Ш (README line 122); the period bound is (iii) (line 124), and 2.5 itself says the development reaches (i) through a bound on periods (line 202). The README's routes are also its own, not the development's. The bullet could open: "The collection's formal development (OAI26lib) reaches (i) of 2.1, in the lowest universe, through period predicates stated on its own model of a complex abelian variety in a projective embedding."

## C03 — 3.6 sends the reader to Scope and ownership for what is not planned, but the list there does not name 3.6's statements

3.6 says (line 334) "Like those of 2.5, the statements are the collection's and are not planned here (Scope and ownership)". The list "Not planned here" (lines 377–382) names the ambient formulation with SAV.NoSimpleBad, SAV.NoBad, SAV.afterBaseChange and SAV.main, the statements on zeros of zeta functions, the manuscript's applications, and the manuscript's objects and last step. It does not name the collection's elliptic route (MainStatement with its two joints), the classes EdgeCollision and EdgeCollisionV, or the detection theorems. One bullet there would close it, for instance: "The collection's elliptic route to its statement over ℚ, and its digit with the collision classes EdgeCollision and EdgeCollisionV and the detection theorems (3.6)."

## N01 — The quantifier in the twist's smoothness condition can be misread

In 2.5(a), line 204, "the point 0 is fixed under ∗ by every element of Aut(ℂ/F) that fixes some number field in ℂ pointwise, the field depending on the twist" can be read with "some" inside the relative clause; every automorphism fixes ℚ, so on that reading every cocycle vanishes. The field `smooth_zero` of SAV.Twist says: "for some number field K ⊂ ℂ, depending on the twist, every element of Aut(ℂ/F) that fixes K pointwise fixes 0 under ∗".

## N02 — The OAI26lib entry names no commit, though the change adds about sixty locators into its files

All of them hold at openai/math 25d68c0. Naming that commit in the References entry (line 444) would keep them resolvable when files move.

## N03 — Untouched text: README, the *Needs:* lines of 1.2 (line 67), 2.1 (line 132) and 3.2 (line 267)

The Checks of those sections use 1.1, 2.4 and 3.1, and 3.2(a) uses `TauCeti.AddCommGroup.maxDivisible`; these could be added to those lines, the first three marked as used by a Check only. Carried from the earlier reviews.

## Previous findings

The previous review read this same head and had no finding (P1 or P2). Its remarks, each in text that has not changed:

- C01 (2.5 and 3.6 plan no work) — not repaired: "are the collection's and are not planned here" (line 202). Written again as C01.
- C02 (description: "the period bound, (i) of 2.1") — not repaired: the description is unchanged. Written again as C02.
- C03 (Scope list lacks 3.6's statements) — not repaired: lines 377–382 are unchanged. Written again as C03.
- N01, N02, N03 — not repaired; written again under the same numbers.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.5(a): twist, `g∗(x + y) = g∗x + gy`, cocycle g ↦ g∗0, period | the one-point X; a class of order 2 inflated from Ш(E/ℚ)[2] | one point: cocycle 0, period 1. Order-2 class: period 2 (inflation injective). Lean: `act_add_auto`, `coc`, `period = addOrderOf toClass` | agrees | none |
| 2.5(a): "0 fixed by every element fixing some number field" | literal reading against `smooth_zero` on the order-2 twist | literal: every g fixes ℚ, so g∗0 = 0, period 1. `Smooth 0 = ∃ K, NumberField K ∧ Defined K 0`: period 2 possible | readings differ; the appositive selects the Lean's | N01 |
| 2.5(a): r-hard | the trivial twist of the one-point X | every finite S containing the orbit has ≥ 1 element: 1-hard, not 2-hard. Lean `Hard r`: `(∀ g, act g x ∈ S) → r ≤ S.card` | agrees | none |
| 2.5(b): (J) and its instance's six classes | SAV.NoSimpleBad; SAV.Bridge.noSimpleBad | Lean: `[X.Simple] [X.Standard]`, F a number field, `¬ Unbounded`; instance under MetricKit, TorusKit, ArchTorusKit, Approximation, MX.Theory, ArenaTheory: six | agrees | none |
| 2.5(b): arena step and its seven classes | ArenaTheory.limit; Assembly.impossibleV | Lean: `∃ C, ∀ u, C ≤ u.L → ∀ K Galois, arena with kit → no prepared offsets`; proved under seven classes, FlagTheory.{1}, Tensorization.{3}, constant `1e30 * C` | agrees with (b) and 3.6(c) | none |
| 2.5(c): RH ℚ and RH K as conclusions | Shadow.line, Shadow.resolve, destruction, PNT.Effective | Lean: `Shadow K D A m H → RH ℚ ∧ RH K`; `0 ≤ H`; destruction under `Spectrum.WAPI`; `\|W x − exp x\| ≤ C·exp(x/2)·(1 + x)²` for x ≥ 0, C > 0 | agrees | none |
| 2.5(d): (B) is (J) without simple and standard | the one-point X | not simple (no nonzero point), so outside (J); SAV.NoBad has no instance arguments on X, so inside (B) | agrees with Check 1 | none |
| 2.5 Check 2: not unbounded ⇔ some m divisible by every period | periods {1, 2, 4}; periods {2^n} | m = 4 works; no m is divisible by every 2^n, and `Unbounded = ∀ n, ∃ T, n ≤ T.period` holds | agrees | none |
| 2.5(e): (LF+) from (B) under four classes; Hermite | instance of SAV.ShaFinite; GAction.finite_classes; CheapSplit.levelFinite | Lean: `[HasProjectiveModel] [NoBad] [TorusKit] [MetricKit] [ReembedKit]`; `via_standard`; torsion count and cofinite good inertia; `finite_of_discr_bdd ℂ N` in ShaAV/Twist/Splitting.lean | agrees, last sentence included | none |
| 2.5(e): twist of period dividing m has the class of one killed by m | SAV.Twist.exists_killed | Lean: `(r : A.Regular) (pos : 0 < m) (h : T.period ∣ m) : ∃ U, U.toClass = T.toClass ∧ U.Killed m` | agrees | none |
| 3.6(b): tag, digit, the two fields of EdgeCollisionV | `tagV`, `digitV`, `digit_eq`, `collision` | Lean: `(∑ i, (x i + b·e i) • q i) + z`; `pair Z (read full) − pair Z (read m)`; equal for p, p′; `∃ e, IsEdgeV e ∧ \|digit\| ≤ 1/P⁴` | agrees | none |
| 3.6(b): site with positive weights of sum 1 | structure Site (ShaFiniteness/Ops/Site.lean) | Lean: `w_pos : ∀ v, 0 < w v`, `w_sum : ∑ v, w v = 1`, V and B in `Type` | agrees | none |
| 3.6(c): detection bounds at every edge; strict gap | elliptic P = 2^(100t), t ≥ e^(10^100); abelian Y ≤ t^(10^−8) | Lean: `1/(1e50·P) ≤ digit` and `1/(Y^20·P) ≤ digitV` for every packet and edge; P³ > 10^50 and P³ ≥ 2^(300t) > t^(2·10^−7) ≥ Y^20 | 1/P⁴ < both bounds | none |
| 3.6 Check 1: "some edge" against "every edge" | collision at e₁, detection only at e₂ ≠ e₁ | \|digit(e₁)\| ≤ P^−4 and digit(e₂) ≥ bound are compatible; detection at every edge contradicts at e₁ | agrees | none |
| 3.6 Check 3: Y ≥ e^(10^100), positive dimension | ParamV fields | Lean: `dim_pos : 0 < dim`, `y_big : exp 1e100 ≤ Y`, `tendsto_Y`, `realize`; coefficient Y^−20 ≤ e^(−2·10^101) → 0 | agrees | none |
| description: "the period bound, (i) of 2.1" | E × E′ over ℚ | (iii) says nothing of E × E′, not geometrically simple; (i) asserts Ш(E × E′/ℚ) finite | different predicates | C02 |

Rows for the untouched statements stand as in the earlier reviews.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | SelmerIwasawaCohomology §2.12a | yes, on main | yes | "Supply the local H¹ comparison … the fixed-coefficient kernel is the classical everywhere-locally-trivial kernel": the identification of Ш_loc with Ш used in 2.5(e) |
| 2.5 (comparison, not on *Needs:*) | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | simple abelian varieties, set beside SAV.AV.Simple |
| 2.5 (comparison, not on *Needs:*) | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | Poincaré complete reducibility, set beside the model's complement |
| 2.5 (comparison, not on *Needs:*) | RiemannHypothesisStatementsAndConsequences §9.9 | yes, nested under RiemannHypothesisForDirichletLFunctions on main | yes | (i): ψ_K(x) = x + O(x^σ log² x) when zero-free right of σ; σ = 1/2 is the order of PNT.Effective |

Downstream use: 2.2, the equivalence of (i)–(v), 5 clauses: providers unchanged from the earlier reviews (1.1–1.4, 2.1, 2.3, 2.4, SatoTateGroups §§8.2–8.3, AbelianSchemesAndArithmeticModuli §§A2.3, A2.5); 2.5 and 3.6 provide none of its clauses and use none.

- OAI26lib locators: all 54 files the change names exist at openai/math 25d68c0; 17 were opened again at the declarations named, and three files beside them (ShaFiniteness/Ops/Site.lean, ShaAV/Twist/Conclusion.lean, ShaAV/Twist/Splitting.lean) settle the two items the previous review could not verify. No discrepancy.
- Library declarations opened at the pins: Mathlib `IntermediateField.fixingSubgroup` (FieldTheory/Galois/Basic.lean), `NumberField.finite_of_discr_bdd` (NumberTheory/NumberField/Discriminant/Basic.lean), `WeierstrassCurve.Affine.Point` (AlgebraicGeometry/EllipticCurve/Affine/Point.lean); Tau Ceti `TauCeti.complexProjectiveZeroLocus`, `TauCeti.IsSemilinearTorsor` (field `smul_op_smul`), `TauCeti.ContCohomology.H1`, `NumberField.ExtendedRiemannHypothesis` (zero-free right of 1/2 for the continued Dedekind zeta function).
- Cross-roadmap citations of the changed text resolved on main: the 4 of the table.
- Automatic checks: all passed at this head. Dependency check, rerun: `depcheck: 157 roadmaps, 814 edges, 0 problem(s)`. Section check, rerun: `sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD block)`. Citation-sign check: `signs: 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged by the change): exit 0; the only warnings are four `declaration uses sorry`, at lines 161, 234, 244 and 289. No declaration is added, so the one-tactic probe and the binder comparison stand as in the earlier reviews.
- Fingerprints: the 11 units recorded `editorial` change only through the new sentence of a layer introduction or the new line of a layer's Dependencies (46 insertions, 0 deletions); no statement of 2.1–2.4 or 3.1–3.5 changes, so `editorial` holds.
- Title and description against the head: one sentence wrong (C02). Outside the folder only the pull request's own fingerprint record changes; `metadata.toml` has `core = true`; the record at the merge base keeps all three layers and every item (no deletion). No open pull request changes this roadmap or drops an id it cites.
- Filed text: none found.

Overlap check: read PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and DivisorClassesOnSurfacesOverFiniteFields (open), and EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AbelianVarietiesOverFiniteFields and SelmerIwasawaCohomology (main); nothing shared: none states the ambient model, (J), (B), (LF+), the collision classes or the detection bounds, and SelmerIwasawaCohomology owns the local H¹ comparison, which 2.5 cites.

Source independence: changed passages only; 9 passages of 2.5 and 3.6 compared with 1 source (the docstrings and statements of OAI26lib: Action, Twist, Hard, Unbounded, NoSimpleBad, Site, PacketV, digitV, EdgeCollisionV), none shared beyond terms of two or three words ("extra digit"); largest share OAI26lib, all of the about sixty locators of the changed passages; no layer is added, removed or reordered, so contents were not compared.

Research link: Layer 2 is the reduction (Lemma 1.3) on which OAI26TSF (2026) rests its claimed proof of the Tate–Shafarevich conjecture (Tate 1966, p. 420). The new 2.5 and 3.6 record how OAI26lib's Lean reaches that theorem and its elliptic case over ℚ. Rests on the README and the OAI26lib files read here.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance: the new 2.5 and 3.6 state OAI26lib's period predicates, deductions and digit bounds (openai/math, read at 25d68c0); the headlines stay OAI26TSF Theorem 1.1, Lemma 1.3, Corollaries 1.8 and 30.1. Field: number theory. No author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The collection's notions that 2.5 and 3.6 name without stating (worlds, arenas, matrix kits, tapes, readings, tensor models, `TensorModel.Approx`, `Ready`): the README says they are not defined here, and they were not traced beyond the signatures quoted in the table.
- Carried from earlier reviews, in untouched passages: LangTate58 (JSTOR only) and Mumford66 (paywalled) were not read. OAI26TSF was not re-read; the change adds no locator into it.

## Source issues

- none

## For the human reviewers

- Licence (carried, `Suggested.lean` unchanged): `specClosure`, `specGalois`, `GeometricPoints` and its Galois action are adapted, renamed, from openai/math `lean/ComparatorChallenges/ShaAV.lean`, whose header is Apache-2.0; a docstring credits it.
