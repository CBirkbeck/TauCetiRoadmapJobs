# Review of ArithmeticGaussianGeometriesPartII (pull request #7255 at 7864ba0)
**Verdict:** accepted

**Summary.** Accepted, with no findings: the statements on base change of finite-mass systems, transport of Gaussian geometries, image defects, residue data with the rank identity and the pairing bound, arithmetic Gaussian geometries and the existence chain were recomputed on instances, read against 20 files of the source and against every cited supplier section, and hold. There are four small corrections and one format note, none blocking: the description does not say that two suppliers have no pull request yet and leaves two sentences unfinished, one *Needs:* line loses two citations, and the Lean file points to a companion file that does not exist. The human reviewers decide the merge order and a licence point. The head is the one the previous review read: that review had no findings, and its three small corrections and its format note are raised again here, unrepaired.

## C01 — The description says everything not on main and not in the merge order is a consumer, but two suppliers are neither

A reader who approves this pull request would take the eight pull requests of the merge-order paragraph to be all it waits for. The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README has the supplier contracts "From TauCetiRoadmap.ArithmeticGaussianGeometries" (line 722) and "From TauCetiRoadmap.RealisationOfMatrixRankFunctionalsPartII" (line 763), and cites them on the *Needs:* lines of 1.4, 3.1, 3.2, 4.1–4.4, 5.1 and 6.1. Neither roadmap is on main or in an open pull request; each exists as an accepted design on the job board only.

Text that would be right: "Besides the pull requests below, the README cites ArithmeticGaussianGeometries (§§1.1, 2.1, 4.1, 4.5, 5.1, 5.3, 6.3) and RealisationOfMatrixRankFunctionalsPartII (§§1.1, 3.1). Neither has a pull request yet, and both must reach main before this one. Every other roadmap named in the README that is not on main is a consumer."

## C02 — Two sentences of the description announce content that does not follow

"Such a geometry is a Gaussian geometry over ℚ with the following data:" is followed by the list of files, and "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." by no list. End the first at "an arithmetic Gaussian geometry", or give the data as the summary block does; give the second its list (C01 has it), or drop it.

## C03 — On the *Needs:* line of 4.2, "§§4.2, 4.3" is detached from EntropyProfilesAndGaussianModels

The line reads "EntropyProfilesAndGaussianModels §4.6 (in (H4)), and §§4.2, 4.3 in a Check" (line 379). A section sign without a roadmap's name is this roadmap's own section by the README's convention, so the two ids read as 4.2 itself and 4.3, which needs 4.2. The repository's citation reader (`.github/scripts/gen_umbrella.py`, `read_citations`), run on this line, returns EntropyProfilesAndGaussianModels §4.6 and neither §4.2 nor §4.3; on the Dependencies paragraph of Layer 4 (line 500), which names the roadmap again, it returns both. Only this line is affected, and both sections are used in a Check only. Text that would be right: "EntropyProfilesAndGaussianModels §4.6 (in (H4)), and EntropyProfilesAndGaussianModels §§4.2, 4.3 in a Check".

## C04 — The "companion file of ArithmeticGaussianGeometries" that three restated definitions are said to copy does not exist

The module docstring of `Suggested.lean` (lines 65–68) says the supplier definitions are restated "with the same bodies as in the suppliers' companion files (for saturated realisations and for the morphisms of closed systems, as in the companion file of ArithmeticGaussianGeometries)", and the README's Conventions (the bullet "Lean", line 29) say the same of all of them. Of the 88 restated declarations, 85 agree, up to whitespace, with the `Suggested.lean` of the six suppliers that have one. `IsClosedSystemHom`, `IsClosedSystemIso` and `IsSaturatedRealisation` have no such file: ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII have a design text only, with no Lean file. The three do agree with the prose of ArithmeticGaussianGeometries 2.1 and RealisationOfMatrixRankFunctionalsPartII 3.1 as designed. It would be enough to say that these three are written from the statements of those two sections.

## N01 — Most restated supplier definitions are not named in the README

76 of the 90 definitions of `Suggested.lean` (`relRank`, `IsSubmoduleSystem`, `IsClosedSystem`, …) are not named in the README. Where the supplier contracts say "restated in Suggested.lean", the names could be listed.

## Questions for the author

- In `Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry` the closed systems at the primes live on modules `W ℓ : Type v`, the universe of the module of M. Does ArithmeticGaussianGeometries 5.1(a) build its local data on a module of that universe? That roadmap has no Lean file yet, so I could not check it.

