Triage (claude) of REPORT-TopologicalDataAnalysis~1 at e31128f
Verdict: rejected

## Evidence

**What the roadmap asserts.** In `TauCetiRoadmap/TopologicalDataAnalysis/Suggested.lean` (Layer 2
definitions, lines 228–254) a matching of two diagrams is a structure with a set `dom` of points
of `D`, a set `cod` of points of `E` and an equivalence `toEquiv : dom ≃ cod`. `Matching.cost` is
the maximum of the supremum of `pointDist` over matched pairs and the suprema of `diagDist` over
the points outside `dom` and outside `cod`; `Matching.qCost M q` is the `1/q`-th power of the sum
of the three corresponding `ℝ≥0∞` sums of `q`-th powers. The prose agrees:
`TauCetiRoadmap/TopologicalDataAnalysis/README.md` § 2.1 says only "a partial bijection between
`Diagram.Pt D` and `Diagram.Pt E`" and § 2.2 gives `qCost` as "(Σ matched pointDist^q + Σ
unmatched diagDist^q)^(1/q), sums in `ℝ≥0∞`". The file is unchanged between the commit the
reporter read (`d5679ba88256`) and main (`e31128f`): the diff of `Suggested.lean` between the two
is empty.

**What the report claims.** Not that the definition is mathematically wrong, but that the Tau Ceti
library, when it implemented target 2.1, chose another carrier, `Matching D E := D.Pt ≃. E.Pt`
(Mathlib's `PEquiv`), so the pinned body of `qCost`, which mentions `M.dom`, `M.cod` and
`M.toEquiv`, cannot be typed against that library definition.

**What I checked myself.**

- The pinned Tau Ceti (`lake-manifest.json`, rev `f98bd9c3c208`) contains no persistence
  `Matching`, `bottleneckDist` or `Persistence/Bottleneck.lean` (grep of the pinned checkout for
  `Matching (D E`, `bottleneckDist`: no hit). `Suggested.lean` declares `Matching`, `cost`, `qCost`
  itself, in its own namespace `TauCetiRoadmap.TopologicalDataAnalysis`, so against the pins it is
  statable as written; nothing in it refers to a library `Matching`. The kind `unprovable-pin` does
  not apply: no pinned statement is false or unstatable against the pinned libraries.
- The library file `TauCeti/AlgebraicTopology/Persistence/Bottleneck.lean` at the merge commit
  `47655b8b5f00` (read as data) does define `abbrev Matching (D E : Diagram) : Type := D.Pt ≃. E.Pt`
  (line 148), with `cost` characterised by `M x = some y`, `M x = none`, `M.symm y = none`. This is
  newer than the pin.
- The two carriers are the same mathematics. A `PEquiv` `f` gives `dom = {x | f x ≠ none}`,
  `cod = {y | f.symm y ≠ none}` and the bijection `x ↦ y` with `f x = some y`; conversely a triple
  `(dom, cod, e)` gives the partial map that is `some (e x)` on `dom` and `none` elsewhere, with
  the symmetric inverse (classical decidability of membership). These are mutually inverse. Under
  this correspondence the library's `qCost` body quoted in the pull request,
  `∑' x, (M x).elim (diagDist x ^ q) (pointDist x · ^ q) + ∑' y, (M.symm y).elim (diagDist y ^ q) 0`
  to the power `1 / q`, splits in `ℝ≥0∞` (where every sum is unconditional, so a sum over a type
  is the sum over a subset plus the sum over its complement) as: matched sum over `dom` + sum of
  `diagDist^q` over the complement of `dom` + sum of `diagDist^q` over the complement of `cod`,
  which is the pinned body term for term. The same holds for `cost` with suprema. So the pinned
  `qCost` and the library's have the same value on corresponding matchings, and `bottleneckDist`,
  `wassersteinDist` (infima over corresponding index types) agree.

**What I take from the reporter.** Only that the worker met the mismatch and restated `qCost` on
the library's carrier "with the same value" (their words, in the pull request's deviations
section); this agrees with my check above and is itself a statement that the roadmap's definition
is not wrong.

**Why rejected.** The anchor is right as written. Encoding a partial bijection as
`(dom, cod, dom ≃ cod)` rather than as a `PEquiv` is a choice of convention the roadmap may make;
`Suggested.lean` is an acceptance test with its own simple definitions against the pinned
libraries, not a mirror of the library's later API, and the README (which is what target 2.1 was
implemented from) does not fix the carrier. The divergence was introduced by the library's
implementation of 2.1 after the pin, and the worker bridged it without changing any value or any
headline statement. The remaining pinned use of `M.dom`/`M.cod` (the matching statement at lines
296–297 of `Suggested.lean`) translates the same way (`x ∈ M.dom` is `M x ≠ none`,
`y ∈ M.cod` is `M.symm y ≠ none`).

**Note for a person (not a correction).** When the Tau Ceti pin is next bumped past
`47655b8b5f00`, `Suggested.lean` could import the library's `Matching`, `cost`, `qCost`,
`bottleneckDist`, `wassersteinDist` instead of redeclaring them, which would remove the need for
workers on later Layer 2 targets to translate `dom`/`cod`. That is pin maintenance, not an error
in the roadmap at `e31128f`.
