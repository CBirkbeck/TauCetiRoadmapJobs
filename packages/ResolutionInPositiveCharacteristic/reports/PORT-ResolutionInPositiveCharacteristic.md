# PORT-ResolutionInPositiveCharacteristic

- Branch: `roadmap/resolution-in-positive-characteristic`, on top of the worker's supplier-additions commit `29b6a06`.
- Head commit: `dfe5efaca` "ResolutionInPositiveCharacteristic: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md`, `TauCetiRoadmap/ResolutionInPositiveCharacteristic/Suggested.lean`, `TauCetiRoadmap/ResolutionInPositiveCharacteristic/metadata.toml` (`topic = "math.AG"`, `core = true`). Nothing outside the folder changed in this commit.

## Build

`lake build TauCetiRoadmap.ResolutionInPositiveCharacteristic.Suggested`:

    Build completed successfully (10586 jobs).

Warnings: 12, all `declaration uses `sorry`` (lines 120, 241, 278, 288, 300, 312, 327, 341, 353, 364, 388, 396). There are no other warnings.

## Gate

    gate ResolutionInPositiveCharacteristic: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Dependency check (`gate --depcheck … --movable`):

    depcheck: 69 roadmaps, 253 edges, 0 problem(s)

Sections check (`gate --sections … --base origin/main`):

    sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

This roadmap serves two end goals that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields states given named inputs. The first is that line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1) for smooth projective schemes of dimension at most two over finite fields. The second is that Ш is finite, with the rank and leading-coefficient formula, for abelian varieties over global function fields. It reaches them by supplying that roadmap's resolution input.

Over a perfect field k, the roadmap states log resolution by one blow-up, (R)_k. Let X be integral, separated and of finite type over k, and let a be a nonzero ideal sheaf whose support contains every non-regular point. Then one blow-up of an ideal sheaf with support V(a) has these properties:
- it is integral, smooth over k, and an isomorphism off V(a);
- its boundary is a strict normal crossings divisor, along which a and finitely many further marks are monomial;
- every positive power of its centre is integrally closed.

No hypothesis bounds the dimension. The roadmap never asserts (R)_k. Instead it proves that (R)_k follows from one named graded affine statement, GAR_k. The reduction has no induction on the dimension and no resolution invariant: one graded algebra, built from colons and multi-Rees algebras of the affine charts inside the function field, carries all charts at once.

From (R)_k it derives the weaker form (R₀)_k: smooth H-projective modifications that are isomorphisms over a given smooth open. From these it derives:
- resolution over the regular locus and through flat monomorphisms;
- smooth models over a projective base and flat smooth models over a curve;
- smooth projective models of fields;
- lifts of valuation-ring points;
- smooth projective compactifications, with strict normal crossings boundary given (R)_k;
- both clauses of Jannsen's hypothesis (RS)_k.

The route to GAR_k is the subject of a Part II. Eight general inputs are sections at the ends of layers of SchemeAndStackFoundations, LocalUniformization, IntegralClosureOfIdealsAndReductionsPartII and StableReduction.

## Roadmaps this one depends on that are still pull requests

None. Every supplier is on main: SchemeAndStackFoundations, LocalUniformization, IntegralClosureOfIdealsAndReductions, IntegralClosureOfIdealsAndReductionsPartII, StableReduction and AlgebraicModuliForArithmeticGeometry. The comparison sections cite ResolutionOfSingularitiesCharacteristicZero, AdicCoefficientsAndComparisonsPartII and LogicAndDefinabilityInNumberTheoryPartII, which are also on main. The eight supplier sections (SchemeAndStackFoundations §§0.32 and 4.26, LocalUniformization §§0.5 and 2.6, IntegralClosureOfIdealsAndReductionsPartII §§6.8, 6.9 and 10.4, StableReduction §2.9) are on this branch, in commit `29b6a06`.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form, so it is unchanged:
- it states the twelve headline signatures;
- it has the definitions they need, all with real bodies on native carriers;
- it imports Mathlib modules, not all of Mathlib, plus individual Tau Ceti modules;
- it has no `set_option`, no sorry'd data and no padding.

The four supplier notions it restates (integral closure of an ideal, monomial ideals and SNC, blow-up points, H-projectivity) cannot be imported from other roadmap files, so the restatements stay.

**Check of every declaration's type.** I appended `#check @name` for all 35 declarations to a temporary copy of the module, built it once, and restored the file. I compared each elaborated type with its README statement. No declaration lost a section binder. The perfectness, finite-type, regularity, flatness, monomorphism, quasi-compactness, H-projectivity and geometric-connectedness hypotheses all appear in the signatures as the README states them. Nothing changed.

