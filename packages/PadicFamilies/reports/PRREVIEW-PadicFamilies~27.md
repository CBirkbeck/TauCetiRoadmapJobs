# Review of PadicFamilies (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `8703658`. I checked the new §1.7a (the module of congruences of a commutative algebra finite and free over a discrete valuation ring, along an idempotent of `A[1/ϖ]`) and the widened ownership sentence: every identity of §1.7a and each of its four Checks was recomputed and holds, and the three places cited in Hida 1986 support the statements as written. The three small corrections of the previous review are repaired. There is no finding, so the change is accepted, with one small correction and no format note; nothing is left for the human reviewers to decide beyond one line recording that their decision was applied.

## C01 — §1.7a lists only Mathlib declarations, although the pinned Tau Ceti already has the objects of its split case

The closing line of §1.7a (line 1168) reads "This uses §1.7; Mathlib `IsIdempotentElem`; Mathlib `Module.length`; Mathlib `Module.annihilator`; Mathlib `Submodule.torsionBySet`". An implementer who reads it would build the split case from nothing, while the pinned Tau Ceti has its ingredients for a subalgebra `A` of `X → O`: `Subalgebra.supportedIdeal A 𝒴` is the ideal of the functions vanishing off `𝒴` (the `𝔠_{ξ_𝒴}` of §1.7a), and `Subalgebra.relCongruenceSubmodule A A 𝒴` is `A[𝔠_{ξ_𝒴ᶜ}] + A[𝔠_{ξ_𝒴}]`, whose quotient is the raw-annihilator form of `Ψ_{ξ_𝒴}(A)` (files `TauCeti/Algebra/Algebra/Subalgebra/Pi.lean` and `TauCeti/RingTheory/CongruenceModule/RelativeLength.lean`). The two identities of the first Check are `Subalgebra.supportedIdeal_compl_singleton_eq_ker` and `Subalgebra.supportedIdeal_singleton_eq_annihilator` (the latter for a domain `O` and a point separated from the others), and the parenthesis "so `A[1/ϖ] = Frac(O)^𝒳`" is `Subalgebra.eq_top_of_separatesPoints`.

The library has neither the idempotent form `C(A; ξ)` nor its comparison with these, so the section's statements stand as they are. Adding to that line "Tau Ceti `Subalgebra.supportedIdeal`, `Subalgebra.relCongruenceSubmodule` and `Subalgebra.eq_top_of_separatesPoints` for the split case" would be enough.

## Previous findings

- C01 — repaired: the source line of §1.7a now reads "See [Hida](#hida), §0, p. 232, and §3, (3.11a)–(3.11b) with the remark before (3.12), p. 254."; the citation of the 1981 paper and its reference entry are gone, and no other passage cites it.
- C02 — repaired: the description's parenthesis now has "in PadicFamilies §1.7a for any commutative algebra finite and free over a discrete valuation ring and any idempotent of its generic fibre".
- C03 — repaired: the ownership sentence now reads "congruence modules of a commutative algebra finite and free over a discrete valuation ring along a decomposition of its generic fibre (Hecke algebras among them)".

## Verified sound

