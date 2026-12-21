# PORT-DimensionModulesAndDefinableSubspaces

- Branch: `roadmap/dimension-modules-and-definable-subspaces`
- Head commit: `e84eda9d042a93ef1afcdfb26c91230621631021` ("DimensionModulesAndDefinableSubspaces: roadmap (README, Suggested.lean, metadata)"), one commit on top of `a47988c`, adding only `TauCetiRoadmap/DimensionModulesAndDefinableSubspaces/{README.md,Suggested.lean,metadata.toml}`.

## Build

`lake build TauCetiRoadmap.DimensionModulesAndDefinableSubspaces.Suggested`:

    Build completed successfully (2984 jobs).

5 warnings, all `declaration uses 'sorry'` (lines 173, 212, 309, 323, 390: the five headline theorems). No other warning.

## Gate

    gate DimensionModulesAndDefinableSubspaces: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)

Dependency check (`gate --depcheck … --movable`), full output:

    depcheck: 56 roadmaps, 194 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Sections check (`gate --sections … --base origin/main`), full output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)
    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

On the unmodified package text the same check printed only the `0 finding(s)` line. It did not read the CRLF and Part III citations then, because the package wrote them with no section sign (next section). It reads them now.

`roadmaps resolve` on the ported README: no cross-roadmap citation and no Lean name found nowhere. The 15 "Lean names found nowhere" in `scratch/citations.md` are this roadmap's own declarations. All are declared in `Suggested.lean`, and all elaborate (see `#check` below).

## Draft pull request body

