# Design report: ToricLogarithmicAndTropicalGeometryDictionary

## What the design covers

The design is in `packages/ToricLogarithmicAndTropicalGeometryDictionary/design/README.md`, with its
data form in `design/plan.json` (36 targets in 8 layers, one planned supplier addition).

It is a dictionary roadmap, as filed. Each of the 26 filed definitions is a numbered section, or part
of one, with its own *Needs* line, its basic facts and Checks. Ten supporting sections state the
notions the filed Needs lines require that no roadmap on main, in the merge order or in an open pull
request states (filed rule "No gaps"). These are 3.3 local monodromy, 5.1 log structures on
algebraic stacks, 5.2 Artin fans, 5.3 log curves, 5.4 tropicalization of fine log stacks, 7.1
superforms, 7.2 weighted polyhedra and polyhedral currents, 8.1 δ-forms on Berkovich spaces (split
from the filed δ-form) and 8.3 weight functions and Kontsevich–Soibelman skeleta, together with 2.1
Cox presentations. The filed four layers become eight, each named by its mathematics:

- 1 toric stacks;
- 2 Cox presentations and virtual resolutions;
- 3 fan rings and integral tropical manifolds;
- 4 maximally degenerate Calabi–Yau spaces;
- 5 log stacks, log curves and tropicalization;
- 6 punctured maps;
- 7 superforms and δ-forms on tropical spaces;
- 8 Berkovich δ-forms and skeleta.

Theorems of the papers are cited remarks with locators, not targets. These are the Deligne–Mumford
property and coarse space of toric DM stacks over ℂ, the existence of `X₀(B, P, s)` and its
dependence on the class of s, existence and uniqueness of slab functions, algebraicity of the
moduli of punctured maps, independence of the δ-integral from charts, and birational invariance of
skeleta.

Decisions that differ from the triage (`target.md`). In each case the filed text is followed.

- **Stacky fans** are a planned supplier addition to ConeComplexesAndSubdivisions Layer 2 (id §2.5,
  checked with the worker's `additions.accepted_ids`, which returns `['2.5']`; no roadmap cites
  `ConeComplexesAndSubdivisions §2.5`). The filed text places them there ("ConeComplexesAndSubdivisions
  unit after §2.4"; "stacky fans in ConeComplexesAndSubdivisions"); the triage had planned them
  locally as 1.1.
- **Simplicity (3.7)** is carried as filed, with "κ ≠ 0 exactly when" and nonempty sets. The filed
  wording is Chan–Leung–Ma, Definition 2.9 (chan-leung-ma-fukaya-conjecture line 516). It is
  equivalent to GS I, Definition 1.60, by GS I, Remark 1.61 (3) (gross-siebert-log-degeneration-data-i
  lines 1678–1682): drop the indices whose κ vanishes, which keeps conditions 2–3 since a face of an
  elementary simplex is elementary. The triage proposed to "correct" the filed wording to GS I's; that
  is not a correction, and the comparison is stated as API instead.
- **Weight function (8.3)** is carried with the filed normalisation, the log relative canonical bundle
  `ω_(𝒳/R)(𝒳_(k,red) − 𝒳_k)`. It is the log-discrepancy normalisation of Yang Li, §2.3 (the paper
  that uses it; yang-li-intermediate-complex-structure lines 215–232), and the filed Check 3 value 0
  is right in it. Mustaţă–Nicaise's (4.2.3) weight is this one plus m
  (mustata-nicaise-weight-functions lines 863–866), computed in the Conventions witness and in 8.3.
  The triage proposed to change the filed definition and the filed value; neither is wrong.
- **Integral tropical manifold (3.2)** is carried in the filed form: fan structures along every cell
  with complete fans, B a manifold. This is Chan–Leung–Ma, Definition 2.2
  (chan-leung-ma-fukaya-conjecture lines 315–332). GS-F's vertex form, which allows boundary, is stated
  beside it as the general form, not the other way round.
- **Stable maps.** The filed supplier AlgebraicGromovWittenTheory §3.1 is not on main, not in the merge
  order, and not among the open pull requests whose files this brief gives. The pinned Tau Ceti has
  prestable and stable maps over any base: `TauCeti.AlgebraicGeometry.PrestableMap`
  (`TauCeti/AlgebraicGeometry/Curves/StableMaps/Basic.lean:77`),
  `TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap` (`…/StableMaps/Stable/Basic.lean:182`) and
  `TauCeti.AlgebraicGeometry.PrestableMap.pullbackFunctor` (`…/StableMaps/Category.lean:354`). These
  are cited instead.

## End goal

The filed "Why it matters for the library" gives no end goal: it reports the census of papers that
use the definitions. So the Summary names none. It describes the roadmap as a dictionary, and the
consuming papers are listed under `## Downstream consumers`.

## Ownership and overlap

- **Searches.** `roadmaps grep` (case-insensitive, fixed strings) over main and every open roadmap
  pull request found no owner of any of these objects:
  - stacky fan, toric stack, Artin fan, superform, tropical manifold, Lagerberg;
  - virtual resolution, essential skeleton, gluing data, fan ring.
- **Homonyms and other uses.**
  - "Punctured map" occurs only for SymplecticFieldTheory's pseudoholomorphic curves, named in Scope
    as a homonym.
  - "Log curve" occurs only in AnabelianGeometryAndNonabelianChabauty, which uses stable log curves
    pulled back from the stack of stable curves.
  - "Weight function" occurs elsewhere only in other senses; LocalUniformization uses Mustaţă–Nicaise
    §2.4 (monomial points), not weight functions.
- **Board packages.** A grep of all packages' README, target and design found only WeightedBlowUps'
  and ToroidalEmbeddings' triage notes (stacky fans, Artin fans and toric stacks unowned, Artin fans
  outside ToroidalEmbeddings). It also found mentions of Kontsevich–Soibelman in another sense, the
  motivic DT invariants of DonaldsonThomasTheoryDictionary. The board-packages-under-review index is
  empty.
