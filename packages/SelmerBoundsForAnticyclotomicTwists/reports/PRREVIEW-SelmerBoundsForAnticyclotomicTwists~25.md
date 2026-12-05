# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3533 at 67bfd4d)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 227 changed lines since `c5393aa`. Accepted: there is no finding. I checked every changed passage: the new valuation convention (the `ℓ`-adic valuation in place of the one cut off at `0`, and the Gauss valuation taken from Mathlib) against each of the 30 places where `v` is used; the citations that replace the dissolved Layer 7 of CrystallineRepresentationsAndKisinModules, each against the lettered statement it now names; the new citations of §4.3 there, of NormsOfThetaLiftsAndExchangeIdentities §4.2 and of the characters coming from `U(1)`; and the sentence on classes of lattices in 3.1. There is no small correction and there are three format notes, none blocking. Two facts are left for the human reviewers.

## N01 — The overview writes `W(ℂ_p^♭)` where the overview's prime is `ℓ`

In the overview (`README.md`, line 31) the ambient module is `W(ℂ_p^♭) ⊗ L`, while every other sentence of the overview speaks of the prime `ℓ`; `p` is introduced only in the Conventions. Writing `W(ℂ_ℓ^♭)`, or adding "(with `p = ℓ`)", would keep the overview readable cold. Carried from the previous review.

## N02 — The *Needs* lines of 3.3a and 3.7 still introduce `N(L)` by its values in `𝒦₀`

The *Needs* line of 3.3a (line 926: "and `N(L)` the `Λ[[z]]`-module of the `x ∈ N_A(L)` with `μ(x) ∈ 𝒦₀`") and that of 3.7 (line 1084) read as the definition of `N(L)`. At this head CrystallineRepresentationsAndKisinModules §5.6 defines `N(L)` by Kisin's functor and §5.8 proves this description, as the overview and the opening paragraph of 3.3a already say. The sentences are true; "which is, by §5.8, the module of the `x` …" would match the supplier.

## N03 — Untouched text: the *Origin* lines of 4.4 and 6.1 cite Bloch and Kato (1990) without a locator

In `README.md`, 4.4 (line 1196) and 6.1 (line 1545). Carried from the previous review; the supplier's §4.2 now gives Corollary 3.8.4 for the dimension formula, which 4.4 could repeat. For a separate pull request.

## Previous findings

The previous review (of `c7633b6`) had no finding. Its two format notes:

- N01, "Both are submodules of `W(ℂ_p^♭) ⊗ L`": not repaired; N01 above.
- N02, the *Origin* lines of 4.4 and 6.1 citing "Bloch and Kato (1990)" with no section or page: not repaired; untouched text, N03 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions: `v(x) = −log_ℓ|x|`; "the two valuations give the same statement" | `x = 1/ℓ`: bound above by `B ≥ 0`, below by `c > 0`; all 30 uses of `v` in 2.3–2.7, 5.3, 5.4 | `v = −1`, `max(v,0) = 0`: `≤ B` true for both, `≥ c` false for both; every use is on `ℤ̄_ℓ`, an upper bound `≥ 0` or a lower bound `> 0` | true |
| 2.3: `β_Y = v(1(Θ_∅)) + 2r·v(ϑ(g₀) − 1)` (an equality, the one use that is not a bound) | integrality of both arguments | `Θ_∅ ∈ ℤ̄_ℓ[Cl_∅]`; `ϑ` continuous on `G_E`, so `ϑ(g₀)` a unit: both in `ℤ̄_ℓ`, where the valuations agree | unchanged value |
| 5.3 (c) with the new `v` on the ratio of `L`-values | ratio of valuation `< 0` and `≥ 0`; `i = 1, 2` | from (b), `i·v(ratio) = v(ψ(Θ_Q)) − v(1(Θ_∅)) ≤ 4v(Nw−1) + c`; negative `v` satisfies the bound trivially | true |
| Conventions: `v_ρ(g) = min_i(v(y_i) + ρi)` from `Polynomial.gaussNorm`; additive | `g = ℓ + Y`, `h = 1 + ℓY`, `ρ = 1/2`; `g = 0` | norms `ℓ^{−1/2}`, `1`; `gh = ℓ + (1+ℓ²)Y + ℓY²`: `min(1, 1/2, 2) = 1/2 = 1/2 + 0`; `gaussNorm 0 = 0`, so `∞` | true |
| Conventions: a character for `Q` relative to `S` is "comes from `U(1)`" of GaloisRepresentationsOfUnitaryEigenforms §9.2 for `S`, `I = Q`; properties by Idelic §7.4 (a)–(c) | both definitions clause by clause | same `η`: trivial on `E^×`, on units off `S ∪ S̄` that are `≡ 1` at `Q ∖ (S ∪ S̄)`; (a) anticyclotomic, (b) trivial on `D_A` above `S`, (c) unramified off `I ∪ Ī` | agrees |
| Overview and 3.3a: §5.8 "characterises [`N(L)`] as the elements of its `A_inf`-span on which every form takes values in `𝒦₀`" | supplier §5.6 (definition by Kisin's functor, (a) uniqueness), §5.8 first statement and (c) | `N(L) = M(L)^𝒦`, `M(L) = A_inf·N(L)`; "the" module by 5.6 (a); `𝒩(L) = ⋃_r r⁻¹N(L)`, `r` a unit of `W(C♭)` | true |
| 3.1: one class holds lattices of different ranks (4.7, 4.6, Congruences §6.2 (c)) | the three cited statements | 4.7: `u_x∘η` of rank `n`, `ρ∘η` of rank `d`; 4.6: `L_∗` of rank `r′`, `L_c` with one jump; §6.2 (c): "some class … contains all `u_x` and the summands" | true |
| 3.3a *Needs*: Crystalline §4.3 | §4.3 (a), (b), (d); method (a) of 3.3a | `p^m M = 0`, `φ − 1` onto; `φ(x) − x ∈ S_m ⇒ x ≡ 1 ⊗ k`, `1 ⊗ k ∈ S_m` only for `k = 0`; (d) as paraphrased; 3.3a solves `(φ − 1)y = …` in `𝕎 ⊗ ℤ/p^m(1)` | resolves; used |
| 5.2 *Needs*: Norms §4.2 for the size of the period | §2.7 closing paragraph, §4.2 (a); rank `#n = 2e`, `e = 1` at `z = 1` | `γ·P(𝔪) = 1`, `|P(𝔪)|² = L_*(…)/C` | resolves |
| 6.1 Method: `B_cris ⊆ B_max` (§1.5 (e), §4.1 (e)); crystalline cocycles continuous with class in `H¹_f` (§4.1 (e)) | supplier 1.5 (e), 4.1 (e), (f) | `ι` injective, `φ(B_max) ⊆ ι(B_cris)`; (e): `c ∈ Z_f(T)` iff class in `H¹_f`; `Z_f ⊆ Z¹` for potentially crystalline `V` | agrees |
| 6.2 Method (d): `Y[1/p]` de Rham (§3.4 (j), PadicHodgeTheory §3.3) | supplier 3.4 (j) and its route; PadicHodgeTheory §3.3 on main | (j): potentially crystalline ⇒ de Rham; §3.3 "Fontaine's functors and Hodge–Tate descent" exists | agrees |
| 6.3 Method (a) and 4.8: §3.5 (d)–(f), (h); §3.4 (h), (j); §3.7 (g), (h) and its *In standard terms* for `ℚ̄_ℓ` | each lettered statement; filter `F ∋ Γ` | (d) crystalline ⇔ `MaxAdmissible`, and `Fix_{Γ} ⊆ Fix_F`; (h) jump `u` = weight `−u`; (g) `β_{s,m}` extends `r_D(s)`; (h) `P` kills iff `P(r_D(s)) = 0`; last sentence treats `V ⊗_E ℚ̄_p` | agrees |
| Layer 6: continuous action by §3.5 (g) | supplier 3.5 (g) | `PotentiallyMaxAdmissible` ⇒ `ρ = ρ′∘j`, `ρ′` continuous | agrees |
| Supplier order | dependency check | `depcheck: 50 roadmaps, 243 edges, 0 problem(s)` | no UPWARD, no CYCLE |

- Downstream use: the two headlines (5.4 with 2.7; 4.6) are untouched by the change; their statements, hypotheses and `Suggested.lean` docstring are as on `main`.
- Source locators checked against the text: 7 in [ShortProof] at the cited commit (`ellVal`, `gaussVal`, `gaussVal_le_eval`, `exists_forall_ellVal_eval_eq_gaussVal`, `gaussVal_eq_add_sum_roots` in `Lib/General/NumberTheory/GaussValuation.lean` and `Lib/GaloisRep/Main/SelmerModules.lean`; `kisinLoc`; `IsTwistMeasure` and `exists_tameChar_invAvatar_eq` in `New/Congruences/Selmer/ClassSums.lean`). `ellVal` is `ENNReal.ofReal (−logb ℓ ‖x‖)`, that is `max(v, 0)`, as the Conventions say. Of the seeded sample, 3.3a, 4.8, 5.2, 6.1 and 6.3 meet the change and were checked as in the table; 1.2, 1.4, 1.5, 2.2, 3.4, 3.6, 4.1, 4.3, 5.1, 5.3 are untouched apart from the convention for `v`, checked in 5.3.
- Library declarations opened at the pin: `PadicAlgCl.norm_extends` (`Mathlib/NumberTheory/Padics/Complex.lean`), `Polynomial.gaussNorm`, `Polynomial.gaussNorm_zero`, `Polynomial.gaussNorm_mul` (`Mathlib/RingTheory/Polynomial/GaussNorm.lean`; the last needs a nonarchimedean absolute value and `0 < c`, as stated). Tau Ceti's `NumberTheory/NewtonPolygon/GaussNorm.lean` relates Gauss norms to Newton polygons and does not state the three background facts on evaluation and roots.
- Cross-roadmap citations resolved at this head or on main: CrystallineRepresentationsAndKisinModules §§1.3, 1.5 (e), 3.1, 3.4 (g)–(j), 3.5 (d)–(h), 3.6 (c), 3.7 (g), (h), 4.1 (d)–(f), 4.2, 4.3, 5.6, 5.8, 5.9; GaloisRepresentationsOfUnitaryEigenforms §9.2, Layer 10, §10.7; IdelicReciprocityCountsAndCyclotomicClassGroups §7.4; NormsOfThetaLiftsAndExchangeIdentities §§2.7, 4.2; CongruencesOfTwistedThetaLifts §6.2 (c); PadicHodgeTheory §§3.3, 5.3; PadicHodgeRegulators §§1.1, 1.6; SelmerIwasawaCohomology §4.9. No citation of the dissolved Layer 7 or of a §7.x of that roadmap remains; "value-field module" occurs 0 times.
- Elaboration of `Suggested.lean` with `lake env lean`: no output, exit 0 (the file declares nothing, so there is no `#check` comparison and no one-tactic probe). The worker's automatic checks all passed.
- Record against main: 0 headings removed or added, 0 layers removed or retitled, 0 Lean declarations changed.
- Changes of the pull request outside the family's folders and index: none.
- Title and description read against this head: no section of this folder is removed or renumbered, its `Suggested.lean` is unchanged, the name "value-field module" is gone and the former citations of Layer 7 name sections, as the description says; no supplier roadmap is added or dropped for this folder; no small correction.
- Overlap check: read CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules, IdelicReciprocityCountsAndCyclotomicClassGroups; `N(L)` is owned by CrystallineRepresentationsAndKisinModules §5.6 and cited here, the localisation `𝒩(L)` is owned here (3.3a), characters coming from `U(1)` are owned by GaloisRepresentationsOfUnitaryEigenforms §9.2 and cited here; nothing else shared.

Source independence: changed passages only: 8 passages (the overview gloss, the Conventions paragraphs on characters and on valuations, the sentence on classes in 3.1, the two paragraphs of 3.3a, the *Needs* of 3.3a on §4.3, the Method of 6.3 (a)) compared with 2 sources ([ShortProof] `GaussValuation.lean` and `Kisin/Modules.lean`) and with the supplier sections they cite, none shared in the changed wording; the clause on additivity and integral roots in the *Needs* lines of 2.4 and 2.6 shares about 16 words with a module docstring of [ShortProof] and is main's text; largest share [ShortProof], as in the previous reviews; no layer added, removed or reordered, so contents not compared.

Research link: Layers 2–5 bound twisted Selmer groups for the congruence argument of CongruencesOfTwistedThetaLifts; Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990), now through the Breuil–Kisin module of Kisin (2006) as CrystallineRepresentationsAndKisinModules §5.6 defines it. Rests on the README's overview and references.

## Not verifiable

- That the supplier's first statement of §5.8 (`M(L)^𝒦` is the Breuil–Kisin module of Kisin's functor) holds: it belongs to CrystallineRepresentationsAndKisinModules and has its own review; this folder was checked only for agreeing with it.
- Bloch–Kato (1990), cited without a locator in 4.4 and 6.1: not opened.
- That "inertial types need not agree" among the members of one class (3.1) in the cited uses: the ranks differ in each, which already gives the sentence; the inertial types themselves were not computed.

## Source issues

- none

## For the human reviewers

- Status: the description says the pull request "stays a draft" until the comparison layers of the other roadmaps are dissolved; this folder keeps its Layer 6 (Comparison with the standard theory) and cites Layer 10 of GaloisRepresentationsOfUnitaryEigenforms.
- Scope: most locators of `README.md` point into [ShortProof], an unrefereed Lean repository at a pinned commit; wording and arrangement were compared with it only for the changed passages.
