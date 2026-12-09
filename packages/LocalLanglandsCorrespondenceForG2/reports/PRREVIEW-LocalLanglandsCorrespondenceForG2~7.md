# Review of LocalLanglandsCorrespondenceForG2 (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `6efc72c`. The change turns five declared supplier gaps into citations of sections this pull request adds: MetaplecticAutomorphicForms §§3.45a and 3.45b, AutomorphicFormsOnReductiveGroups §§2.18 and 2.21, and AutomorphicLFunctionsAndLocalFactorsPartII §10.8. Each section was opened at this head. Each states at least what the dropped contract asked, over the local fields the roadmap uses. Every route, *Needs:* line and Dependencies paragraph that used a contract now names the section. The GS locators on the changed lines are on their printed pages. Accepted with one small correction (the description gives no merge order relative to two open pull requests that rewrite the same lines) and no format note. Nothing is left for a human to decide.

## C01 — The description does not say how this pull request is ordered with #4628 and #4629, which rewrite three of the same lines of this README

Whichever of them merges second will conflict here. A reader of this description cannot tell which one is meant to rebase. At their heads, #4628 and #4629 carry identical text for this README. Both change the paragraph of §1.6 on the hypotheses at v ∈ S (line 302), the route of §5.2 (line 742) and the route of §8.1 (line 953), which this pull request also changes. They rewrite SmoothRepresentationsOfLocalGroupsPartII citations from the `SRU.x.y` form to `§x.y` and touch the same *Needs:* clauses. The description names #4811 and #4352 as overlapping pull requests but not these two. A sentence such as "#4628 and #4629 also edit LocalLanglandsCorrespondenceForG2 lines 302, 742 and 953; whichever merges second re-applies the other's citation changes on those lines" would settle it.

## Verified sound

