# Review of FineStructureOfL (pull request #7262 at 21181fe)
**Verdict:** needs changes

**Summary.** Changes are needed, for two findings. First, Lemma 8.8 and Corollary 8.13 use the fine ultrapower `Ult_n(M; E)` for extenders that §4.2's definition of `Ult_n` does not cover. Second, three headline theorems from the Summary can be stated at the pins but are missing from `Suggested.lean`, and its docstring does not say why. There are eight small corrections and two format notes, none blocking. No source text could be read legally, so no locator was checked against its source. The two questions for the human reviewers concern that unread text.

## R01 (P2) — Lemma 8.8 and Corollary 8.13 apply `Ult_n(M; E)` to extenders for which §4.2 does not define it

An implementer cannot state Lemma 8.8, or Corollary 8.13 in its boundary case, against the README's own definition. The covering-lemma consumer needs that boundary case.

§4.2 (lines 478–479) says: "Define `Ult_n(M; E)` for `n`-sound `M` with `ρ_n(M) > σ(E)`". Lemma 8.8 (lines 487–490) assumes only `ρ_n(M̄) > κ` and `ν ≤ sup π''(M̄ ∩ On)`, and those hypotheses allow `σ(E) > ρ_n(M̄)`. Take `n = 1` and `ρ_1(M̄) < M̄ ∩ On`, and set `ν = π(ρ_1(M̄)) + 1`. This `ν` is at most `sup π''(M̄ ∩ On)`, because it equals `π(ρ_1(M̄) + 1)`. For `a = {π(ρ_1(M̄))}`, the least `μ` with `a ⊆ π(μ)` is `ρ_1(M̄) + 1`. So `σ(E) ≥ ρ_1(M̄) + 2 > ρ_1(M̄)`, and `Ult_1(M̄; E)` is not defined by §4.2.

The second problem is at the boundary. Corollary 8.13 (lines 505–507) says that `Ult_n` is well-founded "when `ρ_n(M) ≥ σ(E)`". That includes `σ(E) = ρ_n(M)`, which happens when the `μ_a` are cofinal in the limit ordinal `ρ_n(M)`, and there §4.2 defines nothing. ZeroSharpAndTheCoveringLemma §3.3 applies Corollary 8.13 to the ultrapowers allowed by its Proposition 3.11, including the case `ρ_n(J_α) ≥ β̄`, which is this boundary.

The fix is to use one domain throughout. One option: define `Ult_n(M; E)` whenever every `μ_a < ρ_n(M)`, that is `σ(E) ≤ ρ_n(M)`; use that in 8.13; and add to Lemma 8.8 the hypothesis `ν ≤ sup π''ρ_n(M̄)`, which forces every `μ_a < ρ_n(M̄)`. The other option: keep `>` and narrow 8.13 and 8.8 to match. Choose whichever the source states.

## R02 (P2) — Three headline theorems from the Summary can be stated at the pins but are absent from `Suggested.lean`, and the docstring does not name them

As written, the acceptance test omits headlines that the Summary lists, and a reader cannot tell whether they were judged unstatable. The Summary (lines 15–21) lists:

- (a) Lemma 1.4 for every transitive `U`;
- (b) a `Σ₁` Skolem function that is uniform in `α`;
- (c) a `Σ₁` map from the finite subsets of `α` (Lemma 1.17: from `α`) onto `J_α`.

The file states (a) only for `U = J_α` (`sep_subset_jensen_add_omega`), and states neither (b) nor (c). The docstring (lines 18–22) sets aside only predicates, reducts and the higher projecta of Layers 2–4. Lemma 1.17 is exactly what ZeroSharpAndTheCoveringLemma §3.2 uses for Corollary 3.13.

None of the three needs a new carrier. Each one, written against this module, elaborates:

- (a): for `U.IsTransitive`, `{y | ∃ k f x, IsRud f ∧ (∀ i, x i ∈ insert U U) ∧ y = f x ∧ y ⊆ U} = (definableSubsets U : Set ZFSet.{0})`.
- (c): a `Σ₁` formula with parameters in `jensen α` that defines a function from `α` onto `jensen α`, in the style of `exists_sigma_uniformization`.
- (b), one formula at a time: for each `Σ₁` formula `φ` there is a `Σ₁` formula `ψ` that uniformizes `φ` in every `jensen α` with `α` a limit.

