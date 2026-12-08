# PORT-ToricWeakFactorization: port of the accepted package

- **Branch:** `roadmap/toric-weak-factorization`. It has one commit, `4016394f`
  ("ToricWeakFactorization: roadmap (README, Suggested.lean, metadata)"), on top of main `4fa5cbe`.
  The commit adds only `TauCetiRoadmap/ToricWeakFactorization/{README.md,Suggested.lean,metadata.toml}`.
- **Build:** `lake build TauCetiRoadmap.ToricWeakFactorization.Suggested` ends with
  `Build completed successfully (18290 jobs).` There are 6 warnings, all `declaration uses 'sorry'`,
  at lines 99, 112, 232, 256, 277 and 291 (the six theorems). There is no other message.
- **Gate:** `gate ToricWeakFactorization: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0
  sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0
  lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0
  round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 OK`
- **Dependency check** (`gate --depcheck … --movable`, run on the committed README):

      depcheck: 46 roadmaps, 199 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. In the merge order, ToricWeakFactorization is line 460,
  directly after its last supplier, ConeComplexesAndSubdivisions (line 459).
- **Citations:** `roadmaps resolve` on the committed README finds no cross-roadmap citation and no
  Lean name missing. The tool did not check Tau Ceti names on this host, so I checked each one by
  hand at the pin (below).

## Draft pull request body

Adds the roadmap **ToricWeakFactorization**, a plan for the combinatorial weak factorization
theorem. Two regular fans with the same support are joined by a finite chain of regular star
subdivisions along cones of dimension at least two and their inverses. The roadmap proves this with
the projectivity that geometric applications need: every intermediate fan is a projective
subdivision of one end, and the chain stays absolutely projective between fans of projective toric
varieties. It also proves the functorial and equivariant form for regular generalized cone
complexes. The route is the cobordism method of Morelli and Włodarczyk, as written by
Abramovich–Matsuki–Rashid and by Włodarczyk:
- cobordisms of fans in `N × ℤ`, with their circuits, circuit operations and collapsibility;
- the equivalence between chains and simplicial, collapsible, π-nonsingular cobordisms;
- π-desingularization;
- cobordisms that are projective over a base fan, whose level fans carry the projectivity of the
  intermediate fans.

Layer 1 adds the completion of fans, the De Concini–Procesi domination and the toric Moishezon
theorem, which give collapsible cobordisms from projectivity. Layer 7 gives the factorization of
regular generalized cone complexes, functorial under surjective face maps (Abramovich–Temkin). This
is the combinatorial core of weak factorization of birational maps, and no roadmap owns it. The
supplier, ConeComplexesAndSubdivisions, provides cone complexes, star subdivisions at lattice points
and projective subdivisions; its own scope leaves cobordisms and factorization to this roadmap.
`Suggested.lean` states six headline theorems against the pinned Mathlib and Tau Ceti: domination,
the toric Moishezon theorem, chains and cobordisms, π-desingularization, relative factorization,
and weak factorization with the projectivity index. The three cone-complex headlines are not
statable at the pins, because neither library has generalized cone complexes.

## Roadmaps this one depends on that are still pull requests

- **ConeComplexesAndSubdivisions** (adds a new roadmap folder; merge order line 459, this roadmap
  is line 460). Cited: Conventions (the sign of convex functions) and §§0.2, 1.1, 1.3, 1.4, 2.1,
  3.1, 3.3, 4.1–4.4, 5.1, 5.2, 6.1–6.3, 8.1–8.3. §2.2 and its Scope are also mentioned, but not as
  suppliers. I read each cited section at the head of its pull request (`b098b635`), and each says
  what it is cited for:
  - §2.1: the second bullet is the composition of subdivisions, the third the correspondence with
    fans subdividing Ψ.
  - §3.3: the identity at a point on a ray of a simplicial complex, and the comparison with
    `TauCeti.Toric.Fan.starSubdivisionAlong`.
  - §4.3: the identity subdivision, composition with `ψ + εψ′`, star subdivisions, and the
    transfer of absolute projectivity. Its second Check is the quadrant example used in 6.1.
  - §4.4: the relative Chow lemma.
  - §5.2: barycentric subdivisions as regular fans for one zero cell.
  - §6.2: the permanence statements of 4.3 for composites of generalized complexes.
  - §8.3: regular projective refinements of fans, keeping regular cones.
  - Its Scope hands "cobordisms of fans, π-desingularization and the factorization of projective
    subdivisions … Lemmas 3.3.1, 3.4.2 and 3.5.1" to this roadmap, and "the dictionary between
    subdivisions and toroidal modifications" to ToroidalEmbeddings.

