# Review of ConstructibleUniverse (pull request #7262 at 5a1f464)
**Verdict:** accepted

**Summary.** Accepted, with no finding: every target, Check and Lean statement tested true on the instances tried, now at an arbitrary universe, every supplier citation resolves to a section that states what is used, and the file elaborates with `sorry` as its only warning. The earlier finding on universe 0 is repaired; the earlier finding on missing source locators is not, and is no longer held, because no cited text can be read legally and so no locator could be checked or required. There are five small corrections and two format notes, none blocking. Whether the roadmap may stand with chapter-level citations only is left to the human reviewers.

## C01 — The description still says that all three roadmaps work in universe 0

The description says "All three work in universe `0`" and "The prototypes restate its definitions of `Def`, `L_α` and the ordinal of a set at universe `0` under its names". At this head the Conventions of ConstructibleUniverse (line 51) say "Everything is stated for an arbitrary universe `u`", and `Suggested.lean` declares `universe u` (line 39). The description is also silent on the fact that this prototype now imports no roadmap module and restates five definitions of TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers; it says so only of ZeroSharpAndTheCoveringLemma.

Text that would be right: "ConstructibleUniverse is stated for an arbitrary universe `u`; FineStructureOfL and ZeroSharpAndTheCoveringLemma work in universe `0`. The ConstructibleUniverse and ZeroSharpAndTheCoveringLemma prototypes import no other roadmap's module and restate, under their names, the supplier definitions they use."

## C02 — The lemma on hulls in 3.4 assumes that `L_δ` is admissible, and the statement holds for every limit `δ > κ`

The lemma (lines 404–406) is stated "for a regular uncountable `κ`, a limit ordinal `δ > κ` with `L_δ` admissible and `p ∈ L_δ`". Section 3.1 defines `Hull_δ` for every limit `δ > ω`, and the proof uses nothing else: `|Hull_δ(β ∪ {p})| ≤ max(|β|, ℵ₀) < κ`, so `f(β) = sup (Hull_δ(β ∪ {p}) ∩ κ) < κ` by regularity; at a limit `α` closed under `f`, the chain clause of 3.1 gives `Hull_δ(α ∪ {p}) ∩ κ = ⋃_{β<α} Hull_δ(β ∪ {p}) ∩ κ = α`, and these `α` form a club. The reply to the previous review agrees that the hypothesis is unused. A reader who needs the lemma at a limit level that is not admissible cannot use it as written. Dropping "with `L_δ` admissible" states the lemma at the generality of 3.1; the application at `δ = κ⁺` is unchanged.

## C03 — The summary promises a bijection between `α` and `L_α` in `L`, and 2.2 states a surjection

The Choice item of the summary says "every level `L_α` with `α` infinite is in bijection with `α` by a function in `L`". Section 2.2 (lines 297–298) and `exists_isSurjFunc_constructible` state "a function in `L` from `α.toZFSet` onto `L_α`". The bijection is true (`α ⊆ L_α`, and `L` satisfies choice), but no layer states it. Either the summary says "is the image of `α` under a function in `L`", or 2.2 adds the bijection.

## C04 — `metadata.toml` lacks `core = true`

The file holds `topic = "math.LO"` alone. The roadmap is in logic, and its two suppliers on main, TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers, both carry `core = true` after the same topic. Without the key, workers that choose a roadmap for themselves pass this one over.

## C05 — ZeroSharpAndTheCoveringLemma still cites the formulas of 1.5 by the names this README dropped

Section 1.5 now calls its formulas `Λ` and `Sat`. `TauCetiRoadmap/ZeroSharpAndTheCoveringLemma/README.md` line 271, in the same pull request, still reads "the formulas `levelFormula` and `satFormula` of ConstructibleUniverse §1.5". A reader who looks for those names in 1.5 finds nothing. The line there should say `Λ` and `Sat`.

## N01 — The Dependencies line of Layer 0 omits AdmissibleSets §0.4

Line 144 lists AdmissibleSets §2.1 and TransitiveModelsAndAbsoluteness §0.1; the needs line of 0.1 (line 98) also cites AdmissibleSets §0.4.

