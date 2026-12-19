# Review of QuadraticFormInvariantsPartII (pull request #7211 at fd86bec)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 56 changed lines since `f50dae0`. Accepted: no finding remains. The previous review's finding is repaired: 3.4 now cites `NormResidueIsomorphism` §0.5 for the field isomorphisms `Kₙᴹ(F)/2 ≅ Hⁿ(F, ℤ/2(n))` and says how they extend to `kₙ ≅ ℋⁿ(ℤ/2(n))`, with Morel's Lemma A.2, Corollary A.6 and Theorem A.7 at the pages given; I read each cited section of NormResidueIsomorphism and KTheoryFiniteLocalFields at this head and each Morel locator in the text, ran the dependency and section checks, and elaborated `Suggested.lean`. There are two small corrections, both in untouched text and for a separate pull request, and no format note. Nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean` module docstring, the item on Milnor's original form: Milnor K-theory of a field is at the pins, and that headline is statable

The docstring says that `Kₙᴹ(F)/2 ≅ Iⁿ/Iⁿ⁺¹` is not statable because Milnor K-theory of a field is not at the pins (line 47). The pinned Tau Ceti has `TauCeti.MilnorK`, `TauCeti.MilnorK.symbol`, `TauCeti.MilnorK.degree` and `TauCeti.MilnorK.symbol_mem_degree` in `TauCeti/RingTheory/MilnorK/Basic.lean`, and README 3.5 itself now cites a supplier section (`NormResidueIsomorphism` §0.5) whose *Needs* line names `TauCeti.MilnorK`. Either state the isomorphism `degree K (n + 1) ⧸ 2 ≃+ Iⁿ⁺¹/Iⁿ⁺²` sending a symbol to the Pfister class beside `exists_addEquiv_quotient_fundamentalIdeal_pow`, or correct the docstring. This is for a separate pull request.

## C02 — Untouched text: README §3.3 keeps the inherited supplier gap `gap:rost-cycle-modules`

The *Needs* line of 3.3 (lines 943–944) and the contract sentence "What MotivesAndAlgebraicCycles must provide" (line 2090) ask MotivesAndAlgebraicCycles for Rost's cycle modules over a perfect field, their Gersten resolution, homotopy invariance and contraction, and the cycle-module form of the unramified mod-two Milnor sheaf. MotivesAndAlgebraicCycles does not state them at this head (no section of its README mentions cycle modules). The change makes this slightly more visible, since the new sentence of 3.4 uses that `kₙ` is strictly `𝔸¹`-invariant, which is 3.3's output from that input. The repair is to state the cycle-module package in MotivesAndAlgebraicCycles as a new section at the end of its Layer 0, after §0.5b, and cite that section from 3.3; or to state it in this roadmap if it is special to it. This is for a separate pull request.

## Verified sound

Previous review's remarks at this head:

- R01 (3.4 cited no section for `kₙ ≅ ℋⁿ(ℤ/2(n))`): repaired. The *Needs* line of 3.4 now reads "`NormResidueIsomorphism` §0.5 for `Kₙᴹ(F)/2 ≅ Hⁿ(F, ℤ/2(n))` and its compatibility with products and residues", and the route says how the field isomorphisms become an isomorphism of sheaves. §0.5 is listed in the Layer 3 Dependencies, the scope list and the contract.
- C01 (contract gave §7.4's quasi-isomorphism over every field): repaired. The contract now reads "over a perfect field in which `m` is invertible, the quasi-isomorphism … ; over every field in which `m` is invertible, the isomorphisms `H^p(X, ℤ/m(i)) ≅ H^p_ét(X, μ_m^{⊗i})` for `p ≤ i`".
- C02 (description credited this roadmap with SeveriBrauer citations): repaired. The description has a bullet for this roadmap alone; each of its clauses matches the head.
- C03, C04 (untouched text): not repaired, and not asked of this pull request; C01 and C02 above.
- N01 (label `motivicToK`): repaired; the label no longer occurs in the README.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.4 route: field isomorphisms extend to `kₙ ≅ ℋⁿ(ℤ/2(n))` | `n = 0`; `n = 1`; `n = 2`, `F = 𝔽₃`; a valuation `v` with units `u₁, u₂` | `n = 0`: `ℤ/2` both sides. `n = 1`: `ℤ(1) ≃ 𝔾_m[−1]`, so `F×/F×²` both sides. `𝔽₃`: `K₂ᴹ = 0 = H^{2,2}`. `ρ_v(Φ{u₁,u₂}) = Φ{ū₁,ū₂}` by multiplicativity | Agrees with Morel pp. 96–99; needs perfect `k`, which 3.4 assumes | none |
| 3.4 *Needs* §0.5 vs NRI §0.5 | products; residues at a geometric valuation of `F/k`, `k` perfect | §0.5: graded-ring isomorphism; `Kₙᴹ/m ≅ H^{n,n}(−, ℤ/m)` for every `m`; residue for valuations from a smooth curve. `𝒪_v ⊃ k(t₁,…,t_{d−1})`, so `v` comes from a curve over that field, smooth at `v` | Covers the use | none |
| "isomorphism because both strictly `𝔸¹`-invariant and bijective on fields" | `n = 1`: `𝔾_m/2 → ℋ¹(ℤ/2(1))` on a local ring `𝒪_v` | Both sides are `𝒪_v×/𝒪_v×²` inside `F×/F×²`; in general kernel and cokernel are 0-pure and vanish on fields, so are 0 (Morel A.5, A.6) | True as stated | none |
| 3.4 third Check vs NRI §7.4 range | `F = ℚ`, weight 0; `n = 1` | `H^{1,0}(ℚ, ℤ/2) = 0`, `H¹(G_ℚ, 𝔽₂) = ℚ×/ℚ×² ≠ 0`. `n = 1`: `H^{0,0} = ℤ/2 → H^{0,1} = μ₂(ℚ) = ℤ/2`, cup with `τ` bijective | Inside `p ≤ q` | none |
| Contract §0.5 | `a ∈ F×`; `m = 2` | `a ↦` its class in `H^{1,1}(F, ℤ) = F×`; `K₁ᴹ/2 = F×/F×² = H^{1,1}(F, ℤ/2)`; restriction, transfer, residue listed in NRI §0.5 | Agrees | none |
| Contract §7.3 | `F = ℝ, m = 2`; `F = 𝔽_p(t), m = p` | `ℝ`: `ℤ/2 = ℤ/2` in every degree. `m = p`: `H¹(F, μ_p) = 0 ≠ K₁ᴹ/p`, excluded by invertibility | Agrees with NRI §7.3 | none |
| Contract §7.4 | `k = 𝔽₃(t)`, `m = 2`; `X = 𝔾_m/k̄`, `i = 0`, `p = 1` | Imperfect `k`: only the cohomology isomorphisms for `p ≤ i` (NRI §7.4 first bullet). `H^{1,0} = 0`, `H¹_ét(𝔾_m, ℤ/2) = ℤ/2`: no isomorphism at `p = i + 1` | Agrees; "perfect" now present | none |
| Contract: §7.4 on a field at `p = i` is §7.3 after §0.5 | `i = 1` | `H^{1,1}(F, ℤ/m) = F×/F×ᵐ → H¹(F, μ_m)` is the Kummer map on both routes (NRI §0.5 last bullet) | Agrees | none |
| 3.5: `sₙ⁻¹` then NRI §7.5; `τ`-surjectivity from §7.4 | `F = ℚ₂`; `⟨⟨−1, 2⟩⟩` over `ℚ`; `X = Spec F` | `dim H¹(ℚ₂, 𝔽₂) = 3`. `(−1) ∪ (2) = 0` as `2 = 1² + 1²`, form hyperbolic. `H^{n−1,n−1}(F) ≅ H^{n−1}_ét ≅ H^{n−1,n}(F)`, both in range | Agrees | none |
| Headline `exists_addEquiv_quotient_fundamentalIdeal_pow` (unchanged) vs NRI §7.5 carrier | degree one | `⟨⟨a⟩⟩ ↦ kummerClass a`; §7.5 names `TauCeti.gradedCohomF2` and `TauCeti.kummerClass`, the same carriers | Agrees | none |
| 6.3 via NRI §7.3 | `d = 0`, `F = ℚ`, `ℓ = 2` | `H¹(ℚ, ℚ₂/ℤ₂(1)) = ℚ× ⊗ ℚ₂/ℤ₂`, divisible; §7.3 states the `ℚ_ℓ/ℤ_ℓ` form | Supported | none |
| Scope list and KTFLF contract: §3.0a is the diagonal on its own complexes | `n = 0, 1` | KTFLF §3.0a: `Hⁿ(F, ℤ(n)) ≅ Kₙᴹ(F)` for every `F`; `ℤ`, `F×` | Agrees | none |
| Docstring: Milnor K-theory not at the pins (untouched) | pin | `TauCeti.MilnorK.symbol`, `.degree`, `.symbol_mem_degree` exist | False, untouched | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | MotivesAndAlgebraicCycles §§4.1–4.6, §4.14 | yes | yes: transfers, Suslin–Voevodsky complexes, strict homotopy invariance, equidimensional cycles | unchanged item |
| 3.4 | NormResidueIsomorphism §0.5 | yes | yes: `Kₙᴹ(F)/m ≅ H^{n,n}(F, ℤ/m)`, graded-ring isomorphism, residues | on the complexes of MotivesAndAlgebraicCycles §4.4 |
| 3.4 | NormResidueIsomorphism §7.4 | yes | yes: isomorphism for `p ≤ q`, every field | third Check and the `τ` hypothesis |
| 3.5 | NormResidueIsomorphism §§7.3–7.5 | yes | yes: Galois symbol bijective; comparison; `m = 2` into `TauCeti.gradedCohomF2` | prime field is perfect |
| 3.5 | KTheoryFiniteLocalFields §3.0a | yes | yes: `Hⁿ(F, ℤ(n)) ≅ Kₙᴹ(F)` on Bloch's complexes | kept item |
| 6.3 | NormResidueIsomorphism §7.3 | yes | yes: `Kₙᴹ(F) ⊗ ℚ_ℓ/ℤ_ℓ ≅ Hⁿ(F, ℚ_ℓ/ℤ_ℓ(n))` | divisibility step |
| 6.3 | ArithmeticGaloisDuality §§R02.4.2, R02.4.3, R02.4.5, R02.4.6; DeligneWeightsAndPurity §§7.12, 7.15; MotivesAndAlgebraicCycles §0.5b; ClassFieldTheory Layer 10; SchemeAndStackFoundations §2.15; AdicCoefficientsAndComparisonsPartII §PA.6.9 | yes | yes (unchanged items, as resolved in the previous round; the folder's other citations all resolve at this head) | unchanged |

- Source locators checked in the text: 5 in Morel (`morel` lines 1114, 1153, 1176–1207 for Lemma A.2 p. 96, Corollary A.6 p. 97, Theorem A.7 pp. 98–99; Theorem 3.10 pp. 87–88 and p. 66 as in the previous round). Of the seeded sample only 3.4 lies in changed text.
- Library declarations opened at the pin: `TauCeti.MilnorK.symbol`, `.degree`, `.symbol_mem_degree` (`TauCeti/RingTheory/MilnorK/Basic.lean`).
- Cross-roadmap citations resolved at this head: NormResidueIsomorphism §§0.5, 7.3, 7.4, 7.5 and KTheoryFiniteLocalFields §§3.0a, 3.0b read in full; none is cited that does not exist.
- Dependency check: `depcheck: 50 roadmaps, 181 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed; the notes are the bare `import Mathlib` and the inherited gap (C02).
- Elaboration of `Suggested.lean`: exit 0, 19 `sorry` warnings and nothing else; the file is unchanged against the merge base. No layer, item, heading or declaration of the README at the merge base is removed or retitled; one contract heading is added.
- Pull request text: the bullet on this roadmap matches the head clause by clause (3.4: §§0.5, 7.4; 3.5: §§7.3–7.5 and KTheoryFiniteLocalFields §3.0a; 6.3 and Layer 6: §7.3; new contract).

Overlap check: read NormResidueIsomorphism (Scope and §§0.5, 7.3–7.5), KTheoryFiniteLocalFields (§§3.0a–3.0b), LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariants and RealSurfacePeriodIndex (their citations of this roadmap); NormResidueIsomorphism owns the norm-residue isomorphism, the Suslin–Voevodsky diagonal and the comparison; KTheoryFiniteLocalFields owns the diagonal and comparison on Bloch's complexes; this roadmap owns the sheaf extension `kₙ ≅ ℋⁿ(ℤ/2(n))` (3.4) and the Witt-ring Milnor conjecture (3.5); nothing else shared. No other open pull request changes this folder.

Source independence: changed passages only; 8 changed passages compared with 1 source (Morel, Appendix A and Theorem 3.10), none shared beyond formulas and standard names; no layer added, removed or reordered, so shares and arrangement were not compared again.

Research link: Layer 3 states the Milnor conjecture on the Witt ring as Morel (2005) and Orlov–Vishik–Voevodsky (2007) prove it; Layers 4–6 give the inputs Dittmann–Pop (2023) use to characterise finitely generated fields, with Jannsen's Hasse principle (2016). Rests on the README overview and the cached texts.

Scope: mainstream mathematics — the change adds no target and no source. Headline sources: Morel, Rend. Sem. Mat. Univ. Padova 114 (2005); Orlov–Vishik–Voevodsky, Ann. of Math. 165 (2007); Jannsen, Ann. of Math. 183 (2016) (each venue read from the page header of the cached text); Dittmann–Pop, Ann. of Math. 198 (2023) (journal reference on the arXiv record); EKM, AMS 2008.

## Not verifiable

- `kato82`, `arason75`, `milnor70`: settled as uncertified and cited by locator only; no changed passage cites them.
- Morel's references for the strict `𝔸¹`-invariance of `ℋⁿ` (Voevodsky) were not opened; the roadmap takes that input from MotivesAndAlgebraicCycles §§4.1–4.6.

## Source issues

- none

## For the human reviewers

- none
