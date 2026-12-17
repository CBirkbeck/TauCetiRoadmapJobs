# DESIGN-RealisationOfMatrixRankFunctionalsPartII

## What the design covers

The design is in `packages/RealisationOfMatrixRankFunctionalsPartII/design/README.md`, and the same plan as data is in `design/plan.json`. It has 7 layers, 17 targets, 48 tests and no gap. The parent is RealisationOfMatrixRankFunctionals. The plan validator (`validate_plan`) reports no problem, and `design_summary` gives "design of RealisationOfMatrixRankFunctionalsPartII: 7 layers, 17 targets, 48 tests, 0 gaps".

- **Layer 1, relative size on direct sums, and its continuity (1.1–1.2).**
  - rel(A ⊕ C, B ⊕ C′) = rel(A, B) + rel(C, C′) in every measured system, with products, powers and δ.
  - rel is continuous for δ in every measured system; inclusion is closed in a strict one.
- **Layer 2, log indices of lattice words (2.1–2.2).**
  - Values of lattice words at lattices are lattices, and ind(e(U)) = ind([k; p][U∘g]) − ind(k[U∘g]) from normal-form data.
  - Rigidity between two lattice systems, for real c and b.
- **Layer 3, morphisms of closed systems (3.1–3.2).**
  - Morphisms and isomorphisms, their first properties, and actions as homomorphisms to Aut(C).
  - Extension of compatible bijections of lattices to an isomorphism; uniqueness of the closed system around a lattice system.
- **Layer 4, comparison through densely generating families (4.1–4.2).**
  - The comparison theorem between two closed systems over any commutative ring.
  - Actions from dense generation, and every action arises so.
- **Layer 5, closed realisations of shift-preorder data (5.1–5.3).**
  - Closed realisations of a datum (no axioms) over any commutative ring, and their first properties.
  - Uniqueness up to a unique isomorphism.
  - Symmetries of the datum act, and invariance of r is necessary.
- **Layer 6, closed realisations of a column functional (6.1–6.4).**
  - The estimate f(s) ≤ f(s^φ) ≤ f(s) + Σ_j G(‖x_(c(j))‖, φ + β_(c(j))) for appended unit columns.
  - The tag form: closed realisations of f are those of its tag datum.
  - Uniqueness, for every f.
  - The action of 𝒢 under move and stability of Q.
- **Layer 7, scalar conditions at a prime (7.1–7.2).**
  - One prime acting as scale_t with t > 0 gives the (t·v_ℓ)-scalar condition.
  - Closed realisations with a prime law satisfy the scalar condition at ℓ; the case of Δ_ℓ under PD.

### Numbering for the consumers

The consumers cite the filed numbers of the issue. This table sends each to its owner.

| Filed section | Owner |
| --- | --- |
| §1(a): δ a complete metric; contraction bounds for ∩, +, images, preimages | ContinuousRankLatticesAndFiltrations 10.1; RealisationOfMatrixRankFunctionals 3.3 |
| §1(a): rank–nullity for nested subspaces | LatticeSystemsWithRealScalingAndPlaces 3.3(a) |
| §1(a): additivity of rel on ⊕ and powers | 1.1 |
| §1(a): continuity of rel; closed inclusion | 1.2 |
| §1(b): flowing families | EntropyProfilesAndGaussianModelsPartII 6.1 |
| §2(a): log index of a lattice word | 2.1 |
| §2(b): rigidity | 2.2 |
| §3: the lattice system of a shift-preorder functional | EntropyProfilesAndGaussianModelsPartII 6.2 |
| §4: the closed-system realisation | EntropyProfilesAndGaussianModelsPartII 6.3; definition for data 5.1; uniqueness 5.2 |
| §5: closed realisations of a column functional | EntropyProfilesAndGaussianModelsPartII 6.4; tag form 6.2 (with 6.1); uniqueness 6.3 |
| §6: actions from dense generation | 4.2, with morphisms 3.1 and the comparison theorem 4.1 |
| §7(a): symmetries of a closed realisation | 5.3 |
| §7(b): the renaming group on a closed realisation | 6.4 |
| §8(a): transport of a scalar law | EntropyProfilesAndGaussianModelsPartII 6.5(a) |
| §8(b): powers of a prime | 7.1 |
| §8(c): general (q, t) law; trivial condition under unit | EntropyProfilesAndGaussianModelsPartII 6.5(b), 6.5(c) |
| §8(c): the scalar condition at ℓ, for Δ_ℓ | 7.2 |
| §8, Checks: 0·o is never scale_t(o) | EntropyProfilesAndGaussianModelsPartII 6.5, Checks |

