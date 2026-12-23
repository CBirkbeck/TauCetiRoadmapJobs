Triage (claude) of REPORT-DGFloer~1 at aac8359
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the third Check of Layer 8 item 8.1 of
`TauCetiRoadmap/DGFloer/README.md`, unchanged on main: "A system in which one chain is replaced by
a homologous chain is again a representing chain system, and the two are homologous through the
specified family." It occurs once in the README and nowhere in `TauCetiRoadmap/DGFloer/Suggested.lean`.
A representing chain system (item 8.1; Layer 5 item 5.1; the source's Proposition 3.4 and
Definition 3.5, `bdho-cotangent` lines 1721–1736) is a family `s_{x,y}` in which every chain
represents the fundamental class rel boundary *and* the family satisfies
`∂s_{x,y} = Σ_z (−1)^{|x|−|z|} s_{x,z} × s_{z,y}`. Read literally, the Check changes one member
of the family and keeps the others, and says the twisting equation still holds at every pair.

**Why that is false (checked by hand).** The chain `s_{x₀,y₀}` is a factor on the right-hand side
of the equation at every pair `(x, y₀)` (term `z = x₀`) and `(x₀, y)` (term `z = y₀`). Replacing
it by `s_{x₀,y₀} − ∂c` changes the right-hand side at `(x, y₀)` by
`−(−1)^{|x|−|x₀|} s_{x,x₀} × ∂c`, a boundary (up to sign `∂(s_{x,x₀} × c)` when `s_{x,x₀}` is a
cycle) but not zero as a chain, while the left-hand side `∂s_{x,y₀}` is unchanged.

I verified the reporter's counterexample against the pinned definition
`TauCeti.TwistingChainSystem` (pinned Tau Ceti,
`TauCeti/AlgebraicTopology/Singular/Cubical/MonoidAlgebra/TwistingChainSystem.lean`: chains of
cohomological degree `ind y − ind x + 1`, equation `∂ s x y = Σ_z (−1)^(ind x − ind z) ι_*(s x z × s z y)`):

- Generators `a, b, b', d` of indices `2, 1, 1, 0`; every `M x y = [0, 1]`; `ι` the second
  projection, which is associative (both bracketings of three points give the third).
- `s(a,b) = [0]`, `s(a,b') = −[0]`, `s(b,d) = s(b',d) = [0]`, all other chains `0`. Degrees: the
  four nonzero chains are `0`-chains (index difference `1`); `s(a,d)` is a `1`-chain; every pair
  with `ind x ≤ ind y` has a chain of negative dimension, hence `0`.
- Twisting equation: at index difference `≤ 1` both sides vanish (a `0`-chain has zero boundary,
  and every term of the sum has a factor at a pair with `ind x ≤ ind y`). At `(a, d)` the only
  nonzero terms are `z = b, b'`, each with sign `(−1)^{2−1} = −1`:
  `−ι_*([0] × [0]) − ι_*(−[0] × [0]) = −[0] + [0] = 0 = ∂ s(a,d)`. So this is a twisting chain system.
- Replace `s(b,d)` by `[1] = [0] + ∂(the identity 1-cube)`. The sum at `(a, d)` becomes
  `−ι_*([0] × [1]) + [0] = −[1] + [0] ≠ 0` (two distinct nondegenerate `0`-cubes), while
  `∂ s(a,d) = 0`. The equation fails; it is restored only by also changing `s(a,d)`
  (to a `1`-chain with boundary `[0] − [1]`).

The same failure occurs in the geometric setting whenever a generator lies above `x₀` or below
`y₀`: changing an index-difference-`2` chain by `∂c` with `c` a nondegenerate `2`-chain forces a
change of the index-difference-`3` chains through `(x₀, y₀)`. Only in index difference `1` is the
Check vacuous (a finite discrete space has no nonzero normalized `1`-chains).

**The source does not say it.** The source's Proposition 3.6 (`bdho-cotangent` lines 1737–1746)
states only that any two representing chain systems are homologous through a family `κ_{x,y}`
satisfying equation (18). It has no statement about replacing a single chain. The Check is the
roadmap's own sanity test, and it is the Check that is wrong; the item's body (existence, and
uniqueness up to homology) is not affected.

**The corrected statement (read as data in the merged commit, newer than the pin).** The pin of
`lake-manifest.json` does not contain the named declarations. I read
`TauCeti/AlgebraicTopology/Singular/Cubical/MonoidAlgebra/ChainSystem/Transport.lean` at commit
`7d4626f45c786e4f15fecb1e6428c8bee8b27e32` of `TauCetiProject/TauCeti`. Its statements are as the
reporter describes:

- `TauCeti.TwistingChainSystem.transportSingle` is the transport of `S` along the family with value
  `c` at `(x₀, y₀)` and `0` elsewhere, for `ind y₀ < ind x₀` and associative `ι`;
  `transportSingle_chain_self` gives the chain `s x₀ y₀ − ∂c` at `(x₀, y₀)`;
  `transportSingle_chain_of_lt` gives the unchanged chain at every `(x, y)` with
  `ind x < ind x₀` or `ind y₀ < ind y`. So the chains that may change are those with
  `ind x₀ ≤ ind x` and `ind y ≤ ind y₀`.
- `homotopyTransportSingle` is a `Homotopy` from `S` to it with chains that family;
  `Homotopy.eq_transport` says a homotopy vanishing between generators of equal index determines
  its target, which is the uniqueness of the extension.
- `IsRepresenting.transportSingle` says the result represents the same classes when `ι` takes
  values in the subspaces `A x y`.

I did not elaborate that file; I rely on it only for the shape of the correction, which the
hand computation above already forces (the equation at `(x, y₀)` and `(x₀, y)` must be re-solved).

Taken from the reporter: the counterexample (re-verified above) and the names of the new
declarations (statements read in the commit).

## Correction

One item changes: the third Check of Layer 8 item 8.1 in `TauCetiRoadmap/DGFloer/README.md`.
Nothing changes in `TauCetiRoadmap/DGFloer/Suggested.lean`, in the body of item 8.1, or in Layer 5.

The Check should say, in place of the present sentence:

- Replacing one chain `s_{x₀,y₀}` (with `|y₀| < |x₀|`) by a homologous chain `s_{x₀,y₀} − ∂c` does
  not by itself give a representing chain system: `s_{x₀,y₀}` is a factor in the boundary equation
  of every pair `(x, y₀)` and `(x₀, y)`. The replacement extends uniquely to a representing chain
  system that is homologous to the original through the family `κ` equal to `c` at `(x₀, y₀)` and
  zero elsewhere (in the sense of the source's Proposition 3.6); the extension changes only chains
  at pairs `(x, y)` with `|x₀| ≤ |x|` and `|y| ≤ |y₀|`, and in index difference `1` nothing
  changes. Tau Ceti: `TauCeti.TwistingChainSystem.transportSingle`,
  `TauCeti.TwistingChainSystem.IsRepresenting.transportSingle` and
  `TauCeti.TwistingChainSystem.Homotopy.eq_transport` (available once the pin includes commit
  `7d4626f4` of Tau Ceti).

The reporter's four-generator example (indices `2, 1, 1, 0`, all spaces `[0, 1]`, composition the
second projection) can be recorded with the Check as the witness that the unextended replacement
fails.
