# Review of HigherRecursionTheory (pull request #5919 at d84410c)

**Verdict:** needs changes

**Summary.** Changes are still needed, for the one reason the previous review gave: §0.1 asks for a join of reals to be defined, the roadmap TypeTwoComputability on main already defines and owns that join in its §0.1, and the files have not changed since. The rewritten title and description were read against the head sentence by sentence and every claim in them that can be tested holds (the layer summaries, the list of what is proved, 33 admitted statements, the pins). One small correction and one format note are carried over, neither blocking. The questions for the human reviewers are as before.

## R01 (P2) — The join of reals that §0.1 asks to define is already defined by TypeTwoComputability §0.1 on main, and this roadmap does not cite it.

This is the finding of the previous review, and the folder is unchanged: §0.1 still says "Define the join of finitely many reals" (README line 96), the Conventions still say that tuples of reals are "joined coordinatewise" (line 65), and neither the README nor the new description names TypeTwoComputability. The join is what §1.1 runs every program against (line 174) and what §§1.2, 3.1 and 8.4 relativize with, so an implementer would write a second join of streams beside the one another roadmap owns.

On main, `TauCetiRoadmap/TypeTwoComputability/README.md` §0.1 defines `join p x` with `join p x (2k) = p k` and `join p x (2k + 1) = x k`; its `Suggested.lean` declares it (`def join (p x : ℕ → ℕ) : ℕ → ℕ`), and its Scope and ownership opens "This roadmap owns joins of streams". That roadmap is on main at this pull request's merge base. The two readings give different objects: for the constant streams `0` and `1` the parity join is `k ↦ k % 2`, while "coordinatewise" read as `n ↦ Nat.pair (x n) (y n)` is the constant stream `1`. The pinned Tau Ceti has only the join of sets (`Set.join`, `TauCeti/Computability/Join.lean`).

The smallest repair: in §0.1 replace the sentence by one that takes the join of two reals from TypeTwoComputability §0.1 and defines the join of finitely many by iterating it; change "joined coordinatewise" in the Conventions to match; add TypeTwoComputability §0.1 to the `*Needs:*` line of §0.1, to Scope and ownership, and as a `### From TauCetiRoadmap.TypeTwoComputability` entry of the supplier contracts. If a different join is wanted (the coordinatewise pairing, say), §0.1 would instead define that one explicitly, say in one clause how it differs from TypeTwoComputability's, and prove the two computable from each other.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 (uncited) | TypeTwoComputability §0.1 | on main | — | owns the join of two streams; not cited |

## C01 — In the route of §7.3, "the quotient is `1`, `1 + η` or `1 + η + 1`" leaves out the empty order.

Carried over unchanged (line 984). The theorem is stated for every computable linear order with no hyperarithmetic descending sequence, and an order on a subset of `ℕ` may be empty; its quotient by `∼` is empty, which is none of the three types listed, although the conclusion holds. Adding "for a nonempty order" to the sentence is enough.

## N01 — `IsPi11`, `IsDelta11` and the theorem names of `Suggested.lean` do not occur in the README.

Carried over unchanged: the two definitions could be named once in §1.2, as `IsSigma11Cantor` is.

## Previous findings

- R01 — not repaired: "A real `x : ℕ → ℕ` is the oracle `(x : ℕ →. ℕ)`. Define the join of finitely many reals." No citation of TypeTwoComputability in the README or the description. Raised again as R01.
- C01 — not repaired: "the quotient is `1`, `1 + η` or `1 + η + 1`". Raised again as C01.
- N01 — not repaired: `IsPi11` and `IsDelta11` occur nowhere in the README. Raised again as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 join of reals | `x = 0`, `y = 1` constant | TypeTwoComputability: `join 0 1 k = k % 2`; coordinatewise pairing: `Nat.pair 0 1 = 1·1 + 0 = 1`, constant | two different objects, one owner on main | R01 |
| 7.3 classification (route) | empty order; well-order | quotient empty, not `1`; well-order: quotient `1`, an initial segment of the first block | theorem true, one route sentence incomplete | C01 |
| 5.2 uniform Kleene (description: "`T_n` embeds into its product exactly when `n` is in the set") | `n ∈ A`; `n ∉ A` | `n ∈ A`: `S_n` has a path, zipping embeds `T_n`, `rank T_n ≤ rank P_n`; `n ∉ A`: `T_n` ill-founded, `P_n` well-founded, no embedding | description agrees with README | none |
| description: proof status | 54 theorems of `Suggested.lean` | 33 with `sorry`, 21 proved; each proved item the description lists is among the 21 | true | none |

The rows for the statements not touched stand as in the previous review, of `d84410c`.

