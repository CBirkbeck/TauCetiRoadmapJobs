# Review of WhiteheadTorsionAndSCobordism (pull request #7153 at 51f8024)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 80 README lines changed since 6d4310e, which state the handle chain complex (§5.1), the Whitney trick with fundamental group (§5.2) and handle trading (§5.3) for cornered triads with frozen vertical boundary as well as for triads. The extension is sound: the supplier sections it rests on state what is used, and the four new Hatcher–Wagoner locators were read at the text and hold. Two small corrections and four carried format notes, none blocking; one carried question. Milnor's *Whitehead torsion* and his *Lectures on the h-cobordism theorem* were again not opened; a human should know that.

## C01 — The pages cited from Hatcher–Wagoner in §5.1 set the complex up on a manifold with two boundary components, not on `M × [0, 1]` with `∂M` nonempty

The new paragraph of §5.1 (line 422) says that Hatcher–Wagoner use the complex and the slide "for functions on `M × [0, 1]` equal to the projection on `∂M × [0, 1]`" and cites Chapter II, §1, Lemma 1.2, p. 80, and §2, p. 98. A reader who opens those pages finds a connected manifold V with two boundary components C and D (Chapter II, §1, p. 79) and the based complex with `H_*(Ṽ, C̃)` for an ordered function on `(V; C, D)` (p. 98): no vertical boundary appears there. The function space with `f(x, t) = t` on `∂M × [0, 1]` is defined in Chapter I, §1, p. 17, and the complex is applied to `M × [0, 1]` from the Important Remark 2.2, p. 99, on. The sentence is true of the memoir as a whole; adding "Chapter I, §1, p. 17" for the function space (here and in the References entry) lets the reader find the cornered setting. Lemma 1.2 itself gives `e_α ↦ e_α + λ e_β` for every `λ ∈ ℤ[π₁ V]` and argues the case `λ = ±g`, which is the form the README states.

## C02 — The description's list of sources read does not name Hatcher–Wagoner

The description's paragraph "Sources: Milnor's *Whitehead torsion* … Bass–Heller–Swan (Numdam) and Moraga Ferrándiz (arXiv) were checked" was written before this head. §§5.1–5.2 and the References now cite Hatcher and Wagoner, *Pseudo-isotopies of compact manifolds*, Astérisque 6 (1973), with page locators from the open Numdam copy. Add it to that sentence.

## N01 — The conditional in the doubling Check of §5.5 can be made a fact

The Check says that an element of order two in `SK₁(ℤ[G])` "would give a non-product W whose double is a product". Such an element exists: `SK₁(ℤ[C₄ × C₄]) ≅ ℤ/2` (Alperin, Dennis, Oliver and Stein, *SK₁ of finite abelian groups, II*, Invent. Math. 87 (1987), Theorem 5.5, p. 293, with `p = 2`, `n = 2`). The sentence is true as it stands; naming the group with this locator would make it a computable negative control. (Carried.)

## N02 — The sum and product formulas of §3.2, the three theorems of §3.3 and §4.3 still carry a book or article title without a theorem number (Cohen, Chapman). Add the numbers when a copy is at hand. (Carried.)

## N03 — "Downstream consumers" names PseudoIsotopy and FourManifolds only; the open SurgeryTheory and TopologicalManifolds roadmaps also cite sections of this one. One sentence naming them would complete the list. (Carried; the paragraph changed, the list of consumers did not.)

## N04 — The Check of §5.5 cites Bass, Milnor and Serre 1967 and Alperin, Dennis and Stein 1985, which "References" does not list; and the Milnor entry there still assigns "Theorem 6.4 … and Lemma 6.7" to §§1.1 and 1.4, while Lemma 6.7 is cited in §5.5 only and Theorem 6.4 nowhere. Add the two entries with journal, volume and pages, and move the two locators. (Carried.)

## Questions for the author

- The Check of §5.5 takes `τ̄ = τ` for every finite abelian `π₁ W` from Milnor's Lemma 6.7, p. 375. Does Milnor's proof cover the torsion part `SK₁(ℤ[G])` that the same Check mentions? To my recollection A. Bak, *The involution on Whitehead torsion*, General Topology Appl. 7 (1977), is the reference. Neither text could be opened. (Carried; the passage is unchanged.)