## Verified sound

Abbreviations: CRLF = ContinuousRankLatticesAndFiltrations, LSWRSP = LatticeSystemsWithRealScalingAndPlaces, EPGM = EntropyProfilesAndGaussianModels, AGG = ArithmeticGaussianGeometries, RMRF = RealisationOfMatrixRankFunctionals.

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| Conventions: λ_b, Frobenius | E = ℚ(i), b = (1, i); F_4 = F_2(ω) | columns of λ_b(i): coordinates of i·1 = (0, 1), i·i = (−1, 0); ω ↦ ω² = ω + 1 | true |
| 1.1 (B1)–(B5), (c) | K′ = K, b = (c); field systems | λ_b(t) = t; n·dim_E(t(E ⊗ A)) = dim_K = rank(λ_b(t)·A^n); source structure has the same five laws (AAC26 lines 20–33) | true |
| 1.2 Checks | L = ℚ(i), A = L(1, −i), t = (1, i), weights α, 1 − α | t·B(A): 2u on V₊, 0 on V₋, so 2·rank = 2α; λ_b(t)·A² = {(p + iq, −i(p + iq))}, rank 1 | (B4) forces α = 1/2; true |
| 1.2 inseparable Check | K = F_2(s), b = (1, √s) | √s·1 = (0, 1), √s·√s = (s, 0): [[0, s], [1, 0]] | true |
| 1.3(b) (headline) | ℚ(i), σ conjugation, t = (1, i); t over K | σ(t)·B(A) = 0 × L, t·B(A) = L × 0, ranks 1/2 = 1/2; σ(t) = t | true; subspaces differ |
| 1.3 Check on (B5) | N₂ = subspaces of (K′²)^ι, rank dim/2 | rank(t·(K′ ⊗ A)²) = 2·dim(t(K′ ⊗ A))/2, as in the field system | true |
| 1.4(a)–(c) (headlines) | N₂; ψ = id both ways | t·B₂(A) ∈ {0, K′²} in one coordinate; line K′(1, 0) at rd 1/2 from both; composite of the two χ is the unique lift of id | (B5) needed; (c) follows from (a) |
| 1.5 (headline) | field system of F_P, K′ = F̄_P; K′/K finite | finitely many vectors lie over one F_(P^k), so N₀ is all subspaces; module K′ ⊗_K W in Type (max u′ v) | true |
| 2.1 transport | f = id; ϱ = 0 in lift | (M, F, ·) back; 0·F(F π_I) = const_0; source asks equivariance of all one-coordinate S (stronger hypothesis) | true |
| 3.1(b) Check | A = ℤ, K = ℚ, t = (ℓ) | r(ℓS) = r(S), ℓ·r(S) = scale_1 r(S), rel = lr = rank S | integral left inverse needed; true |
| 3.2(e), (f) | q = ℓ; p = ℓ·1_κ with tS = W^κ; p = diag(2, 3), [[1, 1], [1, −1]] | (e): v(ℓ)·rank(W^κ) = κ; (f): v(ℓ^κ) = κ, equal; v_2(6) = 1, v_2(−2) = 1, v_3(−2) = 0 | (e), (f) agree; true |
| 3.2(b) with (e) | s = q·1, t = q′·1 | (v(q) + v(q′))·rank S on both sides | equality |
| 4.1(d) | t = 1; t = 0; general | 0 added; rd(red 0, 0) = 0; deficit 2·[rank((D + X) ∩ ker) − rank(D ∩ ker + X ∩ ker)] ≥ 0 | true |
| 4.1(b), (e) | permutation P and P⁻¹; y = 1_V | P̄·red Y ⊆ red(PY) ⊆ P̄·red Y; first moments rank V = rank V | true |
| 4.2 (N5), (pair) | general | rel(ρ r(tS), ρ(t·rS)) = rel(r(tS), t·rS + scale_1 o) ≤ ldef; lr A + lr B − lr(A + B) with (H3) | true |
| 4.3(c) Check (headline 4.3(b)) | F_2 ⊂ F_4, t = (1, ω)ᵀ, S = W | {(w, ωw)} ∩ {(w, (ω + 1)w)} = 0; ranks 1 = 1 | true |
| 4.4(a) (headline), (b) | t = 1; t = 0; t = P·1; t = q·1, P ∤ q; S‴ = S | rank S = lr(rS); 0 = 0; 0 = rel(scale_1 rS, scale_1 o) = 0; rank S both; lr(rS) both | true; both inequalities of the route recomputed |
| 4.4 negative control | P̄ ≠ 0, t = P·1 | left rank(S), right 0 | characteristic needed |
| 4.5(a) | Y_k = o; Y_k = 0; lines ℓ′ = ℓ, ℓ′ ≠ ℓ in K², m = 1 | m·lr = m·lr; 0 = 0; 1/2 = 1/2; h = 1/2 − 1/2 = 0 = rel(scale_1 o, scale_1 o) | true; telescoping of the route recomputed |
| 4.5(b) | z = const_0, const_1; k₀ < 0 | 0 = 0; lr(S) = lr(S) (term k = 1 only); both sides Σ_(k>k₀) + k₀·lr(S) | true |
| 4.6 (headline) | z = const_0; y = z; y = const_c | 0 ≤ 0; ‖z°‖² ≤ ‖z°‖²; 0 ≤ 0; Hilbert model: lim (‖tu‖² − ‖n − tu‖²)/2t = ⟨n, u⟩ | true; sign and normalisation of the Lean limit agree with LSWRSP 12.1 |
| 5.1 (A14) | ρ = {∗}, n = 1, v = (q), rank U = u; ρ = ∅ | rel_ℓ(o, r(U) + q·o) = v_ℓ(q)(1 − u); left (1 − u)·log abs(q) ≤ η(u) + (1 − u)·log abs(q) + η(1 − u); 0 ≤ 0 | true; E ≥ 0 (AGG 6.3(c)), so no truncation in [0, ∞] |
| 5.1 (A5); place not carried | q = ℓ, q = −1 | rel(o, ℓo) = 1; −C = C; LSWRSP 12.2(a): Λ = n for every place | true |
| 5.2(a), (b) | const_c | fixed by 𝒢, ev = o fixed by every a^ℓ_g; source proves y° = const_0 from (A1), (A2) | true |
| 5.3(a) | q·1 on W; q = ±1 | Σ_ℓ v_ℓ(q)·log ℓ = log abs(q); 0 | true |
| 6.1(b)–(d), 6.2 (headlines) | t over F_P; chain binary → mixed → represented → power-invariant | σ(t) = t; EPGM II 4.3, 9.5, 11.4, 11.5 state each step; source has the existence with step joins and Frobenius | true |

