# PORT-ToroidalEmbeddings

- **Branch:** `roadmap/toroidal-embeddings`, from `ee5214c`.
- **Head commit:** `1bc3ad583cbf3f58a42aa82ff2b63c269108e4f5` ("ToroidalEmbeddings: roadmap (README, Suggested.lean, metadata)"). Files: `TauCetiRoadmap/ToroidalEmbeddings/{README.md,Suggested.lean,metadata.toml}`, nothing outside the folder.
- **Build** (`lake build TauCetiRoadmap.ToroidalEmbeddings.Suggested`): `Build completed successfully (6214 jobs).` There are 2 warnings, both `declaration uses 'sorry'` (lines 96 and 112, the two theorems), and nothing else.
- **Gate:** `gate ToroidalEmbeddings: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- **Dependency check** (`gate --depcheck … --movable`), full output:

  ```
  depcheck: 48 roadmaps, 186 edges, 0 problem(s)
  ```

  There is no UPWARD, CYCLE or `moved:` line.

## Draft pull request body

Adds the roadmap **ToroidalEmbeddings**: toroidal schemes, which are pairs (X, U) for which (X, X ∖ U) is a log regular pair with a Zariski log structure. These are the toroidal embeddings without self-intersection of Kempf–Knudsen–Mumford–Saint-Donat, freed from any base field, so they cover schemes over ℤ, over mixed-characteristic discrete valuation rings, and over imperfect fields. The roadmap develops toric monoids and their order functions; the affine toric models over ℤ, together with the integral closure and saturation threshold of monomial ideals; and strata, the Kato fan and the cone complex Σ_X with its functoriality. It then proves the dictionary between subdivisions of Σ_X and toroidal modifications, with the lifting criterion. It covers toroidal blow-ups, the integral closure `J^sat·O_X` of toroidal ideals, and projectivity with no excellence hypothesis, together with the toroidal blow-ups as the modifications of projective subdivisions. Further results are the regularity criterion, blow-ups of strata as star subdivisions, the barycentric modification, toroidal resolution and principalization. For toroidal morphisms in characteristic 0 it gives the equidimensionality and reduced-fibre criteria. The last layers treat log regular pairs with self-intersection, through their generalized cone complexes, and compare toroidal schemes with the chart-based toroidal embeddings of the classical literature, including the log Jacobian criterion. The roadmap is the geometric half of the toroidal family. It consumes log geometry from CrystallineCohomology and AdicCoefficientsAndComparisonsPartII, the combinatorics of ConeComplexesAndSubdivisions, and the integral toric schemes of WeilConjectures and GroebnerGeometry. Its consumers are weak factorization, toroidal semistable reduction, logarithmic weighted blow-ups and skeleta of Berkovich spaces. `Suggested.lean` states the two headline statements that the pins can express: the affine models over ℤ for the integral closure of monomial ideals and for the saturation threshold. Its docstring names each other headline and the carrier it lacks (log structures, cone complexes, and toric schemes of fans over ℤ).

## Roadmaps this one depends on that are still pull requests

- **ConeComplexesAndSubdivisions**: Conventions, §§0.1, 0.2, 1.1–1.4, 2.1–2.3, 3.1, 3.3, 4.1–4.4, 5.1, 5.2, 6.1, 6.3, 7.2, 8.2. It comes immediately before this roadmap in the merge order.
- **IntegralClosureOfIdealsAndReductionsPartII**: Conventions, §§5.1, 6.4, 6.5. It is earlier in the merge order.

Every other supplier is on main: CrystallineCohomology, AdicCoefficientsAndComparisonsPartII, LefschetzPencilsAndVanishingCycles, SchemeAndStackFoundations, PurityForFlatCohomology, AlgebraicModuliForArithmeticGeometry, StableReduction, WeilConjectures and GroebnerGeometry. No cited id is one that only an open revision defines.

The README mentions some roadmaps without consuming them, under Downstream consumers and Scope and ownership only:

- ToricWeakFactorization, WeightedBlowUps and NormalizedLinksAndModelFunctions, which are open and later in the merge order.
- LogCalabiYauPairs, which is open and not in the merge order; I resolved its §§3.1 and 3.3 at its head.
- WeakFactorizationOfBirationalMaps and ToroidalSemistableReduction, which are board packages and are named "planned", as the accepted review decided.

The depcheck reports no edge for any of them.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already had the required form: two simple definitions with real bodies (`saturatedMultiple`, `monomialIdeal`) and two headline theorems. It had no padding, no sorry'd data, no `set_option`, and its docstring names each headline that cannot be stated. The only change to the Lean file is the following:

- **Import header.** `import Mathlib` became the list from `#min_imports`: `Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs`, `Mathlib.RingTheory.ReesAlgebra`, `Mathlib.Tactic.TypeStar`, `TauCeti.Geometry.Toric.Algebraic.Cone.Basic` and `TauCeti.Geometry.Toric.Algebraic.DualSemigroup.Basic`. I dropped the suggested `Aesop.BuiltinRules`, which belongs to another package. The file elaborates under the new header.
- **Docstring.** The sentence "every such monoid is of this form (README 0.1)" now says that 0.1 applies to the sharp quotient `P/P^×`, since P is the product of that quotient with the lattice `P^×`. Section 0.1 treats only sharp monoids. The README Conventions bullet has the same correction.

