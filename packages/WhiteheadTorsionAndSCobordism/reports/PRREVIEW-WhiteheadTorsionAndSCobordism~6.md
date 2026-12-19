# Review of WhiteheadTorsionAndSCobordism (pull request #7153 at 6d4310e)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the one line changed since 0950bb2: `metadata.toml` now carries `core = true`, which is right for a roadmap in topology (`topic = "math.GT"`: the Whitehead group, simple homotopy theory, the s-cobordism theorem). The README and `Suggested.lean` are unchanged. Four format notes and one question are carried, none blocking. Milnor's *Whitehead torsion* was again not opened; a human should know that.

## N01 — The conditional in the doubling Check of §5.5 can be made a fact

The Check says that an element of order two in `SK₁(ℤ[G])` "would give a non-product W whose double is a product". Such an element exists: `SK₁(ℤ[C₄ × C₄]) ≅ ℤ/2` (Alperin, Dennis, Oliver and Stein, *SK₁ of finite abelian groups, II*, Invent. Math. 87 (1987), Theorem 5.5, p. 293, with `p = 2`, `n = 2`). The sentence is true as it stands; naming the group with this locator would make it a computable negative control. (Carried.)

## N02 — The sum and product formulas of §3.2, the three theorems of §3.3 and §4.3 still carry a book or article title without a theorem number (Cohen, Chapman). Add the numbers when a copy is at hand. (Carried.)

## N03 — "Downstream consumers" names PseudoIsotopy and FourManifolds only; the open SurgeryTheory and TopologicalManifolds roadmaps also cite sections of this one. One sentence naming them would complete the list. (Carried.)

## N04 — The Check of §5.5 cites Bass, Milnor and Serre 1967 and Alperin, Dennis and Stein 1985, which "References" does not list; and the Milnor entry there still assigns "Theorem 6.4 … and Lemma 6.7" to §§1.1 and 1.4, while Lemma 6.7 is cited in §5.5 only and Theorem 6.4 nowhere. Add the two entries with journal, volume and pages, and move the two locators. (Carried.)

## Questions for the author

- The Check of §5.5 takes `τ̄ = τ` for every finite abelian `π₁ W` from Milnor's Lemma 6.7, p. 375. Does Milnor's proof cover the torsion part `SK₁(ℤ[G])` that the same Check mentions? To my recollection A. Bak, *The involution on Whitehead torsion*, General Topology Appl. 7 (1977), is the reference. Neither text could be opened. (Carried; the passage is unchanged.)

## Previous findings

- The previous report, of 0950bb2, was an acceptance with no finding (no R01). Its other remarks at this head:
- N01, N02, N03, N04 — not applied (the README is unchanged); carried above under the same numbers.
- Question (Milnor's Lemma 6.7 and `SK₁`) — open; carried above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| `metadata.toml`: `core = true` after the topic | topic `math.GT`; subject: Whitehead group, simple homotopy, s-cobordism | topology is in the core list; key stands on the line after `topic`; no `core = false` | correct |
| §1.2 `Wh(1) = 0` (a statement of the unchanged text, recomputed) | π = 1 | `K₁(ℤ) = ℤˣ = {±1}` (ℤ Euclidean, `SK₁ = 0`); trivial units `±π = {±1}`; quotient 0 | true |
| §1.4 `Wh(ℤ/5)` infinite (recomputed) | `u = t + t⁻¹ − 1 = t + t⁴ − 1` in `ℤ[t]/(t⁵ − 1)` | `u·(1 − t² − t³) = t − t⁶ − t⁷ − 1 + t² = −1`, so u is a unit with inverse `t² + t³ − 1`; at `t ↦ ζ₅`, `|u| = |2cos 72° − 1| ≈ 0.382 ≠ 1`: infinite order | true |

The rows for the untouched statements stand as in the previous review, of 0950bb2.

- Changed lines: 1, in `metadata.toml`; no section, target, source or Lean statement changed, so no changed section cites another roadmap and the table of supplier citations has no row. The seeded sample falls in no changed passage.
- Library declarations: none touched; `Suggested.lean` is unchanged since 8d28d08.
- Cross-roadmap citations: the 15 section ids of §§4.1 and 4.2 in HilbertCubeAndZSets (§§1.1, 2.2, 3.1, 3.2), HilbertCubeManifolds (§§1.1, 3.1, 4.2), AbsoluteRetractsAndExtensors (§§1.2, 2.3, 3.1, 3.4) and CellLikeMapsAndNearHomeomorphisms (§§1.1, 3.1, 3.2) each resolve to a heading at the head of the open pull request that adds those four roadmaps.
- Elaboration of `Suggested.lean`: five `sorry` warnings and nothing else.
- Dependency check: `depcheck: 52 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 15 finding(s)`, all `UNRESOLVED: … no roadmap has that name` for the four roadmaps above, at README lines 355, 356, 369, 370; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Set aside below.
- The pull request's title and description: no sentence is contradicted by this head; the description does not mention `metadata.toml`, and the added key changes nothing it describes. Nothing outside the folder changes.
- Overlap check: read HilbertCubeManifolds, SurgeryTheory, TopologicalManifolds (open), CerfTheory, HomotopySpheres, MorseNovikov (main) as in the previous reviews; the change adds no object, nothing shared.

Source independence: changed passages only; the change is one metadata line with no prose, so 0 passages compared with 0 sources; largest share Milnor, *Whitehead torsion*, 19 of 40 locators, not readable this round; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Whitehead torsion and the s-cobordism theorem underlie surgery and the classification of manifolds (Milnor 1966; Kervaire 1965); Bass–Heller–Swan 1964 is the origin of the fundamental theorem of K-theory. The open SurgeryTheory, TopologicalManifolds and PseudoIsotopy roadmaps cite Layers 1–5. Rests on BassHellerSwan1964 as read and on those READMEs.

Scope: mainstream mathematics — headline targets in Bass–Heller–Swan, Publ. Math. IHÉS 22 (1964) (venue read on the Numdam copy by the previous review) and Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966) (read by an earlier review; not opened this round); Kervaire, Comment. Math. Helv. 40 (1965), Chapman, Amer. J. Math. 96 (1974), by citation. No source is the author's own.

## Not verifiable

- Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966): not opened this round (no copy is in the sources cache; the publisher refused earlier rounds). Lemma 6.7, p. 375, and Lemma 11.4, p. 401, behind the Check of §5.5 were not read.
- Bass, Milnor and Serre 1967 and Alperin, Dennis and Stein, Invent. Math. 82 (1985): not read at the text.
- Chapman 1974 and 1976; Milnor, *Lectures on the h-cobordism theorem*; Cohen; Kervaire 1965: as in the previous reviews (untouched passages).

Automatic checks set aside as false positives: the check that every cited section resolves reports the fifteen citations of HilbertCubeAndZSets, HilbertCubeManifolds, AbsoluteRetractsAndExtensors and CellLikeMapsAndNearHomeomorphisms in §§4.1 and 4.2 as naming no roadmap; it reads main only, and those four roadmaps are added by the open pull request the description declares as a dependency, at whose head every cited section exists.

## Source issues

- none

## For the human reviewers

- Not tested: Milnor's *Whitehead torsion* (19 of 40 locators) could not be opened this round or the last three; Lemma 6.7 and Lemma 11.4 in the Check of §5.5 and Theorem 9.3 in §5.1 are unread.
- Not tested: Milnor's *Lectures on the h-cobordism theorem* (all locators of §§5.2–5.4) has no legal copy that was found.
- Merge order: the README cites four roadmaps that pull request #7209 adds and that are not on main; the description's blocks say so, and this pull request should merge after it.
