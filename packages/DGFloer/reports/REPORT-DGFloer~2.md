Triage (claude) of REPORT-DGFloer~2 at 273b08f
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the first Check of Layer 0 item 0.1 (fundamental
chains of manifolds with corners) of `TauCetiRoadmap/DGFloer/README.md`, unchanged on main. The
item places its fundamental chains in `C^□_*` and names Tau Ceti's
`TauCeti.NormalizedCubicalChain` as the complex. The Check therefore says: in that complex, the
boundary of the class of the identity `1`-cube of `I` is `(1) − (0)`. The anchor occurs once in
the README and not in `TauCetiRoadmap/DGFloer/Suggested.lean`.

**The pinned boundary (read myself).** In pinned Tau Ceti,
`TauCeti/AlgebraicTopology/Singular/Cubical/Normalized.lean`, the theorem
`TauCeti.NormalizedCubicalChain.boundary_ofCube` states, for a cube `c` of dimension `n + 1`,
`∂[c] = Σ_{i : Fin (n+1)} (−1)^i ([face i 0 c] − [face i 1 c])`; the unnormalized
`CubicalChain.boundaryCube` in `TauCeti/AlgebraicTopology/Singular/Cubical/Chains.lean` carries
the same formula in its docstring. For `n = 0` the sum has the single term `i = 0` with sign
`+1`, so `∂[c] = [c(0)] − [c(1)]`. For the identity cube of `I` this is `(0) − (1)`, and
`(0) ≠ (1)` in normalized `0`-chains (`zeroEquiv` identifies them with finitely supported
functions on the space, and the two points are distinct), so `(0) − (1) ≠ (1) − (0)` over `ℤ`
(their difference is `2((0) − (1))`, nonzero in a free module). The Check is false as written.

**The roadmap contradicts itself.** Layer 0 item 0.2 of the same README says "the cubical
boundary of a `1`-cube `c` is `c(0) − c(1)`", and its second Check repeats
`∂c = c(0) − c(1)` against `∂σ = σ(1) − σ(0)` for the simplex. The docstrings of pinned
`TauCeti/AlgebraicTopology/Homotopy/Hurewicz/One/Cubical.lean` (lines 35–36, 146–148) say the
same. So `(1) − (0)` in item 0.1 is the simplicial sign carried over to the cube; it is not a
different convention the roadmap chose.

**Same defect in a neighbouring Check.** The third Check of item 0.1 ("`[0, 1] ⊔ S¹` has
fundamental chain the sum of the interval and a loop; its boundary is `(1) − (0)`") inherits
the error: the loop is a cycle, so the boundary is that of the interval cube, `(0) − (1)`. The
second Check (`I²`, "the signed sum of its four edges") does not fix a sign and is consistent
with `boundary_ofCube`.

**Which chain is fundamental.** Both `±`(identity cube) generate `H^□_1(I, ∂I)`; which one is
"the" fundamental chain depends on the orientation of `I`. Pinned
`TauCeti.cubicalHomologyδ_homologyπ_cubeBoundaryPairCycle`
(`TauCeti/AlgebraicTopology/Singular/Cubical/Comparison/Relative/Cube/Pair.lean`) states that
the connecting map sends the class of the identity cube of `(I^{m+1}, ∂I^{m+1})` to the class of
its boundary chain, which for `m = 0` is `(0) − (1)` by the formula above; I read the statement
and the definition of the boundary cycle (`iCycles_cubeBoundaryCycle`: it is the boundary of the
identity cube), I did not elaborate anything. Under the cubical–singular comparison the cube goes
to minus the singular simplex (item 0.2), so the identity cube is the fundamental chain for the
orientation opposite to the one whose singular fundamental class is the identity simplex.

**Taken from the reporter.** Only that a Tau Ceti pull request proved the form "identity cube,
boundary `(0) − (1)`"; I did not read that pull request, and the verdict does not depend on it.

## Correction

Layer 0, item 0.1, Checks, in `TauCetiRoadmap/DGFloer/README.md` (no change to
`TauCetiRoadmap/DGFloer/Suggested.lean`):

- First Check: `I` has fundamental chain the identity cube, with boundary `(0) − (1)` in the
  cubical convention `∂c = c(0) − c(1)` of item 0.2. If the Check is meant for the orientation
  of `I` whose boundary is `(1) − (0)` (the one matching the singular identity simplex), the
  fundamental chain is minus the identity cube; the Check should name the orientation either
  way, since the two chains are the fundamental chains of the two orientations.
- Third Check: for `[0, 1] ⊔ S¹` with fundamental chain the interval cube plus a loop, the
  boundary is `(0) − (1)`, the fundamental chain of the boundary with the induced orientation
  (or `(1) − (0)` if the interval enters with a minus sign, matching the first Check).

The second Check and the item's statement stand.