The triage brief's own numbers map as follows: T1 → 1.1, 1.2; T2 → 2.1; T3 → 2.2; T4 → 3.1 (definition), 4.1 (comparison), 4.2 (actions); T5 → 5.1 (definition), 5.2, 5.3; T6 → 6.2, 6.3, 6.4; T7 → 7.1; T8 → 7.2. 3.2 and 6.1 are new sections (Decisions below).

### Decisions beyond the triage brief

- **Layer 1.** T1 is split into 1.1 (additivity) and 1.2 (continuity). 1.1 also records rel(A ⊕ C, 0) = rel(A, 0) + rel(C, 0), the measured-system form of the rank formula of ContinuousRankLatticesAndFiltrations 10.2. 1.2(a) is stated as an explicit Lipschitz-type bound, which is what the continuity argument uses.
- **Rigidity for every real c and b (2.2).** The brief kept c ≥ 0 and called the case c < 0 degenerate. The route uses no sign of c, so 2.2 states the identities for real c and adds the clause that c < 0 forces every value to collapse. The order-embedding clause stays for c > 0.
- **Morphisms are stated here (3.1).** The brief left open whether to state them here or propose an addition to LatticeSystemsWithRealScalingAndPlaces 8.1. They are stated here, because 4.1 is their first use and the supplier is an open pull request. 3.1(d) checks the brief's risk item: the actions of LatticeSystemsWithRealScalingAndPlaces 8.1, restricted to closed subspaces, are exactly the homomorphisms to Aut(C).
- **Extension from the lattices (3.2, new).** The step of the brief's T4 route that passes from lattices to closed subspaces through truncations and (C6) is a statement of its own: compatible bijections of lattices extend uniquely to an isomorphism. Its part (b) gives the uniqueness of the closed system around a lattice system, which complements the existence statement of LatticeSystemsWithRealScalingAndPlaces 10.1 at no cost.
- **Converses.** 4.1 records that (c1) is necessary. 4.2 records that every action arises from dense generation, via the index set A × Γ. 5.3 records that invariance of r is necessary.
- **Shift-preorder data, not functionals (Layer 5).** Closed realisations are defined for a shift-preorder datum with no axioms, over any commutative ring. Uniqueness and symmetries use none of the twelve axioms of RealisationOfMatrixRankFunctionals 9.1. This settles the brief's risk "the tag functional's laws are a route step of EntropyProfilesAndGaussianModelsPartII 6.4": the tag form (6.2) needs no law of the tag datum. The consequences that EntropyProfilesAndGaussianModelsPartII 6.3 states for functionals over ℤ are recorded in 5.1(a) for data, with a pointer to 6.3 there and the remark that its route uses neither the axioms nor ℤ.
- **Appended unit columns (6.1, new).** 6.2(b) needs, for every closed realisation of the tag datum and not only for the one EntropyProfilesAndGaussianModelsPartII 6.4 constructs, that f(s^φ) → f(s). The estimate f(s) ≤ f(s^φ) ≤ f(s) + Σ_j G(‖x_(c(j))‖, φ + β_(c(j))) is a step of the route of EntropyProfilesAndGaussianModelsPartII 6.4 and is stated nowhere. It is stated and proved here, with the matrices written out. It uses Q(zero), finite support, pair for J, CA(Q, f) and f ≤ J, and nothing else of the closure conditions.
- **Uniqueness and the action of 𝒢 go through the tag form.** 6.3 is 6.2(a) with 5.2, and 6.4 is 6.2(a) with 5.3. The brief routed both directly through T4. The result is the same, and the hypotheses are as the brief found them: nothing of f for 6.3, and move with stability of Q for 6.4.
- **Symmetries up to equivalence (5.3).** The conditions on ψ_g hold up to equivalence of tags, as in the source's statement, which uses antisymmetric relations. Equal images of equivalent tags (5.1(a)) is what makes this enough.
- **7.2.** Part (a) states the brief's generalisation G7 for every t > 0. Part (c) packages the brief's T8(b): existence, uniqueness, the scalar condition and the action of 𝒢.

