# Review of ModularCurvesPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 96 changed lines since `b1afaa5`. The review checked the four new units (§5.22, the mixed `Γ₀(N)`, `Γ₁(M)` model and the stabiliser criterion; §6.8, twisted curves over a field of characteristic zero and their mod-p monodromy; §8.8, the rational cusp of `X(ℤ/m×μ_m)`; §17.11, the Hecke action on points of `X₀(N)`). Each was computed on degenerate and boundary cases, against every section of this roadmap and of ModularCurves and ComplexComparisonPartII that it cites, and against the consumer contracts it closes. It also checked the merge-base README as a record, the dependency direction, the elaboration of `Suggested.lean` and the pull request's text. There is no finding. There is one small correction (the new units carry no source locator) and one format note, and nothing is left for a human to decide.

## C01 — The four new units cite no source, so a reader cannot compare their classical parts with a published statement

§5.22 (line 1971), §6.8 (line 2116), §8.8 (line 2467) and §17.11 (line 4547) have no locator. Each has a complete route through sections of this roadmap and its suppliers, so nothing is unsupported. But each contains a classical statement that a reader would want to check against the literature:

- (4) of §5.22 is, over ℂ, the vanishing of the elliptic-point counts of `Γ₀(N)`.
- (4) of §6.8 is the surjectivity of `Γ(r)→SL₂(ℤ/p)` for `p∤r`.
- (3) of §8.8 is the rational-q-expansion description of a model of `X(m)` over ℚ.
- (1) of §17.11 is the usual description of `T_p` on points.

The smallest repair is to add a locator where a source the README already lists has one. For §17.11 that would be Milne, *Modular Functions and Modular Forms*, §10, "The Hecke correspondence", p.106, which describes `T(p)` on `Y₀(N)` in characteristic zero through the `p+1` subgroups of order p. Where no listed source has a locator, one sentence in the unit saying that the statement is derived here from the sections on its *Needs:* line would do.

## N01 — §17.11 names four interface declarations in code font that `Suggested.lean` does not declare

These are `heckeOnPoints_divisor`, `heckeOnPoints_abelJacobi`, `heckeOnPoints_newformQuotient` and `heckeOnPoints_trace` (lines 4562–4565). This follows the roadmap's existing "public interface" lists, so changing it is optional; written as proposed names in prose, a reader could tell them from declared ones.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.22(1): 𝒴 a scheme, finite étale over `Y₁(M)[1/n]` | N=2, M=4 | n=4; Γ₀(2) stack has degree [GL₂(ℤ/2):B̄]=3 over Ell; 𝒴 degree 3 over smooth rel. dim 1 `Y₁(4)[1/2]` | holds |
| 5.22(2): isomorphism ⇔ Aut(E,C)={±1} | N=1 at j=1728 (char 0), generic j | Aut/±1=ℤ/2 acts faithfully on a domain ⇒ proper invariant ring; trivial quotient ⇒ isomorphism | holds in both directions |
| 5.22(3): `Ô ≅ W[[t]]` at stabiliser-free points | (N,M,p)=(27,6,5), (32,8,7), (27,12,11) | 6n=324, 192, 648; p∤6n each time; covers the consumer's p=5,7,11 (M=p+1) | holds |
| 5.22(4): criterion, N=27 | ℓ=3, k=3 | ℤ[i]: 3 inert, order-27 submodules need 2(3−j)=3, none. ℤ[ω]: π³R/π⁶R≅R/π³, dim R/(π³,3)=2, not cyclic | holds |
| 5.22(4) against classical ν₂, ν₃ of Γ₀(N) | N=2,4,5,7,9,13 | predicts ν₂≠0 possible for 2,5,13, ν₃ for 7,13; classical ν₂(Γ₀(2))=1, ν₂(Γ₀(5))=2, ν₃(Γ₀(7))=2, ν₂=ν₃=0 at 4, 9 | consistent |
| 5.22 Check, N=13 | [i] on E[13] | −1≡5² mod 13, eigenvalues ±5, two [i]-stable lines; 13 splits in ℤ[i] and ℤ[ω] | true |
| 5.22 Check, N=3 | ω on y²=x³+1 | deg(1−ω)=Nm(1−ω)=3; ω fixes ker(1−ω) pointwise; A holds, B fails | true; 9∣N cannot weaken to 3∣N |
| 6.8: determinant = equivariance | σ∈Gal(F̄/F) | σ(ζ^{det})=ζ^{χ(σ)det} against ζ^{det ρ(σ)·det}: equal iff det ρ ≡ χ mod r | true |
| 6.8(4): monodromy SL₂(𝔽_p) | r=3, p=2; r=6, p=3 | SL₂(ℤ/6)=SL₂(ℤ/2)×SL₂(ℤ/3), so Γ(3)↠SL₂(𝔽₂), order 6; p∣r: 𝓔[3]=2·𝓔[6] constant | holds; Checks 1 and 4 true |
| 6.8(4): pairing at level rp | x,y∈E[r]⊂E[rp] | e_{rp}(x,y)=e_r(x,y)^p by ModularCurves §2.5 item 3 (N=r, M=p); cross terms trivial | matches the proof |
| 8.8(1): ι preserves pairings | m=3, ζ primitive | ⟨(1,1),(0,ζ)⟩=ζ; e₃(q^{1/3},ζ)=ζ by §4.8; ζ↦(0,ζ⁻¹) gives ζ⁻¹≠ζ | holds; Check 2 true |
| 8.8(1): local ring at ∞ | general m≥3 | 1/j∈t^mℚ[[t]] ⇒ ramification m over ℙ¹, the width of Γ(m) at ∞ (§4.8 Check) | consistent |
| 8.8(3): rational expansions | j and ζ_m·j | j=t^{−m}+744+196884t^m+⋯ rational; ζ_m·j irrational for m≥3; ℚ algebraically closed in ℚ(X(V)) | holds |
| 8.8 Check 3 | m≥3 | X(m)_ℚ→Spec ℚ(ζ_m), φ(m)≥2, so no ℚ-point | true |
| 17.11(1): multiplicities | N=1, p=2, j=1728 | [i]-orbits on three lines have sizes 1, 2 ⇒ ramification 1, 2; deg π₁^*[z]=3; distinct points 2 | holds |
| 17.11(1): cusp | p∤N; N=1 | branches q′=q^p, ζ_p^b q^{1/p}, each carrying μ_N to μ_N; N=1: X₀(p)^∞=[∞]+p[0]↦(p+1)[∞] | holds |
| 17.11(2) | general | [Σz_D−(p+1)∞]=Σ_D[z_D−∞]; both sides have degree 0 | holds |
| 17.11(3): eigenrelation | N=11, p=2; N=23 | a₂(11a)=−2 (five 𝔽₂-points: y²+y≡0≡x³−x² mod 2); a₂(23a) is a root of x²+x−1, not in ℤ, so it is excluded | holds; hypothesis a_p∈ℤ needed |
| 17.11(4): trace | L/K, σ | Σ_τ τφ(z) is Gal(K̄/K)-fixed, so it lies in B(K); σ(z_D)=(σz)_{σ(D)} | holds |

