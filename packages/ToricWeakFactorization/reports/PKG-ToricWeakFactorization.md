# Package report: PKG-ToricWeakFactorization

Deliverables: `packages/ToricWeakFactorization/README.md` (1222 lines; 8 layers 0–7, every target,
Check and worked example of the accepted design kept under its design number),
`packages/ToricWeakFactorization/Suggested.lean` (`module`, `import Mathlib`, one
`TauCeti.Geometry.Toric.Algebraic.Fan.StarSubdivision` import; 17 definitions and 6 headline
theorems), `packages/ToricWeakFactorization/metadata.toml` (`topic = "math.AG"`: every source is
math.AG and the consumers are the weak factorization of birational maps and toroidal embeddings),
`packages/ToricWeakFactorization/sources.toml` (locator corrections below; `sources check`:
0 problems, 15 works). `design/plan.json`: the `gaps` list stays empty (no supplier gap was needed).
No `needs-references.toml` is written: every cited work is read, or settled as uncertified or
waived.

Baseline: content main `e3d2722`; pins of its `lake-manifest.json`: Mathlib `1b1ccf4b…`, Tau Ceti
`2fd255d9…`. (The `baseline` object of `design/plan.json` names these two hashes the other way
round, Mathlib `2fd255d…` and Tau Ceti `1b1ccf4…`; this job may edit only the `gaps` list, so it is
reported here and not changed.) Supplier ConeComplexesAndSubdivisions read at the head of its open
roadmap pull request (#4702), the line before this roadmap in the merge order; its section numbering
is the one the design cites (checked section by section, below).

## Headline theorems

| headline (README) | status | Lean name |
|---|---|---|
| Relative factorization (6.1) | stated | `exists_chain_of_isProjectiveSubdivision` |
| Weak factorization with projectivity index and absolute projectivity (6.2 (i)–(iii)) | stated | `exists_chain_of_support_eq` |
| Chains ⟺ simplicial collapsible π-nonsingular cobordisms (3.7) | stated | `reflTransGen_isElementaryStep_iff_exists_cobordism` |
| π-desingularization (4.5) | stated | `exists_piNonsingular_starSubdivisions` |
| De Concini–Procesi domination (1.3) | stated | `exists_regularStarSubdivisions_forall_le` |
| Toric Moishezon theorem (1.4, first statement) | stated | `exists_regularStarSubdivisions_isAbsolutelyProjective` |
| Factorization of regular generalized cone complexes (7.2) | not statable at the pins | lacks generalized cone complexes, their piecewise linear functions and subdivisions (ConeComplexesAndSubdivisions §§6.1–6.2) |
| Two regular cone complexes with a common subdivision (7.3) | not statable at the pins | lacks cone complexes and their morphisms and subdivisions (ConeComplexesAndSubdivisions §§1.1, 1.3, 2.1) |
| Functoriality and equivariance (7.4) | not statable at the pins | lacks generalized cone complexes and face maps (ConeComplexesAndSubdivisions §6.1) |

The three unstatable headlines need carriers that Mathlib and Tau Ceti do not have at the pins and
that ConeComplexesAndSubdivisions owns; a roadmap's Lean file cannot import another roadmap, and
re-declaring a generalized cone complex (a finite diagram of cones with face morphisms and its
colimit support) here would duplicate that roadmap's carrier with a long encoding. The module
docstring says so.

Definitions added to make the stated headlines statable, all with real bodies on native carriers
(Tau Ceti `Fan`, Mathlib `PointedCone`): `IsRegularStarSubdivision`, `IsElementaryStep`,
`IsProjectiveSubdivision`, `IsAbsolutelyProjective` (Layer 0); `liftLattice`,
`IsPiStrictlyConvex`, `IsPiIndependent`, `IsCircuit`, `supportOf`, `lowerBoundary`,
`upperBoundary`, `IsCobordism` (a `Prop` structure of six real conditions), `IsPiNonsingular`
(Layer 2); `closedStar`, `CircuitEdge`, `IsCollapsible` (Layer 3); `starCones` (Layer 4). The README
names each where its layer defines it. Four of them read ConeComplexesAndSubdivisions notions in a
single fan (`IsProjectiveSubdivision` §4.2, `IsAbsolutelyProjective` §4.3, `closedStar` §1.1,
`starCones` §3.3); "Scope and ownership" says so. Their fully qualified names are in
`TauCetiRoadmap.ToricWeakFactorization` and so differ from ConeComplexesAndSubdivisions' own
`starCones` and `ConeComplex.Subdivision.IsProjective`.

## Elaboration

`lake env lean packages/ToricWeakFactorization/Suggested.lean` from the content checkout, after
`lake build TauCeti.Geometry.Toric.Algebraic.Fan.StarSubdivision` (its object file was missing;
the build succeeded): no errors, exactly **6** warnings, each `declaration uses 'sorry'` (lines 96,
109, 225, 249, 270, 284: the six headline theorems). No other message.

Binder check: a scratch copy of the file with `#check @name` for all 23 declarations, elaborated
once. Every declaration carries its binders in its own signature (the file has no section
`variable`s), and each elaborated type matches its README statement: for example
`exists_chain_of_support_eq` elaborates to `Δ.IsRegular → Δ'.IsRegular → Δ.support = Δ'.support →
∃ l F k, F 0 = Δ ∧ F (Fin.last l) = Δ' ∧ (∀ j, (F j).IsRegular) ∧ (∀ j : Fin l, IsElementaryStep …) ∧
(∀ j ≤ k, IsProjectiveSubdivision (F j) Δ) ∧ (∀ j, k ≤ j → IsProjectiveSubdivision (F j) Δ') ∧
(IsAbsolutelyProjective Δ → IsAbsolutelyProjective Δ' → ∀ j, IsAbsolutelyProjective (F j))`. Nothing
changed after the check.

## Review notes applied (REV-DESIGN, accepted with no findings)

| note | change |
|---|---|
| C01 (1.2 termination) | The route now fixes the ray a and repeats the step through a until no cut cone contains it, says that R gains no ray while counts at other rays of R may rise, and records the orthant instance `ℓ = (2,−1,−2)` (cut cones through `e₃` go from one to two) as the reason. |
| C02 (0.3 on generalized complexes) | 0.3 is stated for a generalized cone complex D and subdivisions `D″ ⊑ D′ ⊑ D` in the sense of ConeComplexesAndSubdivisions §6.2, with cone complexes (§6.1, last statement) and fans (§1.4) as cases; *Needs:* gains §§1.4, 6.1, 6.2. The route now also shows why `E ∩ C` is a face of E (through the cone C′ of D′ containing E). In 7.2 the composition steps cite §6.2 (the composition statement of §4.3 for generalized complexes) instead of 0.2, and the two uses of 0.3 name their chains `Z ⊑ D_f ⊑ D`, `W ⊑ Z ⊑ D`. |
| C03 (3.4 assembling) | The route spells out the assembling: k conings at `ρ_1, …, ρ_k` in increasing heights, then the closing cones spanned by the top lifts of `ρ_1, …, ρ_k`, of ρ and of the rays of a link cone of τ in Δ̃ (and those without ρ), with their faces; it says the proof of Abramovich–Matsuki–Rashid, Proposition 4.7, writes only the two cones over τ. "k such cones" became "k such conings". |
| C04 (scope) | "the cobordism of a sequence of moves" moved to the Layer 3 clause of "Scope and ownership". |
| C05 (7.3 common subdivision) | 7.3 now defines a common subdivision: a cone complex Z with morphisms to Δ and Δ′ (§1.3), each bijective on supports and an isomorphism on the lattice of every cell onto that of its image cone (§2.1, first item), identifying the supports; the route reads Z₁ as a subdivision of Δ′ through this identification, and the statement adds that the complex at `i₀` refines Z. |
| N01 (4.3 echo) | 4.3 reworded in the reviewer's suggested order, with one added sentence saying why τ survives the subdivisions (the centres lie in relative interiors of circuits). |
| N02 (0.3, 0.4 locators) | Both now say the argument is this roadmap's own; 0.3 adds that the proof of Abramovich–Temkin, Lemma 3.4.2, uses it without statement. |
| N03 (1.2 Check; manifest) | The second Check of 1.2 now takes the fan of faces of `⟨(1,2),(0,−1)⟩` (so `m = 2` exactly) and adds that in a larger fan `m ≥ 2`. The `deconcini-procesi1985` locator lost its process remark "(exact number to be read from the text)". |
| N04 (p. 503) | 2.5 cites Proposition-Definition 4.6 by number alone; the `amr1999` locator and version note no longer give the page. |

Other corrections made while writing out:

- 0.2: "the star subdivision of a fan at a lattice point" now says "at a nonzero lattice point of its
  support" (at 0 the star cones are empty).
- 1.4: the restriction step of the second statement now says why it holds (a relative-interior point
  of a star cone in the subfan's support lies in a cone G of the subfan, and the smallest face of the
  ambient cone containing the star cone is a face of G).
- 2.1: π-nonsingularity is defined for every independent cone (its image regular, which forces it to
  be simplicial), matching `IsPiNonsingular`; π-multiplicity stays for simplicial ones.
- 2.2: the cobordism definition takes any two fans of N and notes that it forces `|Δ₋| = |Δ₊|`
  (from the bijections and the support condition), matching `IsCobordism`, which has no
  same-support hypothesis.
- 3.1: the closed star is defined in place (cones of Σ lying in a cone of Σ containing δ) and its
  boundaries are those of 2.2 for that set of cones; *Needs:* gains ConeComplexesAndSubdivisions §1.1.
- 4.5: "lattice points" became "nonzero lattice points"; the statement now says that Σ′ is a
  cobordism between the projections of its boundaries, which subdivide those of Σ; the Check adds
  the negative control that a version keeping every boundary cone would be false
  (`⟨e₁,(1,2)⟩` has multiplicity 2).
- Summary: the layer guide states the domination and Moishezon theorems in a clause each.
- ScatteringDiagrams' *commonRefinement*, *toFan*, *ofFan* are written in italics, as that roadmap
  writes them (they are prose names there, not Lean declarations), in 0.4 and in the supplier
  contracts.
- Supplier contracts: Mathlib gains `PointedCone.map`, `PointedCone.hull`, `LinearMap.fst`,
  `AddMonoidHom.prodMap`, `Int.castAddHom`, `Submodule.span`, `Module.finrank`, `Module.Dual`,
  `Relation.TransGen`, `Set.BijOn`, `nhdsWithin` (all used by `Suggested.lean`);
  ConeComplexesAndSubdivisions gains §1.3 (morphisms, for 7.3) and the §6.2 composition statement.
- Manifest `cited_for`: `akmw2002` no longer claims a citation in 0.4 (the README never cited it
  there; it now records the Conventions citation of the proof of Theorem 2.7.1), and
  `abramovich-temkin2019` records the 0.3 citation instead of an uncited 0.2 one.

## What the README could not support; notions moved down

Nothing of the design was dropped. No notion was moved down from a later roadmap: every supplier
(ConeComplexesAndSubdivisions, ScatteringDiagrams, WeilConjectures) is earlier in the merge order
or on main.

## Duplication sweep (by object)

`roadmaps grep -i` over main and the 383 open roadmap heads (index of 2026-12-08T02:18:50Z) for
`π-desingulari|pi-desingulari|Morelli`, `weak factori[sz]ation`, `cobordisms? (of|between)
(regular |simplicial )?fans`, `Moishezon`, `De Concini.Procesi`, `collapsible cobordism|circuit
graph`, `completion of (a )?fans?|complete fan containing|subfan of a complete`, `level fans?`,
`star assembl`, `strong factori[sz]ation`. Hits: only ConeComplexesAndSubdivisions' scope (which
hands cobordisms of fans, π-desingularization and the factorization lemmas to this roadmap) and its
reference list; weak factorization *systems* (OrthogonalFactorization, ModelCategoryTheory) and
Nakai–Moishezon (SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometryPartII,
AbundanceStatement) and De Concini–Procesi on invariant theory (SchurWeyl, TensorProductCombinatorics)
are other objects. Pinned Tau Ceti `TauCeti/Geometry/Toric/Algebraic/`: fans, subdivisions,
regular fans, `Fan.starSubdivisionAlong`; no projective or absolutely projective fans, no star
subdivision at an arbitrary point, no cone complexes, no cobordisms. Pinned Mathlib: no fans.

