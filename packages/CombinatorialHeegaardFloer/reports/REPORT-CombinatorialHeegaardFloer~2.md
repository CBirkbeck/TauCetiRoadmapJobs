Triage (claude) of REPORT-CombinatorialHeegaardFloer~2 at 0324dfa
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/CombinatorialHeegaardFloer/README.md` §5.2 (H.2)
defines niceness by naming the pinned predicate ("A diagram is nice when every region without a
basepoint is a bigon or a square (Tau Ceti `TauCeti.HeegaardRegionSystem.IsNice`; …
Definition 3.1)") and then asks to prove that "on a nice diagram the domains counted by the hat
differential `TauCeti.HeegaardRegionSystem.hatDifferential` are exactly the empty bigons and the
empty rectangles", and that the hat differential of a nice diagram squares to zero. The diagram of
§5.1 is a region system with curve counts, "an Euler measure on its regions summing to `2 − 2g`"
and a basepoint condition; the Euler measure is a datum, not derived from the incidence. The file is
unchanged between the commit the reporter read and main. `Suggested.lean` pins nothing of §5.2 (it
lists the `HF̂_st` targets as not statable), so only the README is concerned.

**Declarations read in the pinned Tau Ceti.**
- `TauCeti.HeegaardRegionSystem.IsNice (χ : Region → ℤ)` is
  `∀ r, (∀ z, H.basepoint z ≠ r) → χ r = 1 ∧ (H.cornerCount r = 2 ∨ H.cornerCount r = 4)`:
  `χ` is an arbitrary function supplied by the caller; nothing relates it to the boundary of `r`.
- `hatDomains χ x y` is the set of `D` with `IsDomainBetween x y D`, zero at every basepoint,
  `0 ≤ D` and `maslovIndex χ x y D = 1`, where
  `maslovIndex = eulerMeasure χ + generatorPointMeasure x + generatorPointMeasure y` and
  `eulerMeasure χ D = Σ_r D r · (χ r − cornerCount r / 4)`.
- The module docstring of the pinned `LowDimTopology/Heegaard/HatDifferential.lean` already says
  that `IsNice` "does not say that `H` and `χ` come from regions of an actual surface", and that of
  `Nice.lean` that the rectangle/bigon identification "is a statement about the surface and is not
  proved here". The pinned structure `HeegaardRegionSystem` has no field forcing a region's boundary
  to be connected. `HasConnectedRegionBoundaries` and `IsConnectedCrossingSign` are not at the pin.

**Counterexample, worked by hand.** On `S²` take two disjoint pairs of circles: `α₁, β₁` meeting
transversally in `p₁, p₂` near the north pole and `α₂, β₂` meeting in `q₁, q₂` near the south pole.
The regions are, at each pole, a lens and two crescents (three bigons), and one region `A` between
the poles: an annulus whose two boundary circles each consist of one `α`-arc and one `β`-arc, so
`A` has four corners (at `p₁, p₂, q₁, q₂`). Put basepoints in the two northern crescents and in the
southern lens; then each of the three components of the complement of the `α`-curves, and of the
`β`-curves, holds exactly one basepoint (genus 0, `2 = g + k − 1` curves with `k = 3`). The
basepoint-free regions are the northern lens, the two southern crescents (bigons) and `A`. This is
incidence data of a genuine diagram, so it is a `HeegaardRegionSystem`. Supply `χ = 1` on every
basepoint-free region, including `A` (whose true Euler characteristic is `0`); then `IsNice χ` holds
by its definition. The §5.1 sum condition does not exclude this, since `χ` on the basepoint regions
is unconstrained by `IsNice` and can absorb the difference.

Take `x = (p₁, q₁)`, `y = (p₂, q₂)` (after naming the southern points so that the `α₂`-arc of `∂A`
runs from `q₁` to `q₂`) and `D` the indicator of `A`. The `α`-part of `∂A` is the outer arc of `α₁`
from `p₁` to `p₂` and the outer arc of `α₂` from `q₁` to `q₂`, so `D` is a domain between `x` and
`y` (in one of the two directions; exchange the names of `x` and `y` if the convention requires).
`D ≥ 0`, `D` vanishes at the basepoints, each of the four points has exactly one of its four
corners in `A`, so `n_x(D) = n_y(D) = 1/2`, and the supplied Euler measure of `A` is
`1 − 4/4 = 0`. Hence `maslovIndex χ x y D = 1` and `D ∈ hatDomains χ x y`, with
`hammingDist = 2`. But `D` is not an embedded rectangle: its boundary is two closed walks of length
two (`p₁ → p₂ → p₁` and `q₁ → q₂ → q₁`), not one closed walk through four corners; from a corner at
`p₁` one step along `α` and one along `β` returns to `p₁`, so the four points of a `1 × 1` grid are
not distinct. (With the true `χ(A) = 0` the index is `0` and nothing is counted, as it should be.)
So "on a diagram satisfying `IsNice` the counted domains are exactly the empty bigons and
rectangles" fails for the abstract data; the same phantom domain shows that the §5.2 claim that the
coefficients "count the finitely many empty bigons and rectangles", on which the roadmap rests
`∂² = 0` (Theorem 6.11), cannot be derived from `IsNice` alone.

As mathematics about diagrams on a surface (Ozsváth–Stipsicz–Szabó Definition 3.1, where a bigon or
a square is a disc) the sentence is right; the defect is the identification of that notion with
`IsNice χ` for a free `χ`. That is "right in substance but imprecise".

**Taken from the reporter (read as data in the merged commit `1548790` of Tau Ceti, newer than the
pin; not re-elaborated).** `IsConnectedCrossingSign σ` is
`H.IsCrossingSign σ ∧ ∀ s t, (∀ z, H.basepoint z ≠ H.sideRegion s) → H.sideRegion s = H.sideRegion t → (H.boundaryNext σ).SameCycle s t`;
`HasConnectedRegionBoundaries.exists_isConnectedCrossingSign` gives such signs from connected
boundaries of all regions; and
`IsNice.mem_hatDomains_iff_exists_isEmptyRectangle (hN : H.IsNice χ) (hσ : H.IsConnectedCrossingSign σ) (hm : hammingDist (H.point x) (H.point y) = 2)`
states `D ∈ H.hatDomains χ x y ↔ ∃ c k l, H.IsEmptyRectangle σ x y c k l ∧ H.gridDomain σ c k l = D`.
My example violates exactly this hypothesis (the two boundary circles of `A` are different cycles
of the boundary walk), which is consistent with the reporter's account. The commit covers the
two-point (rectangle) case only; the bigon case and `∂² = 0` remain open there.

**Not settled here.** Whether a region with two corners and supplied `χ = 1` needs the same
hypothesis for the bigon half (a two-cornered region with disconnected boundary would have a
cornerless boundary circle; I did not work out whether the pinned incidence data allow it), and
whether the roadmap prefers to build the hypothesis into its notion of diagram (§5.1) or to carry it
on each theorem. Either is a true restatement.

## Correction

- **Layer 5, §5.2 (H.2)** (`TauCetiRoadmap/CombinatorialHeegaardFloer/README.md`), definition
  sentence: say that a diagram is nice when every region without a basepoint is a bigon or a
  square, that is, a disc with two or four corners; for the incidence data this is
  `TauCeti.HeegaardRegionSystem.IsNice` for the supplied Euler characteristics together with the
  requirement that the boundary of every region without a basepoint is a single closed walk
  (Tau Ceti `TauCeti.HeegaardRegionSystem.IsConnectedCrossingSign` for the crossing signs of the
  diagram, implied by `TauCeti.HeegaardRegionSystem.HasConnectedRegionBoundaries`), since `IsNice`
  alone takes the Euler characteristics as input and does not make a four-cornered region a disc.
- **Same section, the target at the anchor**: restate as "on a nice diagram whose regions without
  basepoints have connected boundary, the domains counted by the hat differential are exactly the
  empty embedded bigons and the empty embedded rectangles (Propositions 6.9 and 6.10)"; the
  rectangle half is now in Tau Ceti under that hypothesis
  (`TauCeti.HeegaardRegionSystem.IsNice.mem_hatDomains_iff_exists_isEmptyRectangle`), the bigon
  half remains to prove. The following sentence on `∂² = 0` (Theorem 6.11) carries the same
  hypothesis, since it rests on this identification; "no admissibility hypothesis is needed" stays.
- **Same section, add a check**: the sphere with two disjoint pairs of circles meeting in two
  points each, basepoints in two crescents of one pair and the lens of the other; the middle region
  is an annulus with four corners, and with Euler characteristic one supplied for it `IsNice` holds
  while the annulus is a counted domain between generators differing in two coordinates that is not
  a rectangle. The connected-boundary hypothesis is a real condition.
- **Same section, *Needs*, and the "Heegaard diagrams" entry of the Tau Ceti inventory near the end
  of the same file**: add `TauCeti.HeegaardRegionSystem.IsConnectedCrossingSign` and
  `TauCeti.HeegaardRegionSystem.HasConnectedRegionBoundaries` once the pin includes them.
- **Layer 5, §§5.3–5.5** (same file): wherever "nice diagram" is used for the hat complex and its
  homology, it is the notion of §5.2 as restated (with connected boundaries of the basepoint-free
  regions); no other wording changes. `TauCetiRoadmap/CombinatorialHeegaardFloer/Suggested.lean`
  needs no change.
