# Review of QuantumGroupsAtRootsOfUnity (pull request #3300 at 32ba878)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: Layer 5 defines Lusztig's bar involution `ψ`, the involution `ψ_λ` of `V(λ)` and Lusztig's form on `U⁻` as its own targets, and the scope claims "canonical bases in finite type", while KacMoodyPartII (the open supplier this roadmap now consumes) constructs the same three objects and owns the canonical basis `𝐁`; the two roadmaps must name one owner. The three findings of the previous review are repaired, every source locator I could open supports its statement, every statement of `Suggested.lean` I computed is true, and the file elaborates with `sorry` as its only warning. There are two small corrections and two format notes, none blocking, and one question on a claim about the literature that I could not check.

## R01 (P2) — `ψ`, `ψ_λ` and Lusztig's form on `U⁻` are constructed both in 5.1–5.2 here and in KacMoodyPartII, and the scope claims the canonical basis that 5.3–5.5 take from KacMoodyPartII

Two implementers would build the same involutions and the same form twice, and the contracts (P), (G1), (G2), (W), which are stated "with Part II's `ψ`", would then have to be transported from one copy to the other. In 5.1 (lines 429–432) `ψ` is defined as the ring involution of `U` with `v ↦ v⁻¹`, `Eᵢ ↦ Eᵢ`, `Fᵢ ↦ Fᵢ`, `K_y ↦ K_(−y)`, and `ψ_λ(u v_λ) := ψ(u) v_λ` as an involution of `V(λ)` preserving `V_A(λ)`; in 5.2 (lines 446–447) the form with `(Fᵢ, Fᵢ) = (1 − vᵢ⁻²)⁻¹` is introduced and proved nondegenerate. Neither *Needs:* line names KacMoodyPartII. At its open head, KacMoodyPartII 0.1 (README lines 127–130) constructs Lusztig's `ψ` and proves it a ring involution, its 5.2 (line 620) defines `ψ_λ(x⁻u_λ) = ψ(x)⁻u_λ`, its Conventions and 5.4 (lines 85–87) define Lusztig's form `(θᵢ, θᵢ)_L = (1 − vᵢ⁻²)⁻¹`, and its scope (line 890) lists "the bar involutions `¯` and `ψ`" as owned there. Likewise "Owned here: … canonical bases in finite type" (line 758) stands beside KacMoodyPartII 5.6, which owns `𝐁`, its characterization and its compatibility with `V_A(λ)`; every statement about `𝐁` in 5.3–5.5 here is, as those sections say, a contract of that roadmap. KacMoodyPartII's scope (line 923) in turn assigns to this roadmap "bar-unitriangularity, the order `≺`, the elements `b(c)`", none of which is a target here: `b(c)` in 5.4 is taken from (G2).

The smallest repair keeps every statement and changes the attributions. In 5.1 and 5.2, cite KacMoodyPartII 0.1 for `ψ`, 5.2 for `ψ_λ` and its Conventions and 5.4 for the form, add them to the two *Needs:* lines, to the Dependencies of Layer 5 and to the contract list, and keep as this roadmap's own targets what KacMoodyPartII does not state: that `ψ` preserves `U_A`, `U_A^±` and `U̇_A` with `1_λ ↦ 1_λ`, the identities relating `Θ` and `ψ`, and the comparison of the form with QuantumEnvelopingAlgebras' pairing `p`. In the scope, replace "canonical bases in finite type" by what Layers 5–6 add (the bar involution on the integral and modified forms, the relation of `Θ` with `ψ`, the transport of `𝐁` to `U⁺`, the tensor-product involution and the based-module filtration). KacMoodyPartII's sentence about what this roadmap owns then needs the matching change in its own pull request.

## C01 — KacMoodyPartII 6.4 does not identify `k ⊗_A V_A(λ)` with `V(λ)` over a field `k`