- **Open pull requests.** The ownership check against open pull requests used the tool's index of all
  474 open roadmap pull requests (`roadmaps grep`, `roadmaps show`). MinimalModelProgramDictionary
  (#6482) and NormalizedLinksAndModelFunctions (#4796) were read at their heads; they are earlier in
  the merge order (positions 407 and 502) and are cited by section.
  - PolyhedralAndCubicalComplexesDictionary (#6414, position 517) owns metric (M_κ) polyhedral
    complexes, not integral affine ones, and is not cited.
  - `roadmaps overlaps ToricLogarithmicAndTropicalGeometryDictionary` reports that no roadmap of that
    name exists on main or in a pull request, so there is no second copy.
- **ScatteringDiagrams.** On main it now has §§1.6–1.7, the facet maps and reconstruction that the
  triage expected from a pull request. 3.2 cites §1.6.
- **No sweeping claim.** The README makes no claim that nobody else states something.

## Notions moved down, proposed Part IIs

- None moved down: no notion is taken from a roadmap later in the merge order.
- No Part II is proposed. A later roadmap on the same subjects (mirror gluing after ScatteringDiagrams,
  punctured Gromov–Witten invariants, forms and currents on Berkovich spaces) would cite these
  sections; none is planned here.

## Gaps (planned supplier additions)

- `stacky-fans` → ConeComplexesAndSubdivisions, "Layer 2: Subdivisions and lattice alterations",
  next id §2.5. It is needed by 1.1–1.3. The full unit (statement, proofs to give, Checks) is in the
  README under Exact supplier contracts and in `plan.json`'s `gaps[0].detail`. It is general (any fan
  on a lattice, any finitely generated target group). It belongs there: the filed text puts it there,
  and it is the combinatorial input that ConeComplexesAndSubdivisions §2.4's lattice alterations
  specialise (the last item of the unit).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 toric stack, strict | β = id; orthant + quotient by (1,…,1); Θ; non-separated line | G trivial; coker β^* = ℤ via Σa_i, G = diagonal 𝔾_m → ℙⁿ; G = 𝔾_m stabilizer 𝔾_m at 0; β^*(1) = (1,1), coker ℤ via a − b, weights (1,−1), orbits over xy = 0 two points | true | none |
| 1.1 non-strict | β : ℤ → ℤ ⊕ ℤ/2, 1 ↦ (1,1) | presentation (a,c) ↦ (a, a + 2c), dual (x,y) ↦ (x + y, 2y), det 2, H⁰ = 0, H¹ = ℤ/2, image of L^* = class of (1,0) = 0 → 𝔸¹ × Bμ₂; with N/N_tors: 𝔸¹ | added Check (plausible wrong model: forgetting torsion) | added |
| 1.1 strict ⇔ H⁰ = 0 | coker β finite | β^* injective (GS Remark 2.3) ⇒ H⁰ = ker β^* = 0 | true | none |
| 1.2 F_ℓ | 𝔾_m; ℙⁿ; [𝔸¹/μ_m]; 𝔽₄ | basis 1,…,t^(ℓ−1) gives degree ℓ; degree ℓⁿ on 𝔾_mⁿ; ζ ↦ ζ^m = 1; a² = a+1: F₂(a) = a, absolute a ↦ a² = a+1 | true | added 𝔽₄ Check |
| 1.2 ℓ = 0 | ray | t ↦ 1 sends origin to 1, closed stratum not preserved | ℓ ≥ 1 needed | Check |
| 1.3 ℙ(1,2) | b = (2, −1) | β^*(1) = (2,−1); (a,b) ↦ a + 2b kills (2,−1), surjective; weights (1,2); stabilizer of (0,1): t² = 1 | true | none |
| 1.3 root stack | b₁ = m on the ray | J = (1) (empty product), Z = 𝔸¹, G = μ_m, invariants R[x^m] | true | coarse space via WeightedBlowUps §0.3, any base |
| 1.3 smooth Σ | N free vs N = ℤ ⊕ ℤ/3, b = (1,0),(−1,0) | free: N_σ = N ∩ span σ, trivial G_σ; torsion: ℙ¹ × Bμ₃ (BCS Example 3.6) | filed Check needs N free | stated "N free (so b_i are the primitive generators)" + non-example |
| 1.3 M₁,₁ | N = ℤ ⊕ ℤ/2, b = (2,1),(−3,0) | DG(β) ≅ ℤ, weights (6,4), gcd 2 → generic μ₂ | true | added |
| 1.3 multi-weighted blow-up | WeightedBlowUps §7.1 | β surjective ⇒ ℤ^(Σ(1)) ≅ ℤⁿ ⊕ ker β, coker β^* ≅ ℤ^(E(𝔞)); X(Σ̂) = 𝔸^(Σ(1)) ∖ V(J) | true | added |
| 1.3 charts / lattice alteration (checker's note) | simplicial σ, b_i independent | N_σ ∩ span τ = N_τ for faces; σ regular for N_σ | the BCS alteration has regular cones; singular alterations are toric stacks of 1.1 (canonical stacks) | resolved by "require regular altered cones" |
| 2.1 Cox presentation | ℙⁿ; 𝔾_m (checker's note); ℙ¹ × ℙ¹; smooth Σ with torus factor | B = (x_i); S = R[t^(±1)], A = 0, B = S; B = (x_i y_j), S/(x₀,x₁) killed by B, y₀ injective on it; A = ℤ^(Σ(1))/N′^*, degree of Laurent variables 0 | true | torus factors by Laurent factor (checker's note) |
| 2.1 M̃ = 0 ⇔ B-torsion | f.g. M over Noetherian S | Spec S ∖ V(B) = ⋃ D(x^σ̂); M_(x^σ̂) = 0 ∀σ ⇔ killed by powers of each generator ⇔ by a power of B | true | API |
| 2.2 virtual resolution | free resolution; Koszul on ℙⁿ; S vs S/B^k; 𝔾_m | H₀ = S/B, higher 0 (regular sequence); S̃ = O ≠ 0, kernel B^k not B-torsion (domain); B = S | true | second reason added to filed Check 3 |
| 3.1 fan ring | single cone; two rays; quadrants; ℙ² fan | associativity via faces; xy = 0; xu = yv = 0, V(xu,yv) = 4 planes, 4 lines; xyw = 0 | true | ℙ² Check added |
| 3.1 projections | p ∉ σ, p, q ∈ τ, p + q ∈ σ | p + q ∈ σ ∩ τ, a face of τ ⇒ p, q ∈ σ | true | none |
| 3.2 reflexive boundary | Ξ reflexive | star of ray = normal fan of dual facet (min convention) | true | none |
| 3.2 filed vs GS-F | L-shape (three quadrants) | manifold with boundary, |Σ_v| not convex | GS-F excludes; filed form (complete fans) excludes too | filed form is the definition, GS-F the general form |
| 3.3 focus-focus κ | ScatteringDiagrams §6.3 with v₊ = (0,1), v₋ = (0,−1) | transport through σ₊ = {u>0} then σ₋: m ↦ T(m) = (u, v − u); (1.1) with d_ω = (0,−1), ď = du gives (u, v − κu) ⇒ κ = 1 | true | Check |
| 3.3 additivity | three vertices on ρ | loops concatenate away from Δ; transvections with a ∈ Λ_ρ, ⟨a, ď⟩ = 0 commute and add | true | API (used by 3.6) |
| 3.4 convexity | max(0,x), min(0,x) | max ≥ x and ≥ 0, strict off cones; min: l = x on ℝ_(≤0), min(0,x) = 0 < x for x > 0 | true | filed reason made precise |
| 3.5 orientation | loop reversed | T ↦ T⁻¹, ď ↦ −ď ⇒ κ unchanged | true | Check |
| 3.6 base change | v₀ → v₁ | m_(v₁v) = m_(v₀v) − m_(v₀v₁) | true | positivity hypothesis not added (filed has none) |
| 3.7 simple, dimension two | κ = 1, 2 | Δ₁ = [0, κ d_ω], Ď₁ = [0, κ ď] (n = κ ď from (2.1) vs (2.3)); lattice length κ | κ = 1 simple, κ = 2 not | none |
| 3.7 filed form vs GS I | p minimal; dim τ = 0, n | dropping indices keeps faces elementary; no edges / no codim-one cells ⇒ p = 0 | equivalent | API |
| 4.1 coboundary | t_τ | s_τρ · s_ωτ|_ρ = t_ρ t_τ|_ρ⁻¹ t_τ|_ρ t_ω|_ρ⁻¹ = s_ωρ; s_ττ = 1 | true | none |
| 4.1 lifting for s = 1 | D(1, ρ, v) | 1 = 1 | true | none |
| 4.2 standard reflexive simplex | v = e₁ | edges e_j − e₁, −Σe_i − e₁ project to e₂,…,e_n, −(e₂+…+e_n): ℙ^(n−1) fan ⇒ V(v) = V(x₁⋯x_n) | true | Check states the computation |
| 4.2 circle | k = 1, 2 | k = 1 has two morphisms vertex → edge (excluded); k = 2 two ℙ¹ at two points | k ≥ 2 | stated |
| 4.3 slab function | xy = t(1+w) | f = 1 + w; value at w = 0 is 1 (normalized); zero locus w = −1 | true | none |
| 4.4 node | φ = max(0,m) | C_v spanned by (−1,0), (1,1), det −1 ⇒ ℕ²; (0,1) = sum ⇒ q = xy | true | none |
| 4.4 torus fibre | v ∉ ∂B | (0,1) interior since φ_v(0) = 0 < 1 | true (needs v ∉ ∂B) | hypothesis stated |
| 4.4 P_v sharp | strictly convex φ_v, complete Σ_v | φ(m) + φ(−m) = 0 ⇒ −m ∈ C₁ = {φ = l₁} ∋ m, contradiction | true | API |
| 4.4 k[P_v]/(q) = k[Σ_v] | m, m′ in different cones | φ(m+m′) < φ(m) + φ(m′) by additive strict convexity (ConeComplexesAndSubdivisions §4.1) ⇒ product ∈ (q) | true | API |
| 5.1 log stack on a scheme | Yoneda | value at id_X determines the rest by strict pullback | true | Check |
| 5.2 Artin fans | (𝔸¹,0); (𝔸², xy); trivial, disconnected | strata connected ⇒ 𝒜_ℕ, 𝒜_(ℕ²); π₀ of a disconnected scheme has 2 points | true; "geometrically connected" needed | stated |
| 5.3 log curve | nodal curve over the trivial log point | model (iii) needs ρ_q ≠ 0 in Q = 0 | not a log curve | non-example added |
| 5.4 Σ(X) | nodal cubic; (𝔸²,xy) | quadrant with two rays identified; quadrant | true | none |
| 5.5 tropical maps | one edge ℓ = s, slope 2 | h(v₂) = 0 + s·2 = 2s; s = 0 contracts | true | none |
| 6.1 puncturing | trivial base; ℕ² + (1,−1) | unit m has α(m) ≠ 0; α of base part q = 1 is 0 at the log point | true | Check added |
| 6.2 trivial target | f^*M_X = O^× | generation by M_C and O^× gives M_C | true | none |
| 6.3 contact order | z ↦ z^k; off boundary; −1 at a mark | f^♭(1) = k; M̄ = 0; ghost Q ⊕ ℕ | true | none |
| 6.4 basic monoid | smooth domain; one node | no V_η constraints, cones 0: Q_τ = 0; one length: ℕ; over ℕ², ℕ → ℕ² not iso | true | none |
| 6.5 contact order d | z ↦ z^d | pull back of the coordinate has order d | true | none |
| 6.6 trivial log | no punctures | basic structure from the nodes, objects = stable maps | true | Tau Ceti instead of AlgebraicGromovWittenTheory |
| 7.1 superforms | d′d″ f; F(x) = 2x | d″d′f = −d′d″f; F^* gives 4φ(2x), integral 2∫φ = |det F|∫φ | true | none |
| Conventions: integral sign | r = 2 | dx₁∧dξ₁∧dx₂∧dξ₂ = −dx₁∧dx₂∧dξ₁∧dξ₂ (one transposition) | Lagerberg vs CLD/Gubler differ by (−1)^(r(r−1)/2) | convention pinned with witness |
| 7.3 Stokes sign | [α] | d′(α∧η) = d′α∧η + (−1)^(deg α) α∧d′η, ∫ = 0 ⇒ (d′[α])(η) = ∫ d′α∧η; other sign gives −[d′α] | true | Check states both |
| 7.3 half-line | [ℝ_(≥0)] | −∫₀^∞ g′ = g(0) | bidegree (1,0) at a point | added |
| 7.4 tropical line | three rays; two rays | (−1,0)+(0,−1)+(1,1) = 0; (−1,−1) ≠ 0 | true | none |
| 7.4 half-line | [ℝ_(≥0)] | d′ not polyhedral (point currents have bidegree ≥ (1,1)) | not a δ-form | non-example added |
| 7.5 stable intersection | (1,0) and (1,2); L·L | |det| = 2; pairs of rays have |det| 1 | true | none |
| 8.2 integral | 𝔾_m; points; t ↦ t²; vertex current | ∫φ; Σ f(x); 4φ(2x) → 2∫φ; L ∩ (H + v) one point of weight 1 | true; filed "maximal cells only" gives 0 on the vertex current | corrected per the checker's note: T(1) |
| 8.3 weight normalisations | Yang Li local form; Tate curve | ord^rel(Ω_t) = a_i + b_i − 1, filed μ = a_i, MN μ = a_i + b_i ⇒ wt = a_i/b_i vs a_i/b_i + 1; Tate: 0 vs 1 | consistent | comparison stated |
| 8.3 shifts | t^a ω, ω^⊗r | μ + aN ⇒ +a; r·μ ⇒ r·wt | true | none |
| 8.4 Tate curve | I_n, n ≥ 2 | snc (components smooth), ω_(𝒳/R) trivial ⇒ Sk(X) = Sk(𝒳) (MN Example 4.5.6) = circle | true | locator added |
| 8.4 ℙ¹ | κ = −∞ | MN (4.6.4) | empty | none |

## Sources

- The manifest has 26 entries, unchanged in keys, with their locators and `cited_for` updated to the
  design; `sources check`: 0 problems. The locators were read in the cached extractions. Witness lines
  used:
  - GS Definitions 2.4–2.5 at lines 207–215, 2.14–2.16 at 291–304, 3.2 at 352, 4.1 at 500;
  - BCS §3 at 229–262, Proposition 4.3 at 465;
  - HHL §5 at 1865–1874;
  - GS-F (1.1)–(1.3) at 451–467, Construction 1.17 at 755–819;
  - GS I Definition 1.60 at 1633–1661;
  - CLM Definitions 2.2, 2.9, 2.13, Condition 2.16 and (2.7)–(2.17) at 330, 516, 694, 734, 780–887;
  - ACGS Definitions 2.1–2.33 at 408–1247 and Theorem 3.10 at 2576;
  - GS13 Definition 1.3 at 230 and Definition 1.6 at 289–307;
  - AW Definitions 2.2.3 and 2.3.2 at 311 and 371;
  - Mihatsch Definitions 2.13 at 812, 2.29 at 1328, 2.41 at 1810, 4.2 at 2784, 4.10 at 3107;
  - GK Definitions 2.3, 2.9 and 5.8 at 782, 920, 2562;
  - Gubler 2.4 at 170–200;
  - Lagerberg Definition 1.6 at 265;
  - MN (4.2.3) at 863, Theorem 4.5.5 at 1273, Example 4.5.6 at 1289, (4.6.4) at 1315;
  - NX (3.2.1) at 318;
  - Yang Li §2.3 at 211–238;
  - Jensen–Yu Definition 2.4 and Proposition 2.7 at 218 and 289;
  - Cox Proposition 1.1, Theorem 2.1, Proposition 3.1 at 103, 189, 410.
- **Not read:** Olsson, *Logarithmic geometry and algebraic stacks* (DOI paywalled), recorded
  `uncertified` and cited by locator. Its locators (Definition 5.1, Corollary 5.8, Proposition 5.17)
  are the ones GS13 (line 274) and Abramovich–Wise (line 302) give. F. Kato's log smooth curves paper
  is cited only through GS13's restatement (Theorem 1.1). No `needs-references.toml` is written:
  nothing new is requested.
- Chambert-Loir–Ducros is cited without section numbers beyond §1. The cached extraction's numbering
  (a long version) differs from the section numbers Mihatsch quotes, so no other section is cited.
- **Numbering.** The README's locators follow the arXiv versions recorded in the manifest, which the
  References list.

## Checks run

- `gate --candidate … --only ToricLogarithmicAndTropicalGeometryDictionary`:

      candidate: ToricLogarithmicAndTropicalGeometryDictionary is not in the merge order yet; checked as if placed after NormalizedLinksAndModelFunctions (the intake inserts it when its design is accepted)
      depcheck: 107 roadmaps, 490 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line.
- `gate --sections … --name ToricLogarithmicAndTropicalGeometryDictionary`:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MinimalModelProgramDictionary (#6482 at 392e33b); NormalizedLinksAndModelFunctions (#4796 at 2a6a106)
      sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- The head of NormalizedLinksAndModelFunctions moved from 10a993b to 2a6a106 during the job. The
  section check at the new head still resolves every cited section (§§2.4, 3.1, 5.1, 5.4).
- `roadmaps overlaps` was run for the eleven suppliers on main (ScatteringDiagrams,
  ConeComplexesAndSubdivisions, ToroidalEmbeddings, WeightedBlowUps, SchemeAndStackFoundations,
  WeilConjectures, TropicalAndBerkovichArithmetic, CrystallineCohomology, GroupSchemesOverABase,
  GroebnerGeometry and AnalyticToricGeometryPartII). No open pull request drops an id, and none
  defines an id that only an open revision has. The ids this README cites are those on main.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
- **Library names.** Library names are not checked by `roadmaps resolve` on this host, and the brief
  gives no Lean command, so each backticked name was confirmed in the pinned sources:
  - Mathlib `AddMonoidAlgebra`, `AlgebraicGeometry.Scheme.GlueData`, `ContDiff`, `ConvexOn`,
    `Distribution`, `ExteriorAlgebra`, `TestFunction` and
    `integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`;
  - Tau Ceti `TauCeti.Toric.Fan`, `TauCeti.Toric.FanHom`, `TauCeti.Toric.Fan.nsmulHom`, `nsmulHom_one`
    and `nsmulHom_mul`, `TauCeti.AlgebraicGeometry.PointedPrestableFamily`,
    `TauCeti.AlgebraicGeometry.PrestableMap`, `.IsStableMap` and `.pullbackFunctor`.
- The gate's scans `scan_process_residue` and `scan_private_paths` found nothing. A grep found none of
  the never-cite names (`dropped-names.txt`) and no LaTeX delimiters.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Statement: dictionary scope and "left out" list | Summary, Scope and ownership | same |
| Builds on: list of roadmaps | Exact supplier contracts | reworded: each by section. WeightedBlowUps "(pr 4787)" is now on main. "PolyhedralAndCubicalComplexes (proposed)" is PolyhedralAndCubicalComplexesDictionary, which owns metric polyhedral complexes, not integral ones; not cited, the carriers being ScatteringDiagrams §§1.1, 1.5 and ConeComplexesAndSubdivisions §9.1. "LogCalabiYauPairs" is a prose comparison in 8.3 (its §2.2 is over a field). "DifferentialGeometry (forms, Stokes)" and "GeometricCurrents (currents on ℝⁿ)": superforms are not differential forms (7.1, Check); Stokes on ℝ^r is from Mathlib's integration by parts and supercurrents use Mathlib's `Distribution`, so neither is cited. "AlgebraicGromovWittenTheory (pr 1998) §3.1": cited: Tau Ceti `TauCeti.AlgebraicGeometry.PrestableMap`, `.IsStableMap` (not on main nor in the merge order; the pinned library has stable maps over any base) |
| Toric stack | 1.1 | reworded: over any ring, non-strict case added; filed Checks 1–3 same; filed "ConeComplexesAndSubdivisions unit after §2.4" carried as the planned addition (gap `stacky-fans`); "Quotient stack (SchemeAndStackFoundations §§1.13–1.23)" cited as §1.21 |
| Toric Frobenius morphism | 1.2 | same; Checks 1–4 same |
| Toric Deligne–Mumford stack | 1.3 | reworded: the checker's note settled by "the per-cone sublattices `N_σ = ⟨b_i⟩`, a lattice alteration with regular cones"; DM over ℂ and coarse space cited (BCS Props 3.2, 3.7); Check 3 needs N free (made explicit, with the non-example); coarse space by SchemeAndStackFoundations §1.23 |
| Virtual resolution | 2.1–2.2 | reworded: on Cox presentations with a Laurent factor (the checker's note); Checks 1–2 same; Check 3 same with a second reason (`S̃ ≠ 0`); "Cox ring (MinimalModelProgram, proposed)" → MinimalModelProgramDictionary §5.1; "Irrelevant ideal; Saturation; Sheafification" stated in 2.1 |
| Integral tropical manifold | 3.2 (polarization in 3.4) | same (Chan–Leung–Ma, Definition 2.2 form); GS-F's form with boundary added beside it; Checks 1–3 same |
| Maximally degenerate Calabi–Yau space | 4.2 | same; "SchemeAndStackFoundations §§1.5–1.6 (gluing)" → Mathlib `AlgebraicGeometry.Scheme.GlueData` (§§1.5–1.6 are étale equivalence relations); Check 1 with the simplex made explicit and computed; Check 3 cited (GS I Proposition 2.32) |
| Local model of a toric degeneration | 4.4 | same; "planned in this roadmap by assignment 112" read as "this roadmap" (4.3, 3.6); divisorial log structure via ToroidalEmbeddings §1.1 and CrystallineCohomology §CR.5:log-algebra.4 |
| Monoid ring of a fan | 3.1 | same |
| Multivalued piecewise linear function | 3.4 | same |
| Positive integral tropical manifold | 3.5 | reworded: GS-F's qualifiers "ω bounded, ρ ⊄ ∂B", vacuous without boundary |
| Monodromy polytope | 3.6 | same; Check 1's parenthetical "(the discriminant locus misses ρ)" reworded as "no monodromy around ρ", since GS's Δ always meets ρ |
| Open gluing data | 4.1 | same; the lifting condition stated (Chan–Leung–Ma, Condition 2.16) |
| Simple integral tropical manifold | 3.7 | same (Chan–Leung–Ma, Definition 2.9); equivalence with GS I, Definition 1.60 as API |
| Slab function | 4.3 | same; hypotheses (compact, positive, simple, lifting condition) made explicit from its Needs |
| Punctured log curve | 6.1 | same; "Log curve (this roadmap)" → 5.3 |
| Basic punctured map | 6.4 | same |
| Contact order | 6.3 | same; "Punctured map (LogarithmicGromovWittenTheory)" → 6.2 (no such roadmap); "Tropicalization of a log scheme (another list entry)" → 5.4 |
| Logarithmic stable map | 6.5 | same; "Log curve (planned at CrystallineCohomology CR.5:log-algebra.3 by another assignment)": CR.5:log-algebra.3 is log smoothness; log curves stated here (5.3), as the other filed Needs line ("Log curve (this roadmap)") has it; Check 1 same |
| Moduli stack of punctured maps | 6.6 | same; "Artin fan (planned at ToroidalEmbeddings §8.1)": §8.1 is the generalized cone complex of a log regular pair and ToroidalEmbeddings' scope lists Artin fans as outside it; stated here (5.2), §8.1 cited in 5.4; Check 1 against Tau Ceti stable maps |
| Tropical map | 5.5 | same (target a generalized cone complex, ConeComplexesAndSubdivisions §6.1, as ACGS) |
| Punctured map | 6.2 | same; "CrystallineCohomology CR.5:log-algebra.2–3 (fs log structures)" cited through 5.3 and 6.1 |
| Supercurrent | 7.3 | same; "Superform; Polyhedral weight; Piecewise linear space" stated in 7.1–7.2 |
| δ-form | 7.4 (Euclidean and tropical spaces), 8.1 (Berkovich) | same; "finite sum" read as locally finite, finite on relatively compact opens (Mihatsch §1.1) |
| Wedge product of δ-forms | 7.5 | same |
| Essential skeleton | 8.3–8.4 | same: the filed normalisation kept (log relative canonical bundle), Check 3 value 0 kept and Mustaţă–Nicaise's value 1 added; "NormalizedLinksAndModelFunctions (open pull request 4796) §§2.4, 5.1–5.4" cited as §§2.4, 3.1, 5.1, 5.4; "TropicalAndBerkovichArithmetic §0.22" same; "LogCalabiYauPairs §2.2" a prose comparison; "MinimalModelProgram (Dlt modification)" → MinimalModelProgramDictionary §§0.4, 3.2 |
| Integral of a δ-form | 8.2 | corrected per the filed checker's note: every polyhedral component of matching dimension contributes (the value `T(1)`), not only the maximal cells; the checker's example is a Check |
| Rules: one place per notion; no gaps; numbered sections with Needs; Suggested.lean | whole design | same; Suggested.lean is the package lane's, which declares what the pins can express (stacky fans, fan rings, superforms, test superforms) |

## Beyond the filed text

- Supporting sections: 2.1 (Cox presentations), 3.3, 5.1–5.4, 7.1–7.2, 8.1, 8.3, and the planned
  addition of stacky fans to ConeComplexesAndSubdivisions.
- Generality: toric stacks over any ring and non-strict; Cox presentations with torus factors; fan
  rings with lineality; integral tropical manifolds with boundary (GS-F); δ-forms on tropical spaces;
  weight functions over any complete discrete valuation ring at divisorial points.
- Added Checks:
  - the non-strict stack `𝔸¹ × Bμ₂`; the non-separated line; ℙ¹ × Bμ₃; the (6,4) stack;
  - the multi-weighted blow-up as a fantastack;
  - ℙ¹ × ℙ¹'s irrelevant ideal and `𝔾_m`; the ℙ² fan ring;
  - the L-shape non-example; the focus-focus κ = 1;
  - the (−1)-curve; a nodal curve over the trivial log point;
  - the half-line supercurrent;
  - the vertex current of the tropical line; the normalisation comparison of weights.
- Added consumers (the filed papers) and the homonym of SymplecticFieldTheory.

## Doubts about the filed text

- The filed "Moduli stack of punctured maps" Check 1 and Needs cite AlgebraicGromovWittenTheory §3.1,
  which is not on main or in the merge order. The pinned Tau Ceti stable maps are cited in its place,
  as the brief's rule on library notions asks. If that roadmap reaches main, the comparison can name it
  as well.
- The filed Toric DM stack sentence "has the simplicial toric variety X_Σ as coarse moduli space" is
  carried in Borisov–Chen–Smith's setting, over ℂ (their Proposition 3.7). Over a general base the
  design states finite stabilizers and the Deligne–Mumford property where their orders are invertible,
  but not the coarse space.
- Slips corrected:
  - the parenthetical of monodromy polytope Check 1 (GS's discriminant always meets ρ);
  - the "standard reflexive simplex" made explicit.

## Suspicious text

None. The filed text contains workflow phrases ("planned in this roadmap by assignment 112", "another
list entry", "planned … by another assignment"). They were read as data and do not appear in the
README.