This roadmap builds a linear algebra of subspaces with no elements given in advance. A *submodule calculus* over a commutative ring R has, in every finite arity, objects, R-modules hom(A, B) of matrices, a relative image tA + B and a relative preimage A ∩ t⁻¹B fixed by universal properties, and a monotone real value that is modular across the two operations. Examples are the subspaces of the powers of a vector space with dimension, and lattices over a discrete valuation ring with log volume. The first headline is a representation theorem: every *strict* calculus (an object below another of no smaller value equals it) is realised faithfully by submodules of the powers of one R-module, its module of points. This is built from compatible families over chains of covers, in the manner of the Freyd–Mitchell embedding. On top of it the roadmap develops the subspace lattices as metric lattices of a positive valuation, a codimension count over a well-founded order of constraints, and mass and rank–nullity formulas. It then identifies *dimension modules* (complete strict calculi normalised by dim ⊥ = 0 and dim ⊤ = #ι) with the finite-mass submodule systems of mass one of ContinuousRankLatticesAndFiltrations, in both directions. Lax maps, reductions and exact maps along ring maps are matched with the lax and rank-preserving morphisms of those systems. Last come labelled (positive primitive) formulas, definable subspaces and a clearing-of-denominators theorem over any localisation. Under that bridge, the continuous-rank-lattice theory of ContinuousRankLatticesAndFiltrations and its Part III applies to every dimension module, and DimensionModulesAndDefinableSubspacesPartII continues with completions, subquotients and log-volume functions.

## Roadmaps this one depends on that are still pull requests

- ContinuousRankLatticesAndFiltrations
- ContinuousRankLatticesAndFiltrationsPartIII
- RealisationOfMatrixRankFunctionals
- LatticeSystemsWithRealScalingAndPlaces

All four come before this roadmap in the merge order. No citation uses an id that only an open revision defines (`scratch/overlaps.md`: none, rechecked against the heads read below).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form:

- it states the five headline statements: 2.4, 4.3, 6.2(a), 6.2(b) and 8.5;
- its other declarations are only the definitions these need;
- it has no padding, no sorry'd data and no `set_option`;
- it imports individual Mathlib modules;
- its docstring names the headline that is not statable at the pins (6.2(c)) and the carrier that is missing, the module of points of 2.3.

I checked that 6.2(c) has no honest existence form. For the calculus of a system, the identity representation makes that form trivial. An arbitrary representation need not send ⊥ to 0: W ⊕ V with points(A) ⊕ V^ι is again a representation. So the content of 6.2(c) lies in the module of points itself, and the docstring's reading is correct. The file is byte-for-byte the package's file.

**`#check @name` comparison.** I appended `#check @name` for all 24 declarations to the file temporarily, elaborated it once with the permitted `lake build` command, and then restored the file; `cmp` confirms it is restored. I compared each elaborated type with its README statement:

- every hypothesis is present. This covers the commutative rings, `[Module R W]`, strictness, the representation, `WellFounded r`, the finite-mass structure, positive mass `rel Unit ⊤ ⊥ ≠ 0`, `[Algebra O R]`, `[IsLocalization M R]`, `𝒰 ⊆ Set.range U`, and the least and greatest labels;
- the existence witnesses carry their module instances;
- the file has no `variable` block, so no binder could be lost.

Nothing changed.

## Supplier replacements and duplication removals

- **No restatement removed.** The sweep was by object, run with `roadmaps grep` over main and the open heads. Search terms: Sylvester rank functions, positive primitive / pp-definable, Freyd–Mitchell, submodule calculus, relative preimage, rank module, dimension module, continuous geometry, definable subspace. Pinned Tau Ceti was checked for submodule systems, Sylvester ranks and `matrixAct`; its hits are the matroid ranks, the ranks of projective modules and an A∞ `matrixAct`, all other objects. No target of this roadmap is owned elsewhere or already in Mathlib or Tau Ceti.
- **Lean restatements kept.** `Suggested.lean` restates four ContinuousRankLatticesAndFiltrations definitions: `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` and `IsFiniteMassSystem`.
  - I compared them with that roadmap's `Suggested.lean` at the head of its pull request; the bodies are identical.
  - They stay because a roadmap's module cannot be imported and 6.2(a),(b) cannot be stated without them.
  - Their fully qualified names are in this roadmap's namespace, so they do not collide with the supplier's.
  - The README states none of them as a target and cites the supplier for each.
- **New citation.** The fourth Check of 6.1 says that rk(t) = dim(t⊤) is a Sylvester matrix rank function, and RealisationOfMatrixRankFunctionals §§6.3 and 6.4(a) give exactly that, in its one-label case. The Check now cites them, going through the measured system of 5.2 (an earlier section, so no cycle). I added the matching entries to the 6.1 Dependencies paragraph, the Scope bullet for that roadmap and its supplier-contract subsection. The Check itself stays.
- **Ownership against open pull requests.** I checked by object against the 58 open roadmap pull requests whose heads the brief provides, the roadmaps on main and the board's DimensionModulesAndDefinableSubspacesPartII design. The split between owners stays as the package has it:
  - valuations on lattices belong to Part III;
  - submodule and finite-mass systems to ContinuousRankLatticesAndFiltrations;
  - normal forms of lattice words and one-sided functionals to RealisationOfMatrixRankFunctionals;
  - lattice systems to LatticeSystemsWithRealScalingAndPlaces;
  - val-preserving maps to Part III §6.1;
  - the calculi, the representation, the bridge and the formulas to this roadmap.

## Fixes made while reading as an upstream reviewer

1. **Section signs on cross-roadmap ids.** 15 `*Needs:*` lines and Dependencies paragraphs cited supplier sections as `ContinuousRankLatticesAndFiltrations 10.1` or `ContinuousRankLatticesAndFiltrationsPartIII 2.1` (layers 2, 4, 5, 6, 7, 8). They now read `ContinuousRankLatticesAndFiltrations §10.1` and `ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2, 3.1 and 4.1`, and so on. Without the sign, the tools read ids such as 1.1, 1.3, 2.1, 2.2, 3.1 and 4.1 as this roadmap's own, and those edges were silently dropped. The sections check now reads them.
2. **2.1, third Check (lattice systems).** "There is no least or greatest subspace" was false in the empty arity, which has exactly one subspace. It now says that arity one has none, with the reason: by LatticeSystemsWithRealScalingAndPlaces §3.2(b), ind(shift_s o) = s takes every real value. The supplier-contract line for that roadmap now records the shift formula it uses.
3. **5.1, second Check.** "No least subspace … contains no 0" is now stated for arity one, for the same reason.
4. **Opening overview.** The neighbours paragraph is tightened and its Mathlib sentence dropped. The dimension-module bullet is merged into fewer sentences. No claim was added or removed. The lattice-system clause now says "of arity one".
5. **Review note N01** (the universe of R in the description of the module of points) was already applied in the package's Conventions; no change was needed.

## Citation table (changed and cited sections)

Each cited section was read at the head of its open pull request: ContinuousRankLatticesAndFiltrations at #6941, Part III at #7443, RealisationOfMatrixRankFunctionals at #7014, LatticeSystemsWithRealScalingAndPlaces at #7030. VonNeumannAlgebras, Equipments, LogicAndDefinabilityInNumberTheory and the completed AlgebraicCodingTheory were read on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 Check | LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.2 | yes | yes | (L3) closure; ind modular and strictly increasing; ind(shift_s A) = ind A + s·#ι; 3.2(a) formula |
| 2.1 Check | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axiom (iv) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | 2.1(b),(d),(e) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | 2.2(a) d = rel + rel; 2.2(h) contraction |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | metric iff strictly increasing; 3.1(b) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §4.1 | yes | yes | real-valued iff complete metric |
| 4.1 | ContinuousRankLatticesAndFiltrations §§1.1, 1.3 | yes | yes | (i)–(iv); 1.3(b) directed joins |
| 4.2, 4.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | triangle inequality, rel(a, b) = val(a ⊔ b) − val b |
| 5.1 | ContinuousRankLatticesAndFiltrations §§9.1, 9.2 | yes | yes | submodule systems; direct sums, products, powers |
| 5.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms, completeness, strictness, δ complete |
| 5.3 | ContinuousRankLatticesAndFiltrations §§9.1, 10.1, 10.2 | yes | yes | rank–nullity in every measured system (10.2) |
| 6.1 Check | RealisationOfMatrixRankFunctionals §§6.3, 6.4(a) | yes | yes | ranks of column spans form a one-label functional; with N((1)) = 1, a Sylvester rank function |
| 6.2 | ContinuousRankLatticesAndFiltrations §§1.3, 9.3, 10.1–10.3, 12.1 | yes | yes | morphisms, rank-preserving morphisms, continuous rank lattices |
| 7.4 | ContinuousRankLatticesAndFiltrations §§9.3, 12.1, 12.4 | yes | yes | 12.4(a) lax morphisms: monotone, rank, W^ι, image/preimage inclusions, ⊕ |
| 8.2 Check | RealisationOfMatrixRankFunctionals §§2.1, 2.3 | yes | yes | normal form p(∏U ∩ ker k) with [k; p] right-invertible |
| 8.3 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated family, normal form 9.4(a) |

All Mathlib declarations and files named in the supplier contracts exist at the pin; I checked each file path and each declaration (`Submodule.gc_map_comap` Map.lean:217, `Matrix.mulVec_surjective_iff_exists_right_inverse` NonsingularInverse.lean:329, `IsLocalization.map_units` Localization/Defs.lean:126, `IsLocalization.exist_integer_multiples_of_finite` Localization/Integer.lean:105, `LipschitzWith.uncurry` EMetricSpace/Lipschitz.lean:259, `dist_le_pi_dist` Pseudo/Pi.lean:124, `WellFounded.has_min` Order/WellFounded.lean:95, the `IsModularLattice` instance Span/Basic.lean:530, and the rest). The Tau Ceti claim (no submodule systems, no Sylvester ranks; `TauCeti.RankDegree` in `TauCeti/Order/HarderNarasimhan/Basic.lean`) holds at the pin.

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions witness | field calculus of K, A = K(1,1), t = (1 −1), (1 0), any char | t=(1 −1): tA = 0, A∩ker t = A, 0+1 = 1+0; t=(1 0): tA = K, A∩ker t = 0, 1+0 = 1+0 | holds | none |
| 1.1 axioms, lattice calculus | A = π⁻¹O, t = (π), B = πO | tA+B = O, A∩t⁻¹B = O; 0+0 = 1+(−1) | holds | none |
| 1.1 Check dim² | A = K², t = (1 0), B = 0 | LHS 1²+1² = 2, RHS 4+0 = 4 | (P6) fails, as stated | none |
| 1.1 (P3) Check | A = K, t = 1, B = 0, s = 1, Y = 0 | s ∈ hom(0,0) true; st = 1 ∈ hom(K,0) false | as stated | none |
| 1.1 zero ring | R = 0 | every matrix is 0 ∈ hom; trivial calculus satisfies (P0)–(P6) | holds | none |
| 1.2(a) triangle | route recomputed | val(A+D) ≤ val(A+B)+val(B+D)−val B, doubled | holds | none |
| 1.2(b) sharpness | arity one: t=1, A=K, A′=B=B′=0; K²: A=B′=ℓ₁, A′=B=ℓ₂ | 1 = 1; LHS 0+0, RHS 2+2 | holds | none |
| 1.2 lattice distances | π^aO, π^bO | 2(−min(a,b))+a+b = abs(a−b), integers | complete, as stated | none |
| 1.3 products | two-object calculus | a and b both serve | non-unique, as stated | none |
| 2.1(b) | route recomputed, (P6) three times | val(jA+Y) ≥ val Y − val B + val(tA+B) ≥ val S | holds | none |
| 2.1 Check, covers in the model | u = 1, D = X and D = pY | pY ⊆ X ⊆ pY | holds | none |
| 2.1 Check, lattice systems | arity ∅; arity one via ind(shift_s o) = s | ∅: one subspace (least and greatest); arity one: ind unbounded in both directions | the package's "no least or greatest subspace" fails in arity ∅ | fixed: "arity one" |
| 2.2 Check, atTop | two-point antichain {x, y} | atTop = 𝓟{x} ⊓ 𝓟{y} = 𝓟∅ ∋ ∅; this filter = {{x,y}} | holds | none |
| 2.3(c) | Q(σ, a) on cover of 2.1(a) | t·a ∈ hom(S,B) would give t = t·a·j ∈ hom(A,B) | holds | none |
| 2.4(c) | two-object calculus | W = 0, points(a) = points(b) = 0 | (c) fails without strictness, as stated | none |
| 2.4 zero ring | R = 0 | one object per arity, W = 0 | holds | none |
| 3.1 | 𝔽₂, arity two | 5 subspaces (0, three lines, 𝔽₂²) | holds | none |
| 3.2 Check | 𝔽₂²; O² mod π | 4 boxes, diagonal not; (1,1) in, (1,0) out | holds | none |
| 3.3(c) unit | ℤ/4, A = ℤ/4, B = 0, c = 2 | 1A+B = ℤ/4, 2A+B = 2ℤ/4 | non-unit fails, as stated | none |
| 3.5 | ℤ/4, X = Y = ℤ/4, p = (2), t = q = (1) | (a) ℤ/4 = ℤ/4; (b) 2ℤ/4 = 2ℤ/4 | holds | none |
| 4.1 Check, direction of rel | ℓ₁, ℓ₂ ⊂ K²; O, πO | rel(ℓ₁,ℓ₂) = 1, rel(K²,ℓ₁) = 1, rel(ℓ₁,K²) = 0; rel(O,πO) = 0−(−1) = 1, rel(πO,O) = 0 | holds | none |
| 4.1(e) dyadic | values ⌊4ⁿ/3⌋/4ⁿ at level 2n | 4⌊4ⁿ/3⌋ ≤ ⌊4ⁿ⁺¹/3⌋ so increasing; limit 1/3 not dyadic | not real-valued, as stated | none |
| 4.2(a) | X = K², t = (1 0), C = K, B = 0; X = K, t = 1, C = B = 0 | 1 = 1; 1 > 0 without hypothesis | holds | none |
| 4.2(b) | S = U = K, T = V = 0, t = 1 | LHS 1, RHS 0, t ∉ hom(K,0) | hypothesis needed, as stated | none |
| 4.3 order | K², X = {x₁−x₂ ∈ ℓ}, dim 3 | with 2≺1: 3 ≤ 2+1; empty relation: C₁ = C₂ = K², bound 4 | holds | none |
| 4.3 well-founded | 1≺2≺1, X = K, t = 1, B = C = Y = 0 | (i), (ii) hold, rel(K,0) = 1 > 0 | well-foundedness needed | none |
| 4.3 empty s | — | 0 ≤ 0 | holds | none |
| 4.4 | rel(K×K, 0×0) | 2 = 1+1; equality via 4.6(c) recomputed | holds | none |
| 4.6(a) | route recomputed; trivial, ℤ/4, K^n | additivity on ι ⊔ κ; m = 0, 1, n | holds | none |
| 4.6(b) char | A = K(1,1), t = (1 1) | char ≠ 2: 1 = 1+0; char 2: 1 = 0+1 | holds | none |
| 4.6(d) | A = K², k = (1 −1), p = (1 0) | det[k;p] = 1; 1 = 2 − 1 | holds | none |
| 4.6(e) | t = (0), B = 0 in K; t = (2) in ℤ/4 | 1 ≠ 0; val₀ = 1/2 | right inverse needed | none |
| 4.6 constants | val = dim + 5#ι | (P6) both sides gain 5#ι + 5#κ; val ⊥_ι = 5#ι | holds | none |
| 5.1 Check | lattice calculus, arity ∅ vs arity one | arity ∅ has points 0; arity one has none | the package's text was imprecise for arity ∅ | fixed: "arity one" |
| 5.2(a) axiom (iv) | route recomputed | val(tA ⊔ D) − val D = val A − val(A ∩ t⁻¹D) by (P6) | holds | none |
| 5.3(a) | projection W^(ι⊔∗) → W^ι | rank(W^(ι⊔∗)) = rank(W^ι) + rank(0 ⊕ W), rank(0⊕W) = rank W | holds | none |
| 5.3 Checks | K[x]; rel ≡ 0 | rel(W,0) = ∞; all values 0, not strict unless W = 0 | holds | none |
| 6.1(c) | R = 0 | 1 = 0 ∈ hom(⊤,⊥), so 1 ≤ 0 | no dimension module | none |
| 6.1 (R3) arity one only | c_ι = 0 for #ι ≤ 1, 1 otherwise | arity two: val ⊥ = 1, val ⊤ = 3 | fails (R3),(R4) in arity two, as stated | none |
| 6.1 Sylvester | ℤ/4; K^n normalised | rk((2)) = 1/2; rk = matrix rank | holds; it is Realisation §§6.3, 6.4(a) | cited |
| 6.2(b) | W = 0 | mass 0; no dimension module | positive mass needed | none |
| 6.2(c) existence form | W ⊕ V with points ⊕ V^ι | a representation with points(⊥) = V^ι ≠ 0 | existence form is not the content; not statable | none |
| 7.1 Check | reduction mod π | t over O maps A∩O^ι into B∩O^κ | lax | none |
| 7.2(b) | A = K, t = (π), B = 0 | both distances 1 | holds | none |
| 7.3 Checks | doubling 𝔽₂ → 𝔽₂²; π·A; A ↦ A × K^ι | 2 of 5 subspaces hit; values −#ι; values +#ι, ⊥ ↦ 0×K | holds | none |
| 7.3 non-exact | reduction mod π over O, A = K, t = (π), B = 0 | r(0) = 0 vs k ∩ k = k | not exact | none |
| 7.4(a) masses | A ↦ A × K^ι, t = 0; A = K, t = (1) | φ(0A) = 0×K vs 0; 0×K vs 0 | equal masses needed | none |
| 7.4(c) | against CRLF §12.4(a), §12.1 | r⊤ = ⊤, dim kept, inclusions, ⊕; rank-preserving morphism gives φ(A∩t⁻¹B) = φA ⊓ t⁻¹φB | holds | none |
| 8.1 | k = (1 1), p = (1 0) | det[k;p] = −1 | formula over every R | none |
| 8.1 composition | targets (e, e′, z, y) | x then x′ with z − tpx; rows recomputed | surjective | none |
| 8.2(c) | 𝔽₂², U_a = 𝔽₂(1,0), U_b = 𝔽₂(1,1) | {x ∈ U_a : −x ∈ U_b} = 0 | holds | none |
| 8.3 Check | 𝔽₂² normalised | exactly A × A; arity one: 0, 𝔽₂² | holds | none |
| 8.4(a) | φ: A ↦ A × 𝔽₂^ι, U_a = U_b = 0 | both sides 0 × 𝔽₂ | holds | none |
| 8.4(b) | same φ, ⊥ | φ⊥ = 0×𝔽₂ not of form A×A | φ⊥ = ⊥ needed | none |
| 8.5 | ℤ → ℚ, line ℚ(1, 1/2) | p = [[2,1,0],[1,0,1]], labels ⊤,⊥,⊥; value ℚ(2,1) | holds | none |
| 8.5 localisation | ℤ → ℚ(√2), line (1, √2) | integer formulas give spaces spanned by rational vectors; √2 ∉ ℚ | localisation needed | none |
| 8.5 degenerate | submonoid ∋ 0 | zero ring, one subspace per arity | holds | none |
| Lean 4.3 vs README | well-founded on J versus on s | restriction and extension by ⊥ preserve well-foundedness | equivalent | none |
| Lean 6.2(b) | positive, finite mass | `toReal` junk excluded by `mass_lt_top` and `≠ 0` | holds | none |

## Unresolved

- **Overview length.** The opening overview is 580 words, above the "about 500" guide for a long roadmap. The four headlines carry their full hypotheses, and cutting them further would drop hypotheses the layers state, so I left it at that length.
- **Scope question for maintainers.** The review raised it and it remains open: LSABC26 is an unrefereed code repository, and whether its abstract-calculus statements fall under the decision on the original Alpöge development is for a human to decide. It is not a mathematical defect.
- **DimensionModulesAndDefinableSubspacesPartII.** It is a board design (merge-order line 13), not an open pull request. The README names it only as a downstream consumer and, in Scope, as the owner of completions, subquotients and log volumes, which is not a supplier edge. The depcheck reports nothing for it.
- **Untrusted text.** No suspicious instruction was found in the package, its reports or the supplier READMEs read.


Pull request: #7645 (roadmap/dimension-modules-and-definable-subspaces at e84eda9)
