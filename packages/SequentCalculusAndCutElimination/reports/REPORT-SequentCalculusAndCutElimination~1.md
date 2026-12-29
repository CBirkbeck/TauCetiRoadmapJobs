Triage (claude) of REPORT-SequentCalculusAndCutElimination~1 at c622521
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the second Check of §2.3 of
`TauCetiRoadmap/SequentCalculusAndCutElimination/README.md` (unchanged between `cef3d02d8429` and
`c622521`): Peirce's law `⇒ ((p → q) → p) → p` has a derivation without cuts of height `3`, "which
is its least height". The Check does not say what `p` and `q` are. The only reading the README
supplies is that of the Conventions and of the Check of §1.1 ("for atoms `p`, `q`"): atomic means
Mathlib's `BoundedFormula.IsAtomic`, which the Conventions gloss as "equations and relation atoms".
Where the README wants a propositional letter it says so (§4.1: "a nullary relation atom `p`"); §2.3
does not. So the Check asserts least height `3` for every atomic `p`, equations included.

**Counterexample, worked by hand against the rules of §1.2.** Take `p = (t = t)` for any term `t`,
`q` arbitrary, `A = (p → q) → p`, `P = A → p`.

1. `impR` on `P ∈ Δ`: from `A ⇒ P, p` infer `⇒ P`.
2. `ref` with the term `t`: from `A, t = t ⇒ P, p` infer `A ⇒ P, p`.
3. `A, t = t ⇒ P, p` is an initial sequent (`ax`): the atomic formula `t = t = p` lies on both sides.

Initial sequents have height `0`, so this derivation has height `2` and no cut. Hence `3` is not the
least height for this `p`. (Height `1` is impossible: with empty antecedent only `impR`, `ref` and
`cut` apply to `⇒ P`, and their premises `A ⇒ P, p`, `t' = t' ⇒ P`, `⇒ P, φ` are not initial, the
first having no atomic formula or `⊥` on the left, the second no atomic formula on the right, the
third an empty antecedent. So the least height is exactly `2`.)

**The statement is right for every other atomic `p`.** I checked the lower bound by hand, for
derivations of any cut rank: let `p` be atomic and not of the form `t = t`, `q` any formula. A
derivation of `⇒ P` of height at most `2` ends in `impR`, `ref` or `cut` (the other rules need a
formula in the antecedent or a universal formula in the succedent).

- `impR`: the premise `A ⇒ P, p` must have height at most `1`. It is not initial. Its last rule
  cannot be `impR` (same sequent), `impL` on `A` (left premise `A ⇒ P, p, p → q` has no atomic
  formula or `⊥` on the left), `cut` (left premise has antecedent `{A}`), `allL`, `allR`, `repl`
  (no universal formula, no equation in the antecedent); `ref` gives `A, t = t ⇒ P, p`, initial only
  if `p` is `t = t`.
- `ref`: the premise `t = t ⇒ P` must have height at most `1`. `impR` gives `t = t, A ⇒ P, p`,
  initial only if `p` is `t = t`; `ref` and `repl` leave an antecedent of reflexive equations and the
  succedent `{P}`, with no shared atomic formula; a `cut` on `φ` needs `t = t, φ ⇒ P` initial, so
  `φ = ⊥`, and then `t = t ⇒ P, ⊥` is not initial.
- `cut` on `φ`: `⇒ P, φ` of height at most `1` forces (last rule `impR` on `φ` or `ref`) `φ` to be
  `⊥ → β`, `a → a` with `a` atomic, or `t = t`. Then `φ ⇒ P` of height at most `1` fails: `impR` on
  `P` gives `φ, A ⇒ P, p`, initial only if `φ = p`, i.e. `p = (t = t)`; `impL` on `φ = α → β` has left
  premise `φ ⇒ P, α` with no atomic formula on the left; `ref`, `repl` leave `P` alone on the right;
  a further cut needs cut formula `⊥` and then `φ ⇒ P, ⊥` initial, which it is not.

The height-`3` derivation exists for every `p`, `q`: `impR`; `impL` on `A` with right premise
`A, p ⇒ P, p` initial; `impR` on `p → q` in the left premise, giving the initial `A, p ⇒ P, p, p → q, q`.

**Kind.** The Check is right in substance and imprecise: it fails exactly when `p` is a reflexive
equation `t = t`, which the README's own notion of atom admits and whose `ref` rule (§1.2, Check
"`⇒ t = t` has a derivation of height `1`") provides the shortcut.

**From the reporter (data, not relied on).** The pull request
https://github.com/TauCetiProject/TauCeti/pull/72877 says its module proves both minimality
statements (`2` for `p = (t = t)`, `3` for every other atomic `p`, any `q`, any cut-rank bound) and
names `Term.isLeast_height_peirce_equal_self`. I did not elaborate that module; the verdict rests on
the hand derivation and case analysis above, which agree with it.

**Same defect elsewhere in the README (not part of the anchor; for the person correcting).** The
Check of §3.3 says `¬¬p ⇒ ¬¬p` "has least height `4` without cuts" with `p` called "the atom `p`".
For `p = (t = t)` there is a cut-free derivation of height `3`: `impR` on `¬¬p`; `impL` on
`¬p = p → ⊥` in the antecedent, whose right premise is closed by `botL` and whose left premise
`¬¬p, ¬p ⇒ ¬¬p, ⊥, p` follows by `ref` from an initial sequent. The Checks of §3.1 and §3.2 and the
Examples of Layers 2 and 3 quantify over least heights of sequents built from the same `p`, `q`; I
did not recompute them for a reflexive equation, but they are stated as inequalities for specific
letters and need the same reading fixed.

## Correction

`TauCetiRoadmap/SequentCalculusAndCutElimination/README.md`, Layer 2, §2.3, second Check: restate
the item so that the least height is claimed only where it holds. For instance:

- The excluded middle `⇒ p ⊔ ¬p` and Peirce's law `⇒ ((p → q) → p) → p` have derivations without
  cuts, the second of height `3`. For an atomic `p` that is not a reflexive equation `t = t` (in
  particular for a nullary relation atom) and any `q`, `3` is the least height of a derivation of
  Peirce's law, with or without cuts. For `p = (t = t)` the least height is `2`: right implication,
  then `ref`, then an initial sequent.

The same file, Layer 3, §3.3, second Check (and the Checks of §3.1, §3.2 and the Layer 2 and Layer 3
Examples that speak of least heights of sequents in `p`, `q`): state that `p` and `q` are distinct
nullary relation atoms (propositional letters), or exclude reflexive equations as above; for
`p = (t = t)` the sequent `¬¬p ⇒ ¬¬p` has a cut-free derivation of height `3`. No item is deleted;
`Suggested.lean` pins none of these Checks and needs no change.