The other cited roadmaps are on main:
- ScatteringDiagrams §1.1 (*commonRefinement*, *toFan*, *ofFan*);
- WeilConjectures §§6.2–6.4;
- ShimuraCompactifications §0.16;
- TopologicalMirrorSymmetryForHitchinSystems, whose "What MotivesAndAlgebraicCycles must provide
  (gap:equivariant-grothendieck)" asks for "the equivariant Bittner presentation … from equivariant
  SNC compactification and equivariant weak factorization";
- MotivesAndAlgebraicCycles.

The README also names two proposed roadmaps, WeakFactorizationOfBirationalMaps and
ToroidalEmbeddings. They exist neither on main, nor as open pull requests, nor as board packages,
and the README says so. ConeComplexesAndSubdivisions uses the same proposed names.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the required form:
- six headline theorems;
- seventeen definitions and one `structure` (`IsCobordism`), each with a real body on native
  carriers and each needed to state a headline;
- no sorry'd data, no padding, no `set_option`;
- `import Mathlib` plus one Tau Ceti module, `TauCeti.Geometry.Toric.Algebraic.Fan.StarSubdivision`,
  which exists at the pin `2fd255d`.

No headline that is statable at the pins is missing. The cone-complex headlines (README 7.2–7.4)
stay named in the module docstring as not statable: generalized cone complexes are absent from
Mathlib and Tau Ceti at the pins, and their owner is a roadmap that is still a pull request, which a
Lean file may not import.

The only Lean change is a docstring sentence on `reflTransGen_isElementaryStep_iff_exists_cobordism`
(review remark C01, below). No statement changed.

**Signatures.** I appended `#check @name` for all 23 declarations to a temporary copy of the module,
built it with the one allowed build command, and then removed the lines. The file has no `variable`
block: every declaration carries its binders in its own signature, so no hypothesis was lost. Each
elaborated type matches its README statement. One point of agreement needed an argument.
`exists_piNonsingular_starSubdivisions` concludes only "a cobordism between some fans `Δm'`,
`Δp'`", while README 4.5 also says these subdivide the original boundaries. That clause follows from
the stated conclusion, so the two agree:
- the steps are `starCones` at lattice points, which keep the support and put each new cone inside
  an old one;
- the lowest points of the support form a closed graph, so every lower cone of the result lies in a
  lower cone of the original.

## Supplier replacements and duplication removals

There are no supplier replacements and no duplication removals. Searches:
- **Pinned libraries.** I grepped the pinned Tau Ceti (`TauCeti/Geometry/Toric`) and Mathlib for
  cobordisms of fans, circuits, projective or absolutely projective fans, convex support functions
  on fans, completions and elementary steps. Nothing is there. `library-matches.md` has no candidate
  for any declaration.
- **Tau Ceti names opened at the pin.** Each name the README cites exists, with the hypotheses the
  contracts state: `IsIntegralLattice` and `.prod` (`Lattice.lean`), `IsToricCone`
  (`Cone/Basic.lean`), `IsRegularCone` and `Fan.IsRegular` (`Regular.lean`), `primitiveGenerator`,
  `coneSublattice`, `Fan` (with a `lattice` field, possibly empty), `Fan.support`,
  `Fan.IsComplete`, `Fan.subfan`, `Fan.IsSubdivision` with `refl` and `trans`,
  `starSubdivisionAlong`, `isRegular_starSubdivisionAlong`, `starSubdivisionAlong_isSubdivision`
  and `support_starSubdivisionAlong` (both under `σ ≠ ⊥`), `starSubdivisionAlongRay`, and
  `Fan.algebraicRealization`. The last is built from `MonoidAlgebra ℂ` charts (`AffineScheme.lean`),
  so the Scope now says "over ℂ".
