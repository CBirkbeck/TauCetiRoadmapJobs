# Review of ZeroSharpAndTheCoveringLemma (pull request #7262 at 50642ef)
**Verdict:** needs changes

**Summary.** Four findings block acceptance. Two are mathematical. First, Proposition 3.11's projectum test for when `Ult_n(J_α, π, β)` is defined is false as stated, because nothing ties `α` to `κ̄`. Second, 3.5 lists Lemma 3.17 as a target but never states it, and the scope section draws a boundary at that lemma. The other two concern suppliers and the Lean file. 0.2 says Tau Ceti already builds the Ehrenfeucht–Mostowski models, but at the pin it does not: they are planned in HanfNumbers §§2.3–2.4, which nothing in this roadmap cites. And two headline clauses that can be stated at the pins are missing from `Suggested.lean`. There are also eight small corrections and three format notes, none blocking. Left for a human: none of the cited sources could be read, so the wording and arrangement checks against them were not made.

## R01 (P2) — 3.5 lists "Lemma 3.17" as a target without stating it, and the scope boundary for the strong covering lemma depends on it.

An implementer cannot tell what 3.5 asks for at this item. A reader cannot tell what "the strong covering lemma beyond Lemma 3.17" (Scope and ownership, line 490) excludes. The item at line 428 consists of `**Lemma 3.17**;` and nothing else. Lemma 3.17 is not stated anywhere else in the README or in `Suggested.lean`, and the first commit of the file named it the same way, also without a statement. The smallest repair is to state Lemma 3.17 in words, with its hypotheses. Alternatively, drop the item and rephrase the scope line without it.

## R02 (P2) — Proposition 3.11 is false as stated: with no hypothesis relating `α` to `κ̄`, it contradicts the definition of "defined" two sentences above it, in both directions.

Anyone who formalises 3.11 as written states a false lemma, and the route of Lemma 3.12 needs the corrected version. By 3.1, `Ult_n(J_α, π, β)` is defined when every subset of an ordinal `ν < κ̄` with `sup π''ν < β` that lies in `C_n(J_α)` lies in `J_κ̄`. Take `κ̄ = κ = ω·2`, `π` the identity and `β = ω + 1`, so `β̄ = ω + 1`.

- At `α = ω·3`, `n = 0`: `ρ_0(J_{ω·3}) = ω·3 > β̄`, so 3.11 says the ultrapower is defined. But `J_{ω·3}` contains the theory of `J_{ω·2}`, a subset of `ω` that is not in `J_{ω·2}`, so it is not defined.
- At `α = ω`: `J_ω ⊆ J_{ω·2}`, so it is defined, while `ρ_0 = ω < β̄`.

The route of Lemma 3.12 (line 349) takes "`(α, n)` lexicographically largest with `Ult_n(J_α, π, κ)` defined". Under the definition this maximum exists: `Ult_0` fails at every level after the first one that adds a subset of some `δ < κ̄`. Under 3.11 as written it does not exist, because every `α ≥ κ̄` qualifies at `n = 0`.

The repair is to add to 3.11 (or to the setting of 3.1) the standing hypothesis on the levels considered: presumably `κ̄ ≤ α` and `κ̄` a cardinal in `J_α`, whatever Mitchell's §3 assumes there (I could not open it).

## R03 (P2) — 0.2 and the Tau Ceti contract say that Tau Ceti builds the Ehrenfeucht–Mostowski models `M(T, X)`. At the pin it does not, and the roadmap that plans them, HanfNumbers (§§2.3–2.4), is cited on no Needs line.

An implementer looking for `M(T, X)` will not find it, and the supplier edge to the roadmap that plans it is missing. Two places make the claim. The first bullet of 0.2 (lines 101–103) credits existence and uniqueness of `M(T, X)` to "Tau Ceti's `TauCeti.ModelTheory.Infinitary.EM` from the HanfNumbers roadmap". The From Tau Ceti contract (lines 510–511) consumes "the Ehrenfeucht–Mostowski term models" of that module.

At the pinned Tau Ceti, `ModelTheory/Infinitary/EM/` holds only `Indiscernible`, `Template`, `SkolemTower` and `SkolemTemplate`. The docstring of `SkolemTemplate` describes the file as the interface to a stretching construction, and that construction is not in the folder. The term model and the stretching are HanfNumbers §2.3 ("The Ehrenfeucht–Mostowski term model") and §2.4 (`exists_emModel`), on main and not yet realised.