## N02 — Five docstrings give a section number and no mathematics

`card_definableSubsets`, `constructible_mem_constructible_succ`, `card_constructible`, `isTransitiveClass_constructibleUniverse` and `mem_constructible_iff` have the docstring "README 0.x." only. A clause stating the fact would let the file be read alone.

## Questions for the author

- Section 1.5 gives its route as "(Jech, Chapter 13)". Does that chapter state the uniform `Σ₁` definitions of `y = L_γ` and of satisfaction over every limit level `L_δ`, `δ > ω`, admissible or not? The form I know of is Devlin's, which AdmissibleSets §2.4 cites for condensation. I could not open either book.

## Previous findings

- R01 (universe 0), repaired. Conventions, line 51: "Everything is stated for an arbitrary universe `u`: sets are `ZFSet.{u}`, ordinals `Ordinal.{u}` and cardinals `Cardinal.{u}`"; `Suggested.lean` line 39 `universe u`, and no `.{0}` is left in either file.
- R02 (no theorem or page locators), not repaired and disputed in the reply: "Giving the theorem numbers and printed pages needs the texts, and none of them can be read legally." The reason holds. I tried Jech, Jensen and Kanamori–Magidor by DOI (each resolves only to a paywalled page) and Gödel 1938 through an open archive (refused); the earlier round found no copy of Scott 1961. A locator nobody could open cannot be the subject of a required change, so the point is not held as a finding. It is put to the human reviewers below.
- C01 (vacuous Check of 0.2), repaired: one Check, "Some subset of `ω` is not in `L_{ω+1}`, so `L_{ω+1} ≠ V_{ω+1}`".
- C02 (0.2 restated AdmissibleSets §2.1), repaired: "AdmissibleSets §2.1 proves that the levels increase with `α` and that `L_ω = V_ω`."
- C03 (the formula of 1.5 against AdmissibleSets §2.4), repaired by the second option: the scope section says the route of AdmissibleSets §2.4 builds such a formula "without stating it as a target; §1.5 states such a formula `Λ`".
- C04 (the step to `H(κ)` in 1.3), repaired: `Σ` reflection in `M` gives `a ∈ M` with `M ⊨ φ^(a)[y, α.toZFSet]`, then `Δ₀` absoluteness into `H(κ)` with `a, y, α.toZFSet ∈ H(κ)`. AdmissibleSets §§1.1 and 1.3 state both steps for every model of `KP⁺`.
- C05 (module docstring silent on the ZF-only forms), repaired: lines 28–34 of `Suggested.lean`.
- C06 (Forcing), repaired: "generic extensions of transitive models of ZFC (Forcing Layer 5), among them a Cohen real outside the ground (Forcing Layer 8)"; both layers exist on main.
- N01 (roadmap imports), repaired: the header imports `Mathlib` and three `TauCeti.ModelTheory.SetTheory` modules; the five restated definitions agree word for word with the suppliers' on main.
- N02 (undeclared names in code font), repaired here; one use is left in a sibling folder (C05 above).
- The question on the hull lemma was answered; see C02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 `Def X` | `X = ∅`, `{∅}`, `ω` | `Def ∅ = {∅}` (only `k = 0`, `y = ∅`); `Def {∅} = {∅,{∅}}`; `Def ω` has ≤ `ℵ₀·ℵ₀` members, `P(ω)` has `2^ℵ₀` | holds | none |
| 0.1 `card_definableSubsets` | infinite `X`; `X = {∅}` | singletons give `|X| ≤ |Def X| ≤ ℵ₀·|X^{<ω}| = |X|`; at `{∅}`: 2 ≠ 1, so `ℵ₀ ≤ card X` is needed | holds | none |
| 0.2 levels | `α = n, ω+1, ω₁` | `L_n = V_n`; `|L_{ω+1}| = ℵ₀ < 2^ℵ₀ = |V_{ω+1}|`; `|L_{ω₁}| = ℵ₁ < ℶ_{ω₁} = |V_{ω₁}|` | holds | none |
| 0.3 `mem_constructible_iff` | `α = 0`, limit, `x ∉ L` | `α = 0`: both false; limit: `x ∈ L_β`, `β < α`, rank ≤ `β`; `x ∉ L`: `sInf ∅ = 0` but first conjunct false | holds | none |
| 0.3 Check | `α.toZFSet`, `L_α` | both in `L_{α+1}`; neither in `L_α` (`L_α ∉ L_α`, ordinals of `L_α` are `< α`); rank `α` | true | none |
| 1.1 `isClub_setOf_constructible_elementary` | `β = 0, n, ω, γ+1`; empty chain | 0: empty structure fails `∃x, x = x`; `ω`: Infinity; `γ+1`: `L_γ` in no member; `DirSupClosed` asks nonempty `d`, so 0 need not belong | holds | none |
| 1.2 inner model, Check | `β = ω` | `L_ω = V_ω` admissible (AdmissibleSets §0.2; its `KP` has no Infinity); `L ⊨` Infinity, `L_ω` does not | true | none |
| 1.3 absoluteness | `M = V_ω`, `H(ℵ₁)`, empty class | `L_n = V_n ∈ V_ω`; `o(H(ℵ₁)) = ω₁`, believed constructible `= L_{ω₁}`; empty class: vacuous | holds | none |
| 1.3 route | `a ∈ M`, `H(κ)` | `φ^(a)` is `Δ₀`, absolute `M → V → H(κ)`; `φ^(a) → φ` needs `a ∈ H(κ)`, which holds | sound | none |
| 1.4 `exists_constructibility_sentence` | `V_κ` inaccessible; `A = L_{o(A)}`; `M = L` | `V_κ ⊨ ZF ⇒ KP`, `V_κ ⊨ σ ⇔ V_κ = L_κ`; `ordinalOf` nonempty `sInf` for a set; `L ⊨ σ` from clause 2 with 1.2 | holds, ZF form | none |
| 1.5 `Λ`, `Sat` | `δ = ω·2`; `X ∈ L_ξ` | finite assignments into `X` lie in `L_{ξ+3}`; truth sets definable over `L_{ξ+c}`; full satisfaction relation in `L_{ξ+c+5} ⊆ L_δ` | holds | question |
| 2.1 `<_L` | ordinals; `L_{κ.ord}` | rank of `α.toZFSet` is `α`, so `<_L` is `<`; initial segments inside `L_{ρ+1}`, size `< κ`, total size `κ`: type `κ.ord` | holds | none |
| 2.1 `exists_constructible_wellOrder` | rank preorder as `r` | not total within a rank, fails `IsWellOrder`; `ψ` fixes `r` on every limit level | not vacuous | none |
| 2.2 `exists_isSurjFunc_constructible` | `α = 3` | `|L_3| = 4 > 3`, so `ω ≤ α` is needed | holds | C03 |
| 3.1 hulls, condensation | `Y = ∅`; `T = α ∪ {x}` | `Hull_δ(∅)` = parameter-free definable elements, countable; `α ∪ {x}` transitive when `x ⊆ α`, so the collapse fixes `x` | holds | none |
| 3.2 both bounds | `α = ω`; `γ ≥ constructibleSucc κ` | `x ∈ L_γ`, `|γ| ≤ |α|`, `γ < |α|⁺`; a surjection `κ → γ` in `L` contradicts `IsCardinalIn L (constructibleSucc κ)` | holds | none |
| 3.3 GCH | `κ = ℵ₀`; Check | `2^ℵ₀ = ℵ₁`; `(succ κ.card).ord > κ` is a cardinal of `V`, hence of `L`, so `constructibleSucc κ ≤` it | holds | none |
| 3.4 `exists_diamond_of_forall_mem` | `S = Iio ω₁`; `IsStationary` at the pin | meets every club; `X ⊆ ω` guessed at some `α ≥ ω`, injection `P(ω) → ω₁`, CH | holds | none |
| 3.4 lemma on hulls | limit `δ > κ`, not admissible | `f(β) = sup(Hull ∩ κ) < κ`; closure points of `f` form a club | holds without admissibility | C02 |
| 4.1 `exists_not_mem_of_isMeasurable` | route | `M_U` inner model, `M_U ≠ Set.univ` (MeasurableCardinalsAndUltrapowers §§2.2–2.3); `L ⊆ M_U` (1.3) | holds | none |
| Universe `u` | every declaration | `ZFSet.{u}`, `Ordinal.{u}`, `Cardinal.{u}` throughout; suppliers' prototypes declare `universe u` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AdmissibleSets §0.4 | yes | yes | `set⁺`, `P` read as `a ∩ A` |
| 0.1 | AdmissibleSets §2.1 | yes | yes | `Def(X, a)` |
| 0.2 | AdmissibleSets §2.1 | yes | yes | increasing, `L_ω = V_ω` |
| 0.3 | TransitiveModelsAndAbsoluteness §0.1 | yes | yes | `ZFClass.IsTransitive`, structure on a class |
| 1.1 | TransitiveModelsAndAbsoluteness §3.1 | yes | yes | club for monotone continuous `W` |
| 1.1 | AdmissibleSets §2.1 | yes | yes | increasing and continuous |
| 1.2 | TransitiveModelsAndAbsoluteness §2.1 | yes | yes | axiom criteria |
| 1.2 | TransitiveModelsAndAbsoluteness §2.4 | yes | yes | `IsInnerModel` |
| 1.2 | AdmissibleSets §0.1 | yes | yes | `KP.theory` |
| 1.2 | AdmissibleSets §0.2 | yes | yes | `IsAdmissible` |
| 1.3 | AdmissibleSets §0.2 | yes | yes | `H(κ)` admissible |
| 1.3 | AdmissibleSets §1.1 | yes | yes | `φ^(a)`, `φ^(a) → φ` in models of `KP⁺` |
| 1.3 | AdmissibleSets §1.3 | yes | yes | `Σ` reflection in every model of `KP⁺` |
| 1.3 | AdmissibleSets §1.4 | yes | yes | `Σ` recursion in every model of `KP⁺` |
| 1.3 | AdmissibleSets §2.3 | yes | yes | `Δ₁` formula; constructible sets of `A` are `L_{o(A)}` |
| 1.3 | TransitiveModelsAndAbsoluteness §0.1 | yes | yes | `Δ₀` absoluteness for transitive classes |
| 1.3 | TransitiveModelsAndAbsoluteness §1.4 | yes | yes | rank, `V_α ∩ M` |
| 1.3 | TransitiveModelsAndAbsoluteness §2.4 | yes | yes | inner models |
| 1.4 | AdmissibleSets §2.3 | yes | yes | |
| 1.4 | TransitiveModelsAndAbsoluteness §2.4 | yes | yes | |
| 1.5 | AdmissibleSets §2.3 | yes | yes | Gödel operations, codes in `V_ω` |
| 2.1 | AdmissibleSets §2.3 | yes | yes | formulas coded in `V_ω` |
| 2.2 | TransitiveModelsAndAbsoluteness §1.4 | yes | yes | recursion in `L` |
| 2.2 | TransitiveModelsAndAbsoluteness §2.1 | yes | yes | choice criterion: selectors for disjoint families |
| 2.2 | TransitiveModelsAndAbsoluteness §2.4 | yes | yes | ordinal-indexed surjections in ZFC inner models |
| 2.2 | AdmissibleSets §2.3 | yes | yes | satisfaction `Δ₁` in `KP⁺` |
| 3.1 | AdmissibleSets §2.4 | yes | yes | `Σ₁`-elementary `X`, limit `α > ω`; collapse of its §1.6, which is TransitiveModelsAndAbsoluteness §4.1 |
| 3.1 | TransitiveModelsAndAbsoluteness §1.4 | yes | yes | |
| 3.1 | TransitiveModelsAndAbsoluteness §4.1 | yes | yes | collapse of a relation |
| 3.1 | TransitiveModelsAndAbsoluteness §4.2 | yes | yes | `π_X` the identity on transitive `T ⊆ X` |
| 3.2 | TransitiveModelsAndAbsoluteness §0.2 | yes | yes | `IsCardinalIn` |
| 3.2 | TransitiveModelsAndAbsoluteness §1.4 | yes | yes | |
| 3.3 | TransitiveModelsAndAbsoluteness §0.2 | yes | yes | `IsCardinalIn Set.univ α ↔ α = α.card.ord` |
| 3.3 | TransitiveModelsAndAbsoluteness §2.1 | yes | yes | |
| 3.4 | AdmissibleSets §2.2 | yes | yes | regular uncountable cardinals admissible |
| 4.1 | MeasurableCardinalsAndUltrapowers §1.2 | yes | yes | `IsMeasurable` |
| 4.1 | MeasurableCardinalsAndUltrapowers §2.2 | yes | yes | `M_U` an inner model satisfying ZFC |
| 4.1 | MeasurableCardinalsAndUltrapowers §2.3 | yes | yes | `M_U ≠ Set.univ` |

