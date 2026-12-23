Triage (claude) of REPORT-SpecialFunctionsHypergeometric~1 at 99b1c92
Verdict: rejected

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/SpecialFunctionsHypergeometric/Suggested.lean`
states, under Layer 8 (README 8.1):

- `gaussHypergeometric_cubic_15_8_31`: for `4a + 2/3 ∉ {0, −1, −2, …}` and `Re z < 8/9`,
  `F(3a, 3a + ½; 4a + ⅔; z) = (1 − 9z/8)^{−2a} F(a, a + ½; 2a + 5/6; 27 z² (z − 1)/(9z − 8)²)`
  (DLMF 15.8.31);
- `gaussHypergeometric_ramanujan`: for `z` in the intersection of the disks
  `|z − ¼ ∓ (√3/4) i| < √3/2`,
  `F(⅓, ⅔; 1; 1 − ((1 − z)/(1 + 2z))³) = (1 + 2z) F(⅓, ⅔; 1; z³)` (DLMF 15.8.33).

Here `F` is `gaussHypergeometric`, which the same file defines itself, as a roadmap-local copy
(`eulerIntegral`, `IsEulerContinuation`, `regularizedGaussHypergeometric`, `gaussHypergeometric`,
before Layer 1). Between the commit the reporter read (`d5679ba88256`) and `99b1c92` only
`STATUS.md` and `metadata.toml` of this roadmap changed; `Suggested.lean` and `README.md` are the
ones the reporter read.

**What the report claims.** Its kind is `unprovable-pin`, but its own account does not say that
either statement is false or that a hypothesis is missing. It says that the pinned forms could
not be stated in Tau Ceti at the time because the principal branch of 1.2 was not there yet, that
the reporter proved the germ identities at `0` as a first step, and that "the pinned forms follow
by the identity theorem" once 1.2 and 1.4 land. That is the order of work, not an error of the
roadmap: the pin is stated against the file's own definition and does not depend on the library
already having it, and the README's proof note for 8.1 gives the same route (agreement near `0`,
then the identity theorem). The names under "Replaces" (`…_eventuallyEq`) are, by that account,
partial results towards the pins, not corrections of them. I did not read the linked pull request
(the fetch was not available to me); nothing in the verdict rests on it.

**What I checked myself, that both pins are true as stated.**

1. *15.8.31, the formula.* With exact rational arithmetic I expanded both sides as power series
   in `z` to order 11 for `a = 1`, `2/7` and `−3/5`; they agree coefficient by coefficient with
   the argument `27 z² (z − 1)/(9z − 8)²` as the file writes it (by hand: the `z` coefficients
   are both `9a/4`, and at `a = 1` the `z²` coefficients are both `1701/476`, which forces the
   coefficient `−27/64` of `z²` in the argument, i.e. this sign).
2. *15.8.31, the region.* On `Re z < 8/9`: `1 − z` has positive real part, so the left side is on
   the cut plane; `1 − 9z/8` has positive real part, so the principal power is analytic. With
   `w = 27 z² (z − 1)/(9z − 8)²` one has `1 − w = (4 − 3z)³/(8 − 9z)²`; put `u = 8 − 9z`,
   `Re u > 0`, so `1 − w = (4 + u)³/(27 u²)`. If `θ = arg u ∈ (−π/2, π/2)` and
   `θ′ = arg(4 + u)`, then `θ′` has the sign of `θ` and `|θ′| ≤ |θ|`, so `3θ′ − 2θ` lies strictly
   between `−π` and `π`, and `1 − w` is never `0`: `1 − w ∈ slitPlane` throughout. Both sides are
   therefore analytic on the half-plane, which is connected, and they agree near `0`.
3. *15.8.31, the parameters.* If `2a + 5/6 = −m` with `m ∈ ℕ`, then `4a + 2/3 = −(2m + 1)`,
   which the hypothesis `h` excludes. So the lower parameter on the right is never a pole of `Γ`
   and the junk value of `gaussHypergeometric` does not occur on either side.
4. *15.8.33, the formula.* The same exact series check to order 11: the argument on the left
   vanishes at `z = 0` and the two sides agree as power series.
5. *15.8.33, the region.* The two disks have the points `1` and `−1/2` on both boundary circles,
   so the lens is the image of the sector `|arg T| < π/3` under `T = (1 − z)/(1 + 2z)`, where
   `T³ ∈ slitPlane`; that puts the left argument on the cut plane, and `z = −1/2` is not in the
   lens. For the right side, a point `tζ` with `ζ³ = 1`, `t ≥ 1` has squared distance
   `t² − t/2 + ¼` from at least one of the centres, which is `< ¾` only for `t < 1`; so `z³`
   stays off `[1, ∞)` on the lens. The lens is connected and contains `0`.

Both statements are thus true as written, with hypotheses that suffice, and provable by the
route the README gives. The roadmap needs no change.
