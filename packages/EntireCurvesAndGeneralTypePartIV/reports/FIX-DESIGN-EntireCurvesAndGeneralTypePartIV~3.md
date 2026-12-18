# FIX-DESIGN-EntireCurvesAndGeneralTypePartIV~3

This round repairs the review REV-DESIGN-EntireCurvesAndGeneralTypePartIV~2: one finding (F01), one small correction (C01) and two format notes (N01, N02). All four are applied. Only `packages/EntireCurvesAndGeneralTypePartIV/design/README.md` changed. `design/plan.json` and `sources.toml` are unchanged, because none of the changed text appears in the plan (its prerequisite for (62) is already the whole of EntireCurvesAndGeneralType §6.2(a)). No source was fetched, and the package adds nothing to any supplier.

## F01 (P2) — applied

The finding is right. When S = ∅ there is no holomorphic X : 𝔻 → S, so every real number is a bound, including −1. The statement of (59) still holds (take D = 0), so only the route was wrong.

Old text in 17.4: "D ≥ 0 holds for any bound, by the constant discs."
New text: "A bound D may be replaced by max(D, 0), so it suffices to find some real bound; when S is nonempty every bound is ≥ 0, by the constant discs, and when S = ∅ every real number is a bound."

**Same pattern elsewhere.** I searched the README for other sign claims about bounds. Route 18.2 uses D_S, "the bound of (59)", and step 4 multiplies it by κ(y) + 1, which needs D_S ≥ 0. That remains correct because the statement of (59) still gives D ≥ 0. The definition in 18.1 takes D ∈ ℝ and claims no sign. I found no other place where a claim fails on the empty instance.

## C01 (small correction) — applied

I checked the chain in Part III, read at the head of its package (dcb241a; its `design/README.md` is unchanged from 5b44437):
- (29) needs (26), (27) and (28); (27) needs (25).
- Step 5 of the route of (25) uses EntireCurvesAndGeneralType §3.2(c)(ii) with n = 1. The route of (28) uses the same clause.
- (25) and (28) are T1.
- In the base (read at 69b1681), the route of §3.2(c) reads "(ii) (T2)".

The last bullet of 21.4 now ends: "…, and, through (25) and (28), on EntireCurvesAndGeneralType §3.2(c)(ii) (T2)."

**Same pattern elsewhere.** I walked every T2 clause of the base against the family:
- 1.5(h): used only in the base's Checks and Remarks.
- 4.4(c): reached through Part II §4.4 citations, and already listed.
- The other T2 clauses are all listed in 21.4.

So with this change, 21.4 lists every base T2 clause that the two theorems rest on.

## N01 (format note) — applied

In the Summary, "Let x = (1, x_1, …, x_M) generate K over k" now reads "Let x = (1, x_1, …, x_M), with nonzero entries, generate K over k". This is the model of EntireCurvesAndGeneralType §2.1 that 21.1 assumes. A tuple with a zero entry, such as (1, 0, t), is not a model: the chart A_1 needs x_1 ≠ 0.

## N02 (format note) — applied