The soundness half of 5.1 (Summary line 34) is also neither stated nor named in the docstring.

The fix is to add (a), (b) and (c). For (b), either state the single coded formula of Theorem 1.15, or state the per-formula form and name the coded form in the docstring together with the coding it lacks. Also add the soundness of `J_α` to the docstring's list of what is not stated, and say that the missing ingredient is the reducts.

## C01 — The Check of §0.3 on `S_{ω+1}` argues with iterated singletons of `ω`, but `ω ∉ S_{ω+1}`

The conclusion, that `S_{ω+1}` is not closed under `x ↦ {x}`, is true, but the stated reason does not prove it (lines 167–169). `S_{ω+1}` consists of the values `F_i(a, b)` with `a, b ∈ V_ω ∪ {V_ω}`. Those values are finite sets, cofinite subsets of `V_ω`, `V_ω`, `{V_ω}`, `∅`, and sets of pairs or triples. `ω` is none of these: it is infinite, it is not cofinite in `V_ω`, and it contains `∅`, which is not a pair. Start the chain of singletons at `S_ω = V_ω`, which has rank `ω` and is in `S_{ω+1}`.

## C02 — The last bullet of §0.2 needs §0.3, which itself needs §0.2

The bullet "an amenable structure `⟨J_λ, B⟩` (§0.3) is closed under the functions rudimentary in `B`" (line 139) uses `J_λ` and its closure under rudimentary functions from §0.3. §0.3's needs line lists §0.2, so adding §0.3 to §0.2's needs would create a cycle, and leaving it out makes §0.2 look schedulable when it is not. Move the bullet to the end of §0.3.

## C03 — Three sections use the transitive collapse without listing TransitiveModelsAndAbsoluteness §4.1

§2.6 (the standard witness is a transitive collapse, line 388), §3.2 (the well-founded part of the term model, line 445) and §4.2 (the well-founded part of `Ult_0`, line 476) all rely on TransitiveModelsAndAbsoluteness §4.1. That section appears in the supplier contracts and the Conventions, but on no needs line. Add `TransitiveModelsAndAbsoluteness §4.1` to the needs lines of those three sections.

## C04 — Six definitions are given only by a locator into Schindler–Zeman

The README cites these definitions without stating them:

- Q-formulas (§1.5, line 240);
- witnesses (§2.6, line 387);
- the Skolem functions `h^{n+1}_M` (§2.3, lines 339–341);
- the coherency, uniformity and normality conditions on an extender (§4.1, lines 461–462);
- close extenders (§4.3, line 496);
- `λ`-complete extenders (§4.4, line 505).

So the hypotheses of Theorems 8.2, 8.4, 8.10 and Lemma 8.14 cannot be read from the roadmap itself. State each condition in the README's own words where it is first used.

## C05 — `<*` is defined on finite sets of ordinals, but `P^n_M` consists of sequences of them

§2.4 (lines 359–361) defines `p_n(M)` as the `<*`-least element of `P^n_M`. Since the intervals `[ρ_{i+1}, ρ_i)` are disjoint and decreasing, comparing `⋃_i p(i)` under `<*` and comparing the sequences lexicographically from `p(0)` give the same order. Say which one is meant, for example "a sequence `p` is compared through `⋃_i p(i)`".

## C06 — §1.6 gives no source for its three statements

`L_α ⊆ J_{ω·α} ⊆ L_{ω·α}`, `J_α = L_α` when `ω·α = α`, and `⋃_λ J_λ = L` (lines 263–267) form a headline, but they carry no locator. Give one.

## C07 — §4.1's "`M`-ultrafilter" is not the notion that MeasurableCardinalsAndUltrapowers §3.1 defines under the same name

MeasurableCardinalsAndUltrapowers §3.1 requires `M` to be a transitive model of ZFC, `U` to be `M`-complete, and no singleton to be in `U`. §4.1 (lines 457–460) requires none of these. ZeroSharpAndTheCoveringLemma uses both notions. A clause in §4.1 saying how this one differs would prevent a reader from conflating them.