**Signatures.** I appended `#check @name` for all four declarations and `#min_imports` to the file, built it once with the allowed `lake build`, then removed the lines. The elaborated types match the README statements in 1.3:

- `saturatedMultiple` and `monomialIdeal` keep `hi`, `σ` and the set.
- Both theorems keep `hi`, `hσ : IsToricCone i σ` and `G : Finset ↥(dualSemigroup hi σ)`, and G may be empty, as the README says.

No binder was lost, and the signatures did not change.

## Supplier replacements and duplication removals

Each item below is recorded timelessly under Scope and ownership in the README, and in the supplier contracts.

1. **AdicCoefficientsAndComparisonsPartII §4.1** (on main) states that the complement of the boundary of a log regular pair is dense and that X is normal. It also states that the rank strata are regular, locally closed and of codimension i. Sections 2.2 and 3.1 restated these as "Prove" items; they now cite §4.1 and prove only what is new: X ∖ U is the support of a reduced Weil divisor, and the strata are finite in number, irreducible and partition X.
2. **AdicCoefficientsAndComparisonsPartII §4.2** (on main) states two facts that 5.1 listed as a "Prove" bullet:
   - `J ↦ J·O_X` is injective on coherent log ideals;
   - such a J has nonempty stalks exactly when `J·O_X` is the unit ideal at the generic points.

   That bullet is now a cited sentence, and the step to `J·O_X|_U = O_U` is given in one clause. The strict case of base change in 5.2 also cites §4.2.
3. **GroebnerGeometry §2.5** (on main) owns the comparison between the faces of a toric cone and the faces of its dual semigroup. Section 0.1 stated it as `τ ↦ P ∩ τ^⊥`; it now cites §2.5 and keeps as its own target the bijection with Spec P together with heights. The same §2.5 states the orbit decomposition over an algebraically closed field. The face-locus statement of 1.1 is kept as a variant and now says in one clause how it differs: it holds over every ring R and identifies the characteristic monoid on each locus.
4. **Tau Ceti** `TauCeti.Toric.dualSemigroup_inf_ker_eq_sup` (`TauCeti/Geometry/Toric/Algebraic/DualSemigroup/Face.lean`) says the following. For a finitely generated cone σ and an element m of its dual semigroup, the dual semigroup of the face `σ ∩ ker m` is that of σ with `−m` adjoined. This is the localization of P at a face cut out by one element. Section 0.1 now cites it, and it has been added to the supplier contracts.