The repair is to cite HanfNumbers §§2.3–2.4 on 0.2's Needs line and in a From HanfNumbers contract, and drop the claim about Tau Ceti. HanfNumbers builds the model from Skolem templates over fragments of `L_{ω₁ω}`. So either add a sentence on how a blueprint with the Skolem terms of 0.1 is read as such a template, or state the first-order construction here.

## R04 (P2) — Two clauses of the summary's headline theorems can be stated at the pins but are absent from `Suggested.lean`.

The acceptance test does not test them.

- Summary line 17: `L_γ ≺ L_δ` for `γ < δ` in `I`.
- Summary line 24: if `0#` does not exist, every singular cardinal is singular in `L`. This does not follow from the stated `constructibleSucc_eq_of_not_zeroSharpExists`, and `isRegularIn_aleph_omega_iff` covers only `ℵ_ω`.

Both elaborate against the file's own carriers. The first uses the form ConstructibleUniverse uses for reflection:

```lean
theorem silverIndiscernibles_elementary {I : Set Ordinal.{0}} (hI : SilverIndiscernibles I)
    {γ δ : Ordinal.{0}} (hγ : γ ∈ I) (hδ : δ ∈ I) (hγδ : γ < δ) :
    ∃ f : constructible γ ↪ₑ[Language.set] constructible δ, ∀ x, (f x : ZFSet.{0}) = x := sorry

theorem not_isRegularIn_of_not_zeroSharpExists (h : ¬ ZeroSharpExists) {κ : Cardinal.{0}}
    (hκ : ℵ₀ ≤ κ) (hsing : κ.ord.cof < κ) : ¬ IsRegularIn constructibleUniverse κ.ord := sorry
```

The repair is to add both; the names are only suggestions.

## C01 — The first item of 1.4 has neither a locator nor a route, although the prototype `ZeroSharpExists` and so every Lean headline rest on it.

The converse direction takes real work. From a class with the four properties one builds a blueprint with Properties I–IV, and remarkability comes from Fodor's lemma on `I ∩ κ` for a regular `κ ∈ I`. I checked that the equivalence holds. I also checked that the definition pins down its class: `I \ {γ₀}` and `{γ_λ | λ limit}` fail the definability clause. I would add the source's locator and a one-line route.

## C02 — The summary calls `0#` "the unique *remarkable*" blueprint, but the uniqueness proved (Lemma 7.17, §1.3) is among blueprints with Properties I–IV.

1.2 defines remarkability as Property IV alone. I would write "the unique well-founded, unbounded and remarkable blueprint (Properties I–IV)".

## C03 — 0.2's route and the AdmissibleSets contract (line 515) cite AdmissibleSets §2.2 for `|L_γ| = |γ|`, but that section gives it only as the reason for its admissibility claim.

ConstructibleUniverse §0.2 states it as a target, with the prototype `card_constructible`. I would cite that instead.

## C04 — `Cardinal.power`, named on 4.2's Needs line and in the Mathlib contract, is not a declaration of the pinned Mathlib.

Exponentiation there is the instance `Cardinal.instPowCardinal`, with the lemma `Cardinal.power_def`.

## C05 — The summary (line 39) says Layer 3 proves the covering lemma "following Mitchell's presentation of Jensen's proof".

The plan is meant to be the roadmap's own. I would write "by Jensen's argument with suitable sets and witnesses to unsuitability" and keep the locators.

## C06 — The route of 3.2 applies MeasurableCardinalsAndUltrapowers §3.1, whose `M`-ultrafilters require `M ⊨ ZFC`.

Neither 3.2's Needs line nor Layer 3's Dependencies lists ConstructibleUniverse §2.2. 2.1 does.

## C07 — The last item of 0.2 (`L_κ ⊨ ZFC` for every inaccessible `κ`) belongs to ConstructibleUniverse's subject, and its route reuses the proofs of that roadmap's §§1.2 and 2.2 rather than citing a statement.

ConstructibleUniverse is in this pull request, so the statement could sit there (Layer 1 or 2) and be cited from here. Otherwise, add a sentence saying where it belongs.

## C08 — The Conventions (line 65) say Mitchell is cited by the numbering of his Handbook chapter, while the References (line 552) say the preprint's numbering is the one cited.

I would make the two agree.

## N01 — `Suggested.lean` imports the `Suggested` modules of TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers and ConstructibleUniverse.

The house rule admits only Mathlib and `TauCeti.*` modules, although many roadmaps on main also import other roadmaps' modules.

## N02 — The module docstring says the blueprint `0#`, its models and the suitable sets are "specified in the README only".