**Removals: none.** Every object the design cites (cone complexes, projective subdivisions and
their permanence, relative Chow lemma, barycentric and regular subdivisions:
ConeComplexesAndSubdivisions; common refinement: ScatteringDiagrams §1.1; regular absolutely
projective refinement: WeilConjectures §6.3; regular star subdivisions: Tau Ceti) was already cited
and not restated. Cancellation (0.3) is not among ConeComplexesAndSubdivisions §4.3's permanence
statements (read at its head), so it stays here.

Ownership against open pull requests: checked through the roadmap search over all open heads
(including the 38 listed in the brief) and main; `roadmaps overlaps` lists no open pull request
that changes this roadmap and no dropped id. The one open-pull-request supplier is
ConeComplexesAndSubdivisions (#4702, a new roadmap folder, immediately before this roadmap in the
merge order); every section cited from it was read at its head: Conventions (sign, witness
`−min(a,b)`), §0.2, §1.1 (closed star; a cell occurs at most once as a face of another), §1.3, §1.4,
§2.1 (characterization, composition, the fan correspondence), §2.2, §3.1, §3.3 (star cones,
comparison with `starSubdivisionAlong`, identity at a point of a ray of a simplicial complex), §4.1
(additive form), §4.2 (integral witnesses), §4.3 (identity, composition, star subdivisions, transfer
of absolute projectivity; no cancellation), §4.4, §5.1, §5.2, §6.1 (last statement: cone complexes
among generalized ones), §6.2 (composition for generalized complexes), §6.3, §8.1, §8.2, §8.3.
ScatteringDiagrams §1.1 and WeilConjectures §§6.3, 6.4 read on main.