- Source locators: 20 files of AAC26 at commit 91ea0fd read through the sources service; they cover every locator of the 15 sampled targets. Each states what it is cited for: base change with its five laws, congruence, extension of morphisms and actions, existence (FMS/BaseChange); λ_b, change of basis and towers (FH/Matrix); the transport structure (SRI/CardIdentity2); the laws of image defects, with the hypothesis tS = W^κ in the determinant law (MDD/RedBound); residue data (SRI/NumberFieldFinrankCondition); the rank identity and its meet form (P14 ISS/ResRed, ISS/SupIdem, RPA/PrimesSubCondition); the pairing bound for z with integer jumps (P14 RPA/IntegralIdentityRes, GRE/DigitsCore); the definition (SRI/ArithmeticGaussianGeometry); existence with step joins and Frobenius invariance (P14 GGG/PrimesEqRed).
- Library: Tau Ceti and Mathlib at the pins contain none of `IsSystemBaseChange`, `IsResidueData`, `IsArithmeticGaussianGeometry`, `IsSaturatedRealisation`; no near-match of the library list states a target.
- Cross-roadmap citations: 133 (section, supplier section) pairs resolved, each supplier statement read: at the open heads of CRLF, its Part II, LSWRSP, EPGM and its Part II, and in the design texts of AGG and RMRF Part II on the job board (table below).
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 144 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings and nothing else; no `variable`, `include`, `set_option` or sorry'd data, so no declaration can lose a binder; the 12 theorem signatures and the 3 own structures were read against the README statements and agree.
- One-tactic probe on a copy (`first | rfl | trivial | (simp; done) | infer_instance`): none of the 12 theorems closes. Every headline of the Summary is stated; none through a stand-in.
- Restated definitions: 85 of 88 identical up to whitespace to the suppliers' files; the other three in C04.

Downstream use: arithmetic Gaussian geometry (5.1), consumed by the planned Arakelov-degree and filtered-binary-form roadmaps, 8 clauses: Gaussian geometry over ℚ → EPGM II §5.1; (A1) → EPGM §7.1; (A2) → CRLF §§9.4, 12.5; place, (A3), (A4), (A7) → LSWRSP §§12.2(a), 11.4(c); (A5) → LSWRSP §4.2, `padicValInt`; (A6)–(A13) → AGG §2.1, LSWRSP §8.1; (A14) → EPGM §8.2; (A15)–(A21) → 4.1, `IsAlgClosed`, `Algebra.IsAlgebraic`.

