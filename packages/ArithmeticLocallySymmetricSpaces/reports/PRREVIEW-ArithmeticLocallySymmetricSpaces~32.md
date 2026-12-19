# Review of ArithmeticLocallySymmetricSpaces (pull request #7144 at 397e5be)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 132 changed lines since `f08197e`. I checked the derivation of ALS.4.5 (Kostant's theorem) from CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 step by step against the suppliers as they are at this head, recomputed it on `GL_2`, `GL_3`, `SL_2`, a torus and `P = G`, and checked the `*In Tau Ceti:*` record of ALS.F.5 and `TauCeti.serreLiftEquiv` at the pin. The previous review's one finding is repaired: steps 1–2 now rest on the new ReductiveGroups §7.6, which states every Lie-algebra fact they use. No finding remains; there are four small corrections (one on untouched text) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — ALS.4.14 still proves the split-group form by descent to `ℂ` from [Kos61], although ALS.4.5's new derivation proves it directly

ALS.4.14 (line 3725) says "The proof is a descent that uses only the split group", going through a finitely generated `E₀ ⊂ E`, an embedding `E₀ ↪ ℂ` and "Kostant's theorem holds ([Kos61])" over `ℂ`. Before this change ALS.4.5 owned that complex case ("owned here and proved by Kostant's Laplacian argument"); now ALS.4.5 says "nothing here reproves Kostant's Laplacian computation", so the complex input of ALS.4.14 is a bare citation, reachable from its *Needs:* only through ALS.4.5 at `E = ℂ` for a `ℚ`-split form of `H`. Nothing stated is false, but a reader of ALS.4.14 is sent on a detour the roadmap no longer needs: the four steps of ALS.4.5 use, in its own words, "only the split connected reductive group", and they apply verbatim to `H`, over every `E`, including one with no complex embedding.

The smallest change: replace the descent sentence of ALS.4.14 by "The proof is the derivation of ALS.4.5, which uses only the split group", and keep `ALS.4.5` on its *Needs:* line (the base-change clause of ALS.F.5 is then no longer used there).

## C02 — The Dependencies of Layer ALS.4 still list the suppliers of the removed proof

The paragraph (lines 3807–3809) keeps "RepresentationTheory/LieHighestWeight, Layers 7 and 9; Tau Ceti (`TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible`, `TauCeti.exists_isCompl_of_isKilling`, `TauCeti.casimirElement`)". At the merge base only ALS.4.5's *Needs:* cited these; at this head no section of Layer ALS.4 does (LieHighestWeight is cited only in Layer ALS.F, and `TauCeti.casimirElement` occurs nowhere else in the README). A reader scheduling Layer ALS.4 is told it waits on Weyl-group combinatorics and the Casimir element that nothing in it uses. Drop that clause from the paragraph, and add `TauCeti.serreLiftEquiv`, which ALS.4.5 now needs.

## C03 — The description names ReductiveGroups §7.5 and two open pull requests; the head cites §7.6 and both have merged

The description says "ReductiveGroups §§6.2, 7.2, 7.3, 7.5 and 10B", "added to ReductiveGroups as a new section at the end of its Layer 7, §7.5" and "ALS.4.5 cites §7.5 in steps 1 and 2". At this head the new section is `### 7.6 Root spaces of the Lie algebra and the Lie algebras of standard parabolics`, and ALS.4.5 cites 7.6 throughout; §7.5 is "Centralizers of semisimple elements", which is on `main`.

Its last paragraph ("Two open pull requests touch the same text. #4856 … #3027 adds a different ReductiveGroups §7.5 …") is also out of date: ALS.4.14 and that §7.5 are on `main`, the branch has merged them, and the renumbering it announces has been done. Text that would be right: write §7.6 in the three places, and replace the last paragraph by "ALS.4.14 (Kostant's theorem for split reductive groups) and ReductiveGroups §7.5 (centralizers of semisimple elements) are on main; the new ReductiveGroups section is §7.6."

## C04 — Untouched text: the *Needs:* line of ALS.F.5 (README line 621) omits what the invariant-forms comparison uses

The line cites RepresentationTheory/LieGroups Layer 2 and DifferentialGeometry Layers 0 and 6. The comparison of `H`-invariant `W`-valued forms on `H/K` with `C^•(𝔥, K; W)` also needs the smooth quotient `H/K` (LieGroups §6.2; Layer 2 gives only the closed-subgroup theorem) and the exterior derivative of forms with values in a fixed `W` (DifferentialGeometry 1.1 and 1.3; Layer 6 is the real-valued de Rham complex). The pull request only adds a record line to ALS.F.5, so this is for a separate change.