## Previous findings

- The previous report, of 6d4310e, was an acceptance with no finding (no R01). Its other remarks at this head:
- N01, N02, N03, N04 — not applied; carried above under the same numbers.
- Question (Milnor's Lemma 6.7 and `SK₁`) — open; carried above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1 | CerfTheory §1.2 | yes, on main | yes | relative triads with a frozen region; the bullet "Uniform interior" gives the compact set off the boundary and the frozen region |
| §5.1 | CerfTheory §1.3 | yes, on main | yes | cornered triad: `∂_vW ≅ ∂(∂₀W) × [0, 1]`, inward collar of the vertical face, function space frozen on that collar |
| §5.1 | CerfTheory §§3.1, 3.2, 3.2a, 3.5 | yes, on main | yes | §3.2a: ordered decompositions on (relative) triads and the three single moves; §3.5: realization on cornered triads with handles away from the vertical boundary |
| §5.1 | GeometricTopology §§1.3, 1.3.1, 11.3 | yes, on main | yes | citation unchanged; headings confirmed |
| §5.1 | AlgebraicTopology §§4.1–4.3 | yes, on main | yes | citation unchanged; cellular chains, differentials, comparison |
| §5.2 | GeometricTopology §1.1 | yes, on main | yes | smooth collars exist for every second-countable manifold with boundary; used to push the null-homotopy off `∂V` |
| §5.2 | GeometricTopology §§1.5, 3.3 | yes, on main | yes | citation unchanged; tubular neighbourhoods, isotopy extension |
| §5.3 | CerfTheory §§1.3, 3.2a, 3.5 | yes, on main | yes | as for §5.1 |

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §5.1 complex on a cornered triad, homology `H_*(W̃, Ṽ₀)` | `Dᵏ × [0, 1]`, empty decomposition; general: `V₀ ∪ ∂_vW` against `V₀` | complex 0; `H_*(Dᵏ × I, Dᵏ × 0) = 0`. `∂_vW = ∂V₀ × I` retracts onto `∂V₀ × 0`, so `(W, V₀ ∪ ∂_vW) ≃ (W, V₀)` | true |
| §5.1 complex on a triad that is no h-cobordism | `Dᵐ`, `V₀ = ∅`, one 0-handle | complex ℤ in degree 0; `H₀(Dᵐ, ∅) = ℤ`: not acyclic, and acyclicity is claimed for h-cobordisms only | true |
| §5.1 acyclic in the relative form | relative h-cobordism, `M₀ → W` an equivalence | `H_*(W̃, M̃₀) = 0`; with the row above, the complex is acyclic | true |
| §5.1 slide adds `±g`·row p to row q | Hatcher–Wagoner Lemma 1.2: `h(p_α) > h(p_β)`, `e_α ↦ e_α + λ e_β` | the higher point slides over the lower, as in CerfTheory §3.2a (`f(p) < f(q)`, q over p); `λ = ±g` | agrees |
| §5.2 Whitney trick with `∂V ≠ ∅` | V a level of a cornered triad; P, Q closed in the interior | a null-homotopy of the loop is a map of a disc; the collar pushes it into the interior without moving `P ∪ Q`; isotopy supported in a compact set of the interior | true |
| §5.2 obstruction in `ℤ[π₁ V]` | Hatcher–Wagoner Ch. V, Prop. 1.2, `k = 0` | p. 176: obstruction of the cancellation lemma in `Ω₀^fr(ΩV) ≅ ℤ[π₁ V]`; `π₁ V = 1` gives ℤ, the integer count of the second Check | agrees |
| §5.3 relative form | upside-down W; 1-handle trading | vertical face `∂M₀ × I` under `t ↦ 1 − t` is `∂M₁ × I` with the product structure; `π₁ M₀ → π₁ W` onto since `M₀ → W` is an equivalence | true |

The rows for the untouched statements stand as in the previous review, of 6d4310e.

- Source locators read at the text: 4, all in Hatcher–Wagoner (Numdam copy): Chapter II, §1, Lemma 1.2 on printed p. 80; §2 (the based complex) on p. 98; Chapter V, §1, Proposition 1.2 on p. 175 and its case `k = 0` on p. 176. The seeded sample falls in the changed passages at §§5.1–5.3 only; the Milnor locators there are unchanged and unread (below).
- Library declarations: none touched; `Suggested.lean` is unchanged.
- Cross-roadmap citations: the 8 rows above on main; the 15 section ids of §§4.1 and 4.2 in HilbertCubeAndZSets, HilbertCubeManifolds, AbsoluteRetractsAndExtensors and CellLikeMapsAndNearHomeomorphisms each resolve to a heading at the head of the open pull request that adds those roadmaps; PseudoIsotopy, at its open head, cites §§5.1–5.3 and §5.4 of this roadmap, as "Downstream consumers" now says.
- Elaboration of `Suggested.lean`: five `sorry` warnings and nothing else.
- Dependency check: `depcheck: 55 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 15 finding(s)`, all `UNRESOLVED: … no roadmap has that name` for the four roadmaps above, at README lines 355, 356, 369, 370 (untouched); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Set aside below.
- The pull request's title and description: the description states the cornered-triad form of §§5.1–5.3; one omission, C02. Nothing outside the folder changes.
- Overlap check: read PseudoIsotopy, SurgeryTheory, HilbertCubeManifolds (open), CerfTheory (main); the handle chain complex over `ℤ[π]`, the Whitney trick with fundamental group and handle trading are owned here and cited by PseudoIsotopy; cornered triads and the single handle moves are owned by CerfTheory and cited here; nothing has two owners.

Source independence: changed passages only; 3 passages compared with 1 source (Hatcher–Wagoner, pp. 80, 98, 176), none shared; largest share Milnor, *Whitehead torsion*, 19 of 44 locators, not readable this round; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Whitehead torsion and the s-cobordism theorem underlie surgery and the classification of manifolds (Milnor 1966; Kervaire 1965); Bass–Heller–Swan 1964 is the origin of the fundamental theorem of K-theory; Hatcher–Wagoner 1973 use the handle complex over `ℤ[π]` for pseudo-isotopies. The open SurgeryTheory, TopologicalManifolds and PseudoIsotopy roadmaps cite Layers 1–5. Rests on BassHellerSwan1964 and Hatcher–Wagoner as read and on those READMEs.

Scope: mainstream mathematics — headline targets in Bass–Heller–Swan, Publ. Math. IHÉS 22 (1964) (Numdam copy, earlier review) and Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966) (earlier review); the cornered form added here is used in Hatcher–Wagoner, Astérisque 6 (1973), read on Numdam this round; Kervaire 1965, Chapman 1974 by citation. No source is the author's own.