Downstream use: existence from a binary seed model (6.2(c)), 5 clauses: binary seed model → EPGM II §3.1; mixed alphabet → EPGM II §4.3; represented model → §9.5 there; power-invariant model and its geometry → §§11.4, 11.5 there; data at every prime → AGG §§5.1, 5.3, 4.5, 6.3, then 4.2, 4.3(b), 1.5, 6.1. Stated as `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry`.

Downstream use: Galois invariance of residue ranks (4.3(c)), for the planned Frobenius prime-sum roadmap, 3 clauses: base change → 1.1, 1.5; invariance → 1.3(b), `IsSystemBaseChange.rel_map_algEquiv_eq`; residue data B∘red → 4.3(a), (b).

Overlap check: read EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations; nothing shared. Gaussian geometries, places and local heights are cited from their owners; base change of finite-mass systems is left to later roadmaps by ContinuousRankLatticesAndFiltrations (its Scope and ownership), and residue geometries and arithmetic Gaussian geometries by EntropyProfilesAndGaussianModelsPartII and LatticeSystemsWithRealScalingAndPlaces. The bound of 4.5 and Layer 3 are placed here with a sentence naming where they belong, as planned.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | Constructions inside a submodule system |
| 1.1 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | Morphisms, actions and congruence preorders |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | Measured systems |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | The rank of a finite-mass system |
| 1.1 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | Rank-preserving morphisms and actions |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §4.5 | yes | yes | Restriction of scalars |
| 1.2 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | Constructions inside a submodule system |
| 1.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | Measured systems |
| 1.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | The rank of a finite-mass system |
| 1.3 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | Constructions inside a submodule system |
| 1.4 | ArithmeticGaussianGeometries §1.1 | yes (design text on the board) | yes | The extension lemma |
| 1.4 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | Morphisms, actions and congruence preorders |
| 1.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | The rank of a finite-mass system |
| 1.4 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Distinguished lattices as continuous rank lattices |
| 1.4 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | Rank-preserving morphisms and actions |
| 1.5 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | Measured systems |
| 1.5 | ContinuousRankLatticesAndFiltrations §11.6 | yes | yes | Completion |
| 2.1 | EntropyProfilesAndGaussianModelsPartII §5.1 | yes | yes | Gaussian geometries over a commutative ring |
| 2.1 | EntropyProfilesAndGaussianModels §4.6 | yes | yes | Block copies |
| 2.1 | ContinuousRankLatticesAndFiltrations §4.2 | yes | yes | The joint rank measure |
| 2.1 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | Integrated relative ranks and the second moment |
| 2.1 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | Maps of lattices |
| 2.2 | EntropyProfilesAndGaussianModelsPartII §5.1 | yes | yes | Gaussian geometries over a commutative ring |
| 2.2 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | Generated families and their normal form |
| 2.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | The rank of a finite-mass system |
| 3.1 | ArithmeticGaussianGeometries §2.1 | yes (design text on the board) | yes | Saturated realisations and their calculus |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §13.3 | yes | yes | Inequalities for sums, maps and sections |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §5.3 | yes | yes | Purity |
| 3.2 | ArithmeticGaussianGeometries §2.1 | yes (design text on the board) | yes | Saturated realisations and their calculus |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §4.2 | yes | yes | Pure subspaces, local rank, rate, saturation and scalar conditions |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §5.2 | yes | yes | The rate |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §5.4 | yes | yes | Saturation |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §7.2 | yes | yes | Determinants |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | Actions |
| 3.2 | RealisationOfMatrixRankFunctionalsPartII §1.1 | yes (design text on the board) | yes | Additivity on direct sums, products and powers |
| 3.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | Measured systems |
| 4.1 | ArithmeticGaussianGeometries §2.1 | yes (design text on the board) | yes | Saturated realisations and their calculus |
| 4.1 | EntropyProfilesAndGaussianModelsPartII §5.1 | yes | yes | Gaussian geometries over a commutative ring |
| 4.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | The renaming group acts on L² filtrations |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | Directed joins, completeness and intervals |
| 4.1 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | Constants, one-step and finite-step filtrations |
| 4.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | Reparametrisation |
| 4.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | The rank of a finite-mass system |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | Maps of lattices |
| 4.2 | ArithmeticGaussianGeometries §2.1 | yes (design text on the board) | yes | Saturated realisations and their calculus |
| 4.2 | EntropyProfilesAndGaussianModels §4.6 | yes | yes | Block copies |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | Actions |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §9.1 | yes | yes | The reduction |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §9.2 | yes | yes | The reduction map |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §9.3 | yes | yes | Changes of coefficient ring |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §9.4 | yes | yes | Induced actions |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §6.1 | yes | yes | The closed system of a module of finite length |
| 4.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | Measured systems |
| 4.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | The rank of a finite-mass system |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | L² filtrations |
| 4.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | Norms, pairings and the opposite pair |
| 4.2 | EntropyProfilesAndGaussianModels §4.2 | yes | yes | Operations on paths |
| 4.2 | EntropyProfilesAndGaussianModels §4.3 | yes | yes | Supports of filtrations |
| 4.3 | RealisationOfMatrixRankFunctionalsPartII §3.1 | yes (design text on the board) | yes | Morphisms and isomorphisms |
| 4.4 | ArithmeticGaussianGeometries §2.1 | yes (design text on the board) | yes | Saturated realisations and their calculus |
| 4.4 | LatticeSystemsWithRealScalingAndPlaces §4.2 | yes | yes | Pure subspaces, local rank, rate, saturation and scalar conditions |
| 4.4 | LatticeSystemsWithRealScalingAndPlaces §4.4 | yes | yes | The scaling flow |
| 4.4 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | Measured systems |
| 4.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | The rank of a finite-mass system |
| 4.4 | ContinuousRankLatticesAndFiltrations §12.3 | yes | yes | Sub-quotients |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §4.2 | yes | yes | Pure subspaces, local rank, rate, saturation and scalar conditions |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §4.3 | yes | yes | Truncation |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §4.4 | yes | yes | The scaling flow |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §5.3 | yes | yes | Purity |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §11.1 | yes | yes | Realisations |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §11.2 | yes | yes | The lattice of a decreasing family |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §11.3 | yes | yes | Monotonicity, translation and joins |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §13.1 | yes | yes | The bracket and the local height |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §13.2 | yes | yes | Normalisations |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §6.1 | yes | yes | The closed system of a module of finite length |
| 4.5 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | Constants, one-step and finite-step filtrations |
| 4.5 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | Measured systems |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §11.1 | yes | yes | Realisations |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | Places and the point ev(y) |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §12.3 | yes | yes | The pairing b |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §13.2 | yes | yes | Normalisations |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §13.5 | yes | yes | Local heights compute the pairing |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §3.4 | yes | yes | The space X |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §11.2 | yes | yes | The lattice of a decreasing family |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §12.1 | yes | yes | Squared Busemann limits of constant-speed rays |
| 4.6 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | Properties of the joint rank measure |
| 4.6 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | Integrated relative ranks and the second moment |
| 4.6 | ContinuousRankLatticesAndFiltrations §6.4 | yes | yes | Density of finite-step filtrations |
| 4.6 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | Pairings with one-step filtrations |
| 4.6 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes | yes | Cone structures, norm and pairing |
| 4.6 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes | yes | The cone theorem |
| 5.1 | EntropyProfilesAndGaussianModelsPartII §5.1 | yes | yes | Gaussian geometries over a commutative ring |
| 5.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | The renaming group acts on L² filtrations |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | Maps of lattices |
| 5.1 | EntropyProfilesAndGaussianModels §7.1 | yes | yes | Closed classes and independence |
| 5.1 | EntropyProfilesAndGaussianModels §8.2 | yes | yes | Row allocations and shift subgradients |
| 5.1 | ArithmeticGaussianGeometries §2.1 | yes (design text on the board) | yes | Saturated realisations and their calculus |
| 5.1 | ArithmeticGaussianGeometries §6.3 | yes (design text on the board) | yes | The prime defect bound |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §4.2 | yes | yes | Pure subspaces, local rank, rate, saturation and scalar conditions |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | Actions |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §8.2 | yes | yes | The induced action on X |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §11.4 | yes | yes | Comparison with filtrations, and the map Λ |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | Places and the point ev(y) |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §12.3 | yes | yes | The pairing b |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §7.2 | yes | yes | Determinants |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | Generated families and their normal form |
| 5.1 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Distinguished lattices as continuous rank lattices |
| 5.2 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | Actions |
| 5.2 | LatticeSystemsWithRealScalingAndPlaces §8.2 | yes | yes | The induced action on X |
| 5.2 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | Places and the point ev(y) |
| 5.2 | LatticeSystemsWithRealScalingAndPlaces §12.4 | yes | yes | Equivariance |
| 5.2 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | The renaming group acts on L² filtrations |
| 5.2 | EntropyProfilesAndGaussianModelsPartII §5.5 | yes | yes | Fixed filtrations are constant |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | Maps of lattices |
| 5.3 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | Places and the point ev(y) |
| 6.1 | ArithmeticGaussianGeometries §2.1 | yes (design text on the board) | yes | Saturated realisations and their calculus |
| 6.1 | ArithmeticGaussianGeometries §4.1 | yes (design text on the board) | yes | Normal represented models and functionals with bounded defect |
| 6.1 | ArithmeticGaussianGeometries §4.5 | yes (design text on the board) | yes | Power invariance of local ranks |
| 6.1 | ArithmeticGaussianGeometries §5.1 | yes (design text on the board) | yes | Local data and their existence |
| 6.1 | ArithmeticGaussianGeometries §5.3 | yes (design text on the board) | yes | Two step subspaces |
| 6.1 | ArithmeticGaussianGeometries §6.3 | yes (design text on the board) | yes | The prime defect bound |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §8.5 | yes | yes | The renaming group acts on a step-generated system |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §9.1 | yes | yes | Represented Gaussian models |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §11.4 | yes | yes | Power-invariant models |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §11.5 | yes | yes | Power-invariant models are Gaussian geometries |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | Actions |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §11.1 | yes | yes | Realisations |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §11.4 | yes | yes | Comparison with filtrations, and the map Λ |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | Places and the point ev(y) |
| 6.1 | RealisationOfMatrixRankFunctionalsPartII §3.1 | yes (design text on the board) | yes | Morphisms and isomorphisms |
| 6.2 | EntropyProfilesAndGaussianModelsPartII §4.3 | yes | yes | The limit seed model |
| 6.2 | EntropyProfilesAndGaussianModelsPartII §9.5 | yes | yes | Every seed model yields a represented Gaussian model |
| 6.2 | EntropyProfilesAndGaussianModelsPartII §11.4 | yes | yes | Power-invariant models |

