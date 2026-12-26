# FIX-RT-ResolutionInPositiveCharacteristicPartVII~2

Repair of red-team round 2 (passes a and b) of `packages/ResolutionInPositiveCharacteristicPartVII`.
Both passes are "accepted", with no finding (F). Between them they raise five small corrections and
seven format notes, three of which overlap.

Files changed:

- `README.md`: route step 1 of 1.2, the Checks of 2.1, route step 3 of 7.2, and one Mathlib
  contract bullet.
- `Suggested.lean`: one docstring sentence.
- `additions/krasner-closed-subfield.md`: one word.
- New file `additions/frobenius-chain-intersections.lean`: the declarations of the
  DerivedDeRhamCohomology unit.

Unchanged: `design/plan.json`, `additions.json`, `metadata.toml` and `sources.toml`. No `gaps` entry
turned out to be stated already, and no source was added.

## RT-ResolutionInPositiveCharacteristicPartVII~2a/C01, RT-ResolutionInPositiveCharacteristicPartVII~2b/C01 (small correction) — not actionable in this package: the branch must take the board's main, which brings in Parts II and III and their merge-order lines; this package's files cannot do that

Both reviews say that nothing in the README changes, and I agree. The board's main lists Parts III
and II at lines 503–504, above this roadmap (524). This branch's `merge-order/ORDER.txt` lacks
them. The brief forbids editing that file, and merging is the worker's job.

## RT-ResolutionInPositiveCharacteristicPartVII~2a/C02, RT-ResolutionInPositiveCharacteristicPartVII~2b/N02 (small correction, format note) — not actionable in this package: the section sign can stand only once Parts III, IV and VI have folders the section check reads

Both reviews accept round 1's reason. Signed, these citations give 88 `UNRESOLVED` lines ("no
roadmap has that name"). The worker's `citations.md` confirms that Parts II, III, IV and VI are on
neither main nor an open pull request. The sign is restored at the port.

## RT-ResolutionInPositiveCharacteristicPartVII~2a/C03 (small correction) — applied

1.2, route step 1: "rank-one valuation" → "rank at most one". `spectralNorm_unique` now covers only
nontrivially normed `D`. For trivial `D` the norm of `M` is trivial, since `|y| > 1` makes the
leading term dominant, and likewise for `y⁻¹`. The Mathlib contract bullet says the same. 2.5 is
unchanged, because `C ⊇ k` has all radii.

## RT-ResolutionInPositiveCharacteristicPartVII~2a/N01, RT-ResolutionInPositiveCharacteristicPartVII~2b/N01 (format note) — not actionable in this package: a remark on two adders of DerivedDeRhamCohomology §0.27; the second to merge renumbers its unit and citations, at the port

The worker's check admits only `0.27` at the end of that layer on main, so the unit keeps it
(`package_problems` = 0). Part V's pull request #7897 is earlier in the order, so the renumbering
will likely fall on this unit and on its citations in the Conventions, 2.1, 4.1, Scope and the
contracts.

## RT-ResolutionInPositiveCharacteristicPartVII~2a/N02 (format note) — disputed

7.4 stays after 7.3: the brief puts a newly needed statement at the end of its layer. Moving it
would break the numbering order or renumber the headline 7.3, which the Summary, the `Suggested.lean`
docstring and the filed-text rows cite. A forward need with no cycle is allowed, and the section
check passes.

## RT-ResolutionInPositiveCharacteristicPartVII~2a/N03 (format note) — applied

The note is right: DerivedDeRhamCohomology's `Suggested.lean` gives §0.23 signatures. New
`additions/frobenius-chain-intersections.lean` declares `isPBasis_iInf_of_directed`, which is clause
(1), and `isPBasis_iInf_frobeniusChain`, which is clause (2): `y` is a p-basis of `⋂_j K^(p^j)(y)`,
the largest such subfield. Both are fully qualified and use `TauCeti.IsPBasis` on subfields.

## RT-ResolutionInPositiveCharacteristicPartVII~2a/N04 (format note) — applied