- Source locators checked against the text: none; no cited text could be read (see Not verifiable).
- Library declarations opened at the pins: Mathlib `IsClub` and `IsStationary` (`Mathlib/SetTheory/Cardinal/Cofinality/Club.lean`), `DirSupClosed` (`Mathlib/Order/DirSupClosed.lean`, nonempty directed sets only), `IsCofinal`, `ZFClass` (an abbreviation of `Set ZFSet`); Tau Ceti `ZFSet.IsInjFunc` and `ZFSet.IsSurjFunc` (`TauCeti/ModelTheory/SetTheory/Function.lean`). No declaration of `Def`, `L_α` or `L` exists in either library.
- Cross-roadmap citations resolved: 38, all found and read this round, against TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers on main (their copies in this branch are identical to main) and AdmissibleSets at the head of its open pull request. The eight restated definitions (`definableSubsets`, `constructible`, `ordinalOf`, `ZFClass.IsTransitive`, the structure on a class, `IsCardinalIn`, `IsInnerModel`, `IsMeasurable`) agree with the suppliers' prototypes.
- Elaboration: `Suggested.lean` elaborates; its only warnings are the 19 `sorry` warnings. There is no `variable` block, and every binder is explicit; the elaborated types were compared with the README, and the only divergences are the ZF-only forms the module docstring declares.
- One-tactic probe on a copy of the file: `rfl`, `simp`, `infer_instance`, `trivial`, `constructor <;> simp` and `aesop` tried on all 19 theorems; none closes.
- Dependency check: `depcheck: 53 roadmaps, 179 edges, 0 problem(s)`. AdmissibleSets is not in the merge order, so that check does not see its edge; by hand, AdmissibleSets and its suppliers (TransitiveModelsAndAbsoluteness, HigherRecursionTheory, InfinitaryModelExistence) cite none of the three roadmaps of this pull request, and no roadmap on main cites ConstructibleUniverse. Nothing is changed outside the three folders.
- Section check: 17 lines, all `AdmissibleSets §…: no roadmap has that name`; with the AdmissibleSets README of its open head added to a throwaway clone of this head the same check gives `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED`.
- Headlines (inner model, absoluteness and minimality, choice, GCH, diamond, Scott) are all stated; the `KP` forms of 1.3 and 1.4 are named in the module docstring as not statable, correctly, since `KP.theory` is at neither pin.
- Downstream use: `V = L ⇒ GCH`, 4 clauses: hypothesis → §0.3 `constructibleUniverse`; `κ` infinite, `2 ^ κ`, `Order.succ` → Mathlib; bound → §3.2 (from §3.1, AdmissibleSets §2.4, TransitiveModelsAndAbsoluteness §4.2); counting in `L` → §2.2, TransitiveModelsAndAbsoluteness §0.2.
- Downstream use: `L` is the least inner model and satisfies ZFC, 4 clauses: the class → §0.3; structure on a class, `IsInnerModel` → TransitiveModelsAndAbsoluteness §§0.1, 2.4; `Theory.zf`, `Theory.zfc` → Tau Ceti; `L ⊆ M` → §1.3 (AdmissibleSets §§1.3–1.4, 2.3).
- Downstream use: Scott's theorem, 3 clauses: measurable → MeasurableCardinalsAndUltrapowers §1.2; `M_U` an inner model, `≠ Set.univ` → its §§2.2–2.3; `L ⊆ M_U` → §1.3.
- Downstream use: what the two sibling roadmaps cite (§§0.2–0.3, 1.1–1.5, 2.1–2.2, 3.2–3.4): each section exists and states the object cited; one stale name remains on their side (C05).