## C08 — `metadata.toml` lacks `core = true`

The roadmap builds logic, and logic is a core area under "Say whether it is core" in the content repository's README. Its suppliers TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers carry the key on main. Workers that pick roadmaps for themselves skip a core roadmap that lacks it.

## N01 — `Suggested.lean` imports the `Suggested` modules of TransitiveModelsAndAbsoluteness and ConstructibleUniverse

These are lines 6–7. The prototype may import only Mathlib and `TauCeti.*` modules. As it stands, the meaning of `ordinalOf_jensen`, `sep_subset_jensen_add_omega` and the 1.6 theorems depends on ConstructibleUniverse's restated definitions. Restating, under their names, the few definitions it uses (`IsLevySigma`, `IsSigmaElementary`, `IsCardinalIn`, `ordinalOf`, `definableSubsets`, `constructible`, `constructibleUniverse`), as ZeroSharpAndTheCoveringLemma's prototype does, would remove the imports.

## N02 — Apart from `jensen`, no Lean declaration is named in the README

`IsRud`, `basisFn`, `jensenStep`, `IsAcceptable`, `firstProjectum`, `Square` and the theorem names appear only in `Suggested.lean`. Naming each one at its item would let a reader match the prose to the Lean.

## Questions for the author

- What does the label "(I.19)" refer to (§2.3 line 349, §5.2 line 537)? It reads like a numbered display in some text. I could not open Schindler–Zeman to check whether it is theirs.
- Lemma 1.5 (§0.2, lines 135–138) assumes that `x` is transitive and that every element of `U` lies in a transitive element of `U`. But closure of `U` under the functions rudimentary in `B` already puts `x ∩ {z | R(z, p)}` into `U` for every `x ∈ U`. Is a different statement meant, for example one without assuming that `U` is closed under rudimentary functions? I could not compare it with the source.
- In the route of §5.2 (lines 536–540), the relation to be uniformized has its first coordinate `x` in `J_α`, which is not in the reduct. Pulling it back along `h^{n-1}` and pushing the result forward depends on which preimage of `x` is chosen. Which canonical choice of preimage makes the pushed-forward function well defined?

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 Lemma 1.4 (Summary headline) | `U = ∅`, `U = V_ω` | `rud({∅}) = V_ω`; `P(∅) ∩ V_ω = {∅} = Def(∅)` | holds | R02 (missing from the Lean file) |
| 0.2 Lemma 1.5 | non-transitive `x ∈ J_ω` | `{z ∈ x : φ} = x ∩ {z : R}` is rudimentary in `x` and the parameters | holds; hypotheses stronger than needed | question |
| 0.3 the hierarchy `S` | `n = 0, 1`, `ω`, `ω + 1` | `S_0 = ∅`, `S_1` finite, `S_ω = V_ω`; every value `F_i(a, b)` in `S_{ω+1}` listed, none equals `ω` | holds | C01 |
| `sep_subset_jensen_add_omega` | `α = 0` | left side `J_ω ∩ P(∅) = {∅}`; `definableSubsets ∅ = {∅}` (take `k = 0`) | holds | none |
| `jensen_add_omega` | `α = 0`, arity `k = 0` | no arity-0 `IsRud` function (no base constructor at `Fin 0`); `rud({∅}) = V_ω = J_ω` | holds | none |
| `ordinalOf_jensen` | `α = ω`, `ω·2` | `V_ω ∩ On = ω`; `J_{ω·2} ∩ On = ω·2`; successor `α` excluded | holds | none |
| `basisFn` against README 0.1 | each `i < 15` | cases 0–14 agree term by term; `pairLeft`/`pairRight` are `∅` off pairs | agree | none |
| 1.1 amenability | `⟨J_ω, ω⟩`; `⟨J_{ω·2}, B⟩`, `B ⊆ ω` not definable over `V_ω` | `ω ∩ x` finite, in `V_ω`; `B ∩ ω = B ∉ J_{ω·2}` | definition separates the two | none |
| 1.3 `Σ₁` Skolem function | `φ = ∃v (v ∈ a)` at `a = ∅`, `{∅}` | undefined at `∅`; value `∅` at `{∅}` | holds | R02 (missing) |
| 1.3 Lemma 1.17 | `α = ω` | Ackermann coding gives a `Δ₁` bijection from `ω` onto `V_ω` | holds | R02 (missing) |
| `exists_eq_jensen_of_isSigmaElementary` | `X = ∅`; `X = ω + 1 ⊆ J_{ω·2}` | `∅` excluded by the `Σ₁` sentence `∃x (x∈x → x∈x)`; `ω + 1` is only `Σ₀`-elementary and not a level | holds | none |
| 1.4: `M̄` is amenable | `Π₂` sentence `∀x ∃y (y = B ∩ x)` | the `Σ₁` instance at `π(x̄)` reflects down by `Σ₁`-elementarity | holds | none |
| `IsAcceptable` | `τ = 0`, `τ` finite | subsets of a finite `τ` lie in `J_ω ⊆ J_ξ`, so the premise fails | vacuous, as intended | none |
| 1.5 Corollaries 1.25–1.27 | `ρ` a limit cardinal of `M` | `P(x) ∩ M ⊆ J_{μ⁺}`, `μ = |x|^M`, `μ⁺ < ρ`, so `P(x) ∩ M ∈ J_ρ` | ZC holds | none |
| 1.6, three Lean theorems | `α = 0, 1, ω + 1, ω^ω, ω₁` | `L_1 = {∅} ⊆ V_ω ⊆ L_ω`; `ω·ω^ω = ω^ω`, `ω·ω₁ = ω₁`, `ω·ω = ω² ≠ ω` | holds | C06 |
| `isCardinalIn_firstProjectum` | `J_ω`, `J_{ω₁}`, `J_{ω·2}` | `ρ = ω = α`; `ρ(J_{ω₁}) = ω₁`; `ρ(J_{ω·2}) = ω`, a cardinal there; true without acceptability (injection argument) | holds | none |
| 2.2 `P_M`, `R_M`, Lemma 2.7 | `M = J_ω` | `P = R = {∅}`; `A^∅ ∩ (ω × ω)` infinite, not in `V_ω` | consistent | none |
| 2.3 `ρ_n`, `Γ^n` | `M = J_ω` | `ρ_n = ω` for every `n`; `Γ^1 = {⟨∅⟩}` | holds | none |
| 2.4 `<*` Check | `{1}` vs `{0,2}`; `{0,1}` vs `{2}` | `max △ = 2` lies in the second set both times | true | C05 |
| 2.5 `rΣ_{n+1}` | identity on a sound `J_α` | restricts to identities of the reducts, which are `Σ₁` | holds | none |
| 3.1 Lemmas 3.1–3.3 | `π = id`, `p̄ = p` | extension is `id`, unique, `Σ₁` | holds | none |
| 3.2 Lemma 4.2 | `π = id` | strong; `M = M̄` | holds | none |
| 4.2 Definition 8.6 against Lemma 8.8 | `n = 1`, `ν = π(ρ_1(M̄)) + 1` | `μ_a = ρ_1(M̄) + 1` for `a = {π(ρ_1(M̄))}`; `σ(E) ≥ ρ_1(M̄) + 2` | `Ult_1` undefined | R01 |
| 4.3 Theorem 8.10 | `E` short | `σ(E) = κ + 1 < ρ_n(M)`, since `κ < ρ_n` and `ρ_n` is a limit | inside §4.2's domain | none |
| 4.4 Corollary 8.13 | `σ(E) = ρ_n(M)`, a limit | covered by 8.13's `≥`, not by §4.2's `>` | inconsistent | R01 |
| 4.4 Lemma 8.14 | `ν = sup π''ρ` | `μ_a < ρ` for every `a`; `λ < κ` | holds | none |
| `exists_sigma_uniformization` | `n = 1`; `α = ω` | the `Σ₁` Skolem function gives `f`; `ψ ⊆ φ` and `dom ψ = dom φ` | holds | none |
| `Square` | `C_ν` with limit points `μ ≤ κ` | trimming to `(κ, ν)` keeps club, order type and coherence; then no `μ ≤ κ` is a limit point | equivalent to textbook `□_κ` | none |
| `square_of_forall_mem` | `κ = ℵ₀` excluded; `ν ∈ S` with `ν ≤ κ` | `□_ω` holds trivially; `J_ν ≺ J_{κ⁺}` forces `ν > κ`, since `κ` is the largest cardinal of `J_{κ⁺}` | holds | none |