**Duplication sweep by object.** I searched for toroidal schemes and embeddings, toroidal modifications and blow-ups, Kato fans, cone complexes of log schemes, log regular pairs, saturated and normalized log blow-ups, order functions and ideals of the dual monoid, monomial ideals, Rees algebras, and saturation. The search covered every roadmap on main and in `Completed/`, the open heads listed in `scratch/open-pull-requests.md`, and the other open heads through `roadmaps grep` and `roadmaps show`. The results:

- **Main.** The "toroidal" hits are toroidal compactifications of Shimura varieties (AutomorphicBundles, HigherHidaAndColemanTheory, HodgeTateAndCanonicalSubgroups, PerfectoidShimuraVarieties), which are a different object. The "cone complex" hits are mapping cones or Newton complexes.
- **ConeComplexesAndSubdivisions** owns everything combinatorial. Its §§4.2 and 7.2 own the convexity of `−min mᵢ` for ideals of the dual monoid and the subdivision that function defines. Our 0.2 cites them, and adds fractional ideals, saturation and the bijection between saturated ideals and order functions.
- **IntegralClosureOfIdealsAndReductionsPartII §6.4** is the monomial case over a field; 1.3 works over ℤ and every toric monoid and cites it as a Check.
- **Consumers.** NormalizedLinksAndModelFunctions, ToricWeakFactorization, WeightedBlowUps, WeightedResolutionCharacteristicZero and ConeComplexesAndSubdivisions each cite ToroidalEmbeddings rather than owning its objects. NormalizedLinksAndModelFunctions cites §§2.3, 3.4 and 6.1–6.3 of this README, and all of these ids are unchanged.
- **LogCalabiYauPairs §§3.1 and 3.3** state the coend cone complex of a normal crossing pair and the blow-ups of its strata on their own carrier. That overlap is already recorded in both Downstream consumers and Scope, and no comparison is stated anywhere.
- **Declaration names.** No declaration of `Suggested.lean` has the fully qualified name of a declaration in a readable roadmap.

## Review remarks applied

The accepted review (REV-PKG-ToroidalEmbeddings~2) had 0 findings, one small correction (C01) and one format note (N01).

- **C01, applied.** The locator for the colimit in 8.1 was wrong. "Ulirsch §4.3, after Example 4.11" now stands at the sentence on strata, and the colimit cites "Ulirsch, Propositions 6.3 and 6.4, for log schemes locally of finite type over a field". I checked both against arXiv:1310.6269v4:
  - Proposition 6.3, in §6.2 "Tropicalization in the presence of monodromy", defines Σ_X as the colimit of the cones σ_U over strict étale maps from small log schemes.
  - Proposition 6.4 (= ACP, Proposition 6.2.6) gives `Σ_X = lim σ_E/H_E` over the strata.
  - The passage after Example 4.11 is the stratification E(ξ).
- **N01, applied.** Section 4.5 now defines "toroidal birational map" without the undefined word "proper". It records that the source definition (AKMW, Definitions 1.5.3 and 1.5.4, for varieties) also asks properness, meaning that both projections from the closure Γ of the graph are proper. It also gives the one-line reason this is automatic for varieties:
  - `(p₁, p₂) : Z → X₁ × X₂` is proper because the `X_i` are separated, and its image is Γ because U_Z is dense.
  - Each `Γ → X_i` is therefore universally closed, as well as separated of finite type.

## Other fixes from the upstream read

- **Invented roadmap name.** The README named "the proposed NormalizedLinksAndModelFunctionsPartII", a name that no roadmap or package uses. NormalizedLinksAndModelFunctions speaks instead of "roadmaps on skeleta of toroidal embeddings" among its consumers. The two mentions, in Downstream consumers and Scope, now say that. "The proposed WeightedBlowUpsPartII" became "the logarithmic part and the Part II proposed by WeightedBlowUps", which is how WeightedBlowUps names them.
- **Precision.** The non-sharp case of the monoid presentation goes through 0.1 for the sharp quotient (Conventions, and the Lean docstring).
- **Supplier contracts.** The GroebnerGeometry §2.4 contract said "used in a Check of 1.1"; 1.1 uses it in a statement, and the contract now says so.