| Statement | Instances tried | Values computed | Other side | Result |
| --- | --- | --- | --- | --- |
| §1.6, real-place instances (line 302) → AutomorphicFormsOnReductiveGroups §§2.18, 2.21 | C₃ with ρ = (3,2,1); G₂ with α short, β long; SL₂(ℝ) | C₃: max ⟨ρ,α∨⟩ = ⟨ρ,e₁+e₂⟩ = 5. G₂: coroot of 2α+β is 2α∨+3β∨, height 5. So C = 5 for both groups | §2.18 Check gives C_G = 5. SL₂: D_k^± isolated for k ≥ 3, not D₂. One of D_k^± is ψ-generic (§1.6 Checks = §2.21 Checks) | holds |
| §5.2 real components λ_t + ρ (line 742) | h = (8t+3, 4t+2, 2t+1); t = 1, 3 | Least positive-coroot pairing: min(h₃, h₂−h₃, h₁−h₂) = 2t+1. At t = 1: 3 ≤ 5. At t = 3: 7 > 5 | §5.2 asks "t large enough", not t = 1. The t = 1 Check of §1.7 concerns spin-regularity only | consistent |
| §6.4 (line 839) → §§2.18, 2.21 | split G₂(ℝ), K ≅ (SU₂×SU₂)/μ₂ | Discrete series per regular integral Λ: \|W\|/\|W_K\| = 12/4 = 3; at least one is ψ-generic | GS proof of Lemma 8.3, p. 25 (GS lines 1030–1040): only discrete series are unitary far from walls | holds |
| §2.3, second statement (seeded; line 408) → MetaplecticAutomorphicForms §3.45b | Steinberg at u; φ = Sym³ on PGO₆ | SL₂-invariants: Sym⁶ has 0. 1 ⊕ Λ²Sym³ = 1 ⊕ Sym⁴ ⊕ Sym⁰ has 2. So St cannot occur at PGO₆ | §3.45b; GS p. 37 (lines 1577–1578); GS p. 18 (lines 771–773); §3.45b Check: St generic, PGSO₈ lift nonzero | holds |
| §8.1 (line 953) → §3.45b | v₁ a p-adic place of a number field | k_v₁ is nonarchimedean of characteristic 0 | §3.45b standing hypothesis: characteristic-zero nonarchimedean F | hypotheses match |
| §§2.5, 10.3 (lines 429, 1067) → §3.45a | scalar z; g = diag(a,1,1,1) on PGL₄ via Λ² | sim(z) = z², χ(z²) = 1. Multiplier of Λ²g: det g = a. χ(det(zg)) = χ(z⁴)χ(det g) = χ(det g) | §3.45a Check gives value χ(a). GS proof of Thm 12.6, p. 38 (lines 1614–1621) | holds |
| §§10.4, 10.7 (lines 1077, 1108) → §3.45a on PGO₅,₁ | GSO₅,₁ ≅ (GL₂(D)×GL₁)/{(z,z⁻²)} | Multiplier t²·Nrd(g); on the kernel z⁻⁴·Nrd(z) = z⁻⁴·z⁴ = 1. Λ²(φ_τ⊗χ) = Λ²φ_τ since χ² = 1 | §3.45a lists split PGSO₈, split PGO₆ and PGO₅,₁; GS p. 39 (line 1628) | holds |
| §3.13 (line 613) → AutomorphicLFunctionsAndLocalFactorsPartII §10.8 | n = 7; GL₂ trivial vs St; GL₁ | §10.8 needs twists of rank ≤ max(1, n−1) = 6; §3.12 gives all r. GL₂: equal γ against characters, only St generic. γ(s,1,ψ) = 0 at s = 0 | GS Main Theorem (x), p. 4 (line 176); §3.4, p. 13 (lines 587–590) | holds |
| Contract bullet for §10.8 (line 1274) | bounded W–D representation of dimension n | Its GL_n representation is tempered, hence generic, so the W–D form applies | §10.8 covers parameters with generic associated representation, bounded ones explicitly | accurate |
| `griess_conjugacy` (headline, unchanged) | Γ trivial; Γ = ℤ/2 onto an involution | Trivial: g = 1. Involution on v: eigenvalues (−1)⁴, 1³, trace −1; one G₂(ℂ)-class of involutions | equal octonion characters force conjugacy | consistent |
| `spin7_not_acceptable` (headline, unchanged) | CG Example 1: Γ = μ₄×μ₄, η = b² | r = a ⊕ ab² ⊕ b ⊕ ba². ηr = ab² ⊕ a ⊕ b⁻¹ ⊕ a²b⁻¹. b⁻¹ ∉ r and a⁻¹ ∉ r, so ηr ≇ r, r∨ | CG lines 489–502: element-conjugate on ker a², ker b², ker (ab)² | holds |
| `spin7_not_acceptable_weilGroup` (headline, unchanged) | η quadratic, central values ±1 | η(w)² = 1 and η(w) ∈ Z(Spin₇(ℂ)) = {±1}. r has finite image and open kernel | CG Proposition 8.3 (line 1232): finite-image unacceptable morphisms of W_F | consistent |

Downstream use: §3.13 (uniqueness of L), 4 clauses. A tempered π has a bounded parameter: §3.6. γ(π × τ) = γ((v ∘ L(π)) ⊗ rec τ) for all τ: §3.12. A bounded 7-dimensional W–D representation is determined by its twisted γ-factors: AutomorphicLFunctionsAndLocalFactorsPartII §10.8. GL₇-conjugacy gives G₂-conjugacy: §0.4 with §0.0.

Downstream use: §1.6 at a real place, 3 clauses. Isolation in the unitary dual: AutomorphicFormsOnReductiveGroups §2.21. A ψ-generic member with infinitesimal character Λ: §2.21. Its use inside the isolated-summand theorem for G(k_S) with real factors: SmoothRepresentationsOfLocalGroupsPartII §§1.8–1.10, stated for second-countable locally compact groups, with its finite-product Fell-dual contract.