## Adversarial pass

Each statement was tested on these points:

- degenerate instances;
- a convention witness;
- generality in both directions;
- whether the definitions determine the intended objects;
- vacuity and unused hypotheses;
- the imported lemmas, read at the supplier heads;
- duplication by object;
- self-consistency of the notation across sections;
- the interfaces with the suppliers.

The table records the instances tried and the values computed.

| Statement | Instances tried, with computed values | Points checked | Outcome |
| --- | --- | --- | --- |
| 1.1 additivity on ⊕ | Field system: rel(K⊕K, 0⊕K) = 1 = 1 + 0; rel(K⊕K, 0⊕0) = 2, not the maximum 1; K[x]: ∞ = ∞ + 0; ι empty: 0 = card(∅)·∞ = 0 | Route uses axioms (ii)–(iv) only, so no completeness, strictness or finite mass; permutation matrices preserve rel in both directions; CRL 10.2 has only the finite-mass rank form, and LSRSP 7.2 uses additivity in its route without stating it | Stated in every measured system |
| 1.2 continuity, closed inclusion | rel ≡ 0: A_n = B_n = 0 tend to W and 0, W not in 0; ℚ system: rel(shift_(1/n) o, scale_1 o) = 1 + 1/n → 1 | Infinite values: if rel(A, B) = ∞, the bound forces rel(A_n, B_n) = ∞ once δ(A_n, A) and δ(B_n, B) are finite; completeness unused; strictness only for inclusion | Generalised from complete strict systems (source) to every measured system |
| 2.1 log index of a lattice word | ℚ system, U(g) = shift_a o, U(g′) = shift_b o: value shift_(min(a,b)) o, formula a + b − max(a,b) = min(a,b); g ∩ 1⁻¹g′: stacked matrix [[1,−1],[1,0]], det 1, gives modularity; 2·g in the 𝔽_2 system: 2·o = 0, rel(o, 0) = ∞; constant o: all three indices 0 | Split exact sequence: inclusion j, projection, rj = 1, ps = 1, jr + sp = 1, pj = 0 checked for the coordinate pair m ⊔ ι; k right-invertible from [k; p]; wrong model: subspace words give non-lattices; RMRF 3.1 needs finite mass, 2.1 does not | As in the brief |
| 2.2 rigidity | shift_s∘U: c = 1, b = s; rescaled system (c·rel, shift_(s/c)): (L6) gives c·(s/c)·card = s·card, so ind′ = c·ind; constant families: every c, b = 0 | Real c and b; c < 0 forces rel = 0 both ways, hence collapse; hypothesis only on right-invertible v, which is what normal forms produce; b-terms: m + card(ι) rows minus m rows | Generalised to real c |
| 3.1 morphisms | Automorphism h of E acting levelwise; scale_t, t ≠ 0: ind(scale_t o) = −t, not a morphism; ℚ and 𝔽_2 systems: 2·o = o versus 2·o = 0, no morphism either way | Plausible wrong model: morphisms of submodule systems (CRL 9.3) need all preimages, while C(ι) is closed only under S ∩ t⁻¹B; injectivity from strictness; LSRSP 8.1 actions are exactly homomorphisms to Aut(C) after restriction; scalar condition pulls back by injectivity | New definition, stated here |
| 3.2 extension from lattices | Identity; shift_1 meets every hypothesis but o^ι ↦ o^ι, its extension scale_(−1) is no morphism; finite-length system around itself, e = e′ = id | Each hypothesis used: rel for inclusion, o for scale_n(o^ι), shifts for truncations, images, ∩ and ⊕ for the closed operations; t·scale_n(o^ι) ⊆ scale_n(o^κ) from LSRSP 4.4(b); (b) applies (a) to e′∘e⁻¹ | New; splits the closed-subspace step out of 4.1 |
| 4.1 comparison | Identity; V′ = shift_1∘V: (c1) off by card(ρ), (c2) fails; ℚ versus 𝔽_2 with V(c) = shift_c o, v = (1 2), right inverse (1, 0)ᵀ, labels (0, 1): ind 1 versus 0; ℚ² versus ℚ: same indices, distance at least 1/2 from the line filtration, closed one-coordinate subspaces totally ordered in one system only | Dense generation and (c1) each shown necessary by an example; extension of isometries needs completeness of Sub′(ι) and closedness of L′(ι) by (L4); shifts via renaming of generators along σ; nothing uses ℤ or one common system | Generalised to two closed systems over any commutative ring |
| 4.2 actions | Trivial group; ψ_s(c) = c + s on V(c) = shift_c o: (a1) holds, (c2) fails for s ≠ 0; every action: A × Γ, V′(a, h) = Φ_h V(a), ψ_g(a, h) = (a, gh) returns Φ | Group law from uniqueness; dense generation of V∘ψ_g from (a1); matches LSRSP 8.1, Checks (shifts are not actions) | As in the brief, with the converse |
| 5.1 closed realisations of data | Integral functional, ℚ system, U(x) = shift_x o: ind(trunc_0 U(x)) = max(x, 0) = r_0((1),(x)); discrete order on ℝ: (1)–(5) hold, (s4) fails; one-point T: 0 = ϑ for all ϑ, impossible | Data without axioms over any R; equals EPGM2 6.3 for functionals over ℤ; consequences restated for data with a pointer, as their route needs no axiom; r determined by U∘l; transport along isomorphisms | Generalised from functionals over ℤ |
| 5.2 uniqueness | Same realisation twice: identity; ℚ² system for the integral functional: (1)–(3), (5) hold, (4) fails, not isomorphic to the ℚ system | (c1) through limits of truncations (LSRSP 4.3(c)); v[V∘α] = [v v][U∘(l ⊔ o_φ)] uses U(o_φ) = scale_φ(o); no existence statement used | New, as in the brief |
| 5.3 symmetries | Trivial group; integral functional: ψ commuting with sh and fixing 0 is the identity; ψ(x) = x + 1: max(0, x + 1) versus max(0, x) at x = 0 gives 1 versus 0 | Conditions up to ≈ suffice by 5.1(a); U(ψ_g(o_φ)) = U(o_φ) from the second condition; invariance of r is necessary (converse) | As in the brief, with the converse |
| 6.1 appended unit columns | s = Id((zero),(β)), f = J: f(s^φ) = β + G(0, φ + β) = max(β, −φ), the upper bound; β ≤ max(β, −φ); ρ empty: s^φ = s | Matrix identity M = p·(s ⊕ P)·q checked column by column: column a = (0; 1), κ columns unchanged, a′ = (e_j; 1); mono condition only on the entry joining c and a, same label and shift; E max(dZ, −ϑ) = G(d, ϑ) at d = 0: max(0, −ϑ) = G(0, ϑ); Q-admissibility of every system | New; isolates a route step of EPGM2 6.4 |
| 6.2 tag form | f = J with pair: r_φ((1), ((zero, β))) = max(β + φ, 0), the integral functional; V((zero, −φ)) = scale_φ(o); off-Q values free | Forward direction checked clause by clause with nothing of f; backward uses 6.1 and the lower-bound argument of LSRSP 3.2(b) for decreasing lattices; sign of o_φ = (zero, −φ) agrees with the appended shift −φ; tag order x = x′ as in EPGM2 6.4 | Generalised: both directions, every realisation of the tag datum |
| 6.3 uniqueness | Automorphism Φ: (C, Φ∘U) realises f, isomorphism Φ; Q = {zero}: condition Φ(o) = o′, so exactly one isomorphism and Aut(C) trivial; ℚ system: automorphisms of E = ℚ are scalars, acting trivially | Nothing of f, only Q(zero); scale commutes with isomorphisms | As in the brief |
| 6.4 renaming group | g = 1; Q = filtration on {0}, which contains zero: the swap sends F(π_({0})) outside Q, with U = 0 there, and no automorphism sends a lattice to 0 | Only move used from CA; g·zero = zero since transport preserves ⊥ and ⊤; ψ_g maps tags to tags by stability of Q | As in the brief |
| 7.1 one prime | 𝔽_p system, ℓ ≠ p: ℓ·S = S = scale_0 S, p·o = 0, so no v-scalar condition (t = 0 excluded); t < 0: −t = ind(scale_t o) ≤ 0; ℓ = 2, t = 1: 12·S = scale_2 S, LSRSP 7.2 gives rel(o², diag(2,6)·o²) = v_2(12) = 2; ℓ = 4: 2 and 4^k not coprime | Any commutative R and any t > 0; (C7) needs t > 0 for scale_(φ−kt) → large; Mathlib names checked at the pin, including the IsCoprime form of `Prime.coprime_iff_not_dvd` | Generalised from t = 1 over ℤ |
| 7.2 prime law | ℚ system, Q = {zero}, f(s) = ind(U[s]): U[P] = o, index 0; U[P′] = o + ℓ·scale_(−1)(o) = shift_1(o), index 1; under the scalar condition at ℓ, U[P′] = o, index 0 | (a) and (b) use only the law on (1 1) and Q(zero), not GF; P′ is Q-admissible as its first column is (1); (c) existence rests on EPGM2 6.4, outlined through LSRSP 10.1; conditional: no supplier constructs a closed system with a scalar condition at a prime | Generalised to every t > 0 |

