# Review of SecondOrderArithmetic (pull request #6049 at 7b7bd82)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `2d267d4`. Accepted: no finding. The six changed passages (the prenex treatment of bounded universal quantifiers in 0.2 and 2.5, nonzero relative primality in 2.2, the `Set.MapsTo` hypothesis on coded composition in 2.4, the computation-trace bridge in 3.1, and the notation and citation changes of 3.2 with its docstring) were each recomputed on instances and are mathematically sound; the Lean file elaborates with `sorry` as its only warning. There are two small corrections, one of them about untouched text, and no format note; neither cited book could be read from a legal place, so the new locators are left to the human reviewers.

## C01 — In 0.2, closure of `IsSigma0 1` under conjunction and disjunction is also only up to equivalence

The changed bullet of 0.2 (README line 53) now contrasts closure under "conjunction, disjunction, bounded existential quantifiers, and unbounded existential number quantifiers (contracting pairs in `RCA₀`)" with bounded universal quantifiers, where closure "holds up to equivalence in `RCA₀`". A reader takes the first group to be syntactic closure. It is not: `IsArithLevel` in `Suggested.lean` has the constructors `sigma00`, `lift`, `exN` and `allN` only, so for `Σ⁰₀` formulas `θ`, `ψ` the conjunction `(∃ⁿ θ) ⊓ (∃ⁿ ψ)` is `IsSigma0 1` by none of them (it is neither `IsSigma00`, nor an `exN`, nor a lift of a level-0 formula). Only the unbounded existential is closed literally (`exN`). The sentence the change removed ("or preserving `Σ⁰₁` up to equivalence in `RCA₀`") said this.

The smallest change: write "closure, up to equivalence, of `IsSigma0 1` under conjunction, disjunction and bounded existential quantifiers, and literal closure under unbounded existential number quantifiers", keeping the rest.

## C02 — Untouched text: `Suggested.lean`, eight definitions still serve no stated target

Carried over from the previous review and not affected by this change, so a matter for a separate pull request: no `sorry`'d statement uses `L2.numOfNat`, `IsFinitelyBranching`, the `List ℕ` abbreviations `IsNatPath` and `encodeNatTree`, `CodedSet.Infinite`, `L2.ExtendsSeq`, `L2.IsIncSeq` or `CodedSet.IsFinitelyBranchingTree`. The module docstring could say that they are kept as carriers of README definitions with no target of their own.

## Questions for the author

Neither book could be read from a legal place, so these are questions, not requests.

- 2.2 now attributes the requirement `m₁ ≠ 0 ∧ m₂ ≠ 0` to [S, II.2.3]. Is that Simpson's definition? Without it the relation is still symmetric on `ℕ` (it then holds for `(0, 1)` and `(1, 0)` and fails for `(0, 0)`, `(0, 2)`, `(2, 0)`), so nothing stated depends on the answer.
- 3.2 now says [DM, Thm. 2.8.23] treats one cone and that 2.8.24 is the definition of PA degree, and takes the countable family from [S, Thm. VIII.2.24]. Is VIII.2.24 stated for a countable family of non-`X`-computable sets, relativized to `X`, or for a single set over `∅`?
- 0.2 and 2.5 cite [DM, Thms. 6.1.2–6.1.3] beside the older [DM, §§6.1.3, 6.1.5] of the next bullet. Are 6.1.2 and 6.1.3 the theorems on `BΣ⁰₁` from `IΣ⁰₁` and on `BΠ⁰ₙ → BΣ⁰ₙ₊₁`?

## Previous findings