3.1 (lines 311–313) and contract (C) (lines 838–840) cite KacMoodyPartII 6.4 for "`Δ(λ) = k ⊗_A V_A(λ)` is `V(λ)` at `q` not a root of unity". That section compares two `A`-lattices inside `V(λ)` over `ℚ(v)` and specializes at `v = 1`; it says nothing over a general pair `(k, q)`, and KacMoodyPartII's own statement of (C) is complete reducibility only. The step is true and short: at such `q` the generic algebra over `(k, q)` maps to `U_k`, divided powers are `Fᵢⁿ/[n]!`, so `Δ(λ)` is a finite-dimensional integrable highest-weight module of highest weight `λ`, and KacMoodyPartII 1.2 (README line 269) states that `V(λ)` is the unique such module. Citing 1.2 for the identification, and stating the comparison of `U_k` with the generic algebra at `q` not a root of unity as part of 3.1 (the scope already lists this translation as owned here), would make the route complete.

## C02 — Two sentences of "How to read the build" describe an earlier state of the roadmap

Lines 52–53 name "PBW bar-unitriangularity and lattice independence in all finite types (5.3)" and 5.5 as the long poles of Layer 5. Bar-unitriangularity is no longer stated anywhere, and 5.3 and 5.5 are now KacMoodyPartII's contracts (P) and (W), so the remaining work of Layer 5 is 5.1, 5.2 and the transports. Lines 62–63 say that `Suggested.lean` states "the complete reducibility of 3.2"; the file has no such statement, and its docstring does not list one. Both sentences would be brought in line with the layers (and the opening of Layer 5, "The route is Lusztig's algebraic construction from PBW bases", with 5.4, which takes `b(c)` from (G2)).

## N01 — `Suggested.lean` imports another roadmap's module for a one-line definition

Line 17 imports `TauCetiRoadmap.QuantumEnvelopingAlgebras.Suggested`, used only for `specialize` in `qWeylDim`. Writing `LaurentPolynomial.eval₂ (Int.castRingHom k) q` there removes the import, so that the file depends on Mathlib and Tau Ceti alone.

## N02 — The "From Tau Ceti" paragraph carries a commit, a date and "now implemented"

Lines 798–800: "checked at `510426f4`, 2026-11-29" and "now implemented" will be stale within weeks. "Some of these are newer than this repository's Tau Ceti pin, against which `Suggested.lean` is written" says what a reader needs.

## Questions for the author