Krasner unit: "complete of height one, hence henselian" → "of height at most one". With the trivial
absolute value the closure of `S` is `S`, of height zero and henselian. "Height one" elsewhere, in
the unit and in the README contract, stays: it concerns a coarsening of a field of greater height.

## RT-ResolutionInPositiveCharacteristicPartVII~2b/C02 (small correction) — applied differently

The suggested pointer is no instance of clause (1): `(t)` is not a p-basis of `𝔽_p(s^(p^j), t)`,
since `[K_j : K_j^p] = p²`. The old Check is now marked as a consistency remark. A new Check uses
`P_i(t)`, with `P_i` the perfect closure of `𝔽_p(u_i, u_(i+1), …)`. The chain has no last member,
and its intersection `𝔽_p(t)` has p-basis `(t)`.

## RT-ResolutionInPositiveCharacteristicPartVII~2b/C03 (small correction) — applied

`Suggested.lean` docstring: "`⊕_γ {v ≥ γ}/{v > γ}` of the valuation" → "`⊕_γ {v ≤ γ}/{v < γ}` of
the log valuation `v = log ‖·‖`". This is Part III §1.2's convention (I checked its accepted design
on the board's main) and the convention of README 6.3(iv) and 6.4. No other place writes
`{v ≥ γ}`.

## RT-ResolutionInPositiveCharacteristicPartVII~2b/N03 (format note) — applied

2.1, second Check: "`F ⊆ Ω` does not, `F̂ = F` and `κ_F` having fewer than `n` …" → "`F ⊆ Ω` does
not: `F̂ = F`, and `κ_F` has fewer than `n` p-independent elements by the clause (defect)". The bullet
is reflowed to the README's line width.

## Pass a's question for the author (7.2, step 3)

This is a question, not a finding. The answer is yes:

- clause (b) of *valuation p-bases* gives p-independence;
- the count gives spanning: `rank Γ_m + trdeg_k κ_m = trdeg_k K` because `m` is Abhyankar (Part III
  §1.2(a)), and that number is the p-rank of `K` by clause (f) of *p-bases of rings*.

Step 3 now says this in one sentence. It uses nothing that the *Needs:* line of 7.2 does not already
list.

## Checks run

**Elaboration.** `lake env lean packages/ResolutionInPositiveCharacteristicPartVII/Suggested.lean`
(run from the content checkout) exits 0. Its only message is `73:8: warning: declaration uses
'sorry'`. The two declarations are unchanged. Their elaborated types are those in `signatures.md`,
because only the module docstring changed.

**DerivedDeRhamCohomology `Suggested.lean` with the new declarations.** I ran the worker's
`apply_package` on the package. It produced main's DerivedDeRhamCohomology file with the import
`TauCeti.FieldTheory.Frobenius.PBasis` added to the header and the declarations appended after
`end TauCetiRoadmap.DerivedDeRhamCohomology`.

- `lean_addition_problems` returned `[]`, and so did `lean_gate_problems`.
- `lake env lean` on that file, with the two `#check @` lines below appended, exits 0. Its only
  messages are the `sorry` warnings and the two types:
  - `isPBasis_iInf_of_directed : ∀ (p) [Fact p.Prime] {K} [Field K] [ExpChar K p] {κ ι} [Nonempty κ] (L : κ → Subfield K), Directed (· ≥ ·) L → ∀ (y : ι → K) (hy : ∀ j i, y i ∈ L j), (∀ j, IsPBasis p (⟨y i, _⟩ : L j)) → IsPBasis p (⟨y i, _⟩ : ⨅ j, L j)`;
  - `isPBasis_iInf_frobeniusChain : ∀ (p) [Fact p.Prime] {K} [Field K] [ExpChar K p] {ι} (y : ι → K), IsPIndependent p y → IsPBasis p (⟨y i, _⟩ : ⨅ j, closure (range (iterateFrobenius K p j) ∪ range y)) ∧ ∀ L (hL : ∀ i, y i ∈ L), IsPBasis p (⟨y i, hL i⟩ : L) → L ≤ ⨅ j, closure (…)`.

  Every binder the unit states is present: `Nonempty κ` and directedness for (1), p-independence
  for (2).

