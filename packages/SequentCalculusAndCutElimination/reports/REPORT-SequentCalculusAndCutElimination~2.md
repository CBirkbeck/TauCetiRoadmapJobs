Triage (claude) of REPORT-SequentCalculusAndCutElimination~2 at eb91908
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the second Check of §3.3 of
`TauCetiRoadmap/SequentCalculusAndCutElimination/README.md`, present unchanged at `eb91908`: the
sequent `¬¬p ⇒ ¬¬p` "has least height `4` without cuts", with `p` called "the atom `p`" in the same
sentence. The Conventions define atomic as Mathlib's `BoundedFormula.IsAtomic`, glossed "equations
and relation atoms, not `⊥`", and the Check of §1.1 uses "atoms `p`, `q`" in that sense. Where the
README means a propositional letter it says so (§4.1: "a nullary relation atom `p`"); §3.3 does not.
So the Check asserts least cut-free height `4` for every atomic `p`, equations included.
`Suggested.lean` pins no statement about this sequent.

**Counterexample, worked by hand against the rules of §1.2.** Let `p = (t = t)` for a term `t`,
`N = ¬p = p → ⊥`, `NN = ¬¬p = N → ⊥`.

1. `impR` on `NN ∈ Δ`: from `NN, N ⇒ NN, ⊥` infer `NN ⇒ NN`.
2. `impL` on `N = p → ⊥ ∈ Γ`: left premise `NN, N ⇒ NN, ⊥, p`; right premise `NN, N, ⊥ ⇒ NN, ⊥`,
   initial by `botL`.
3. `ref` with `t` on the left premise: from `NN, N, t = t ⇒ NN, ⊥, p` infer `NN, N ⇒ NN, ⊥, p`; the
   premise is initial by `ax`, since the atomic formula `t = t = p` lies on both sides.

No cut is used and the height is `max(1, 0) + 1 + 1 = 3`. So `4` is not the least cut-free height
for this `p`.

**Lower bounds, checked by hand (cut-free derivations of `NN ⇒ NN`, `p` atomic).** Rules keep
their principal formulas, so antecedent and succedent only grow going up. No universal formula
ever occurs, so the only applicable rules are `impL`, `impR`, `ref`, `repl`. `⊥` enters an
antecedent only in the right premise of `impL` on `N` or `NN`. Follow, from the root, the left
premise at every `impL`: this branch never has `⊥` on the left, so it ends in an `ax` leaf, with an
atomic formula on both sides. The only atomic formula that can enter a succedent is `p`, and only
by `impL` on `N`, which needs `N` in the antecedent, which only `impR` on `NN` provides. So the
branch contains `impR(NN)` and `impL(N)`, and `p` must also reach its antecedent. That happens only
by `impR` on `N` (which needs `N` in the succedent, hence a prior `impL` on `NN`), or by `ref` or
`repl`.

- If `p` is not a reflexive equation, `ref` and `repl` cannot produce `p` before `impR(N)` has put
  it there: until then every atomic formula of the antecedent is a reflexive equation (`ref` adds
  one; `repl` with `s = t` reflexive replaces `φ[s]` by the same formula). So the branch contains
  the four rules `impR(NN)`, `impL(N)`, `impL(NN)`, `impR(N)` and the height is at least `4`. Height
  `4` is attained for every `p`: `impR(NN)`, `impL(NN)`, `impR(N)`, `impL(N)`, the right premises
  closed by `botL` and the last left premise by `ax`. So the Check is right for every atomic `p`
  other than `t = t`, in particular for a nullary relation atom.
- If `p` is `t = t`, the branch contains at least `impR(NN)`, `impL(N)` and one further rule putting
  `p` in the antecedent, so the height is at least `3`, and `3` is least by the derivation above.

**Kind.** Right in substance and imprecise: the Check fails exactly for a reflexive equation, which
the README's own notion of atom admits and for which the rule `ref` of §1.2 gives the shortcut. The
remaining clauses of the Check stand for every atomic `p`: the derivation of height `3` with one
cut on `p` exists, `¬¬p ⇒ p` and `p ⇒ ¬¬p` have derivations of height `2`, and the cut-free least
height (`4` or `3`) is at most `tower 1 3 = 8`.

**From the reporter (data, not relied on).** The pull request
https://github.com/TauCetiProject/TauCeti/pull/74134 (merged) states least-height theorems for this
sequent, among them `BoundedFormula.IsAtomic.isLeast_height_not_not_self_of_ne_zero` and
`Term.isLeast_height_not_not_equal_self`, and a table giving `4` (not `t = t`) and `3` (`t = t`)
without cuts. I read the statements' headers in the merged commit and did not elaborate the module;
the verdict rests on the derivation and the branch argument above, which agree with the table.

**Related.** The triage of `REPORT-SequentCalculusAndCutElimination~1`
(`packages/SequentCalculusAndCutElimination/reports/REPORT-SequentCalculusAndCutElimination~1.md`)
confirmed the same defect for Peirce's law in the Check of §2.3 and already noted this one; at
`eb91908` neither Check has been corrected, so one pull request can correct both.

## Correction

`TauCetiRoadmap/SequentCalculusAndCutElimination/README.md`, Layer 3, §3.3, second Check: restate
the item so that the least height is claimed only where it holds. For instance:

- For an atomic `p` that is not a reflexive equation `t = t` (in particular a nullary relation
  atom), the identity sequent `¬¬p ⇒ ¬¬p` has least height `4` without cuts and a derivation of
  height `3` with one cut, on the atom `p` (cut rank `1`), through `¬¬p ⇒ p` and `p ⇒ ¬¬p`, each of
  height `2`; `4 ≤ tower 1 3 = 8`. For `p = (t = t)` the least height without cuts is `3`: right
  implication on `¬¬p`, left implication on `¬p`, then `ref` before an initial sequent.

The same reading should be fixed in the items that speak of least heights of sequents in the same
letters: Layer 2, §2.3, second Check (Peirce's law, corrected in the triage of report 1), the
Checks of §3.1 and §3.2, the third Check of §3.3, and the Examples of Layer 3, by saying that `p`
and `q` there are distinct nullary relation atoms or by excluding reflexive equations. No item is
deleted. `TauCetiRoadmap/SequentCalculusAndCutElimination/Suggested.lean` pins none of these Checks
and needs no change.