- The opening of Layer 5 (lines 420–423) says that the compatibility of `𝐁` with Weyl lattices has no algebraic proof in the literature and is proved geometrically in Lusztig 1993, while KacMoodyPartII 5.5 describes the route through Lusztig 1993, Chapters 14 and 16–18 as "Lusztig's algebraic construction". Which is meant? I could not open Lusztig 1993, nor Lusztig's 1996 paper on braid group actions and canonical bases, which may bear on the non-simply-laced PBW statement.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 0.2 `W_ℓ = W ⋉ M_ℓ`; `affineTranslations` | `m ∣ ℓ`, `m ∤ ℓ`; reflection hyperplanes | `ℓ_β β = ℓβ^∨` (long: `ℓ/m·β`); `nβ ∈ M_ℓ ⇔ ℓ_β ∣ n`; Sawin2006 line 424 | holds |
| 0.3 alcove; `alcove`, `zero_mem_alcove_iff_sawinBound` | `ℓ = 0, 1`; `m ∣ ℓ`; `m ∤ ℓ`; `B₂`, `ℓ = 7` | `m(h^∨−1) < ℓ ⇔ ℓ ≥ mh^∨`; `h−1 < ℓ ⇔ ℓ > h` as `m ∣ h`; `ℓ = 0`: both false; `2a+b ≤ 3`: 6 | holds |
| `alcove_eq_of_integerLevel` | `ℓ = m(k+h^∨)` | `m⟨λ+ρ,θ^∨⟩ < m(k+h^∨) ⇔ ⟨λ,θ^∨⟩ ≤ k` | holds |
| `existsUnique_mem_alcove_affineDotOrbit` | `sl₂`, `ℓ = 2`, `n = 2`; `sl₃`, `ℓ = 2` | `−4 + 4 = 0 ∈ {0}`; `a, b, a+b` all odd impossible: vacuous | holds |
| 0.4 `d_λ`; `finsum_kostantMultiplicity_eq_qWeylDimension` | `sl₂`, `λ = nω` | `Σ_j v^(n−2j) = [n+1]_v`; numerator `Π(v^((λ+ρ,β)) − v^(−(λ+ρ,β)))` by the denominator identity | holds |
| 0.4 alternation; `qWeylDim_affineReflection` | translation by `ℓ_β β` | sign `(q^ℓ)^((lcm(ℓ,d_β)/ℓ)⟨2ρ,β^∨⟩) = 1`; denominators nonzero: `⟨ρ,γ^∨⟩ < ℓ_γ` since `mh^∨ ≥ h` | holds |
| 0.4 zeros; `qWeylDim_eq_zero_iff` | factor `[d_β N]_q` | zero iff `ℓ ∣ d_β N` iff `ℓ_β ∣ N`; Sawin2006 line 831, under the bound only | holds |
| 1.2 characters | primitive vector, weight `m < 0`, rank one | `W`-invariance forces weight `−m > m` in the submodule: contradiction | holds; Lusztig 1993 §5.2 unread |
| 1.4 | `λ = μ`, `λ ≠ μ` | `Δ(−w₀λ)*` has highest weight `λ`; `Hom(Δ(λ),∇(μ)) = k·δ` | holds |
| 1.5 | Sawin2006 lines 722, 735; AST2018 lines 1909–1921 | Lemmas 5, 6; formula (18); Proposition 3.5 gives higher `Ext` vanishing, hence kernel closure | holds |
| 2.1 `Θ` | `sl₂`, `Θ_α = (q−q⁻¹)F⊗E` | previous round: `ΘΔ = Δ̄Θ` needs `(v−v⁻¹)[E,F] = K−K⁻¹`: true | holds; Jantzen Ch. 8 unread |
| 2.3 twist | `sl₂`, `Δ(ω)^⊗2` | `θ_ω = s³`; `s²·s⁶ = s⁸ = θ_(2ω)`; `s⁻⁶·s⁶ = 1`; Rowell2006 lines 146, 301 | holds |
| 3.1 | generic `q`, field `k` | route needs `Δ(λ) ≅ V(λ)` over `k`; KacMoodyPartII 6.4 is over `A`, 1.2 gives uniqueness | C01 |
| 3.3 | `sl₂`: `Δ(1)⊗Δ(1)` | `Δ(2) ⊕ Δ(0)`; Racah–Speiser name present at the pin (RacahSpeiser.lean:27) | holds |
| 3.4 `z_V` | `sl₂`, `V = Δ(ω)`, `λ = ω` | `q^(±(α,α)) = s^(±4)`, sum `s⁴+s⁻⁴ = (s⁶+s²+s⁻²+s⁻⁶)/(s²+s⁻²)` | holds |
| 5.1, 5.2 ownership | `ψ`, `ψ_λ`, `(·,·)_L` | defined at lines 429–432, 446–447 and in KacMoodyPartII 0.1, 5.2, Conventions | R01 |
| 5.3 PBW bases and Check | `A₂`, words `121`, `212` | `F₂F₁ = (F₂F₁ − vF₁F₂) + vF₁F₂` needs `v ∉ ℤ[v⁻¹]`; equals KacMoodyPartII 6.3 fourth item | holds |
| 5.4 `𝐁` | contracts (G1), (G2) | word for word the content of KacMoodyPartII 5.6 and 6.3; rank one `(θ^(n),θ^(n))_L ∈ 1 + v⁻¹ℤ[[v⁻¹]]` | holds; R01 |
| 6.3 | `sl₂`, `μ = 1` | `V_A(λ)⊗V_A(1)` filtered by `V_A(λ+1)`, `V_A(λ−1)`; AST2018 line 1993 cites Paradowski, Kaneda | holds; primary sources unread |
| 8.2 closure | duals | `T(λ)*` has highest weight `−w₀λ`; tensor closure from 6.3, not from Sawin's Corollary 3 | holds |
| 8.3 | `λ ∈ C_ℓ` | nothing below `λ` in its orbit, so `Δ(λ) = L(λ) = ∇(λ) = T(λ)` | holds |
| 9.1; `exists_monoidalIdeal_negligible`, `semisimplification` | hypotheses against EO2018 lines 216–229 | Theorem 2.6: nilpotent trace zero, `dim_L = 0 ⇔ dim_R = 0`; dimension-zero indecomposable maps to `0`, not simple | holds |
| 9.3 | Sawin2006 lines 816, 932–962 | Theorem 2 with `l′ ≥ Dȟ` or `l′ > h`; Lemma 11 for `γ ∈ Λ_l`; Lemma 10(b) uses Proposition 3 | holds |
| 9.5; `kacWalton` | `Σ_(W_ℓ) ε N^(w·ν)` against `Σ ε m_λ(w·ν−μ)` | each `τ ∈ W_ℓ` is `wσ` once with `σ·ν` dominant; `ε(wσ) = ε(w)ε(σ)` | holds |
| `kacWalton_rankOne` | `a, b, c ≤ ℓ−2` | `[|c−b| ≤ a] − [c+b+2 ≤ a] − [c ≥ 2ℓ−2−a−b]`; third case inside the triangle; no truncated subtraction | holds |
| `exists_fusionCategory_alcove` | reversed braiding; small skeleton | reversal inverts twists, so one orientation gives `q^((λ,λ+2ρ))`; `C : Type` exists by finiteness | holds |
| 10.2 | Andersen2017 line 35 | `TL_n(q+q⁻¹) ≅ End(V_q^⊗n)`, any field, `q ≠ 0`, stated as well known | holds |