- **Roadmaps, by object.** I ran `roadmaps grep` over main and all 390 open heads for: weak
  factorization, Morelli, desingularization, cobordisms of fans, Moishezon, De Concini, star
  assembling, completion of fans (Sumihiro, Rohrer), level fans, the Chow lemma, collapsibility,
  `starSubdivisionAlong`, projective subdivision, absolutely projective, toroidal embeddings, and
  blowings up and down. I also listed the board packages. The only hits are other objects:
  - OrthogonalFactorization and ModelCategoryTheory: weak factorization *systems*;
  - SchemeAndStackFoundations: Néron–Popescu desingularization, Nakai–Moishezon;
  - GeometricTopology: collapsible simplicial complexes, already excluded in Scope;
  - ShimuraCompactifications: the quadrant blow-up, as Checks only;
  - WeilConjectures §6.3: the regular projective subdivision of a complete fan, cited as a
    supplier;
  - LocalUniformization: no fan objects.
- **Ownership.** This roadmap is the owner of what it plans. No roadmap on main, open head or board
  package states cobordisms of fans, π-desingularization or toric weak factorization, and
  ConeComplexesAndSubdivisions' Scope assigns them here.
- **Lean names.** Only `starCones` shares a short name with a readable roadmap
  (`TauCetiRoadmap.ConeComplexesAndSubdivisions.starCones`, with a character-identical body). Ours
  is `TauCetiRoadmap.ToricWeakFactorization.starCones`, so no fully qualified name repeats. Scope
  says that four definitions read ConeComplexesAndSubdivisions' notions in one fan. They stay here
  because a Lean file may not import a roadmap that is still a pull request.
- **Supplier-contract cleanup.** `TauCeti.Toric.IsIntegralLattice.extend` ("real extensions") was
  listed under "From Tau Ceti" but used by no target, so I removed it from the contract.

## Review remarks and the reviewer's read

Remarks of the accepted review (REV-PKG):
- **C01 (equivalence of 3.7).** Applied. README 3.7 now says exactly which side holds by what: when
  the supports are equal, the left side holds by 6.2 (i) and the right side by 3.6 with 4.5. The
  package's text claimed both sides from 6.2 (i) alone, which gives only the left. The Lean docstring
  gains the same sentence, naming 3.2 and 3.4 as the content.
- **C02 (Check of 0.1).** Already applied in the package; kept.
- **C03 (locator of 2.3).** Corollary 3.4.4 was already cited. "The fan statement of Lemma 3.4.5"
  is now "the third item of Lemma 3.4.5": the lemma is about varieties, and its third bullet,
  "π(∂−(σ)) and π(∂+(σ)) are both decompositions of π(σ)", is the fan statement (wlodarczyk2009
  lines 1061–1066).
- **N01 (Layer 2 dependencies).** Applied. The line "Layers 0–1 for the fans involved" is now
  "0.1 (the elementary steps that 2.4 reads off a circuit)"; 2.4's text cites 0.1 and its *Needs:*
  line gains 0.1. No other Layer 0 or 1 item is used in Layer 2.
- **N02 (planned consumers).** Applied. Downstream consumers now says what each proposed roadmap
  needs that nobody owns. WeakFactorizationOfBirationalMaps needs the dictionary between a regular
  star subdivision and the blowing up along an orbit closure, over the toric schemes of
  WeilConjectures §6.2. ToroidalEmbeddings needs the subdivision–modification dictionary that
  ConeComplexesAndSubdivisions leaves to it.

Fixes from reading the README as an upstream reviewer would:
1. **Overview.** It had 581 words, against about 500 for a long roadmap. The layer guide moved
   under `## How to read the build`, and the neighbours paragraph was shortened to one clause per
   neighbour; the overview is now 466 words, with no claim added. Other changes:
   - `N ⊕ ℤ` became `N × ℤ`, the Conventions' notation;
   - "Fans are Tau Ceti's finite fans" became mathematical language;
   - the chains bullet now says the chain is read off the cobordism by collapsing circuits (3.7),
     and that the desingularizing subdivisions are at lattice points (4.5);
   - the guide's "refined below any fan with larger support" was rephrased as what 1.3 states.
2. **Conventions, convexity (false as written).** The text said that a function convex on every
   cone "is the maximum of its linear pieces". On the fan `{ℝ_{≤0}, {0}, ℝ_{≥0}}`, `−|x|` is
   linear, hence convex, on each cone, but the maximum of its pieces `x` and `−x` is `|x|`. Now: on
   each such cone it is the maximum of its pieces there.
