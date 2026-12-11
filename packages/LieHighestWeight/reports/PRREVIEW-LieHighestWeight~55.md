# Review of LieHighestWeight (pull request #5317 at 56ea216)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 68 changed lines since `32c9f79`. The new §9.4 (the scalar by which `Z(U(L))` acts on a highest weight vector of a reductive `L`, and the orbit theorem `χ_λ = χ_μ ⟺ μ ∈ Wλ` in the ρ-translated labelling) and the one added downstream-consumer sentence were checked statement by statement: every Tau Ceti declaration named exists at the pin with the stated content, the three Checks compute as written, and the orbit theorem closes against the pinned library in two tactic lines. Accepted; two small corrections (the symbol `χ_λ` carries two meanings in the README, and the first item assumes algebraic closure it does not use) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — `χ_λ` in §9.4 is the ρ-translated character, while §7.1 uses `χ_λ` for the untranslated Verma character, so the same formula says opposite things in the two sections

A reader who carries §7.1's notation into §9.4 gets contradictory claims about one pair of weights. For `L = sl₂` (reductive, `z(L) = 0`), `λ = 0`, `μ = −2`: §7.1, line 1210, has "`χ_λ = χ_μ ⟺ μ ∈ W·λ` (dot action)", and the dot orbit of `0` is `{0, −2}`, so `χ_0 = χ_{−2}` there. §9.4, lines 2232–2237, puts `χ_λ = χ_(λ_z, λ_s − ρ)` and states "`χ_λ = χ_μ` if and only if `μ ∈ Wλ`", so `χ_0 ≠ χ_{−2}`; indeed the Casimir `h² + 2h + 4fe` takes the values `(0−1)² + 2(0−1) = −1` and `(−2−1)² + 2(−2−1) = 3`. Inside §9.4 the pair-indexed `χ_(λ_z, λ_s)` of the opening paragraph and `χ_λ` for `λ = (λ_z, λ_s)` are likewise different characters. Each sentence is true under its own definition, so no stated result is wrong.

The smallest change is one clause in the orbit item saying that in §9.4 `χ_λ` denotes §7.1's character at `λ − ρ` (this keeps the notation of the consumer, AutomorphicFormsOnReductiveGroups §2.2); a distinct symbol for the translated labelling, matching `HC_lin`, would also do.

## C02 — The highest-weight item of §9.4 is placed under "algebraically closed", which neither its statement nor its route uses

§9.4 opens with "Let `K` be algebraically closed of characteristic zero" (line 2204) for both items, while the Layer 9 convention (lines 147–150) is that `IsAlgClosed` appears per theorem exactly where it is needed, and §9.2 works first over any characteristic-zero field. At the pin, every input of the first item's route is stated without `IsAlgClosed`: `TauCeti.reductiveCentralCharacter` and `TauCeti.reductiveCentralCharacter_reductiveCenterEquiv_symm_tmul` (both declared before the `variable [IsAlgClosed K]` line of `TauCeti/Algebra/Lie/HighestWeight/CentralCharacter/Reductive/Basic.lean`), `TauCeti.UniversalEnvelopingAlgebra.reductiveCenterEquiv` with its `_symm_tmul`, `TauCeti.IsHighestWeightVector.representation_eq_vermaCentralCharacter_smul`, and the reductive Verma module with its four generator lemmas. They need characteristic zero and a Cartan subalgebra `H_s` of `[L,L]` on which `[L,L]` is triangularizable.

The first item would be at the library's generality if it assumed only that, with "algebraically closed" moved to the orbit item, which does need it (`TauCeti.reductiveCentralCharacter_eq_iff`, `TauCeti.exists_eq_reductiveCentralCharacter` and the linear Harish-Chandra isomorphism all carry `[IsAlgClosed K]`).

## N01 — §9.4 gives no source locator; the README's own Etingof, *Representations of Lie Groups*, Theorem 14.1 (pp. 70–71) with Remark 14.2 (p. 71), already cited in §§7.1 and 9.2, covers the semisimple case and its reductive extension and could stand at the two claims.

## N02 — The Tau Ceti declarations of §9.4's *Needs:* line (the reductive central character and its evaluations, `reductiveCenterEquiv`, the reductive Verma module and its generator lemmas) do not appear under `### From Tau Ceti` in the supplier contracts, where Layer 9's other native inputs are listed.

## Verified sound