- Source locators checked against the text: 18 (Sawin2006 9, AST2018 supplementary notes 4, EO2018 2, Rowell2006 2, Andersen2017 1).
- Library declarations opened at the pin: 14 (among them DualCoxeterNumber.lean:86, KostantPartition/Multiplicity.lean:167, QuantumInteger/Laurent.lean:65, Weyl/DotAction.lean:119, Weyl/Vector.lean:120, Semisimple/GrothendieckRing.lean:240, Mathlib RootPositive.lean:171 and Base.lean:540). Nine names newer than the pin confirmed on Tau Ceti's main branch (`lacingNumber`, `CartanDatum`, `IsKrullSchmidt`, `FiniteHopfModuleCat.pivotalCategory`, `leftTrace_eq_smul`, `rightTrace_eq_smul`, `signedLaurentQuantumBinomial`, `quantumOrder`, the quotient instances).
- Cross-roadmap citations resolved: 34. KacMoodyPartII 0.1, 1.2, 1.3, 1.5, 5.2, 5.4, 5.6, 6.3, 6.4 and its contracts at its open head; QuantumEnvelopingAlgebras 0.1, 1.2, 1.4, 2.1–2.3, 3.1–3.2, 4.1–4.2, 5.1, 5.3, 6.1, 7.1; TemperleyLieb 3.5 and 7.1–7.5; PivotalSpherical Layers 3, 4; QuantumGroups 8.1, 8.5; ReflectionInvariantTheory 4.4; ArtinAlgebras 0.2.
- Previous findings: R01 repaired (KacMoodyPartII exists as an open new roadmap and states (P), (G1), (G2), (W), (C), (S)); R02 repaired (the names exist on Tau Ceti's main branch and the text says they are newer than the pin); R03 repaired (`Suggested.lean` present). C01–C06 and N02 repaired; N01 repaired for 9.1.
- Dependency check output: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`. No UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`) on all 15 theorems: none closes. `#check @name` on all 39 declarations: every theorem keeps `IsRootSystem`, `IsCrystallographic`, `IsReduced`, `IsIrreducible`, and the 9.1 theorems keep `MonoidalPreadditive`, `MonoidalLinear` and Hom-finiteness; nothing changed.
- Automatic checks: one failure, the import of another roadmap's module, real and of form (N01).
- Ownership against open pull requests was checked by search over the open heads.

