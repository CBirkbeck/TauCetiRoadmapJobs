# Review of QuadraticFormInvariantsPartII (pull request #7211 at 30b2650)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 38 changed lines since `f50dae0`. It checked each norm-residue citation that now points to `NormResidueIsomorphism` §§7.3–7.5 against that roadmap at this head, against Morel's proof and against Jannsen's descent step. It also ran the dependency and section-cycle checks and elaborated `Suggested.lean`. There is one finding. The rewritten *Needs* line of 3.4 cites only the motivic–étale comparison, whose consequence 3.4 takes as a hypothesis. It no longer cites any section for the identification `kₙ ≅ ℋⁿ(ℤ/2(n))`, which Morel's Ext-vanishing argument uses. There are four small corrections (two of them in untouched text, for a separate pull request) and one format note; none of them blocks. Nothing is left for a human to decide.

## R01 (P2) — The rewritten *Needs* line of 3.4 no longer cites any section for `kₙ ≅ ℋⁿ(ℤ/2(n))`, the identification its Ext-vanishing argument rests on

An implementer of 3.4 must turn the vanishing of `Hom(ℤ/2(n), j_N[∗])` into `Ext^a(kₙ, j_N) = 0`, and finds no owner for the step that makes this possible. As written, the Ext vanishing of 3.4 is not supported by its cited inputs.

Morel proves the statement 3.4 cites as Theorem 3.10 (pp. 87–88). Parts (2) and (3) of that proof read the universal-coefficient spectral sequence through the canonical isomorphisms `kₙ ≅ ℋⁿ(ℤ/2(n))` and `k_{n−1} ≅ ℋ^{n−1}(ℤ/2(n−1))`. These are his Theorem A.7 (p. 98), the sheaf form of the Suslin–Voevodsky isomorphism `Kₙᴹ(F) ≅ Hⁿ(F, ℤ(n))`.

At the merge base, 3.4 cited `KTheoryFiniteLocalFields` §3.0a, which states that identification on Bloch's complexes. The head (lines 975–977) cites instead "`NormResidueIsomorphism` §7.4 for the identification of motivic and étale cohomology in cohomological degrees at most the weight". §7.4 is the Beilinson–Lichtenbaum theorem and makes no Milnor-diagonal statement. The route of 3.4 does not use it either: the `τ`-surjectivity it would give is a hypothesis of 3.4, and §7.4 serves only the third Check. The remaining items on the line, 3.3 and `MotivesAndAlgebraicCycles` §§4.1–4.6 and §4.14, do not state the identification either; I read each at this head.

The smallest repair is to add `NormResidueIsomorphism` §0.5 to the *Needs* line of 3.4. That section states `Kₙᴹ(F) ≅ H^{n,n}(F, ℤ)`, with its residue compatibility, on the Suslin–Voevodsky complexes of `MotivesAndAlgebraicCycles` §4.4 that 3.4 works with. Then list §0.5 in the contract under From NormResidueIsomorphism and in the Layer 3 Dependencies. An alternative is to restore `KTheoryFiniteLocalFields` §3.0a together with `MotivesAndAlgebraicCycles` §4.17, which identifies Bloch's complexes with those over a perfect field. The same citation would also fit 3.5: it keeps §3.0a for the diagonal on Bloch's complexes, while its route runs on the Suslin–Voevodsky complexes.

## C01 — The contract under From NormResidueIsomorphism gives the sheaf comparison of §7.4 over every field containing `1/m`; §7.4 states it only over a perfect field

A reader of the contract would take the quasi-isomorphism `ℤ/m(i) ≃ τ_{≤i} Rε_* μ_m^{⊗i}` to be supplied over imperfect fields too. The contract says "on smooth schemes over a field containing `1/m`" (lines 2063–2064). NormResidueIsomorphism §7.4 proves the isomorphisms of cohomology groups for `p ≤ q` over every field, but the quasi-isomorphism of complexes only "if `k` is perfect". Over an imperfect field, the comparison on Bloch's complexes is `KTheoryFiniteLocalFields` §3.0b. No result here uses the imperfect case, since 3.4 and 3.5 work over a perfect `k`. Would "over a perfect field containing `1/m` (and, on cohomology groups in degrees at most the weight, over every such field)" do?

## C02 — The description credits this roadmap with citations of SeveriBrauerVarietiesAndMerkurjevSuslin that it does not make

