# Review of HigherRecursionTheory (pull request #5919 at 9b0c666)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. §0.1 now takes the join of two reals from TypeTwoComputability §0.1 and iterates it, and the Conventions, the `*Needs:*` line, Scope and ownership, the supplier contracts and the description all say so; the route of §7.3 and the names in §1.2 are repaired as well. One small correction (a Dependencies sentence the repair left behind) and one format note remain, neither blocking. The questions for the human reviewers are as before.

## C01 — The Dependencies paragraph of Layer 0 still says the layer uses only Mathlib and Tau Ceti.

"Layer 0 uses only Mathlib and Tau Ceti." (README line 138) was true before this change; now §0.1 of the same layer takes its join from another roadmap and lists "TypeTwoComputability §0.1" in its `*Needs:*` line (line 107), so a reader who plans the layer from its Dependencies paragraph misses a supplier. Adding "and the join of TypeTwoComputability §0.1" to the sentence is enough.

## N01 — The theorem names of `Suggested.lean` do not occur in the README.

Carried over, reduced: `IsSigma11`, `IsPi11` and `IsDelta11` are now named in §1.2; the 54 theorem names are still only in the Lean file, so a prose statement is matched to its formal one by its section number alone.

## Previous findings

- R01 — repaired: "The join of two reals is TypeTwoComputability's `join` (its §0.1: `join x y (2k) = x k` and `join x y (2k + 1) = y k`), and the join of finitely many reals iterates it". The repair left one stale sentence (C01).
- C01 — repaired: "for a nonempty order the quotient is `1`, `1 + η` or `1 + η + 1`".
- N01 — partly repaired: "`Σ¹₁` (`IsSigma11`) … `Π¹₁` (`IsPi11`) … `Δ¹₁` (`IsDelta11`)"; the theorem names remain unnamed in the README. Carried as N01.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 (and Conventions, Scope and ownership, supplier contracts) | TypeTwoComputability §0.1 | on main and at this pull request's merge base, `### 0.1 Joins` | yes | defines `join p x` with `join p x (2k) = p k`, `join p x (2k + 1) = x k`; its `Suggested.lean` declares `join (p x : ℕ → ℕ) : ℕ → ℕ`; its Scope owns joins of streams |

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 join of two reals, as quoted | constant streams `0`, `1`; addresses `2k`, `2k + 1` | README: `join x y (2k) = x k`, `(2k+1) = y k`; supplier, with `p = x`, `x = y`: the same; `join 0 1 k = k % 2`, the supplier's own Check | agree | none |
| 0.1 iterated join | `m = 1, 2, 3` | `m = 1`: `x₀`; `m = 2`: `join x₀ x₁`; `m = 3`: `x₀` at `2k`, `x₁` at `4k + 1`, `x₂` at `4k + 3`, each real recovered computably | well defined, injective | none |
| 1.2 names | `IsSigma11`, `IsPi11`, `IsDelta11` in `Suggested.lean` | `IsPi11 p := IsSigma11 fun n => ¬ p n`; `IsDelta11 p := IsSigma11 p ∧ IsPi11 p`; README: negation is `Σ¹₁`; both | agree | none |
| 7.3 route | empty order; one-point order; `ω₁ᶜᵏ·(1 + η)` | empty: excluded by "nonempty", theorem still holds (empty initial segment); one point: quotient `1`; Harrison: quotient `1 + η` | route sentence true | none |
| Layer 0 Dependencies | §0.1 `*Needs:*` line | names TypeTwoComputability §0.1; paragraph says Mathlib and Tau Ceti only | stale | C01 |

The rows for the statements not touched stand as in the previous review, of `d84410c`.

