# Review of LocalLanglandsCorrespondenceForG2 (pull request #4856 at 0383a67)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `6efc72c`. The folder's text is the one the previous review read; what moved since is the text of two suppliers this change cites (AutomorphicFormsOnReductiveGroups §§2.18 and 2.21, AutomorphicLFunctionsAndLocalFactorsPartII §10.8) and the description. Each of the five cited sections was opened again at this head and still states at least what the changed lines of this README take from it; the previous review's one small correction (no stated order with #4628 and #4629) is repaired in the description. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Verified sound

| Statement | Instances tried | Values computed | Other side | Result |
| --- | --- | --- | --- | --- |
| §1.6 real-place instances (line 302) → AutomorphicFormsOnReductiveGroups §2.18, now stated for every real reductive group in the supplied class | C₃, ρ = (3,2,1); G₂ with α short, β long; SL₂(ℝ) | C₃: ⟨ρ,(e₁+e₂)∨⟩ = 5, ⟨ρ,(2e₁)∨⟩ = 3. G₂: coroot heights 1,1,2,3,4,5, max 5. SL₂: C = 1 | §2.18 Checks: C_G = 5 for both groups; trivial module at Λ = ρ excluded; contract bullet asks only "some C ≥ 0" | holds |
| §1.6, §5.2, §6.4 → §2.21, now with explicit C′_G = \|ρ₀\|·max\|β∨\| | C₃ with standard form; G₂ with (α,α) = 2, (β,β) = 6, (α,β) = −3 | C₃: \|ρ\|² = 14, max\|β∨\|² = 2, C′ = √28 ≈ 5.29. G₂: \|5α+3β\|² = 50+54−90 = 14, max\|β∨\|² = 2, C′ ≈ 5.29 | contract bullet asks "some C′ ≥ 0 depending only on group and system"; max(C, C′) ≈ 5.29 | holds |
| §5.2 real components λ_t + ρ (line 742) | h = (8t+3, 4t+2, 2t+1); t = 1, 2, 3 | least positive-coroot pairing min(2t+1, 2t+1, 4t+1) = 2t+1: 3, 5, 7; first exceeds 5.29 at t = 3 | §5.2 asks "t large enough" | consistent |
| §6.4 (line 839) → §§2.18, 2.21 genericity | split G₂(ℝ), K ≅ (SU₂×SU₂)/μ₂; adjoint torus acting on nondegenerate ψ | discrete series per Λ: 12/4 = 3. T(ℝ) = (ℝ×)² acts on (ℝ∖0)² through the simple roots, a basis of X*(T): one orbit | §2.21: some discrete series with infinitesimal character Λ is ψ-generic, for every ψ, no bound on Λ | holds |
| §2.3 second statement (seeded; line 408) → MetaplecticAutomorphicForms §3.45b | Steinberg at u; φ = Sym³ on PGO₆ | SL₂-invariants: Sym⁶ has 0; 1 ⊕ Λ²Sym³ = 1 ⊕ Sym⁴ ⊕ Sym⁰ has 2; so St has no PGO₆ lift | §3.45b (unchanged since the previous head); GS proof of Lemma 12.5, p. 37 (GS line 1574 ff.) | holds |
| §§2.5, 10.3, 10.4, 10.7 → §3.45a | z scalar; g = diag(a,1,1,1) on PGL₄ via Λ²; GSO₅,₁ kernel (z, z⁻²) | χ(z²) = 1; multiplier of Λ²g = a; on the kernel z⁻⁴·Nrd(z) = 1; Λ²(φ ⊗ χ) = Λ²φ as χ² = 1 | §3.45a lists split PGSO₈, split PGO₆, PGO₅,₁ (unchanged since the previous head); GS Theorem 12.6, p. 38 | holds |
| §3.13 (line 613) and contract bullet (line 1274) → AutomorphicLFunctionsAndLocalFactorsPartII §10.8 | n = 7; n = 1; GL₂ trivial vs Steinberg | §10.8 needs twists of rank ≤ max(1, n−1) = 6, §3.12 gives every r; γ(s,1,ψ) vanishes at s = 0, γ(s,μ,ψ) does not for μ ≠ 1; trivial of GL₂ not generic | §10.8 statement unchanged at this head (locator HEN02 §1.9 added; route now by Whittaker models, no use of §10.2) | holds |
| `griess_conjugacy` (headline, unchanged) | Γ trivial; Γ = ℤ/2 onto an involution | trivial: g = 1; involution on the 7-dimensional representation has eigenvalues (−1)⁴, 1³, trace −1, one class | equal characters force conjugacy | consistent |
| `spin7_not_acceptable` (headline, unchanged) | Γ = μ₄×μ₄, η = b² | r = a ⊕ ab² ⊕ b ⊕ ba²; ηr contains b⁻¹, which r lacks | CG Example 1 | holds |
| `spin7_not_acceptable_weilGroup` (headline, unchanged) | η quadratic with values ±1 | η(w) ∈ Z(Spin₇(ℂ)) = {±1}; r of finite image | CG Proposition 8.3 | consistent |

