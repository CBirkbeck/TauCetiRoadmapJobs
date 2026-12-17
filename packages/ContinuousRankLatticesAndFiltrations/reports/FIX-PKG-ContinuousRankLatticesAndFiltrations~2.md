# Repair report: FIX-PKG-ContinuousRankLatticesAndFiltrations~2

One review (REV-PKG-ContinuousRankLatticesAndFiltrations): one finding (F01, P2), five small corrections (C01–C05) and two format notes (N01–N02). All are applied. Part of C02 is applied differently: the review says two of the out-of-scope items have no owner, but the board has a target for each, and the README now names those owners. Files changed: `packages/ContinuousRankLatticesAndFiltrations/README.md` and `packages/ContinuousRankLatticesAndFiltrations/Suggested.lean`. `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` (still `{"additions": []}`) are unchanged.

## F01 (P2) — applied

The overview (paragraph "Four neighbours place the roadmap") said "lattices with an integer-valued modular rank, which are continuous rank lattices". It now says "…, which are real-valued lattices".

Evidence: at the pin, `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`, line 88) has `[Lattice L]`, `rank : L → ℕ`, `rank_strictMono`, `rank_sup_add_rank_inf` and a supermodular degree. It has no `BoundedOrder` and no condition on `rank ⊥`. Two instances show it is not a continuous rank lattice in general:

- ℕ with rank n has no ⊤;
- on the chain {0 < 1}, rank n + 1 is modular (2 + 1 = 1 + 2) and strictly monotone, but rank ⊥ = 1.

It is a real-valued lattice. Along a monotone sequence with bounded ranks, the ranks are eventually constant in ℕ, so by strict monotonicity the sequence is eventually constant, and its final term is the bound that (iii) and (iv) ask for.

Pattern: the Check "Integer ranks" of 1.1 and the RankDegree bullet of "Scope and ownership" already said "real-valued lattice". No other sentence makes the claim.

## C01 (small correction) — applied

2.1: the locator "(AAC26, SS/MeasuredSystems/DirectedPartialSups.lean.)" is replaced by: "The staircase identity, and the route of 2.2 through it, are this roadmap's; AAC26 proves the meet formula of 2.2 directly, by induction on the sizes of s and t (2.2)." The locator of 2.2 (DirectedPartialSups.lean, CardDistBoundCondition.lean) is kept.

Evidence: in DirectedPartialSups.lean, the only statement about two chains is the meet formula (`AAC26` file DirectedPartialSups.lean line 351). CardDistBoundCondition.lean proves it by induction on `s.card + t.card` (its lines 55–113). Neither file has an identity of the staircase shape. The other locators of Layer 2 were checked against the same two files.

## C02 (small correction) — applied differently in part

"Downstream consumers":

- "PartII … It cites these sections:" → "It is planned to use these sections:".
- "LatticeSystemsWithRealScalingAndPlaces states …" → "is planned to state …".
- "RealisationOfMatrixRankFunctionals realises … It cites 9.2, 9.4(a), 10.1, the outlined 11.5(a) and 11.6, and … 12.3" → "is planned to realise … using 1.2, 9.1–9.4, 10.1–10.3, 11.3, the outlined 11.5(a), 11.6 and the sub-quotient of 12.3".

"Scope and ownership": the out-of-scope list now names an owner for every item. It reads "…, ArithmeticGaussianGeometriesPartII for the third, EntropyProfilesAndGaussianModels and EntropyProfilesAndGaussianModelsPartII for the fourth".

Evidence for the different repair:

- *The review says no roadmap owns two of the items.* The board does have owners for them, as targets, at the same stage as LatticeSystemsWithRealScalingAndPlaces, which the list already named.
  - The target ArithmeticGaussianGeometriesPartII has, in its Layer 3, §5 "Base change of finite-mass systems": base change along field extensions, existing for algebraic extensions.
  - The target EntropyProfilesAndGaussianModels has §2 "Partition paths and filtrations" and the column functionals that the Gaussian models are built from.
  - The target EntropyProfilesAndGaussianModelsPartII has the binary, seed, represented and power-invariant Gaussian models in its §§8–18.

  So writing "no roadmap owns them" would be false. Naming the owners is consistent with the first two items.
- *The review says the consumers have only target briefs and no text.* Both have design texts on the board.
  - The RealisationOfMatrixRankFunctionals design cites 1.2, 9.1–9.4, 10.1–10.3, 11.3, 11.5(a), 11.6 and 12.3 of this roadmap. The new list matches that design.
  - The PartII design cites this roadmap's sections as "Base k.n".

  The new verb "is planned to" holds either way, as the review asked.

## C03 (small correction) — applied (first option)