## Library names

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere (it did
not check library names: "no pinned Lake packages on this host"). By hand at the pins: every
Mathlib name in the README is used by `Suggested.lean`, which elaborates against the pin
(`nhdsWithin` through its notation `𝓝[>]`); the Tau Ceti names not used by the Lean file were
found by grep: `IsIntegralLattice.extend` (`Lattice.lean`),
`primitiveGenerator` (`Ray/Primitive.lean`, namespace `TauCeti.Toric`), `coneSublattice`
(`Cone/Sublattice.lean`), `Fan.subfan` (`Fan/Basic.lean`), `Fan.IsSubdivision.refl`/`.trans`
(`Fan/Subdivision.lean`), `Fan.algebraicRealization` (`Fan/Scheme.lean`, namespace
`TauCeti.Toric.Fan`), `Fan.starSubdivisionAlongRay`, `Fan.support_starSubdivisionAlong`,
`Fan.starSubdivisionAlong_isSubdivision`, `Fan.isRegular_starSubdivisionAlong`
(`Fan/StarSubdivision.lean`).

## Gate (full, on a scratch copy of the three files)

    gate ToricWeakFactorization: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
      git: git status --short: fatal: not a git repository (or any of the parent directories): .git

The only failure is the git check, an artefact of running on a plain scratch directory.

