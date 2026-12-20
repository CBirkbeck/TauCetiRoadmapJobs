# PORT-ContinuousRankLatticesAndFiltrationsPartIII

- **Branch:** `roadmap/continuous-rank-lattices-and-filtrations-part-iii`, from `28a5bd6` (main).
- **Head commit:** `941929c3396bfc511549e417efdcff2a0ce4ba67`, "ContinuousRankLatticesAndFiltrationsPartIII: roadmap (README, Suggested.lean, metadata)".
- **Files:** `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed. No supplier addition: `additions.json` is `{"additions": []}`, and the brief declares no planned supplier statements.

## Build

`lake build TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII.Suggested`, run at the head commit:

    Build completed successfully (5266 jobs).

There are 12 warnings, all "declaration uses `sorry`", one for each of the 12 theorems. There is no other warning and no error.

## Gate

    gate ContinuousRankLatticesAndFiltrationsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

The run before the commit differed only in `dirty=1`, for the uncommitted folder.

**Dependency check** (`gate --depcheck … --movable`):

    depcheck: 52 roadmaps, 179 edges, 0 problem(s)

It prints no UPWARD, CYCLE or `moved:` line.

**Sections check** (`gate --sections … --base origin/main`):

    sections: 0 finding(s) against 28a5bd650cb7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Resolver** (`roadmaps resolve` on the ported README, against main `0e0290e` and the 412 open heads): no cross-roadmap citation and no Lean name found nowhere.

## Draft pull request body

This roadmap builds the lattice theory of modular real functions on lattices that sits under the continuous rank lattices of ContinuousRankLatticesAndFiltrations, without the limit conditions and wherever possible without ⊥, ⊤ or val(⊥) = 0. An isotone valuation is a modular increasing function val : L → ℝ, and a positive valuation is a modular strictly increasing one. For these the roadmap proves the following:

- the rank distance val(a ⊔ b) − val(a ⊓ b) is a pseudometric, respectively a metric, and satisfies the sorting inequality;
- a lattice with a metric satisfying the sorting inequality is complete as soon as its monotone Cauchy sequences converge;
- a lattice with a positive valuation is modular;
- an isotone valuation descends to a positive valuation on the separation quotient;
- the real-valued lattices are exactly the metric lattices whose metric is complete, and in them monotone nets with bounded val converge to their joins.

On continuous rank lattices it then treats:

- closed sets and closed sublattices: every nonempty closed sublattice, ranked by val minus its value at its least element, is again a continuous rank lattice;
- val-preserving maps, with existence and uniqueness of the extension of a monotone val-preserving map from a dense sublattice;
- the outer part of an interval family over subsets of ℝ, which is additive on finite unions and bounded by c times Lebesgue outer measure.

These are the general lattice facts that the filtration roadmaps of the family use. ContinuousRankLatticesAndFiltrations states their special cases for its lattices, and its later Parts use the same maps and closed sublattices. Stating the facts once, at the generality the arguments need, means the filtration roadmaps do not reprove them.

## Roadmaps this one depends on that are still pull requests

- ContinuousRankLatticesAndFiltrations, at its open head. Earlier in the merge order. Sections used: §§1.1 and 1.3, on `*Needs:*` lines; §§1.2 and 1.4, in remarks and Checks only.

No other roadmap is a supplier. ContinuousRankLatticesAndFiltrationsPartII comes later in the merge order and is cited only under "Scope and ownership", on no `*Needs:*` line. VonNeumannAlgebras, on main, is cited only under "Scope and ownership", for V5.LatticeFinite.

## What moved from the Lean file to the README

Nothing. The package's `Suggested.lean` already met the Lean form, and it is ported byte for byte:

- it states the 12 headline theorems with `sorry`, all statable at the pins;
- it has 8 definitions with real bodies, each needed to state a headline;
- it has no padding, no sorry'd data, no `set_option`, no `variable` and no `lemma`, and every declaration has a docstring.

**Imports.** I appended `#min_imports` temporarily and built. It reported that the imports are minimal and could be normalised to `Mathlib.MeasureTheory.Measure.Haar.OfBasis` plus `TauCeti.Topology.Algebra.SeparationQuotient.Lattice`, the other five being transitive. I kept the seven explicit lines: each names a module the file uses, and the gate accepts them. A temporary `rfl` check confirmed that `volume` on ℝ is `Real.measureSpace`, which `Haar/OfBasis.lean` defines at the pin (line 320).