**Package check.** `additions.package_problems` returns 0 problems, and `apply_package` returns
`[]`.

**Dependency check** (output, verbatim):

    depcheck: 140 roadmaps, 697 edges, 0 problem(s)

**Section check** (output, verbatim):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Both checks were run again after the last README edit (7.2), with the same output.

No *Needs:* line or Dependencies paragraph changed, so no supplier citation table is owed.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 route step 1, trivial `D` | `D = 𝔽_p` trivially normed in an algebraically closed ultrametric `Z`; `M = 𝔽_(p²)`; a hypothetical `y` with `|y| > 1` and `y² + c_1y + c_0 = 0`, `|c_i| ≤ 1` | `ω^(p²) = ω` gives `|ω|^(p²−1) = 1`, so `|ω| = 1`; `|y²| > |c_1y|, |c_0|` makes the sum have norm `|y|² ≠ 0`, a contradiction; for `y⁻¹` likewise, so `|y| = 1` | the norm of `M` is trivial, so every `γ` is isometric, `M` is complete (discrete) and henselian (valuation ring `M`) | route clause added |
| 1.2 route step 1, nontrivial `D` | `D = 𝔽_p((t))`, `M = 𝔽_(p²)((t))` | `spectralNorm_unique` at the pin: `[NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]`, algebraic `L` (`Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean`, the section opening at line 679, theorem at line 693) | applies | none |
| 2.5 route step 2 | `C ⊇ k[X] ⊇ k`, `k` with all radii | `‖z‖ = 2` for some `z ∈ k`, so `C` is nontrivially normed | theorem applies as cited | none |
| 2.1 new Check, members | `P_i(t)` with `t, u_j` algebraically independent over `𝔽_p` | `P_i(t)^p = P_i(t^p)`, `[P_i(t) : P_i(t^p)] = p`, basis `1, …, t^(p−1)`; `u_i ∈ P_i(t)`; `u_i ∉ P_(i+1)(t)`, which is algebraic over `𝔽_p(t, u_(i+1), …)`, over which `u_i` is transcendental | `(t)` is a p-basis of each member; the chain strictly decreases | new Check |
| 2.1 new Check, intersection | `x ∈ ⋂ P_i(t)`; `⋂ P_i` | reduced form `g/h` over `P_i` (a Bezout identity in `P_i[t]`) is reduced over `P_0` and unique there, so the coefficients lie in all `P_i`; `x ∈ P_0` lies in the perfect closure of `𝔽_p(u_0..u_N)` and of `𝔽_p(u_(N+1), …)`; `x^(p^m) ∈ 𝔽_p(u_0..u_N)` is algebraic over `𝔽_p(u_(N+1), …)`, hence algebraic over `𝔽_p` (transcendence count), hence in `𝔽_p`, so `x ∈ 𝔽_p` | `⋂ P_i(t) = 𝔽_p(t)`, with p-basis `(t)`, as (a) and clause (1) say | new Check |
| 2.1 reviewer's suggested chain | `K_j = 𝔽_p(s^(p^j), t)`, `y = (t)` | `K_j^p = 𝔽_p(s^(p^(j+1)), t^p)`, `[K_j : K_j^p] = p²`, while `(t)` spans a space of dimension `p` | not an instance of clause (1) | pointer not used |
| 2.1 first Check (kept) | chain `Ω ⊇ F ⊇ F ⊇ ⋯` | the intersection `F` is a member | holds by hypothesis | marked as a consistency remark |
| Unit (1), Lean | `κ` empty; one member `L = 𝔽_p(s^p) ⊆ 𝔽_p(s)`, `y = (s^p)` | empty `κ`: `⨅ = ⊤ = K`, and for `K = 𝔽_p(s, t)`, `y = (t)` the conclusion is false (`[K : K^p] = p²`), so `Nonempty κ` is needed and present; one member: conclusion = hypothesis, true | agrees with the unit | declaration added |
| Unit (2), Lean | `j = 0`; `y = ∅` in `𝔽_p(t)`; `y = (t)` in `𝔽_p(s, t)`; `y = (s^p)` in `𝔽_p(s)` (not p-independent) | `j = 0` term is `closure(K ∪ y) = K`; `B = ⋂ 𝔽_p(t^(p^j)) = 𝔽_p`, perfect, the empty family a p-basis (`isPBasis_empty_iff_perfectRing`); `B = 𝔽_p(t)`; the last case is excluded by `hy` | agrees with the unit's (2) and its Checks; the closed form `K^(p^j)(y)` is the unit's own (2) | declaration added |
| Unit (2), maximality | `L` with p-basis `y` | `L = L^p(y)`, so `L = L^(p^j)(y) ⊆ K^(p^j)(y)` for every `j` | holds | none |
| Krasner unit, comparison sentence | trivial absolute value; `ℚ_7` | trivial: completion `= F`, closure of `S` is `S`, height 0, henselian; `ℚ_7`: height 1 | "height at most one" covers both | one word |
| `Suggested.lean` docstring, graded ring | `𝔽_p((t))`, `|t| = 1/2`, `v = log‖·‖`, `γ = −log 2` | `{v ≤ −log 2}/{v < −log 2}` holds the class of `t`, nonzero; the old `{v ≥ γ}` for this `v` is `{|x| ≥ 1/2}`, not a group (`1 + (−1) = 0`) | new wording matches Part III §1.2 | docstring sentence |
| 7.2 step 3, the count | `K = k(s, t)`, `m` with `Γ_m = ℤ`, `κ_m = k(s)` | `rank Γ_m + trdeg κ_m = 1 + 1 = 2 = trdeg K = p-rank K`; family `(t, Y)` with `|Y| = 1` lifting a p-basis of `k(s)`: 2 members, p-independent, hence a p-basis | holds | sentence added |

