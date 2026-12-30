# Review of OperatorKTheory (pull request #10264 at aa2344a)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 15 changed lines since `9c8f979`. The change is the new section 7.8 (σ_B and the exterior product of equivariant Kasparov classes), added at the end of K7 for HigsonKasparov; its statements were recomputed on degenerate instances and read against Blackadar 17.8.5, 18.9 and 20.3, and they hold. One finding: the section's only source is a locator in Kasparov's 1988 paper that neither README gives and that could not be read, while the README's own source states the pairing at a locator 7.1 already uses. There is one small correction and one format note, and nothing is left for a human to decide.

## R01 (P2) — Section 7.8 rests on a locator that neither this README nor HigsonKasparov's gives, and that could not be read

A section added to a roadmap on `main` for a consumer is sourced by a locator the two READMEs already give, or derived from the sections its *Needs:* line cites; otherwise nobody has checked what the new statements rest on. Section 7.8 (line 1788) cites only "Kasparov, *Equivariant KK-theory and the Novikov conjecture*, Invent. Math. 91 (1988), Theorem 2.14, p. 159". This README's References have no entry for that paper, and HigsonKasparov's README cites it only at Definition 2.19 and Propositions 2.20 and 2.21, never at Theorem 2.14. The paper is behind a paywall, so the theorem number, the page and the list of properties in the four bullets could not be compared with it.

The same pairing is in the source this README already uses: Blackadar, Theorem 20.3.1, the locator 7.1 gives for the equivariant product, states the bilinear, associative, functorial pairing `KK_G(A₁, B₁ ⊗̂ D) × KK_G(D ⊗̂ A₂, B₂) → KK_G(A₁ ⊗̂ A₂, B₁ ⊗̂ B₂)`, of which 7.8 is the case D = ℂ (`Blackadar1998` line 9120); the map on cycles `(E, φ, F) ↦ (E ⊗̂ D, φ ⊗̂ 1, F ⊗̂ 1)` and the rule `τ(x ⊗ y) = τ(x) ⊗ τ(y)` are its 17.8.5 and Proposition 18.9.1(c) (lines 6973 and 7912). The smallest change: cite Blackadar, Theorem 20.3.1 at the definition (with 17.8.5 and Proposition 18.9.1 for σ_B and its product rule). The Kasparov locator can stay beside it once HigsonKasparov's README gives it as well. The two properties I did not find in Blackadar at those places, commutativity after the flips and compatibility with restriction, then need either that locator or a one-line route from 7.1.

## C01 — The formula for the exterior product does not compose as written

In 7.8 (line 1788), `x ⊠ y = σ_(A₂)(x) ⊗_(B₁ ⊗̂ A₂) σ_(B₁)(y)`. With σ defined in the same sentence as tensoring on the right, `σ_(A₂)(x) ∈ KK_G(A₁ ⊗̂ A₂, B₁ ⊗̂ A₂)` but `σ_(B₁)(y) ∈ KK_G(A₂ ⊗̂ B₁, B₂ ⊗̂ B₁)`: the middle algebra is `A₂ ⊗̂ B₁`, not `B₁ ⊗̂ A₂`, and the target is `B₂ ⊗̂ B₁`, not the stated `B₁ ⊗̂ B₂`. The second factor is meant to be B₁ tensored on the left, `1_(B₁) ⊠ y`. For graded algebras the two differ by the flip `a ⊗ b ↦ (−1)^(∂a·∂b) b ⊗ a`, which is the isomorphism the third bullet's "graded commutative after the flip isomorphisms" refers to, so an implementer has to know which is meant. Say that the second factor is σ_(B₁)(y) conjugated by the flips `B₁ ⊗̂ A₂ ≅ A₂ ⊗̂ B₁` and `B₂ ⊗̂ B₁ ≅ B₁ ⊗̂ B₂`, or define the left-handed map on cycles by `(B₁ ⊗̂ E, id ⊗̂ φ, 1 ⊗̂ F)`.

## N01 — The *Needs:* line of 7.8 omits two sections its text uses

The last bullet uses "the degree shifts of §5.4", and the graded tensor products of algebras and modules are those of 5.1 (HilbertModules §3.3 is the ungraded external product). Both are reached through 6.2, so no order changes; listing `§§5.1, 5.4, 6.2 and 7.1` would match what the text uses.

## Verified sound

Earlier findings: the previous review (of this folder in another pull request) had none, so nothing was to be repaired.

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.8 | HilbertModules §3.3 | yes, on `main` (README line 497) | yes: the external spatial tensor product `E ⊗ E′` over `B ⊗min B′` with the product inner product and compatibility with module-compact operators | ungraded; the grading is this roadmap's 5.1 (N01) |