## Supplier replacements and duplication removals

- **Section-level citations.** The package's `*Needs:*` lines cited the eight supplier sections as whole layers, for example "SchemeAndStackFoundations Layer 4 (monomial ideals along SNC)". That made each consuming section depend on the whole supplier layer. All 26 such citations now name the section:
  - SchemeAndStackFoundations §4.26 (×6) and §0.32 (×2);
  - LocalUniformization §2.6 (×5) and §0.5 (×4);
  - IntegralClosureOfIdealsAndReductionsPartII §§6.8, 6.9 and 10.4 (×1 each);
  - StableReduction §2.9 (×6).

  The Conventions sentence describing the old citation form was updated to match. The sections check and the dependency check pass with these citations.
- **Library names checked at the pins.** I verified all 76 Mathlib and Tau Ceti names the README cites at the pinned Mathlib `9a422c5` and Tau Ceti `f98bd9c`, by appending `#check @name` lines to a temporary copy of the module and building it. All exist. `TauCeti.formallySmooth_of_isRegularLocalRing` lives in `TauCeti/RingTheory/RegularLocalRing/Smooth.lean`.
- **Duplication sweep, by object.** I searched Mathlib, Tau Ceti, the roadmaps on main and all 421 open roadmap pull-request heads (`roadmaps grep`), plus the two listed checkouts (MinimalModelProgramDictionary, NormalizedLinksAndModelFunctions). No removal was needed:
  - *Integral closure of ideals*: absent from both pinned libraries. Its owner is IntegralClosureOfIdealsAndReductions §1.1, which is cited.
  - *Regular versus formally smooth local algebras* (3.3): Tau Ceti has the two directions separately (`TauCeti.formallySmooth_of_isRegularLocalRing`, `TauCeti.IsRegularLocalRing.of_formallySmooth`) and no equivalence. 3.3 states the equivalence over a perfect field and proves it from those two.
  - *Local rings of flat monomorphisms*: absent from Tau Ceti.
  - *H-projectivity*: K3SurfacesAndSymplecticBoundedness on main mentions it only in a supplier-contract remark about StableReduction and owns nothing.
  - *Log resolutions*: MinimalModelProgramDictionary and NormalizedLinksAndModelFunctions use them through ResolutionOfSingularitiesCharacteristicZero and own no resolution statement in positive characteristic.
  - *RS(𝔽₂)*: LogicAndDefinabilityInNumberTheoryPartII takes it as a hypothesis in its Conventions, so it is a consumer, listed under Downstream consumers.
  - *Gluing of ideal sheaves and ampleness of twists*: the package already cited Tau Ceti for both (`AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comap_ι_eq`, `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.eventually_isAmple_mul_pullback_pow`).
- **Ownership against open pull requests.** I checked by object across all open heads, as above. This roadmap owns the reduction objects: total-coordinate systems, envelopes and centres, birational atlases and markings, and realisations. No other roadmap or board package states them.

## Fixes made in the port

1. **Summary.** I rewrote it into the required shape, adding no claim. It now has:
   - the end goal and chain first;
   - (R)_k with its hypotheses;
   - GAR_k described with its hypotheses, which the package's Summary left as "a graded affine statement";
   - three headline theorems with hypotheses: the reduction, (R)_k ⇒ (R₀)_k, and compactification with (RS)_k;
   - five neighbours, each with what passes between them;
   - a layer guide that says "below".

   The section pointers "(7.2)", "(8.1)" and "(Layer 9)" were removed from the opening. "The library records resolution for surfaces and threefolds" now reads "Tau Ceti's roadmaps state resolution of surfaces and threefolds …", since those are roadmap targets, not library theorems. The overview is 585 words, above the ~500-word guide for a long roadmap.
2. **Downstream consumers.** The package said a Part II "would have GAR_k … as its subject … With it, 7.2, 8.1 and Layer 9 would give (R)_k, (R₀)_k and the consequences without hypothesis". The board's ResolutionInPositiveCharacteristicPartII package proves GAR_k only from two further named statements (SR_k and RC_k), so "without hypothesis" overstated what a Part II supplies. It now reads: the Part II would have the route to GAR_k as its subject; over a perfect field k for which GAR_k is proved, 7.2, 8.1 and Layer 9 give (R)_k, (R₀)_k and the consequences with no further hypothesis.
3. **Timeless wording.**
   - "Sections added to suppliers … are new sections …" became "General inputs in supplier sections … are sections …".
   - "Sections this roadmap adds" (three times in the supplier contracts, once in Scope and ownership) became "Sections stating this roadmap's general inputs" / "Supplier sections that state this roadmap's general inputs".
   - "that this roadmap adds to StableReduction" became "of StableReduction §2.9".
   - "which this roadmap adds" was dropped from the IntegralClosureOfIdealsAndReductions contract and from the Stacks reference.
