# PKG-RankGapsOnThickCrossesPartII

The accepted design is expanded into the roadmap folder:

- `README.md`;
- `Suggested.lean`;
- `metadata.toml` (`topic = "math.AG"`, `core = true`);
- `sources.toml`;
- `additions.json`;
- this report.

`design/plan.json` is unchanged. The README keeps the design's sections, ids, routes and order. The changes are the corrections and review notes listed below, the Lean names, and the house-style notation.

## Headline theorems

| headline | section | Lean | status |
|---|---|---|---|
| Two lattices: the exact sequence 0 → H⁰ → E(U) ⊕ ∏ Ê_s → ∏ Ê_s[1/f_s] → H¹ → 0 and H^i = 0 for i ≥ 2 | 0.11 | none | not statable: the stalk E_s as an O_(X,s)-module (see below) |
| The principal law | 8.5 | none | not statable: Godement cochains, panels, twisted bundles |
| The detection law | 12.4 | `detection_law` | stated, with `sorry` |
| The score gap on a board | 14.3 | none | not statable: boards, levels, warps, vacuum bases, charged data |
| Bounded exponent | 15.3 | none | not statable: boards, levels, admissible families, frames and letters |

The module docstring also names three laws that OAI26lib states as classes: the expansion law 8.3, the geometric gap law 14.1 and the push law 15.1. They are steps of the route rather than Summary headlines. Each is listed in the docstring with what it lacks.

**What 0.11 lacks.** Every clause of 0.11, and also its hypotheses, uses the stalk E_s of a quasi-coherent module as a module over O_(X,s), and its base change to the completion. At the Mathlib pin the stalk of a sheaf of modules on a scheme exists only as an abelian group, through `TopCat.Presheaf.stalkFunctor` in `Mathlib/AlgebraicGeometry/Modules/Sheaf.lean`. Neither pin gives it the module structure. The design's Conventions said that clause (b) "needs nothing more" and could be stated with Mathlib's stalks. That is corrected: stating (b) would require restating the module structure as unproved data, which a Lean statement file may not do.

**Design statements left out of the Lean file.** The design's Conventions also proposed stating 0.12, 8.2 and 11.2. These are steps, not Summary headlines, and `Suggested.lean` states headlines only. The README's "Formal statements" convention says so.

## Statements whose home is a supplier: sections of this roadmap

0.11 (the two-lattice sequence) and 0.12 (monomial bases over R-th powers) are general facts.

- **0.11** belongs in SchemeAndStackFoundations Layer 2, beside the localisation triangle and excision of its §2.7.
- **0.12** belongs in SchemeAndStackFoundations Layer 0, beside the scheme Frobenius of its §0.29.

Each section opens with a sentence that says so. Each is written in that roadmap's generality: 0.11 for any noetherian scheme and any quasi-coherent module, and 0.12 for any commutative ring. So each can move unchanged. `additions.json` records both, with this roadmap as `supplier`, layer "Layer 0: General inputs: two lattices, monomial bases, factoring through free modules", ids 0.11 and 0.12, and no unit files.

**Why not supplier units.** This run first wrote them as SchemeAndStackFoundations units:

- §2.26, at the end of Layer 2, where §2.25 is the last id;
- §0.32, at the end of Layer 0, where §0.31 is the last id.

It also cited them from 8.2 and 8.5. The package-lane section check writes only this README into its clone and applies no supplier unit, so both citations were refused:

```
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:282: SchemeAndStackFoundations §0.32: not in the README
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:460: SchemeAndStackFoundations §2.26: not in the README
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 2 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`additions.package_problems` requires that very citation for a supplier unit, so the two checks cannot both pass with units. Two earlier packages on this board met the same contradiction and were refused for it: TorsorPointsAndPairingIncrementsForTateShafarevichClasses and EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII. Both were repaired with sections of their own that say where each statement belongs. The accepted plan here has `gaps = []`, and the accepted design already had 0.11 and 0.12 as sections of this roadmap naming their homes. So this realisation follows the plan rather than re-planning.

**For maintainers.** If a later port moves them, 0.11 goes to SchemeAndStackFoundations Layer 2 as the next free id (2.26 at main 8c9484b), and 0.12 to Layer 0 as the next free id. Open pull request #4629 also adds an SSF §0.32 (G-rings under strict henselisation), so 0.12 would take 0.32 or 0.33, whichever is free. The citations from 8.2, 8.5, the Dependencies and the contracts follow the moved ids.

0.13 (factoring through free modules) belongs beside RankGapsOnThickCrosses §0.4. That roadmap is a board package, not on main, so 0.13 is stated here with a sentence saying where it belongs, as the brief requires.

## What the README could not support, and corrections

- **0.11 in Lean.** Not statable at the pins; corrected in the Conventions (see Headline theorems).
- **Supplier units.** Not supportable by the package-stage section check (see above). 0.11 and 0.12 stay sections here.
- **The design's Summary** listed the two-lattice sequence as a headline. That is kept. The neighbours paragraph now says that SchemeAndStackFoundations is where 0.11 and 0.12 belong.
- **0.12, duplication.** The design restated the polynomial case of 0.12(i) and proved several variables by induction. Tau Ceti's `TauCeti.MvPolynomial.basisExpand` (`TauCeti/RingTheory/MvPolynomial/Expand.lean`) is that basis, for any set of variables. So the polynomial case is now cited, not restated: `basisExpand` and `TauCeti.Polynomial.expandBasis`.
  - (i) now states only power series, in finitely many variables.
  - A new Check shows why finitely many: with infinitely many variables, Σ_i x_i has nonzero components at infinitely many basis monomials.
  - The route names Mathlib `MvPowerSeries.expand`, `MvPowerSeries.order_expand`, `PowerSeries.order_expand` and `Module.Basis.smulTower`, and Tau Ceti `LaurentSeries.expand`. Each was opened at the pin.
  - The Needs line no longer lists SchemeAndStackFoundations §0.29 (C01). It lists the library declarations only.
- **0.11, the double-line Check.** Its last step cited the divisor sequence of RankGapsOnThickCrosses §0.6. It now uses the sequence 0 → O_L(−1) → O_X → O_L → 0 of the reduced line L, which gives χ = 0 + 1. That keeps 0.11 in its supplier's generality. The RankGapsOnThickCrosses §0.6 contract drops "and in a Check of 0.11".
- **0.11, the route.** The completion step now also cites the flat excision of SchemeAndStackFoundations §2.7, which states it for Noetherian rings, beside the two Stacks lemmas.
- **8.2(ii).** The design said "for m ≥ 0" for the x-order clause; the filed text says it for every m. Restored as "for every m (for m ≤ 0 both sides always hold)", with the computed check below.
- **Algebraically closed forms.** The filed statements over algebraically closed fields are kept as "In particular" clauses beside the design's separably closed generalisation, in 8.3, 8.5, 9.3, 13.2(ii) and 14.1. In 8.3 the clause reads "for a tilt T over k with c_T = 1, e_m(T^*f) is the inflation by r of e_n(f)". This is the filed statement, corrected (FT1 below).
- **Lean names.** The Layer 10 opening and 10.1–10.5 now name the Lean declarations; 12.4 names `detection_law`. The Conventions bullet "Formal statements" is rewritten to match the Lean file.
- **Notation.** Brace sub- and superscripts outside code spans (529 pairs, the gate's `tex` count) are written with parentheses (ρ^(q+1), L_(H^t)), as in the other packages on this board. No formula changed otherwise.
- **0.13 Example.** On ℙ¹, O(−a) → O(a) factors through O^(a+1). This checks (ii) with constant 0.
- **Scope.** AlgebraicCurves §4.2 (repartitions) is compared under "Not in this roadmap": it describes the index of speciality by repartitions at all places, while 0.11 and 8.5 work at finitely many points. Nothing is deduced from it.
- **Contracts.** The Mathlib, Tau Ceti and SchemeAndStackFoundations lists match what the sections use. Mathlib `Polynomial.expand` and `PowerSeries.expand` were removed because no section uses them. Added:
  - Mathlib `MvPowerSeries.expand`, `MvPowerSeries.order_expand`, `Module.Basis.smulTower`, `Submodule.pi` and `Module.finrank` (the last two for the Lean statement);
  - Tau Ceti `TauCeti.MvPolynomial.basisExpand` and `LaurentSeries.expand`;
  - SchemeAndStackFoundations §2.7 "and flat excision".

**Review notes of REV-DESIGN~5, applied.**

- **C01.** SchemeAndStackFoundations §0.29 is gone from 0.12's Needs.
- **C02.** "The proposed TwistedBundlesAndHermitianPencilsPartIV/PartV" in the Summary, Downstream consumers and Scope. DivisorClassesOnSurfacesOverFiniteFields is a board package too, so it is also "the proposed".
- **C03.** The 13.2 Check is retitled "Where large A enters the route of (i)", with values for K₀ = 3, and says that it exhibits no failing board.
- **C04.** The Layer 10 opening says that a slot is a triple of subspaces as in RankTestsAndBlockApproximation §8.1, here for any C, and that tests, ranks and scores are used only for finite-dimensional C.
- **N01.** Conventions and the Layer 0 opening say that Layer 0 sections are cited by number only, and that RankGapsOnThickCrosses' own §0.11 is always cited with its name.
- **N02.** In 9.4 the scalar is γ ∈ k^× (digits of type (R, γ), s_γ, act = β_R ∘ s_γ). The margin reads "b + c(p), with the carry c(p) of 8.2".
- **N03.** The q = 4 control of 11.1 names "F the projection onto the constants".
- **N04.** 9.2 is added to the Needs of 13.2 and 14.1 and to the Dependencies of Layers 13 and 14.

## Notions moved down from later roadmaps

None. Frames, letters, hits and compressed families (15.2) are defined here, as the filed text asks. The proposed TwistedBundlesAndHermitianPencilsPartIV would consume them, and the Downstream consumers say so.

## Duplication removals

- **0.12(i), polynomials.** Cited to Tau Ceti `TauCeti.MvPolynomial.basisExpand` and `TauCeti.Polynomial.expandBasis` instead of being restated (above).
- **0.11.** The localisation triangle, excision and flat excision of SchemeAndStackFoundations §2.7, and the vanishing on affines of §2.6 (Tau Ceti `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`), are cited, not restated.
- **8.5.** A sentence this run had added to the Frames step re-derived the local cohomology computation of 0.11. It was removed again; 8.5 cites 0.11.
- **The Lean restatement of RankTestsAndBlockApproximation §8.1.** This is unavoidable, since a roadmap file cannot import another. It was compared with the supplier's `Suggested.lean` with docstrings and comments stripped. The code is identical except for:
  - a `section Detectors` wrapper;
  - the bound variable of `output`'s set, `y` for `x`;
  - an explicit `(… : ℝ)` cast in `score`, which elaborates to the same term.

  The names are in this roadmap's namespace.
- **Overlaps.** Computed against main and the open pull requests: no other roadmap states the two-lattice sequence, monomial bases over R-th powers, or the detection interface. The closest in vocabulary are listed under ownership.

## Adversarial pass

"Toy" is the toy stage of the Layer 10 Examples: C = k of characteristic 2, q = 2, 𝔞 = 0, F = id, one twist with μ = 1, no symbols, ι a point.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.11, double-line Check | X = {x² = 0} ⊂ ℙ², S the point at infinity | kernel k (a(1/u) ∈ k[u^(−1)] ∩ k[[u]] = k; b(1/u)/u ∈ u^(−1)k[u^(−1)] ∩ k[[u]] = 0); cokernels k((u))/(k[u^(−1)] + k[[u]]) = 0 and k((u))/(u^(−1)k[u^(−1)] + k[[u]]) = 0; χ(O_L(−1)) + χ(O_L) = 0 + 1 | χ(O_X) = 1 on both sides | Check justified without RankGapsOnThickCrosses §0.6 |
| 0.11, Example | ℙ¹, S = {0, ∞}, E = O | kernel: f ∈ k[t, t^(−1)] with f ∈ k[[t]] and f(1/u) ∈ k[[u]] forces f ∈ k; cokernel: (α, β) is hit by f = α₋ + β₋(t), as α − f ∈ k[[t]] and β − f(1/u) ∈ k[[u]] | h⁰ = 1, h¹ = 0 = h¹(O_ℙ¹) | none |
| 0.12(i), finitely many variables | Σ_i x_i in infinitely many variables, R = 2 | nonzero component at each of the infinitely many basis monomials x_i | not a finite combination: the restriction is needed | new Check |
| 0.12(ii), orders | R = 2, g = y^(−1), e = 1; m = −1 and m = 0 | x·x^(−2) = x^(−1): −1 ≥ −2 and −1 ≥ −1 both true; at m = 0 both false | agrees | none |
| 0.13(ii), Example | ℙ¹, a = 1, f = x² + xy + y² | g = (x + y, y), h = (x, y): x(x + y) + y·y = f | factors through O² | new Example |
| 8.2(ii), x-order for every m | R = 2, n = 2, f_(1,0) = x, other f_p = 0; m = −1, 0, 1, 2 | τ_2(f) = x·β_2(x) = x³ in 𝒥_4, x-order 3; 3 ≥ 2m iff m ≤ 1; min x-order of the f_p is 1, and 1 ≥ m iff m ≤ 1 | agrees for every m | "for every m" restored |
| 8.3, inflation along a tilt | tilt T of scale r with c_T = c ≠ 1 (k = 𝔽₄, c a generator), f = x | e(T^*x) = c·x^r; Inf_T(e(x)) = β_r(s_c(x)) = c·x^r; inflation by r alone gives x^r | the filed "inflation by r" fails for c ≠ 1; Inf_T holds | clause "with c_T = 1" (FT1) |
| 9.4, renamed scalar | R = 1, γ = 1 | [1]² = {(0, 0)}, c(0, 0) = 0, 𝔭 = 𝔰 = id, μ_b = b | consistent, and c(p) now names only the carry | N02 |
| Layer 10, slots over any C | C = k[t], ι a point | `Slot` has fields `H`, `V`, `Hplus : Submodule k (ι → C)` and no finiteness | defined for every C | C04 |
| 11.1, q = 4 control | k = 𝔽₂, C = k[ε]/(ε²), 𝔞 = (ε), F(a + bε) = a | F((a + bε)(a′ + b′ε)) = aa′ = F(·)F(·), F(ε) = 0; 𝔞⁴ = 0; 0 < 1 < 4; λ_0² = 0; u_0² = 1 + 2λ_0 + λ_0² = 1 | a stage; ν_0 = u_0 = u_0^(−1) | N03 |
| 11.2 and 12.4, toy | toy, S₀ with H = V = H⁺ = k, S with H = H⁺ = k and V = 0 | 6 cross, 2 pair, 1 full check, each with relation U = k: raw = 1 + 9 = 10; tail(2) = 0; padding 1 + 1 = 2 and 1 + 0 = 1; answers = W, of dimension 1; rank 10 + 2 − 1 = 11 and 10 + 1 − 1 = 10; ρ = 1 | 10 + 1 ≤ 11, with equality | none |
| `detection_law` on the toy | `Stage` with q = 2 = 2¹, `CharP k 2`, `ideal = ⊥`, `frob = id`, one twist, no symbols | `ideal_pow`: ⊥² = ⊥; `frob_eq_zero` on ⊥; vacuum structure σ = {∗}, v = 1, density 1/1; S charged ((k + 0) ∩ (0 + 0) = 0); domination: dim_n 1 ≤ 1 and 0 ≤ 1, codim Π = codim Γ = 0 on both sides | hypotheses satisfiable; conclusion 10 + 1 ≤ 11 | none |
| 10.1, characteristic 0 | k = ℚ | `eq_pow` needs `CharP ℚ p` for a prime p, which fails | no stage, as the Check says | none |
| 13.2(i), where large A enters | K₀ = 3 | layer i = 5: ⌊5/2⌋ − 3 = −1; layer i = 6: 3 − 3 = 0 | the route needs A ≥ 2K₀ = 6 | C03 |
| 14.3, scale window | q = 2, n = 6 | 6^40 = 2^103.4…, 6^41 = 2^105.9…; 2^104 and 2^105 lie in [n^40, n^41] | a power of q exists | none |
| 15.2, Frobenius rank | k = K(s), p = 2, e = 1 | ρ_1 = 2²·[k : k²] = 4·2 = 8; basis s^a u^b v^c, a, b, c ∈ {0, 1}: 2³ = 8 | agrees; r·p^(2e) = 4r would be wrong | none (design correction, FT2) |
| 15.10, sizes | n = 6, c = 0, d = m = 3, w = 6, R ≤ n^41 | R² ≤ n^82 with K = 82 + 52·0 = 82; Rm(6n² + n³)·2d·n^20 ≤ R·n^26 ≤ R² for R ≥ n^26 | holds | none |

## Lean file

**Elaboration.** `lake env lean` on the file, from the content checkout, prints exactly one message:

```
Suggested.lean:343:8: warning: declaration uses `sorry`
```

That is one `sorry` warning, on `detection_law`, and no other message.

**Contents.**

- Imports: `Mathlib.Algebra.CharP.Defs`, `Mathlib.Basic.Real.Basic`, `Mathlib.LinearAlgebra.FiniteDimensional.Defs` and `Mathlib.LinearAlgebra.PiTensorProduct.Basic`, as `#min_imports` reported.
- No `set_option`, no `lemma`, no sorry'd data. Every declaration has a docstring, and the namespace is `TauCetiRoadmap.RankGapsOnThickCrossesPartII`.
- 27 named declarations:
  - restated from RankTestsAndBlockApproximation §8.1: `Pos`, `Slot`, `Tag`, `Slot.space`, `DetectorTest`, `DetectorTest.output`, `DetectorTest.score`;
  - Layer 10: `Stage`, `Stage.fil`, `Stage.IsTwistStable`, `pair`, `pairSpan`, `Stage.frobAt`, `Stage.graph`, `Stage.graphSpan`, `sign`, `Off`, `dropAt`, `Stage.Recovery`, `Stage.VacuumStructure`, `Stage.VacuumStructure.density`, `Stage.Charged`, `Stage.branchDim`, `pairDefect`, `Stage.graphDefect`, `Stage.Dominates`;
  - the theorem `detection_law`.