Adversarial table (statements of 7.8):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| σ_B on cycles is a cycle map | general `(E, φ, F)`, b ∈ B | `((F²−1)φ(a)) ⊗ b ∈ K(E) ⊗ B = K(E ⊗̂ B)`; graded commutator `[F ⊗̂ 1, φ(a) ⊗̂ b] = [F, φ(a)] ⊗̂ b`; `(gFg⁻¹−F)φ(a) ⊗ b` compact | holds | none |
| σ_ℂ = id, σ_B(1_A) = 1_(A ⊗̂ B) | B = ℂ; x = `(A, id, 0)` | `E ⊗̂ ℂ = E`; `(A ⊗̂ B, id, 0)` is the identity cycle of 5.4 | holds | none |
| σ_B ∘ σ_C = σ_(C ⊗̂ B) | cycle level | left `(E ⊗̂ C) ⊗̂ B`, right `E ⊗̂ (C ⊗̂ B)`: equal after associativity | holds | none |
| σ_B(x ⊗_D y) = σ_B(x) ⊗ σ_B(y) | x = [f], y = [g] homomorphisms | left `[(g∘f) ⊗ id]`, right `[f ⊗ id] ⊗ [g ⊗ id] = [(g ⊗ id)∘(f ⊗ id)]` | holds; Blackadar 18.9.1(c) without group | none |
| exterior product formula | types of the two factors | first in `KK_G(A₁⊗̂A₂, B₁⊗̂A₂)`; second as written in `KK_G(A₂⊗̂B₁, B₂⊗̂B₁)`, needed `KK_G(B₁⊗̂A₂, B₁⊗̂B₂)` | holds after the flips | C01 |
| unital for 1 ∈ KK_G(ℂ, ℂ) | x = 1 | `σ_(A₂)(1) = 1_(A₂)`; `1 ⊠ y = 1_(A₂) ⊗_(A₂) y = y` | holds | none |
| commutative after flips, degree 0 | compact G, x = [V], y = [W] in R(G) | `[V ⊗ W]` and `[W ⊗ V]`, equal under the flip; agrees with Blackadar 20.4.3 | holds | none |
| Check: trivial G | y = 1_B | `x ⊠ 1_B = σ_B(x) ⊗ 1_(D ⊗̂ B) = σ_B(x)` | holds | none |
| Check: σ_B([V]) for compact G | V finite-dimensional; V = ℂ; V = L²(G), G infinite | `K(V ⊗ B) = End(V) ⊗ B ∋ 1 ⊗ b`, so F = 0 gives a cycle; V = ℂ gives `(B, id, 0) = 1_B`; for L²(G), `1 ⊗ b` is not compact | holds; "finite-dimensional" is needed and stated | none |
| hypotheses for the products | A, D, B separable | 6.2 and 7.1 ask separable sources and middle algebras; `A ⊗̂ B`, `D ⊗̂ B` separable | in scope | none |

- Source locators checked against the text: 3 (Blackadar 17.8.5, Proposition 18.9.1 with the definition before it, Theorem 20.3.1); 1 not readable (below).
- Library declarations opened: none needed; the change adds no Lean declaration and no library name. The pinned Tau Ceti has no equivariant Kasparov theory (search for `KK_G`, `KasparovCycle` in the pinned sources: no file).
- Cross-roadmap citations resolved: 1 (HilbertModules §3.3 on `main`); own sections 5.1, 5.4, 6.2, 7.1 read.
- Placement: 7.8 follows 7.7, the last unit of K7, before `### Examples`; `7.8` occurs nowhere else in the README; no existing line changed; no record line on the new section; `metadata.toml` unchanged (`math.OA`, `core = true`).
- Duplication: 6.2 states the external product without group and 7.1 only the composition product; no roadmap on `main` and no open roadmap other than HigsonKasparov mentions equivariant Kasparov groups.
- Automatic checks: all pass. Dependency check: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9c8f9799ade2 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `TauCetiRoadmap/OperatorKTheory/Suggested.lean`: three `sorry` warnings and nothing else; the file is unchanged.
- Pull request's text: the paragraph on this folder (§7.8 at the end of K7, cited from HigsonKasparov §§10.1, 11.3, 11.6 and 11.7, nothing else changed, no fingerprint changed) agrees with the head.
- Filed text: none found.

Overlap check: read CStarClassification, CStarAlgebras, OperatorAlgebraDynamics; nothing shared (CStarClassification consumes this roadmap's KK without group; none states an equivariant product). The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only: 3 passages of 7.8 compared with 1 source (Blackadar 17.8.5, 18.9, 20.3), none shared beyond the formulas; Kasparov 1988 could not be read; arrangement not compared (no layer added, removed or reordered).

Research link: the README builds K-theory, KK and E-theory of C*-algebras up to the Pimsner–Voiculescu, Cuntz, Brown–Douglas–Fillmore and universal coefficient theorems (README sources: Blackadar 1998, Cuntz 1981, Pimsner–Voiculescu 1982); 7.8 is used by HigsonKasparov for K-amenability and Baum–Connes for a-T-menable groups (Higson–Kasparov 2001, per that README).

Scope: mainstream mathematics — the added section is the case D = ℂ of the equivariant intersection product, stated in Blackadar, K-Theory for Operator Algebras, 2nd ed., MSRI Publications 5, Cambridge University Press 1998, Theorem 20.3.1 (read), and attributed to Kasparov, Invent. Math. 91 (1988) (Springer DOI prefix; text and venue page not read); authors unrelated to the pull request's author.

## Not verifiable

- Kasparov, Invent. Math. 91 (1988), Theorem 2.14, p. 159 (cited in 7.8): its DOI belongs to a paywalled publisher and the sources service found no legal open copy, so the number, the page and the properties attributed to it were not compared.

## Source issues

- none

## For the human reviewers

- none