## Adversarial mathematics pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, A₁ witness | `P = ⟨(2,0),(1,1),(0,2)⟩`, basis `f₁ = (1,1)`, `f₂ = (1,−1)` | `(a,b) = x f₁ + y f₂` with `x = (a+b)/2`, `y = (a−b)/2`; `a, b ≥ 0 ⇔ x ≥ |y|`; σ_P = `{u₁ ≥ |u₂|}`, spanned by `(1,±1)`, `|det| = 2` | holds | none |
| Conventions, sign of convexity | `J = ⟨(1,0),(0,1)⟩ ⊆ ℕ²` | `ord_J = min(a,b)`, concave; `−ord_J = max(−a,−b)`, convex, linear on `a ≤ b` and `a ≥ b`: star at `(1,1)` | holds | none |
| Conventions, monoid presentation in Lean | P non-sharp, `P = P̄ × ℤ^r`; `P = {0}` | `σ = σ_P̄ × 0` is salient and does not span; `σ^∨ ∩ M = P̄ × ℤ^r`; `N = 0` gives `P = {0}` | holds for the sharp quotient | wording: 0.1 applied to `P/P^×` |
| 0.1 faces and Spec | `ℕ²` | τ = 0, ray e₁*, σ give primes ∅, `{a>0}`, `P∖0` of heights 0, 1, 2; `v_p` for `ℕ×ℕ_{>0}` is `(0,1)` | holds | face bijection cited to GroebnerGeometry §2.5 |
| 0.1 negative controls | `⟨2,3⟩ ⊆ ℕ`; `P = ℤ` | `1 ∉ ⟨2,3⟩` but `≥ 0` on `ℝ≥0`; `σ_ℤ = {0}` | saturation and sharpness needed | none |
| 0.1 sharp homomorphisms | `h(p) = 0` for some `p ≠ 0` | `u∘h(p) = 0` for every u, so the image misses the interior | iff holds | none |
| 0.2 order functions | `⟨(2,0),(0,2)⟩`; `(−1,0)+ℕ²`; `J = P` | `2·min(a,b)`, `2·(1,1) ∈ 2J`, `J^sat = {a+b ≥ 2}`; `−a`; `0` | holds | none |
| 0.2 bijection `J ↦ ord_J` | concave conewise-linear integer-valued ψ | an integer-valued linear function on a full-dimensional rational cone is integral on its lattice points, which generate `L_P`, so it lies in `Hom(L_P, ℤ) = P^gp` | holds | none |
| 0.2 non-examples | `|a−b|`; `min(a, √2 b)` | values 1, 0, 1 at `(1,0)`, `(1,1)`, `(0,1)` (convex, not concave); slope `√2` | not order functions | none |
| 1.1 log smoothness | chart `0 → P`, any R; `R = k[ε]/(ε²)`, `P = ℕ` | cokernel `P^gp` free, `Spec R[P] → Spec R ×_ℤ Spec ℤ[P]` is the identity; `R[t]` is not reduced, so it is not log regular (log regular ⇒ normal) | holds; regularity of R needed | none |
| 1.2 charts | `τ = ⟨(1,0),(1,1)⟩` | `τ^∨ = {m₁ ≥ 0, m₁ + m₂ ≥ 0}` = `⟨(0,1),(1,−1)⟩`, chart `ℤ[y, x/y]` | holds | none |
| 1.2 lifting check | log point, `(a,b) ↦ a + 2b` | dual ray `(1,2) = (1,1) + (0,1)` lies in `⟨(1,1),(0,1)⟩`, chart `ℤ[x, y/x]`; `y/x` has exponent `(−1,1)` ↦ `1 > 0` | holds | none |
| Lean `isIntegral_reesAlgebra_monomialIdeal_iff` | `G = ∅`; `σ = 0`, `N = 0`; `ℕ²`, `G = {(2,0),(0,2)}`, `f = xy·t` | `G = ∅`: the right side is `P` at n = 0 and `∅` for n ≥ 1; the left side says the domain `ℤ[P]` is integrally closed in `ℤ[P][t]`. `N = 0`: `ℤ[t]` on both sides. `(xy t)² = x²y² t²`, with `(2,2) = (2,0)+(0,2)` and `c = 2` | true | none |
| Lean `saturatedMultiple` | `n = 0`; `G = ∅`, `n ≥ 1` | multiset of card 0, `c·p ∈ P ⇔ p ∈ P`, so `P`; no multiset of card `cn ≥ 1` from `∅`, so `∅` | as documented | none |
| Lean `exists_pow_monomialIdeal_saturatedMultiple` | `k = 0`; `G = ∅`; `⟨(2,0),(0,2)⟩`; `ℕ³`, `21a+14b+6c ≥ 42` | `k = 0`: `⊤ = ideal of P`. `∅`: `⊥^k = ⊥`, `n₀ = 1`. `k·{a+b ≥ 2} = {a+b ≥ 2k}`, so `n₀ = 1`. `7·(1,2,6) = (7,14,42)` = 4·(0,3,0) + 3·(2,0,0) + 5·(0,0,7) + (1,0,4) + (0,2,3), 14 points of weight 42, 42, 42, 45, 46. Below `(1,2,6)` (a ≤ 1, b ≤ 2, c ≤ 6) weight 42 needs `14b + 6c = 42` (a = 0; no solution) or `= 21` (a = 1; odd), and weight 43 needs `14b + 6c = 43` (odd) or `= 22` (no solution), so `(1,2,6)` is no sum of two points of weight ≥ 42 and `(1,2,6) ∉ 2J` | true; `n₀ > 1` occurs, so the existential is needed | none |
| 1.3 threshold route | generators of `P′^sat` of degree ≤ d | `((k+1)J)^sat = J + (kJ)^sat` for k ≥ d; for n ≥ d, `(knJ)^sat = (k−1)nJ + (nJ)^sat ⊆ k·(nJ)^sat ⊆ (knJ)^sat` | holds | none |
| 2.2 Check, three lines | `V(xy(x−y))` at the origin | `M̄ = ℕ³` (strict henselization factorial), `O/I = k^s`; formula reads `2 = 0 + 3` | not log regular | none |
| 2.3 Checks | `xy = p`; `xy = p²` | `M̄ = ℕ²`; `⟨x,y,p | x+y = 2p⟩` = A₁ | holds | none |
| 3.1 Check over ℝ | `z = 0`, `x² + y² = z²` | `L ∩ C` is one closed point `(1 : ±i : 0)` with residue field ℂ; strata: point, `L∖pt`, `C∖pt`, complement = 4 | holds | none |
| 3.5 Checks | `s ↦ sⁿ` | characteristic map `1 ↦ n`, dual `u ↦ nu`, cokernel `ℤ/n` | holds | none |
| 4.3 non-example | blow-up of `(0,1)` | `x = x₁t`, `y = 1 + t` a unit; class of x ↦ `(1,1)`; cone map `(a,b) ↦ a+b` with kernel `ℝ(1,−1)` | not log étale | none |
| 4.4 common refinement | stars at `(1,1)` and `(1,2)` | cones `⟨e₁,(1,1)⟩`, `⟨(1,1),(1,2)⟩`, `⟨(1,2),e₂⟩` | holds | none |
| 4.5 properness clause (new) | varieties, `p_i` proper | `Z → X₁×X₂` proper (`X₂` separated); image = closure of `(p₁,p₂)(U_Z)` = Γ; `Γ → X₁` closed in `X₁ × X₂`, so separated of finite type; universally closed because `Z → Γ` is surjective | holds | the clause replaces "proper" |
| 5.1 citation sentence (new) | `A¹ ⊔ A¹`, J empty on one copy | the nonempty locus of a coherent J is open and closed (locally `I·M` for a chart ideal I); on U, `M = O_U^×`, whose only nonempty ideal is itself | `J·O_X|_U = O_U` ⇔ nonempty stalks | restated as a citation of §4.2 |
| 5.1 Check, A₁ stratum ideal | `u = (2,0) = (1,1) + (1,−1)` | generators give `min(2, 2, 2) = 2`; minimum of ray coordinates is 1; `p − |q| = a + b − |a−b| = 2 min(a,b)` | holds | none |
| 6.2 non-commuting stars | `A³`, `a = e₁+e₂`, `b = e₂+e₃` | a then b: `⟨e₁,a,e₃⟩, ⟨a,e₂,b⟩, ⟨a,b,e₃⟩`; b then a: `⟨e₁,b,e₃⟩, ⟨e₁,a,b⟩, ⟨a,e₂,b⟩` | different | none |
| 6.3 barycentric as fan | X regular and connected | one zero cell (normal + connected ⇒ irreducible) and regular cones, as ConeComplexes §5.2 asks | hypotheses match | none |
| 6.4, 6.5 Checks | `⟨(1,0),(1,2)⟩`; `⟨(1,0),(1,3)⟩`; `min(2a,b)` | `det = 1, 1` after `(1,1)`; `det((1,1),(1,3)) = 2`, second star at `(1,2)`; values 1, 2, 0, 0 at `(1,1)`, `(1,2)`, `(1,0)`, `(0,1)` | holds | none |
| 7.1–7.3 Checks | `x^p y`; `x²y`; Kummer quotient | `ℤ²/ℤ(p,1) ≅ ℤ`, `1 ↦ p` at `x = 0`; `(a,b) ↦ 2a+b` onto ℤ, `ℤ → 2ℤ` on `e₁`; `k[x,y]/(x²,xy,y²)` of length 3 against degree 2 | holds | none |
| 7.2, 7.3 degenerate base | `B = Spec k`, trivial log structure | every cone maps onto the zero cell; fibre = X, normal in characteristic 0, hence geometrically reduced; lattice condition empty | both sides true | none |
| 9.2 Check, imperfect field | `D = V(t^p − a)`, `a ∉ k^p` | `d(t^p − a) = 0`, so `(t^p − a)·dlog(t^p − a) = 0`: `Ω¹_log` has torsion | not log smooth over k, yet toroidal | none |
| 9.3 Check | `x = u`, `y = uv` | `dlog y = dlog u + dv/v`; chart `(a,b) ↦ (a+b, b)` with `det = 1` | log étale at p | none |

## Unresolved

- **Gaps.** The acceptance is conditional on four declared supplier gaps on CrystallineCohomology, which remain as declared: `kato-completed-local-structure`, `log-regular-generization`, `log-regular-tor-independence` and `log-etale-cancellation`.
- **Questions for the human reviewers**, from the review and left as they are:
  - the licence classes of `akmw2002`, `adk2013` and `niziol2006`;
  - the reliance on the preprint `denef2013`;
  - whether some roadmap should state the comparison between Σ_X and the coend complex of LogCalabiYauPairs §3.1.
- **Ownership against open pull requests.** I checked by object the 41 heads listed with paths in `scratch/open-pull-requests.md`, and LogCalabiYauPairs at its head through `roadmaps show`. I searched the remaining open heads by vocabulary only, through `roadmaps grep`.
- **Suspicious passages.** I found no passage in any text I read that tried to direct this job.


Pull request: #4801 (roadmap/toroidal-embeddings at 1bc3ad5)