- Every name appears in the README at its section, and every backticked name the README presents as this roadmap's is declared here; the gate's `readme-ids-missing` is 0.

**`#check` binder comparison.** `#check @name` ran for all 27 declarations and the field `Stage.VacuumStructure.recovery`. `detection_law` elaborates to:

```
∀ {k C : Type} [Field k] [CommRing C] [Algebra k C] [FiniteDimensional k C] {q : ℕ} (s : Stage k C q),
  ∃ T, ∀ (ι₀ ι : Type) [Fintype ι₀] [Fintype ι] [Nonempty ι₀] [Nonempty ι] (S₀ : Slot k C ι₀)
    (V : s.VacuumStructure S₀) (S : Pos q → Slot k C ι),
    0 < V.density → s.Charged S → s.Dominates S₀ S → T.score S + V.density ^ (q + 1) ≤ T.score fun x => S₀
```

This is 12.4 clause for clause:

- any field;
- a finite-dimensional commutative algebra;
- any q and any stage;
- one test chosen before the slots;
- nonempty finite index sets;
- a vacuum structure of density ρ > 0;
- a charged family dominated by S₀;
- score_T(S) + ρ^(q+1) ≤ score_T(S₀, …, S₀).

The definitions' binders match 10.1–10.5. `Stage.eq_pow` is "q is a power of a prime p with `CharP k p`"; `Stage.wt_pos` and `wt_lt` give 0 < wt < q; `Stage.ζ_mem` gives ζ_z ∈ 𝔞^(wt z). Nothing changed after the comparison. This run only added the 0.11 paragraph to the module docstring, after which the file was re-elaborated with the result above.