EntireCurvesAndGeneralType §6.2(a)(i) states Z.pts ≠ ∅ for every Z, and its route is T1. I added the citation in four places:
- **Route of (62):** "so P_l(u(p); F(p)) ≠ 0 and B > 0" now reads "so P_l(u(p); F(p)) ≠ 0 and, Z.pts being nonempty (EntireCurvesAndGeneralType §6.2(a)(i)), B > 0."
- **Needs line of 20.1 and the Layer 20 Dependencies paragraph:** "§§4.4, 6.1, 6.2(a)(iii) and 6.5" is now "§§4.4, 6.1, 6.2(a)(i), 6.2(a)(iii) and 6.5".
- **21.4, base bullet:** "§6.2(a)(i)" added before "§6.2(a)(iii) (T2)".
- **Supplier contracts, base list:** the entry "§6.2(a)(i): Z.pts is nonempty" added.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| (59), route, first sentence (new) | S = ∅ (any N; N = 0, where ℂ^0 ∖ {0} = ∅); S = ℂv ∖ {0} in ℂ² | S = ∅: no disc, D = −1 is a bound, max(−1, 0) = 0 is a bound and ≥ 0, and "no D works" fails at once. S ≠ ∅: X ≡ y ∈ S gives X′ = 0 and FS(y; 0) = (abs(y)²·0 − 0)/abs(y)⁴ = 0 ≤ D, so D ≥ 0 | true in both cases | sentence replaced |
| (59), statement (unchanged) | S = ∅; ℂ² ∖ {0} | D = 0 works for ∅. ℂ² ∖ {0} carries the entire curve (1, z) and is excluded; on it FS((1, 0); (0, R)) = R² is unbounded | holds; the D ≥ 0 that 18.2 step 4 uses is still supplied | none |
| (62), route, "B > 0" (new cite) | Z with n = 0 (P = t² − 1); u(p) ≠ 0, Gram(F(p)) > 0 | Z.pts = {±1} ≠ ∅ (base §6.2(a)(i): P monic of positive degree has a root). At p: abs(u(p))²·Gram > 0 ≤ B·abs(P_l)²·(1 + abs(ξ)²), so B ≤ 0 is impossible. Without a point, B = −1 would satisfy the comparison vacuously and log B in step 1 would be undefined | the citation closes the gap | sentence + needs line |
| 21.4, Part III bullet (new clause) | chain (29) ← (27) ← (25); (29) ← (28) | Part III needs lines: (29): (26), (27), (28), 16.1; (27): (21), (22), (25), …; (25) step 5 and (28) route cite base §3.2(c)(ii); base "(ii) (T2)" | true; that clause was the only one missing | clause added |
| 21.4, base T2 completeness | the 11 base T2 clauses: 1.5(h), 3.2(c)(ii), 4.4(c), 4.6(e), 4.6(f), 4.7(g), 5.3(a), 5.6(e)(ii), 6.2(a)(iii), 6.2(b), 6.4(f) | 1.5(h): cited only in the base's Checks of §1.4 and its Remarks, on no route. 3.2(c)(ii): now listed. The other nine: listed | complete | none |
| Summary, fourth headline (new words) | x = (1, 0, t) over K = k(t); x = (1, t, t²) | the zero entry makes A_1 = k[x_i/x_1] undefined, so it is not a model in base §2.1. (1, t, t²) is a model: entries nonzero, x_0 = 1, generates k(t) | headline now matches 21.1 | words added |

## Checks run

Dependency check, run after all edits:

    candidate: EntireCurvesAndGeneralTypePartIV is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
    depcheck: 44 roadmaps, 151 edges, 0 problem(s)

- **Dependency check:** no UPWARD or CYCLE line.
- **Sign check:** the worker's sign check (`depgraph.sign_problems`, comparing the changed needs line and Dependencies paragraph with the old README) reports no problems.
- **Files:** `plan.json` is unchanged.
- **Gate failures:** none were listed for this round.

## Supplier citations of the changed lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 20.1 | EntireCurvesAndGeneralType §6.2(a)(i) | yes (69b1681) | yes | "(i) Z.pts ≠ ∅", for all Z; route (T1) |
| 21.4 | EntireCurvesAndGeneralType §3.2(c)(ii) | yes (69b1681) | yes | sub-mean-value inequality on the polydisc; route "(ii) (T2)" |
| 21.4 | EntireCurvesAndGeneralType §6.2(a)(i) | yes (69b1681) | yes | as above, T1 |
| 21.4 | EntireCurvesAndGeneralTypePartIII (25), (28) | yes (dcb241a, §§16.2 and 16.5) | yes | both T1; (25) step 5 and the route of (28) cite base §3.2(c)(ii) |

## For the maintainer

- **Where the suppliers were read.** EntireCurvesAndGeneralType is not in this worker's checkout. I read it at its board pull-request head 69b1681 with a read-only GitHub contents request. EntireCurvesAndGeneralTypePartIII has moved to its package stage. I read it at that pull request's head dcb241a. Its design README is identical to 5b44437, and the ids cited here (§§12.1, 12.6, 16.1(b), 16.6, and (25), (28), (29), (58)) are unchanged in its package README. If a later repair of either design changes §3.2(c)(ii) or §6.2(a)(i), 21.4 and 20.1 should follow.
- **Names other roadmaps cite:** none changed.
- **Questions for the author:** I left the review's question as it is, because it is not a finding. It asks how Theorems A and B stand against the refereed literature (the Green–Griffiths–Lang conjecture). That is a question of scope for humans, and answering it in the Summary would need a source the manifest lacks.
- **Ownership:** this round adds no construction, so ownership against the open pull requests was not checked again beyond the review's own audit.