## N01 — The Dependencies of Layer ALS.4 cite "KacMoody Layers 0–3" where ALS.4.5 uses KacMoody §§0.2–0.3, 1.1, 2.1–2.2 and 3.1; naming the sections would keep the layer from waiting on the rest of those four layers.

## Deferred findings

- D01 — resolved: ALS.4.14 is on main and in this folder with its own descent, no longer citing ALS.4.5's; what remains is raised as C01.

## Previous findings

- R01 — repaired: step 1 (line 3286) "with `h_i` becoming `dα_i^∨(1)` (ReductiveGroups 7.6)"; step 2 (line 3299) "ReductiveGroups 7.6: the roots of `T` on `Lie(M)` are `Δ_J`, those on `Lie(N)` are `Δ⁺ ∖ Δ_J`". ReductiveGroups §7.6 items 1–4 state each fact used.
- C01 — repaired: step 2 now takes `ρ − wρ = Σ_{β ∈ Φ_w} β` from "CohomologyOfGroupSchemesAndCurrentAlgebras §4.4, for `w ∈ ᴶW`"; the KacMoody bullet reads "§2.2 (inversion sets and their cardinality)".
- C02 — repaired: the docstring's parenthesis is "(the Levi subalgebras and nilradicals of a Kac–Moody parabolic are absent)".
- C03 — not repaired: deferred (D01)
- C04 — repaired: the description names KacMoody and ReductiveGroups as new suppliers, what ALS.4.5 no longer uses, and ArithmeticLocallySymmetricSpacesPartII among the consumers. Its section number is now stale (C03 of this report).
- C05 — repaired: the description says "To avoid a cycle between sections" and sets out the loop through RationalHomotopyModels.
- C06 — not repaired; untouched text the change does not affect (C04 of this report).
- N01 — repaired: `TauCeti.serreLiftEquiv` is a bullet of `### From Tau Ceti`.
- N02 — repaired: step 1 says "Mathlib's `RootPairing.Base.cartanMatrix` has entries `⟨α_i, α_j^∨⟩`".
- N03 — repaired: step 1 says "weight lattice `X^*(T)`", step 3 "`λ ∈ X^*(T)` is dominant".

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| ALS.4.5, `GL_2`, `P = B`, `λ = (k,0)` | direct `H^*(Ee, V_λ)` | `H⁰`: weight `(k,0)`; `H¹ = (Ee)^* ⊗ V/eV`: `(−1,1)+(0,k) = (−1,k+1)`; `s·λ = (0−½, k+½) − (½,−½) = (−1,k+1)` | agrees |
| ALS.4.5, `GL_3`, Levi `GL_1×GL_2`, `λ = 0` | `W^P` by `w⁻¹α_2 > 0` | three elements of lengths 0, 1, 2; `𝔫 = kE₁₂ ⊕ kE₁₃` abelian: `Λ^q 𝔫^*` of dims 1, 2, 1 | agrees |
| ALS.4.5, `P = G`; torus `𝐆_E = 𝔾_m` | `J = I`; `I = ∅` | `ᴶW = {1}`, `N = 1`, `H⁰ = V_λ`; torus: realization `ℚ¹`, minimal iff rank 0, `𝔤(A)` abelian | agrees |
| Step 1: realization, minimality | `GL_2`, `SL_2` | `GL_2`: dim `H_ℚ` = 2 > 2·1 − 1 = 1, not semisimple; `SL_2`: dim 1 = minimal | agrees |
| Step 1: `𝔱 = span(h_i) ⊕ 𝔠` | `GL_2`; `A` invertible | `h = (1,−1)`, `𝔠 = E(1,1)`; `Σ c_i h_i ∈ 𝔠` iff `cA = 0` iff `c = 0` | agrees; ReductiveGroups §7.6 item 4 states it |
| Step 1: matrix convention | Mathlib `cartanMatrixIn`, `SerreConstruction` at the pin | `cartanMatrix i j = pairing i j = ⟨α_i, α_j^∨⟩`; transpose `= ⟨α_j, α_i^∨⟩ = A_ij`; relator `⁅H i, E j⁆ − CM i j • E j` gives `α_j(h_i)` | agrees |
| Step 1: hypotheses of `TauCeti.serreLiftEquiv` | pin, `TauCeti/Algebra/Lie/Presentation/Serre/Injective.lean` | needs char 0, `IsKilling`, splitting Cartan, base, Serre system of coroots; §7.6 item 4 gives semisimple + Cartan + coroots; Mathlib `HasTrivialRadical.instIsKilling` | supplied |
| Step 2: `Lie(M)`, `Lie(N)` by roots | ReductiveGroups §7.6 item 3; its `GL_3` Check | `Φ(M,T) = Φ ∩ ℤJ`, `Lie(U) = ⊕_{Φ⁺∖Φ_J}`; `GL_3` type (1,2): `Lie(U)` roots `e₁−e₂`, `e₁−e₃` | supplied |
| Step 2: `ρ − wρ = Σ_{Φ_w} β`, `Φ_w = {β > 0 : w⁻¹β < 0}` | general; `A_1` | `wρ = ½Σ_{α>0} wα = ρ − Σ_{β>0, w⁻¹β<0} β`; `A_1`: `ρ − sρ = α` | agrees; §4.4 states it for `w ∈ ᴶW` |
| Check "central weights", `GL_2` | `ρ = (½,−½)` and `(1,0)` | first: `(λ_2−½, λ_1+½) − (½,−½)`; second: `(λ_2, λ_1+1) − (1,0)`; both `(λ_2−1, λ_1+1)` | agrees |
| Step 3: §4.4 cohomological form | `A = (2)`, `J = ∅`, `λ = n` | `H⁰ = ker e`, weight `n`; `H¹ = Hom(ke, L/eL)`, weight `−n−2 = s·n` | agrees |
| Step 4: multiplicities via `X^*(T) → 𝔱^*` | char 0; char `p` | char 0: `dμ = dμ'` forces `μ = μ'`; char `p`: weights `0` and `p` of `𝔾_m` have equal differential (excluded by hypothesis) | agrees |
| Check: no complex embedding | `E = ℚ(t_i)`, `|I| > 2^ℵ₀` | trdeg `E` > trdeg `ℂ`; §4.4 route steps 2 and 5: over `ℚ`, then `− ⊗_ℚ k` | agrees |
| ALS.F.5 `*In Tau Ceti:*` | pin, `TauCeti/Algebra/Lie/Cohomology/` | `cochainComplex`, `cohomology` (`ChevalleyEilenberg.lean`); `cochainComplexBaseChangeIso` for `L` finite free (`BaseChange.lean`) | agrees |
| ALS.4.14 (affected, C01) | `H = SL_2`, `λ = 0` | `H⁰ = E`, `H¹ = 𝔫^*` of weight `−α = s·0`; same four steps apply to `H` | statement true; route remark C01 |
| HR15 locator of ALS.4.5 | HR15 §4.2.3, printed p. 27 (HR15 lines 1105–1140) | (4.5) for the split `G × E`; `W^P` by `w⁻¹α > 0` on simple roots of the Levi; `w·λ = w(λ+ρ) − ρ` | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ALS.4.5 | CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 | yes, at this head | yes | finite-type cohomological form with coefficients, every char-0 `k`, every `J`, `λ ∈ P⁺`; inversion-set identity for `w ∈ ᴶW`; enlarged realizations allowed |
| ALS.4.5 | KacMoody §0.2 | yes (main) | yes | rational realizations, enlargements `H_Q = H'_min ⊕ Z`, `𝔠` |
| ALS.4.5 | KacMoody §0.3 | yes (main) | yes | weight and coweight lattices |
| ALS.4.5 | KacMoody §1.1 | yes (main) | yes | presented algebra, central splitting, `Matrix.ToLieAlgebra A = [𝔤,𝔤]` |
| ALS.4.5 | KacMoody §2.1 | yes (main) | yes | Weyl group, length |
| ALS.4.5 | KacMoody §2.2 | yes (main) | yes | inversion sets, `|inversions| = ℓ(w)`; the sum identity is taken from §4.4 |
| ALS.4.5 | KacMoody §3.1 | yes (main) | yes | simple highest-weight module unique, `L(λ) ≅ L(μ)` iff `λ = μ` |
| ALS.4.5 | ReductiveGroups §6.2 | yes (main) | yes | reductive implies linearly reductive in char 0 (pinned) |
| ALS.4.5 | ReductiveGroups §7.2 | yes (main) | yes | root datum, simple roots of `B`, Weyl group on `X^*(T)` |
| ALS.4.5 | ReductiveGroups §7.3 | yes (main) | yes | parabolics, Levi `M ⊇ T`, unipotent radical |
| ALS.4.5 | ReductiveGroups §7.6 | yes, at this head | yes | items 1–4: root lines, `[𝔤_α, 𝔤_{−α}] = k·dα^∨(1)`, roots of `M` and `U`, semisimple derived algebra with Cartan and coroots, `𝔤 = [𝔤,𝔤] ⊕ 𝔠` |
| ALS.4.5 | ReductiveGroups §10B | yes (main) | yes | simples of a split connected reductive group by `X⁺` |
| ALS.F.5 | LieGroups Layer 2 (in RepresentationTheory) | yes (main) | partly | untouched line; smooth `H/K` is §6.2 (C04) |
| ALS.F.5 | DifferentialGeometry Layers 0 and 6 | yes (main) | partly | untouched line; `W`-valued `d` is 1.1, 1.3 (C04) |
| Layer ALS.4 Dependencies | CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 | yes, at this head | yes | for ALS.4.5 |
| Layer ALS.4 Dependencies | KacMoody Layers 0–3 | yes (main) | yes | sections used are §§0.2–0.3, 1.1, 2.1–2.2, 3.1 (N01) |
| Layer ALS.4 Dependencies | ReductiveGroups §§6.2, 7.2, 7.3, 7.6 and 10B | yes | yes | as in the rows above |