- Source locators checked against the text: 0 of about 100 (see Not verifiable). Venues verified from Crossref records: Jensen, Ann. Math. Logic 4 (1972) 229–308; Schindler–Zeman, "Fine Structure", Handbook of Set Theory, Springer, pp. 605–656; Devlin, *Constructibility*, Springer 1984.
- Library declarations opened at the pins: Mathlib `IsClub` (SetTheory/Cardinal/Cofinality/Club.lean:42), `DirSupClosed` (Order/DirSupClosed.lean:48), `BoundedFormula.encoding` (ModelTheory/Encoding.lean:277), `Ordinal.limitRecOn` (SetTheory/Ordinal/Arithmetic.lean:154), `Ordinal.toZFSet` (SetTheory/ZFC/Ordinal.lean:300), `ZFSet.range/sep/prod/pair` (SetTheory/ZFC/Basic.lean); Tau Ceti `ZFSet.IsSurjFunc`, `ZFSet.IsInjFunc` (ModelTheory/SetTheory/Function.lean:90–96), `BoundedFormula.IsDeltaZero` (ModelTheory/SetTheory/DeltaZero.lean:147). No Mathlib or Tau Ceti declaration covers rudimentary functions, the `J` hierarchy, projecta or `□`.
- Cross-roadmap citations resolved: 13. Elaboration: `lake env lean` on `Suggested.lean` gives 12 `sorry` warnings and nothing else. `#check @` of all 16 statements and definitions agrees with the README, with no binder lost. One-tactic probes (`simp`, `unfold; simp`) fail on six theorems, so none is padding.
- Dependency check: `depcheck: 54 roadmaps, 180 edges, 0 problem(s)`. Section check: 7 UNRESOLVED lines for AdmissibleSets §§0.4 and 2.1 (set aside below), no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- No change outside the three folders of the pull request; no machine path, process word or `set_option` in the folder.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AdmissibleSets §0.4 | yes, at the AdmissibleSets pull request head | yes: `set⁺` and its `Δ₀` formulas | open roadmap declared in the description |
| 0.2 | AdmissibleSets §§0.4, 2.1 | yes | yes: `Def(X, a)` | |
| 1.1 | TransitiveModelsAndAbsoluteness §§1.1–1.2 | yes, main | yes, for `set`; the `set⁺` versions are owned here | |
| 1.1 | AdmissibleSets §0.4 | yes | yes | |
| 1.5 | TransitiveModelsAndAbsoluteness §§0.2, 2.1 | yes | yes: `IsCardinalIn`, satisfaction criteria for the axioms | |
| 1.6 | AdmissibleSets §2.1; ConstructibleUniverse §§0.2–0.3 | yes | yes: `L_α`, the class `L` | |
| 4.4 | TransitiveModelsAndAbsoluteness §0.4 | yes | yes: `H_κ` | |
| 5.3 | ConstructibleUniverse §0.3 | yes | yes: `constructibleUniverse` | |
| Scope | AdmissibleSets §2.4; ConstructibleUniverse §3.4 | yes | yes: condensation for `L_α`; diamond | |
| Conventions | TransitiveModelsAndAbsoluteness §4.1 | yes | yes: transitive collapse | C03 |

