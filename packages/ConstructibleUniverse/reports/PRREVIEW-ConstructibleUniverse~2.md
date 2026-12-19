# Review of ConstructibleUniverse (pull request #7262 at 21181fe)
**Verdict:** needs changes

**Summary.** The mathematics holds up. Every target, Check and Lean statement tested true on the instances tried, every supplier citation resolves to a section that states what is used, and the file elaborates. Two findings block acceptance. First, the whole roadmap is fixed to `ZFSet.{0}`, although its three suppliers are universe-polymorphic and every statement elaborates verbatim at `ZFSet.{u}`. Second, eleven of the fifteen sections cite no source, and the rest cite only a chapter or a section. There are six small corrections (one vacuous Check, two restatements of AdmissibleSets, one proof-route step that does not follow, one module docstring that is silent about the ZF-only forms, one ownership attribution to Forcing) and two format notes. The human reviewers have to decide on the cross-roadmap imports, and none of the cited texts could be read legally.

## R01 (P2) — The roadmap is stated for `ZFSet.{0}` only, although nothing forces universe 0 and its suppliers are universe-polymorphic

This matters because a consumer that works with `ZFSet.{u}` cannot use this `L`, its minimality, GCH in `L` or Scott's theorem. TransitiveModelsAndAbsoluteness states inner models, and MeasurableCardinalsAndUltrapowers states ultrapowers, for every `u`. So the library this roadmap plans is narrower than the mathematics and than its own suppliers.

The Conventions (lines 51–54) say that everything is stated in universe `0`, and they now add that AdmissibleSets states its Layers 0–2 for `ZFSet.{u}`. The reason that the text before the last revision gave for universe 0 was that AdmissibleSets worked at `ZFSet.{0}`, and that reason no longer holds. The Suggested.lean files of TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers on main, and AdmissibleSets' prototype at its head, are all at `universe u`. I made a copy of the file with `universe u` in place of every `.{0}` and everything else unchanged. That covered the definitions (`definableSubsets`, `constructible`, `ordinalOf`, `constructibleUniverse`, `constructibleRank`, `constructibleSucc`) and the statements of 1.1, 1.2, 1.3, 1.4, 2.1, 2.2, 3.2, 3.3, 3.4 and 4.1. It elaborates at the pins with only `sorry` warnings.

The smallest change is to state the Conventions and `Suggested.lean` for `ZFSet.{u}`, `Ordinal.{u}` and `Cardinal.{u}`. FineStructureOfL and ZeroSharpAndTheCoveringLemma can keep working at `u = 0`, since universe inference specialises the declarations there.

## R02 (P2) — Most targets cite no source, and no citation names a theorem or a page

This matters because an implementer cannot check a hypothesis against a source, and the headline results cannot be checked at all: `L ⊨ ZF`, absoluteness, the axiom of constructibility, choice in `L`, the hull and condensation statements, the bound on constructible subsets and GCH.

Sections 0.1–0.3, 1.1–1.4, 2.2 and 3.1–3.3 cite no source. Sections 1.5 and 2.1 cite "Jech, Chapter 13". Section 3.4 cites "Jensen; Jech, Chapter 13" with no item. Section 4.1 cites Kanamori–Magidor, §2, without an item or a page. Line 76 makes chapter-level citation of Jech the convention.

The smallest change is to give, at each claim a source proves, the theorem or lemma number and printed page. Jech's Chapter 13 numbers its theorems and lemmas; Jensen's paper of 1972 numbers the lemma that gives diamond on a stationary set; for 4.1, use Scott's theorem in Scott 1961 or Kanamori–Magidor's numbered item. Where Jech does not state a target in this form, cite another text that does: the uniform `Σ₁` definitions over limit levels in 1.5, and the order type of `<_L` on `L_{κ.ord}` in 2.1.

## C01 — The second Check of 0.2 cannot fail: no subset of ω is uncountable

The Check at line 117 ("`L_{ω+1}` contains no uncountable subset of `ω`: it is countable") holds for every set whatever, because every subset of `ω` is countable. It therefore tells `L_{ω+1}` from nothing. A Check that could fail would be: some subset of `ω` is not in `L_{ω+1}`, because `L_{ω+1}` is countable and `P(ω)` is not.