Overlap check: read TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers, AdmissibleSets, Forcing and HanfNumbers; OrdinalNotationsAndGoodstein and the other open heads were searched for `L`, GCH and diamond, with no hit. `Def`, `L_α`, `ordinalOf` and condensation: AdmissibleSets owns them, cited here and restated in the prototype with the same bodies. The formula `Λ` of 1.5: a target here, built only inside a route in AdmissibleSets §2.4, and the scope section says so. TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers put every statement about `L`, Scott's theorem included, outside their scope. No other roadmap, open or on main, states GCH in `L`, diamond or the class `L`. Nothing else shared.

Source independence: 0 passages compared with 0 sources, since no cited text could be read; largest share Jech, 3 of the 4 source locators (1.5, 2.1, 3.4); contents of Jech not read. The order of the layers is forced by the needs lines (1.2 ← 0.3, 1.1; 2.1 ← 1.5; 2.2 ← 1.2, 2.1; 3.1 ← 2.1–2.2; 3.2 ← 3.1; 3.3 ← 3.2; 3.4 ← 3.1–3.3; 4.1 ← 1.3).

Research link: Layers 1–3 are Gödel's consistency of AC and GCH (Gödel 1938), §3.4 Jensen's diamond under `V = L` (Jensen 1972), §4.1 Scott 1961; FineStructureOfL and ZeroSharpAndTheCoveringLemma build Jensen's fine structure and covering lemma on them. Rests on the README's references and the sibling READMEs.