I would name the missing carrier (the Ehrenfeucht–Mostowski model `M(T, X)`), and say that "`0#` is not constructible" is therefore not stated.

## N03 — `ErdosOmegaOne` and the eleven theorem names of `Suggested.lean` appear nowhere in the README.

Naming each at its section would let a reader match the prose to the Lean.

## Questions for the author

- The route of 2.1 says "Iterating gives decreasing classes `M_α` with fixed points `ρ_α`". What is iterated? If it is the ultrapower by the derived `L`-ultrafilter `U`, which section gives the well-foundedness of its iterates, and how is `U` shown to be iterable? MeasurableCardinalsAndUltrapowers §§3.2 and 4.3 are not on the Needs line. If it is the map `j_U` composed with itself, a clause saying so would settle it. I could not open Kanamori–Magidor §10 to see Paris's argument.
- Do Lemma 3.22 and Proposition 3.23 assume that `0#` does not exist? 3.5 states that hypothesis only for its last item. I could not open Mitchell's chapter.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `χ`, `WO_χ` | `α = ω·2`; `α` with `L_α ⊨ ZF`, `x, y ∈ L_β` | `ω·2` has no limit `δ ∈ (ω, ω·2)`, but `L_{ω·2} ⊭ ZF`, so excluded; otherwise `δ = β+ω < α`: `χ(x,y) ⟺ x <_L y` | holds | none |
| 0.2 blueprint of `Y` | `Y` finite; first `ω` Silver indiscernibles in `L_{ℵ₂}` | finite excluded by "infinite"; gives `0#` | holds | none |
| 0.2 `M(T, X)` existence | Tau Ceti `Infinitary/EM/` at pin | 4 files, no term model or stretching; HanfNumbers §§2.3–2.4 plan it | supplier wrong | R03 |
| 0.2 Theorem 7.0, one 2-colouring per arity | countably many formulas per arity | formula `k` coded into its own arity, so homogeneity per arity gives indiscernibility | holds | none |
| 1.1 Lemma 7.8 | `M(T, ω₁)`, collapse `L_δ` | reals = union of reals of `M(T, n)`, countable; `δ ≥ ω₁` holds all constructible reals | holds | none |
| 1.2 Lemma 7.13, Cor 7.14 | `T = 0#`, `ξ = ω, ω₁`; `κ = ℵ₁ < λ = ℵ_ω` | `γ_ω` countable, `γ_{ω₁} = ω₁`; `L_{ℵ₁} ≺ L_{ℵ_ω}` (matches Check of 1.3) | holds | none |
| 1.3 Theorem 7.21 route | `κ` least with `κ → (ω₁)^{<ω}_2` | inaccessible, `L_κ ⊨ ZFC`, Theorem 7.0 on `L_κ` gives `ω₁` indiscernibles | holds | none |
| 1.4 / `SilverIndiscernibles` | `I∖{γ₀}`; `{γ_λ : λ limit}`; converse direction | `γ₀ = t(γ₁…)` plus shift and Property IV gives `γ₀ = γ₁`; Fodor on `I∩κ` gives Property IV | holds | C01 |
| 1.5 `|P(α)∩L| = |α|`, Check | `α = ω, ω₁`; `V = L` | `ℵ₀`; `(ℵ₂)^L < ℵ₂` so `ℵ₁`; `ℵ₁` is a successor in `L = V` | holds | none |
| 2.1 / Lean Kunen iff | shift `γ_ξ ↦ γ_{ξ+1}`; `j_U`; any Lean `j` | crit `γ₀` countable vs `κ`; replacement via `ZFSet.image` and `Classical.allZFSetDefinable` | holds | question |
| 2.2 / `zeroSharpExists_of_isMeasurable` | `κ = ℵ₀` | MCU `IsMeasurable` requires `ℵ₀ < κ`; without it `0#` would be a ZFC theorem | holds | none |
| `ErdosOmegaOne` / `zeroSharpExists_of_erdosOmegaOne` | `μ = ℵ₀, ℵ₁`; order type vs size | no `H` of size `ℵ₁`, so false; `ω₁ ↛ (ω₁)²₂`; subsets of homogeneous sets are homogeneous | holds | none |
| 3.1 Prop 3.11 | `π = id` on `J_{ω·2}`, `β = ω+1`, `α = ω·3, ω` | `ρ₀ = ω·3 > β̄` yet a new real; `ρ₀ = ω < β̄` yet defined | fails | R02 |
| 3.2 Lemma 3.12 route | lexicographically largest `(α, n)` | exists under the definition `(α₀, n)`; none under 3.11 as written | inconsistent | R02 |
| 3.2 first case | `U` from `π`, `M`-completeness | `s ∈ L` coded in `P(μ)∩L ⊆ J_κ̄`, `π(s)` pointwise below crit | holds | C06 |
| 3.3 weak covering bound | `x = ∅`; `cf ω₁ > ω` | `|Y| = 2^{ℵ₀}`; `ω₁` closure steps catch countable sequences | holds | none |
| 3.4 Lemma 3.19 vs Cor 3.21 | `Y` closed under `ω`-sequences | a witness is an `ω`-sequence from `X ⊆ Y`, so it is in `Y`; none exists | consistent | none |
| 3.5 covering / Lean superset | `x = ∅`, `x` countable, `|x| = ℵ_ω` | `y = ω₁`, `ℵ₁ = max 0 ℵ₁`; `y ∪ ω₁`; `ℵ_ω`; Lemma 3.17 empty | holds | R01 |
| `silverIndiscernibles_unique` | `I, I'` both Silver | same blueprint (7.17); `M(0#, κ) ≅ L_κ` two ways, identity on transitive `L_κ`, so `I∩κ = I'∩κ` | holds | none |
| `isInaccessibleIn_of_zeroSharpExists` | `κ = ℵ₁` | TMA `IsStrongLimitIn`: `f ∈ L` lands in `P(β)∩L`, the right relativisation | holds | none |
| `card_powerset_inter_of_zeroSharpExists` | `α = ω` | `ℵ₀` | holds | none |
| `constructibleSucc_eq_of_not_zeroSharpExists` | `κ = ℵ_ω`; `κ = ℵ₀, ℵ₁` | `ℵ_{ω+1}`; excluded (`cof` equals `κ`) | holds | R04 |
| `isRegularIn_aleph_omega_iff` | both sides | `0#` gives `ℵ_ω` inaccessible in `L`; `¬0#` makes the singular `ℵ_ω` singular in `L` | holds | none |
| `covering_or_inaccessible` | `κ = ℵ₁` | the disjuncts come from 3.5 and 1.5 | holds | none |
| `power_cof_eq_of_not_zeroSharpExists` | `2^{cf λ} ≥ λ`; `λ = ℵ_ω` | `λ^{cf λ} = 2^{cf λ} > λ` (König), max agrees; `ℵ_{ω+1}` vs `2^{ℵ₀}` matches Check 4.2 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ConstructibleUniverse §1.3 | yes | yes | KP absoluteness |
| 0.1 | ConstructibleUniverse §1.4 | yes | yes | `V = L` sentence |
| 0.1 | ConstructibleUniverse §1.5 | yes | yes | `levelFormula`, `satFormula` |
| 0.1 | ConstructibleUniverse §2.1 | yes | yes | uniform `ψ` |
| 0.2 | AdmissibleSets §2.1 | yes (open head) | yes | `L_α` |
| 0.2 | AdmissibleSets §2.2 | yes (open head) | partly | cardinality only as a reason; C03 |
| 0.2 | ConstructibleUniverse §1.2 | yes | proof reused | C07 |
| 0.2 | ConstructibleUniverse §2.2 | yes | proof reused | C07 |
| 1.1 | TransitiveModelsAndAbsoluteness §4.1 | yes | yes | collapse |
| 1.1 | ConstructibleUniverse §1.3 | yes | yes | |
| 1.1 | ConstructibleUniverse §1.4 | yes | yes | transitive KP model with `σ` is `L_δ` |
| 1.5 | ConstructibleUniverse §3.2 | yes | yes | |
| 2.1 | TransitiveModelsAndAbsoluteness §4.1 | yes | yes | |
| 2.1 | TransitiveModelsAndAbsoluteness §5.2 | yes | yes | critical point |
| 2.1 | TransitiveModelsAndAbsoluteness §5.3 | yes | yes | |
| 2.1 | MeasurableCardinalsAndUltrapowers §3.1 | yes | yes | `M`-ultrafilter, characterization |
| 2.1 | ConstructibleUniverse §1.1 | yes | yes | reflection |
| 2.1 | ConstructibleUniverse §1.3 | yes | yes | collapse is `L` |
| 2.1 | ConstructibleUniverse §2.1 | yes | yes | |
| 2.1 | ConstructibleUniverse §2.2 | yes | yes | `L ⊨ ZFC` |
| 2.2 | MeasurableCardinalsAndUltrapowers §1.2 | yes | yes | `IsMeasurable` |
| 2.2 | MeasurableCardinalsAndUltrapowers §1.4 | yes | yes | `IsRamsey` |
| 2.2 | MeasurableCardinalsAndUltrapowers §2.2 | yes | yes | `M_U` inner model |
| 2.2 | MeasurableCardinalsAndUltrapowers §2.3 | yes | yes | critical point `κ` |
| 2.2 | ConstructibleUniverse §1.3 | yes | yes | `L^{M_U} = L` |
| 3.1 | FineStructureOfL §2.3 | yes | yes | projecta, Lemma 5.4 |
| 3.1 | FineStructureOfL §2.4 | yes | yes | `M^n` |
| 3.1 | FineStructureOfL §2.5 | yes | yes | Lemma 5.13 |
| 3.1 | FineStructureOfL §3.2 | yes | yes | term model |
| 3.1 | FineStructureOfL §5.1 | yes | yes | soundness |
| 3.2 | MeasurableCardinalsAndUltrapowers §3.1 | yes | yes | needs `L ⊨ ZFC`; C06 |
| 3.2 | FineStructureOfL §1.3 | yes | yes | Lemma 1.17 |
| 3.2 | FineStructureOfL §1.4 | yes | yes | |
| 3.2 | FineStructureOfL §2.3 | yes | yes | |
| 3.2 | FineStructureOfL §5.1 | yes | yes | |
| 3.2 | ConstructibleUniverse §0.3 | yes | yes | |
| 3.2 | ConstructibleUniverse §1.3 | yes | yes | |
| 3.2 | ConstructibleUniverse §1.4 | yes | yes | |
| 3.3 | TransitiveModelsAndAbsoluteness §0.4 | yes | yes | `H_κ` |
| 3.3 | TransitiveModelsAndAbsoluteness §3.3 | yes | yes | Löwenheim–Skolem in `H_θ` |
| 3.3 | FineStructureOfL §4.4 | yes | yes | Lemma 8.14 (`λ = ω`), Cor 8.13 |
| 3.4 | TransitiveModelsAndAbsoluteness §0.4 | yes | yes | |
| 3.4 | TransitiveModelsAndAbsoluteness §3.3 | yes | yes | |
| 3.4 | FineStructureOfL §2.4 | yes | yes | |
| 3.4 | FineStructureOfL §4.2 | yes | yes | |
| 3.5 | TransitiveModelsAndAbsoluteness §0.4 | yes | yes | |
| 3.5 | TransitiveModelsAndAbsoluteness §3.3 | yes | yes | |
| 4.1 | TransitiveModelsAndAbsoluteness §0.2 | yes | yes | relative predicates |
| 4.2 | ConstructibleUniverse §3.3 | yes | yes | GCH in `L` |