Overlap check: read KacMoodyPartII, PresentationsOfMonoidalCategories and KLRAlgebras (open), PivotalSpherical, TemperleyLieb and QuantumEnvelopingAlgebras (main). Shared with KacMoodyPartII: `ψ`, `ψ_λ`, Lusztig's form and the canonical basis `𝐁`, owner KacMoodyPartII (R01). Nothing else is shared: TemperleyLieb 6.5 owns the negligible ideal of `TL` only and 7.2 the quotient machinery, the general semisimplification theorem is owned here; KLRAlgebras and PresentationsOfMonoidalCategories state no tilting, canonical-basis or semisimplification target.

Source independence: 10 passages compared with 5 sources (Sawin2006, AST2018, EO2018, Rowell2006, Andersen2017), none shared beyond formulas and forced hypothesis lists; largest share Sawin2006, about 21 of about 55 locators; contents compared with Sawin2006 §§1–6: independent (Layers 3, 5, 6 and 10 have no counterpart, and linkage follows the Weyl filtrations here, the reverse of Sawin's order). Lusztig 1993, with about 20 locators, could not be read.

Research link: The headline targets are the fusion categories of Andersen (1992) and Andersen–Paradowski (1995) with the quantum Racah (Kac–Walton) formula, proved in this generality by Sawin (2006); Rowell (2006) uses them as modular tensor categories. Rests on the README's references and on Sawin2006 and Rowell2006 as read.

## Not verifiable

- Lusztig 1993 (book, no legal open copy): the locators of 1.2, 2.1, 5.1, 5.2, 5.5, 6.1, 6.2.
- Jantzen 1996, Chapter 8 (integrality of `Θ`, 2.1): paywalled; the description says it was not read by the author either.
- Paradowski 1994, Theorem 3.3 and Kaneda 1998, Corollary 1.9 (6.3): not readable; checked only that AST2018's supplementary notes cite them for this statement.
- Andersen 1992, Andersen–Polo–Wen 1991, Barrett–Westbury 1999, Ringel 1991: paywalled.
- Lusztig 1990, Lusztig 1991, Saito 1994: not fetched this round (refused in the previous one); 5.3 now rests on KacMoodyPartII 6.2–6.3.

## Source issues

- **Error** in Sawin2006 at Proposition 3, p. 14: the source says any module over the restricted integral form whose generic fibre is a sum of Weyl modules specializes to a Weyl-filtered module; it should assume the highest-weight sublattice saturated, since the dual Weyl lattice of `sl₂` at weight `l′` specializes to a dual Weyl module; affects the proof.
- **Error** in Sawin2006 at Lemma 9(a), p. 19: the source says the quantum dimension vanishes exactly at weights with nontrivial stabilizer, with no bound on `l`; it should assume the bound of Theorem 2, since for `sl₃`, `l = 4` the trivial weight is on a wall with dimension `1`; affects a stated result.

## For the human reviewers

- This roadmap depends on KacMoodyPartII, which is still an open pull request (#3308); Layers 3, 5 and 6, and so tensor closure outside type `A`, rest on its sections 1.2–1.3, 5.6, 6.3 and 6.4.
- `exists_fusionCategory_alcove` states 9.3–9.5 as the existence of a category with the listed data, because `C(g, q, s)` cannot be built at the pins; whether an existential form is wanted in the acceptance test is a policy choice (Suggested.lean lines 264–280).
- Not tested: Lusztig 1993 supplies about 20 of the roughly 55 locators and could not be read; wording and arrangement were not compared with it.
