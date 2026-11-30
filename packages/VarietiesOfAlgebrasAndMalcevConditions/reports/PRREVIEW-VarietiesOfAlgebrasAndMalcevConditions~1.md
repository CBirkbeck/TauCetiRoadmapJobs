# Review of VarietiesOfAlgebrasAndMalcevConditions (pull request #3342 at 12068d1)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every one of the eleven statements was recomputed on its degenerate cases (empty class, empty index family, one-point algebras, languages with relation symbols, `n = 0` Jónsson chains) and against the Lean signatures, every Burris–Sankappanavar locator was read in the text, and every Check was recomputed by enumeration; nothing false was found. There is one small correction (a library claim in the scope paragraph) and one format note, neither blocking. Two points are left for the human reviewers: the roadmap rests on a single textbook, and the README invites reuse of three public Lean developments.

## C01 — Mathlib at the pin has ultraproducts of structures, not reduced products

In "Scope and ownership" (`TauCetiRoadmap/VarietiesOfAlgebrasAndMalcevConditions/README.md`, line 387) the list of what Mathlib owns includes "reduced products and ultraproducts". A reader takes from this that the quotient of `∀ i, M i` by an arbitrary filter is available as an `L`-structure, and the next sentence ("Mathlib has no direct product of first-order structures") then reads oddly, since the direct product is the reduced product over the trivial filter.

At the pin, `Mathlib/ModelTheory/Ultraproducts.lean` declares its variable as `(u : Ultrafilter α)` (line 34) and builds `FirstOrder.Language.Ultraproduct.setoidPrestructure` (line 49) and the structure instance (line 74) only for that ultrafilter, with relations holding "eventually along `u`"; no structure on a reduced product by a general filter and no instance on `∀ i, M i` exists in `Mathlib/ModelTheory`. The smallest change is to write "ultraproducts" alone.

## N01 — Carriers live in the universe of the function symbols