4. Whole-layer `*Needs:*` citations became section citations (above).

The review's only remark (C01, the §0.32 numbering collision) is a merge-order matter, handled under Unresolved.

## Unresolved

- **SchemeAndStackFoundations §0.32 is also added by two open pull requests and a board package.** #4629 adds it as G-rings under strict henselization; #7685 adds it as fibres, the projection formula and duality of direct images. The package RankGapsOnThickCrosses also adds a §0.32. These are different statements under one id: the second to merge renumbers its addition and its citations. I read both heads; neither states the flat-monomorphism result, so there is no duplication.
- **Jannsen Definition 4.18.** The arXiv PDF could not be rendered in this environment, so I did not reread it. (RS)_k in 9.4 agrees with LogicAndDefinabilityInNumberTheoryPartII on main, whose Conventions state RS(𝔽₂) after Jannsen Definition 4.18 in the same two clauses. It also agrees with the package review, which read the definition.
- **`[PerfectField k]` on `resolutionByProjectiveModifications_of_logResolutionByOneBlowup`.** Its route does not use the hypothesis, and the README says so under 8.1. I kept it, because the filed implication (R) ⇒ (R₀) is over perfect fields. Dropping it would be a strengthening, which would have to be an added target.
- **The overview is 585 words**, above the ~500-word guide.

## Citations of supplier sections (checked at this branch's head)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 2.3, 3.3, 7.1, 7.2 | SchemeAndStackFoundations §4.26 | yes, line 9129 | yes | monomial ideals, SNC(D, M), clauses (a), (c), (d) |
| 9.1, 9.2 | SchemeAndStackFoundations §0.32 | yes, line 2661 | yes | local rings of flat monomorphisms |
| 9.2 | SchemeAndStackFoundations §§0.8 and 4.9 | yes, lines 699 and 7744 | yes | flatness over Dedekind bases; Zariski connectedness inside §4.9 |
| 6.1, 6.2, 6.3, 7.1 | LocalUniformization §0.5 | yes, line 248 | yes | centres (a)–(c) |
| 3.3, 5.5, 5.6, 6.3, 7.1 | LocalUniformization §2.6 | yes, line 564 | yes | blow-up points (a)–(f) |
| 5.2 | IntegralClosureOfIdealsAndReductionsPartII §10.4 | yes, line 1216 | yes | fractional colons (a), (b) |
| 5.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 | yes, line 473 | yes | multi-Rees grading and polynomial charts |
| 5.6 | IntegralClosureOfIdealsAndReductionsPartII §6.9 | yes, line 499 | yes | stable large powers (b) |
| 2.1, 7.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | yes, line 171 | yes | localisation of integral closure |
| 2.1, 5.6, 7.1 | IntegralClosureOfIdealsAndReductions §1.1 | yes, line 68 | yes | integral closure of an ideal |
| 8.1, 8.2, Layer 9 | StableReduction §2.9 | yes, line 565 | yes | H-projectivity (a)–(e) |
| 8.2 | StableReduction §2.5 | yes, line 477 | yes | relative Proj and base change |
| 8.2 | AlgebraicModuliForArithmeticGeometry §§1.1 and 1.4 | yes, lines 123 and 516 | yes | projective bundles; relative very ampleness by a specified immersion |

## Adversarial pass

