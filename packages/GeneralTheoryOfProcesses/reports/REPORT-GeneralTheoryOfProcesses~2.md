Triage (claude) of REPORT-GeneralTheoryOfProcesses~2 at 086207a
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, Layer 1, §1.6,
target 4 reads: "if `p` is closed under binary unions and intersections, countable intersections of
countable unions of sets of `p` are capacitable (...), and capacitability passes to projections
(`IsCapacitable.fst`, `fst_image_mem_countableInfClosure`)". The only hypothesis on `p` in the
sentence is closure under binary unions and intersections; `∅ ∈ p` first appears in target 5. With
the definitions of the same section (`Capacity.compFst m hq` is `s ↦ m (projection of s)`, a
capacity for the finite unions of products `A × K`, `A ∈ p`, `K` in a compact system `q`;
`IsCapacitable m s` approximates `m s` by `m t` over countable intersections `t ⊆ s` of sets of `p`)
the two named statements are:

- (a) `fst_image_mem_countableInfClosure`: the projection of a countable intersection of finite
  unions of products `A × K` is a countable intersection of sets of `p`;
- (b) `IsCapacitable.fst`: if `t ⊆ 𝓧 × 𝓚` is capacitable for `m.compFst`, its projection is
  capacitable for `m`.

The file is unchanged between the commit the reporter read (`693f400a329f`) and main (`086207a`):
its only commit is the one that added the roadmap.

**The counterexample, checked by hand.** Let `𝓧` and `𝓚` be one-point types, `p = {univ}`,
`q = {∅}`, and `m` the set function constantly `1`.

- `p` is closed under binary unions and intersections (one element).
- `q` is a compact system: every sequence in `q` is constantly `∅`, so no sequence has all its
  finite intersections nonempty and the condition is vacuous.
- `m` is a capacity for `p`: it is monotone, and both continuity conditions read `1 = 1`.
- The only product is `univ × ∅ = ∅`, so the product paving (finite unions of products) is `{∅}`,
  and so is its countable-intersection closure (pinned Mathlib's `countableInfClosure` takes
  intersections of sequences, `mem_countableInfClosure_iff_iInf`, so no empty family intervenes;
  an empty family would only add `univ` and change nothing below).
- `m.compFst` is constantly `1` and is a capacity for `{∅}` (the only decreasing sequence of the
  paving is constantly `∅`, and `1 = 1`).
- (a) fails: `t = ∅` is in the countable-intersection closure of the product paving, its
  projection is `∅`, and the countable-intersection closure of `p` is `{univ}`, which does not
  contain `∅` since `𝓧` is nonempty.
- (b) fails: `t = ∅` is capacitable for `m.compFst` (take `t` itself as the approximating set). Its
  projection `∅` has `m ∅ = 1`, so capacitability for `m` needs, for `a = 0 < 1`, a countable
  intersection of sets of `p` contained in `∅`; the only candidate is `univ ≠ ∅`.

So both statements are false under the hypotheses the roadmap states, and the missing hypothesis
is `∅ ∈ p`: a product `A × K` with `K = ∅` projects onto `∅`.

**The corrected statements.** With `∅ ∈ p` and `p` closed under binary unions, (a) holds: after
replacing `p`, `q` by their closures under binary intersections the product paving is closed under
binary intersections, a countable intersection becomes a decreasing one, target 1
(`IsCompactSystem.fst_image_iInter`) commutes projection and intersection, and the projection of a
finite union of products of such sets is a finite union of finite intersections of sets of `p`, or
`∅`; by distributivity and closure under unions this is a finite intersection of sets of `p`. (b)
follows from (a) by projecting the approximating set. Closure of `p` under binary intersections is
not used. I read the declarations in the diff of the pull request the report links
(TauCetiProject/TauCeti #64898, landed as commit `043d5752`; newer than the pin, read as data):

- `TauCeti.fst_image_mem_countableInfClosure (hp_empty : ∅ ∈ p) (hp_union : SupClosed p)
  (hq : IsCompactSystem q) (ht : t ∈ countableInfClosure (supClosure (image2 (· ×ˢ ·) p q))) :
  Prod.fst '' t ∈ countableInfClosure p` (`TauCeti/Topology/Compactness/CompactSystem.lean`);
- `TauCeti.IsCapacitable.fst (hp_empty : ∅ ∈ p) {hp_union : SupClosed p} {hq : IsCompactSystem q}
  (ht : IsCapacitable (m.compFst hp_union hq) t) : IsCapacitable m (Prod.fst '' t)`
  (`TauCeti/MeasureTheory/Capacity/Basic.lean`).

Both carry `∅ ∈ p` and `SupClosed p` and no `InfClosed p`, matching the hand argument. I did not
elaborate them; the pull request is merged and the pinned Tau Ceti does not yet contain these files.

**What is not affected.** Target 5 and the pinned headline
`IsPavingAnalytic.isCapacitable` in `TauCetiRoadmap/GeneralTheoryOfProcesses/Suggested.lean`
already assume `∅ ∈ p`, `InfClosed p`, `SupClosed p`; the Route's use of target 4 is inside
target 5, so it has the hypothesis available. `Suggested.lean` needs no change for this anchor.

**Taken from the reporter:** the choice of counterexample (re-verified above) and the statement
that it was checked in Lean in a scratch file (not seen, not relied on). The other three items of
the reporter's account (Theorem 1.31, `Capacity.compFst`, Theorem 1.32) are outside this job's
anchor and are not decided here.

## Correction

Layer 1, §1.6, target 4 of `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`: restate the last
clause with its own hypotheses instead of inheriting "closed under binary unions and
intersections". In substance:

> ... if `p` is closed under binary unions and intersections, countable intersections of countable
> unions of sets of `p` are capacitable
> (`isCapacitable_of_mem_countableInfClosure_countableSupClosure`, He–Wang–Yan 1.34); if `p`
> contains `∅` and is closed under binary unions and `q` is a compact system, the projection of a
> countable intersection of finite unions of products `A × K` (`A ∈ p`, `K ∈ q`) is a countable
> intersection of sets of `p` (`fst_image_mem_countableInfClosure`), and the projection of a set
> capacitable for `m.compFst` is capacitable for `m` (`IsCapacitable.fst`).

The hypothesis `∅ ∈ p` is necessary (one-point spaces, `p = {univ}`, `q = {∅}`, `m ≡ 1`); closure
under binary intersections is not needed for this clause. The names
`IsCapacitable.fst` and `fst_image_mem_countableInfClosure` stay. No change to target 5, to the
Route, or to `TauCetiRoadmap/GeneralTheoryOfProcesses/Suggested.lean`.