The description groups this roadmap with two others in one sentence: "`ArithmeticKTheory`, `QuadraticFormInvariantsPartII`, `LogicAndDefinabilityInNumberTheoryPartII`: the sections that use the norm residue theorem, the Milnor conjecture or the reduced norm criterion cite `NormResidueIsomorphism` §§7.3–7.5 and `SeveriBrauerVarietiesAndMerkurjevSuslin` §§1.5 and 3.4."

This folder cites no section of SeveriBrauerVarietiesAndMerkurjevSuslin. Suggested text for this roadmap: "`QuadraticFormInvariantsPartII`: §§3.4, 3.5 and 6.3 and the Layer 3 and Layer 6 Dependencies cite `NormResidueIsomorphism` §§7.3–7.5 in place of `KTheoryFiniteLocalFields` §3.0a, which 3.5 keeps for the Milnor diagonal; a contract From NormResidueIsomorphism is added."

## C03 — Untouched text: `Suggested.lean` module docstring, the item on Milnor's original form: Milnor K-theory of a field is at the pins, and that headline is statable

The docstring says that `Kₙᴹ(F)/2 ≅ Iⁿ/Iⁿ⁺¹` is not statable because "Milnor K-theory of a field is not at the pins". The pinned Tau Ceti has `TauCeti.MilnorK`, `TauCeti.MilnorK.degree`, `TauCeti.MilnorK.symbol` and `TauCeti.MilnorK.symbol_mem_degree` (`TauCeti/RingTheory/MilnorK/Basic.lean`).

A scratch statement elaborates against the pins with one `sorry` warning. It asserts that there is an `e : degree K (n + 1) ⧸ (2 • ⊤) ≃+ Iⁿ⁺¹/Iⁿ⁺²` sending `symbol (List.ofFn a)` to the class of `TauCeti.pfisterClass a`. Either state it beside `exists_addEquiv_quotient_fundamentalIdeal_pow`, or correct the docstring. This is for a separate pull request.

## C04 — Untouched text: README §3.3 keeps the inherited supplier gap `gap:rost-cycle-modules`

Its *Needs* line, and the contract "What MotivesAndAlgebraicCycles must provide", ask for the following from a supplier that does not state them: Rost's cycle modules over a perfect field, their Gersten resolution, homotopy invariance and contraction, and the cycle-module form of the unramified mod-two Milnor sheaf. No roadmap at this head states them. SeveriBrauerVarietiesAndMerkurjevSuslin, in its Scope section, says that cycle modules in general are not built there.

The repair is to state them in MotivesAndAlgebraicCycles as a new section at the end of its Layer 0, which holds §0.5b, and cite that section here. Alternatively, state them in this roadmap if they are special to it. This is for a separate pull request.

## N01 — The KTheoryFiniteLocalFields contract names a label `motivicToK` that nothing declares