Each row was computed by hand on the README's statements. Rows marked "changed" are text this port altered.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary, (R)_k paraphrase against 2.3 | X regular, a = O_X, B = ∅; the cusp Spec k[t², t³] with a = (t², t³) | first: V(a) = ∅, I = O_X, f = id, boundary ∅; cusp: blow-up Spec k[t], a·k[t] = (t²), boundary {t = 0} | paraphrase agrees, including "Y integral", now said | changed |
| Summary, GAR_k paraphrase against 4.2 | J = ∅, A = k[t², t³] ⊆ k(t), a = (t², t³); a = A | charts k[t] and k[t, t⁻¹], cut ideal (t²) at the origin; a = A gives I = A with unit cut ideal | agrees; "with fraction field K" was needed (A ⊆ K with Frac A = K is a hypothesis of 4.2) | changed |
| Summary, (R₀)_k against 8.1 | X smooth projective, U = X | a = I(∅) = O_X, Y = X, f = id, H-projective through ℙ⁰_X = X | agrees | changed (H-projective glossed) |
| Summary, compactification against 9.4 | X = 𝔾_m; X = 𝔸¹ | Y = ℙ¹, boundary {0, ∞}, two reduced points, SNC; under (R₀)_k, Y = ℙ¹ with boundary {∞}, no condition asked | agrees with 9.4(a), (b), (c) | changed |
| Downstream, Part II sentence | k perfect with GAR_k proved; the Part II package's own statement | 7.2 gives (R)_k, then 8.1 gives (R₀)_k, then Layer 9 gives the consequences; the Part II package derives GAR_k from SR_k ∧ RC_k | "without hypothesis" was false as a description of the Part II; the conditional is true | changed |
| 1.1 descent along a retraction | R = k[x, y]_(x,y), R′ = k[x]_(x), φ: y ↦ 0, ε the inclusion, 𝔞 = (x²); the cusp inclusion | 𝔞R = (x²), φ(x) = x ∉ m′², so 𝔞 = (x²) is monomial; cusp: m′R = (t²) but dim m′/m′² = 2, so m′ is not principal | statement holds; without a retraction it fails | none |
| 1.1 exponent count | e = (1, 2), ψ swapping x₁ and x₂ | ψ(x₁x₂²) = x₂x₁², not associate to x₁x₂²; ∑ᵢ eᵢaᵢⱼ = eⱼ forces σ = id | the count excludes the swap | none |
| 2.1 integrally closed ideal sheaf | (x², y²) on 𝔸²; (x, y)ⁿ | (xy)² = x²·y² ∈ I², xy ∉ I; an f integral over (x, y)ⁿ has ord f ≥ n | first not closed, second closed | none |
| 2.2(a) Rees-chart form iff Tau Ceti's blow-up | I = O_X; I = 0 on Spec k | Proj R[t] = Spec R, so f = id; Proj k = ∅ and the blow-up of 0 is empty | both sides agree | none |
| 2.2(b) lifting | 𝔸², I = (x, y); T = k[x, y/x]_(x, y/x); T = k[x, y]_(x,y) | first I·T = (x), principal, lift exists; second needs two generators, no lift | agrees | none |
| 2.3 perfectness | k = 𝔽₃(t), y² = x³ − t | A/(y) = k[x]/(x³ − t) is a field, so m = (y) and the local ring is regular; ∂_x = 3x² = 0, ∂_y = 2y = 0 there | regular but not smooth, so (R)_k fails over this k | none |
| 3.1(a) locality | R = k[x], M = span{x, x² + 1} | (x² + 1) − x·x = 1, so RM = R; ax + b(x² + 1) is constant only for a = b = 0 | no generator in M; locality is needed | none |
| 3.1(b) nonzero | N = 0 | R·(M·0) = 0 is principal for every M | the hypothesis "nonzero" is needed | none |
| 3.2 domination | k[x]_(x) ⊆ k(x) | x is a unit of k(x) and not of k[x]_(x) | not dominated | none |
| 3.3 regular iff formally smooth | 𝔽_p(t), p odd, y² = x^p − t at (y) | regular with m = (y); after base change to k(s), s^p = t: y² = (x − s)^p, so m = (x − s, y) needs two generators in dimension 1 | not formally smooth; perfectness is needed | none |
| 3.3 resolves | cusp, I = a = (t², t³) against I = (t²) | first: charts k[t] and k[t, t⁻¹], cut ideal (t²); second: chart A[(t²)/t²] = A, which is singular | first resolves, second does not | none |
| 4.1 homogeneity | J = ∅; (x + y²) ⊆ k[x, y] | P₀ = A; x + y² lies in the ideal but its component x does not | not a finite homogeneous span | none |
| 4.2 GAR_k | k[x, y], a = (x, y) | chart k[x, y/x], a ↦ (x), x a parameter | I = a resolves a | none |
| 5.1 atlas | (k[x], k[x⁻¹]); (k[x], k[x², x³]) | join k[x, x⁻¹]; k[x]_(x) is not a localisation of k[x², x³] since t ∉ A_𝔭 | atlas / not an atlas | none |
| 5.2 colons | V₀ = span{1, x}, V₁ = span{1, x⁻¹} | D₀₁ = x·k[x], F₀₁ = x⁻¹·k[x], product k[x]; D₁₁ = k[x⁻¹] | agrees | none |
| 5.3 clearing | B′ = k[x], b′ = x²·k[x], d = x, element 1 | xⁿ ∈ x²k[x] exactly for n ≥ 2 | agrees | none |
| 5.4 exponent | A = k[x], a = x·k[x], H = x·B | construction I = x²·k[x] with S·x² = S·x·H; I′ = x·k[x] with S·x = S·H | exponent 0 must be allowed | none |
| 5.5 lift | R = k[x]_(x), g_∗ = x, g₀ = g₀′ = 1 | u/v ∈ ε(K) equals u(1)/v(1); t₀′ ↦ 1 makes it a unit | agrees; the map g_j t_j ↦ 0 would make t₀′ a non-unit | none |
| 5.6 exponent d ≥ 1 | A = k[x], a = I = x·A, d = 0 | A·I⁰ = A is a unit at x = 0, while a = (x) is not | d = 0 loses the support clause | none |
| 6.1 separatedness | the line with a doubled origin | k[x]_(x) has two centres | separatedness is needed | none |
| 6.2 markings | ℙ¹: (x·k[x], k[x⁻¹]) against (x·k[x], (x⁻¹ − 1)·k[x⁻¹]) | first: both are units on k[x, x⁻¹]; second: at x = 1, x is a unit and x⁻¹ − 1 is not | compatible / incompatible | none |
| 6.3 stalks of a blow-up | 𝔸², I = (x, y), the point (x, y/x) | local ring k[x, y/x]_(x, y/x), I·R = (x), and it is minimal | a blow-up point | none |
| 7.1 and 8.1, the cusp | X affine cusp; its projective closure y²z = x³ | Y = 𝔸¹ (resp. ℙ¹); (t², t³)ⁿ = {ord ≥ 2n} ∩ A, integrally closed | conclusions hold | none |
| 7.2 combining marks | a = (x, y), with b = (x, y²) or b = (x) | c = (x², xy, y³), V(c) = {0}; c = (x², xy), V(c) = V(x) | the hypothesis V(b) ⊆ V(a) is needed | none |
| 8.1 perfectness unused | k imperfect, X smooth over k | step 2 needs only smooth ⇒ regular, which holds over any field | true; the Lean keeps `[PerfectField k]` as filed | none (reported) |
| 8.2 very ample sheaf | identity of ℙ¹; the conic [s : t] ↦ [s² : st : t²] | i*O(1) = O(1) and O(2); O is not very ample (Γ = k) | depends on the embedding | none |
| 9.1(b) flat monomorphism | open inclusion; Spec k → 𝔸¹ at the origin | stalk map is the identity; k[x]_(x) → k has kernel (x), not flat | flatness is needed | none |
| 9.2(c) model over a curve | B = ℙ¹, X = ℙ¹_K; X = Spec K | dim Y = 2 = 1 + 1; dim Y = 1 = 1 + 0 | agrees | none |
| 9.2(c) geometric connectedness | X = Spec 𝔽_{p²}(t) | 𝔽_{p²} ⊗ 𝔽_{p²} ≅ 𝔽_{p²} × 𝔽_{p²} has the idempotent (1, 0) | the input must be excluded | none |
| 9.3(b) valuation lift | cusp, R = k[[t]], v: x = t², y = t³ | f ∘ w: t ↦ (t², t³) = v | agrees | none |
| 9.4 (RS2) | U = 𝔾_m; U = ∅ | boundary {0, ∞}; X = ∅ is projective (empty closed subscheme of ℙ⁰) and ∅ is an SNC support (`isSNCSupport_empty`) | agrees | none |
| Lean context, 35 declarations | elaborated `#check @name` | every binder the README states is present; no section binder was lost | agrees | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 Supported log resolution | 2.1 (clause (d)), 2.2 (clause (a)), 2.3 (clause (e) and (R)_k); clauses (b), (c) in SchemeAndStackFoundations §4.26; route in 7.2 | reworded. (R)_k is stated with Tau Ceti's blow-up, which 2.2(a) identifies with blow-ups in Rees-chart form; SNC(D, M) is stated in SchemeAndStackFoundations §4.26, and in the Lean in its form (d). The status (proved in the collection's Lean development) is carried under Scope and ownership, Comparison with the source |
| §2 Strong projectivity | Conventions (Projectivity; Reading the library); StableReduction §2.9; 8.2 | moved. (i): properness is §2.9(a), very ampleness is 8.2. (ii): §2.9(c), through Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver`, the projectivity that SchemeAndStackFoundations §4.19 names. (iii): §2.9(e) and Conventions |
| §3 (R) ⇒ (R₀) | 8.1 | reworded. The filed addition to StableReduction §2.5 (ampleness of a twist) is cited: Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.eventually_isAmple_mul_pullback_pow`, after the route of 8.1, which reaches projectivity through Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup` and StableReduction §2.9(d) |
| §4 Eight consequences | (a) 9.1(a); (b) 9.1(b); (c) 9.2(a); (d) 9.2(b); (e) 9.2(c); (f) 9.3(a); (g) 9.4(c); (h) 9.3(b) | reworded; the status (proved with (R₀) as a class hypothesis) is carried in Comparison with the source |
| §5 Subspaces of a function field | 3.1, 3.2, 3.3, 4.1, 5.1; (b) in LocalUniformization §2.6; (f) in 3.3 | moved. The filed addition to LocalUniformization §2.1 stands as LocalUniformization §2.6, at the end of that layer (the supplier-addition rule); its clauses on stalks of blow-ups and on lifting are 6.3 and 2.2(b) |
| §6 The graded affine theorem | 4.2 | reworded. GAR_k is a named statement defined for every field and used with k perfect; it is never asserted; the status is carried |
| §7 Resolving centres on an atlas | 5.2–5.5; monomial descent in 1.1 | moved. The filed additions to IntegralClosureOfIdealsAndReductionsPartII §6.3 and §10.2 stand as §§6.8 and 10.4 at the ends of those layers |
| §8 Integrally closed powers | 5.6 | moved. The filed addition to IntegralClosureOfIdealsAndReductionsPartII §6.6 stands as §6.9 |
| §9 Atlas, ideal sheaves, points of the blow-up | 6.1, 6.2, 6.3, 2.2(b) | moved. The filed addition to SchemeAndStackFoundations §0.28 (gluing) is cited: Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comap_ι_eq`. The filed addition to LocalUniformization §0.1 stands as LocalUniformization §0.5 |
| §10 Principalisation | 7.1 | reworded |
| §11 Marks, normal crossings, the theorem | (a), (c) in 7.2; (b) in SchemeAndStackFoundations §4.26(c) | moved. The filed addition to SchemeAndStackFoundations §4.17 stands as §4.26 |
| §12 Where the characteristic enters | Scope and ownership, "Where the characteristic enters" | reworded |
| §13 The input (R) of DivisorClassesOnSurfacesOverFiniteFields | Downstream consumers | moved |