- Downstream use: Jensen's covering lemma, 5 clauses: `¬0#` → `ZeroSharpExists` (this file, 1.4); set of ordinals → Mathlib `ZFSet`, `Ordinal.toZFSet`; `y ∈ L` → ConstructibleUniverse §0.3 `constructibleUniverse`; `x ⊆ y` → Mathlib; `|y| = max(|x|, ℵ₁)` → Mathlib `ZFSet.card`, `Cardinal.aleph`.
- Downstream use: Kunen's theorem, 4 clauses: `0#` → `ZeroSharpExists`; `L` as a structure → TransitiveModelsAndAbsoluteness §0.1 `instStructureClass`; elementary embedding → Mathlib `FirstOrder.Language.ElementaryEmbedding`; nontrivial → `∃ x, j x ≠ x`.
- Downstream use: singular cardinal hypothesis, 5 clauses: `¬0#` → `ZeroSharpExists`; singular → Mathlib `Ordinal.cof`; power → Mathlib `Cardinal.instPowCardinal`; successor → `Order.succ`; max → Mathlib.
- Overlap check: read AdmissibleSets, HigherRecursionTheory, MeasurableCardinalsAndUltrapowers, TransitiveModelsAndAbsoluteness, HanfNumbers. Shared: the Ehrenfeucht–Mostowski term model (owner HanfNumbers §§2.3–2.4, not cited: R03); `L_α` and `|L_α| = |α|` (AdmissibleSets §2.1, ConstructibleUniverse §0.2); `L`-ultrafilters (MeasurableCardinalsAndUltrapowers §3.1, cited). `0#`, Silver indiscernibles, Kunen's theorem for `L` and the covering lemma are owned here only (MeasurableCardinalsAndUltrapowers excludes `0#` and Erdős cardinals).
- Dependency check: `depcheck: 47 roadmaps, 153 edges, 0 problem(s)` (no UPWARD, no CYCLE). ConstructibleUniverse, FineStructureOfL and AdmissibleSets are not in the merge order yet.
- Source locators checked against a text: 0. The 15 sampled targets are listed under Not verifiable. Venues of Kanamori–Magidor, Mitchell, Schindler–Zeman and Silver were confirmed by DOI through Crossref.
- Library declarations opened at the pins: Mathlib `IsClub` (`SetTheory/Cardinal/Cofinality/Club.lean`), `ZFSet.card`, `ZFSet.image`, `BoundedFormula.encoding`, `TuringReducible`. Tau Ceti `Theory.zf`/`Theory.zfc` (`ModelTheory/SetTheory/ZFC.lean`), `IsHomogeneousOn`, `IsIndiscernibleOn` (`Infinitary/EM/Indiscernible.lean`), `BoundedFormula.toOmega` (`Infinitary/Syntax.lean`), and the EM folder. `Cardinal.power` is absent.
- Supplier declarations opened: TransitiveModelsAndAbsoluteness `IsCardinalIn`, `IsRegularIn`, `IsStrongLimitIn`, `IsInaccessibleIn`, `IsInnerModel`, `IsCriticalPoint`; MeasurableCardinalsAndUltrapowers `IsMeasurable` (with `ℵ₀ < κ`), `IsRamsey`; ConstructibleUniverse `constructible`, `constructibleUniverse`, `constructibleSucc`, `isInnerModel_constructibleUniverse`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the eleven `sorry` warnings. A scratch file with `#check @` for all 16 declarations shows types that match the README; the file has no `variable` block, so no binder is lost. The two statements of R04 elaborate.
- Automatic checks: the import rule (N01) is real. The bare `import Mathlib` note is not raised.
- Source independence: 0 passages compared with 0 sources, because no cited text was readable. Largest share Kanamori–Magidor 1978, about 34 of 67 locators (Mitchell about 28). Contents not compared, because the table of contents could not be read.
- Research link: Layers 3–4 are Jensen's covering lemma and its consequences for singular cardinals (Devlin–Jensen 1975; Mitchell, Handbook of Set Theory 2010), the prototype of the core-model covering lemmas the Scope section names. Layers 1–2 are Silver 1971 and Kunen's theorem (Kanamori–Magidor 1978, §§7 and 10). This rests on the README.
- Scope: mainstream mathematics — headline targets are stated in Silver, Ann. Math. Logic 3 (1971); Kanamori–Magidor, Springer LNM 669 (1978); Mitchell, Handbook of Set Theory, Springer (2010); Schindler–Zeman, same Handbook. Venues were verified by DOI through Crossref. Field: set theory. No cited author is the pull request's author.

