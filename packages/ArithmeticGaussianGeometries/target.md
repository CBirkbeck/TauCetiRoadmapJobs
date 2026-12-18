Verdict: design
Name: ArithmeticGaussianGeometries
Base: none
Owner: none

# Arithmetic Gaussian geometries: rank lattices of pure subspaces, saturated realisations, local systems of Gaussian models at primes, and the prime defect bound

Filed as board issue #37071, with four sections (§§1–4) in two layers. Its continuation ArithmeticGaussianGeometriesPartII (#37072, an open target on the board) holds §§5–9 and lists §§1–4 as owned here.

Nothing of it is planned elsewhere. The open roadmaps of the family stop short of it, and three of them say where it goes:

- EntropyProfilesAndGaussianModelsPartII (#7129) leaves "the integral structure of Gaussian geometries at primes (local systems, saturated realisations, prime-defect bounds)" to this roadmap and its Part II.
- RealisationOfMatrixRankFunctionalsPartII (board design, accepted) leaves "saturated realisations, local systems at primes and arithmetic Gaussian geometries" here, and plans its 1.1, 2.2, 6.3, 6.4 and 7.2 for this roadmap's use.
- LatticeSystemsWithRealScalingAndPlaces (#7030) leaves saturated realisations of finite-mass systems and local systems at primes to later roadmaps of the family.

The target does not continue any one of these in its own direction. It combines three of them (closed systems with purity and saturation, closed realisations of column functionals, represented Gaussian models) into a new object: the integral structure of a Gaussian model at every prime. So the verdict is `design`, with the filed name.

The generality decisions G1–G7 below widen five filed statements:

- the local systems are stated for every column functional below J with bounded defect, not only for the prime functionals Δ_ℓ;
- the model need only be represented and satisfy (normal) for all pairs;
- saturated realisations are stated over any integral domain and its field of fractions, as a consumer needs for rings of integers of number fields;
- the extension lemma also has its join form, as the Part II needs;
- saturated realisations with given generators are unique.

## Numbering used in this brief

- **Targets.** T1–T4 are the filed §§1–4, with the filed parts (a), (b), … kept. The consumers (ArithmeticGaussianGeometriesPartII #37072, ArakelovDegreesOnArithmeticGaussianGeometries #37110, FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry #37662) cite the filed numbers. The design publishes a filed → design table in its report, not in the README, as the family's other designs do.
- **Suppliers.** The filed text cites its suppliers by their filed numbers. Each of them now has a design or a package with its own numbering. This brief cites the suppliers by those numbers, and the table below translates every filed citation. It was built from the numbering tables in the suppliers' design and package reports, then checked against the README headings at the open pull-request heads (CRL #6941, CRL2 #7002, LSRSP #7030, RMRF #7014, EPGM #7099, EPGM2 #7129) and against the accepted board design of RMRF2.

Abbreviations: CRL = ContinuousRankLatticesAndFiltrations, CRL2 = its Part II, LSRSP = LatticeSystemsWithRealScalingAndPlaces, RMRF = RealisationOfMatrixRankFunctionals, RMRF2 = its Part II, EPGM = EntropyProfilesAndGaussianModels, EPGM2 = its Part II.

| Filed citation | Supplier section |
| --- | --- |
| CRL §1: real-valued lattices, axioms (i)–(iv), rd | CRL 1.1, 1.2 |
| CRL §1(b): completeness of rd, joint Lipschitz inequality | CRL 1.3(c), 1.2(c) |
| CRL §3: submodule systems, ⊕, products, powers | CRL 9.1, 9.2 |
| CRL §3(c): generated families | CRL 9.4 |
| CRL §4: measured, complete, strict, finite-mass systems; rel axioms (iii), (iv) | CRL 10.1 |
| CRL §4(b): rank–nullity | CRL 10.2 |
| CRL §4(c): Sub_M(ι) as a continuous rank lattice | CRL 10.3 |
| CRL §6(g): rank-preserving morphisms and actions | CRL 12.1 |
| CRL §§9, 10, 11: L² filtrations, rank measures, m and d | CRL 3.1–3.2, 4.1–4.3, 5.1–5.2 |
| CRL2 §15(b): geodesic points p_τ | CRL2 1.1 |
| CRL2 §§15–17: Hadamard spaces, cones, ⊞, the cone of L² filtrations | CRL2 1.1–4.4, 7.1–7.3 |
| CRL2 §22(a): the cube inequality | CRL2 5.1 |
| LSRSP §1: shift lattices, L² points, d | LSRSP 1.1–1.4 |
| LSRSP §2(b): least upper bounds of shifted meets | LSRSP 2.1 |
| LSRSP §3, §3(a), §3(b): lattice systems, ind | LSRSP 3.1, 3.2(a), 3.2(b) |
| LSRSP §3(e): the space X | LSRSP 3.4 |
| rank–nullity for nested subspaces | LSRSP 3.3(a) |
| LSRSP §4, definitions: closed systems, purity, lr, N_S, rate, sat, scalar conditions | LSRSP 4.1, 4.2 |
| LSRSP §4(a): the flow | LSRSP 4.4 |
| LSRSP §4(b): truncation criterion | LSRSP 4.3 |
| LSRSP §4(c): monotone families | LSRSP 5.1 |
| LSRSP §4(d): rate, modularity | LSRSP 5.2 |
| LSRSP §4(e): purity; its last clause | LSRSP 5.3; 5.3(e) |
| LSRSP §4(f): saturation; its last identity | LSRSP 5.4; 5.4(c) |
| LSRSP §5, §5(a): actions on closed systems | LSRSP 8.1 |
| LSRSP §6, §6(b): realisations of a rank lattice, the lattice n(s) | LSRSP 11.1, 11.2(a) |
| RMRF §6: column spans | RMRF 1.3 |
| RMRF §6(b), §6(c): normal-form data, rank formula | RMRF 2.3, 3.1 |
| RMRF2 §1(a): rel additive on ⊕ and products | RMRF2 1.1 |
| RMRF2 §2(b): rigidity of log indices of lattice words | RMRF2 2.2 |
| RMRF2 §5: closed realisations (T, U) of a column functional | EPGM2 6.4 (existence); RMRF2 6.2 (tag form), 6.3 (uniqueness) |
| RMRF2 §7(b): 𝒢 acting on a closed realisation | RMRF2 6.4 |
| RMRF2 §8, §8(c): scalar laws; the scalar condition at ℓ for Δ_ℓ | RMRF2 7.1, 7.2; EPGM2 6.5 |
| EPGM §1: alphabets, the mixed alphabet, renamings, 𝒢 | EPGM 1.1, 2.1, 2.2 |
| EPGM §2: paths, finitely supported filtrations, zero, D_ξ, sums | EPGM 4.1–4.5 |
| EPGM §2: block-copy data c and pow_c | EPGM 4.6 |
| EPGM §2(e): renamings onto disjoint copies | EPGM 4.7, with 2.4 |
| EPGM §3, §3(b), §3(d): norms, common chains, d_I | EPGM 5.3–5.5 |
| EPGM §4: column systems, admissibility, the two-column test | EPGM 8.1 |
| EPGM §4: row allocations, E(v, w), shift subgradients | EPGM 8.2 |
| EPGM §4: CA; PD with star, GF, G(d, ϑ); closure conditions §4(a) | EPGM 8.3; 8.4; 8.5 |
| EPGM §5(c): box sums with independent steps | EPGM 7.3 |
| EPGM §6, §6(a): column filtrations, icr_F | EPGM 9.1, 9.2 |
| EPGM §7, §7(b): the Gaussian chain law, Gaussian quadrant ranks | EPGM 10.1, 10.2 |
| EPGM2 §8: representing pairs, prod, add | EPGM2 3.1 |
| EPGM2 §10: Gaussian geometries, the clause normal | EPGM2 5.1 |
| EPGM2 §12, §12(a): laws of a representing map | EPGM2 8.1 |
| EPGM2 §12(d): 𝒢 acting on a step-generated system | EPGM2 8.5 |
| EPGM2 §13: represented Gaussian models | EPGM2 9.1 |
| EPGM2 §17: power-invariant functionals and models | EPGM2 11.3 (definition), 11.4 |

## Scope

The roadmap owns:

- *Layer 1, rank lattices of pure subspaces.* The extension lemma for rd-nonexpanding maps between real-valued lattices, in its meet and join forms. The continuous rank lattice P_T(ι) of pure subspaces of a closed system. The lattice of a decreasing family of pure subspaces in several coordinates.
- *Layer 2, realisations at primes.*
  - Saturated realisations of a finite-mass system in a closed system: their calculus, existence and uniqueness from generators, and equivariance.
  - The local system of a column functional below J with bounded defect, for a represented Gaussian model with (normal) for all pairs: agreement with J on two-column tests, asymptotic steps, integrated saturated local ranks, ranks of saturated column spans, local data, exactness on sums of two step subspaces, and power invariance of local ranks. The prime functionals Δ_ℓ are the instance the consumers use.
  - The prime defect bound.

Boundaries:

- *Imported, not restated.* Everything in the table above: closed systems, purity, saturation and the lattice n(s) of one-coordinate realisations (LSRSP); closed realisations of column functionals, their uniqueness, their 𝒢-action and their scalar laws (EPGM2 6.4, RMRF2 6.2–6.4, 7.2); represented and power-invariant models and the 𝒢-action on their systems (EPGM2 8.5, 9.1, 11.4); the axiom packages and row allocations (EPGM 8.1–8.5).
- *LSRSP 11.2(a) is the one-coordinate case of T1(c).* T1(c) states the several-coordinate form for families of pure subspaces given directly, without a realisation. LSRSP 11.2(a) is cited as a Check, not restated.
- *EPGM2 7.2, steps 3 and 5.* EPGM2 7.2 uses asymptotic steps and two-sided bounds for J inside its route; it states neither. Under G2, T3(b) and (c) with f = J state them, so EPGM2 7.2's route could later cite them. No statement is shared.
- *ArithmeticGaussianGeometriesPartII §§5–9* owns base change, residue geometries, the definition of an arithmetic Gaussian geometry, its existence and Frobenius rank invariance.
- *Later roadmaps of the family* own Arakelov degrees, heights of filtered binary forms and prime-power filtration systems.
- No statement is about tensors. Primes enter only through the scalar condition of closed systems and the prime-defect axioms.

## Final targets

Throughout, "rd-nonexpanding" means rd(f(a), f(b)) ≤ rd(a, b) for all a, b. "Closed upper bound" and "closed lower bound" mean a bound by a closed subspace in the same coordinates. Partial objects (least closed upper bounds, greatest closed lower bounds, asymptotic steps, local data) are asserted to exist, and to be unique where they are, under the stated hypotheses; a formalisation may give junk values elsewhere.

### T1. Rank lattices of pure subspaces (filed §1)

**(a) Extension lemma.** Let L, L′ be real-valued lattices (CRL 1.1).

- A monotone f : L → L′ with val(f(a)) − val(f(b)) ≤ val(a) − val(b) for all b ≤ a is rd-nonexpanding.
- Two rd-nonexpanding maps that agree on an rd-dense subset agree everywhere.
- *Meet form.* Let R ⊆ L × L′ be a relation such that:
  - val(a′) = val(a) for (a, a′) ∈ R;
  - R is closed under componentwise ⊓;
  - the first components of R are rd-dense in L.

  Then exactly one rd-nonexpanding f : L → L′ has f(a) = a′ on R. It preserves val and ⊓, and it is monotone.
- *Join form (G4).* The same statement with ⊔ in place of ⊓ in the closure hypothesis and in the conclusion.

**(b) The lattice P_T(ι).** Let T be a closed system over a commutative ring R (LSRSP 4.1; G6) and ι finite.

- The pure subspaces P_T(ι) in ι coordinates, with val = lr, meet S ∩ S′ and join sat(S + S′), form a continuous rank lattice (CRL 1.1) of total rank card ι, with least element 0 and greatest element o^ι.
- An increasing sequence in P_T(ι) has a least closed upper bound, and a decreasing one a greatest closed lower bound. Each such bound S is pure, and lr(S) is the limit of the local ranks.
- For pure S ⊆ S′ and φ ≥ 0: φ·lr(S′) = rel(S′, trunc_φ S) + φ·lr(S).
- For a κ × ι matrix t over R and pure S: lr(S) = lr(sat(tS)) + lr(S ∩ ker t). The map S ↦ sat(tS) from P_T(ι) to P_T(κ) is monotone and rd-nonexpanding.

**(c) The lattice of a decreasing family.** Let T, R and ι be as in (b), and let (Y_β), β ∈ ℝ, be a decreasing family in P_T(ι) with β ↦ lr(Y_β) − card ι·1_(β<0) integrable. Then:

- the family scale_(−β)(Y_β), β ∈ ℝ, has a least closed upper bound n;
- n is a lattice, n ∈ L(ι);
- ind(n) = ∫ (lr(Y_β) − card ι·1_(β<0)) dβ.

Checks:

- In one coordinate with Y_β = r(s(β)) for a realisation r of a total-rank-1 continuous rank lattice, (c) is LSRSP 11.2(a) (G7).
- The family Y_β = o^ι for β ≤ 0 and 0 for β > 0 gives n = o^ι, and both sides of the index formula are 0.
- Without integrability, the constant family o^ι has no closed upper bound.

Route as filed: (a) by the isometry-extension argument in the complete space (L′, rd) (CRL 1.3(c)) and the joint Lipschitz inequality (CRL 1.2(c)); the join form by passing to the order duals, which are real-valued lattices with val replaced by −val and the same rd. (b) from LSRSP 5.1–5.4 and 3.3(a). (c) by the three steps of the route of LSRSP 11.2 in ι coordinates.

Locators: AAC26, FH/AppEqRel.lean (a, meet form only), LSD/SubCarrier.lean (b), SRI/AlgebraMapIff.lean (c). Status: T1.

### T2. Saturated realisations (filed §2, generalised by G3)

**Setting (G3).** A is an integral domain with field of fractions K; the filed case is ℤ ⊂ ℚ. M is a finite-mass system over K (CRL 10.1), and T is a closed system over A. Matrices over A act on W^ι through A → K and on T directly.

**Definition.** A saturated realisation of M in T is a family of monotone maps r_ι : Sub_M(ι) → Sub_T(ι), for finite ι, such that, for all finite ι, κ, all S ∈ Sub_M(ι), all S′, S″ ∈ Sub_M(κ) and all κ × ι matrices t over A:

- (R1) r(S) is pure and lr(r(S)) = rank(S);
- (R2) r(S ⊕ S′) = r(S) ⊕ r(S′);
- (R3) r(S ∩ t⁻¹S″) = r(S) ∩ t⁻¹r(S″);
- (R4) t·r(S) ⊆ r(tS).

**(a) Calculus.** For S, S′ ∈ Sub_M(ι), matrices t over A and φ ≥ 0:

- r(0) = 0 and r(S ∩ S′) = r(S) ∩ r(S′);
- r(S ∩ ker t) = r(S) ∩ ker t;
- r(tS) = sat(t·r(S)) and r(S + S′) = sat(r(S) + r(S′));
- rel(r(S), trunc_φ r(S′)) ≤ φ·rel(S, S′).

As a map Sub_M(ι) → P_T(ι), r preserves val and meets and is rd-nonexpanding. If M has mass 1, then r(W^ι) = o^ι. Check: a saturated realisation exists only if the mass of M is at most 1, since lr is at most card ι on closed subspaces of o^ι.

**(b) Existence and uniqueness from generators.** Let M have mass 1. Let (U_a), a ∈ 𝒜, be one-coordinate subspaces of M and (V_a) one-coordinate subspaces of T such that:

- the family generated by the U_a (CRL 9.4) is rd-dense in every Sub_M(ι);
- every V_a is pure;
- U_(a₀) = W and V_(a₀) = o for some a₀;
- lr(sat(Σ_i v_i·V_(α_i))) = rank(Σ_i v_i·U_(α_i)) for all finite ρ, κ, all ρ × κ matrices v over A and all maps α : κ → 𝒜.

Then there is exactly one saturated realisation r of M in T with r(U_a) = V_a for every a (uniqueness: G5).

**(c) Equivariance.** Let M have mass 1. Let a group Γ act on M by rank-preserving morphisms (CRL 12.1), written S ↦ γ·S, and on T (LSRSP 8.1), written a_γ. Let 𝒰 be a set of one-coordinate subspaces of M whose generated family is rd-dense in every Sub_M(ι). If a_γ(r(U)) = r(γ·U) for all γ ∈ Γ and U ∈ 𝒰, then a_γ(r(S)) = r(γ·S) for all γ and all S in all coordinates.

Route: as filed, through T1(a), (b), LSRSP 5.3(e), 5.4, 8.1, RMRF 2.3, 3.1 and CRL 10.2.

- *Denominators.* In (b), the generated family of M uses matrices over K. Every member p(∏_j U_(α_j) ∩ ker k) keeps its value when k and p are multiplied by a common nonzero d ∈ A. So the normal-form data (RMRF 2.3) can be taken over A.
- *Uniqueness.* By (a), a saturated realisation is determined on the generated family by its values on the U_a: images and sums through sat, preimages through (R3) with r(W^ι) = o^ι, ⊕ through (R2). Then T1(a) extends this to all of Sub_M(ι).

Locators: AAC26, SRI/ClosedSubPurePureData.lean (definition, (a), (c)), LSD/EvalEvalBound.lean ((b) inputs). The source states M over ℚ, T over ℤ and integer matrices. Status: T1.

### T3. The local system of a column functional at a Gaussian model (filed §3, generalised by G1 and G2)

**Setting.**

- *The model (G1).* Z = (J, Δ, M, F) is a represented Gaussian model (EPGM2 9.1) that satisfies (normal) of EPGM2 5.1 for all pairs of finitely supported filtrations; call it a normal represented model. A power-invariant model (EPGM2 11.4) is one.
- *The predicate.* Q is "finitely supported filtration", which satisfies the closure conditions (EPGM 8.5).
- *The functional (G2).* A column functional f is J-dominated with bounded defect if:
  - CA(Q, f) holds (EPGM 8.3);
  - f(s) ≤ J(s) for every Q-admissible s;
  - for every integer matrix v, J(s) − f(s) is bounded over the Q-admissible s with s.v = v.
- *Instances.*
  - For every prime ℓ, Δ_ℓ is J-dominated with bounded defect: CA(Q, Δ_ℓ) and (le) are in PD. The defect is at most Σ_j log(Σ_i abs(v_ji))/log ℓ, by (star) for the single prime ℓ and the Gibbs bound for E(v, ·) (EPGM 8.2, 8.4).
  - J itself is J-dominated, with defect 0.
- *The closed realisation.* Fix a closed realisation (T, U) of f for Q: T a closed system over ℤ and U a map from paths to one-coordinate subspaces with the four properties of EPGM2 6.4. It exists by EPGM2 6.4 and is unique up to a unique isomorphism (RMRF2 6.3).
- *The decreasing family.* For finitely supported x and reals β, t put V_t(x, β) = o ∩ scale_(e^t·β)(U(D_(e^t) x)).

**(a) Two-column tests.** For all finitely supported x, x′ and real ϑ:

f(T(x, x′, ϑ)) = J(T(x, x′, ϑ)) = ϑ + G(d(F x, F x′), ϑ).

In particular, f satisfies pair. Check: for x = x′ both sides are max(ϑ, 0).

**(b) Asymptotic steps.** For finitely supported x and real β:

- t ↦ V_t(x, β) is decreasing;
- its greatest closed lower bound A_β(x) is pure, with lr(A_β(x)) = P(‖x‖Z ≥ β);
- rel(V_t(x, β), trunc_φ A_β(x)) → 0 as t → +∞, for every φ.

Moreover:

- β ↦ A_β(x) is decreasing;
- A_(ξβ)(D_ξ x) = A_β(x) for ξ > 0;
- A_β(zero) = o for β ≤ 0 and 0 for β > 0;
- U(x) is the least closed upper bound of the scale_(−β)(A_β(x)), β ∈ ℝ;
- for every action a of 𝒢 on T with a_g(U(x)) = U(g·x) for finitely supported x, a_g(A_β(x)) = A_β(g·x).

**(c) Integrated saturated local ranks.** For every Q-admissible s of shape ρ × κ:

∫ (lr(sat(Σ_i s.v_i·A_(b − s.β_i)(s.x_i))) − card ρ·1_(b<0)) db = J(s).

The value is J(s), not f(s).

**(d) Ranks.** For every integer ρ × κ matrix v (no unit-column condition), finitely supported x_i and reals b_i:

lr(sat(Σ_i v_i·A_(b_i)(x_i))) = rank(Σ_i v_i·(F x_i)_(b_i)).

**(e) Local data.** Local data of f are (T, U, a, r), where:

- (T, U) is as above;
- a is an action of 𝒢 on T with a_g(U(x)) = U(g·x) for finitely supported x;
- r is a saturated realisation of M in T (T2, A = ℤ) with r((F x)_b) = A_b(x) for finitely supported x and real b.

Local data exist, and r is determined by (T, U) (T2(b)). In all local data, a_g(r(S)) = r(g·S) for every g ∈ 𝒢 and every S, with 𝒢 acting on M as in EPGM2 8.5 and 9.1. For f = Δ_ℓ, T satisfies the scalar condition at ℓ (RMRF2 7.2). The local data of Z at ℓ are the local data of Δ_ℓ.

**(f) Two step subspaces.** For local data, finitely supported x, x′ and reals b, b′:

r((F x)_b + (F x′)_(b′)) = r((F x)_b) + r((F x′)_(b′)).

Nothing is asserted for three or more step subspaces, or in several coordinates. Check: if one of the two step subspaces contains the other, the statement is trivial.

**(g) Power invariance of local ranks.** Let f be power invariant (EPGM2 11.3); Δ_ℓ is, for a power-invariant model. Then, for a block-copy datum c with m blocks I_0, …, I_(m−1), an integer ρ × κ matrix v, filtrations x_ij on I_j and reals a_i:

rel(Σ_i v_i·A_(a_i)(pow_c(x_i)), scale_1(o^ρ)) = rel(Σ_i v_i·A_(a_i)(Σ_j x_ij), scale_1(o^ρ)).

Route: as filed, with Δ_ℓ replaced by f.

- (a) uses the bounded defect on the matrix (1 1) in place of the bound log 2/log ℓ. The cube argument gives ∫_0^ξ c_J − 2Bξ/k ≤ ∫_0^∞ c_f for a defect bound B, and k → ∞ removes B.
- (c) uses the bounded defect on D_ξ s, which keeps the matrix of s.
- (e) uses EPGM2 6.4, RMRF2 6.4 and, for Δ_ℓ, RMRF2 7.2, then T2(b), (c) with the generators (F x)_b ↦ A_b(x).

Where the difficulty lies, as filed: the two-sided bounds in (c); the estimates behind (b) and (d) (the formula for N_(V_t), integrability, the Gaussian modulus, three real-variable lemmas); and step 3 of (f), a lattice lemma.

Locators: AAC26, CLM/DetGtFromBlocks.lean, CLM/InrBoundEqStep.lean, CLM/AevalEqRange.lean, CLM/LimConstAddLe.lean ((a)); SRI/SubUZero.lean, SRI/SubmoduleSystemIdentity.lean, SRI/SubmoduleSystemIdentity2.lean, SRI/InfMemTerm.lean, SRI/NormIdentity.lean, SRI/TendstoFstNormal.lean ((b)–(d), (f)); SRI/CoordLeWithZero.lean, SRI/IdealBound.lean ((T, U)); SRI/Local.lean ((e)); CG/DistLePow.lean (the cube inequality). In the source, SRI/NormIdentity.lean states its asymptotic-step lemmas for any column functional with CA and pair, which supports G2.

Status, as filed:

- (a): T1 given EPGM 7.3 (T2 there);
- (e): T1 given (b), (d) and EPGM2 8.5;
- (b), (c), (d), (f), (g): T2;
- (T, U): exists by EPGM2 6.4.

### T4. The prime defect bound (filed §4)

**Setting.** Z is a normal represented model (G1), and for every prime ℓ, (T_ℓ, U^ℓ, a_ℓ, r_ℓ) are local data of Z at ℓ (T3(e)), with unit lattice o_ℓ and relative size rel_ℓ. Let:

- ρ be finite and n ∈ ℕ;
- U_j, j ∈ ρ, be step subspaces of Z;
- v be an integer ρ × n matrix with columns v_0, …, v_(n−1);
- S_0, …, S_n ∈ Sub_M(ρ), with S_0 = ∏_j U_j, S_(i+1) = S_i + v_i·W for i < n, and S_n = W^ρ.

**Statement.** There is a row allocation w of the ρ × (ρ ⊔ n) matrix [1 | v] (EPGM 8.2) with:

- column sum rank(U_j) on the identity column j;
- column sum rank(S_(i+1)) − rank(S_i) on the column i of v;
- Σ over primes ℓ of log ℓ·Σ_(i<n) rel_ℓ(r_ℓ(S_(i+1)), r_ℓ(S_i) + v_i·o_ℓ) ≤ E([1 | v], w).

One w serves every prime, and the left side is finite. The sum over primes is the supremum of its finite partial sums.

**Shape of w.** On the identity block w_jj = rank(U_j) and the other entries vanish. Row j of the v block sums to 1 − rank(U_j). E([1 | v], w) = Σ_j η(rank U_j) + Σ_(j,i) (w_ji·log abs(v_ji) − w_ji·log w_ji) ≥ 0, where η(u) = −u·log u. The hypothesis S_n = W^ρ is needed: without it the column sums add up to less than card ρ, and no row allocation has them.

**Checks.**

- *One row.* For a step subspace U of rank u and v = (q) with q a nonzero integer, the term at ℓ is (1 − u)·v_ℓ(q), by the scalar condition at ℓ and purity. The left side is (1 − u)·log abs(q), and the right side exceeds it by exactly the binary entropy of u. For u = 0 the statement is Σ_ℓ v_ℓ(q)·log ℓ = log abs(q).
- *An illustration, not an instance* (W = ℚ, ranks are dimensions, U_j = 0, v square and nonsingular). Here the statement reduces to log abs(det v) ≤ Σ w_ji·log abs(v_ji) + H(w) for some doubly stochastic w supported in v. This holds through the permanent of the matrix of absolute values (Mathlib `Matrix.permanent`) and subadditivity of entropy. For v = [[1, 1], [1, −1]] the entropy term cannot be dropped: there Σ w·log abs(v) = 0 < log 2.
- *Degenerate cases.* For ρ empty both sides are 0. For n = 0 every U_j = W, w is the identity and both sides are 0. A column with v_i·W ⊆ S_i has column sum 0 and contributes 0 on the left.

Route: as filed, in eight steps: test systems s_t; the saturated lattice B and the unsaturated lattice L with rel(B, L) = J(s_t) − Δ_ℓ(s_t); a chain lemma for pure subspaces; (star) for finitely many primes; the share lemma for shift subgradients; compactness of the allocations with bounded column sums; and ϑ → ∞. It uses T1(c), T2(a), T3(b), (e), RMRF2 1.1, LSRSP 3.2(a), 4.3, CRL 10.1, EPGM 8.2, 8.4, 9.1, 9.2 and EPGM2 8.1. From Mathlib it uses `isCompact_of_isClosed_isBounded`, `Real.negMulLog` and `padicValInt` (for Check 1).

Locators: AAC26, SRI/MatrixLeENNReal.lean (statement), SRI/HpurePure.lean, SRI/Low.lean, SRI/IntervalIntegralHanti.lean, SRI/Matrix.lean (route). Status: T1 given (star), which is an axiom of Z, and T3(b), (e), which are T2 through T3(b), (d).

### Generality decisions

- **G1. Normal represented models.** T3(a)–(f) and T4 hold for every represented Gaussian model with (normal) for all pairs. The filed route says it uses nothing more of Z. T3(g) needs the power invariance of f, which a power-invariant model gives for Δ_ℓ (EPGM2 11.3, 11.4). Power-invariant models stay the consumers' instance.
- **G2. J-dominated functionals with bounded defect.** T3(a)–(f) are stated for every such f, with the scalar condition of (e) kept for Δ_ℓ, which needs the prime law (RMRF2 7.2). Two facts support this. The filed routes use Δ_ℓ only through CA, (le) and the defect bound that (star) gives for one prime. And the source's asymptotic-step file is stated for any functional with CA and pair. f = J is the zero-defect instance: then T3(b), (c) are the asymptotic steps and the integrated identity that EPGM2 7.2 uses in its route, and (e) gives the trivial scalar condition (EPGM2 6.5(c)). *Fallback:* the two-sided bounds of (c) are the development's (T2). If the design finds that they use more of Δ_ℓ than its defect bound, it keeps (c), (d) and (f) at Δ_ℓ and says which step needs it.
- **G3. Saturated realisations over a domain.** T2 holds for an integral domain A with field of fractions K: M over K, T over A, matrices over A. Every cited input holds over any commutative ring (LSRSP Layers 4, 5, 8; RMRF 2.3, 3.1; CRL 10.2, 12.1), and clearing denominators puts the generated family of M into A-matrix normal form. FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662, its (P1)) uses saturated realisations with 𝓞_L in place of ℤ, for M over L, which is the case A = 𝓞_L, K = L. The source has ℤ ⊂ ℚ only; the generalisation is this roadmap's own.
- **G4. Join form of the extension lemma.** ArithmeticGaussianGeometriesPartII §5 cites T1(a) "in its form for joins". It follows from the meet form applied to the order duals.
- **G5. Uniqueness of saturated realisations from generators.** The filed T2(b) asserts existence only. Uniqueness follows from T2(a) and T1(a), as in the T2 route, and makes T3(e)'s r a function of (T, U).
- **G6. Closed systems over any commutative ring in T1(b), (c).** This follows LSRSP's own generality (its 4.1, Layers 4–5).
- **G7. No second owner of n(s).** T1(c) is stated for families of pure subspaces in ι coordinates. LSRSP 11.2(a), the one-coordinate case through a realisation, stays LSRSP's and is a Check here.

### Status and order

The layers follow the dependencies. Layer 1 (T1) uses only the suppliers. T2 uses T1. T3 uses T1, T2 and the model suppliers. T4 uses T1–T3. Within T3, (a) comes before (b), and (b), (d) come before (e), (f).

## Suppliers

All are earlier in the merge order or open pull requests the merge order places before this roadmap. The last of them, RMRF2, is entry 503 of ORDER.txt, so this roadmap goes after it.

- ContinuousRankLatticesAndFiltrations (#6941): 1.1–1.3, 3.1–3.2, 4.1–4.3, 5.1–5.2, 9.1, 9.2, 9.4, 10.1–10.3, 12.1.
- ContinuousRankLatticesAndFiltrationsPartII (#7002): 1.1 (geodesic points), 4.1–4.2, 7.2 (the cone of L² filtrations and ⊞), 5.1 (the cube inequality).
- LatticeSystemsWithRealScalingAndPlaces (#7030): 1.2–1.4, 2.1, 3.1–3.4, 4.1–4.5, 5.1–5.4, 8.1, 11.1, 11.2.
- RealisationOfMatrixRankFunctionals (#7014): 1.3, 2.3, 3.1.
- RealisationOfMatrixRankFunctionalsPartII (accepted board design; package job #37773 in progress): 1.1, 2.2, 6.2–6.4, 7.2.
- EntropyProfilesAndGaussianModels (#7099): 1.1, 2.1–2.2, 2.4, 4.1–4.7, 5.3–5.5, 7.3, 8.1–8.5, 9.1–9.2, 10.1–10.2.
- EntropyProfilesAndGaussianModelsPartII (#7129): 3.1, 5.1, 6.4, 6.5, 8.1, 8.5, 9.1, 11.3, 11.4.
- Mathlib: the Lebesgue and interval integrals, `ProbabilityTheory.gaussianReal`, `isCompact_of_isClosed_isBounded`, `Real.negMulLog`, `padicValInt`, `Matrix.permanent` (Check only).
- Tau Ceti: nothing beyond what the suppliers use; no pinned declaration states any of T1–T4 (searched for submodule systems, saturated realisations, row allocations, rank lattices).

None of the supplier READMEs at their heads has a supplier-statement line that names this roadmap. This was checked with the worker's `depgraph.supplier_edges` on each, so no false cycle is expected from them.

## Consumers

They cite the filed numbers:

- ArithmeticGaussianGeometriesPartII (#37072):
  - T1(a), join form (its §5);
  - T2 and T2(a) (its §7(c));
  - T3 and T3(g) (its §6);
  - T3(e) (its §§6(b), 7);
  - T3(f) (its §9);
  - T4 (its (A14) in §7).
- ArakelovDegreesOnArithmeticGaussianGeometries (#37110): T4.
- FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662): T2 over 𝓞_L (its (P1); G3), and T3(f) through ArithmeticGaussianGeometriesPartII §9.
- Through ArithmeticGaussianGeometriesPartII: ArakelovDegreesOnArithmeticGaussianGeometriesPartII (#37111), HeightsOfFilteredBinaryForms and its Part II (#37138, #37139), PrimePowerFiltrationSystems and its Part II (#37161, #37162), RankDimensionComparisonAndPrimeVanishingPartIII (#37240), and the parts of FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37663, #37664).

The design should declare the direct consumers under `## Downstream consumers`. It should also keep the word "supplier" out of any Scope line that names a consumer, so that no consumer sees a false cycle.

## Sources

| Key | Work | Where read | Licence class | Status |
| --- | --- | --- | --- | --- |
| AAC26 | Readable edition of the Alpöge–Anonymous–Claude Lean proofs, project 11-abc-roth-subspace-class-groups (Levent Alpöge; edition by Andrew V. Sutherland), 2026 | GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, through the sources service | author-page (Apache-2.0) | certified |

The filed target names 24 files under `projects/11-abc-roth-subspace-class-groups/src/P/Framework/`:

- FH/AppEqRel.lean;
- LSD/SubCarrier.lean and LSD/EvalEvalBound.lean;
- SRI/AlgebraMapIff.lean, ClosedSubPurePureData.lean, SubUZero.lean, SubmoduleSystemIdentity.lean, SubmoduleSystemIdentity2.lean, InfMemTerm.lean, Local.lean, IdealBound.lean, CoordLeWithZero.lean, NormIdentity.lean, TendstoFstNormal.lean, MatrixLeENNReal.lean, HpurePure.lean, Low.lean, IntervalIntegralHanti.lean and Matrix.lean;
- CLM/DetGtFromBlocks.lean, InrBoundEqStep.lean, AevalEqRange.lean and LimConstAddLe.lean;
- CG/DistLePow.lean.

All 24 were read through the service at that commit, and none contains sorry or an axiom. The manifest records one key with a folder-level locator. Files are cited by name only; no identifier of the development is used as a mathematical name.

The development is unrefereed, machine-written Lean, cited for definitions and proof routes. No book or paper is cited, and no text was requested: `needs-references.toml` is not written.

## Risks

- *T2 parts of T3.* T3(b), (c), (d), (f) and (g) rest on estimates the filed text does not outline: the two-sided bounds, the formula for N_(V_t), integrability, the Gaussian modulus, three real-variable lemmas and the lattice lemma of (f). The source files exist and are sorry-free, so a design can outline them from the source and name the hard step. T4 inherits T2 status through T3(b), (d).
- *G2 may not hold verbatim for (c).* See the fallback in G2. Nothing downstream needs more than f = Δ_ℓ.
- *G3 has no source.* The route check is short (denominators, and ring-generality of the cited inputs), but the design must carry it out, including the case where the normal form of RMRF 2.3 is taken over K.
- *Suppliers in flux.* All seven suppliers are open pull requests or a board design.
  - RMRF2's package job (#37773) is held by a false depcheck cycle that a line of EPGM2's README creates. If RMRF2 is renumbered, the citations of 1.1, 2.2, 6.2–6.4 and 7.2 must be re-translated.
  - EPGM2 (#7129) is under review.
  - The design should re-check the supplier headings at the then-current heads before citing.
- *Lean carriers.* `Suggested.lean` needs closed systems, finite-mass systems, column functionals, represented models and closed realisations. Following the family convention, they are restated with bodies identical to the suppliers' companion files. No new foundations far above the library are needed.
- *Size.* T3 is long. If the design splits it, (a)–(d) form a natural layer on closed realisations, and (e)–(g) a layer on local data.