## Filed text

| filed section | where in the roadmap | how |
|---|---|---|
| §1(b) (levels) | 1.2, route step 1 | statement same; the route treats a trivially normed `D`, which the filed "D complete" allows |
| §3 (2.1) | 2.1, Checks | statement same; a Check marked as a consistency remark, a new Check added, a run-on sentence split |
| §3 Needs: addition to DDR §0.23 | DerivedDeRhamCohomology §0.27 unit | statement same; declarations of clauses (1) and (2) added for the supplier's `Suggested.lean` |
| §14 Needs: addition to DVF §4.1 | DefectOfValuedFields §4.3 unit | statement same; "height one" → "height at most one" in the comparison sentence |
| §15 (6.4) | `Suggested.lean` module docstring | statement same; the graded ring written in Part III §1.2's convention |
| §17 (7.2) | 7.2, route step 3 | statement same; the count that makes the family a p-basis is said |

## Beyond the filed text

- The Check *The intersection need not be a member* in 2.1.
- The declarations `isPBasis_iInf_of_directed` and `isPBasis_iInf_frobeniusChain` in
  `additions/frobenius-chain-intersections.lean`, for DerivedDeRhamCohomology's `Suggested.lean`.

## Doubts about the filed text

None new. The statuses "proved in the collection's Lean development" (5.4, 6.1, 7.3, 8.1) stay as
filed.

## For the maintainer

- **Merge order on this branch** (a/C01, b/C01). The branch still needs the board's main merged in,
  so that its `ORDER.txt` lists Parts III and II above this roadmap. Until then the dependency check's
  "0 problem(s)" says nothing about those two edges.
- **New supplier declarations.** The unit for DerivedDeRhamCohomology now has a `.lean` file. The
  port appends two theorems to `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean` and adds the
  import `TauCeti.FieldTheory.Frobenius.PBasis` to its header. The docstrings cite the unit by title,
  not by id, so a renumbering of §0.27 (N01) does not leave them stale.
- No name that another roadmap cites changed. No Lean name of this roadmap changed.
- Two "For the human reviewers" items: the licence of OAI26lib, and the `author-page` class for an
  organisation's repository. They are for the humans; nothing was changed for them.