**Signatures.** I appended `#check @name` for all 20 declarations to the module temporarily, built once, and then restored the file. I compared each elaborated type with its README statement:

- every binder is in the declaration's own signature, as the file has no `variable` line;
- in 6.2, `L′` carries no metric;
- in 5.3, the existential `BoundedOrder S` is the instance used by `IsContinuousRankLattice`;
- in 7.2, (M) and (S) both carry `u < v`, `0 ≤ c`, `0 < ℓ k` and `ℓ → 0`, and the conclusion is in `ℝ≥0∞`.

None of the signatures changed.

## Supplier replacements and duplication removals

None needed. Every restatement and ownership point checked out:

**Restated definitions.** `IsRealValuedLattice`, `IsContinuousRankLattice` and `rankDist` are restated from ContinuousRankLatticesAndFiltrations. I compared them with that roadmap's `Suggested.lean` at its open head: the bodies are identical field by field, in this roadmap's own namespace, so no fully qualified name is shared. The restatement is needed because the gate refuses an import of another roadmap's module. The README says so in its Conventions.

**Library sweep.**
- No pinned Mathlib or Tau Ceti declaration states a target here. The library near-matches list has no match for any of the 20 declarations; its only hits are generic `StrictMono`, `SeparationQuotient.mk` and `BoundedOrder` lemmas.
- I searched the pinned sources by object: sorting inequality, isotone and positive valuations, metric lattice, outer part.
- Every backticked library name in the README resolves at the pin, in the file the supplier contracts give. `Maximal` and `zorn_ge_nonempty₀` are generated by `to_dual` in the files named. `Besicovitch.instHasBesicovitchCovering` is at `BesicovitchVectorSpace.lean` line 500.
- The Tau Ceti names resolve in the three files named: `SeparationQuotient.instLattice`, `mk_sup`, `mk_inf`, `monotone_mk`, `TauCeti.FiniteMeasuredSets.dist_def` and `TauCeti.IsSubmodular`.

**Sweep against main and the open roadmap pull requests.** I used `roadmaps grep` over all 412 open heads and main. These terms match nowhere outside this roadmap: "sorting inequality", "isotone valuation", "val-preserving", "dense sublattice", `SupConvergenceClass`, "monotone Cauchy", `SeparationQuotient.instLattice`, and the declaration names. The hits for "positive valuation", "metric lattice", "outer part" and "modular function" are unrelated uses: valuations of fields, integral and geometric lattices, outer parts of integrals, modular functions of groups.

**Closest roadmaps.**
- ContinuousRankLatticesAndFiltrations states, for real-valued lattices, the special cases of 2.1, 2.2, 3.1 and 3.2. Its §1.2(c) is the joint Lipschitz inequality. Each such place here says so in one clause, and the Scope section lists the pairs. This roadmap states them without the limit conditions, so they are kept variants and no removal is needed. Its §11.3 ("Separation") concerns measured systems, not lattices, and does not overlap 3.3.
- ContinuousRankLatticesAndFiltrationsPartII §8.2 takes the same maps and states f(⊥) = ⊥ and a rel bound. PartII comes later in the merge order, so this roadmap is the owner of the class of val-preserving maps and of 6.1 and 6.2, as its Scope section says. Its §10.2 uses a greatest element of a closed sublattice, which 5.3(a) provides.
- LatticeSystemsWithRealScalingAndPlaces and EntropyProfilesAndGaussianModels share nothing with this roadmap.

**Board packages.** I searched them by object as well. The design of ContinuousRankLatticesAndFiltrationsPartIV, later in the merge order, consumes §§2.1(e), 2.2, 2.2(e), 2.2(g) and 2.3(b) of this roadmap. All of these ids are kept unchanged.

Ownership against open pull requests was checked through `roadmaps grep` and the sibling checkouts named in the brief: those of ContinuousRankLatticesAndFiltrations and ContinuousRankLatticesAndFiltrationsPartII.

## Review remarks and fixes made as an upstream reviewer

The accepted review (REV-PKG) raised C01, C02, N01 and N02:

