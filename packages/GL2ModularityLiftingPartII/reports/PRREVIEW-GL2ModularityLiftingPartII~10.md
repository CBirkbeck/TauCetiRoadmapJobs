# Review of GL2ModularityLiftingPartII (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `6efc72c`. Each new citation was checked against the section it cites, and against CG18 §3.9, Lemma 5.9 and Proposition 5.10: GL2AutomorphicRepresentationsAndTransfer §R16.3.10 for the norm-twisted vexing type of §§0.5 and 3.6, ArithmeticLocallySymmetricSpaces §ALS.4.15 for the boundary comparison of §§5.3–5.4, and §R16.3.11 for the narrowed principal-selector contract; all of them hold. Accepted with no finding, one small correction (§4.2 does not cite §R16.3.11, although the contract now relies on it) and one format note on untouched text, neither blocking; nothing is left for a human to decide.

## C01 — §4.2 still draws its principal-series selectors only from the gap, though the contract now says §R16.3.11 states most of them

What a reader of §4.2 or the dependency graph sees is only `gap:principal-local-selectors`. From there, nothing shows that the odd-residue-characteristic selector ψ(a/d) and the selector ψ∘det for ψ² = 1 are now a target of GL2AutomorphicRepresentationsAndTransfer. That roadmap's Downstream consumers (its README, line 3334) also says that §4.2 uses §R16.3.11, and §4.2 does not cite it back.

- The text of §4.2 (line 702) ends the selector sentence "by gap:principal-local-selectors".
- Its *Needs:* line (line 721) and the Layer 4 Dependencies (line 805) cite GL2AutomorphicRepresentationsAndTransfer only through §§R16.2.7, R16.2.11 and R16.3.9.
- Meanwhile the contract (line 1344) now names §R16.3.11 for everything except residue characteristic two and the diamond multiplicities.

The fix would be to add "GL2AutomorphicRepresentationsAndTransfer §R16.3.11 (principal-series selectors)" to the §4.2 *Needs:* line and to the Layer 4 Dependencies, keeping the gap for the rest. Line 702 could then read "by GL2AutomorphicRepresentationsAndTransfer §R16.3.11, and at places of residue characteristic two by gap:principal-local-selectors".

## N01 — Untouched text: the README carries 75 locators of the form "cg18 line N" (for example §0.5 line 238, §5.3 line 856, §5.4 line 873)

These are line numbers of a private text extraction, which no reader can resolve. Each one stands next to the theorem and printed page, which are enough, so the "cg18 line N" clauses could be dropped in a separate pull request.

## Questions for the author

- At places of residue characteristic two, what does the remaining part of `gap:principal-local-selectors` ask for? The half-conductor character ψ(a/d) on Γ₀(v^(a(ψ))) has multiplicity a(ψ) − a(ψ²) + 1 in the matching principal series (Casselman's formula, as in §R16.3.11's route). That is two in §R16.3.11's own ℚ₂ Check (a(ψ) = 4, a(ψ²) = 3), and such places do occur at type P (CG18 §5.1, condition (6)). Does the contract ask for that multiplicity, together with the absence of the character from every other Π, or for a different level at those places? I checked one ℚ₂ example, in which only the matching principal series contains it. I did not settle the general case.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.5 coefficient datum via §R16.3.10 | x=5, p=3, θ₀ order 8 on 𝔽₂₅×, λ order 5, a(λ)=2 | a(θ)=2, a(θ/θ^σ)=a(θ₀⁻⁴)=1; m=1, n=2; c_x=a(Ind θ)=4=2n; §R16.3.10 needs a(θ₀/θ₀^σ)=a(θ₀)=1: met | holds | none |
| §0.5: every vexing θ = θ₀(λ∘N) with θ₀ minimal | depth zero; depth m≥2; x=2 with p=3; unramified θ₀ | θ₀^{q−1}≠1 gives conductor 1; level-(m−1) datum b∉k gives b−b^σ≠0; unramified θ₀ forces θ=θ^σ, which is excluded | holds | none |
| §0.5 API: W_σ* multiplicity one | λ=1; λ unramified; λ with a(λ)=2 | λ=1: σ_θ=Θ(θ), n=m; unramified: λ∘det trivial on GL₂(ℤ_x); twisting by λ⁻¹∘det reduces to §R16.3.9, dimension 1 | holds | none |
| §0.5 contragredient W_σ=W_σ*^∨ | rank-one O(λ∘det) | dual is O(λ⁻¹∘det); §R16.3.10: dim Hom(σ^∨,Π̃)=dim Hom(σ,Π) | holds | none |
| §0.5 Check, x=5 character pairing | Θ(θ₀) restricted to 𝔽₂₅× | central 4·4=16; noncentral −20+4=−16; (16−20+4)/24=0 | holds | none |
| §3.6 type selector via §R16.3.10 | x=5 datum; untwisted selector | twisted: Hom dimension 1; untwisted: 0, since λ∘det is nontrivial on K(5) | holds | none |
| §5.3 Borel–Moore comparison via ALS.4.15 | ℚ(i), p=3; ℚ(√−3), p=3; ℚ(√−2), p=3 | cusp torsion 4, 3 ramifies (excluded), 2; diag(i,1) has projective order 4, prime to 3 | holds | none |
| §5.3 non-Eisenstein hypothesis | trivial coefficients, λ split in F(ζ_p) | T_λ=1+Nλ≡2, which is CG18 Def. 5.5 Eisenstein; §4.3 and ALS.4.10 use the same condition | holds | none |
| §5.3 locators (sample) | CG18 Lemma 5.9 with (3) and proof | author copy pp. 80–81 = printed 376–377 (first page 297); (3) is the boundary sequence | holds | none |
| §5.4 rank over K | H₂ ≅ H₂^BM ≅ H¹ ⊗ K | ALS.4.15 then ALS.5a.6: rank H₂ = rank H₁; Prop. 5.10 printed pp. 377–378 | holds | none |
| Contract §R16.3.10 (line 1342) | its three bullets | lattice M⊗O(λ∘det), its dual, the iff condition with dimension 1, n=max(m,a(λ)): all match | holds | none |
| Contract principal selectors (line 1344) | ℚ₇ cubic ψ; ψ=1; ℚ₂ with ψ(5)=i | c(Π′)=1, dimension 1−1+1=1; spherical 1, Steinberg 0; a=4, a(ψ²)=3, multiplicity 2 | holds | none |
| Contract ALS.4.15 (line 1380) | the consumer's ideal against the supplier's | "non-Eisenstein, attached to an irreducible ρ̄" implies CG18 Def. 5.5 non-Eisenstein m_∅; Y_Δ via μ=O[Δ]⊗M | holds | none |
| §4.2 *Needs:* line | line 721 against line 1344 | §§R16.2.7, R16.2.11, R16.3.9 only, but the contract names §R16.3.11 | gap | C01 |
| `minimal_weight_one_modularity` (unchanged) | p=2; a weight-two lift | p=2 excluded by 3≤p; a weight-two lift is ramified at p, excluded by `IsMinimalLift` | holds | none |
| `minimal_lift_finite_image` (unchanged) | A=k; A=O[ε] | A=k: ρ=ρ̄, finite; nilpotent A is within the stated scope | holds | none |