Downstream use: Jensen's covering lemma (ZeroSharpAndTheCoveringLemma §§3.2–3.5), 6 clauses: soundness of `J_α` → §5.1; `Σ₁` surjection of `κ` onto `J_κ` → §1.3 (Lemma 1.17); condensation → §1.4; term model → §3.2; `ℵ₀`-completeness of the derived extender → §4.4 (Lemma 8.14); well-foundedness of `Ult_n` at `ρ_n = σ(E)` → no provider (R01).
Downstream use: `□_κ` under `V = L` (§5.3, `square_of_forall_mem`), 7 clauses: `V = L` → ConstructibleUniverse §0.3; `κ` uncountable → Mathlib `Cardinal`; club → Mathlib `IsClub`; order type at most `κ` → `Square`; `S`, `α(ν)`, `n(ν)` → §§0.3, 2.3; weakly `rΣ` maps and interpolation → §§2.5, 4.2; standard witnesses → §2.6.
Downstream use: `Σ_n` uniformization (§5.2), 5 clauses: `J_α` → §0.3 `jensen`; `Σ_n` → TransitiveModelsAndAbsoluteness §1.1 `IsLevySigma`; `R^{n-1} ≠ ∅` → §§2.3, 5.1; pullback is `Σ₁` → §2.3 (Lemma 5.6); `Σ₁` uniformization on the reduct → §1.3.