### Adversarial table

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §9.4 highest-weight item | `gl₂` on `K²`, `v = e₁` | `ζ(I) = 1`, `η(h) = 1`; `C e₁ = (1+2+0) e₁ = 3e₁`; `χ_(1,1)(C) = 1² + 2·1 = 3`; `I`: 1 = 1 | holds | none |
| same, on the generated submodule | same, `e₂ = f e₁` | `C e₂ = (1 − 2 + 4) e₂ = 3 e₂` | holds | none |
| same, "generated submodule" not all of `M` | `L = K`, `M = K²` Jordan block at `c`, `v = e₁` | on `K e₁`: `t = c`; on `M`: `t − c ≠ 0` | scope correct | none |
| same, without the positive-root hypothesis | `gl₂`, `v = e₂`, `e e₂ = e₁ ≠ 0` | formula would give `(−1)² − 2 = −1`; actual `C e₂ = 3 e₂` | hypothesis needed, present | none |
| same, `v = 0` | any `u` | `0 = χ(u)·0`; library predicate demands `v ≠ 0`, route treats `v = 0` apart | holds | none |
| same, pure-tensor step | `a ⊗ c` | pinned `reductiveCenterEquiv_symm_tmul`: image is product of the two inclusions; character value `lift ζ a * vermaCentralCharacter b η c` | as the route says | none |
| same, algebraic closure | elaborated types of the route's inputs | none carries `IsAlgClosed` | not needed | C02 |
| `χ_λ(u) = ev_λ(HC_lin u)` | `gl₂`, `u = C` | `ev_(a−1)(h² + 2h) = a² − 1 = ev_a(h² − 1)`; library: weight `lam − ρ` left, `lift lam` right | agrees | none |
| ordinary orbit theorem | `gl₂`: `(c,1)` vs `(c,−1)`; `(c,1)` vs `(c′,1)` | `C`: 0 = 0 and `I`: c = c; then `I`: c ≠ c′ | both directions hold | none |
| same, in Lean | `rw [reductiveCentralCharacter_eq_iff]; simp [dotAction_def]` | `w(λ_s − ρ + ρ) − ρ = μ_s − ρ ⟺ wλ_s = μ_s`; probe has no error | true as written | none |
| same, wrong model: untranslated labels | `sl₂`, highest weights 1, −1 | `C`: 3 vs −1 though `−1 ∈ W·1` | excluded by Check 3 | none |
| same, wrong model: `W` moving `z(L)` | `L = K` | `χ_λ(t) = λ(1)`, injective in `λ` | excluded by Check 1 | none |
| same, `L = 0` | `Z(U) = K`, `H* = 0` | one character, one orbit | holds | none |
| every character is some `χ_λ` | `L = K`, `t ↦ c` | `χ_λ` with `λ(1) = c`; `λ ↦ λ − ρ` is a bijection so the library's `(ζ, lam)` form gives it | holds | none |
| Check 1 | `L = K` | `[L,L] = 0`, `ρ = 0`, `W = 1`, `χ_λ(t) = λ(1)` | true | none |
| Check 2 | `gl₂`, `a = ±1` | `(a−1)² + 2(a−1) = a² − 1 = 0`; `λ − ρ = (c, 0)`, trivial for `c = 0`; `C = 2·(ef + fe + h²/2)` | true | none |
| Check 3 | weights 1, −1 as highest weights | `1 + 2 = 3`, `1 − 2 = −1` | true | none |
| notation `χ_λ`, §7.1 against §9.4 | `sl₂`, `λ = 0`, `μ = −2` | §7.1: equal; §9.4: −1 vs 3 | two meanings | C01 |
| consumer sentence, line 2597 | AutomorphicFormsOnReductiveGroups §2.2 on main, lines 325–329 | uses the centre and Harish-Chandra isomorphisms, and "`χ_λ=χ_μ` exactly when `μ∈Wλ`" with `χ_λ` at highest weight `λ−ρ` | true | none |

### Supplier citations of the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.4 | LieHighestWeight §7.1 | yes | yes: Verma central character, dot action `w(λ+ρ)−ρ` | own section |
| §9.4 | LieHighestWeight §9.2 | yes | yes: centre equivalence with pure-tensor formula; translated/ordinary isomorphism; `W` fixes `z(L)`, ρ zero on it | own section |
| Downstream consumers, line 2597 | AutomorphicFormsOnReductiveGroups §2.2 | yes, on main | yes | names a consumer, not a supplier |