Here `K = Frac(O)`, `A_K = A[1/ϖ]`, `A_n = {(a, b) ∈ O² : a ≡ b mod ϖⁿ}` and `ξ = (1, 0)` unless stated.

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.7a `ξA/𝔠_ξ ≅ C(A; ξ)` by `ξa ↦ (ξa, 0)` | general; `A_n` | onto: `(ξa,(1−ξ)b) − diag(b) = (ξ(a−b),0)`; kernel `{b ∈ A : (1−ξ)b = 0} = 𝔠_ξ`. `A_n`: `O²/A_n ≅ O/ϖⁿ`; `(O×0)/(ϖⁿO×0) ≅ O/ϖⁿ` | holds | none |
| 1.7a `A/(𝔠_ξ ⊕ 𝔠_{1−ξ}) ≅ Ψ_ξ(A) ≅ Ψ_{1−ξ}(A)` | general; `A_n` | kernel of `a ↦ ξa mod 𝔠_ξ` is `{a : ξa ∈ A}`, and `a = ξa + (1−ξ)a`. `A_n`: `ϖⁿO²`, quotient `O/ϖⁿ` for `ξ` and `1−ξ` | holds | none |
| 1.7a annihilator of `C` = conductor = `𝔠_ξ ⊕ 𝔠_{1−ξ}` | general; `A_n` | `a(ξA + (1−ξ)A) ⊆ A` iff `aξ ∈ A` (as `1 ∈ A`). `A_n`: conductor `ϖⁿO²`; hida line 925 | holds | none |
| 1.7a finite length, killed by `𝔠_ξ + 𝔠_{1−ξ}` | `ξ = 0`, `ξ = 1`, `A = 0`; `A_n` | `ϖ^Nξ ∈ A`, so `ϖ^N` lies in the conductor; degenerate cases give `Ψ = 0`; `A_n`: length `n` | holds | none |
| 1.7a `Ann_A(𝔠_ξ) = 𝔠_{1−ξ}` | `A_n`; `ξ = 1` | `Ann(ϖⁿO×0) = 0×ϖⁿO`; `ξ = 1`: `Ann(A) = 0 = 𝔠_0`; uses `A` torsion-free, `𝔠_ξ[1/ϖ] = ξA_K` | holds | none |
| 1.7a raw-annihilator form of §1.7 for `𝔠_ξ` | `A_n` | `A[𝔠_ξ] = 0×ϖⁿO`, `A[Ann 𝔠_ξ] = ϖⁿO×0`, sum `ϖⁿO²`, quotient `O/ϖⁿ`; agrees with the first Check of §1.7 (`ℤ/pⁿ`) | holds | none |
| 1.7a split case, `𝔠_{ξ_𝒴}` = functions vanishing off `𝒴` | `A = O²`, `𝒴 = {1}`; `𝒴 = ∅`; `𝒳 = ∅` | `𝔠 = O×0`, the reversed reading gives `0×O` (Check 3); `𝒴 = ∅`: `𝔠 = 0`, `Ψ = 0`; `𝒳 = ∅`: `A = 0` | holds | none |
| 1.7a "so `A[1/ϖ] = K^𝒳`" | two points | a unital `K`-subalgebra of `K²` separating the points contains `(1,0)`, so is `K²`; Tau Ceti `Subalgebra.eq_top_of_separatesPoints` | holds | C01 |
| Check 1, one point | `A_n`, `x = 1` | `λ_x` onto (`O·1 ⊆ A`); `ker λ_x = 0×ϖⁿO = 𝔠_{1−ξ}`; `I_λ = ϖⁿO×0 = 𝔠_ξ`; both quotients `O/ϖⁿ` | holds | C01 |
| Check 2 | `n = 0`; ramified `O` | `n = 0`: `A = O²`, `Ψ = 0`, length 0; length counted in `ϖ`, so `n` for ramified `O` too | holds | none |
| Check 4, odd residue characteristic | odd; `n = 0`; `O = ℤ_2`, `n = 1` | `ξ² = (2 + 2t/ϖⁿ)/4 = ξ`; image `{u ≡ v mod 2ϖⁿ} = A_n` when 2 is a unit; `n = 0`: `Ψ = 0`; over `ℤ_2`: `{u ≡ v mod 4}`, length 2 | holds with the stated hypothesis | none |
| Ownership sentence | scope paragraph against §1.7a | scope: commutative algebra finite and free over a DVR, decomposition of the generic fibre; section: the same | agrees | none |
| Description, the clause on §1.7a | live description against §1.7a | description: any commutative algebra finite and free over a DVR, any idempotent of the generic fibre; section: the same | agrees | none |
| Headline 0a.22 `locally_finite_ordinary_milestone` (untouched) | `R = ℤ_p`, `M = ℤ_p²`, `T = diag(1, p)` | `T^{k!} → diag(1, 0) = e`; `T` bijective on `eM`; `T^k → 0` on `ker e` | holds | none |