The rank–nullity headline is now stated in its true generality.

- Lean: `IsFiniteMassSystem.rel_map_bot_add_rel_inf_ker` (hypothesis `hM : IsFiniteMassSystem D rel`) → `IsMeasuredSystem.rel_map_bot_add_rel_inf_ker` (hypothesis `hM : IsMeasuredSystem D rel`). The conclusion is unchanged. The docstring and the module docstring's list of headlines were updated.
- README 10.2: the bullet now says that rank–nullity holds in every measured system, with values in [0, ∞], as rel(A, 0) = rel(tA, 0) + rel(A ∩ ker t, 0), and that finite mass only makes the three terms real.
- The 10.2 route spells out the three axioms used.
- The overview's headline adds the same clause.

Proof that the old hypotheses were unused. Take A ∈ D(ι) and a κ × ι matrix t, with ι, κ finite.

- ⊥ ∈ D(κ), and ker t = t⁻¹0 ∈ D(ι).
- Axiom (iv) with E = 0 gives rel(tA, 0) = rel(A, ker t).
- Axiom (ii) turns this into rel(A, A ∩ ker t).
- Axiom (iii) for 0 ⊆ A ∩ ker t ⊆ A gives the sum.

Completeness, strictness and finite mass do not enter. No other roadmap, design or package cites the old Lean name (searched on the board's PartII, Realisation and LatticeSystems branches).

## C04 (small correction) — applied

1.3(d) gains these sentences:

> The complete-lattice structure meant here, in the Conventions and in Layers 3–8, is the one whose order, ⊔, ⊓, ⊤ and ⊥ are the given ones. The join of a subset S is its least upper bound, and the meet of S is the least upper bound of its lower bounds. Mathlib's `CompleteLattice` extends a lattice with bounds by these two operations and their least-upper-bound and greatest-lower-bound properties. So a formalisation builds it from `IsContinuousRankLattice.exists_isLUB`, and this is how the lattices Sub(ι) of 10.3 receive their L² filtrations.

The module docstring of `Suggested.lean` gains the matching clause.

Evidence: at the pin, `class CompleteLattice (α) extends Lattice α, CompleteSemilatticeSup α, CompleteSemilatticeInf α, BoundedOrder α` (`Mathlib/Order/CompleteLattice/Defs.lean`, line 142). AAC26 builds its own complete rank lattice the same way, with sSup and sInf chosen from least upper and greatest lower bounds over the given lattice and bounds (DirectedPartialSups.lean, lines 242–251). No statement changes.

## C05 (small correction) — applied

Conventions, Sources: "no Lean name of the companion file is one of its identifiers" → "no declaration name of the companion file is one of its declaration names (a few field names that Mathlib's conventions dictate coincide)".

Evidence:

- The field `val_bot` occurs in both (`AAC26` RealValuedLattice.lean line 34).
- So do `of_le` and `trans` (SystemsOfSubmodules.lean lines 74–75) and `strict` (MeasuredSubmoduleSystem.lean line 32).
- None of the 33 named declarations of `Suggested.lean` has the full name of a declaration in the cached AAC26 files. The one shared last component is `completeSpace`, against the source's `L2Filtration.completeSpace` (StrictMonoGtStep.lean line 40).

The `version_note` of `sources.toml` speaks only of theorem names, so it stays true.

## N01 (format note) — applied

The `fun A : distLattice …` argument of `IsFiniteMassSystem.isContinuousRankLattice` is now split over two lines. No line of `Suggested.lean` is longer than 100 characters.

## N02 (format note) — applied

11.2: "Those files prove the statement for every commutative ring …" → "for every commutative ring in the lowest universe …, and with the module of N in the universe of W". The universe generality of the Lean statement (R in any universe, the module of N in the larger of the universes of R and W) is this roadmap's, and the free module on witnesses gives it.

Evidence: `AAC26` SurjectiveIff.lean lines 19–20 have `{R : Type}` and `∃ (N : SubmoduleSystem.{u} R)`, the same universe as M (SystemsOfSubmodules.lean line 17: `W : Type u`). The Lean statement has `R : Type u`, `W : Type v`, `W' : Type (max u v)`. With u = 0 this is the source's statement.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| overview: a RankDegree lattice is real-valued (F01) | ℕ, rank n; {0 < 1}, rank n + 1; one point, rank 5 | no ⊤; rank(⊥) = 1, modularity 2 + 1 = 1 + 2; rank(⊥) = 5 | real-valued in all three; continuous rank lattice in none | "continuous rank" → "real-valued" |
| rank–nullity in a measured system (C03) | field system, char 2, A = K·(1, 1), t = (1 1) | 0 + 1 = 1 | true | none |
| same | field system, char 0, same A, t | 1 + 0 = 1 | true | none |
| same | K[x] with all subspaces, A = W, t = (0) | 0 + ∞ = ∞ | true in [0, ∞] without finite mass | none |
| same | K[x], A = W, t = (1) | ∞ + 0 = ∞ | true in [0, ∞] without finite mass | none |
| same | rel ≡ 0 (complete, not strict) | 0 + 0 = 0 | true without strictness | none |
| same | ι empty | A = 0, ker t = 0; 0 + 0 = 0 | true | none |
| same | κ empty | tA = 0 in W^∅, rel(0, 0) = 0 by (i); ker t = W^ι; 0 + rel(A, 0) = rel(A, 0) | true | none |
| 1.3(d), the complete-lattice structure (C04) | [0, 1]; S = ∅; Sub(ι) of 10.3 | sSup S = sup S, sInf S = inf S; join of ∅ = ⊥, meet of ∅ = LUB of L = ⊤; joins are least distinguished upper bounds, not submodule sums (10.3, last paragraph) | consistent | sentence added |
| 11.2, universe clause (N02) | u = 0 | `W' : Type (max 0 v) = Type v`, the source's case | consistent | clause added |
| Conventions, names (C05) | 33 declaration names against the cached AAC26 files | 0 full-name matches; fields val_bot, of_le, trans, strict shared; last component completeSpace shared | weakened claim true | wording |
| 2.1 attribution (C01) | DirectedPartialSups.lean, CardDistBoundCondition.lean | staircase shape found in neither; meet formula at line 351, induction at lines 55–113 | attribution corrected | locator → sentence |
| consumers and owners (C02) | Realisation design; PartII design; the three board targets | Realisation design cites 1.2, 9.1–9.4, 10.1–10.3, 11.3, 11.5(a), 11.6, 12.3; base change in ArithmeticGaussianGeometriesPartII §5; partition paths in EntropyProfilesAndGaussianModels §2; Gaussian models in its Part II §§8–18 | lists made accurate | wording and owners |

The Checks of 10.2 (rank–nullity in characteristic 2, rank(K³) = 3) were recomputed against the generalised statement. Both still hold, with the values in the table.

## Checks

- **Elaboration.** `lake env lean packages/ContinuousRankLatticesAndFiltrations/Suggested.lean`, run from the content checkout, exits 0 with 17 warnings, all "declaration uses `sorry`", and no error.
- **`#check @name`.** A scratch copy of the file with `#check @…` for all 33 named declarations elaborated without error. The anonymous `BoundedOrder` instance makes 34 declarations. Each elaborated type was compared with its README statement.
  - Only `IsMeasuredSystem.rel_map_bot_add_rel_inf_ker` changed. Its type is `IsMeasuredSystem D rel → ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A}, A ∈ D ι → rel κ (Submodule.map (matrixAct t) A) ⊥ + rel ι (A ⊓ (matrixAct t).ker) ⊥ = rel ι A ⊥`, as in README 10.2.
  - No declaration has lost a binder. The file has no `variable` block.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 40 roadmaps, 150 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line.
- **Full gate on a scratch copy** of README.md, Suggested.lean and metadata.toml: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`. `git=1` is because the scratch copy is not a git repository.
- **`roadmaps resolve`** on the README: no cross-roadmap citation and no Lean name found nowhere.
- No gate failures were listed in the brief. There are no supplier additions, and no supplier citation changed.

## For the maintainer

- **Renamed Lean declaration.** `IsFiniteMassSystem.rel_map_bot_add_rel_inf_ker` → `IsMeasuredSystem.rel_map_bot_add_rel_inf_ker`, with the weaker hypothesis. Nothing outside this package cites it: the PartII and Realisation designs cite only section 10.2, which still states rank–nullity for finite-mass systems.
- **Owners named in "Scope and ownership".** The README now names three later roadmaps that exist only as board targets: ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModels and EntropyProfilesAndGaussianModelsPartII. They are not suppliers, and the dependency check is unaffected.
- **Questions for the author, not findings.** The review's second question asks for a textbook locator for 4.1. Nothing was changed for it. 4.1 already says that its general statement is this roadmap's own, and its route is complete from the Mathlib declarations it names.
- **`design/README.md`** still carries the design-stage wording of the sentences changed here. It is not this job's to edit.
- **Ownership against open pull requests.** No new construction was added. The owners named above were checked against the board's targets and designs. `roadmaps grep` finds no "finite-mass system" anywhere on main or in an open roadmap pull request.
- **Untrusted text.** Nothing in the review or in the fetched texts asked for any action outside the job.
