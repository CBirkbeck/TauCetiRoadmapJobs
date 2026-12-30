# Review of OperatorKTheory (pull request #10264 at b1b3bea)
**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed in section 7.8 since `aa2344a`. The one finding of the previous review is repaired: 7.8 now rests on Blackadar 17.8.5, Proposition 18.9.1(c) and Theorem 20.3.1, read at their locators, and the exterior product now composes through the left-handed map σ'_B. No finding remains; there is one small correction and one format note, neither blocking, and nothing is left for a human to decide.

## C01 — Naturality of σ_B in the algebra B is Blackadar's Proposition 17.8.6, not 17.8.5

In the first bullet of 7.8 (line 1790), "natural in A, D and B (Blackadar, 17.8.5, p. 159)". At 17.8.5 Blackadar states naturality of τ_D in the two variables of `KK(A, B)` only (`Blackadar1998` line 6979); for a homomorphism `h : B → B′` of the tensored algebra the statement is `(1 ⊗̂ h)_* ∘ σ_B = (1 ⊗̂ h)^* ∘ σ_(B′)` in `KK(A ⊗̂ B, D ⊗̂ B′)`, which is Proposition 17.8.6, p. 160 (line 6987), proved there by a homotopy and not on cycles. A reader who looks for naturality in B at 17.8.5 finds only the warning that it needs care. Adding "and Proposition 17.8.6, p. 160, for B" to the parenthesis, with the displayed identity if wished, settles it.

## N01 — The description opens with a command-line hint that is not about the change

The pull request's description begins with five lines of a tool's hint ("hint: if you need to wait for this pull request …") before the summary block; they would be better removed.

## Previous findings

- R01 — repaired: "the map τ_B of Blackadar, 17.8.5, p. 159 … the case D = ℂ of the pairing ⊗_D of Blackadar, Theorem 20.3.1, p. 208"; the Kasparov locator stays beside it and HigsonKasparov §11.3 now gives it. Graded commutativity was dropped.
- C01 (previous) — repaired: "Define σ'_B : KK_G(A, D) → KK_G(B ⊗̂ A, B ⊗̂ D) on cycles by (B ⊗̂ E, 1 ⊗̂ φ, 1 ⊗̂ F)", and `x ⊠ y = σ_(A₂)(x) ⊗_(B₁ ⊗̂ A₂) σ'_(B₁)(y)`.
- N01 (previous) — repaired: "*Needs:* §§5.1, 5.4, 6.2 and 7.1; HilbertModules §3.3."

## Verified sound

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.8 | HilbertModules §3.3 | yes, on `main` (README line 497, "External tensor products and coefficient quotients") | yes: the external tensor product of Hilbert modules over the spatial tensor product | the grading is this roadmap's 5.1, now cited |

Adversarial table (statements the diff changes):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| exterior product formula | types of the two factors | `σ_(A₂)(x) ∈ KK_G(A₁⊗̂A₂, B₁⊗̂A₂)`; `σ'_(B₁)(y) ∈ KK_G(B₁⊗̂A₂, B₁⊗̂B₂)`; product in `KK_G(A₁⊗̂A₂, B₁⊗̂B₂)` | composes; equals Blackadar 18.9 with D = ℂ, E = B₁⊗̂A₂ | none |
| σ'_B is σ_B conjugated by the flips | Σ(e⊗b) = (−1)^(∂e∂b) b⊗e, homogeneous e, b, a, b′ | `Σ(F⊗̂1)Σ⁻¹(b⊗e) = (−1)^(∂b) b⊗Fe = (1⊗̂F)(b⊗e)`; left action: both sides `(−1)^(∂a∂b′+∂a∂b) b′b⊗φ(a)e` | holds, signs agree | none |
| σ_B ∘ σ_C = σ_(C⊗̂B) | cycle level | `(E⊗̂C)⊗̂B` against `E⊗̂(C⊗̂B)`; targets `KK_G(A⊗̂C⊗̂B, D⊗̂C⊗̂B)` both sides | holds | none |
| σ_B(x ⊗_D y) = σ_B(x) ⊗ σ_B(y) | Blackadar 18.9.1(c) with B₁ = A₂ = ℂ, D₁ = B; x = [f], y = [g] | source: `τ_(D₁)(x⊗_D y) = τ_(D₁)(x) ⊗_(D⊗̂D₁) τ_(D₁)(y)`; homomorphisms: `[(g∘f)⊗id]` both sides | holds, locator supports it | none |
| unit 1 ∈ KK_G(ℂ, ℂ) | x = 1 and y = 1 | `1 ⊠ y = 1_(A₂) ⊗_(A₂) σ'_ℂ(y) = y`; `x ⊠ 1 = σ_ℂ(x) ⊗_(B₁) 1_(B₁) = x` | holds | none |
| naturality in A, D, B | h : B → B′ | in A, D on cycles (17.8.5); in B the identity `(1⊗̂h)_*σ_B = (1⊗̂h)^*σ_(B′)`, Proposition 17.8.6 | holds; locator incomplete | C01 |
| commutes with restriction | ρ : H → G, product cycle `(E₁⊗_D E₂, F)` | connection and positivity conditions do not involve the group; `(hFh⁻¹−F)φ(a)` compact for h = ρ(h) | holds: same modules and operators | none |
| commutes with degree shifts | i = 1, `KK_G(A, D⊗̂Cl₁)` | σ_B lands in `KK_G(A⊗̂B, D⊗̂Cl₁⊗̂B)`, the flip gives `D⊗̂B⊗̂Cl₁`; σ'_B lands in `B⊗̂D⊗̂Cl₁` with no flip | holds | none |
| use by HigsonKasparov §11.7 | b ⊗ d = 1 | `σ_B(b) ⊗ σ_B(d) = σ_B(b ⊗ d) = σ_B(1) = 1_B`: the second bullet and `σ_B(1_A) = 1_(A⊗̂B)` | provided | none |