## Not verifiable

- Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966): not opened this round (no copy is in the sources cache; the publisher refused earlier rounds). Theorem 9.3, p. 391, in the changed §5.1, and Lemma 6.7 and Lemma 11.4 behind the Check of §5.5, were not read.
- Milnor, *Lectures on the h-cobordism theorem*: no legal copy; Theorem 6.6 and Lemmas 6.7–6.13 (§5.2) and Theorems 7.6, 7.8, 8.1 (§5.3), which the changed passages keep, were not read.
- Bass, Milnor and Serre 1967 and Alperin, Dennis and Stein, Invent. Math. 82 (1985): not read at the text.
- Chapman 1974 and 1976; Cohen; Kervaire 1965: as in the previous reviews (untouched passages).

Automatic checks set aside as false positives: the check that every cited section resolves reports the fifteen citations of HilbertCubeAndZSets, HilbertCubeManifolds, AbsoluteRetractsAndExtensors and CellLikeMapsAndNearHomeomorphisms in §§4.1 and 4.2 as naming no roadmap; it reads main only, and those four roadmaps are added by the open pull request the description declares as a dependency, at whose head every cited section exists.

## Source issues

- none

## For the human reviewers

- Not tested: Milnor's *Whitehead torsion* (19 of 44 locators) could not be opened this round or the last four; Lemma 6.7 and Lemma 11.4 in the Check of §5.5 and Theorem 9.3 in §5.1 are unread.
- Not tested: Milnor's *Lectures on the h-cobordism theorem* (all Milnor locators of §§5.2–5.4) has no legal copy that was found.
- Merge order: the README cites four roadmaps that pull request #7209 adds and that are not on main; the description's blocks say so, and this pull request should merge after it.