## Checks

**Dependency check**, on the final README:

```
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

**Section check**, on the final README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The RankTestsAndBlockApproximation citations that the previous review judged false positives now resolve, because the check reads that roadmap at its open pull request head.

**Full gate**, on a scratch shared clone of content main 8c9484b holding this folder's `README.md`, `Suggested.lean` and `metadata.toml`, with `--base` that commit:

```
gate RankGapsOnThickCrossesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=1 outside-folder=0 source-material=0 section-needs=0 section-check=0 FAIL
  dirty: ?? TauCetiRoadmap/RankGapsOnThickCrossesPartII/
```

`dirty=1` only records that the scratch clone's copy is uncommitted.

**Worker checks**, run with the worker's own Python:

- `additions.package_problems`: [];
- `gates.manifest_text_problems` on `sources.toml`, `additions.json` and `metadata.toml`: [];
- `tauceti-roadmap signs`: `signs: 0 problem(s)`.

**Citation leads.** The citation tool's two leads are false positives:

- "RankGapsOnThickCrosses §k.n" is the placeholder in the Conventions sentence that says how that roadmap is cited.
- RankTestsAndBlockApproximation §8.1 resolves at the head of its open pull request, as the section check shows.

## Filed text

FT ids refer to the doubts below. C/N ids are the notes of REV-DESIGN~5.

| filed section | mark | where, or why |
|---|---|---|
| Scope paragraph | reworded | Summary and its layer guide. Filed Layers 1–4 are Layers 8–9, 10–12, 13–14 and 15, with Layer 0 for the general inputs |
| Statuses (T1/T2) | reworded | Conventions, "Route detail: in full / outlined" |
| Owned elsewhere | reworded | Scope and ownership, Exact supplier contracts. Each RT section is cited at its current id, §§1.1, 1.3, 1.7, 4.1, 6.2, 8.1, 8.2, 8.7(b). SSF §§0.4, 2.11 and 3.3 and DivisorClassesOnSurfacesOverFiniteFields §§6–8, 11 are not cited: see the Needs rows and §16(c) |
| Conventions | reworded | Conventions. "k algebraically closed where expansions occur" is generalised to separably closed (Fields bullet), and the algebraically closed case stays in each statement as "In particular" |
| §8(a) | reworded | 8.1; inflation along a tilt is Inf_(r,c) with the constant c_T (FT1) |
| §8(b) | reworded | 8.2; the x-order clause for every m as filed; the route cites 0.12 |
| §8(c) | corrected: FT1 | 8.3, separably closed, with Inf_T; the filed algebraically closed form, with c_T = 1, is its "In particular" clause |
| §8(d) | reworded | 8.4 |
| §8(e) | reworded | 8.5, separably closed, with "In particular … algebraically closed"; route through 0.11 |
| §8 Needs, SSF §2.6 | cited: SchemeAndStackFoundations §2.6 | 8.5(iii), 9.3, 0.11 |
| §8 Needs, the two-lattice addition (filed at SSF §3.3) | moved | 0.11, stated here, belonging in SchemeAndStackFoundations Layer 2 beside §2.7. Generalised from curves proper over a field with E locally free to noetherian X and quasi-coherent E |
| §8 Needs, AlgebraicCurves §4.2 remark | cited: Scope and ownership, "Not in this roadmap", *Repartitions* | |
| §8 Needs, the monomial-basis addition (filed at SSF §0.29) | moved | 0.12, stated here, belonging in SchemeAndStackFoundations Layer 0 beside §0.29; polynomial case cited to Tau Ceti |
| §8 Needs, the clause on completed local rings of smooth k-schemes | NOT CARRIED | no section uses it: the digit basis (15.4) is built along the tilt from 15.1 and 8.2–8.4. It was not in the accepted design |
| §8 Needs, Mathlib HahnSeries | cited: Exact supplier contracts (`LaurentSeries`, `PowerSeries`) | |
| §8 Source / Status | reworded | Locator lines and "Route detail" |
| §9(a) | reworded | 9.1 |
| §9(b) | reworded | 9.2 |
| §9(c)(i)–(iv) | reworded | 9.3, separably closed, with "In particular … algebraically closed" |
| §9 route, factoring through a free module (CS/BoundFactor) | moved | 0.13, belonging beside RankGapsOnThickCrosses §0.4 |
| §9 Needs | cited: RankGapsOnThickCrosses §§2.3, 2.6, 6.3, 7.1; SchemeAndStackFoundations §2.6 | |
| §10(a) | reworded | 10.1, with C04 in the Layer 10 opening; "RT §10(a)" is RankTestsAndBlockApproximation §8.1 |
| §10(b) | reworded | 10.2 |
| §10(c) | reworded | 10.3 |
| §10(d) | reworded | 10.4 |
| §10(e) | reworded | 10.5 |
| §10(f) | same | 12.4, and `detection_law` in the Lean file |
| §11 | reworded | 11.1 (the system) and 11.2 (the test) |
| §12(i)–(iii) | reworded | 12.1–12.3 |
| §12(iv) | same | 12.4 |
| §13(a) | reworded | 13.1, separably closed |
| §13(b) | reworded | 13.2, with "In particular … algebraically closed" in (ii) |
| §14(a) | reworded | 14.1, with "In particular … algebraically closed" |
| §14(b) | reworded | 14.2 |
| §14(c) | same | 14.3 |
| §15(a) | corrected: FT4 | 15.1. "Y noetherian" is not needed (the filed text says the Lean does not use it); Y nonempty, which RankGapsOnThickCrosses §2.5 needs |
| §15(b) | corrected: FT2 | 15.2, with the Frobenius rank ρ_e for [k : k^p] finite and calm G; the caution on unspecified modules is kept |
| §15(c), definition | corrected: FT2 | 15.3, for [k : k^p] finite. Hypothesis (iii) is dropped as implied by the level, as the filed text itself says |
| §15(c), statement | reworded | 15.3(i): the filed "given the planar input" is the recipe exclusion over k (RankTestsAndBlockApproximation §6.2), with κ = 2^n from §8.7(b) |
| §15(d) step 1 | moved | 9.4, with N02 |
| §15(d) steps 2–3 | moved | 9.5 |
| §15(d) step 4 | reworded | 15.4 |
| §15(d) step 5 | reworded | 15.5 |
| §15(d) step 6 | reworded | 15.6 |
| §15(d) step 7 | reworded | 15.7 |
| §15(d) step 8 | reworded | 15.8 |
| §15(d) step 9 | reworded | 15.9 |
| §15(d) step 10 | reworded | 15.10 |
| §15 Needs, SSF §0.4 addition (f_* of a vector bundle, projection formula, base change) | cited: RankGapsOnThickCrosses §2.5 | 15.1(ii) builds the push in the cochain model and identifies it with the direct image of classes |
| §15 Needs, the further frame clause | NOT CARRIED | 15.1(ii) writes the push directly from a basis along f in the cochain model, so the frame form of the projection formula is not used. It was not in the accepted design |
| §15 Needs, SSF §2.11 addition (stalks of finite direct images) | cited: RankGapsOnThickCrosses §0.2 | the stalk clause of (EB), used in 15.1(i) |
| §15 Needs, RT §§1, 4(a), 10, 11(b) | cited: RankTestsAndBlockApproximation §§1.1, 1.3, 1.7, 4.1, 6.2, 8.2, 8.7(b); PlanarPricesInPositiveCharacteristic §6.4(c) | |
| §15 Needs, Mathlib rank–nullity, Scheme.Hom.finrank | cited: Exact supplier contracts (`LinearMap.finrank_range_add_finrank_ker`); SchemeAndStackFoundations §0.29 with its Tau Ceti relative-Frobenius rank | |
| §15 Source / Status | reworded | Locator lines |
| §16(a) | reworded | Scope and ownership, *Comparison with the manuscript* (Theorem 5.1, Corollary 7.2, Theorem 3.11, Lemmas 4.3–4.4, displays (2.1) and (3.2), with printed pages) |
| §16(b) items 1–5, 12, 15, 16 | reworded | the eight bullets of the comparison |
| §16(b) items 6–11, 13, 14 | NOT CARRIED | they compare proof devices of the manuscript with OAI26lib's (framed complexes, rank fractions, graph twists, reference bundles, branch frames, templates, the power P). The accepted design keeps only the differences of setting, form and scale, and no section names a manuscript counterpart. Item 8's "q^(−2m) in the Lean's proof" was also not verified |
| §16(c) | reworded (in part) | Downstream consumers: the proposed DivisorClassesOnSurfacesOverFiniteFields may name 8.3, 14.3, 15.1 and 15.3 |
| §16(c), the assembly lines of OAI26lib's exclusion class | NOT CARRIED | they describe the library's assembly in another roadmap; Scope excludes the arithmetic consequences |
| Why it matters | reworded | Summary |
| Known sources | cited: References [OAI26TCD], [OAI26lib]; `sources.toml` | |
| Licence class | cited: `sources.toml` (`licence_class`, `version_note`) | |

## Beyond the filed text

- **15.3(ii).** Bounded exponent over every algebraically closed field of prime characteristic, unconditionally, through PlanarPricesInPositiveCharacteristic §6.4(c) and RankTestsAndBlockApproximation §§4.1 and 6.2(a).
- **Separably closed fields.** The laws of Layers 8, 9 and 13, 14.1 and 15.7 hold for separably closed k, with the Fields convention and its 𝔽_p witness.
- **The constant c_T of a tilt** and the inflation Inf_(r,c). They match RankGapsOnThickCrosses §1.3, whose tilts carry two isomorphisms.
- **Generality of the Layer 0 inputs.** 0.11 is for any noetherian scheme and quasi-coherent module, with the vanishing (b) and the description (c); 0.12 covers power series in finitely many variables and the two-variable truncations (iii); 0.13 is stated as a general input.
- **The Frobenius rank ρ_e** and the restriction to [k : k^p] finite (15.2, 15.3).
- **The Lean statement of the detection law** and its Layer 10 definitions.
- **Checks and Examples** throughout, including the new ones of this run:
  - the 0.12 infinite-variable Check;
  - the 0.13 Example on ℙ¹;
  - the computed 13.2 values;
  - the reduced-line justification in 0.11.
- **The AlgebraicCurves §4.2 comparison** under Scope.

## Doubts about the filed text

- **FT1.** §8(a) and (c) say that e_m(T^*r) is the inflation by q of e_n(r) for every tilt of scale q over k. With RankGapsOnThickCrosses §1.3's tilts, which carry two isomorphisms with ratio c_T, T^*x = c_T·x^r. Then e(T^*x) = c_T·x^r, while inflation by r gives x^r. These differ when c_T ≠ 1: over 𝔽₄ with c_T a generator, the values are c·x^r against x^r. The filed form holds exactly when c_T = 1, which is how it is kept.
- **FT2.** §15(b) and (c) define hits and bounded exponent over any field of prime characteristic, with #M = r·p^(2e).
  - For k imperfect with [k : k^p] = 2, the absolute Frobenius has rank 8 at e = 1. So no push has an index of size 4r, every hit holds vacuously, and every family is compressed of degree 0.
  - For [k : k^p] infinite the Frobenius is not finite, and no push exists.
  - The design restricts to [k : k^p] finite and uses ρ_e. Over the algebraically closed fields of the theorem the two agree.
- **FT3.** §8 Needs files the two-lattice sequence under SSF §3.3, for curves proper over a field and locally free E. The statement and route need only noetherian X, U affine and the elements f_s. The natural home is beside the localisation triangle and excision of SSF §2.7, which is where 0.11 says it belongs.
- **FT4.** §15(a) assumes Y noetherian, which the filed text says the Lean does not use. 15.1 drops it and assumes Y nonempty, as the direct images of classes in RankGapsOnThickCrosses §2.5 require.
- **FT5.** §15(c)'s hypothesis (iii), g|_(D_m) = 1, follows from the level (RankGapsOnThickCrosses §2.8(i)), as the filed text says. 15.3 drops it, and its Check records this.
- **Numbering.** The filed citations "RT §10", "RT §11(b)" and "RT §4(a)" follow an older numbering of RankTestsAndBlockApproximation. The README cites the current §§8.1, 8.2, 8.7(b), 4.1 and 6.2, which the section check resolves.
- **§16(b) item 8.** The parenthesis "q^(−2m) in the Lean's proof" was not checked against OAI26lib and is not carried.

## Ownership against open pull requests

Computed from main 8c9484b and the heads of the open roadmap pull requests:

- No open pull request changes this roadmap.
- No cited id is dropped by an open revision.
- No cited id is defined only by an open revision. The exceptions are the two suppliers that are themselves open: RankTestsAndBlockApproximation (#7661) and PlanarPricesInPositiveCharacteristic (#7654), both resolved at their heads.
- The closest open roadmaps in vocabulary are PlanarPricesInPositiveCharacteristic (a supplier, score 0.14), PressureLawsAndTaggedPackets (0.11), ArithmeticTensorPricesPartII (0.11) and LocalGainOfThetaChains (0.08). None states the two-lattice sequence, monomial bases over R-th powers, stages, detector tests on stages or the detection law.
- No roadmap scores above 0 on results named and headings.
- SchemeAndStackFoundations has open revisions. #4629 adds an SSF §0.32 (G-rings under strict henselisation), which matters only if 0.12 is later ported there (see the note for maintainers). No open revision adds a two-lattice sequence or monomial bases over R-th powers.
- RankGapsOnThickCrosses is a board package, not on main or in a pull request. Its package review asks for supplier additions for its own general inputs. 0.13 here is written so that it can move beside its §0.4 unchanged.