`Alg L` fixes the carrier in `Type u` for `L : FirstOrder.Language.{u, v}`, which is what makes the index types of 2.1, 2.3 and 3.2 fit; a language in `Language.{0, 0}` therefore has no algebras in `Type 1` here. The Conventions say "carrier in `Type u`" but not that this ties the carrier to the symbols' universe; one clause saying so (and that a larger carrier universe is reached by lifting the language) would save an implementer the question.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `equationalClass_closed` | empty product; `E = ∅`; relation symbols | empty product is one point, satisfies all identities; identities ignore relations, so H/S/P transfer unchanged | holds | none |
| 1.2 `operator_inequalities` | `K = ∅`; relations; empty index | `SH∅ = ∅ = HS∅`; `P(S∅) = P(H∅) = {1-point, all relations true}`, lies in `S(P∅)`, `H(P∅)`; preimage substructure nonempty | holds | none |
| 1.3 `hsp_least_closed` | `K = ∅`; `K' = ∅` | `HSP∅` = one-point, all relations true; `K' = ∅` fails `P K' ⊆ K'`, so the last clause is not vacuous-false | holds | none |
| 2.1 `exists_free_algebra` | `K = ∅`; `X = ∅` with a constant; `X = ∅` without constant | `K = ∅`: `F` a point, closure of `∅` is `⊤` via the constant; no constant and `X = ∅` excluded by `Nonempty (L.Term X)`; index of setoids lies in `Type u` | holds | none |
| 2.2 `locallyFinite_hsp` | `K = ∅`; `s = ∅` without constants; infinite index set | closure of `∅` empty, finite; term values bounded by `∏_{A∈K} |A|^(|A|^n)` independent of index | holds | none |
| 2.3 `birkhoff_hsp` | `K = ∅`; `K` = two-element lattice; without `IsAlgebraic` | `Mod(Id ∅)` = one-point algebras = `HSP ∅`; `∅` not equational and not `P`-closed (both sides false); one unary relation: one point with false relation in `Mod(Id ∅)`, not in `HSP ∅` | holds with hypothesis | none |
| 3.1 `isCongModular_of_isCongPermutable` | 3-chain lattice; semilattice `2 × 2`; empty carrier | 3-chain: congruences `{01|2}`, `{0|12}` do not permute; `2 × 2`: 7 congruences, `s={a1}`, `t={0a|b1}`, `w={0b|a1}`: `(s⊔t)⊓w = w ≠ s = s⊔(t⊓w)` | holds; converse correctly not claimed | none |
| 3.2 `exists_subdirect_representation` | one-point `A`; 3-chain; one unary relation, one point, relation false | one point: `ι` empty; 3-chain: `a ↦ (a≥1, a≥2)` into `2 × 2`, both projections onto; relational case has no representation (empty product has relation true) | holds with hypothesis | none |
| 3.3 `malcev` | `S₃` with `x y⁻¹ z`; `y x⁻¹ z`; `Mod E` trivial; lattices | `x x⁻¹ y = y`, `x y⁻¹ y = x`; variant gives `b a⁻¹ b ≠ a`; trivial class: `p = var 0` works; 3-chain has non-permuting pair | holds | none |
| 3.4 `jonsson` | `n = 0`; lattices with median, `n = 2`; `N₅`, `M₃` | `n = 0` forces `a = c`, trivial class only; median: `(a,b,a) ↦ a`, `(a,a,b) ↦ a`, `(a,b,b) ↦ b` on both lattices; `Con N₅` 5 elements, `Con M₃` 2, both distributive | holds; parity as in BS 12.6 | none |
| 3.5 `pixley` | Boolean algebras of 2 and 4 elements; `M = m(x, m(x,y,z), z)` | `m(a,b,a) = m(a,b,b) = m(b,b,a) = a` on both; `M(a,a,b) = m(a,b,b) = a`, `M(a,b,a) = m(a,a,a) = a`, `M(b,a,a) = m(b,b,a) = a` | holds | none |
| Check 2.1/2.2 (free distributive lattice) | 2 and 3 generators | closure of projections of `{0,1}ⁿ` under max, min: 4 and 18 | true | none |
| Check 3.1 (smallest semilattice) | all semilattice tables on 1–4 points | 1, 2, 9, 76 tables; non-modular congruence lattice: 0, 0, 0, 12 (all with 7 congruences, the labellings of `2 × 2`) | true | none |
| `IsSubdirectlyIrreducible` | one point; two-element lattice; 3-chain | one point: no `a ≠ b`, false; 2-chain: only `⊥ < ⊤`, true; 3-chain: two atoms `{01|2}`, `{0|12}`, false | determines "has a monolith" | none |
| `products` / `piStructure` | empty family; one-element family | empty: one point, every relation true; `PUnit`-indexed: isomorphic to the factor, relations agree | `K ⊆ P K` holds | none |
| C01 (scope claim) | `Mathlib/ModelTheory/Ultraproducts.lean` lines 34, 49, 74 | variable is `Ultrafilter α`; no general-filter structure | misdescribed | "ultraproducts" |