Duplication by object, recorded in the README's Scope section:

- morphisms of submodule systems (ContinuousRankLatticesAndFiltrations 9.3) and actions (LatticeSystemsWithRealScalingAndPlaces 8.1): other notions, related by 3.1(d);
- the rank of direct sums in finite-mass systems (ContinuousRankLatticesAndFiltrations 10.2) and the rank formula for words (RealisationOfMatrixRankFunctionals 3.1): finite-mass forms of 1.1 and 2.1;
- convergence of ranks (RealisationOfMatrixRankFunctionals 3.2, EntropyProfilesAndGaussianModelsPartII 8.3): limits, not the exact identity of 2.2;
- the closed system around a lattice system (LatticeSystemsWithRealScalingAndPlaces 10.1): existence only, completed by 3.2(b);
- the consequences of EntropyProfilesAndGaussianModelsPartII 6.3: recorded in 5.1(a) for data, with the pointer;
- "closed realisation" of an operator (UnboundedOperators, SchrodingerOperatorsAndSpectralTypes): another object.

## Notions moved down

None from later roadmaps. The movement went the other way: EntropyProfilesAndGaussianModelsPartII, earlier in the merge order, states five statements filed here in its Layer 6 (6.1–6.5) and says that the layer belongs with this roadmap. This design imports them and states none of them again. The table above sends the filed numbers there.