The rows for the untouched statements of 7.8 (σ_B a cycle map, σ_ℂ = id, the two Checks) stand as in the previous review, of `aa2344a`.

- Source locators checked against the text: 4, all in Blackadar (17.8.5, pp. 159–160, line 6973; the definition of 18.9 and Proposition 18.9.1(c), p. 180, lines 7895–7914; Theorem 20.3.1, p. 208, line 9120; Proposition 17.8.6, p. 160, for C01); printed pages read from the running heads. The seeded sample falls outside the changed passage.
- Library declarations opened: none; the change adds no Lean declaration and no library name; `Suggested.lean` is unchanged since `aa2344a`.
- Cross-roadmap citations resolved: 1 (HilbertModules §3.3 on `main`); own sections 5.1, 5.4, 6.2 and 7.1 read; HigsonKasparov's uses of 7.8 (its §§10.1, 11.3, 11.6, 11.7) read against the new text: none relies on the dropped graded commutativity.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 169 roadmaps, 1167 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9c8f9799ade2 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `TauCetiRoadmap/OperatorKTheory/Suggested.lean`: three `sorry` warnings and nothing else.
- Pull request's text: the paragraph on this folder (§7.8 at the end of K7; Blackadar 17.8.5, Proposition 18.9.1 and Theorem 20.3.1 with Kasparov, Theorem 2.14; cited from HigsonKasparov §§10.1, 11.3, 11.6 and 11.7; no fingerprint changed) agrees with the head; nothing outside the two folders changes. No unit of this folder changes fingerprint; `metadata.toml` unchanged (`math.OA`, `core = true`).
- Filed text: none found.

Overlap check: read CStarClassification, CStarAlgebras, OperatorAlgebraDynamics; nothing shared (unchanged since the previous review; the other open pull request that changes this roadmap merges cleanly with this one).

Source independence: changed passages only: 4 passages of 7.8 compared with 1 source (Blackadar 17.8.5, 18.9, 18.9.1, 20.3.1), none shared beyond the formulas and the words "bilinear", "associative", "functorial"; Kasparov 1988 could not be read; arrangement not compared (no layer added, removed or reordered).

Research link: the README builds K-theory, KK and E-theory of C*-algebras up to the Pimsner–Voiculescu, Cuntz, Brown–Douglas–Fillmore and universal coefficient theorems (README sources: Blackadar 1998, Cuntz 1981, Pimsner–Voiculescu 1982); 7.8 is used by HigsonKasparov for K-amenability and Baum–Connes for a-T-menable groups (Higson–Kasparov 2001, per that README).

Scope: mainstream mathematics — the added section is the case D = ℂ of the equivariant intersection product, stated in Blackadar, K-Theory for Operator Algebras, 2nd ed., MSRI Publications 5, Cambridge University Press 1998, Theorem 20.3.1 (read), and attributed to Kasparov, Invent. Math. 91 (1988) (Springer DOI prefix; text and venue page not read); authors unrelated to the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Kasparov, Invent. Math. 91 (1988), Theorem 2.14, p. 159 (cited in 7.8 beside Blackadar, Theorem 20.3.1): behind a paywall, no legal open copy found, so its number and page were not compared. The statements of 7.8 no longer depend on it.

## Source issues

- none

## For the human reviewers

- none