- Downstream use: §5.4 balancedness of H₁(Y_Δ(Q),O)_m, 4 clauses: H₀ vanishing → §5.3; H₂ O-free → §5.3 (p≥5, H₃(3) at p=3); rank over K → ArithmeticLocallySymmetricSpaces §§ALS.5a.6, ALS.4.15; Tor dimension formula → DeformationAndDerivedPatchingAlgebra §5.1.
- Source locators checked against the text: 7 CG18 locators: §3.9 (pp. 341–343), §3.9.2 (pp. 350, 354), Theorem 3.30 step (4) (pp. 353–354), Definition 5.5 (p. 374), §5.1 conditions (pp. 368–369), Lemma 5.9 (pp. 376–377), Proposition 5.10 (pp. 377–378). The sample targets other than 5.3 lie outside the change and were not rechecked.
- Cross-roadmap citations resolved at this head: GL2AutomorphicRepresentationsAndTransfer §§R16.2.11, R16.3.9, R16.3.10, R16.3.11 and its consumer list; ArithmeticLocallySymmetricSpaces §§ALS.0.10, ALS.4.10, ALS.4.12, ALS.4.15. Both roadmaps are on main and earlier in the merge order.
- Overlap check: read GL2ModularityLifting, AlgebraicModularFormsAndSerreWeights, SerreWeightAndLevelOptimisation, GSp4NonregularModularityLifting and BianchiModularForms. The two objects this change hands to suppliers (norm twists of the CDT vexing type, owned by GL2AutomorphicRepresentationsAndTransfer §R16.3.10; localized Bianchi boundary vanishing at levels with stabilizers, owned by ArithmeticLocallySymmetricSpaces §ALS.4.15) appear in none of them. Nothing else is shared. The open revisions #4628 and #4629 of this README merge with this head with 0 conflicts in this folder (three-way merge probe).
- Dependency check: `depcheck: 48 roadmaps, 192 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Automatic checks: all passed. The only note is the bare `import Mathlib`, which is never a finding.
- Elaboration: `lake env lean` of `Suggested.lean` (unchanged by this pull request) gives only the two `sorry` warnings (lines 142, 180). No declaration has section binders.
- Bookkeeping, not posted: the board's `design/plan.json` still lists the slugs `vexing-norm-twist-selector` and `non-neat-bianchi-boundary`, which this change closes in the README.

Source independence: changed passages only; 13 changed passages compared with 1 source (CG18 §3.9, §3.9.2, Theorem 3.30, Lemma 5.9, Proposition 5.10), with no prose run shared (the one six-token match is formula residue). Largest share cg18, 71 of 75 parenthesised locators. Contents not compared, since no layer was added, removed or reordered.

Research link: Layers 6–7 state the minimal weight-one R = T, modularity and finite-image theorems and the conditional Bianchi R = T of Calegari–Geraghty 2018 (CG18 Theorems 1.3–1.4, Corollaries 1.5–1.6). Layer 8 rests on Wiese 2007 multiplicities. This rests on the README summary and references and on CG18 §1, which I read.

## Not verifiable

- none

## Source issues

- **Gap** in cg18 at Lemma 5.9(1), proof, p. 377: the source deduces localized vanishing of H₃ from H₃(Y₀(Q), k) = 0 for a noncompact three-manifold. With p = 3 and an order-three stabilizer, the stabilizer-retaining homology need not vanish, since H₃(C₃, 𝔽₃) is one-dimensional. It should give a localized argument at p = 3 or exclude order-three stabilizers. Affects the proof.

## For the human reviewers

- none
