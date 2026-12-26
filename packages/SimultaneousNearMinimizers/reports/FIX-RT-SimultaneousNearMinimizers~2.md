# FIX-RT-SimultaneousNearMinimizers~2

Repair of red-team round 2 (passes a and b). Pass a raises one finding (F01) and one format note; pass b raises one small correction and two format notes, and asks the author one question (answered under *For the maintainer*). The findings do not overlap, so each has its own section.

## RT-SimultaneousNearMinimizers~2a/F01 (P2) — applied

I checked the witness and it holds. Take the clock (1, 1, 2, 1, 16), d = 16^49 = reach(1), and the d + 1 half-spaces in Ω = [0, d]^d. Every d of them meet, but all d + 1 do not. A ledger feasible through 2 cannot pin all d coordinates with one cell. So the statement without "below N" is false. Changes: module docstring "to every query bundle of every list" → "to every query bundle below `N` of every list". Opening of Layer 3: "respond to one query bundle (3.13), builds trees answering all lists of at most k query bundles at once" → "respond to one query bundle below N (3.13), builds trees responding at once to the query bundles below N of all lists of at most k query bundles".

The same pattern occurred twice more, and both are repaired. In "How to read the build": "responses to queries at every tier …, trees of responses to all short lists" → "responses to query bundles below N at every tier …, trees of responses to all short lists of them". In the opening of Layer 4: "A trail … responds to every reader query (4.19)" → "… to every reader query below size (4.19)", which is the definition of a trail in 4.19. Places checked and already right: the Summary (it has "at most N queries and … at most N menus"), §§3.13(c), 3.14(a) and the route of 3.14, the Example of Layer 3 (one query and one menu at N = 1), 4.20(a) (fitting sets have at most size elements by §4.18(a)), and the docstring of `exists_responseTree` (it has `q.Below c.N`).

## RT-SimultaneousNearMinimizers~2a/N01 (format note) — not actionable in this package: the number of ConvexAnalysisAndDuality §1.5 depends on which open pull request merges first

The note asks for no change, and I agree. Main's ConvexAnalysisAndDuality ends at §1.4. Two open heads (those that add SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII) give §1.5 to *Alternatives for convex sets*. A third head (the one that adds ActivationOfProjectedProductsPartII) gives §1.5 to Fourier–Motzkin elimination. The *Needs:* line of 2.11 keeps the layer form, as settled in round 1. Whichever addition merges second renumbers its own citations.

## RT-SimultaneousNearMinimizers~2b/C01 (small correction) — applied

I checked this against the collection's `EllipticRank/Particle/Params.lean` at commit 25d68c0. `size_bound` is "Fits s → ★(#s ≤ size)" (source line 26). `window` is "dial OK ∧ span(capacity + capacity)·size ≤ width" (lines 44–46). The Conventions bullet "the *size bound* of 4.18(a) is what the collection's Lean calls window" → "the *fit of the reach* of 4.18(a), that dial is good and reach(2·capacity)·size ≤ width, is what the collection's Lean calls window, a word kept here for the window of HyperfiniteLengthCategoriesPartV; the bound #s ≤ size for fitting s, the first claim of 4.18(a), keeps the collection's name size_bound."

The opening of Layer 4 made the same mix-up. "the window of parameters fits the reach of the schedule (4.18)" used "window" in the collection's sense, against that bullet. It now reads "the reach of the schedule fits the collection's parameters, reach(2·capacity)·size ≤ width (4.18)". The heading of 4.18 stays as it is: its "size bound" is now the first claim of (a), as the bullet says.

## RT-SimultaneousNearMinimizers~2b/N01 (format note) — applied

The docstrings of `ChallengeGame.exists_sparse_obstruction`, `exists_selection` and `exists_responseTree` cite `P/Round.lean`, `P/Picks.lean` and `P/Tree.lean`. These now read `EllipticRank/Particle/Round.lean`, `EllipticRank/Particle/Picks.lean` and `EllipticRank/Particle/Tree.lean`, so the Lean file can be read without the README. The README keeps P, which its Conventions define.

## RT-SimultaneousNearMinimizers~2b/N02 (format note) — applied

Summary: "a selection lemma for convex systems." → "a selection lemma for convex systems, a simultaneous choice of one candidate per task, which is a different theorem from the first selection lemma on a point lying in many simplices." In Scope and ownership, one sentence is added after the comparisons. It says that the selection lemma of 2.12 is a different theorem from the first selection lemma of HellyTypeTheoremsAndPiercing §3.1, which is the covering number theorem (BK22, §7.4, Theorem 7.1, p. 32): for n ≥ d + 1 points of ℝ^d, some point lies in at least (d + 1)^(−d)·C(n, d + 1) of the simplices they span. It also says this roadmap does not treat that theorem. The BK22 reference entry and its `sources.toml` locator and `cited_for` now name §7.4.

## Checks run

Elaboration, from the content checkout: `lake env lean packages/SimultaneousNearMinimizers/Suggested.lean`. Output: three warnings `declaration uses 'sorry'`, at lines 108, 149 and 229 (`exists_sparse_obstruction`, `exists_selection`, `exists_responseTree`). No errors.