The previous review (of the head that merged as this folder's text on `main`) had no finding.

- C01 (eight unused definitions) — not repaired, in untouched text: C02 above.
- N01 (one letter for a code and its number) — repaired: "`{c : TauCeti.Oracle.Single.Code | Code.eval X.oracle c c.encodeCode = Part.some b}`", which is how `IsDNC2` writes it.
- Questions — stand; none is affected by the change.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 closure of `IsSigma0 1` (changed) | `(∃ⁿ θ) ⊓ (∃ⁿ ψ)`; `∃x<t ∃y θ`; `∀x<t ∃y θ` | conjunction: no constructor applies; bounded ∃: logically `∃y ∃x<t θ`; bounded ∀: needs `∃b ∀x<t ∃y<b θ`, i.e. bounding | bounded-∀ relocation to 2.5 correct; first group up to equivalence only | C01 |
| 2.5 early `Σ⁰₁`-bounding lemma and pairing guard (added) | pairs `(i+j)²+i` for `i+j ≤ 3`; `v = 3` | values 0,1,2,4,5,6,9,10,11,12: 3 is no pair; unguarded `∀ y,u ≤ v (v = pair y u → ψ)` holds at `v = 3` for every `ψ` | guard needed and sufficient; induction on `c ≤ a` of `∃b ∀x<c ∃y<b θ` is `Σ⁰₁` | none |
| 2.2 relative primality with nonzero arguments (changed) | `(0,1)`, `(1,0)`, `(0,0)`, `(0,2)`, `(m(i+1)+1, m(j+1)+1)` | old relation: true, true, false (`n = 1`), false (`n = 1`); new: all four false; `m(i+1)+1 ≥ 1` always | symmetry and II.2.4 use unaffected | question |
| 2.4 composition with `Set.MapsTo f X Y` (changed) | `X = N`, `Y = ∅`, `f = id`, `g` arbitrary, `M = REC` | `IsCodedFun M ∅ g` holds (graph `∅`); `g ∘ f = g` on `N`, not coded for non-computable `g` | statement false without the hypothesis, true with it; matches `IsCodedFun` (graph over `dom` only) | none |
| 3.1 definability bridge (changed) | `S = {Y}` (no ideal closure); level 0 of ComputabilityTheory §3.2 | a `Σ⁰₁` formula with parameter `Y` has no set quantifier, so its truth in `omegaModel S` depends on `Y` only; §3.2: `Σ⁰₀(Z)` = computable in `Z`, no object language | trace lemma is a real, unowned-elsewhere step; claim about §3.2 true | none |
| 3.2 relativized inseparable pair (changed) | `b = 0, 1`; `IsDNC2` | sets `{c | eval X c c.encodeCode = some b}` disjoint for `b = 0, 1`; a separator is a 2-valued `X`-DNC function as `IsDNC2` defines it; `encodeCode` exists at the pin | notation now matches the Lean definition | none |
| 3.2 `cone_avoidance_basis_theorem` (citation and route changed) | `X = ∅`, `C n = ∅′`; `T` with one `X`-computable path; Scott-set route | low path `f`: `f′ ≤ ∅′`, so `∅′ ≰ f` (else `∅″ ≤ ∅′`); single path: `pathSet f ⊕ X ≡_T X`; route: `T ≤_T X ∈ S`, path `Y ∈ S`, `Y ⊕ X ∈ S`, `C n ∉ S` | statement true; README and docstring cite the same locator; signature unchanged | question |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | ComputabilityTheory §0.2 | yes | yes | use and representation of oracle computations, for the finite trace |
| 3.1 | ComputabilityTheory §1.1 | yes | yes | c.e. and computable relative to an oracle |
| 3.1 | ComputabilityTheory §3.2 | yes | yes | level 0 is "computable in `Z`"; `Σ⁰₁(Z)` is c.e. in `Z`; says an object language is not a prerequisite |
| 3.2 | ComputabilityTheory §0.1, §0.2, §1.1, §3.1, §3.2 | yes | yes | single-oracle codes, `eval`, the jump and low sets |
| 3.2 | ComputabilityTheory §5.1 | yes | yes | used for `X = ∅` only |

- Source locators checked against the text: 0 of the 8 the change adds or alters ([S, II.2.3], [S, II.3.2], [S, Ex. II.3.14] twice, [DM, Thms. 6.1.2–6.1.3] twice, [S, Thm. VIII.2.24], [DM, Thm. 2.8.23 / Def. 2.8.24]); see Not verifiable.
- Library declarations opened at the pins: `TauCeti.Oracle.Single.Code.encodeCode` (`TauCeti/Computability/SingleOracle/Code.lean`); `TauCeti.ArithmeticalHierarchy.IsSigma` (`TauCeti/Computability/Hierarchy/Basic.lean`); `isSigma_succ_iff_exists_recursiveIn_domain`, `isDelta_succ_mem_iff_turingReducible_iterate_jump` (`TauCeti/Computability/Hierarchy/Post.lean`); Mathlib `FirstOrder.Language.Theory.isSatisfiable_iff_isFinitelySatisfiable` (`Mathlib/ModelTheory/Satisfiability.lean`).
- Declarations of the folder read for the change: `IsArithLevel`, `IsSigma0`, `Model.IsCodedFun`, `Model.IsCodedFun2`, `IsDNC2`, `IsPAOver`, `cone_avoidance_basis_theorem`, `models_sigma01Bound`.
- Cross-roadmap citations resolved: ComputabilityTheory §0.1, §0.2, §1.1, §3.1, §3.2, §5.1 on main, all present. Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 35 `sorry` warnings and no other message. The change alters one docstring and no signature, so the `#check` comparison and the one-tactic probes of the previous review stand; none was rerun.
- Record: the README at the merge base and at the head have the same five layers and the same headings; no item, id or Lean declaration is removed, added or restated. No `set_option`, sorry'd data or machine path. The pull request's other changes are in `TauCetiRoadmap/ReverseMathematics/`, its own folder.
- The description agrees with the head: it says it adds ReverseMathematics and revises this roadmap by five fixes, which are the five the diff shows (0.2 with 2.5, 2.2, 2.4, 3.1, 3.2); its count of 35 `sorry`s is right.
- Automatic checks: one hit, set aside below; the bare `import Mathlib` is noted and is not a remark.

Overlap check: read ReverseMathematics, HigherRecursionTheory, ComputabilityTheory, SaturationAndQuantifierElimination, TypeTwoComputability; nothing shared. The change adds no object; the cone avoidance of ComputabilityTheory (Sacks, for a simple c.e. set) is a different theorem from the basis theorem of 3.2, and no open pull request changes or drops anything this roadmap cites.

Source independence: changed passages only; 0 passages compared with 0 sources, since neither [S] nor [DM] could be read; largest share [S], as in the earlier reviews; contents not compared with [S]. The diff adds, removes and reorders no layer.

Research link: the base theories of reverse mathematics (Simpson 2009) with the Jockusch–Soare low basis theorem, cone avoidance and the ω-model characterizations used throughout Dzhafarov–Mummert 2022; consumed by ReverseMathematics for Seetapun's theorem and the analytic reversals. Rests on the README's summary, 3.2 and its references.

## Not verifiable

- Every locator into [S] (Simpson, *Subsystems of Second Order Arithmetic*), including those the change adds (II.2.3 for the nonzero condition, Ex. II.3.14, Thm. VIII.2.24) and the sampled targets 0.1, 0.2, 0.4, 1.2, 1.3, 2.1–2.3, 2.6, 3.1, 3.2, 3.4, 4.1, 4.2, 4.4: no legal copy was found in the earlier rounds and none is cached; the search was not repeated.
- Every locator into [DM] (Dzhafarov–Mummert, *Reverse Mathematics*), including the new Thms. 6.1.2–6.1.3 and the statement that 2.8.23 treats one cone and 2.8.24 is a definition: paywalled, no cached copy.

Automatic checks set aside as false positives: Mathlib's compactness theorem `FirstOrder.Language.Theory.isSatisfiable_iff_isFinitelySatisfiable`, named in 0.4 and under "From Mathlib", was read as a declaration of this roadmap's own (it exists at the pin).

## Source issues

- none

## For the human reviewers

- Not tested: [S] has the largest share of the locators and neither it nor [DM] could be read; the eight locators this change adds or alters, and the wording beside them, were not compared with either book.
- Licence: the description says the text was drafted with AI assistance checked against [S] and [DM]; with both unreadable here, closeness of the changed wording to them is untested.