- Source locators checked against GS at their printed pages (file page = printed page for this article): 10 places. Proposition 4.1(i)–(ii), p. 18. Proposition 5.1, p. 20. Lemma 8.3, pp. 24–25. Proposition 10.7, p. 29. Lemma 12.5 and proof, pp. 37–38. Theorem 12.6 and proof, pp. 38–39. Theorem 12.7(ii), p. 39. Main Theorem (x), p. 4. §3.4, p. 13. Also CG Example 1 and Proposition 8.3.
- Supplier sections opened at this head:
  - MetaplecticAutomorphicForms §§3.45a, 3.45b (README lines 1133–1158);
  - AutomorphicFormsOnReductiveGroups §§2.4, 2.17, 2.18, 2.21 (lines 396, 582–616);
  - AutomorphicLFunctionsAndLocalFactorsPartII §10.8 (line 1747);
  - SmoothRepresentationsOfLocalGroupsPartII §§0.6, 1.7–1.10 and its finite-product Fell-dual contract.

  No other open head defines §§2.18, 2.21, 3.45a, 3.45b or 10.8 in these three suppliers.
- The README no longer contains any of the five closed slugs. 24 contracts remain, each with its slug in the board's `design/plan.json`. That plan still lists the five closed slugs as well. This is board bookkeeping, not this folder's text.
- Previous review (r6 at another pull request's head) left no finding open. Its deferred D01 and D02 (plan slugs missing for README contracts) are now repaired: the plan carries every slug the README declares.
- The README as a record: 11 layers, no layer, heading, item or Check removed or retitled. `Suggested.lean` is unchanged. Its six elaborated signatures agree with the README statements.
- Automatic checks: every check passes. Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean`: three `declaration uses sorry` warnings (lines 124, 143, 158), no error. Nothing is changed outside the folders that are this pull request's own.
- Overlaps: #4628 and #4629 carry identical text for this README and change base lines 302, 742 and 953, which are also changed here (C01). No open pull request drops an id this README cites.
- The seeded sample: only §2.3 lies in changed text. The other fourteen sampled targets are untouched by the change and were not re-checked.

Overlap check: read ExceptionalThetaCorrespondencesForG2, AutomorphicLFunctionsAndLocalFactorsPartII (on main and at the open heads #2772, #4186, #4189, #4349, #4355) and ModularityAndLanglandsExtensions. Two objects are shared:
- The real unitarity bound for very regular integral infinitesimal characters is owned by AutomorphicFormsOnReductiveGroups §2.18. ExceptionalThetaCorrespondencesForG2 §10.7 now cites the same section.
- The generic local converse theorem for GL_n is owned by AutomorphicLFunctionsAndLocalFactorsPartII §10.8.

Nothing else is shared.

Source independence: changed passages only. 9 passages were compared with 1 source: the §1.6 real-place paragraph, the routes of §§2.3, 2.5, 5.2, 6.4, 8.1 and 10.3, and the contract bullets for §§3.45a–b, 2.18, 2.21 and 10.8. They were set against GS lines 176, 587–590, 755, 771–773, 839–849, 1030–1040, 1577–1578 and 1614–1628. No wording is shared beyond standard terms; the longest common run is four words ("the Steinberg representation of"). The largest share is GS, 93 of 138 locators by a pattern count. No layer was added, removed or reordered, so the contents comparison with GS stands: independent.

Research link: the roadmap formalizes the local Langlands correspondence for G₂ of Gan–Savin (2023) and its gamma-factor characterization (Gan–Savin 2023). It rests on the exceptional theta correspondences of Gan–Savin (2021), Chenevier–Gan's unacceptability of Spin₇ (2023), Kret–Shin (2023) and Harris–Khare–Thorne (2019). Basis: the README summary and sources GS, GF, HD, CG, KS and HKT.

## Not verifiable

- None for the changed passages. Griess (Theorem 1) and SpV are recorded as uncertified; only untouched text cites them.

## Source issues

- none

## For the human reviewers

- none