- **C01**: the supplier contract puts `SeparationQuotient` in `Topology/Defs/Filter.lean` and `SeparationQuotient.lift` in `Topology/Inseparable.lean`. Already applied in the package text, and verified at the pin.
- **C02**: the Conventions say "Layers 5 and 7 take a continuous rank lattice with its complete-lattice structure. Layer 6 takes continuous rank lattices with their bounded-lattice structure only." Already applied.
- **N01**: the remark after 2.2(d) is reworded in the roadmap's own words. Already applied.
- **N02: applied here.** In the Check "A constant valuation" of 3.3, old: "A constant function k is an isotone valuation with rd = 0, and L̄ is a point with v̄ = k." New: "On a nonempty lattice L, a constant function k is an isotone valuation with rd = 0, and L̄ is a point with v̄ = k. For empty L, L̄ is empty." Mathlib's `Lattice` allows the empty type, and the old Check was false for it.

All the red-team remarks of both rounds were already applied in the package; I checked each against the text.

Reading the whole README as an upstream reviewer, I found nothing else a mathematician would flag. The recomputations are in the table below.

**Form.**
- The README is already in the current shape: Summary overview, Conventions, Layers 1–7 each ending with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References.
- The overview is about 670 words, comparable to VonNeumannAlgebras and AlgebraicCurves on main (about 700 each), so I left it unchanged.
- No id was renumbered and no section tag exists.

`metadata.toml` (`topic = "math.RA"`, `core = true`) follows the folders on main. This is lattice theory, which is algebra, so `core = true` is right.