## C02 — Section 0.2 restates two facts that AdmissibleSets §2.1 proves

The scope section (lines 445–446) says that this roadmap owns the properties of the levels beyond those of AdmissibleSets §2.1. Section 0.2 nevertheless lists two of those properties as its own targets: `L_α ⊆ L_β` for `α ≤ β` (line 106) and `L_ω = V_ω` (line 108). AdmissibleSets §2.1 proves that the hierarchy is increasing and that `L_ω[a] = V_ω`. Citing AdmissibleSets §2.1 for these two clauses would keep one owner.

## C03 — The first formula of 1.5 is the formula that AdmissibleSets §2.4 already builds

Lines 235–236 ask for a formula `levelFormula(y, γ)` that defines `y = L_γ` over every `L_δ` with `δ > ω` a limit. The route of AdmissibleSets §2.4 begins by proving that a `Σ` formula with exactly this property over every limit level above `ω` exists, and uses it for condensation. Two roadmaps would build the same formula. The text would read better citing AdmissibleSets §2.4 for the limit-level clause and keeping here what is new: the `KP`-class clause and `satFormula`. Alternatively, say in a clause why a second formula is needed.

## C04 — The step to `H(κ)` in the route of 1.3 does not follow as written

Lines 196–200 argue that a `Σ` formula true in `M` is true in every transitive class including `M`, and "in particular" in `H(κ)`. But `H(κ)` is a set and does not include the class `M`, so persistence does not reach it. The conclusion still holds by a different step. The `Δ₀` matrix of the formula holds in `M` at some witness `w`. Choose a regular uncountable `κ` with `w`, `y` and `α.toZFSet` in `H(κ)`, and transfer the matrix to `H(κ)` by `Δ₀` absoluteness (TransitiveModelsAndAbsoluteness §0.1). That sentence can replace the "in particular" one.

## C05 — The module docstring does not say that 1.3 and 1.4 are stated only for models of ZF

`constructible_mem_of_model_zf` (line 97) and the first clause of `exists_constructibility_sentence` (line 107) state for transitive models of ZF what the summary and §§1.3–1.4 state for transitive classes satisfying `KP`. The clause of 1.3 about the sets that `M` believes constructible is not stated at all. The declaration docstrings say "in the form for transitive models of ZF", but the module docstring does not list the `KP` forms as left out or name what is missing: AdmissibleSets' `KP.theory` and its `Δ₁` formula for `y = L_α`, neither of which is at the pins. A sentence in the module docstring would make the acceptance test say what it tests.

## C06 — The scope section assigns to Forcing two things that Forcing does not state

Line 464 places "forcing over `L` and the consistency of `V ≠ L`" in Forcing. Forcing on main forces over transitive ZFC ground sets. Its Cohen forcing gives a generic real outside the ground model (Layer 8, item 3), and its scope puts proof-theoretic independence outside the roadmap. It states neither item named. Either of these wordings would be accurate:
- "are outside this roadmap";
- "Forcing, Layer 8, gives Cohen reals over a transitive ground".

## N01 — Suggested.lean imports two other roadmaps' modules

Lines 7–8 import the Suggested modules of TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers, and the project's rule admits only Mathlib and Tau Ceti modules. The alternative is to restate `ZFClass.IsTransitive`, the structure on a class, `IsCardinalIn`, `IsInnerModel` and `IsMeasurable`, as the file already does for AdmissibleSets' definitions. MeasurableCardinalsAndUltrapowers on main imports TransitiveModelsAndAbsoluteness the same way. Which of the two to do is for the maintainers.

## N02 — Five proposed names are in code font but are declared nowhere

`constructibleLT` (line 261), `levelFormula` and `satFormula` (lines 235–239), `constructibility` (line 219) and `hull` (line 313) are not declared in `Suggested.lean`. Write them in prose, or say that they are proposed names.

## Questions for the author

