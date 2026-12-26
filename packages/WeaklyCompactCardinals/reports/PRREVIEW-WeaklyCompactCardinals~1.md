# Review of WeaklyCompactCardinals (pull request #8423 at 3c8c8fb)
**Verdict:** needs changes

**Summary.** Changes are needed for one sentence: the Conventions say Fodor's lemma applies to `κ.ord.ToType` for every regular `κ`, which is false at `κ = ℵ₀`. Every stated theorem, definition, Check and route was recomputed and no other false statement was found; `Suggested.lean` elaborates with `sorry` as its only warning and no theorem closes by one tactic. There are two small corrections and two format notes, none blocking. Monk's notes, which carry nearly every locator, could not be opened (the author's host timed out), so those locators and the comparison of wording and arrangement are left to the human reviewers.

## R01 (P2) — Fodor's lemma does not apply to `κ.ord.ToType` for every regular `κ`: it fails at `κ = ℵ₀`

The Conventions, in the paragraph on clubs and stationary sets (README line 66), say: "When `κ` is regular, `κ.ord.ToType` is a regular cardinal order, so Fodor's lemma (`exists_isStationary_preimage_singleton`) applies to it". Mathlib's regular cardinals include `ℵ₀`, and there the conclusion is false, so an implementer who takes the convention as stated has a false lemma in hand.

At `κ = ℵ₀` the stationary subsets of `ω` are the cofinite ones (the Check of §2.2 says so). The map `f 0 = 0`, `f n = n − 1` is regressive on the stationary set `{n : n ≥ 1}`, and every fibre has at most two points, so `f` is constant on no stationary set. The Mathlib lemma (`Mathlib/SetTheory/Cardinal/Cofinality/Club.lean`) accordingly has the second hypothesis `Order.cof α ≠ ℵ₀`, which the supplier contracts list correctly and which the route of §2.2 meets ("of uncountable cofinality").

The smallest change: "When `κ` is regular and uncountable, … so Fodor's lemma applies to it".

## C01 — The route of §2.2 calls the branch function "regressive on `S`", but it is regressive only after reindexing by the enumeration of `S`

In the route of §2.2 (README line 374), the union `F` of the branch satisfies `F(η) < λ_η`, a bound in terms of the index `η`, not `F(x) < x` for `x ∈ S`. Fodor's lemma needs a map `g` on `κ.ord.ToType` with `g x < x` on `S`. The function that works is `g(λ_η) = F(η)` (any value off `S`), which is injective on `S` and regressive there. Saying so in the sentence removes a step an implementer would otherwise have to find.

## C02 — Twelve of the thirteen sections rest on unrefereed lecture notes alone, and the two refereed references for the headlines are cited unread

Every locator of §§0.1, 1.1–1.6, 2.1–2.3 and 3.1–3.2 (and all but one of §0.2) is into Monk's notes on his own page, and the References mark Erdős–Tarski 1961 and Hanf–Scott 1961 as "cited second-hand … not read". A reader who wants to check the Erdős–Tarski equivalence, reflection or the indescribability implication against refereed text has no locator to open. Adding, beside Monk's, a locator from a refereed textbook that was read at that place (the standard set theory monographs treat all three) would settle it.

## N01 — The single unary second-order variable in `IsPiOneOneIndescribable` deserves a sentence or a Check

The usual definition allows several second-order variables. The one-variable form agrees with it because a sentence can be given the conjunct "every set is a member of a set", which forces the reflecting level to be a limit, where finitely many subsets code into one. A line in §3.1 saying this would tell a reader that the predicate is the standard notion and not a weaker one.

## N02 — "to be replaced by that roadmap's declaration" is process wording

It stands in the Conventions (README line 71) and in two docstrings of `Suggested.lean` (the module docstring and `IsMahlo`). "The definition of MeasurableCardinalsAndUltrapowers §1.3, restated here so that §2.3 can be stated" says the same without a plan.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 0.1 lexicographic lemma | `κ = 1`, `ι = Fin 1`; `ι` empty; `ι = ℕ` | `κ=1`: false↦true strictly monotone on 2 points, so `ℵ₀ ≤ κ` needed; empty `ι`: one point, no map from ≥2 points; `ℕ`: `ω`-sequence exists | true; route's good-pair descent recomputed |
| 0.2 Sierpiński | `λ = 0, 1`; `λ = ℵ₀`; Erdős–Rado `n = 1` | `1 → (1)²`, `2 → (2)²` hold, so infinite needed; `iteratedTwoPow λ 1 = 2^λ` by `simp`; `(2^λ)⁺ → (λ⁺)²_λ` | true; Sierpiński read: `ℵ₁` case, pp. 285–286 |
| 1.1 definitions, API | `κ = 0, 1, n, ℵ₀, ℵ₁, ℵ_ω`; tree with infinite level 1 | `κ=0`: empty tree, empty branch; `κ=1`: no tree; `ℵ_ω` tree: heights `1+β`, levels ≤ `ℵ₀`, chains ≤ `ℵ_n` | definitions fix the object; five Checks true |
| 1.2 inaccessible | `ℵ_ω` colouring; `ℵ₁`; `λ` finite | colour-0 sets ≤ `ℵ_{n+1}`, colour-1 countable; `mono` gives `2^λ → (λ⁺)²₂` from `κ → (κ)²₂` | true |
| 1.3 partition ⇒ linear-order | `κ = 0, 1, 2, 3, ℵ₀, ℵ₁` | `0,1,2`: both hold; `3`: relation false; `ℵ₁`: both fail | true for every `κ` as stated |
| 1.4 linear-order ⇒ tree | `ℵ₀`; key property with `a ≤ t` | `a ≤ t < x` gives `a ⊏ x`, excluded; `χ(a,x)=χ(a,t)=χ(a,y)`; covering by `< κ` sets `R_t` uses regularity | true |
| 1.5 tree ⇒ `μ` colours | `μ = 0, 1, 2` | `μ=0` vacuous, `μ=1` constant; levels ≤ `μ^{\|ξ\|} < κ`; `F{α,α'} = t_{α'}(dom t_α)` | true |
| 1.6 equivalence | `κ = ℵ₀` | (iv) true, (i) false at `ℵ₀`: `ℵ₀ < κ` needed; (iv) at `μ = 2` is (i) | true |
| 2.1 regressive functions | `A = {ℵ₀}`, `{ℵ₁}`, `{ℵ_n} ∪ {ℵ_ω}`, `{ℵ_α : α < ω₁}`; `A` unbounded | values: successors below `μ₀`, `μ_ξ+g+1` in intervals, limits `ν_ξ`, `0` for `γ`: disjoint; `cf γ = ω` variant disjoint; unbounded club class: fails, so `BddAbove` needed | true |
| 2.2 reflection | `κ = ℵ₁`; `c = ℵ₀` | no uncountable regular below `ℵ₁`; level bound `(sup λ_η)^{\|ξ\|} < κ`; branch gives `F(η) < λ_η` | true; see C01 |
| 2.3 Mahlo | no Mahlo cardinal at all; least inaccessible | vacuous `hmin` gives "no weakly compact", consistent; `c ∈ C`, `c` limit of strong limits | true |
| 3.1 describable | `κ = 0, n ≥ 1, ℵ₀`, singular, `λ < κ ≤ 2^λ` | `0`: `⊤`; `n`: `rank(n−1) = n−1 < α` iff `α ≥ n`; `V_{n+1}`: `n` in no member; `f d < α` bounds range | true |
| 3.2 indescribable ⇒ weakly compact | `κ = 0`, finite, `ℵ₀`; successor `α` | `α` forced nonzero limit; `γ_β < α` for `β < α` so `γ_α = α`; predecessors of a height-`α` node unbounded chain | true |
| Conventions, Fodor (R01) | `κ = ℵ₀` | `n ↦ n − 1`: fibres ≤ 2 points, stationary = cofinite | false at `ℵ₀` |
| Example: measurable ⇒ weakly compact | `n = μ = 2` | `IsMeasurable` has `ℵ₀ < κ`; `IsRamsey.partitionRel` at `2 < κ` | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | MeasurableCardinalsAndUltrapowers §1.3 | yes, on main | yes | Mahlo: inaccessible with stationary regulars; the Lean body is identical |
| Layer 1 Examples / Dependencies | MeasurableCardinalsAndUltrapowers §§1.2, 1.4 | yes, on main | yes | measurable uncountable; measurable ⇒ Ramsey; Ramsey ⇒ `κ → (κ)ⁿ_μ` |

- Downstream use: the Erdős–Tarski equivalence (Summary), 5 clauses: uncountable → Mathlib; weakly compact → §1.1 with Tau Ceti `Cardinal.PartitionRel`; inaccessible → Mathlib `Cardinal.IsInaccessible`; linear-order and tree properties → §1.1; `μ` colours → `Cardinal.PartitionRel`. Stated as `tfae_isWeaklyCompact`.
- Downstream use: reflection and `Π¹₁`-indescribability, 4 clauses: stationary in `Set.Iio a` → Mathlib `IsStationary`; Mahlo → MeasurableCardinalsAndUltrapowers §1.3; levels `V_α` → Mathlib `ZFSet.vonNeumann`; expansions → §3.1. All stated in `Suggested.lean`.
- Source locators checked against the text: 1 (Sierpiński 1933, pp. 285–287); Monk's 18 not checked.
- Library declarations opened at the pin: 23 by `#check` (all resolve), with the bodies of `Cardinal.PartitionRel`, `Cardinal.PartitionRel.mono`, `Cardinal.erdos_rado`, `Cardinal.IsInaccessible`, `IsClub`, `IsStationary`, `exists_isStationary_preimage_singleton` read.
- Cross-roadmap citations resolved: 2 (above); scope sentences of HanfNumbers and TransitiveModelsAndAbsoluteness confirmed on main.
- Automatic checks: all passed; dependency check 0 problems, section check 0 findings. Elaboration: 14 `sorry` warnings, nothing else. One-tactic probe (`simp`, `rfl`, `simp_all`, `aesop`, `tauto`, `exact?`): none of the 14 closes. The 26 elaborated signatures agree with the README statements.
- Overlap check: read MeasurableCardinalsAndUltrapowers, TransitiveModelsAndAbsoluteness, HanfNumbers (and ConstructibleUniverse by search); nothing shared: each lists weakly compact cardinals, indescribability or Sierpiński's relation as outside its scope; Mahlo cardinals are owned by MeasurableCardinalsAndUltrapowers §1.3 and cited.
- Filed text: none found.

Source independence: 1 passage compared with 1 source (Sierpiński 1933), none shared; largest share Monk, 18 of 19 locators; contents not compared with Monk, whose text and table of contents could not be read. By locator numbers Layer 0 draws on Monk's Chapters 21 and 24 and Layers 1–3 on results of Chapter 26 in increasing order; §2.2 needing §1.6 forces Layer 1 before Layer 2.

Research link: The headline targets are the Erdős–Tarski characterisation of weakly compact cardinals (1961) and the Hanf–Scott indescribability hierarchy (1961), and they connect to measurable and Ramsey cardinals through MeasurableCardinalsAndUltrapowers §§1.2–1.4. Rests on the README's references and scope section.

Scope: mainstream mathematics — Sierpiński, Ann. Scuola Norm. Sup. Pisa (2) 2 (1933), read on Numdam; weakly compact cardinals are textbook large-cardinal theory (Jech, Set Theory, Springer Monographs in Mathematics, 2003: venue seen on the publisher's listing, sections not opened); Erdős–Tarski 1961 and Hanf–Scott 1961 venues as the README gives them. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Monk's *Notes on Set Theory*: the author's host timed out on five attempts and no other legal copy was found, so none of the Monk locators of the thirteen sampled targets (Theorems 21.5, 22.1–22.3, 24.5, 26.7, 26.11, 26.14, 26.15, Corollary 24.6, Lemmas 26.6, 26.9, 26.10, and the remarks around Theorems 26.14–26.15) was checked against the text.
- The README's two statements about gaps in Monk's proofs (§2.3: only weak Mahloness is concluded; §3.2: the branch sentence is asserted at successor levels) for the same reason.
- The prior-formalization paragraph (atlas-lean and PaperLib declaration names and files): the repository files could not be fetched.
- Erdős–Tarski 1961 and Hanf–Scott 1961: no legal copy looked for beyond the README's own statement that they were not read.

## Source issues

- none

## For the human reviewers

- Not tested: Monk's notes carry 18 of the 19 locators in the layers and could not be read; wording, arrangement and every Monk locator are unchecked.
- Licence: the README names facebookresearch/atlas-lean (Apache 2.0 with a notice against training use) with same-named `IsWeaklyCompact`, `HasTreeProperty`, `IsMahlo`; its files could not be opened to compare statements.
- Licence: Monk's notes are unpublished lecture notes on the author's page, with no stated licence seen.