### Adversarial pass (recomputed at the port)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) route | x′ = x, p > 0 | 0^p = 0; d(x⊓y, x⊓y′)^p ≤ 0 + d(y, y′)^p, so d(x⊓y, x′⊓y′) ≤ d(x, x′) + d(y, y′) through x′⊓y | holds | none |
| 1.1 Checks | subsets of {1, 2} at (∅, {1}, ∅, {2}) and (∅, {1,2}, {1}, {1}); p = 0; skewed Boolean lattice | 0^p + 2^p against 2 fails for p > 1; 1 + 1 against 2^p + 0 fails for p < 1; at p = 0 both sides are 2 (rpow x 0 = 1); d(⊥, a) = 1 > 0 + ε | holds | none |
| 1.2 route and Check | geometric constants; lattice of atoms a_n | d(J_n, J_(n+1)) ≤ 2^(−n) + 2^(−n−1) + 2^(−n−1) = 2^(1−n); atoms: left side 1 + 1 = 2, right side abs(1/n − 1/m)^p < 1; chains have at most 3 elements | holds | none |
| 2.1(g), (h) | general; pentagon 0, 1, 1, 1, 2 | rel(a, c) ≤ rel(b ⊔ c, c) = val(b ⊔ c) − val(c) = rel(b, c); (h) reduces by (V1) to val(a⊓b) + val(a′⊓b′) ≤ val(a⊓a′⊓b⊓b′) + val((a⊔a′)⊓(b⊔b′)); pentagon rel(c, a) = 0 with c ≰ a | holds | none |
| 2.2(c) | K² with a = ℓ₁, b = ℓ₂, c = 0 and c = ℓ₃; identity from (V1) | 1 + 1 = 2; 2 + 2 = 4 ≠ 2 with (ℓ₁ ⊔ ℓ₃) ⊓ ℓ₂ = ℓ₂ ≰ ℓ₃; the identity needed is val(c) + val(a⊓b) = val(a⊓c) + val(c⊓b), from (V1) on (a ⊔ c, b), (a, c) and (a, b) | holds, (V2) unused | none |
| 2.2(i) | [0, 1], k = 1 | dual rel at (0.3, 0.7) = val(0.7) − val(0.3) = 0.4 = rel(0.7, 0.3); dual rd = (k − val(a⊓b)) − (k − val(a⊔b)) = rd | holds | none |
| 3.1 equivalence | chain 0, 1/2, 2, 3; decreasing val on 0 < 1; empty L | rd(1, 3) = 5/2; rd(0, 1) = −1, not a metric; for a < b and rd a metric, val(b) − val(a) = rd(a, b) > 0; empty L: both sides hold | holds both ways | none |
| 3.2 Check, 4.1 Check | subgroups of ℤ, val(nℤ) = Σ_p 2^(−p)·2^(−v_p(n)) | (V1) by min and max of v_p under gcd and lcm; rd(2ⁿℤ, 2ᵐℤ) = (2^(−n) − 2^(−m))/4; limit value Σ_(p odd) 2^(−p) > 0 = val(0) | holds | none |
| 3.3 Checks | pentagon; constant k on empty and nonempty L | classes {0}, {a, c}, {b}, {1} with values 0, 1, 1, 2; for nonempty L, rd = 0 and L̄ is one point; for empty L, L̄ is empty | the Check was false for empty L | N02 applied |
| 4.2(b) | non-directed {ℓ₁, ℓ₂} | Ici ℓ₁ ∩ Ici ℓ₂ = ∅ in the subtype, so the filter of tails is ⊥ | holds | none |
| 5.1, 5.3 | (1/3, 2/3] in [0, 1]; {ℓ₁, ℓ₂}; S = {ℓ₁} | meet 1/3 is not in the set; meet 0 is not in the set; val − val(ℓ₁) = 0 at the least element, and val itself would give 1 | holds | none |
| 6.2 | S = [0, 1) into [0, 2]; S = {0, K²}; one-point L | val′(⊤) = 2 ≰ 1 = val(⊤), and the extension sends 1 to 1 ≠ 2; two extensions; one-point L: val′(⊤′) ≤ 0, so ⊤′ = ⊥′ and the map is unique | hypotheses needed; holds | none |
| 7.1 Lebesgue example | admissible sets; U = ℚ; U = {x} | inf of λ(O ∩ [0, 1]) over open O ⊇ U is λ*(U ∩ [0, 1]), enlarging O by the open ℝ ∖ [0, 1]; P_e(ℚ) = ⊥ but ⊥ is not admissible; P_e({x}) = ⨅_ε [(x − ε, x + ε) ∩ [0, 1]] = ⊥ | holds | none |
| 7.2 | c = 0; λ(U) = ∞ with c > 0; radii; covering | c = 0: e = ⊥ for 2δ < ℓ_k, so P_e(U) = ⊥ and 0 ≤ ofReal 0 · λ(U) = 0; c > 0: the right side is ∞; c·ℓ_k/M < 2r < 2r′ < ℓ_k gives val ≤ c·ℓ_k < 2M·r; [y − δ, y + δ] ⊆ [x − r′_x, x + r′_x] for δ < r′_x − r_x when abs(y − x) ≤ r_x | holds | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes, at its open head | yes | conditions (i)–(iv), continuous rank lattices |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (c): a real-valued lattice is complete for rd |
| 4.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | (b): the value of a directed join is the supremum; (d): the complete-lattice structure |
| 5.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | definition; (d), and (e) for intervals |
| 6.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definition, val(⊥) = 0 |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definition |
| 7.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | (d): complete lattice and b ⊔ ⨅_i a_i = ⨅_i (b ⊔ a_i) for codirected families |

The citations outside the needs lines also resolve as described:
- ContinuousRankLatticesAndFiltrations §§1.2(a)–(c), 1.4(b) and 3.4 (the first case, with f(⊥) = ⊥);
- ContinuousRankLatticesAndFiltrationsPartII §8.2 and §10.2(b);
- VonNeumannAlgebras V5.LatticeFinite (main, README line 1685).

## Unresolved, and notes for the maintainers

Nothing in the roadmap is unresolved. The accepted review left three notes for the human reviewers. They do not block the roadmap and nothing was changed for them:

- Scope: Layers 1 and 5–7 rest only on LSABC26, an unrefereed, machine-written Lean repository.
- Downstream: the downstream uses named in the README are files of that repository, not roadmaps.
- Licence: the bodies of `SatisfiesSortingInequality` and `intervalOuterPart` agree with two definitions of LSABC26, up to the exponent's type and the restriction to [0, 1]. Their names differ, and that repository's licence was not read.

Main moved from `28a5bd6` to `0e0290e` after the branch point. The gate against `origin/main` and the resolver against `0e0290e` both pass.


Pull request: #7443 (roadmap/continuous-rank-lattices-and-filtrations-part-iii at 941929c)