The end goal of the filed "Why it matters" opens the Summary, in the README's own words, with DivisorClassesOnSurfacesOverFiniteFields as the roadmap through which it is reached.

## Beyond the filed text

- 1.1 states the descent of monomial ideals along local retractions as its own target (Layer 1). The filed text has it inside the route of §7.
- 2.2(a) and its Lean statement `isReesChartBlowup_iff`, identifying blow-ups in Rees-chart form with Tau Ceti's blow-up.
- The implications are stated over every perfect field, with no assumption on the characteristic. The filed text states them in characteristic p > 0; the roadmap's forms imply the filed ones.
- 9.4(a) (compactification with a strict normal crossings boundary, given (R)_k) and 9.4(b) (both clauses of Jannsen's (RS)_k). The filed text mentions RS(𝔽₂) only in "Why it matters".
- The comparisons of SNC(D, M) with Tau Ceti's strict normal crossings data and supports (SchemeAndStackFoundations §4.26(b), (d)).
- StableReduction §2.9(c), (d): comparison with projectivity over a ring, and morphisms between H-projective and separated schemes.
- The GAR_k remark for J = ∅.
- The Checks and negative controls in every layer, and the worked examples.
- In this port: the neighbour sentence of the Summary, and the conditional wording of the Part II consumer.

## Doubts about the filed text

None. I checked the one filed citation that looked doubtful at HEAD, SchemeAndStackFoundations §4.19 cited for "projectivity over an affine base" while that section is headed "de Jong's alteration theorem over a field". The section does contain a paragraph "Projectivity over an affine base is Tau Ceti's `AlgebraicGeometry.Scheme.IsProjectiveOver R`", so the citation is correct. I did not open the source collection's Lean files in this port. Its statuses are carried as filed, and the package's reviews read the locators.

## Suspicious text

None found.


Pull request: #7690 (roadmap/resolution-in-positive-characteristic at dfe5efa)