Overlap check: read TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers, HanfNumbers, Forcing (main), AdmissibleSets, OrdinalNotationsAndGoodstein, ConstructibleUniverse and ZeroSharpAndTheCoveringLemma (open). Shared: `Def` and `L_α` (AdmissibleSets §2.1 owns them; cited here); condensation for `L_α` (AdmissibleSets §2.4 owns it; this roadmap's §1.4 is condensation for `J`-structures); `M`-ultrafilters (MeasurableCardinalsAndUltrapowers §3.1 owns the ZFC-model notion; §4.1 here is a different notion, C07). No other object is shared. Ownership against the open roadmap pull requests was checked by searching their heads for the objects.

Source independence: 0 passages compared, because no source text could be read legally. Largest share: Schindler–Zeman, about 93 of 100 numbered locators. Contents were compared through the item numbers the README cites, not the table of contents itself. Layers 0–1 split Schindler–Zeman §1; Layer 2 merges §§2, 5, 6, 7 out of order; Layer 3 merges §§3, 4 and items 5.8–5.11. Layer 4's sections follow §8's items in order, an order forced by their needs lines. Result: independent.

Research link: Layers 1–4 and §5.1 supply the soundness of `J_α`, condensation, the extension of embeddings and the fine ultrapowers on which the proof of Jensen's covering lemma runs (README Summary; ZeroSharpAndTheCoveringLemma §§3.1–3.5, after Mitchell). §§5.2–5.3 are Jensen's `Σ_n` uniformization and `□_κ` in `L` (Jensen 1972, Theorems 3.1 and 5.2, as cited in the README).

Scope: mainstream mathematics — headline targets are in Jensen, Ann. Math. Logic 4 (1972) 229–308, and Schindler–Zeman, "Fine structure", Handbook of Set Theory (Springer, 2010), pp. 605–656. Venues verified from the DOIs' Crossref records. No source author matches the pull request's author. Field: set theory (math.LO).

## Not verifiable

- Every Schindler–Zeman locator, and through them the hypotheses of the sampled targets 0.2, 1.1–1.3, 2.1–2.3, 2.5, 3.1–3.2, 4.2–4.4, 5.1–5.2: the DOI resolves only to Springer, which is paywalled. The sources service refused the preprint URL in the References because it names no author. The operator's local sources hold no copy.
- Jensen 1972, Lemma 1.8, Theorems 3.1 and 5.2: the DOI and the ScienceDirect page are paywalled for the service; no local copy.
- Devlin, *Constructibility*, pp. 158ff., and Jech, Chapter 27: Springer, paywalled; not fetched.
- The wording comparison of the copyright check: no source text available.

Automatic checks set aside as false positives: the section check's seven unresolved citations of AdmissibleSets §§0.4 and 2.1. The check reads only main, where AdmissibleSets is absent. Both sections exist, with the content cited, at the head of the open pull request that adds AdmissibleSets, which the description names as a dependency.

## Source issues

- none

## For the human reviewers

- Not tested: Schindler–Zeman, which carries about 93 of the 100 locators (README References, line 637), could not be read. The wording was not compared with it, and the arrangement was compared only through the item numbers the README cites.
- Licence: the References (line 640) point to a preprint at ivv5hpp.uni-muenster.de/u/rds/. The sources service could not confirm that it is an author's own page, so it was not read. A human may classify the host.