Downstream use: AutomorphicFormsOnReductiveGroups §2.2 "characters of `Z(U(𝔤))` are the `χ_λ`, and `χ_λ=χ_μ` exactly when `μ∈Wλ`", 5 clauses: reductive finite-dimensional `𝔤` over ℂ → Mathlib `LieAlgebra.HasCentralRadical`; `𝔥 = 𝔷 ⊕ 𝔥'` with base → §9.2/§9.4 set-up; `χ_λ` → §9.4 through `TauCeti.reductiveCentralCharacter` at `λ − ρ`; exhaustion → `TauCeti.exists_eq_reductiveCentralCharacter`; orbit equivalence → §9.4 orbit item (probe above).

### Counts

- Source locators: 2 read against the text (EtingofRepresentationsLieGroups Theorem 14.1 at lines 3041–3080, printed pp. 70–71; Remark 14.2 at line 3081, p. 71); §9.4 itself cites none, so the seeded sample has no locator in the changed text.
- Library declarations: 14 elaborated with `#check` at the pin (the 13 of the *Needs:* line and `reductiveCenterEquiv_symm_tmul`), in `CentralCharacter/Reductive/Basic.lean`, `CentralCharacter/Reductive/Points.lean`, `CentralCharacter/Basic.lean`, `Reductive/Enveloping/Center.lean`, `Verma/Reductive.lean` under `TauCeti/Algebra/Lie/`; plus `dotAction` in `TauCeti/LinearAlgebra/RootSystem/Weyl/DotAction.lean` and `TauCeti.IsHighestWeightVector`.
- Duplication: the pin has no statement that `Z(U(L))` acts on a highest weight vector of a reductive `L`, or on `ReductiveVermaModule`, through `reductiveCentralCharacter`; it has the dot-orbit form of the orbit theorem, which §9.4 cites. No roadmap on main or at an open head other than this one names these objects; only AutomorphicFormsOnReductiveGroups states the orbit equivalence, as a consumer.
- Record: 0 headings removed, 0 layers changed, 0 old lines altered; 9.4 follows 9.3 at the end of Layer 9, before its Examples; no earlier text cites a §9.4.
- Cross-roadmap citations resolved: 1 (AutomorphicFormsOnReductiveGroups §2.2).
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged by this pull request): 15 `sorry` warnings, nothing else. Nothing changes outside the folders the pull request owns.
- Earlier review: it left no finding; the folder is unchanged since the head it read, so its two small corrections and two format notes stand and are restated above after rechecking. The description's statements about this folder (§9.4 added for AutomorphicFormsOnReductiveGroups, whose declaration stays; merge order this pull request → #4355 → #4629) agree with the head.

Overlap check: read LieHighestWeightPartII, AdoIwasawa, ClassicalGroups; nothing shared (ClassicalGroups' central characters are of the group `GL_n`, not of `Z(U(L))`).

Source independence: changed passages only; 7 passages compared (the set-up, the two items, the three Checks, the consumer sentence) with 1 source (EtingofRepresentationsLieGroups Theorem 14.1, Remark 14.2, §14.2), none shared beyond the formula `w(λ+ρ)−ρ`; largest share EtingofRepresentationsLieGroups, about 13 of about 45 locators by a pattern count; contents not compared, since no layer is added, removed or reordered.

Research link: §9.4 is Harish-Chandra's parametrization of the characters of `Z(U(𝔤))` for reductive `𝔤` (Etingof 2024, Theorem 14.1 and Remark 14.2), which AutomorphicFormsOnReductiveGroups §2.2 uses for infinitesimal characters of Harish-Chandra modules of real reductive groups; this rests on the README's consumer sentence, that roadmap's §2.2 and the Etingof text.

## Not verifiable

- Nothing in the changed passages. HumphreysIntroLieAlgebras, BourbakiLie78 and GoodmanWallachSymmetry are cited only in untouched text and are settled as uncertified.

Automatic checks set aside as false positives: the report of elaborated signatures says that `[IsTriangularizable K H L]` looks dropped from `invariantForm_isSymm_iff_tits_sign` and `serreLift_injective_of_base`; both elaborated types contain it, written `LieModule.IsTriangularizable K ↥H L`, so no hypothesis was lost (the comparison missed the namespace prefix).

## Source issues

- none

## For the human reviewers

- none
