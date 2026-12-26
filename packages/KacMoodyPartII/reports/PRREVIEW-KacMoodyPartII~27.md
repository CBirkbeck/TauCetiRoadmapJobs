# Review of KacMoodyPartII (pull request #8000 at 5145ba6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `b9dd876`. I recomputed every changed statement of 1.1 and 1.5 (the non-example, the classification clause for characteristic two, the clause on `K_y` for `y` in the `ℤ`-span of the `dᵢhᵢ` with its characteristic-two counterexample, the uniqueness bullet and the adjoint `A₁` Check), read Kashiwara 1993 §1.3 for the definition of integrability, resolved the cited QuantumEnvelopingAlgebras sections and the consumer on main, and elaborated `Suggested.lean`. The previous review's finding and its small correction are both repaired, and the new clauses are true. Accepted: no findings, one small correction about untouched text and no format note; one item is left for the human reviewers (Kashiwara's Banff text could not be reread this round).

## C01 — Untouched text: README, the *Needs:* line of 1.1 (line 277) lists two QuantumEnvelopingAlgebras sections without a section sign

The line reads "QuantumEnvelopingAlgebras 1.1, 2.3 (category `O(U)`)". This roadmap has sections 1.1 and 2.3 of its own, so the repository's tools can read the listed ids as this roadmap's and lose the supplier edge (or make 1.1 need itself). The form that is read correctly is `QuantumEnvelopingAlgebras §§1.1 and 2.3`; the same holds for "QuantumEnvelopingAlgebras 2.3" on the *Needs:* line of 1.5 (line 403), which would read `QuantumEnvelopingAlgebras §2.3`. This pull request did not write either line; they are for a separate pull request.

## Verified sound