## Not verifiable

- ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII have no pull request and no Lean file; their nine cited sections were read in the accepted design texts on the job board, which a later text could renumber.
- Whether the local data of ArithmeticGaussianGeometries 5.1(a) live in the universe the Lean statement of 6.1 gives them (the question above).
- Of the source files the README cites, those not opened: SRI/IntCastSurjectiveAct, SRI/DepSubalgebraEndDegreeDepData, P14 GGG/ExistsArithmeticGeometryWithFrobeniusAndStepJoins, GGG/Pair, GGE14 and GGE BinaryGaussianModel (cited by 4.2, 6.1 and 6.2, outside the sample).

## Source issues

- none

Source independence: 20 passages compared with 1 source (20 files of AAC26, Lean code with no prose), none shared beyond what the formulas force; largest share AAC26, 69 of 69 file locators; contents compared with AAC26's folder tree: independent (Layers 4–6 each draw on three or more folders of two projects; the layer order is forced by the *Needs:* lines of 4.1, 5.1 and 6.1).

Research link: Layers 1–6 state, at wider generality, the base-change, residue-geometry and existence part of the Alpöge–Anonymous–Claude Lean development (2026): project 11 (FMS, SRI, MDD) and project 14 on L-function zeros, which uses Frobenius-invariant residue ranks and the pairing bound (GGG, ISS, RPA). Rests on the README's source lines and the 20 files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for AAC26 (GitHub, commit 91ea0fd, 20 files read), which carries every headline: FMS/BaseChange, SRI/ArithmeticGaussianGeometry, P14 ISS/ResRed, RPA, GGG/PrimesEqRed. Field: mathematics. The source's authors (Alpöge, Anonymous, Claude; Sutherland) differ from the pull request's author.

## For the human reviewers

- Merge order: two suppliers this README cites, ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII, exist as designs on the job board only, with no pull request; the merge-order paragraph lists neither (C01).
- Licence: the manifest records AAC26 as Apache-2.0; its LICENSE file was not opened. `Alphabet.IsArithmeticGaussianGeometry` (`Suggested.lean` lines 1462–1530) follows the field order of the source's structure in SRI/ArithmeticGaussianGeometry.lean, with other names.