## Dependency check

    depcheck: 45 roadmaps, 193 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. ToricWeakFactorization is the last line of the merge order,
right after its last supplier ConeComplexesAndSubdivisions.

## Adversarial pass

One row per statement written or changed (Lean definitions and theorems included). Values computed
by hand.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsElementaryStep` | empty fan; `{0}`; quadrant fan along the quadrant; along `ℝ≥0e₁` | empty: no σ; `{0}`: `finrank span 0 = 0 < 2`; quadrant: `finrank = 2`, new ray `(1,1)`; ray: `finrank = 1`, excluded (it would be the identity step) | empty fan and `{0}` joined only to themselves; identity steps excluded | none |
| `IsProjectiveSubdivision` | `Φ′ = Φ`, `ψ = 0`; star at `(1,1)` with `ψ = −min(a,b)` and with `ψ = 0` | `ψ = 0`: linear, convex, additive pairs share a cone of Φ; `−min`: pieces `−b` on `⟨e₁,(1,1)⟩`, `−a` on `⟨(1,1),e₂⟩`, `ψ(e₁+e₂) = −1 ≠ 0`; `ψ = 0` on the star: `ψ(e₁+e₂) = 0 = ψ(e₁)+ψ(e₂)` with no common cone | reflexive; additivity clause excludes the zero witness | none |
| `IsAbsolutelyProjective` | fan of `ℙ²`; `{0}` in rank 0 and rank 1; WeilConjectures §6.4 fan with `ψ = 0` | `ℙ²`: `ψ = max(0,−x₁,−x₂)`, values 0, 0, 1 at `e₁, e₂, (−1,−1)`; `ψ(e₁+(−1,−1)) = 1 = 0+1` inside `⟨e₁,(−1,−1)⟩`; `ψ(e₁−e₁) = 0 ≠ 0+1`; rank 0: `{0}` complete, `ψ = 0`; rank 1: support `{0} ≠ ℝ`, not complete; §6.4 with `ψ = 0` fails additivity | definition separates; completeness needed (included) | none |
| `liftLattice`, `IsPiStrictlyConvex` | `ℝ≥0v₀`; `⟨(1,0),(1,1)⟩`, `⟨(1,0),(−1,1)⟩` in `ℤ×ℤ` | `x = y = v₀`: `x.1 = 0 = −y.1`, `x ≠ 0`; second: `x.1 = a+b ≥ 0`, opposite only if both 0; third: `(1,0).1 = 1 = −(−1,1).1` | vertical ray and third cone excluded | none |
| `IsPiIndependent`, `IsCircuit` | `η = ⟨(e₁,0),(e₂,0),((1,1),1)⟩`; its facets; Matsuki cell `⟨(v₁,0),(v₁,1),(v₂,0)⟩` | `((1,1),1)−(e₁,0)−(e₂,0) = v₀`; span of `⟨(e₁,0),((1,1),1)⟩` is `{(a+c,c,c)}`, `v₀` needs `c = 1`, `a+c = 0`, `c = 0`: no; Matsuki cell has the dependent face `⟨(v₁,0),(v₁,1)⟩` | η a circuit; Matsuki cell dependent, not a circuit | none |
| `lowerBoundary`, `upperBoundary`, `IsCobordism` | faces of η; stacked rays `⟨(1,0)⟩`, `⟨(1,2)⟩`; empty fan | `η = {0 ≤ t ≤ min(x₁,x₂)}`; lower: quadrant×0 and faces (4 cones), onto the quadrant fan; upper: `⟨(e₁,0),((1,1),1)⟩`, `⟨(e₂,0),((1,1),1)⟩` and faces (6 cones), onto the star subdivision; stacked rays: both rays lower and upper, both map to `ℝ≥0`, `BijOn` fails; empty: all clauses vacuous | Conventions witness reproduced; definition excludes the non-example; `|Δ₋| = |Δ₊|` follows | README 2.2 drops the same-support hypothesis and states it as a consequence |
| `IsPiNonsingular` | η of 2.3; the fan of 4.5 after the step | η: `⟨(e₁,0),((1,2),1)⟩ ↦ ⟨e₁,(1,2)⟩`, det 2; after the step the independent 2-faces project to `⟨e₁,(1,1)⟩`, `⟨e₂,(1,1)⟩`, `⟨(1,1),(1,2)⟩`, `⟨e₂,(1,2)⟩`, `⟨e₁,e₂⟩` with determinants 1, −1, 1, −1, 1 | separates | README 2.1: defined for every independent cone |
| `closedStar`, `CircuitEdge`, `IsCollapsible` | Matsuki's six cones over `ℙ²`; one-circuit cobordism; the fan of 4.5 after the step | Matsuki: p in relint `⟨(v₁,1),(v₂,0)⟩` (over `⟨v₁,v₂⟩`, `t = a`), `p−εv₀ ∈ A = {0≤t≤a} ⊆ St(δ₁)`, `p+εv₀ ∈ B = {a≤t≤a+b} ⊆ St(δ₂)`, at `b = 0` the point `(av₁, a−ε)` lies in `δ₁ ∉ St(δ₂)`: edge `δ₁→δ₂`, likewise `δ₂→δ₃→δ₁`; one circuit: no edge; after the 4.5 step: circuits `δ_a = ⟨(e₁,0),(e₂,0),(2,2,1)⟩`, `δ_b = ⟨(2,2,1),(e₂,0),((1,2),1)⟩`, only `δ_a → δ_b` through `⟨(e₂,0),(2,2,1)⟩` | cycle detected; acyclic cases collapsible | README 3.1 defines the closed star in place |
| `starCones` | quadrant fan at `(1,1)`, at `e₁`; fan `{ℝ≤0,0,ℝ≥0}` at 1 | `(1,1)`: kept `0`, rays; new `ℝ≥0(1,1)`, `⟨e₁,(1,1)⟩`, `⟨e₂,(1,1)⟩`; at `e₁`: kept `0`, `ℝ≥0e₂`; new `ℝ≥0e₁`, quadrant (identity); at 1: `ℝ≤0 ⊔ ℝ≥0` not added (no cone of the fan contains both) | matches ConeComplexesAndSubdivisions §3.3 and its Checks | none |
| 1.3 / `exists_regularStarSubdivisions_forall_le` | Φ = Ψ; `ℙ²` against `ℙ¹×ℙ¹`; Φ empty | l = 0; l = 2 (rays `(−1,0)`, `(0,−1)`), five cones each in a quadrant; empty: l = 0 | holds | README names the Lean statement |
| 1.2 route (C01) | orthant `ℤ³`, `ℓ = (2,−1,−2)`; cone `⟨(1,2),(0,−1)⟩`, `ℓ = e₂*` | cut cones `⟨e₁,e₂⟩`, `⟨e₁,e₃⟩`, m = 2, R = {e₁, e₃}; after the step along `⟨e₁,e₂⟩` (ray `(1,1,0)`, ℓ = 1): through `e₁` 2 → 1, through `e₃` 1 → 2; fixed-ray rule: no new cut cone through a, `ℓ(a+b) = m−q < m`, old rays join cut cones only via `⟨a,c⟩` already cut; second: 2, −1 → `(1,1)` (ℓ 1), cut `⟨(0,−1),(1,1)⟩` → `(1,0)` (ℓ 0), dets `−1`, `1` | measure correct with a fixed | route rewritten; Check made exact |
| 1.4 / `exists_regularStarSubdivisions_isAbsolutelyProjective` | `ℙ²`; §6.4 fan; restriction lemma on the quadrant inside `ℙ¹×ℙ¹` at `x = (1,1)` and at `x = (−1,0)` | `ℙ²`: l = 0; §6.4: not absolutely projective, l ≥ 1; restriction at `(1,1)`: the star cones in the quadrant are the star subdivision of the quadrant; at `(−1,0)`: the quadrant is untouched | holds | restriction argument added |
| 3.7 / `reflTransGen_isElementaryStep_iff_exists_cobordism` | `ℤ³` flop; empty fans; Matsuki's cobordism | flop: chain of length 2 (step along `⟨v₁,v₂⟩`, assembling along `⟨v₃,v₄⟩`, both at `(1,1,0)`), cobordism = faces of δ with relation `2v₀`; empty: both sides hold with the empty fan; Matsuki: non-collapsible but its boundaries are joined by the length-0 chain | both sides hold; collapsibility is a property of the cobordism | README names the Lean statement, Δ lower |
| 3.4 route (C03) | orthant fan Δ̃ with τ = `⟨e₁,e₂⟩`, ρ through `(1,1,0)`, link `{0, ℝ≥0e₃}` | relation in the closing cone: `v_ρ = v₁+v₂`, lifted heights `y₁ < y₂` large, `(v_ρ,h) − (v₁,y₁) − (v₂,y₂)` has height `h − y₁ − y₂ < 0`, so `ρ₁, ρ₂` positive, ρ negative; lower faces `⟨ρ,ρ_j,ν⟩` match the old upper boundary, upper faces `⟨ρ₁,ρ₂,ν⟩` project to `τ + ν`; without ν = `e₃` the cone `⟨e₁,e₂,e₃⟩` is not covered | route needs the link cones | route rewritten |
| 4.3 (N01) | τ a face of σ with rays of both signs | centre `Mid(Ctr_{sgn}(σ),σ)` in relint of the circuit of σ; if it lay in τ the circuit would be a face of τ, contradicting independence | τ survives | reworded |
| 4.5 / `exists_piNonsingular_starSubdivisions` | η of 2.3 with the centre `(2,2,1)`; Θ empty; a version keeping all boundary cones | `½(1,0,0)+½(1,2,1) = (1,1,½)`; new circuits with relations `(2,2,1)−2e₁−2e₂ = v₀` and `2((1,2),1)−(2,2,1)−2e₂ = v₀`; independent faces det ±1; kept π-nonsingular cones `⟨(e₁,0),(e₂,0)⟩`, `⟨(e₂,0),((1,2),1)⟩`, rays; new upper boundary rays `e₁,(1,1),(1,2),e₂`; empty: l = 0; keeping `⟨(e₁,0),((1,2),1)⟩` would keep det 2 | holds; the boundary may change, as stated | "nonzero lattice points"; boundary clause and negative control added |
| 6.1 / `exists_chain_of_isProjectiveSubdivision` | quadrant with `(1,1)` then `(1,2)`; `Δ₁ = Δ₀`; `Δ₀ = ∅` | dets of `⟨e₁,(1,1)⟩`, `⟨(1,1),(1,2)⟩`, `⟨(1,2),e₂⟩`: 1, 1, 1; projective via `ψ + εψ′` with pieces `−b`, `(ε−1)a − εb`, `−(1+ε)a`; length ≥ 2 by ray count, 2 attained; `l = 0`; empty: `Δ₁` has empty support, `l = 0` | holds | README names the Lean statement |
| 6.2 / `exists_chain_of_support_eq` | `ℙ²` and `ℙ¹×ℙ¹`; nested quadrant subdivisions; empty fans | Z with rays `e₁,e₂,−e₁,(−1,−1),−e₂`, l = 3, k = 2, all complete rank-2 regular fans absolutely projective; ray counts 3 and 4 force odd length, the one-step subdivisions of `ℙ²` add `(1,1)`, `(−1,0)` or `(0,−1)` and keep `(−1,−1)`; nested: l = 1, k = 1; empty: l = 0, (iii) vacuous (not complete) | holds | README names the Lean statement, `i₀` written k |
| 0.2 (nonzero point) | star cones at `x = 0` | every cone contains 0: the kept part is empty and no cone is added | the empty fan; excluded | "nonzero lattice point of its support" |
| 0.3 (C02, generalized) | quadrant with the swap; `D′` its star at `(1,1)`, `D″` adding `(1,2)` and `(2,1)` | witness `ψ + εψ′` with ψ′ the sum of the two star functions (swap-invariant); on `⟨(1,1),e₂⟩` the pieces `(ε−1)a − εb` and `−(1+ε)a` are distinct, so additive pairs in that cone of D′ share a cone of D″; `E ∩ C = E ∩ (C ∩ C′)` a face of E | holds for generalized complexes | restated; *Needs:* extended |
| 0.4 | quadrant at `(1,1)` vs at `(1,2)` | W rays `e₁,(1,1),(1,2),e₂`, dets 1, 1, 1; chain `W₂ ⊑ W₁ ⊑ Δ′` gives W₂ over W₁ by 0.3 and over Δ by composition | holds | own-argument sentence |
| 7.2 route (C02) | quadrant with the swap, `f = −min(a,b)`; `f = |2a−b| + |a−2b|` | one simultaneous step; `det((1,2),(2,1)) = −3`; Z ⊑ D_f ⊑ D and W ⊑ Z ⊑ D are the two cancellation chains | holds | composition cites §6.2 |
| 7.3 (C05) | Δ the quadrant, Δ′ its star at `(1,1)`, Z = Δ′ | Z → Δ the subdivision morphism, Z → Δ′ the identity, both bijective on supports with lattice isomorphisms; Z₃ = Δ′; chain Δ′ → Δ one step, Δ′ ↔ Δ′ length 0, `i₀ = 1`, the complex at `i₀` refines Z | holds | definition and refinement clause added |

Context: no statement depends on a section `variable`; every binder is in its declaration (checked
by `#check @`). Generality: the Lean statements are for arbitrary lattices `i : N →+ V` with Tau
Ceti fans (possibly empty, not necessarily complete), as in the README; 1.4 and 6.2 (iii) carry
completeness inside `IsAbsolutelyProjective`, as the README says.

## Suspicious text

None found in the inputs.