- Changed passages read: Conventions (line 65), §0.1 (lines 96–107), §1.2 (lines 204–209), §7.3 route (lines 986–990), Scope and ownership (lines 1399–1400), supplier contracts (lines 1469–1472). The sections named as users of the join were opened: §1.1 (line 176, lists §0.1 in its `*Needs:*`), §1.2 (line 208), §3.1 (line 549), §8.4 relativization.
- Seeded sample: of its targets only §1.2 falls in a changed passage, and the change there adds names only; no source locator was added or changed.
- Cross-roadmap text opened on main: TypeTwoComputability README §0.1 and Scope and ownership, and its `Suggested.lean` (`join`, `join_two_mul`, `join_two_mul_add_one`). `Suggested.lean` of this roadmap uses no join of reals (only Tau Ceti's `Set.join`), so no Lean statement changed.
- Description against the head: it now says "Joins of reals are TypeTwoComputability's (§0.1 there), iterated"; 33 admitted statements (33 `sorry` warnings counted); no sentence contradicted.
- Elaboration of `Suggested.lean`: 33 `declaration uses sorry` warnings and nothing else.
- Dependency check: `depcheck: 39 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder. No id cited that an open pull request drops; no other open pull request changes this roadmap.
- Automatic checks: all pass but the one on process words (one hit, set aside below); a bare `import Mathlib` is noted and is not a remark.
- Overlap check: read TypeTwoComputability at main again, and CountableStructureSpaces, SecondOrderArithmetic, ComputabilityTheory (main), AdmissibleSets, InvariantDescriptiveSetTheory, InfiniteGamesAndDeterminacy (open) as listed closest; the join of two streams is shared with TypeTwoComputability, owner TypeTwoComputability §0.1, now cited; nothing else shared.

Source independence: changed passages only; the changed passages cite no source and were compared with TypeTwoComputability §0.1 alone (a formula of a dozen symbols). As in the previous reviews: 14 passages compared with 5 sources, none shared beyond theorem statements of a dozen words; largest share Montalbán, 43 of 110 source mentions; contents compared with Montalbán (Chapters I–VI) and Marks (Chapters 1–3): independent.

Research link: §9.4 is Nadel's bound (1974) as in Montalbán, Corollary VI.19; §8.4 is Silver's theorem for `Π¹₁` relations by Harrington's proof (Marks, Theorem 3.24); Layer 7 is Harrison (1968) as in Montalbán VI.6–VI.11. Rests on the README's sources, read in the previous reviews.

Scope: mainstream mathematics — mathematical logic; headlines in Sacks, *Higher Recursion Theory* (Springer 1990), Moschovakis, *Descriptive Set Theory* (AMS Surveys 155, 2009), Harrison (Trans. AMS 131, 1968), Nadel (Ann. Math. Logic 7, 1974), Silver (Ann. Math. Logic 18, 1980); venues read in the bibliographies of Montalbán's draft and Moschovakis's survey. No cited author matches the pull request's author.

## Not verifiable

- Sacks, *Higher Recursion Theory*, I.2.1–I.2.3 and I.3.1–I.3.3 (§§2.1, 2.3): the citation resolves only to a paywalled page; the description's sentence that these were checked against the publisher's sample pages is untested. Unchanged by this head.
- Nadel 1974 (§9.4): not read; cited through Montalbán only, as the description says.

Automatic checks set aside as false positives: the words "so far" in §6.3 describe the moves already played in a game, not the state of the text.

## Source issues

- none

## For the human reviewers

- Scope: 88 of the README's 110 source mentions are to Montalbán's draft of 2025-04-22, Marks's notes and Marker's 2013 notes; the results are classical (Sacks 1990, Moschovakis 2009). Marker's notes also exist as a published book, whose numbering was not compared.
- Scope: §2.5 (the padded-sum compiler from trees to notations) is a derived theorem with its proof written out; the README and the description say no source states it. An earlier review checked the proof and its Checks.
- Scope: the first Check of §8.1 contradicts Marks's Exercise 3.9 as worded; the Check's argument was verified in an earlier review, and a logician may want to confirm the reading.
- Licence: Moschovakis's two texts were read from copies taken from his own university page; whether that page is an accepted place is for a human.
- Not tested: wording was not compared with Sacks or Nadel (10 of 110 source mentions), whose texts could not be read.