- Source locators checked against the text: 1 (HR15 §4.2.3, (4.5), printed p. 27), the only locator in the changed text.
- Library declarations opened at the pin: 7 (Tau Ceti `serreLiftEquiv`, `cochainComplex`, `cohomology`, `cochainComplexBaseChangeIso`; Mathlib `RootPairing.Base.cartanMatrixIn`, the `HE` relator of `SerreConstruction`, `HasTrivialRadical.instIsKilling`).
- Cross-roadmap citations resolved: 17 (table above); the consumers of ALS.4.5 and ALS.4.14 on main (LocallyAnalyticRepresentationsOfLocalGroups, AutomorphicFormsOnReductiveGroups, PotentialAutomorphyInfrastructure among them) cite statements the change leaves as they were.
- Record check against `f08197e`: no layer, section or item removed, renumbered or retitled; ALS.4.5 and ALS.F.5 keep their ids and statements; only ALS.4.5's proof route changed.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 182 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f08197e432f6 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 49 and 56), nothing else. The change touches only the module docstring; the two elaborated types keep every binder. No declaration was added, so the one-tactic probe had nothing new to test.
- Seeded sample: all seven targets lie in untouched text that the change does not affect (none cites ALS.4.5 or ALS.F.5), so they were not re-verified. The README flags no locator as unverified.
- Overlap check: read PotentialAutomorphyInfrastructure, AutomorphicFormsOnReductiveGroups and AdelicAlgebraicGroups (main). Kostant's theorem: CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 owns the Lie-algebra form, ALS.4.5 and ALS.4.14 the algebraic-group forms, and the others cite them; Kostant representatives in PotentialAutomorphyInfrastructure are ShimuraData §3.10's, the same set; standard parabolics are AdelicAlgebraicGroups'. No open pull request changes this roadmap.