- Source locators checked against the text: 21 of 21 (BS Ch. II: Definitions 1.3, 5.8, 8.3, 9.1; Theorems 5.3, 5.9, 5.10, 8.4, 8.6, 9.5, 10.10, 10.12, 10.16, 11.9, 12.2, 12.5, 12.6; Lemmas 9.2, 11.3, 11.8, 12.1); printed pages 37, 40–41, 57, 58, 61, 67, 68, 70, 72, 75, 77, 78, 80 all agree (file page = printed page + 14; BS lines 1693, 1856, 1881, 2495, 2531, 2609, 2622, 2643, 2879, 2917, 2990, 3081, 3167, 3185, 3257, 3283, 3337, 3363).
- Library declarations opened at the pin: 16 (`HomClass.realize_term` Semantics.lean:229, `Term.realize_relabel` :86, `Term.realize_subst` :122, `Term.realize_restrictVar` :137, `Substructure.coe_closure_eq_range_term_realize` Substructures.lean:269, `Substructure.comap` :431, `Substructure.subtype` :635, `Prestructure` Quotients.lean:39, `quotientStructure` :48, `funMap_quotient_mk'` :56, `Setoid.bot_def` Setoid/Basic.lean:201, `Setoid.sup_def` :270, `Relation.Comp` Relation.lean:144, `zorn_le_nonempty₀` Zorn.lean:126, `Theory.ModelType` Bundled.lean:73, `Con`/`RingCon`); all exist as described.
- Duplication by object: no instance of `L.Structure` on a pi type, no congruence predicate, no class operator, identity or Mal'cev notion in the pinned Mathlib `ModelTheory` or in Tau Ceti `ModelTheory` (its `Term/Substitution.lean`, `Term/Symbols.lean`, `Substructures.lean` hold only term and closure lemmas).
- Cross-roadmap citations: none in the README; search of all roadmaps on main and at open heads for HSP, Mal'cev, Jónsson, subdirect, equational class, universal algebra, congruence lattice found no other owner (FreeGroupsAndLimitGroups uses "Malcev" for residual finiteness and positive formulas, different objects).
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and nothing else; the 24 elaborated types were compared with the README statements, no binder lost, generality equal (`[L.IsAlgebraic]` exactly on 2.1, 2.3, 3.2). One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `tauto`, `simp` with the definitions unfolded) closes none of the 11 theorems.
- Automatic checks: all passed at this head; no change outside the roadmap folder.
- Prior-formalization names: six files opened at the named commits; found `Soundness`, `FreeMagmaWithLaws`, `FreeMagmaWithLaws.isModel`, `derive` (equational_theories), `soundness`, `completeness` (traat-lean), `HOperator`, `PFsdOperator` (MSLang), the Mal'cev type class and lemma-only `birkhoff.lean` (lean-ualib).

Overlap check: read ModalLogicCompleteness, SaturationAndQuantifierElimination, InfinitaryModelExistence, SequentCalculusAndCutElimination; nothing shared (ModalLogicCompleteness excludes algebraic semantics by modal algebras in its own scope section).

Source independence: 31 passages compared with 1 source (21 locators and 10 proof passages of BS §§5, 9, 10, 11, 12), none shared; largest share BS, 22 of 22 locators; contents compared with BS Ch. II: independent (Layer 1 ↔ §11 Lemma 11.3 then §9; Layer 2 ↔ §10, §11; Layer 3 ↔ §5, §8, §12: not one to one and not in order; the routes of 2.1, 2.2 and 2.3 differ from the source's proofs).

Research link: The headline targets are the theorems BS attributes to Birkhoff, Tarski, Mal'cev, Jónsson and Pixley (BS II 8.6, 9.5, 11.9, 12.2, 12.5, 12.6); the README (summary) names clones, further Mal'cev conditions and commutator theory as consumers, and cites DeMeo–Carette (arXiv:2101.10166) for a formal HSP proof. Rests on the README and BS.

## Not verifiable

- "pages agree with the Springer edition, Graduate Texts in Mathematics 78, 1981" (References): only the 2012 Millennium Edition was read.
- The name `FreeMagma.EvalFreeMagmaWithLawsUniversalProperty` and the README's descriptions of what the five public developments lack (no HSP theorem, no `S` or `P` operator): the files named were opened, the repositories were not searched in full.
- arXiv:2101.10166 was not opened; it supports no stated result.

## Source issues

- none

## For the human reviewers

- Scope: all 22 source locators point to one textbook (Burris–Sankappanavar, Ch. II); the only other reference is a formalisation paper (arXiv:2101.10166). The original papers of Birkhoff, Mal'cev, Jónsson and Pixley are not cited.
- Licence: README lines 435–437 say an implementer may adapt constructions from equational_theories, traat-lean and MSLang and state their licences (Apache-2.0, MIT, Apache-2.0); the licence files were not read. No `Suggested.lean` declaration shares a name and statement with the files opened.
- Licence: the Burris–Sankappanavar text was read from the first author's own page (2012 update).