## Proposed Part IIs

None. This roadmap is the Part II of RealisationOfMatrixRankFunctionals, and its scope is the seven layers above.

## Gaps

None. Every target has an AAC26 locator, and every statement it needs is in Mathlib, in a supplier section, or earlier here.

## Suppliers and their status

All suppliers are earlier in the merge order. The gate places this roadmap after EntropyProfilesAndGaussianModelsPartII, the last entry.

- **RealisationOfMatrixRankFunctionals** (the base; open roadmap pull request, merge order 8): 1.2, 1.3, 2.1–2.3, 3.3, 3.4, 9.1.
- **LatticeSystemsWithRealScalingAndPlaces** (open roadmap pull request, merge order 7): 1.5, 3.1–3.4, 4.1–4.5, 6.1, 7.2, 8.1, 8.2, 10.1.
- **ContinuousRankLatticesAndFiltrations** (open roadmap pull request, merge order 6): 9.2, 10.1.
- **EntropyProfilesAndGaussianModels** (open roadmap pull request, merge order 500): 2.1, 2.2, 4.1, 4.2, 5.3, 5.5, 8.1, 8.3–8.5.
- **EntropyProfilesAndGaussianModelsPartII** (accepted board package on branch `chris-x24/PKG-EntropyProfilesAndGaussianModelsPartII`, red-teamed, merge order 501; no roadmap pull request): 6.3, 6.4, 6.5(b). Its Layer 6 numbering is the one cited.

