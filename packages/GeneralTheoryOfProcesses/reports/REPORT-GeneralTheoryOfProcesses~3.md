Triage (claude) of REPORT-GeneralTheoryOfProcesses~3 at 086207a
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, §1.6, Definitions,
bullet `Capacity p` (unchanged between `693f400` and `086207a`): for a capacity `m` for a paving `p`
of `𝓧` and a compact system `q` of `𝓚`, the set function `s ↦ m (projection of s)` on `𝓧 × 𝓚` is a
capacity for the paving of finite unions of products `A × K`, `A ∈ p`, `K ∈ q`. No condition on `p`
is stated in the bullet, in the section's conventions, or earlier in §1.6. Target 4 of §1.6 repeats
the assertion ("`m ∘ projection` is a capacity for the product paving (`Capacity.compFst`, ...)")
before the clause "if `p` is closed under binary unions and intersections", which governs only the
two statements after it. `Capacity` is, in the README and in
`TauCetiRoadmap/GeneralTheoryOfProcesses/Suggested.lean` (`structure Capacity`): monotone, continuous
along increasing sequences of arbitrary sets, continuous along decreasing sequences of sets of `p`.
`Capacity.compFst` is not pinned in `Suggested.lean` and is not in the pinned Tau Ceti.

**The assertion is false as written (checked by hand).** The reporter's counterexample holds:

- `𝓧 = ℕ × Bool`, `p = { [n, ∞) × {b} }`, `m s = 1` if `s` meets both `ℕ × {true}` and
  `ℕ × {false}`, else `0`.
- `m` is monotone. For an increasing sequence `f`, the union meets both layers iff some `f n` does
  (take the larger of the two indices), so `m (⋃ f n) = ⨆ m (f n)`. Every set of `p` lies in one
  layer, so along a decreasing sequence of sets of `p` both sides are `0`. So `m` is a capacity
  for `p`.
- `𝓚` a one-point space, `q = {univ}`: a compact system (no sequence in `q` has empty
  intersection).
- `tₙ = ([n, ∞) × {true}) × univ ∪ ([n, ∞) × {false}) × univ` is a finite union of products,
  decreasing, with `⋂ tₙ = ∅`. The projection of `tₙ` is `[n, ∞) × Bool`, of `m`-value `1`, while
  `m (projection of ∅) = m ∅ = 0`. Continuity along decreasing sequences of the product paving
  fails: `0 ≠ 1`.

The failure is exactly that the projection of a finite union of products is a finite union of sets
of `p`, which need not be in `p`.

**The corrected statement is true (checked by hand).** Assume `p` closed under binary unions. Let
`tₙ` be a decreasing sequence of finite unions of products. If some `tₙ` is empty, the sequence is
eventually `∅` and both sides equal `m ∅`. Otherwise each projection is the union of the `Aᵢ` whose
`Kᵢ` is nonempty, a nonempty finite union of sets of `p`, hence in `p`; the projection commutes
with the intersection (target 1 of §1.6, `IsCompactSystem.fst_image_iInter`); and continuity of `m`
along decreasing sequences of `p` gives the claim. Neither `∅ ∈ p` nor closure under intersections
is used. Monotonicity and continuity along increasing sequences need no hypothesis.

**Read in the linked pull request (as data).** The diff of TauCeti pull request 64898 defines
`Capacity.compFst (m : Capacity p) (hp_union : SupClosed p) (hq : IsCompactSystem q) :
Capacity (supClosure (image2 (· ×ˢ ·) p q))`, with `capacityOf s := m (Prod.fst '' s)`; its proof
follows the argument above (case split on an empty term, then `hq.fst_image_iInter`). This matches
the correction; the signature has two arguments besides `m`, so the README's notation
`Capacity.compFst m hq` is also short of one argument.

**Taken from the reporter only:** that the counterexample was checked in Lean in a scratch file
(not relied on). Items 1, 2 and 4 of the reporter's account concern other anchors and are not
triaged here.

**No effect on the headline.** The only uses of `compFst` in the roadmap (§1.6 Route for target 5,
§1.7 Route with the paving of measurable sets) are for pavings closed under binary unions, so
`IsPavingAnalytic.isCapacitable` in `Suggested.lean` and the §1.7 targets are unaffected.

## Correction

In `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, layer §1.6 (Analytic sets and Choquet
capacities):

- Definitions, bullet `Capacity p`, last sentence: restate as — for `p` closed under binary unions
  (`hp : SupClosed p`) and `q` a compact system (`hq`), `Capacity.compFst m hp hq` is
  `s ↦ m (projection of s)` on `𝓧 × 𝓚`, a capacity for the finite unions of products `A × K` with
  `A ∈ p` and `K ∈ q`. (`∅ ∈ p` is not required.)
- Target 4: move the hypothesis in front of the `compFst` clause — "a finite measure is a capacity
  (`Measure.capacity`); if `p` is closed under binary unions, `m ∘ projection` is a capacity for
  the product paving (`Capacity.compFst`, Bichteler A.5.8, He–Wang–Yan 1.35)". The rest of
  target 4 keeps its own hypotheses (the reporter's item 2 on `IsCapacitable.fst` is a separate
  anchor).

`TauCetiRoadmap/GeneralTheoryOfProcesses/Suggested.lean` needs no change: it does not state
`Capacity.compFst`.