- Source locators checked against the text: 3, all in hida (§0, p. 232, lines 59–62; (3.11a)–(3.11b), p. 254, lines 906–909; the remark before (3.12), lines 925–927); the printed page numbers 232 and 254 were read from the running heads (lines 56, 898). Each supports §1.7a as written.
- Seeded sample: none of the fifteen sampled sections lies in the changed passages or is affected by them (no other section of this README cites §1.7a); they were not re-read.
- Library declarations opened at the pins: Mathlib `IsIdempotentElem` (Mathlib/Algebra/Group/Idempotent.lean), `Submodule.torsionBySet` (Mathlib/Algebra/Module/Torsion/Basic.lean), `Module.length` (Mathlib/RingTheory/Length.lean), `Module.annihilator` (Mathlib/RingTheory/Ideal/Maps.lean); Tau Ceti `Subalgebra.supportedIdeal`, `supportedIdeal_compl_singleton_eq_ker`, `supportedIdeal_singleton_eq_annihilator`, `eq_top_of_separatesPoints` (TauCeti/Algebra/Algebra/Subalgebra/Pi.lean), `Subalgebra.relCongruenceSubmodule`, `relCongruenceModuleSingletonEquiv` (TauCeti/RingTheory/CongruenceModule/RelativeLength.lean). Neither library has the module of congruences of an idempotent or its comparison with the annihilator quotient.
- Cross-roadmap citations: the changed passages cite no other roadmap (§1.7a needs §1.7 and Mathlib only), so there is no supplier-citation table. The citations of PadicFamilies §1.7a at this head in LengthBoundsInPadicFamilies (README lines 11, 51, 56, 665) and CongruenceModulesOfThetaLifts (lines 273, 2040, 2085, 2381) each match what §1.7a states; §1.10, which §1.7a names, cites Hida's (3.9).
- Record: the README at the merge base has 8 layers; the head keeps all of them and every heading, adds §1.7a and rewrites one clause of the scope paragraph. `Suggested.lean` is unchanged against the merge base. Outside the folder the pull request changes only roadmap folders it revises or adds as its own.
- Automatic checks: all passed, none set aside. Dependency check output: `depcheck: 37 roadmaps, 181 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
- Elaboration: `lake env lean TauCetiRoadmap/PadicFamilies/Suggested.lean` gives three `declaration uses sorry` warnings (lines 58, 94, 120) and nothing else; no `set_option`, no sorried data. The binders the elaborated definitions lack (`[IsLocalRing R]`, `[HasDerivedCategory (ModuleCat R)]` on two predicates) are ones their bodies do not use. The one-tactic probe was not re-run on the unchanged file.
- Other open pull requests that change this roadmap: none of the reported conflicts lies in this folder.

Overlap check: read LengthBoundsInPadicFamilies and CongruenceModulesOfThetaLifts (this pull request), ModularSymbolsPadicLFunctions, AutomorphicGaloisRepresentations and OrdinaryAutomorphicFormsAndModularityLifting (main; their open revisions were searched through the roadmaps search only), for the congruence module along an idempotent. Shared object: LengthBoundsInPadicFamilies §1.7a owns the form for a module over a finite algebra along a central idempotent and names PadicFamilies §1.7a as owner of the published algebra case; the roadmaps on main state none (ModularSymbolsPadicLFunctions excludes congruence modules from its target; OrdinaryAutomorphicFormsAndModularityLifting has the numerical criterion only).

Source independence: 4 passages compared with 1 source (changed passages only): the statement paragraph, the conductor sentence, the hypotheses paragraph and the first API bullet of §1.7a against hida lines 59–62, 906–909 and 925–927; nothing shared beyond the formula `(ξA ⊕ (1−ξ)A)/A` and the terms "conductor" and "module of congruences"; largest share of the changed passages' locators hida, 4 of 4; the arrangement was not compared, as no layer is added, removed or reordered.

Research link: §1.7a is the module of congruences of Hida (1986), the finite-level object that his Λ-adic congruence modules (§1.10) interpolate; the roadmap's headlines are Hida's control theorem and the family p-adic L-functions of Emerton–Pollack–Weston (2006) and Bellaïche (2012). Rests on the README's summary and references and on hida pp. 232 and 254.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Your decision that published theorems live in the general roadmaps was applied: LengthBoundsInPadicFamilies §1.7a keeps its module form and names PadicFamilies §1.7a for the published algebra case, which §1.7a (README lines 1143–1168) does state.
