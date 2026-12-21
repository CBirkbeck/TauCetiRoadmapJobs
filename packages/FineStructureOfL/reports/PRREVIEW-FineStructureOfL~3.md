# Review of FineStructureOfL (pull request #7262 at 5365504)
**Verdict:** needs changes

**Summary.** Changes are needed, for two findings. Lemma 8.14 in §4.4 presents `λ < κ` as a consequence of its hypotheses, which it is not, and without it the conclusion fails. The route of §5.3 takes the standard witnesses of the levels `J_α` as elements of those levels, that is, the solidity of `J_α`, which no section states. Both findings of the previous review are repaired. There are one small correction and one format note, neither blocking, and one question for the author. No source text could be read legally, so no locator was checked against its source; the two questions for the human reviewers concern that.

## R01 (P2) — In Lemma 8.14, `λ < κ` does not follow from the closure of `H̄` under `λ`-sequences; it has to be a hypothesis

An implementer who reads the parenthesis as written must prove an implication that is not a theorem, and the lemma itself is false without `λ < κ`.

§4.4 (lines 576–579) assumes "`H̄` transitive and closed under `λ`-sequences, `κ = crit π` (so `λ < κ`)". Closure under `λ`-sequences does not bound the critical point from below. Let `κ'` be supercompact. By Magidor's characterization there are `γ < α < κ'`, `η > κ'⁺⁺` and an elementary `j : V_α → V_η` with critical point `γ` and `j(γ) = κ'`. Then `π = j↾H_{γ⁺⁺} : H_{γ⁺⁺} → H_{κ'⁺⁺}` is elementary and not the identity, `θ = κ'⁺⁺` is regular, and `H̄ = H_{γ⁺⁺}` is transitive and closed under `γ`-sequences. So every hypothesis holds with `λ = γ = crit π`.

The conclusion then fails. Take `M = J_{γ⁺+ω}` and `ρ = γ⁺`, so `H_ρ^M = J_{γ⁺} ⊆ H̄` and `ν = sup π''ρ > γ`. In the derived extender, `E_{{ξ}}` is principal at `{ξ}` for `ξ < γ`, and `μ_{{γ}} = γ`, so every member of `E_{{γ}}` is a subset of `[γ]^1`. For the sequence `({ξ}, {{ξ}})`, `ξ < γ`, followed by `({γ}, [γ]^1)`, of length `γ`, a map `τ` as in Definition 8.11 has `τ(ξ) = ξ` for `ξ < γ` and `τ(γ) < γ`, so it is not order-preserving. The extender is not `γ`-complete.

For `λ = ℵ₀`, the case ZeroSharpAndTheCoveringLemma §3.3 uses, `λ < κ` does hold, because every natural number and `ω` are definable. The smallest change: replace "(so `λ < κ`)" by the hypothesis "and `λ < κ`".

## R02 (P2) — The route of §5.3 uses the solidity of the levels `J_α`, and no section states it

The route cannot be carried out from the targets of the roadmap: one of its inputs is nowhere a target.

§5.3 (lines 639–641) proves that `D_ν` is unbounded "through a countable hull containing the standard witnesses of §2.6". A hull in `J_{α(ν)}` can contain `W^{μ,p}` only if `W^{μ,p} ∈ J_{α(ν)}`, and by Definitions 7.5 and 7.10 of §2.6 (lines 436–438) that membership is the solidity of `J_{α(ν)}`. The same hypothesis is what transfers the standard parameter to the collapse of the hull: Lemma 7.12 (lines 456–459) assumes "`M` is `n`-solid with the standard witnesses of each `M^k`, `k < n`, in the range of `π`", and the definition of `D_ν` requires `σ(p_{n+1}(J_{α(ν̄)})) = p_{n+1}(J_{α(ν)})`. Theorems 8.7 and 8.10 also assume `(n+1)`-solidity, so their solidity clauses are never applicable to a level of `L` either.

§5.1 (lines 591–594) and the Summary state only that every `J_α` is acceptable and sound. The smallest change: add to §5.1 the target that every `J_α` is `n`-solid for every `n > 0`, with its locator in Schindler–Zeman's section on `L`, add §2.6 to the needs line of §5.1, and name it in the route of §5.3. I could not open the source to give the item number.

## C01 — Witnesses, close extenders and Lemma 8.12 are still given only by a locator

Four of the six definitions the previous review listed are now stated. Two are not: "Define *witnesses* (Definition 7.1)" in §2.6 (line 435) and "Define *close* extenders (Definition 8.9)" in §4.3 (line 562). Lemmas 7.2, 7.4, 7.6 and 7.8 and Theorem 8.10 have these notions in their hypotheses, so they cannot be read from the roadmap. §4.4 (line 573) also asks to "Prove **Lemma 8.12**" without saying what it states; the parenthesis that follows reads as the statement of Corollary 8.13. State the two definitions and Lemma 8.12 in the README's own words.

## N01 — In Theorems 8.7 and 8.10 the map `π` is not named

§4.2 defines `π_E` for `Ult_0(M; E)` only (line 543). Theorem 8.7 (line 550) and Theorem 8.10 (line 565) use `π` for the ultrapower map `M → Ult_n(M; E)`; a clause naming it where `Ult_n` is defined would settle which map is meant.

## Previous findings

- R01 — repaired: §4.2 now defines `Ult_n(M; E)` "for `n`-sound `M` with `σ(E) ≤ ρ_n(M)`, that is, with `μ_a < ρ_n(M)` for every `a`"; Lemma 8.8 assumes `ν ≤ sup π''ρ_n(M̄)`, which gives `μ_a < ρ_n(M̄)` (some `ξ < ρ_n(M̄)` has `π(ξ) > max a`); Corollary 8.13 uses the same domain.
- R02 — repaired: `rud_inter_powerset_eq_definableSubsets`, `exists_uniform_sigma_one_uniformization` and `exists_sigma_one_surjection` are stated, and the module docstring names the coded form of Theorem 1.15, the soundness of `J_α` and Layers 3–4 as not statable, with what each lacks.
- C01 — repaired: the Check of §0.3 now starts the chain of singletons at `S_ω = V_ω = F_1(V_ω, ∅)`.
- C02 — repaired: the bullet on amenable structures closes §0.3.
- C03 — repaired: TransitiveModelsAndAbsoluteness §4.1 is on the needs lines of §§2.6, 3.2 and 4.2.
- C04 — partly repaired: Q-formulas, `h^{n+1}_M`, the extender conditions and `λ`-completeness are stated; witnesses and close extenders are not (C01 above).
- C05 — repaired: §2.4 says a sequence is compared through `⋃_{i<n} p(i)`.
- C06 — partly repaired: §1.6 now has a route for its three statements; it still has no locator. Not raised again.
- C07 — repaired: §4.1 says how its `M`-ultrafilter differs from that of MeasurableCardinalsAndUltrapowers §3.1.
- C08 — not repaired: deferred (D01)
- N01 — repaired: `Suggested.lean` imports only Mathlib and two Tau Ceti modules and restates the seven definitions.
- N02 — repaired: each Lean declaration is named at its item in the README.

## Deferred findings

- D01 — stands

## Questions for the author

- §5.2 (lines 603–605) says that `J_α` has a `Σ_n` Skolem function that is `Σ_n^{J_α}` and that the `Σ_n` hull of `X` "is the image of `ω × X^{<ω}` under it". If the function is `Σ_n` in a parameter `q` (the route takes `p ∈ R^{n-1}_{J_α}`), its image on `ω × X^{<ω}` is a `Σ_n`-elementary substructure containing `X ∪ {q}`, so it is the hull of `X ∪ {q}`. Is a parameter-free `Σ_n` Skolem function meant for `n > 1`, or the hull of `X ∪ {q}`? I could not open Jensen's §3 to compare.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 rudimentary functions, `IsRud` | arity 0; constant `ω`; `x ∉ y` | no arity-0 `IsRud` function; rud functions keep `V_ω` in `V_ω`; `{x} \ y ≠ ∅` iff `x ∉ y` | holds | none |
| 0.1 `basisFn` against the README list | `F_3`, `F_6`, `F_7`, `F_8`, `F_11`–`F_14` | triple is `⟨a, ⟨b, c⟩⟩`; `F_13` is the non-singleton element of `F_12`, `F_14` that of `F_11` | agree | none |
| 0.2 Lemma 1.4, `rud_inter_powerset_eq_definableSubsets` | `U = ∅` | `rud({∅}) = V_ω`; subsets of `∅`: `{∅}`; `Def(∅) = {∅}` with `k = 0` | holds | none |
| 0.2 Lemma 1.5 | `U` rud closed, `B ∩ u ∈ U` | `x ∩ {z : R(z, p)}` is rudimentary in `B`; `U` is closed under `x ↦ x ∩ B` | holds | none |
| 0.3 `jensenStep`, `jensen` | `S_1` | `S_1 = {∅, {∅}, {{∅}}, {∅,{{∅}}}, {{∅},{∅,{{∅}}}}}`, five elements, transitive | holds | none |
| 0.3 Check on `S_{ω+1}` | `F_1(V_ω, ∅)` | `= V_ω`, rank `ω`; ranks in `S_{ω+1}` at most `ω + 4` | true | none |
| 0.3 `jensen_add_omega`, `ordinalOf_jensen`, `sep_subset_jensen_add_omega` | `α = 0`; `α = ω` | `S_ω = V_ω = rud({∅})`; `V_ω ∩ On = ω`; `J_ω ∩ P(∅) = {∅} = Def(∅)` | holds | none |
| 1.1 `J`-structures | `⟨J_ω, ω⟩` | `ω ∩ x` finite, in `V_ω`: amenable | holds | none |
| 1.3 `exists_uniform_sigma_one_uniformization` | `φ = (y ∈ x)` at `x = ∅`, `{∅}` | no `y` at `∅`; `<_J`-least `y = ∅` at `{∅}`; `ψ ⊆ φ`, same domain | holds | none |
| 1.3 Lemma 1.17, `exists_sigma_one_surjection` | `α = ω`; `X = α` in the hull | Ackermann bijection `ω → V_ω`; hull of `α` collapses to `J_α` with `π↾α = id` | holds | none |
| 1.4 `exists_eq_jensen_of_isSigmaElementary` | `X = ∅`; `X = ω + 1 ⊆ J_{ω·2}` | `∅` fails a `Σ₁` sentence true in `J_α`; `ω + 1` is `Σ₀`- but not `Σ₁`-elementary | holds; Check true | none |
| 1.5 Q-formulas | downward, `Σ₁` map; upward, cofinal | `∃v ⊇ π(ū) ψ` is `Σ₁`, reflects; `u ⊆ π(ū)`, `π(v̄) ⊇ u` | holds | none |
| 1.5 `IsAcceptable`, Corollaries 1.25–1.27 | `τ` finite; `ρ = ω₁^M`; `ρ` a limit cardinal | premise fails for finite `τ`; ranges of size `< ρ` in `J_ρ`; power sets in `J_ρ` | holds | none |
| 1.6, three Lean theorems | `α = 0, 1, ω^ω, ω₁`; `α = ω` | `∅ ⊆ ∅`; `L_1 = {∅} ⊆ V_ω ⊆ L_ω`; `ω·ω^ω = ω^ω`; `ω·ω = ω² ≠ ω` | holds | none |
| 2.1 `firstProjectum`, Lemma 2.2 | `J_ω`; `J_{ω₁}`; `ρ = α` | `ρ = ω` (`ω` itself is `Σ₁`, not in `V_ω`); `ρ(J_{ω₁}) = ω₁`; `α` is `Δ₀`, not a member, so `ρ ≤ α` | holds | none |
| 2.2 `P_M`, `R_M` | `ρ = α` | `[ρ, α) = ∅`, `P_M = R_M = {∅}` | consistent | none |
| 2.4 `<*` and the comparison of sequences | `{1}` vs `{0,2}`; `{0,1}` vs `{2}` | `max △ = 2 ∈ b` both times; the largest difference lies in the least `i` | Check true; lexicographic from `p(0)` | none |
| 2.6 solidity against 5.3 | `W^{μ,p} ∈ M` | this membership is Definition 7.5; no section proves it for `J_α` | unowned input | R02 |
| 3.1 Lemmas 3.1–3.3 | `π = id`, `p̄ = p` | extension `id`, unique, `Σ₁` | holds | none |
| 3.2 Lemma 4.2 | `π = id` | `id` is strong; `M = M̄` | holds | none |
| 4.1 extender conditions | derived extender, `a ⊆ κ`, `a = {κ}` | `μ_a = max a + 1`, `E_a` principal at `a`; `μ_{{κ}} = κ`, no singleton in `E_{{κ}}` | holds | none |
| 4.2 Lemma 8.8 | `ν ≤ sup π''ρ_n(M̄)` | `ξ < ρ_n(M̄)` with `π(ξ) > max a` gives `μ_a ≤ ξ` | `Ult_n` defined | none |
| 4.3 Theorem 8.10 | `E` short | `σ(E) = κ + 1 ≤ ρ_n(M)` since `κ < ρ_n(M)` | inside the domain | N01 |
| 4.4 Lemma 8.14 | `λ = ℵ₀`; `λ = γ = crit π`, `π = j↾H_{γ⁺⁺}` | `ω` fixed; sequence `({ξ},{{ξ}})`, `({γ},[γ]^1)` forces `τ(γ) < γ` | false at `λ = κ` | R01 |
| 5.1 `isAcceptable_jensen` | `α = ω`; `ξ = ω`, `τ` finite | no limit `ξ < ω`; no new subset of a finite `τ` in `J_{ω·2}` | holds | none |
| 5.2 `exists_sigma_uniformization` | `n = 1`; route for `n > 1` | §1.3 alone; least preimage under `h^{n-1}` makes `f(x)` depend on `x` only | holds | question |
| 5.3 `Square`, `square_of_forall_mem` | `κ = ℵ₀`; `μ ≤ κ` | cofinal `ω`-sequences give `□_ω`; trimming `C_ν` to `(κ, ν)` removes limit points `≤ κ` | Check true; equivalent to `□_κ` | R02 (route) |

- Source locators checked against the text: 0 of 100 numbered locators (see Not verifiable). Venues read from the DOIs' Crossref records: Schindler–Zeman, "Fine Structure", Handbook of Set Theory, Springer, 2010, pp. 605–656; Jensen, Ann. Math. Logic 4 (1972), 229–308.
- Library declarations opened at the pins: Tau Ceti `ZFSet.IsInjFunc`, `ZFSet.IsSurjFunc` (ModelTheory/SetTheory/Function.lean), `ZFSet.instStructureCoe` (ModelTheory/SetTheory/ZFSet.lean), `IsDeltaZero` and `IsDeltaZero.realize_embedding` (ModelTheory/SetTheory/DeltaZero.lean), `Theory.zfc` (ModelTheory/SetTheory/ZFC.lean), `Language.set`; Mathlib `IsClub`, `Order.IsSuccLimit`, `BoundedFormula.encoding`, `Language.sum`, `LHom.sumInl`. Neither library has rudimentary functions, the `J` hierarchy, projecta or `□`.
- Cross-roadmap citations resolved: 14 (table below). The seven restated definitions agree with TransitiveModelsAndAbsoluteness and ConstructibleUniverse at `u = 0`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 15 `sorry` warnings and nothing else. `#check @` of all 36 declarations agrees with the README, no binder lost. With `simp` and with `rfl` in place of `sorry`, all 15 theorems fail: none is padding.
- Dependency check: `depcheck: 60 roadmaps, 212 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. All automatic checks passed.
- No change outside the three folders of the pull request. The title and description agree with the head for this folder.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | ConstructibleUniverse §0.1 | yes, in this pull request | yes: `Def X`, defined in its Conventions, with its properties in §0.1 | |
| 0.3 | ConstructibleUniverse §0.1 | yes | yes | |
| 1.1 | TransitiveModelsAndAbsoluteness §§1.1–1.2 | yes, main | yes for `set`; the `set⁺` versions are targets of §1.1 here | |
| 1.5 | TransitiveModelsAndAbsoluteness §§0.2, 2.1 | yes | yes: `IsCardinalIn`; satisfaction of the axioms | |
| 1.6 | ConstructibleUniverse §§0.1–0.3 | yes | yes: `Def`, `L_α`, the class `L` | |
| 2.1 | TransitiveModelsAndAbsoluteness §0.2 | yes | yes | |
| 2.6, 3.2, 4.2, 5.3 | TransitiveModelsAndAbsoluteness §4.1 | yes | yes: the collapsing map | |
| 4.1 (prose) | MeasurableCardinalsAndUltrapowers §3.1 | yes, main | yes: ZFC model, `M`-complete, no singleton | |
| 4.4 | TransitiveModelsAndAbsoluteness §0.4 | yes | yes: `H_κ` | |
| 5.3 | ConstructibleUniverse §0.3 | yes | yes: `constructibleUniverse` | |
| Scope | AdmissibleSets §§0.3, 0.4, 2.4 | yes, at the head of the open pull request that adds it | yes: `ordinalOf`, `set⁺`, condensation for `L_α` | prose only, on no needs line |
| Scope | ConstructibleUniverse §3.4 | yes | yes: diamond | |

Downstream use: Jensen's covering lemma (ZeroSharpAndTheCoveringLemma §§3.1–3.3, its supplier contract), 6 clauses: soundness of `J_α` → §5.1; `J_α = h^{n+1}''ρ_{n+1}` → §2.3 (Lemma 5.4); `Σ₁` map of `κ` onto `J_κ` → §1.3 (Lemma 1.17), `exists_sigma_one_surjection`; condensation → §1.4; term model → §3.2; `ℵ₀`-completeness and well-foundedness → §4.4 (Lemma 8.14 at `λ = ℵ₀`, where `λ < κ` holds; Corollary 8.13).
Downstream use: `□_κ` under `V = L` (§5.3, `square_of_forall_mem`), 8 clauses: `V = L` → ConstructibleUniverse §0.3; `κ` uncountable → Mathlib `Cardinal`; club → Mathlib `IsClub`; order type at most `κ` → `Square`; `α(ν)`, `n(ν)` → §§0.3, 2.3; weakly `rΣ` maps and interpolation → §§2.5, 4.2; standard parameters → §2.4; standard witnesses in `J_α(ν)` → no provider (R02).
Downstream use: `Σ_n` uniformization (§5.2, `exists_sigma_uniformization`), 5 clauses: `J_α` → §0.3 `jensen`; `Σ_n` → `IsLevySigma`; `R^{n-1} ≠ ∅` → §§2.3, 5.1; pullback is `Σ₁` → §2.3 (Lemma 5.6 and the `Δ₁` reduction); `Σ₁` uniformization on the reduct → §1.3.

Overlap check: read TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers, HanfNumbers (main), AdmissibleSets, Forcing, ConstructibleUniverse and ZeroSharpAndTheCoveringLemma (open). Shared: `Def` and `L_α` (ConstructibleUniverse §§0.1–0.2, after AdmissibleSets §2.1; cited here); `set⁺` with its `Δ₀` formulas and the ordinal of a set (AdmissibleSets §§0.4 and 0.3 own them; AdmissibleSets is still a pull request, so §§0.3–0.4 here state them with a sentence naming that owner); condensation for `L_α` (AdmissibleSets §2.4; §1.4 here is condensation for `J`-structures); `M`-ultrafilters (MeasurableCardinalsAndUltrapowers §3.1 owns the ZFC-model notion; §4.1 here says how its notion differs). No roadmap on main or open states rudimentary functions, the `J` hierarchy, projecta, fine ultrapowers or `□`.

Source independence: 0 passages compared, because no source text could be read legally. Largest share: Schindler–Zeman, about 94 of 100 numbered locators. Contents compared only through the item numbers the README cites: Layers 0–1 split their §1, Layer 2 merges §§2, 5, 6, 7, Layer 3 merges §§3, 4 and items 5.8–5.11 after Layer 2, Layers 4 and 5 take §§8 and 9. Result: independent as far as that comparison goes.

Research link: Layers 1–4 and §5.1 supply soundness of `J_α`, condensation, extension of embeddings and fine ultrapowers for the proof of Jensen's covering lemma (README Summary; ZeroSharpAndTheCoveringLemma §§3.1–3.3, after Mitchell). §§5.2–5.3 are Jensen's `Σ_n` uniformization and `□_κ` in `L` (Jensen 1972, as the README cites it).

Scope: mainstream mathematics — headline targets are in Jensen, Ann. Math. Logic 4 (1972) 229–308, and Schindler–Zeman, "Fine structure", Handbook of Set Theory (Springer, 2010), pp. 605–656; both venues read from the DOIs' Crossref records. No source author matches the pull request's author. Field: set theory.

## Not verifiable

- Every Schindler–Zeman locator, and with them the item numbers and hypotheses of the sampled targets 0.1, 0.3, 1.1, 1.3, 1.4, 1.5, 2.1, 2.4, 2.6, 3.1, 3.2, 4.4, 5.1 and 5.3: the DOI resolves only to Springer, which is paywalled; the preprint URL in the References was refused because it names no author of the work; no local copy. The statements were checked as mathematics (table above), not against the text.
- Jensen 1972, Lemma 1.8, Theorems 3.1 and 5.2: the DOI is paywalled for the sources service; no local copy.
- Devlin, *Constructibility*, pp. 158ff., and Jech, Chapter 27: Springer, paywalled.
- §1.6 (sampled) carries no locator to check.
- The wording comparison of the copyright check: no source text available.

## Source issues

- none

## For the human reviewers

- Not tested: Schindler–Zeman, which carries about 94 of the 100 numbered locators (README References, line 715), could not be read. The wording was not compared with it, and the arrangement only through the item numbers the README cites.
- Licence: the References (line 718) point to a preprint at ivv5hpp.uni-muenster.de/u/rds/. The sources service could not confirm that it is an author's own page, so it was not read. A human may classify the host.