- The lemma on hulls in 3.4 (lines 397–399) assumes that `L_δ` is admissible and that `δ > κ`. The closure-point argument that gives the club seems to use only that `|hull δ (α ∪ {p})| < κ` and that `κ` is regular. Are these hypotheses kept only for the application at `δ = κ⁺`? I did not try to prove the lemma without them.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 `Def X` basics | `X = ∅`, `{∅}`, `ω` | `Def ∅ = {∅}`; `Def {∅} = {∅,{∅}} = P({∅})`; `Def ω` has ≤ ℵ₀·ℵ₀ members, `P(ω)` has 2^ℵ₀ | holds, Checks true | none |
| 0.1 `card_definableSubsets` | `X` infinite; `X = {∅}` | `|X| ≤ |Def X| ≤ ℵ₀·|X^{<ω}| = |X|`; at `{∅}`: 2 ≠ 1, so `ℵ₀ ≤ card X` is needed | holds | none |
| 0.2 levels | `α = n, ω, ω+1, ω₁` | `L_n = V_n`; `|L_{ω+1}| = ℵ₀ < |V_{ω+1}|`; `V_{ω+1} ∈ V_{ω₁}` is uncountable, every member of `L_{ω₁}` is countable | holds | C02 |
| 0.2 second Check | any set | every subset of ω is countable, so the Check is true of every level and of `P(ω)` | vacuous | C01 |
| 0.3 `mem_constructible_iff` | `α = 0`, successor, limit, `x ∉ L` | `α = 0`: both sides false; `x ∈ L_{γ+1}` ⇒ rank ≤ γ; `x ∉ L`: `sInf ∅ = 0`, conjunct false | holds | none |
| 0.3 Check on ranks | `α.toZFSet`, `L_α` | both lie in `L_{α+1} ∖ L_α` (`L_α`'s members have rank < α), so both ranks are α | true | none |
| 1.1 `isClub_setOf_constructible_elementary` | `β = 0, n, ω, γ+1` | 0: empty structure fails `∃x, x = x`; n: finite size; ω: infinity; `γ+1`: `L_γ` includes every member | holds | none |
| 1.2 Check | `β = ω` | `L ⊨` Infinity and `L_ω` does not, so `L_ω ⊀ L`; `L_ω = V_ω` is admissible (AdmissibleSets §0.2) | true | none |
| 1.3 absoluteness | `M = V_ω`, `H(ℵ₁)`, an inner model | `V_ω ∋ L_n = V_n`; `o(H(ℵ₁)) = ω₁`, believed-constructible = `L_{ω₁}`; ZF ⇒ KP via the rank of the least witness | holds | C04 |
| 1.4 `exists_constructibility_sentence` | `V_κ` inaccessible; `∅`; `M = L` | `V_κ ⊨ σ ⇔ V_κ = L_κ`; `∅ = L_0` satisfies σ vacuously; `L ⊨ σ` from clause 2 and `isInnerModel_constructibleUniverse` | holds; ZF form only | C05 |
| 1.5 uniform formulas | `δ = ω·2` (not admissible); `δ = ω` | stages for `γ < δ` lie in `L_{γ+ω} ⊆ L_δ`; `δ = ω` is excluded (`L_ω` has no `ω`) | holds | C03 |
| 2.1 `<_L` | ordinals; `L_ω`; `L_{κ.ord}` | `α <_L β ⇔ α < β` by rank; order type of `L_ω` is ω; initial segments `L_α` of size <κ give type κ.ord | holds | none |
| 2.1 `exists_constructible_wellOrder` | rank preorder as `r` | not total on a rank, so not a well-order; needs initial segments in `L` and a uniform ψ | not vacuous | none |
| 2.2 `exists_isSurjFunc_constructible` | `α = 3` | `|L_3| = |V_3| = 4 > 3`, so `ω ≤ α` is needed; for infinite α, `|L_α|^L = |α|^L` | holds | none |
| 3.1 hulls | `Y = ∅`; a chain | `hull δ ∅` = parameter-free definable elements, contains ∅, countable; finite parameters give union over chains | holds | none |
| 3.2 `mem_constructible_succ_card` | `α = ω`; `α = n` | `ω`: lands in `L_{ω₁}` (Check); `n`: `x ⊆ n` gives `x ∈ L_{n+1}`, so the hypothesis is harmless | holds | none |
| 3.2 `mem_constructible_constructibleSucc` | `κ = ω` | `constructibleSucc ω = ω₁^L ≤ ω₁`; collapse of the hull is in `L` with a surjection from ω | holds | none |
| 3.3 `two_power_eq_succ_of_forall_mem` | `κ = ℵ₀`; consistency of `hVL` | `2^ℵ₀ = ℵ₁`; `ZFSet.powerset` is the full power set; in `L`, `V_κ = L_κ` for inaccessible κ, so `hVL` is satisfiable | holds, not vacuous | none |
| 3.3 Check on `constructibleSucc` | κ an infinite cardinal of `L` | `(succ κ.card).ord > κ` is a cardinal of V, hence `IsCardinalIn L` | true | none |
| 3.3 `exists_bijection_powerset_constructibleSucc` | IsInjFunc, IsSurjFunc at the pin | both mean a function with the stated domain and codomain, injective or onto; the pair is a bijection in `L` | holds | none |
| 3.4 Check | `S = Iio ω₁` | each `X ⊆ ω` equals some `A_α` with `α > ω`, an injection `P(ω) → ω₁`, hence CH | true | none |
| 3.4 `exists_diamond_of_forall_mem` | `IsClub` on `Iio κ.ord` | `IsClub` is `DirSupClosed ∧ IsCofinal`; least upper bounds in an initial segment agree with Ordinal's, so it is the usual club | holds | none |
| 3.4 lemma on hulls | `δ = κ⁺` | closure points of `α ↦ sup(hull(α∪{p}) ∩ κ)` form a club, since `|hull| < κ` and κ is regular | holds | question |
| 4.1 `exists_not_mem_of_isMeasurable` | Check under `V = L` | `M_U` is an inner model with `M_U ≠ univ` (MeasurableCardinalsAndUltrapowers §§2.2–2.3); `L ⊆ M_U` (1.3), so some set is outside `L` | holds | none |
| All declarations at `ZFSet.{u}` | copy of the file with `universe u` | definitions and the statements of 1.1–4.1 elaborate | narrower than what can be written | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AdmissibleSets §0.4 | yes | yes | `set⁺`, predicate read as `a ∩ A` |
| 0.1 | AdmissibleSets §2.1 | yes | yes | `Def(X, a)` |
| 0.2 | AdmissibleSets §2.1 | yes | yes | also states two clauses 0.2 restates (C02) |
| 0.3 | TransitiveModelsAndAbsoluteness §0.1 | yes | yes | `ZFClass.IsTransitive`, structure on a class |
| 1.1 | TransitiveModelsAndAbsoluteness §3.1 | yes | yes | club for monotone continuous `W` |
| 1.1 | AdmissibleSets §2.1 | yes | yes | increasing, continuous |
| 1.2 | TransitiveModelsAndAbsoluteness §2.1 | yes | yes | axiom criteria |
| 1.2 | TransitiveModelsAndAbsoluteness §2.4 | yes | yes | `IsInnerModel` |
| 1.2 | AdmissibleSets §0.1 | yes | yes | `KP.theory` |
| 1.2 | AdmissibleSets §0.2 | yes | yes | `IsAdmissible` |
| 1.3 | AdmissibleSets §0.2 | yes | yes | `H(κ)` admissible |
| 1.3 | AdmissibleSets §1.2 | yes | yes | upward persistence |
| 1.3 | AdmissibleSets §1.4 | yes | yes | `Σ` recursion |
| 1.3 | AdmissibleSets §2.3 | yes | yes | `Δ₁` formula; constructible sets of `A` are `L_{o(A)}` |
| 1.3 | TransitiveModelsAndAbsoluteness §0.1 | yes | yes | |
| 1.3 | TransitiveModelsAndAbsoluteness §1.2 | yes | yes | Σ₀ inclusion gives upward Σ₁ |
| 1.3 | TransitiveModelsAndAbsoluteness §1.4 | yes | yes | rank, `V_α ∩ M` |
| 1.3 | TransitiveModelsAndAbsoluteness §2.4 | yes | yes | |
| 1.4 | AdmissibleSets §2.3 | yes | yes | |
| 1.4 | TransitiveModelsAndAbsoluteness §2.4 | yes | yes | |
| 1.5 | AdmissibleSets §2.3 | yes | yes | Gödel operations, codes in `V_ω` |
| 2.1 | AdmissibleSets §2.3 | yes | yes | formulas coded in `V_ω` |
| 2.2 | TransitiveModelsAndAbsoluteness §1.4 | yes | yes | recursion in `L` |
| 2.2 | TransitiveModelsAndAbsoluteness §2.1 | yes | yes | choice criterion |
| 2.2 | TransitiveModelsAndAbsoluteness §2.4 | yes | yes | ordinal-indexed surjections in ZFC inner models |
| 2.2 | AdmissibleSets §2.3 | yes | yes | satisfaction `Δ₁` in KP |
| 3.1 | AdmissibleSets §2.4 | yes | yes | Σ₁-elementary, limit α > ω |
| 3.1 | TransitiveModelsAndAbsoluteness §1.4 | yes | yes | |
| 3.1 | TransitiveModelsAndAbsoluteness §4.1 | yes | yes | |
| 3.1 | TransitiveModelsAndAbsoluteness §4.2 | yes | yes | identity on transitive `T ⊆ X` |
| 3.2 | TransitiveModelsAndAbsoluteness §0.2 | yes | yes | `IsCardinalIn` |
| 3.2 | TransitiveModelsAndAbsoluteness §1.4 | yes | yes | |
| 3.3 | TransitiveModelsAndAbsoluteness §0.2 | yes | yes | relative = absolute in the universe |
| 3.3 | TransitiveModelsAndAbsoluteness §2.1 | yes | yes | |
| 3.4 | AdmissibleSets §2.2 | yes | yes | regular uncountable ⇒ admissible |
| 4.1 | MeasurableCardinalsAndUltrapowers §1.2 | yes | yes | `IsMeasurable` |
| 4.1 | MeasurableCardinalsAndUltrapowers §2.2 | yes | yes | `M_U` inner model |
| 4.1 | MeasurableCardinalsAndUltrapowers §2.3 | yes | yes | `M_U ≠ Set.univ` |

- Source locators checked against the text: none. Five works were tried through the sources service and none could be read legally (see Not verifiable).
- Library declarations opened at the pins (19). Mathlib: `IsClub` and `IsStationary` (both printed), `ZFSet.card`, `ZFSet.rank`, `ZFSet.vonNeumann`, `ZFSet.prod`, `ZFSet.IsFunc`, `ZFSet.IsTransitive`, `Ordinal.limitRecOn`, `Ordinal.bddAbove_of_small`, `Cardinal.cantor`, `Cardinal.IsRegular`, `FirstOrder.Language.Embedding.isElementary_of_exists`, `FirstOrder.Language.BoundedFormula.encoding`. Tau Ceti: `Theory.zf` and `Theory.zfc` (`TauCeti/ModelTheory/SetTheory/ZFC.lean`; ZF contains Empty Set), `ZFSet.IsInjFunc` and `ZFSet.IsSurjFunc` (printed), `ZFSet.instStructureCoe`.
- Cross-roadmap citations resolved: 38, all found, against TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers on main and AdmissibleSets at its open head. Their copies in this branch are identical to main.
- Elaboration: `Suggested.lean` elaborates, and its only warnings are the 19 `sorry` warnings. `#check @` of all 25 declarations was compared with the README. All binders are explicit and there is no `variable` block. The only divergences are the ZF-only forms (C05) and universe 0 (R01).
- One-tactic probe: `simp`, `infer_instance` and `constructor <;> simp` were tried on five declarations. None closes.
- Dependency check: `depcheck: 47 roadmaps, 153 edges, 0 problem(s)`. Nothing lies outside the three folders.
- Automatic checks: two hits, both about form. One is the TeX hit, set aside below. The other is the roadmap imports, which is N01.
- Downstream use: `V = L ⇒ GCH`, 4 clauses: hypothesis → §0.3 `constructibleUniverse`; `κ` infinite, `2 ^ κ`, `Order.succ` → Mathlib; bound → §3.2 (from §3.1, AdmissibleSets §2.4, TransitiveModelsAndAbsoluteness §4.2); `L`-internal counting → §2.2, TransitiveModelsAndAbsoluteness §0.2.
- Downstream use: Scott's theorem, 3 clauses: measurable → MeasurableCardinalsAndUltrapowers §1.2 `IsMeasurable`; `M_U` inner model, `≠ univ` → its §§2.2–2.3; `L ⊆` inner model → §1.3.
- Downstream use: `L ⊨ ZFC`, 3 clauses: the class → §0.3; the structure on a class → TransitiveModelsAndAbsoluteness §0.1 `instStructureClass`; `Theory.zfc` → Tau Ceti; route → §§1.2, 2.1.
- Downstream use: diamond, 5 clauses: `V = L` → §0.3; κ regular uncountable → Mathlib `Cardinal.IsRegular`; `S` stationary → Mathlib `IsStationary` on `Set.Iio κ.ord`; `A`, `X` → Mathlib sets; route → §§2.1, 3.1–3.3, AdmissibleSets §2.2.

Overlap check: I read AdmissibleSets, HigherRecursionTheory, OrdinalNotationsAndGoodstein, TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers and Forcing. Shared objects and their owners:
- `Def`, `L_α`, `ordinalOf` and condensation: owned by AdmissibleSets. They are cited, and restated in Suggested.lean as stand-ins with the same bodies.
- Monotonicity of the levels and `L_ω = V_ω`: owned by AdmissibleSets §2.1 (C02).
- The `Σ` formula for `y = L_γ` over limit levels: built in AdmissibleSets §2.4's route (C03).
- `|L_α| = |α|`: owned by this roadmap's §0.2. AdmissibleSets §2.2 uses it inside a route.
- TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers exclude `L` and Scott's theorem from their scope.
- Nothing else is shared.

Source independence: 0 passages compared with 0 sources, because no cited text could be read legally. The largest share of locators is Jech's: 3 of 6 source citations, and 3 of the 4 that carry any locator. Jech's contents were not read. The layer order is forced by the *Needs:* lines (1.2 ← 0.3, 1.1; 2.1 ← 1.5; 2.2 ← 1.2, 2.1; 3.1 ← 2.1–2.2; 3.2 ← 3.1; 3.3 ← 3.2; 3.4 ← 3.1–3.3; 4.1 ← 1.3).

Research link: Layers 1–3 give Gödel's consistency of AC and GCH (Gödel 1938), §3.4 Jensen's diamond under `V = L` (Jensen 1972), and §4.1 Scott 1961. FineStructureOfL and ZeroSharpAndTheCoveringLemma build Jensen's fine structure and covering lemma on them. This rests on the README's references.

Scope: mainstream mathematics — Gödel, PNAS 24 (1938); Jensen, Ann. Math. Logic 4 (1972); Kanamori–Magidor, Springer LNM 669 (1978); Scott, Bull. Acad. Polon. Sci. 9 (1961); Jech, Springer (2003). The publishers of the first three were confirmed by DOI resolution (PNAS, Elsevier, Springer). Jech and Scott are taken from the citations alone. No author matches kim-em.

## Not verifiable

- Jech, *Set Theory* (2003), Chapter 13, cited in 1.5, 2.1 and 3.4: paywalled, and the sources service found no legal copy.
- Jensen (1972), cited in 3.4: Elsevier DOI, paywalled; recorded as uncertified, with no locator given.
- Kanamori–Magidor (1978), §2, cited in 4.1: Springer DOI, paywalled. A copy on a university page was refused because its URL names no author.
- Scott (1961), cited in 4.1: no legal copy found.
- Gödel (1938), cited as background only: the PNAS landing page returned 403.
- Sampled targets 0.1–0.3, 1.1–1.4, 2.2 and 3.1–3.3 carry no locator to check (R02).

Automatic checks set aside as false positives: the TeX-syntax hit at README line 299 is inside a code span that opens on line 298 and closes on line 299. A code span may cross a line break, so the text is code.

## Source issues

- none

## For the human reviewers

- `Suggested.lean` lines 7–8 import the modules of two other roadmaps, which the project's import rule excludes. 34 Suggested.lean files on main do the same, MeasurableCardinalsAndUltrapowers among them (it imports TransitiveModelsAndAbsoluteness).
- Not tested: Jech (2003), the source with the largest share of the locators, could not be read, nor could its contents. The wording and the arrangement were therefore not compared with it, or with any other cited source.