Downstream use: §3.13 (uniqueness of L), 4 clauses: bounded parameter of a tempered π → §3.6; γ(π × τ) = γ((v ∘ L(π)) ⊗ rec τ) → §3.12; a bounded 7-dimensional Weil–Deligne representation is determined by twisted γ-factors → AutomorphicLFunctionsAndLocalFactorsPartII §10.8; GL₇-conjugacy gives G₂-conjugacy → §0.4 with §0.0.

Downstream use: §1.6 at a real place, 3 clauses: isolation in the unitary dual → AutomorphicFormsOnReductiveGroups §2.21; a ψ-generic member with infinitesimal character Λ → §2.21; only discrete series are unitary at Λ → §2.18.

- Previous review: no finding. Its C01 (the description gave no order with #4628 and #4629) is repaired: the description now says this pull request is rebased on #4629 before either merges, and that whichever of this and #4628 merges second merges `main` and keeps both edits, naming this README in both lists.
- Supplier sections opened at this head: AutomorphicFormsOnReductiveGroups §§2.18, 2.21 (rewritten since the previous head: §2.18 generalized, §2.21 with a sourced route); AutomorphicLFunctionsAndLocalFactorsPartII §10.8 (route rewritten, statement the same); MetaplecticAutomorphicForms §§3.45a, 3.45b (unchanged). 5 cross-roadmap citations resolved.
- Source locators checked against GS at printed pages: Proposition 5.1, p. 20 (GS line 839); Lemma 8.3, pp. 24–25 (line 1014); Lemma 12.5, p. 37 (line 1574); Theorem 12.6, p. 38 (line 1598). 4 places.
- The README as a record: 11 layers at the merge base, none removed or retitled; no heading, item or Check removed. `Suggested.lean` is unchanged; no declaration added or removed.
- None of the five closed contract slugs remains in the folder.
- Automatic checks: every check passes. Dependency check: `depcheck: 47 roadmaps, 188 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean`: three `declaration uses sorry` warnings (lines 124, 143, 158), no error. The pull request changes 37 roadmap folders, all its own; nothing outside them.
- The seeded sample: only §2.3 lies in changed text; the other fourteen sampled targets are untouched and unaffected by the change and were not re-checked.
- Library declarations opened: none needed; the change alters no Lean text.

Overlap check: read ExceptionalThetaCorrespondencesForG2, AutomorphicLFunctionsAndLocalFactorsPartII and ModularityAndLanglandsExtensions; two objects are shared, each with one owner: the real unitarity bound and isolation for very regular discrete series (AutomorphicFormsOnReductiveGroups §§2.18, 2.21, cited here) and the generic local converse theorem for GL_n (AutomorphicLFunctionsAndLocalFactorsPartII §10.8, cited here). Nothing else is shared.

Source independence: changed passages only; 9 passages (the §1.6 real-place paragraph, the routes of §§2.3, 2.5, 5.2, 6.4, 8.1, 10.3, and the contract bullets for §§3.45a–b, 2.18, 2.21, 10.8) compared with 1 source (GS, at lines 839, 1014–1040, 1574–1578, 1598–1628), none shared beyond standard terms; largest share GS, 93 of 138 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: the roadmap plans the local Langlands correspondence for G₂ of Gan–Savin (2023) with its gamma-factor characterization (Gan–Savin 2023), built on the exceptional theta correspondences of Gan–Savin (2021), Chenevier–Gan (2023), Kret–Shin (2023) and Harris–Khare–Thorne (2019); rests on the README summary and sources GS, GF, HD, CG, KS, HKT.

## Not verifiable

- None for the changed passages. Griess and SpV are recorded as uncertified; only untouched text cites them.

## Source issues

- none

## For the human reviewers

- none