3. **Conventions, orientation (undefined case).** `u_ρ` exists only for non-vertical rays, so the
   relation is now stated for simplicial π-strictly convex cones (2.1), which have none.
4. **Check of 3.4 (false as written).** It said "for any `y > 0`". For irrational y the cone
   `⟨(e₁,0),(e₂,0),((1,1),y)⟩` is not lattice rational, so it is not a cone of a fan. Now: any
   rational `y > 0`, with the reason.
5. **Second Check of 5.3.** ε and λ are now rational. 5.1 requires rational coefficients, and
   5.3 (b) takes λ rational.
6. **Scope.** The text said "Layers 0, 4, 5 and 7 cite its §§1.1–8.3", but Layers 1–3 also cite
   ConeComplexesAndSubdivisions, and 7.x cites §0.2. Now: "the layers above cite its §§0.2–8.3".
   "Planned roadmaps" and "planned on main" became timeless wording, and `algebraicRealization` is
   now "over ℂ".
7. **Supplier contracts.**
   - The WeilConjectures contract said the passage from varieties to functions is something "Scope
     leaves to the geometric roadmaps", but Scope did not say that. It now reads "a geometric
     statement that this roadmap does not make (Scope and ownership above)", and §6.4 has its own
     bullet.
   - The unused `IsIntegralLattice.extend` was dropped (above).
8. Line breaks in the edited paragraphs were reflowed. A whitespace-normalised diff shows the
   wording unchanged.

## The adversarial mathematics pass

