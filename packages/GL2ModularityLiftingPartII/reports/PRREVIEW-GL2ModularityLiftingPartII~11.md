# Review of GL2ModularityLiftingPartII (pull request #4856 at 0383a67)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `6efc72c`. The folder is unchanged since the head the previous review read, and so are the three supplier sections the change cites; each new citation was checked again against the section it names and against CG18 (§3.9, Theorem 3.30, §5.2, Lemma 5.9, Proposition 5.10): GL2AutomorphicRepresentationsAndTransfer §R16.3.10 for the norm-twisted vexing type of §§0.5 and 3.6, ArithmeticLocallySymmetricSpaces §ALS.4.15 for the boundary comparison of §§5.3–5.4, and §R16.3.11 for the narrowed principal-selector contract. All hold. Accepted with no finding, one small correction (§4.2 does not cite §R16.3.11, on which its contract now relies; raised last round and still open) and one format note on untouched text, neither blocking; nothing is left for a human to decide.

## C01 — §4.2 still draws its principal-series selectors only from the gap, though the contract now says §R16.3.11 states most of them

A reader of §4.2, or of the dependency graph, sees only `gap:principal-local-selectors` and cannot tell that the selector ψ(a/d) in odd residue characteristic and the selector ψ∘det for ψ² = 1 are now a stated target of GL2AutomorphicRepresentationsAndTransfer. The selector sentence of §4.2 (line 702) ends "by gap:principal-local-selectors"; its *Needs:* line (line 721) and the Layer 4 Dependencies cite that roadmap only through §§R16.2.7, R16.2.11 and R16.3.9; the contract (line 1344) names §R16.3.11 for everything except residue characteristic two and the diamond multiplicities; and the supplier's own list of consumers (its README, line 3334) says that §4.2 uses §R16.3.11.

The smallest change: add "GL2AutomorphicRepresentationsAndTransfer §R16.3.11 (principal-series selectors)" to the §4.2 *Needs:* line and to the Layer 4 Dependencies, keeping the gap for the rest. Line 702 could then read "by GL2AutomorphicRepresentationsAndTransfer §R16.3.11, and at places of residue characteristic two by gap:principal-local-selectors".

## N01 — Untouched text: the README carries 73 locators of the form "cg18 line N" (for example §0.5 line 238, §5.3 line 856, §5.4 line 873)

These are line numbers of a private text extraction that no reader can resolve. Each stands beside the theorem number and printed page, which suffice; the "cg18 line N" clauses could be dropped in a separate pull request.

## Questions for the author

- At places of residue characteristic two, what does the remaining part of `gap:principal-local-selectors` ask for? By the Casselman count used in §R16.3.11's route, ψ(a/d) on Γ₀(v^(a(ψ))) has multiplicity a(ψ) − a(ψ²) + 1 in the matching principal series, which is 2 in that section's ℚ₂ Check (a(ψ) = 4, a(ψ²) = 3). Does the contract ask for that multiplicity, or for a different level at those places? I recomputed the one ℚ₂ example and did not settle the general case.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.5 coefficient datum via §R16.3.10 | x=5, p=3; θ₀ of order 8 on 𝔽₂₅×; λ of order 5 on (ℤ/25)× ≅ C₂₀ | λ nontrivial on 1+5ℤ₅: a(λ)=2; a(θ)=2; θ/θ^σ=θ₀⁻⁴ of order 2: a=1; n=max(1,2)=2; a(Ind θ)=2·2=4=2n | holds | none |
| §0.5 hypotheses of §R16.3.10 | same datum; λ=1; λ unramified | a(θ₀/θ₀^σ)=a(θ₀)=1 ≥ 1 met; λ=1: n=m, σ_θ=Θ(θ₀); unramified λ: λ∘det trivial on GL₂(ℤ_x) | holds | none |
| §0.5 Check, torus pairing | Θ(θ₀) of dimension 4 against θ₀ on 𝔽₂₅× (order 24) | central: 4·4=16; noncentral: −(20+Σθ₀⁴)=−(20−4)=−16; total 0/24=0 | holds | none |
| §0.5 Check, residual vexing | orders 8, 5 mod 3; 5 mod 3 | both prime to 3, so θ̄≠θ̄^σ survives; 5≡−1 mod 3; E unramified so inertia reducible | holds | none |
| §3.6 selector via §R16.3.10 | twisted type; untwisted type into Π₀⊗(λ∘det) | twisted: untwist gives Hom(Θ(θ₀),Π₀), dimension 1; untwisted: trivial on K(5) where λ∘det is not, dimension 0 | holds | none |
| §5.3 boundary via ALS.4.15 | ℚ(i), p=3; ℚ(√−3), p=3; other F, p≥3 | unit orders 4, 6, 2; 3 ramifies in ℚ(√−3) (excluded); 4 and 2 prime to 3; all prime to p≥5 | holds | none |
| §5.3 hypotheses against ALS.4.15 | ideal, μ, Δ, p on each side | consumer: non-Eisenstein with irreducible ρ̄, finite μ over O[Δ]; supplier: CG18 Def. 5.5 non-Eisenstein, finitely generated μ, p≥3 unramified: implied | holds | none |
| ALS.4.15 route, Eisenstein eigenvalue | λ=(π), π≡1 mod 𝔣, 𝔣 divisible by p | diag(π,1) trivial on Γ_N⊗k and in Δ; T_λ=Nλ+1≡2, as CG18 Def. 5.5 excludes | holds | none |
| §5.4 rank over K | H₂ against H₁ after ⊗K | ALS.4.15: H₂≅H₂^BM; ALS.5a.6: H₂^BM dual to H¹; rank H₂=rank H₁=r; Tor₁/π ≤ r from the right-exact edge | holds | none |
| §5.3, §5.4 locators | CG18 Lemma 5.9, its (3), Prop. 5.10 | cg18 lines 3235, 3241–3267, 3268: printed 376–377, 377, 377–378 (article starts at 297) | holds | none |
| §0.5, §3.6 locators | CG18 §3.9, §3.9.2, Thm 3.30 step (4) | cg18 lines 1789 (p. 341), 2182 (p. 350), 2286 (p. 353) | holds | none |
| §4.2 (sample; affected by the contract) locators | CG18 §§5.2–5.2.1, Theorem 1.3 | cg18 lines 3020 (p. 371), 3051 (p. 372), 225 (p. 302) | holds | none |
| Contract sentence for §R16.3.10 (line 1342) | its clauses against the section's three bullets | lattice M⊗O(λ∘det); its O-dual for the contragredient; Hom dimension one iff the fixed inertial type; n=max(m,a(λ)): all there | holds | none |
| Contract sentence for §R16.3.11 (line 1344) | ℚ₇ cubic ψ; ψ=1; ℚ₂ with ψ(5)=i | a=1, c(Π′)=a(ψ²)=1, dim 1−1+1=1; spherical 1, Steinberg 0; ψ trivial on 1+16ℤ₂, ψ² on 1+8ℤ₂: 4−3+1=2 | holds | none |
| §4.2 *Needs:* line | line 721 against line 1344 and supplier line 3334 | cites §§R16.2.7, R16.2.11, R16.3.9 only; contract and supplier both name §R16.3.11 | incomplete | C01 |
| `minimal_weight_one_modularity`, `minimal_lift_finite_image` (unchanged) | elaboration at the pins | file identical to `main`; two `sorry` warnings only | holds | none |

