# Review of TuttePolynomialAndArrangements (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 783 changed lines since `04537b0`. The finding of the previous review is repaired: Layer 3 no longer consumes GradedPosetsAndGeometricLattices, and 3.5 proves the lattice structure, the codimension grading and the strict sign of the Möbius values directly from linear algebra and MobiusFunctionsOfLattices §§1.1 and 2.2, which are on `main`; every statement, route and Check of the rewritten 3.1–3.8 was recomputed and holds, and the Lean file elaborates. No finding remains; there are two small corrections and one format note, none blocking, and the humans are asked about one unread source and the cited formalization.

## C01 — The description does not say that `Suggested.lean` stops restating what Tau Ceti now proves

A reader of the paragraph on TuttePolynomialAndArrangements learns of the new carrier and of §§3.4–3.8, but not that seven declarations leave the Lean file: `tuttePolynomial`, its three recursions, `numComponents`, `chromaticPolynomial` and `eval_chromaticPolynomial` are now Tau Ceti's (`Matroid.tuttePolynomial`, `SimpleGraph.numComponents`, `SimpleGraph.chromaticPolynomial`, each named on an `*In Tau Ceti:*` line of 1.1, 1.2, 4.1, 4.2), and eight Checks that reported machine runs are gone from 1.4, 2.2, 3.2, 3.3 and 4.2–4.5. Add a sentence such as: "1.1, 1.2, 4.1 and 4.2 name the Tau Ceti declarations that realise them, and `Suggested.lean` uses those instead of restating them; the Checks that reported computer runs are removed."

## C02 — Untouched text: `README.md`, Scope and ownership (line 823) calls three roadmaps that are on `main` "open … (not on main)"

SpanningTreesAndShortestPaths, MatroidOptimization and GraphColouring each have a folder under `TauCetiRoadmap/` on `main`, so the sentence describes an earlier state. For a separate pull request: "The roadmaps SpanningTreesAndShortestPaths, MatroidOptimization and GraphColouring border this one; …". The sentence on PseudolineArrangementsAndOrientedMatroids (line 835) is still right.

## N01 — `orderIso_toRat` concludes the bare existence of an order isomorphism under a name that promises the isomorphism

In `Suggested.lean` (line 290) the conclusion is `Nonempty (… ≃o …)`; the neighbouring `nonempty_orderIso_setoid` shows the naming the file uses elsewhere. Would `nonempty_orderIso_toRat` do, with the README name in 3.6 changed with it?

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.1 restriction, trace normal | `x=0, y=0, x+y=1` restricted to the third, solved for `x`; `x=0,x=1` at `x=1`; `n=1`, one point | traces `−y=−1`, `y=0`; trace normal `0`, index dropped; index type empty, `χ_res=1`, `q−1=q−1` | holds | none |
| 3.2 deletion–restriction | three generic lines; a line twice; rank of the restriction | `(q−1)²−(q−2)=q²−3q+3`; repeated: `q²−q` both sides, `q²−q−q` wrong without `hrep`; rank of traces `= r−1` | holds | none |
| 3.3 region recurrences and Zaslavsky | generic lines; one line in `ℝ²`; one point in `ℝ` | `7=4+3`, `1=0+1`; rank drops, `b=0`; `χ=q−1`, `(−1)¹χ(1)=0`; signs consistent since `rank A^(i₀)=r−1` | holds | none |
| 3.4 general position | `(m,n)=(3,2),(2,3),(0,1),(0,0)`; `m<n`, `m≥1` | `q²−3q+3`, `7`, `1=C(2,2)`; `4`, `0=C(1,3)`; `b=1` against `−1`; `1=1`; rank `m`, `χ(1)=Σ(−1)^k C(m,k)=0=C(m−1,n)` | holds; `m ≥ 1` needed | none |
| 3.5 codimension, height, `isLUB_covBy_space` | `X=V`; `n=0`; coordinate planes of `K³` | set of covers below `V` empty, `IsLUB ∅ ⊥`; no hyperplane; height `=` number of coordinates fixed | holds | none |
| 3.5 central: lattice, upper semimodular | `x=0,x=1` in `ℝ²`; inequality `codim(X⊔Y)+codim(X⊓Y) ≤ codim X+codim Y` | two maximal elements, no join; `dim(N(X)+N(Y))+dim(N(X)∩N(Y))`, so `X⊓Y⋖X ⇒ Y⋖X⊔Y` | holds; centrality needed | none |
| 3.5 matroid of the normals | concurrent lines (`U_(2,3)`); a line twice (parallel elements); order direction | `q²−3q+2=q⁰·(q²−3q+2)`; `q²−q=q·(q−1)`; `X≤Y ⇔ Y⊆X ⇔ {i∣X⊆H_i}⊆{i∣Y⊆H_i}` | holds | none |
| 3.5 signs `(−1)^codim μ(V,X) > 0` | `k=0,1`; origin of concurrent lines; route's coatom `Z=H_(i₂)∩⋯∩H_(i_k)` | `μ=1`; `Z=V⊄H_i`, `μ=−1`; `μ=2=−(−1−1)`; `a_i ∉ N(Z)`, `codim Z=k−1`, so `Z⋖X` and the sum is nonempty | holds; MobiusFunctionsOfLattices §2.2 applies in `[V,X]` with `s=V`, `a=H_i`, `u=X` | none |
| 3.6 finite field count, good reduction, method | three lines over `ℤ/3`; points `0,2` of `ℤ` at `p=2`; `n=0` | `3=9−9+3`; `L` has 2 elements against 3; `1=1` | holds; route by inclusion–exclusion needs no top element | none |
| 3.7 braid arrangement | `n=0,1,3`; `ℤ/5`; `p<n`; characteristic `2`; order direction | `1`, `q`, `q³−3q²+2q`; `60`; `0` injections `=` `descPochhammer` at `p`; normal `e_i+e_j≠0`; whole space ↦ `⊥` of `Setoid` (finest) | holds | none |
| 3.8 Shi arrangement | `n=1,2,3`; signs of `χ(−1)`, `χ(1)` | `q`, `q(q−2)`, `q(q−3)²`; `(−1)ⁿ·(−1)·(−1−n)^(n−1)=(n+1)^(n−1)`: `1,3,16`; `(−1)^(n−1)(1−n)^(n−1)`: `1,1,4` | holds; `n ≥ 1` needed | none |
| Lean: the 32 theorems against the README | one-tactic probe (`simp`, `rfl`, `infer_instance`) on a copy; binders | none closes; `rank`, `delete`, `traceNormal`, `restrict`, `graphicArrangement` do not carry `Fintype` binders their types do not need | agree | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | MobiusFunctionsOfLattices §1.1 | yes (on `main` and at this head) | yes: order-isomorphic intervals have equal Möbius values | transfers `μ` between `L(A)` and the lattice `[V, X]` |
| 3.5 | MobiusFunctionsOfLattices §2.2 | yes (on `main` and at this head) | yes: `μ(s,u) = −∑ μ(s,t)` over coatoms `t` of `[s,u]` with `a ≰ t`, for `s ⋖ a ≤ u` in an upper semimodular locally finite lattice | hypotheses met in `[V, X]` |