The label stands at line 2057. No declaration or heading of KTheoryFiniteLocalFields carries that name at this head or at the merge base. Write the section's title in prose, or drop the label.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.4 route input `kₙ ≅ ℋⁿ(ℤ/2(n))` (Morel Thm 3.10, A.7) | `n = 1`, any `F`; `n = 2`, `F = 𝔽₃` | `n = 1`: `ℤ(1) ≃ 𝔾_m[−1]` gives `ℋ¹(ℤ/2(1))(F) = F×/F×² = k₁(F)`. `𝔽₃`: `K₂ᴹ = 0`, `H^{2,2}(𝔽₃, ℤ) = 0` | Used in Morel pp. 87–88; NRI §7.4 and MAC §§4.1–4.6, 4.14 do not state it; NRI §0.5 does | R01 |
| 3.4 third Check vs NRI §7.4 range | `F = ℚ`, `n = 1, 2` | `n = 1`: `H⁰(ℚ, ℤ/2(0)) = ℤ/2 → H⁰(ℚ, ℤ/2(1)) = μ₂(ℚ) = ℤ/2`, cup with `τ` bijective. `n = 2`: degree 1 ≤ weights 1, 2 | Inside `p ≤ q` of §7.4 | none |
| Contract §7.3 = NRI §7.3 | `F = ℝ, m = 2`; `F = 𝔽_p(t), m = p` | `ℝ`: `Kₙᴹ(ℝ)/2 = ℤ/2 = Hⁿ(ℝ, ℤ/2)` for all `n`. `m = p`: `H¹(μ_p) = 0`, `K₁/p ≠ 0`, excluded by invertibility | Agrees | none |
| Contract §7.4 vs NRI §7.4 | `X = 𝔾_m/k̄, q = 0`; `k = 𝔽₃(t), m = 2` | `H^{1,0} = 0 ↪ H¹_ét(𝔾_m, ℤ/2) = ℤ/2`: injective only at `p = q + 1`. Sheaf quasi-isomorphism stated only for perfect `k` | Contract drops "perfect" | C01 |
| 3.5: `sₙ⁻¹` then NRI §7.5 | `F = ℚ₂`; `F = ℚ`, `⟨⟨−1, 2⟩⟩` | `ℚ₂×/ℚ₂×²` has order 8, so `dim H¹ = 3`. `⟨⟨−1, 2⟩⟩` hyperbolic ↦ `(−1) ∪ (2) = 0`, since `2 = 1² + 1²` | Matches §3.5 Checks and NRI §7.5 Check | none |
| Lean headline `exists_addEquiv_quotient_fundamentalIdeal_pow` vs NRI §7.5 carrier | degree one; product in `TauCeti.gradedCohomF2` | `e⟨⟨a⟩⟩ = kummerClass a`. `gradedCohomF2` product is the `trivialF2TopPairing` cup (`cohomF2.of_mul_of`), the cup of `kummerSymbol` | Same carrier and product | none |
| 6.3: divisibility via NRI §7.3 (Jannsen p. 3) | `d = 0, F = ℚ, ℓ = 2`; general `d` | `H¹(ℚ, ℚ₂/ℤ₂(1)) = ℚ× ⊗ ℚ₂/ℤ₂` is divisible. `H^{d+1}(F, ℚ_ℓ/ℤ_ℓ(d+1)) ≅ K_{d+1}ᴹ(F) ⊗ ℚ_ℓ/ℤ_ℓ` is divisible, so `i` is injective | Supported; `ℓ = 2` invertible | none |
| Contract KTFLF §3.0a, field diagonal | `n = 0, 1` | `CH⁰(F, 0) = ℤ = K₀ᴹ(F)`; `CH¹(F, 1) = F× = K₁ᴹ(F)` (KTFLF §3.0a Checks) | Agrees | N01 |
| Overview sentence on suppliers | KTFLF §3.0; NRI §7.3 | KTFLF §3.0 constructs the inverse Cartier operator; NRI §7.3 is the norm-residue isomorphism | True | none |
| Docstring: Milnor K not at the pins | scratch statement against pins | `TauCeti.MilnorK.degree`, `symbol` exist at `f98bd9c3`; the statement of `K_{n+1}ᴹ/2 ≅ Iⁿ⁺¹/Iⁿ⁺²` elaborates, 1 `sorry` | Docstring false (untouched) | C03 |
| Description sentence on this folder | count of citations | SeveriBrauerVarietiesAndMerkurjevSuslin: 0 lines; NormResidueIsomorphism: 9 lines | Overclaims | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | MotivesAndAlgebraicCycles §§4.1–4.6, §4.14 | yes | yes: transfers, Suslin–Voevodsky complexes, strict homotopy invariance, equidimensional cycles | not the Milnor diagonal |
| 3.4 | NormResidueIsomorphism §7.4 | yes | for the third Check (comparison for `p ≤ q`, every field) | the route needs §0.5 (R01) |
| 3.5 | NormResidueIsomorphism §§7.3–7.5 | yes | yes: §7.5 Milnor's conjecture into `TauCeti.gradedCohomF2`; §7.4 product-compatible, perfect `k` | prime field `k` is perfect |
| 3.5 | KTheoryFiniteLocalFields §3.0a | yes | yes: `Hⁿ(F, ℤ(n)) ≅ Kₙᴹ(F)` on Bloch's complexes, every field | see R01 for the complexes |
| 6.3 | NormResidueIsomorphism §7.3 | yes | yes: `Kₙᴹ(F) ⊗ ℚ_ℓ/ℤ_ℓ ≅ Hⁿ(F, ℚ_ℓ/ℤ_ℓ(n))` | divisibility for Jannsen p. 3 |
| 6.3 | AdicCoefficientsAndComparisonsPartII §6.9 | yes | yes: prime-to-ℓ alterations with snc boundary | unchanged item |
| 6.3 | ArithmeticGaloisDuality §§R02.4.2, R02.4.3, R02.4.5, R02.4.6 | yes | yes: local terms, Poitou–Tate, function fields, all-place kernels | unchanged items |
| 6.3 | DeligneWeightsAndPurity §§7.12, 7.15 | yes | yes: weight bounds, purity | unchanged items |
| 6.3 | MotivesAndAlgebraicCycles §0.5b; ClassFieldTheory Layer 10; SchemeAndStackFoundations §2.15 | yes | yes | unchanged items |