Source independence: changed passages only: 7 passages compared with 1 source, none shared (the ALS.F.5 record line, steps 1–4 of ALS.4.5, two Checks and the scope sentence, against HR15 §4.2.3, HR15 lines 1117–1140, the only locator in the changed text). The change adds no locator. Arrangement not compared: no layer is added, removed or reordered.

Research link: ALS.4.5 is Kostant's computation (Kostant 1961), which Harder–Raghuram use for the boundary cohomology of `GL_N` (HR15 §4.2.3, (4.5)). Through ALS.4.6 it enters the boundary analysis behind Newton–Thorne's (NT16) and Allen et al.'s (ACC+23) results. This rests on the README overview and HR15 §4.2.3.

Scope: mainstream mathematics — the change adds no section, target or source. The headlines are Newton–Thorne's (Forum Math. Sigma 4, 2016) and Allen et al.'s (Ann. of Math. 197, 2023); ALS.4.5 is Kostant's theorem (Ann. of Math. 74, 1961). Venues from the README's references and the published records; not re-fetched.

## Not verifiable

- Kostant 1961 and Kac's *Infinite-dimensional Lie algebras* (cited through KacMoody and CohomologyOfGroupSchemesAndCurrentAlgebras §4.4) are not in the sources cache. Not needed: the change adds no locator into them.

## Source issues

- none

## For the human reviewers

- none