- Previous review, item by item. R01 (cycle through GradedPosetsAndGeometricLattices): repaired; the `*Needs:*` of 3.5 reads "2.1, 3.1, 3.2; MobiusFunctionsOfLattices §§1.1, 2.2", 3.7 needs "3.1, 3.3, 3.5, 3.6", and no line cites GradedPosetsAndGeometricLattices as a supplier. C01 repaired ("Tau Ceti `OrderIso.mu_map`"). C02 repaired (the route of 3.6 is inclusion–exclusion by `Finset.inclusion_exclusion_card_inf_compl`). C03 repaired ("New supplier: MobiusFunctionsOfLattices"). C04 repaired (`*In Tau Ceti:*` lines in 1.1, 1.2, 4.1, 4.2). C05 repaired (Definition 3.8 no longer listed). N01–N03 repaired; N04 repaired by two kept-anchor lines; N05 repaired (machine-run Checks removed, no line over 100 characters, the acyclic-quiver module imported by name).
- Record: the four layers keep their ids; Layer 3 drops "real" from its title and keeps 3.1–3.3 with their statements; no section or statement removed. The change classification file marks Layer 3 and 3.1–3.3 `strengthened` and the remaining sixteen sections `editorial`, which matches the diff.
- Source locators read in the text: 12 into EC1 (Prop. 3.10.1; Prop. 3.11.2 and the expansion after it; Prop. 3.11.5; Lemma 3.11.6; p. 327; Prop. 3.11.8; Prop. 3.11.9; Thm. 3.11.10; Examples 3.11.11–12; Thm. 3.11.13; Cor. 3.11.14) and 13 into Ardila (§6.2, p. 95; Thm. 6.2.1; Thm. 6.3.1; Prop. 6.3.2; Thm. 6.3.4; §6.4 items 1, 3, 7 and the finite field method; equation (25); Thm. 7.6.1; Prop. 7.6.2; §7.7.1; §7.3 example 2); Proposition 2 and Theorems 1–3, 8, 10, 12 and 14 of Ellis-Monaghan–Merino were located, its Definitions 1–3 were not looked up. All support the statements.
- Library declarations opened at the pins: Tau Ceti `OrderIso.mu_map`, `IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero`, `Matroid.tuttePolynomial`, `Matroid.tuttePolynomial_eq_sum`, `SimpleGraph.numComponents`, `SimpleGraph.chromaticPolynomial`, `SimpleGraph.eval_chromaticPolynomial`; Mathlib `Finset.inclusion_exclusion_card_inf_compl`, `Fintype.card_embedding_eq`, `Polynomial.eq_of_infinite_eval_eq`, `Module.card_eq_pow_finrank`, `Set.Icc.lattice`, `IsUpperModularLattice`, `Order.height`, `descPochhammer`.
- Dependency check output: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s) against 04537b094da9 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 32 `sorry` warnings and nothing else.
- Pull request text read against the head: the paragraph on this roadmap is accurate; one omission (C01). `metadata.toml` has `core = true`.
- Downstream use: `χ` of the Shi arrangement is `q (q − n)^(n−1)` over a field of characteristic `0`, `n ≥ 1`, 5 clauses: arrangement over a field → 3.1; Shi arrangement → 3.8 (`shiArrangement`); characteristic polynomial → 3.1 (`charPoly`); independence of the field → 3.5 (`charPoly_eq_of_orderIso`) with 3.6 (good reduction); count over `ℤ/p` → 3.6 (`card_complement_eq_eval_charPoly`).