- Previous review (r9, of the pull request that added this folder): no findings, so nothing to repair.
- Diff: 38 lines; statements unchanged. Citations changed: in 3.4, 3.5 and 6.3, in the Layer 3 and Layer 6 Dependencies, in the overview, in the Scope section and in two contracts. One heading added. `Suggested.lean`, `metadata.toml` and the pins are unchanged.
- Seeded sample: only 3.4 falls in changed text. Its locators match Morel: Theorem 3.4 p. 84, Lemmas 3.5–3.9 pp. 84–87, Theorem 3.10 pp. 87–88. The same holds for Morel p. 66 (3.5) and Jannsen pp. 3–4 (6.3).
- Library at pin `f98bd9c3`, read in the source files: `TauCeti.MilnorK`, `MilnorK.degree`, `MilnorK.symbol` (`RingTheory/MilnorK/Basic.lean`); `MilnorK.ModTwo` (`ModTwo.lean`); `gradedCohomF2`, `cohomF2.of_mul_of` (`ContCohomology/Cup/TrivialF2/GradedAlgebra.lean`).
- Cross-roadmap citations resolved at this head: 21 sections in 8 roadmaps. Every *Needs* item of 3.4, 3.5 and 6.3 exists.
- Dependency check: `depcheck: 43 roadmaps, 154 edges, 0 problem(s)`. Repository section check: `0 CYCLE, 0 UNRESOLVED` for the whole folder and for what is new against `f50dae0`. NormResidueIsomorphism, a new supplier of this roadmap on main, comes in the same pull request, and its own supply does not pass through this roadmap.
- Gate rerun: every scanner 0 apart from the outside-folder count (set aside below). The only notes are the bare `import Mathlib` and the inherited gap (C04).
- Elaboration of `Suggested.lean` (`lake env lean`): exit 0, 19 `sorry` warnings, nothing else. The scratch statement for C03 elaborates with 1 `sorry`.

Overlap check: I read the Scope sections of NormResidueIsomorphism and KTheoryFiniteLocalFields (§§3.0–3.0b), and the citations of this roadmap in LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariants and RealSurfacePeriodIndex. NormResidueIsomorphism §§7.3–7.5 owns the norm-residue isomorphism and the comparison; KTheoryFiniteLocalFields §3.0b owns the comparison on Bloch's complexes. This roadmap's §3.5 owns the Witt-ring Milnor conjecture, as the NormResidueIsomorphism Scope section says. Nothing else is shared. The open pull request #5417 also changes this folder; it merges cleanly.

Source independence: changed passages only. I compared 7 changed passages, all citations and contract sentences, with 2 sources (Morel; Jannsen pp. 3–4) and found no shared wording. No layer was added, removed or reordered, so the locator shares and the arrangement were not compared again.

Research link: Layer 3 states the Milnor conjecture on the Witt ring as Morel (Rend. Sem. Mat. Univ. Padova 2005) and Orlov–Vishik–Voevodsky (Annals 2007) prove it. Layers 4–6 give the inputs Dittmann–Pop (Annals 2023) use to characterise finitely generated fields, with Jannsen's Hasse principle (Annals 2016). This rests on the README overview and the cached texts.

Scope: mainstream mathematics — the change adds no target and no source. Headline sources: Morel, Rend. Sem. Mat. Univ. Padova 114 (2005); Orlov–Vishik–Voevodsky, Ann. of Math. 165 (2007); Jannsen, Ann. of Math. 183 (2016) (each venue read from the page header of the cached text); Dittmann–Pop, Ann. of Math. 198 (2023) (journal reference on the arXiv record); EKM, AMS 2008.

## Not verifiable

- `kato82`, `arason75`, `milnor70`: settled as uncertified and cited by locator only; no changed passage cites them.
- The venue of Dittmann–Pop was read from the arXiv record's journal reference, not from the published article.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review, which keeps a revision from silently editing other roadmaps, counted 26 files in the 14 other roadmap folders this same pull request revises; those folders are the pull request's own work, each reviewed on its own, so their edits are not changes outside this roadmap's pull request.

## Source issues

- none

## For the human reviewers

- none