## Not verifiable

- Kanamori–Magidor 1978 (0.2, 1.1–1.5, 2.1, 4.1: Definitions 7.1–7.2, 7.5, 7.20, Lemmas 7.3–7.19, Theorems 7.0, 7.21, 7.22, 7.25, §10, §29). The sources service refused Kanamori's BU copy because the URL names no author; the Springer DOI is paywalled.
- Mitchell 2010 (3.1–3.5, 4.2: Definitions 3.2, 3.8, 3.14, 3.15, 3.18, Propositions 3.9, 3.11, 3.16, 3.23, Lemmas 3.10, 3.12, 3.17, 3.19, 3.22, Corollaries 3.13, 3.20, 3.21, Theorems 1.1, 2.1). The preprint at people.clas.ufl.edu is on an unclassified host and its URL names no author; the Springer DOI is paywalled.
- Schindler–Zeman 2010 (Lemma 1.17, Lemma 8.14, Corollary 8.13 via FineStructureOfL): Springer, paywalled.
- Silver 1971: Elsevier DOI, paywalled for the service.
- Devlin–Jensen 1975: Springer LNM, paywalled.
- Jech 2003, Chapters 17–18: Springer book, no legal copy.

## Source issues

- none

## For the human reviewers

- Not tested: no text of any cited source was readable. This includes Kanamori–Magidor (about 34 of 67 locators) and Mitchell (about 28), so the wording comparison and the comparison of the layers with their tables of contents were not made.
- Licence: the References cite Mitchell's preprint at people.clas.ufl.edu/wjm/files/covering.pdf. The sources service does not classify that host and could not confirm that it is the author's own page.
