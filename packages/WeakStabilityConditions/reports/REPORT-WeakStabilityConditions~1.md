Triage (claude) of REPORT-WeakStabilityConditions~1 at 17c6c1f
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the first Check of §0.2 (Layer 0) of
`TauCetiRoadmap/WeakStabilityConditions/README.md`, unchanged on main at `17c6c1f`. It is stated
for an arbitrary finitely generated `k[x]`-module `M`, with no condition on `M_tors`, and gives a
filtration with two steps and two slopes. The same section defines an HN filtration as a chain
`0 = E₀ ⊂ ⋯ ⊂ Eₙ = E` "whose factors are nonzero and semistable with slopes strictly decreasing",
and the Conventions repeat that "Harder–Narasimhan filtrations have nonzero factors". §0.2 also
proves uniqueness, so "the HN filtration of `M`" denotes one definite chain.

**Checked by hand.**

- `M = k[x]`: `M_tors = 0`, so the chain `0 ⊂ M_tors ⊂ M` has first factor `0`, which the
  definition excludes. `k[x]` is semistable of slope `0` (the §0.1 Checks already say it is stable
  in the sense of W4), so its HN filtration is `0 ⊂ k[x]`, with the single slope `0`; no factor of
  slope `+∞` occurs.
- `M = k = k[x]/(x)`: `M_tors = M`, so the second factor `M/M_tors` is `0`. `Im Z(k) = 0`, so `k`
  is semistable of slope `+∞` by §0.1(c), and its HN filtration is `0 ⊂ k`, with the single slope
  `+∞`.
- `M = 0`: the chain has no step at all (`n = 0`); §0.2 asks for HN filtrations of nonzero objects
  only.
- The general case. A nonzero torsion `M` has `Im Z(M) = 0` and is semistable of slope `+∞` by
  §0.1(c). A nonzero torsion-free `M` is semistable of slope `0`: a nonzero proper submodule `F`
  has positive rank, so `μ(F) = 0`, and `M/F` is nonzero of slope `0` or `+∞`, so `μ(F) ≤ μ(M/F)`
  (W4). Hence, when `0 ≠ M_tors ≠ M`, the chain `0 ⊂ M_tors ⊂ M` has nonzero semistable factors of
  slopes `+∞ > 0` and is the HN filtration by uniqueness; when `M_tors = 0` or `M_tors = M` and
  `M ≠ 0`, the HN filtration is `0 ⊂ M`.

So the Check is true exactly when `M_tors` is neither `0` nor `M`, and false as written for
`k[x]`, for `k`, and for every nonzero module that is torsion or torsion-free. The kind
`missing-hypothesis` is right.

**From the reporter, read as data.** The declaration is newer than the pinned Tau Ceti (no match
for `hnFiltration_rank` in the pinned sources), so I read its statement in the diff of
https://github.com/TauCetiProject/TauCeti/pull/66864: `hnFiltration_rank_of_torsion_ne` takes
`Submodule.torsion k[X] M ≠ ⊥` and `Submodule.torsion k[X] M ≠ ⊤` and concludes, for every
`F : (rank k).HNFiltration M`, that `F.n = 2`, that `F.chain 1` is the torsion submodule, and that
the two factors have slopes `⊤` and `0`. This is the statement proved above under the two
hypotheses, and agrees with my hand check; the verdict rests on the hand check, not on the name.

**Scope.** `Suggested.lean` pins no statement about this example (it has no `k[x]` declaration),
so only the README is affected. The other Checks of §0.1 and §0.2 that use `Z = i·rank` do not
depend on the anchor: the second Check of §0.2 is about the opposite category, and the §0.1 Checks
are consistent with the corrected statement (`k[x]` semistable of slope `0`; `k[x] ⊕ k` not
semistable, with `M_tors = k` neither `0` nor `M`).

## Correction

One item changes: the first Check of §0.2 (Layer 0, "Harder–Narasimhan filtrations") in
`TauCetiRoadmap/WeakStabilityConditions/README.md`. It should be restated, not removed, along
these lines:

- On finitely generated `k[x]`-modules with `Z = i·rank`, let `M` be nonzero. If `M_tors` is
  neither `0` nor `M`, the HN filtration of `M` is `0 ⊂ M_tors ⊂ M`, with slopes `+∞ > 0`.
  Otherwise `M` is semistable and its HN filtration is `0 ⊂ M`: of slope `+∞` when `M` is torsion,
  and of slope `0` when `M` is torsion-free. In every case the filtration is `0 ⊆ M_tors ⊆ M` with
  the repeated step left out, since factors are nonzero.

No other layer, no definition and nothing in `TauCetiRoadmap/WeakStabilityConditions/Suggested.lean`
needs to change.