- Earlier remarks: the previous review had no finding. Its C01 (§4.2 and §R16.3.11) is not repaired: lines 702 and 721 are as before; raised again as C01. Its N01 is untouched text.
- Downstream use: §5.4 balancedness of H₁(Y_Δ(Q),O)_m, 4 clauses: H₀ vanishing → §5.3; H₂ O-free → §5.3 (p≥5; H₃(3) at p=3); rank over K → ArithmeticLocallySymmetricSpaces §§ALS.5a.6, ALS.4.15; Tor dimension formula → DeformationAndDerivedPatchingAlgebra §5.1.
- Source locators checked against the text: 9 in CG18 (§3.9, §3.9.2, Theorem 3.30 step (4), §5.2, §5.2.1, Theorem 1.3, Lemma 5.9, Lemma 5.9(3), Proposition 5.10). The other sample targets lie outside the change and were not rechecked.
- Cross-roadmap citations resolved at this head: GL2AutomorphicRepresentationsAndTransfer §§R16.3.10, R16.3.11 and its consumer list; ArithmeticLocallySymmetricSpaces §ALS.4.15 (all three added by this pull request; both roadmaps are on main and earlier in the merge order). Since the previous head only two unrelated lines of the first README changed (code font in an L-structure item).
- Overlap check: read GL2ModularityLifting, SerreWeightAndLevelOptimisation, GSp4NonregularModularityLifting, AutomorphyLiftingBeyondTaylorWiles; the two objects this change hands over (norm twists of the CDT vexing type: owner GL2AutomorphicRepresentationsAndTransfer §R16.3.10; Bianchi boundary at levels with stabilizers: owner ArithmeticLocallySymmetricSpaces §ALS.4.15) are owned once; nothing else shared. The other open revision of this README (#4867) conflicts with this head on the Layer 5 Dependencies line (merge probe); the description states the order ("whichever of the two merges second keeps both edits"), so no remark.
- Dependency check: `depcheck: 47 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is noted and is never a finding. Elaboration of `Suggested.lean`: `sorry` warnings at lines 142 and 180 only.
- Pull request text: its sentences on this folder (the gap `principal-local-selectors` stays declared and gains a sentence; README only; the Layer 5 conflict with #4867) agree with the head.

Source independence: changed passages only; 13 changed passages compared with 1 source (CG18 §3.9, §3.9.2, Theorem 3.30, Lemma 5.9, Proposition 5.10), none shared; largest share cg18, 56 of 59 parenthesised locators; contents not compared (no layer added, removed or reordered).

Research link: Layers 6–7 state the minimal weight-one R = T, modularity and finite-image theorems and the conditional Bianchi R = T of Calegari–Geraghty 2018 (CG18 Theorems 1.3–1.4 and corollaries); rests on the README summary and on CG18 §1, read.

## Not verifiable

- none

## Source issues

- **Gap** in cg18 at Lemma 5.9(1), proof, p. 377: the source says localized degree-three vanishing follows from vanishing of the mod p degree-three homology of a noncompact three-manifold; it should treat p = 3 with order-three stabilizers separately, where stabilizer-retaining homology need not vanish; affects the proof.

## For the human reviewers

- none