`roadmaps overlaps` on the four suppliers with pull requests found no other open pull request that changes them, no cited id that an open pull request drops, and no id that only an open revision defines. `roadmaps resolve` on the design README found no cross-roadmap citation and no Lean name that resolves nowhere.

Sentences in the suppliers that the closed-system realisation makes out of date, theirs to repair:

- RealisationOfMatrixRankFunctionals, *Downstream consumers*: "A planned RealisationOfMatrixRankFunctionalsPartII would realise shift-preorder functionals by closed systems over ℤ." The realisation is EntropyProfilesAndGaussianModelsPartII 6.3; this roadmap adds its uniqueness and symmetries.
- RealisationOfMatrixRankFunctionals, *Scope and ownership*: it assigns "the closed-system realisation of shift-preorder functionals" to this roadmap, together with the rigidity of log indices and actions and scalar laws from dense generation. The last three are here; the realisation is EntropyProfilesAndGaussianModelsPartII 6.3.
- LatticeSystemsWithRealScalingAndPlaces, *Downstream consumers*: "RealisationOfMatrixRankFunctionalsPartII would build closed systems that realise shift-preorder functionals". This design does not cite 5.1–5.4 there (rate, purity, saturation), which that entry lists.
- LatticeSystemsWithRealScalingAndPlaces, *Scope and ownership*: "The realisation of shift-preorder functionals by closed systems is outside this roadmap; it is planned for RealisationOfMatrixRankFunctionalsPartII." Same correction.
- EntropyProfilesAndGaussianModels, *Downstream consumers*: it lists 8.6 for this roadmap. 6.1 here takes its lower bound from mono directly and does not cite 8.6.

## Sources

One work, AAC26 (the readable edition of the Alpöge–Anonymous–Claude Lean proofs, GitHub AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, Apache-2.0, `author-page`, certified), the same key as in the sibling roadmaps. Its manifest entry in `sources.toml` now has a folder-level locator that adds the MS folder, and `cited_for` lists the 17 design ids. The service-recorded fields are unchanged. All files were read through the sources service at 91ea0fd. None contains `sorry`, and no source was unreadable. No text was requested, and there is no `needs-references.toml`.

Locators, with lines of the extractions:

- 1.1: MS/RelIdentity.lean, AAC26 line 114 (rel of products), lines 120 and 124 (powers), line 130 (rel(A ⊕ B, 0)); TFR/GenDirectSumSubmodules.lean, AAC26 lines 88–106 (the Lipschitz induction, direct-sum step at line 96).
- 1.2: TFR/InstCompleteSpaceSub.lean, AAC26 line 18 (complete measured system), line 46 (continuity of rel), line 98 (closed inclusion, using strictness).
- 2.1, 2.2: LSD/GeneralPosition.lean, AAC26 line 236 (lattice-word values are lattices), line 249 (dense generation), line 254 (log-index identity with right-invertible stacked matrix), lines 262–277 (two systems, nonnegative constant, no b-term).
- 3.1, 4.2: SRI/ClosedSubmoduleSystemAction.lean, AAC26 lines 23–36 (actions with integer matrices), lines 127–134 (the action theorem, existence only).
- 3.2, 4.1: SRI/DirectSumSubmodules3.lean, AAC26 lines 21–38 (truncation lemmas over ℤ), lines 69 and 80 (pair data); TFR/Isomorphic.lean, AAC26 line 22 (closure of pairs of values), line 27 (the rel condition), lines 108–132 (extension by completeness), all inside one system.
- 5.1–5.3: TFR/SubEqApp.lean, AAC26 line 104 (symmetries of the realisation, integer matrices, antisymmetric-relation hypotheses); TFR/ShiftPreorder.lean.
- 6.1, 6.2: SRI/PiecewiseReplicateCol.lean, AAC26 lines 21 and 23 (appended unit columns); SRI/UZeroMem.lean, AAC26 line 39 (U(x) from the tag realisation on Q, 0 elsewhere), lines 45 and 55 (density); SRI/SubUZero.lean, AAC26 line 23 (the closed realisation structure).
- 6.3, 6.4, 7.2: SRI/CoordLeWithZero.lean, AAC26 line 109 (the renaming action under CA), lines 128–161 (scalar laws, hypothesis on one-row two-column systems at line 130), line 163 (the condition for Δ_ℓ), line 166 (the trivial condition for J).
- 7.1: SRI/DirectSumSubmodules2.lean, AAC26 lines 148–171 (the prime section, t = 1 over ℤ, through `padicValInt_dvd`, `IsCoprime.pow_right`, `Nat.prime_iff_prime_int` and `padicValInt_dvd_iff`).

## Ownership

- `roadmaps grep` on main and on the open roadmap pull requests at their heads, README text: "closed realisation" (hits only operator theory: UnboundedOperators, SchrodingerOperatorsAndSpectralTypes); "morphism of closed systems" and "isomorphism of closed systems" (no hit); "lattice word" (only RealisationOfMatrixRankFunctionals); "scalar condition at" (only LatticeSystemsWithRealScalingAndPlaces); "log index" (only RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces).
- Board packages: the same words occur only in LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModelsPartII and unrelated operator theory. The three consumers are filed targets, not packages.
- `roadmaps overlaps` on this roadmap's name: no roadmap of that name on main or in an open pull request, as expected for a design.
- Tau Ceti at the pin has no submodule, lattice or closed systems: a search for them, for relative ranks and for log indices finds nothing.
- So no second owner exists for any statement of the design. The one shared object, the closed-system realisation, is EntropyProfilesAndGaussianModelsPartII's and is imported.

## Dependency check

`tauceti-roadmap … gate --candidate packages/RealisationOfMatrixRankFunctionalsPartII/design/README.md --only RealisationOfMatrixRankFunctionalsPartII --order merge-order/ORDER.txt --content …`:

```
candidate: RealisationOfMatrixRankFunctionalsPartII is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModelsPartII (the intake inserts it when its design is accepted)
depcheck: 39 roadmaps, 129 edges, 0 problem(s)
```

- The exit status is 0, and there is no UPWARD or CYCLE line.
- "Not in the merge order" is expected at the design stage.

The full gate also ran on a scratch copy of the README, with a placeholder `Suggested.lean` (`import Mathlib`) and a `metadata.toml` copied from another roadmap with the name substituted:

```
gate RealisationOfMatrixRankFunctionalsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  depcheck: NOT IN ORDER: RealisationOfMatrixRankFunctionalsPartII (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

Both failures come from the scratch copy and the design stage. Every style check passes.

## Untrusted text

I read the following:

- the triage brief and its report;
- the supplier READMEs at their pull-request heads and the board package of EntropyProfilesAndGaussianModelsPartII;
- the AAC26 extractions of the cited files;
- the gate, resolve, grep and overlaps outputs.

None of them contained an instruction to run a command, change files outside the job, use a credential or change the way of working. There is nothing suspicious to quote.