- Record: README at `b1afaa5` compared with the head, layer by layer: no layer, item or heading removed or retitled; four headings added at layer ends; four lines (three Dependencies paragraphs and Downstream consumers) extended in place, with their earlier text intact.
- Supplier and internal sections opened: ModularCurves §§0.4, 0.5, 2.1, 2.5, 2.6, 3.3, 5.2, 5.3 and its label table (main); ComplexComparisonPartII C1.9 (main); this roadmap's §§3.9, 4.1, 4.8, 4.10, 5.8–5.10, 5.13–5.15, 6.1, 6.3–6.5, 8.1, 8.2, 9.1, 9.9, 13.1–13.3, 16.5, 17.2, 17.3.
- Consumer citations resolved at the head: AnticyclotomicLocalUnits §5.8 and §§6.3–6.4 with its supplier paragraph; ModularFormsPartII §§5.1, 5.4 with its §8.8 contract; PotentialAutomorphyDworkMotivesPartII §§9.11–9.12 with its §6.8 contract. The new Downstream consumers sentence is true.
- Duplication and ownership: the objects of the four units were searched for, by object, in the roadmaps on main and in the open heads (Hecke action on points, mod-p monodromy, the Aut(E,C) criterion, the rational twisted cusp). AdelicImagesAndModularCurves, an open pull request, counts elliptic points of X_H over ℂ only, and HeegnerPointEulerSystems on main uses T_ℓ on Heegner divisors without owning it; neither is a second owner.
- Dependency check: `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line; new suppliers cited are on main only.
- Lean: `Suggested.lean` is unchanged by this pull request; `lake env lean` gives only the seven `sorry` warnings; `#check @` of all ten declarations elaborated, and no section binder was lost.
- Automatic checks: all passed; the bare `import Mathlib` note is form only, and no remark is made of it.
- Seeded sample: none of its fifteen targets lies in the changed or affected text. The one value the change uses from it (T₂=[−2] on J₀(11), §17.2 Check) was recomputed above.
- Downstream use: AnticyclotomicLocalUnits §5.8, 4 clauses: fine mixed model → §5.22(1); disk identification at stabiliser-free points → §5.22(3); unramified extension and reduction → §5.22(3); no stabilisers at N=27, 32 → §5.22(4).
- Downstream use: AnticyclotomicLocalUnits §§6.3–6.4, 3 clauses: subgroup-quotient correspondence → §17.11(1); eigenrelation on the quotient → §17.11(3); Galois traces → §17.11(4).
- Downstream use: ModularFormsPartII §5.1, 3 clauses: rational split cusp → §8.8(1); analytic parameter exp(2πiτ/m) → §8.8(2); rational expansions = ℚ(X(V)) → §8.8(3).
- Downstream use: PotentialAutomorphyDworkMotivesPartII §9.11, 3 clauses: Y(ρ)/F with universal curve → §6.8(1); smooth, geometrically connected → §6.8(1),(3); mod-p monodromy SL₂(𝔽_p) → §6.8(4).

Overlap check: read AlgebraicModularFormsAndSerreWeights, EisensteinIdealAndRationalTorsion, ModularCurves; nothing shared. The first two cite this roadmap for curves and correspondences, and ModularCurves owns `Y(ρ)/ℚ` (§5.3), which §6.8 cites for F=ℚ and extends.

Source independence: changed passages only. The four new units carry no source locator. Five passages were compared: §8.8 with MilneMF §7, pp.95–96 (MilneMF lines 4961–4998); §17.11(1) with MilneMF §10, p.106 (MilneMF lines 5441–5463); and the proofs of §5.22(4), §6.8(1) and §6.8(4) with the ModularCurves text they follow (§§2.6, 5.3). No wording is shared beyond forced formulae. Largest share: none (no locator in the changed passages). Contents not compared, since no layer was added, removed or reordered.

Research link: the README's summary places the integral curves after Deligne–Rapoport (1973) and Česnavičius (2017), and Layer 15 under Calegari–Dimitrov–Tang's unbounded-denominators theorem. The new §§5.22 and 17.11 serve Burungale–Kobayashi–Ota (2021), on Rubin's local-units conjecture, through AnticyclotomicLocalUnits §§5.8, 6.3–6.4. This rests on the README and that roadmap's README.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