Overlap check: read MatroidOptimization, MatroidZetaFunctions, MobiusFunctionsOfLattices (main), SwitchingGamesForestCountsAndBracedGrids and NowhereZeroFlowsAndCycleDoubleCovers (open), GradedPosetsAndGeometricLattices and IncidenceAlgebrasAndBinomialPosets (this pull request); nothing shared. No other roadmap states deletion–restriction, the finite field method, or the braid or Shi arrangement; GradedPosetsAndGeometricLattices (§§1.2, 2.3, 2.4) and IncidenceAlgebrasAndBinomialPosets (§§3.3, 3.4) own the general theory that the Scope section hands them, and both say this roadmap does not depend on them.

Source independence: changed passages only; 9 passages compared with 2 sources (EC1 §3.11, Ardila §§6.2–6.4), none shared; largest share Ardila, 24 of 63 locators; no layer added, removed or reordered, so the arrangement was not compared; Stanley's lecture notes on arrangements could not be read.

Research link: The change adds the finite field method and the Shi arrangement as in Stanley, *Enumerative Combinatorics* vol. 1 (2012), §3.11, and Ardila (2015), §6.4, beside Zaslavsky's region counts (1975) and Brylawski's universality of the Tutte polynomial (1972); rests on the README's references and on EC1 and Ardila as read.

Scope: mainstream mathematics — the added targets are stated in Stanley, *Enumerative Combinatorics* vol. 1, 2nd ed. (Cambridge University Press, 2012), §3.11, and Ardila's chapter in the *Handbook of Enumerative Combinatorics* (CRC Press, 2015); both texts were read (author's version; arXiv:1409.2562v2). No source is the pull request author's.

## Not verifiable

- Stanley, *An introduction to hyperplane arrangements*: not on the author's own page at the address tried (not found), and the copy the page links is on another university's course page. Its locators in changed text (`A^H`, p. 13; Lemma 2.1, p. 14; pp. 2–3) were not read; the errata on the author's page were read at the previous round.

Automatic checks set aside as false positives: the two anchor lines before the headings of Layer 3 and of 3.2 keep the old anchors of headings this revision rewords, which the rule on renamed headings asks for; the file under `goals/fingerprint-changes/` is the classification of section changes that the repository requires of this pull request, not a stray change outside the folder.

## Source issues

- **Error** in Stanley, *Enumerative Combinatorics* vol. 1 (2nd ed.) at Proposition 3.11.8, p. 328: the source says `b(A) = (−1)ⁿ(1 − m + … ± C(m,n)) = C(m−1,n)` for every `m`; it should be restricted to `m ≥ 1` (for `m = 0`, `n` odd, the one region is relatively bounded); affects a stated result.
- **Misprint** in Stanley, *Enumerative Combinatorics* vol. 1 (2nd ed.) at §3.11.2, p. 322, the displayed expansion of `χ_A`: the source says the last term is `(−1)^(n−r) a_(n−r) x^(n−r)`; it should be `(−1)^r a_r x^(n−r)`; affects nothing.
- **Misprint** in Ardila2015 at §6.4, item 1, p. 101: the source says the generic arrangement of `n` hyperplanes in `k^r` has `χ(x) = ∑_m (−1)^m C(n,m) x^m`; it should be `x^(r−m)`, a flat of rank `m` having dimension `r − m`; affects nothing.

## For the human reviewers

- Not tested: Stanley's lecture notes on arrangements (15 of the README's 63 locators, README References, third entry) could not be read legally; wording was not compared with them.
- Licence: the References cite Axiom Math's Lean formalization (Apache-2.0, `EnumerativeCombinatorics/HyperplaneArrangement/`) and say its carrier differs; it was not opened this round, so the Lean file was not compared with it.