Each row gives the instances tried, with the values computed on each side.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Sign convention (Conventions, 0.2, 5.2) | `ψ = −min(a,b)` on the quadrant; `min(a,b)` | `ψ(e₁) = ψ(e₂) = 0`, `ψ(1,1) = −1`; `ψ = max(−a,−b)` is convex. `min(½,½) = ½ > (min(1,0)+min(0,1))/2 = 0`, so `min` is not convex | sign pinned | none |
| Convexity sentence (Conventions) | fan of ℝ, `f = −|x|` | `f = −x` on `ℝ_{≥0}` and `x` on `ℝ_{≤0}`, convex on each cone; max of the pieces is `|x| ≠ f` | false globally | fixed (item 2) |
| Orientation witness | `η = ⟨(e₁,0),(e₂,0),((1,1),1)⟩` | `((1,1),1) − (e₁,0) − (e₂,0) = (0,0,1) = v₀`, `r = (−1,−1,1)`; η = `{0 ≤ s ≤ min(x,y)}`; lower = 4 cones over the quadrant fan, upper = 6 cones over the star subdivision at `(1,1)` | true | none |
| Orientation, vertical rays | ray `ℝ_{≥0}v₀` | `π(v₀) = 0`, so `u_ρ` is undefined | gap | fixed (item 3) |
| `IsRegularStarSubdivision` | quadrant along the quadrant; fan with rays `e₁,(1,2),e₂` | rays `e₁,(1,1),e₂` (`b = (1,1)`); barycentres of the quadrant's cones are `e₁, e₂, (1,1)`, never `(1,2)` | example and non-example | none |
| `IsElementaryStep` | quadrant ↔ star at `(1,1)`; along `ℝ_{≥0}e₁` | finrank 2: a step; finrank 1: excluded, and the result would be the fan itself | true | none |
| ReflTransGen in rank 1 | regular fans with equal support | cones have finrank ≤ 1, so there are no steps; equal support forces equal fans (`{0, ℝ_{≥0}}` etc.) | consistent with 6.2 | none |
| `IsProjectiveSubdivision` | star at `(1,1)` with `ψ = −min(a,b)`; `ψ = 0`; star at `(1,2)` with `ψ = −min(a, b/2)` | `ψ(e₁+e₂) = −1 ≠ 0`; `0 = 0+0` on `e₁,e₂` with no common cone (rejected); `ψ(e₁+2e₂) = −1 ≠ 0`, pieces `−a`, `−b/2` rational, not integral | determines the object | none |
| `IsProjectiveSubdivision`, common cone outside σ | `E ∈ Φ′`, `E ⊆ σ″`, x, y ∈ σ | `E ∩ σ = E ∩ (σ″ ∩ σ)` is a face of E, hence a cone of Φ′ | equivalent to the cellwise form | none |
| `IsAbsolutelyProjective` | rank 0; ℝ with `|x|`; fan of ℙ²; WeilConjectures §6.4 fan | `ψ = 0`. `|1|+|−1| = 2 ≠ 0`. `ψ = max(a+b, −2a+b, a−2b)`: values 1 at `e₁, e₂, (−1,−1)`, `ψ(1,0)+ψ(−1,1) = 1+3 ≠ ψ(0,1) = 1`. §6.4: strictness gives `a₂+a₆ > a₁+a₇`, `a₃+a₇ > a₂+a₅`, `a₁+a₅ > a₃+a₆`, whose sum is `0 > 0` | determines the object | none |
| `liftLattice`, `v₀` | `(n,k) = (0,1)` | `liftLattice i (0,1) = (0,1) = v₀`, a lattice point | true | none |
| `IsPiStrictlyConvex` | `v₀`-ray; `⟨(1,0),(1,1)⟩`; `⟨(1,0),(−1,1)⟩` (ℤ²) | `x = y = v₀`, `π = 0`, nonzero: fails. `a+b = −(c+d)` with all ≥ 0 forces 0: holds. `π = 1, −1`: fails | matches (2.2.1); equivalent to "π(τ) salient and τ ∩ ker π = 0" | none |
| `IsPiIndependent`, `IsCircuit` | `⟨(e₁,0),(e₂,0)⟩`; `⟨(1,0),(1,1)⟩`; `⟨(e₁,0),(e₂,0),((1,1,0),1),(e₃,0)⟩` | `v₀ ∉ span`; `v₀ = (1,1) − (1,0)` and the rays are independent: a circuit; the last has the dependent proper face omitting `(e₃,0)` (`r₄ = 0`), so it is not a circuit | true | none |
| `lowerBoundary`, `upperBoundary` (every-point test) | stacked rays `(1,0)`, `(1,2)` in ℤ² | both rays are lower (`(t,2t−ε)` is on a ray for one ε only); both map to `ℝ_{≥0}` | not a cobordism, as the Check says | none |
| `IsCobordism` | η above; `Θ = ∅`; `Δ × {0}` | η: BijOn onto 4 and 6 cones, support `0 ≤ s ≤ min(x,y)` with a = 0, b = min. ∅: forces `Δm = Δp = ∅`. `Δ × {0}`: lower = upper = all cones, a = b = 0 | true | none |
| `IsCobordism` forces equal supports | any Θ | `|Δp| = π(supp upper) ⊆ π(supp Θ) ⊆ |Δm|`; for x ∈ `|Δm|`, a lower point over x is in supp Θ, so the iff gives an upper point over x | true (used in 3.7) | none |
| `IsPiNonsingular` | η above; 2.3 cone | dets 1, 1, 1; `det(e₁,(1,2)) = 2` | example and non-example | none |
| `closedStar`, `CircuitEdge` (3.1 Check) | six cones over ℙ² | over `⟨v₁,v₂⟩`: cone 1 is `0 ≤ t ≤ a` (α+β = a, t = β), cone 4 is `a ≤ t ≤ a+b`. St(δ₁) = cones 1, 6; cone 4 is not in it. p ∈ relint `⟨(v₁,1),(v₂,0)⟩`: `p+εv₀ ∉ |St δ₁|` (cone 6 projects to `⟨v₃,v₁⟩`, second coordinate ≤ 0), `p+εv₀ ∈ |St δ₂|` | edge 1 → 2; cycle 1 → 2 → 3 → 1 | none |
| `CircuitEdge`, no self-loop | δ = δ′ | p on `∂₊St(δ)` means `p+εv₀ ∉ |St δ|` eventually, against `∈` eventually (𝓝[>]0 is nontrivial) | irreflexive | none |
| `IsCollapsible` | one-circuit η; ℙ² cobordism | no edge: collapsible; 3-cycle: not | true | none |
| `starCones` | x on a ray of a simplicial fan; x outside the support; x in relint of τ | same set; same set; cones C ∌ x are exactly those ∌ τ | is the star subdivision | none |
| `exists_regularStarSubdivisions_forall_le` (1.3) | ℙ² → ℙ¹×ℙ¹; quadrant into the star at `(1,2)`; Φ = ∅; Φ = {0}; rank 0 | new rays `(−1,0)`, `(0,−1)`, five cones each in a quadrant, `det(−e₁,(−1,−1)) = 1`, one step never suffices. Steps add `(1,1)`, then `(1,2)` = b⟨(1,1),e₂⟩: cones in `⟨e₁,(1,2)⟩` or `⟨(1,2),e₂⟩`. l = 0 in the last three | true | none |
| 1.2 Checks | ℙ², `ℓ = e₂*`; `⟨(1,2),(0,−1)⟩` | values 0, 1, −1, new ray `(−1,0)`, `ℓ = 0`. det −1, m = 2, `ℓ(1,1) = 1`, then `ℓ(1,0) = 0` | true | none |
| `exists_regularStarSubdivisions_isAbsolutelyProjective` (1.4) | rank 0, 1; ℙ²; WeilConjectures §6.4 fan | l = 0 with `0`, `|x|`, the ℙ² ψ above. §6.4: not absolutely projective (contradiction above), so l ≥ 1 | true | none |
| `reflTransGen…iff…` (3.7) | supports differ; Δ = Δ′; empty fans; equal supports | both false; `Θ = Δ×{0}` with no circuit, so both true; Θ = ∅; left by 6.2 (i), right by 3.6 + 4.5 | true | 3.7 sentence made exact (C01) |
| `exists_piNonsingular_starSubdivisions` (4.5 Check) | 2.3 cone, step at `liftLattice i ((2,2),1)`; Θ = ∅ | `(2,2,1) = 2·((1,1),½)`. Cone 2 relation: `v₀ = −2(e₂,0) + 2((1,2),1) − (2,2,1)`. Dets: `⟨e₂,(1,2)⟩` −1, `⟨e₂,(1,1)⟩` −1, `⟨(1,2),(1,1)⟩` −1, `⟨e₁,(1,1)⟩` 1. Upper rays `e₁,(1,1),(1,2),e₂`, lower = quadrant. Θ = ∅: l = 0 with Δm, Δp | true; the boundary cone of multiplicity 2 is subdivided, as allowed | none |
| `exists_chain_of_isProjectiveSubdivision` (6.1) | Δ₁ = Δ₀; ∅; quadrant with rays `e₁,(1,1),(1,2),e₂` | l = 0 (`ψ = 0`); l = 0; dets 1, 1, 1, l ≥ 2 by the ray count, 2 attained by two assemblings | true | none |
| `exists_chain_of_support_eq` (6.2) | quadrant pair; ℙ² / ℙ¹×ℙ¹; ∅ | l = k = 1; Z with 5 rays, k = 2, l = 3 (odd: 3 vs 4 rays; length 1 excluded); l = 0, absolute-projectivity clause vacuous (∅ is not complete) | true | none |
| 0.3 cancellation | Z = star at `(1,1)` then `(1,2)`, Ψ = star at `(1,1)`, Φ = quadrant | `ψ+εψ′` pieces `−b`, `(ε−1)a−εb`, `−(1+ε)a`. On `⟨(1,1),e₂⟩`: `ψ(1,1)+ψ(e₂) = −1+0 ≠ ψ(1,2) = −(1+ε)`, and `(1,1)`, `e₂` have no common cone of Z | Z projective over Ψ, as claimed | none |
| 0.4 Check | quadrant at `(1,1)` and at `(1,2)` | W rays `e₁,(1,1),(1,2),e₂`; dets 1, 1, 1; `(1,2) = b⟨(1,1),e₂⟩` | true | none |
| 1.1 Check | quadrant + `⟨−e₁,−e₂⟩` | adding `⟨e₂,−e₁⟩`, `⟨−e₂,e₁⟩` gives the four quadrants | true | none |
| 2.3 Check | `⟨(e₁,0),(e₂,0),((1,2),1)⟩` | `((1,2),1) − e₁ − 2e₂ = v₀`; `r = (−1,−2,1)`; upper dets −1 and 2 | true | locator (C03) |
| 2.4 Check (ℤ³ circuit) | `v₁…v₄` | sum `= 2v₀`, `r = ±½`; facet dets (omit v₁..v₄) 1, −1, −1, 1; 4×4 det = 2; `v₁+v₂ = v₃+v₄ = (1,1,0)` | true | none |
| 3.4 Check | `⟨(e₁,0),(e₂,0),((1,1),y)⟩` | relation `r = (−1/y,−1/y,1/y)`, dets 1; y = √2: the ray through `((1,1),√2)` contains no nonzero lattice point | false for irrational y | fixed (item 4) |
| 3.6 Check | orthant of ℤ³, ω | `(1,1,0,0) = ½(1,1,1,0)+½(1,1,−1,0)`, between `(1,1,0,∓2)`; `u = 1·(1,1,−1,0) + 1·(1,1,1,0) = (2,2,0,0)`, primitive `(1,1,0,0)` | true | none |
| 4.1 Checks | `w = (e₁,e₂,(1,2))`; `⟨(e₁,1),(e₂,0),(e₃,0),((2,1,−2),0)⟩` | minors −1, 2, 1, type (3), sign −. `2(e₁,1)+(e₂,0)−2(e₃,0)−((2,1,−2),0) = 2v₀`; minors 2, 1, −2, 1; π-image salient; type (1), sign + | true | none |
| 5.1 Check | `Δ₀ × {0}`, `h = |s|` | `|s+s′| = |s|+|s′|` iff `ss′ ≥ 0` iff common cone; restriction to V × {0} would be strictly convex, impossible for the §6.4 fan | true | none |
| 5.2 Check | `ψ = −min(a,b)` | R = `⟨(1,0,0),(0,1,0),(1,1,1)⟩`; h = `−s`, 0, `s−a`, `s−b`; `h(v₀) = max(0,−1)+max(0,1) = 1`, `h(−v₀) = 1` | true | none |
| 5.3 Checks | λ = ∓½; two quadrants with εk | `−s/2, s/2, 3s/2 − 1`: min at 0; `−3s/2, −s/2, s/2 − 1`: min at 1, `g = ψ/2`. k = s on R₁, k = b on `{a ≥ b, s ≥ b}`, k = 0 on R₂; `c(δ₁) = ε`, `c(δ₂) = 0` | true; ε and λ must be rational | fixed (item 5) |
| 7.1 Check | orthant, `e₁+e₂` then `e₂+e₃`, and the reverse | `{⟨e₁,e₁+e₂,e₃⟩,⟨e₁+e₂,e₂,e₂+e₃⟩,⟨e₁+e₂,e₃,e₂+e₃⟩}` ≠ `{⟨e₁,e₃,e₂+e₃⟩,⟨e₁+e₂,e₂,e₂+e₃⟩,⟨e₁,e₁+e₂,e₂+e₃⟩}` | true | none |
| 7.2 Check | `f = |2a−b|+|a−2b|` | `det((1,2),(2,1)) = −3` | excluded by the hypothesis | none |
| 7.4 Check 2 | `(a,b) ↦ (2a,b)` | preimage of the diagonal is the ray `(1,2)`; `det(e₁,(1,2)) = 2` | true | none |
| Downstream consumers | TopologicalMirrorSymmetryForHitchinSystems gap; ConeComplexesAndSubdivisions Scope | quoted above | true | rewritten (N02) |

## Unresolved

- **WeilConjectures §6.3 supplies its target in the language of varieties.** Its route item, made a
  target there, is "a regular projective subdivision of every complete fan … a smooth projective
  toric variety". 1.4 consumes the function form (a rational function, convex on V, strictly convex
  for the fan). Passing from a projective toric variety to such a function is a geometric statement
  that neither roadmap states as a fan theorem. The contract names the form consumed, as the earlier
  repair did. If WeilConjectures keeps the variety form, its implementer must supply the function
  form, or a later revision of this roadmap must state it in Layer 1. It is a combinatorial fact (for
  example, the common refinement with a hyperplane arrangement). ConeComplexesAndSubdivisions'
  Scope assigns the subdivision to WeilConjectures §6.3, so I did not move it here.
- **Ownership against open work** was checked with the tools over all 390 open heads, the 39
  sibling checkouts given and the board packages. ConeComplexesAndSubdivisions I read in full at its
  head.
- **Line length.** 179 lines of the README run to 101–110 characters. They are wrapped as in the
  package or reflowed at 100 with code spans kept whole. The gate does not flag them, and I left
  them.

## Suspicious text

None. No text I read asked for any action outside this job.


Pull request: #4746 (roadmap/toric-weak-factorization at 4016394)