Scope: mainstream mathematics — Gödel, Proc. Nat. Acad. Sci. 24 (1938); Jensen, Ann. Math. Logic 4 (1972); Kanamori–Magidor, Springer LNM 669 (1978); Jech, Springer (2003); Scott, Bull. Acad. Polon. Sci. 9 (1961). Jensen, Kanamori–Magidor and Jech confirmed by DOI resolution to Elsevier and Springer; Gödel and Scott from the citations. No author matches kim-em.

## Not verifiable

- Jech, *Set Theory* (2003), Chapter 13, cited in 1.5, 2.1 and 3.4: the DOI resolves only to a paywalled page.
- Jensen (1972), cited in 3.4 with no item: paywalled.
- Kanamori–Magidor (1978), §2, cited in 4.1: paywalled.
- Scott (1961), cited in 4.1: no legal copy found in the earlier round; not tried again.
- Gödel (1938), background only: the open-archive page was refused by the sources service.
- Sampled targets 0.1–0.3, 1.1–1.4, 2.2 and 3.1–3.3 carry no source locator, so there was nothing to check them against; their statements were checked by the computations above.

Automatic checks set aside as false positives: the 17 lines of the section check that report AdmissibleSets as a roadmap nobody has, because that roadmap is still an open pull request and is absent from this branch's tree; the citations are right, and the same check is clean once its README is present. The signature listing also reports a declaration called `on`, which is the word "on" after "structure" in a docstring.

## Source issues

- none

## For the human reviewers

- Eleven of fifteen sections cite no source and the other four cite a chapter or section only (Conventions, line 79). Every cited text is paywalled, so nobody in this pipeline could supply or check theorem numbers; a reader with Jech at hand could.
- Not tested: Jech (2003), the source with the largest share of the locators, could not be read, nor could its contents; wording and arrangement were compared with no source.
- This roadmap depends on AdmissibleSets, still an open pull request by another author; until it merges, the section check cannot resolve the 17 citations of it.