Earlier remarks. R01 of the previous review (the non-example of 1.1 called the module integrable in Kashiwara's sense): repaired. Lines 292–295 now read "has `Eᵢ` and `Fᵢ` acting locally nilpotently but is not of type 1. So it is neither integrable nor in `O_int`", which agrees with Kashiwara 1993 (1.3.1)–(1.3.2) (Kashiwara1993 lines 92–95) and with `IsIntegrable` in `Suggested.lean`. C01 of the previous review (the adjoint `A₁` Check of 1.5 assumed characteristic different from two silently): repaired, line 414 now says "in characteristic different from two".

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 non-example (changed) | `Y = ℤh`, `σ(h) = −1`, `k = ℚ(q)`; `k = 𝔽₂(q)` | char 0: `[E,F] = 0 = (σ − σ⁻¹)/(q − q⁻¹)`, a module; `−1 = qⁿ` gives `q^(2n) = 1`, `n = 0`, `−1 = 1`: not type 1. Char 2: `K ↦ 1`, trivial module, excluded by the hypothesis | holds | none |
| 1.1 "neither integrable nor in `O_int`" (changed) | Kashiwara 1993 (1.3.1), (1.3.2); `IsIntegrable` | (1.3.1) fails (no weight in `X`), (1.3.2) holds (dimension 1); `IsIntegrable` begins with `IsTypeOneWeightModule` | holds | none |
| 1.5 `K_y` automatic for `y ∈ ℤ`-span of `dᵢhᵢ`, char ≠ 2 (changed) | rank-one `U_(qᵢ)`, finite-dimensional `M`, `F^r = 0` | `Kᵢ` is killed by a product of factors `Kᵢ² − qᵢ^(2a)`, distinct `a`; roots `±qᵢ^a`, pairwise distinct when `1 ≠ −1`; products of commuting diagonalizable `Kᵢ^(nᵢ)` stay diagonalizable, eigenvalues in `±q^ℤ` | holds | none |
| 1.5 the same clause over `ℚ`-combinations (why `ℤ`-span) | adjoint `A₁`, `Y = ℤϖ`, `h = 2ϖ`, `k ∋ √−1` | `K_ϖ ↦ i`, `K_h ↦ −1`, `E, F ↦ 0`: `K_h − K_h⁻¹ = 0`, a module; `i = ±qⁿ` gives `q^(4n) = 1`, `n = 0`, `i = ±1`: false | `ℤ`-span needed; head says `ℤ`-span | none |
| 1.5 char-2 counterexample (added) | `k = 𝔽₂(q)`, `u = 1 + N`, `N² = 0`, `N ≠ 0` | `u² = 1 + 2N = 1`, so `u = u⁻¹`, `K_h − K_h⁻¹ = 0 = [E,F]`; `KEK⁻¹ = q²E` is `0 = 0`; `u` has the single eigenvalue `1` and is not `1`: not diagonalizable | holds | none |
| 1.5 classification, char 2 with `σ = 1` only (changed) | `k = 𝔽₂(q)`, eigenvalues in `±q^ℤ = q^ℤ` | eigencharacter `y ↦ q^(n(y))`, `n` additive, `n = ⟨λ,·⟩` by the perfect pairing: type 1, so 1.3 applies; `k_σ ⊗ V(λ) = V(λ)` for every `σ` | holds; listing all `σ` would repeat modules | none |
| 1.5 weight unique, sign unique outside char 2 (changed) | `σq^⟨λ,·⟩ = σ'q^⟨λ',·⟩`; `Y = ℤ`, `𝔽₂(q)`, `σ(1) = −1` | squaring: `q^(2⟨λ−λ',y⟩) = 1`, so `λ = λ'`; then `σ(y) = σ'(y)` in `k`, equal as signs iff `1 ≠ −1`. Char 2: `(0, σ)` and `(0, 1)` both give the character `1` | holds as stated | none |
| 1.5 Check, adjoint `A₁` (changed) | char 0, `σ(ϖ) = −1` | `σ(h) = σ(ϖ)² = 1`; `K_h` acts as on `V(λ)`, `K_ϖ` by `−q^⟨μ,ϖ⟩ ≠ q^⟨μ,ϖ⟩` | holds with the new hypothesis | none |
| 1.5 Casimir `Ω^σ` (affected) | `σ = 1`; char 2 | `τ_σ = id`, `Ω^σ = Ω`, scalar `q^(f_C(λ))` by QuantumEnvelopingAlgebras §2.3 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumEnvelopingAlgebras §1.1 | yes, on main ("The presentation") | yes: the relations `K_yEᵢK_(−y) = q^⟨αᵢ,y⟩Eᵢ`, `[Eᵢ,Fⱼ] = δᵢⱼ(Kᵢ − Kᵢ⁻¹)/(qᵢ − qᵢ⁻¹)`, against which both example modules were checked | none |
| 1.1 | QuantumEnvelopingAlgebras §2.3 | yes, on main | yes: the category `O(U)` over every `(k, q)` of its Conventions | none |
| 1.5 | QuantumEnvelopingAlgebras §2.3 | yes, on main | yes: the quantum Casimir acts by `q^(f_C(λ))` on highest-weight modules, for every `(k, q)` | none |

- Filed text: none found.
- Source locators checked against the text: 2, Kashiwara 1993 §1.3 ((1.3.1), (1.3.2)) and Proposition 4.1.2 with (4.1.2). The Banff locators of 1.1 and 1.5 are untouched by the change and were not reread (below).
- Declarations opened: `IsTypeOneWeightModule`, `IsIntegrable`, `InOint` in `TauCetiRoadmap/KacMoodyPartII/Suggested.lean`; the change touches no Lean declaration.
- Cross-roadmap citations resolved: QuantumEnvelopingAlgebras Conventions and §§1.1, 2.3 on main; the consumer QuantumGroupsAtRootsOfUnity §§3.1–3.2 and its contract (S) on main, which use only complete reducibility and `SimpleClasses ≃ X⁺`, unchanged by the change.
- Automatic checks: all passed at this head, the supplier-gap check included. Dependency check: `depcheck: 162 roadmaps, 853 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b9dd876d85e1`. No change outside the folder except the pull request's own fingerprint record.
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings, no error and no other warning.
- Fingerprints: 1.1 and 1.5 are recorded `editorial` and read as `editorial`. Right: each edit restricts a clause to the characteristic in which it was provable (or, in characteristic two, to the one sign that exists in `k`), so a proof of the earlier text in its provable reading proves the new one; the added counterexample is a two-line verification and no target.
- Title and description read against the head: no sentence contradicted. Downstream use: QuantumGroupsAtRootsOfUnity §3.2, 3 clauses: finite-dimensional type-1 modules semisimple → KacMoodyPartII 1.3; signed modules → 1.5; simple classes ↔ `X⁺` → 1.2 and the weight uniqueness of 1.5.

Overlap check: read QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity and KLRAlgebras on main; signed modules and their classification are owned by KacMoodyPartII 1.5 and only cited by QuantumGroupsAtRootsOfUnity; nothing else is shared with the changed text. The four other open revisions of this folder merge cleanly with this head.

Source independence: changed passages only; 3 passages (the 1.1 non-example, the 1.5 clause on `K_y` with its counterexample, the 1.5 uniqueness bullet) compared with 1 source (Kashiwara 1993 §1.3), none shared beyond formulas; largest share Banff, whose text could not be read this round; arrangement not compared, since no layer is added, removed or reordered.

Research link: the headline targets are Kashiwara's crystal and global bases (Kashiwara 1991, 1993) and Lusztig's canonical bases, with Bao–Wang 2016 for tensor products. They are consumed by QuantumGroupsAtRootsOfUnity and by the KLR categorification of `f_A` (KLRAlgebras). This rests on the README's Summary.

Scope: mainstream mathematics — Kashiwara, Duke Math. J. 63 (1991) and 69 (1993), verified on the first pages of the cached author-page scans; Banff, CMS Conf. Proc. 16 (1995), read as the author's preprint. The change adds no section, target or source.

## Not verifiable

- Kashiwara's Banff text (§1.4, Theorem 1.1, Remarks 1.3 and 2.2, cited in 1.1 and 1.5): the copy fetched from the author's page has no usable text layer and could not be rendered here, so these locators were not reread. They stand in sentences the change keeps from `main`; the new clauses cite no source and were checked by computation.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Not tested: Banff (Kashiwara, *On crystal bases*), the source with the largest share of the README's locators, could not be read this round; the wording of the three changed passages was not compared with it.