- The description read against the head: ten layers 0–9; the fallback `7` and the Checks on `0` and the left operand (§2.3); `H_{2^{2^b}}` (§3.4); the `Σ¹₁`-hard raw rank test (§4.3); Montalbán VI.2 (§6.1); Marks Exercises 3.16, 3.30 (§8.2); the Check of §8.1; the fixed witness of §9.5; Ash–Knight in §9.6; the out-of-scope list against Scope and ownership; Marker 11.8, 11.9 p. 137; Astor et al. section 2.3, p. 4; Moschovakis 2H.4, 2H.5, 3B, 3D.14, 3E.1. All agree. The headlines it says are stated are declared, and the module docstring lists the others with what each lacks.
- Pins: Lean v4.37.0-rc1, Mathlib 9a422c5b4, Tau Ceti f98bd9c3c, as the description says. The topic check passes (`Roadmap topics valid`).
- Elaboration of `Suggested.lean`: 33 `declaration uses sorry` warnings and nothing else.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`. No change outside the folder; no id cited that an open pull request drops; no other open pull request changes this roadmap.
- Library declarations opened at the pin: `Set.join` (`TauCeti/Computability/Join.lean`). Cross-roadmap text opened on main: TypeTwoComputability §0.1, its `Suggested.lean` and its Scope and ownership.
- Source locators: none re-opened (no passage of the folder changed); the 78 of the previous review stand.
- Overlap check: read CountableStructureSpaces, SecondOrderArithmetic, ComputabilityTheory, TypeTwoComputability, CountableModelCounting, BorelEquivalenceRelations (main) and InfiniteGamesAndDeterminacy (open) as in the previous review, and TypeTwoComputability again at main; the join of two streams is shared with TypeTwoComputability, owner TypeTwoComputability §0.1 (R01); nothing else shared.

Source independence: changed passages only; no passage of the folder changed, so nothing new was compared. As in the previous review: 14 passages compared with 5 sources, none shared beyond theorem statements of a dozen words; largest share Montalbán, 43 of 110 source mentions; contents compared with Montalbán (Chapters I–VI) and Marks (Chapters 1–3): independent.

Research link: §9.4 is Nadel's bound (1974) as in Montalbán, Corollary VI.19; §8.4 is Silver's theorem for `Π¹₁` relations by Harrington's proof (Marks, Theorem 3.24); Layer 7 is Harrison (1968) as in Montalbán VI.6–VI.11. Rests on the README's sources, read in the previous review.

## Not verifiable

- Sacks, *Higher Recursion Theory*, I.2.1–I.2.3 and I.3.1–I.3.3 (§§2.1, 2.3, including the fallback value `7`): the citation resolves only to a paywalled page. The description now says these were checked against the publisher's sample pages of Chapter I; I could not read those pages, so that sentence is untested.
- Nadel 1974 (§9.4): not read; the README cites it through Montalbán only, and the description says so.

Automatic checks set aside as false positives: the words "so far" in §6.3 describe the moves already played in a game, not the state of the text.

## Source issues

- **Error** in Marks, *Effective descriptive set theory* at Exercise 3.9, p. 26: the source says II has a winning strategy computable from `O` in the strong Choquet game on `Σ¹₁` sets; it should claim existence only, since a strategy reading finitely much of I's point loses; affects nothing.
- **Misprint** in Montalbán, *Computable Structure Theory: Beyond the Arithmetic* at section II.9, p. 50 (and Exercise II.63): the source says some structures have `r(A)` equal to the parameterless Scott rank plus one; it should be the Scott rank equal to `r(A) + 1`; affects nothing.
- **Misprint** in Montalbán, *Computable Structure Theory: Beyond the Arithmetic* at Theorem VI.17 (proof), p. 97: the source says the family obtained by overspill is indexed by `ξ < α*` and then uses its level `α*`; it should be indexed by `ξ ≤ α*`; affects nothing.
- **Misprint** in Marks, *Effective descriptive set theory* at Theorem 1.23(3), p. 9: the source says the map is `y ↦ S_y` but then bounds the rank of `T_y`; it should be the rank of `S_y`; affects nothing.
- **Misprint** in Marks, *Effective descriptive set theory* at Definition 2.26, p. 23: the source says the universal set is a subset of the product of two copies of Baire space while indexing its sections by numbers; it should be a subset of `ω × ω^ω`; affects nothing.
- **Misprint** in Marks, *Effective descriptive set theory* at Exercise 3.11, p. 27: the source says the set is defined by `ω₁ˣ` equal to an ordinal written with `x` attached to `ck`; it should be `ω₁ˣ = ω₁ᶜᵏ`; affects nothing.

## For the human reviewers

- Scope: 88 of the README's 110 source mentions are to Montalbán's draft of 2025-04-22, Marks's notes and Marker's 2013 notes; the results are classical (Sacks 1990, Moschovakis 2009). Marker's notes also exist as a published book, whose numbering was not compared.
- Scope: §2.5 (the padded-sum compiler from trees to notations) is a derived theorem with its proof written out; the README and the description say no source states it. The previous review checked the proof and its Checks.
- Scope: the first Check of §8.1 contradicts Marks's Exercise 3.9 as worded (README lines 1038–1046); the Check's argument was verified, and a logician may want to confirm the reading.
- Licence: Moschovakis's two texts were read from copies taken from his own university page; whether that page is an accepted place is for a human.
- Not tested: wording was not compared with Sacks or Nadel (10 of 110 source mentions), whose texts could not be read.