Signatures: I put `#check @name` for all 22 declarations in one scratch copy and elaborated it once. Every elaborated type is the same as in `scratch/signatures.md`, since the round changed only docstrings. `Deduces` and `FeasibleThrough` keep only `{E}`. Their bodies use no structure on E, which both reviews confirmed. Every other type matches its README statement. No change was needed.

Dependency check:

```
depcheck: 152 roadmaps, 787 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2)
sections: 0 finding(s) against b32ad6460e3c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There were no gate failures to repair.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Module docstring, third bullet, with "below `N`" | clock (1, 1, 2, 1, 16), r₀ = 0, k = 1, d = 16^49 half-spaces as in F01; k = 0 | The bundle of d coordinate queries has #s = 16^49 > N = 1, so the bullet says nothing about it. Feasible through d holds and through d + 1 fails, which matches the hypothesis reach(1) = 16^49. At k = 0 the only list is empty | agrees with `exists_responseTree` (`q.Below c.N`) | F01 |
| Opening of Layer 3, two clauses | (s, m) with #s = 2 > N = 1 for the clock above; route of 3.14 | 3.13(c) needs (s, m) below N, and the route of 3.14 takes Z_q = L when q is not below N, so no response to q is claimed | agrees with §§3.13(c), 3.14(a) | F01 |
| "How to read the build", Layer 3 | same | as above | agrees | F01 pattern |
| Opening of Layer 4, trail clause | an internal reader query whose set of readers has more than size elements | the definition of a trail in 4.19 quantifies over q below size only, and 4.20(a) uses fitting sets, which have ★(#s ≤ size) by §4.18(a) | agrees with 4.19 | F01 pattern |
| Opening of Layer 4, fit clause | dial at k = capacity | §4.18(a): ★(reach(2·capacity)·size ≤ width), where reach(2·capacity) is span(capacity + capacity) in Params.lean (lines 44–46) | agrees | C01 pattern |
| Conventions, renamed words | Params.lean lines 26–27 and 44–46; HyperfiniteLengthCategoriesPartV §1.1(c) (board design, line 45: window (ρ − γ, ρ − 1)) | window = OK(dial) ∧ span(2·capacity)·size ≤ width; size_bound = ★(#s ≤ size) for Fits s; at ρ = 10, γ = 100 PartV's window is (−90, 9), a different object | agrees | C01 |
| Summary clause; Scope sentence | BK22 §7.4, Theorem 7.1 (BK22 line 1098, page foot 32 at line 1119) at d = 1, n = 2 and d = 1, n = 3 | (1/2)·C(2, 2) = 1/2, so some point lies in the one segment. (1/2)·C(3, 2) = 1.5, so some point lies in ≥ 2 of the 3 segments; the middle point b of a < b < c lies in all 3. HellyTypeTheoremsAndPiercing §3.1 (open head) states it with c > 0 and cites that theorem with c = (d + 1)^(−d). 2.12 instead chooses a : I → C | true, and the two theorems differ | N02 |

No Check or worked example uses a changed object. The changes reword the openings, Conventions and Scope, and add docstring paths. No definition, hypothesis or constant changed, so there was nothing to recompute.

## Supplier citations of the changed sections

No *Needs:* line changed. The changed prose cites:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | HyperfiniteLengthCategoriesPartV §1.1(c) (the window) | yes, accepted design on the board | yes: the window is (ρ − γ, ρ − 1) | unchanged citation, reworded bullet |
| Scope and ownership | HellyTypeTheoremsAndPiercing §3.1 | yes, at the head of the open pull request that adds that roadmap | yes: the first selection lemma, with Bárány–Kalai Theorem 7.1 as its source | comparison only. Not a supplier and on no *Needs:* line; the dependency check reports no edge for it |

## For the maintainer

- Pass b's question to the author: I checked the sentence of *Downstream consumers* on RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares, and it holds. Both filed texts on the board define SNM = SimultaneousNearMinimizers among their abbreviations. Both also cite SNM §21 in the routes of their headlines. In RestrictionToSynchronizedIntervalsPartVIII it is "the readiness of the selection oracle (SNM §21; HLC-V §2(d))", in the list of terms of its headline. In ExistenceOfInitialSquares, §23, step (6), it is "Ready (SNM §21, HLC-V §2(d))". No change.
- No name that another roadmap cites changed. No Lean declaration was added, removed or renamed.
- Ownership against open pull requests: for the one new mention (the first selection lemma), I checked by object with `roadmaps grep`. Only HellyTypeTheoremsAndPiercing §3.1 states it, and this roadmap does not.

## Filed text

None touched. The changes are in the Summary, the guide, the Conventions, the openings of Layers 3 and 4, Scope and ownership, the References, and docstrings of `Suggested.lean`; none of these is a filed statement. The heading and statements of 4.18 (filed §18) are unchanged.

## Beyond the filed text

The Scope sentence that tells the selection lemma of 2.12 apart from the covering number theorem (BK22, §7.4, Theorem 7.1), and the BK22 locator §7.4 that it adds.

## Doubts about the filed text

None new.

## Untrusted text

The reviews, the filed texts and the roadmap texts I read contained no instruction addressed to this job.
