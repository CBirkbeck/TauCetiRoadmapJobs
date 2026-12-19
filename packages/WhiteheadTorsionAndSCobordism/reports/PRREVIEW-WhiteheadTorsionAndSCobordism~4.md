# Review of WhiteheadTorsionAndSCobordism (pull request #7153 at 51d7d29)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 17 lines changed since 8d28d08: the route of §4.3 no longer uses the triangulation of compact Q-manifolds, and the doubling Check of §5.5 is now restricted to τ not of order two, which answers the previous review's question; both changes are mathematically correct. There are one small correction and three format notes, none blocking, and one question. Milnor's *Whitehead torsion* could again not be opened, so Lemma 6.7 and Lemma 11.4 behind the changed Check are unread; a human should know that.

## C01 — In the doubling Check of §5.5, "nonzero for some" does not give an element of order two

The second Check of §5.5 (lines 531–534) says that "τ does not have order two" holds for every τ when `π₁ W` is cyclic, "but not for every finite abelian group, since `SK₁(ℤ[G])`, the torsion of `Wh(G)`, is nonzero for some". The reason given is weaker than the claim: a nonzero torsion subgroup need not contain an element of order two (a nonzero 3-group contains none, and then the Check's conclusion holds for every τ although `Wh(G)` has torsion). A reader cannot tell from the sentence whether an h-cobordism with τ of order two over a finite abelian group exists.

Either weaken the claim to what the reason supports ("where `Wh(π₁ W)` is torsion-free; for other finite abelian groups `Wh` can have torsion (…), and an element of order two would give a non-product W with product double"), or name a finite abelian group whose `SK₁(ℤ[G])` has even order, with the locator in Alperin–Dennis–Stein. To my recollection `ℤ/4 × ℤ/2 × ℤ/2` is such a group, with `SK₁ ≅ ℤ/2`; I could not open the article to confirm it.

## N01 — The sum and product formulas of §3.2, the three theorems of §3.3 and §4.3 still carry a book or article title without a theorem number (Cohen, Chapman). Add the numbers when a copy is at hand. (Carried from the previous review.)

## N02 — "Downstream consumers" names PseudoIsotopy and FourManifolds only; the open SurgeryTheory and TopologicalManifolds roadmaps also cite sections of this one. One sentence naming them would complete the list. (Carried.)

## N03 — The changed Check of §5.5 cites Bass, Milnor and Serre 1967 and Alperin, Dennis and Stein 1985, which "References" does not list; and the Milnor entry there still assigns "Theorem 6.4 … and Lemma 6.7" to §§1.1 and 1.4, while Lemma 6.7 is now cited in §5.5 only and Theorem 6.4 nowhere. Add the two entries (journal, volume, pages, and the theorem that gives `SK₁(ℤ[ℤ/m]) = 0`) and move the two locators.

## Questions for the author

- The Check of §5.5 takes `τ̄ = τ` for every finite abelian `π₁ W` from Milnor's Lemma 6.7, p. 375. Does Milnor's proof of that lemma use the torsion-freeness of `Wh(π)` that the same Check now says fails for some finite abelian groups? If it does, the statement is still true, to my recollection by A. Bak, *The involution on Whitehead torsion*, General Topology Appl. 7 (1977), and that would be the reference to give beside Milnor's. I could not open either text (Milnor's at the publisher was refused again; Bak's is paywalled), so this is a question.

## Previous findings

- The previous report, of 8d28d08, was an acceptance with no finding (no R01). Its other remarks at this head:
- C01 (route of §4.3 used the triangulation of compact Q-manifolds, owned by no roadmap) — repaired: "a homeomorphism `X × Q → Y × Q` is homotopic to the product of a simple homotopy equivalence `X → Y` with `id_Q`"; no unowned input remains in the route.
- C02 (the description's generated blocks named no prerequisite) — repaired outside the folder: the `depends-on` block lists #7209 four times and the `merge-order` block reads "#7209 … → this pull request".
- First question (torsion-freeness of `Wh` of finite abelian groups) — answered in the text: the Check is restricted to τ not of order two, with torsion-freeness claimed for cyclic groups only (C01 above is about the wording of the restriction).
- Second question (Milnor's Theorem 9.3, p. 391, in §5.1) — open; the passage is unchanged and the text could not be read.
- N01, N02 — not applied; carried above.

## Deferred findings

- D01 — resolved: the generated `depends-on` and `merge-order` blocks of the description now name #7209 for the four Hilbert cube and ANR roadmaps.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §4.3 route, converse | homeomorphism `h : X × Q → Y × Q`; `h = id` | `f = pr_Y ∘ h ∘ (x ↦ (x, 0))`; `h ≃ f × id_Q` since Q is contractible; `h = id` gives `f = id`, `τ = 0` | consistent with the theorem; no triangulation needed for `X × Q` |
| §5.5 double, torsion rel `M₀` | n even, `τ̄ = τ` | `τ + (−1)ⁿ τ̄ = 2τ` | formula as stated |
| §5.5 "product only when W is, provided τ not of order two" | `τ = 0`; `τ = k[u]` in `Wh(ℤ/5)`, k ≠ 0; τ of order two | `2τ = 0`, W product; `2k[u] ≠ 0` (infinite order, §1.4); `2τ = 0` with `τ ≠ 0`: double a product, W not | true; the proviso excludes exactly the failing case |
| §5.5 cyclic case | `ℤ/5` | rank of `Wh` = real minus rational irreducible representations = 3 − 2 = 1; torsion `SK₁ = 0`: `Wh(ℤ/5) ≅ ℤ` | agrees with §1.4; no element of order two |
| §5.5 "not for every finite abelian group, since `SK₁` is nonzero for some" | a torsion subgroup that is a nonzero 3-group | no element of order two, so the proviso holds for every τ | inference incomplete (C01); the claim itself not refuted |
| §5.5 Consequence against the changed Check | `L(5, 1) × S²`, `π₁ = ℤ/5` | torsions `k[u]` pairwise distinct; doubles have torsion `2k[u]`, distinct and nonzero | consistent |

The rows for the untouched statements stand as in the previous review, of 8d28d08.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | GeometricTopology §11.3 | yes (main) | yes | smooth triangulations and combinatorial manifolds |
| 4.3 | AlgebraicTopology §8.7 | yes (main) | yes | smooth-manifold CW type |
| 5.5 | GeometricTopology §§1.3, 1.5 | yes (main) | yes | gluing along the boundary; tubular neighbourhoods |

- Source locators: none of the changed passages' locators (Milnor's Lemma 11.4, p. 401, and Lemma 6.7, p. 375; Bass–Milnor–Serre 1967; Alperin–Dennis–Stein 1985) could be read at the text; see Not verifiable. The seeded sample falls in no changed passage except §4.3, whose only source (Chapman 1974) is unreadable.
- Library declarations: none touched by the change; `Suggested.lean` is unchanged since 8d28d08.
- Cross-roadmap citations: 4 section ids of the changed sections resolved on main (table above); §4.3's internal citations (§§3.1–3.3, 4.1–4.2) and §5.5's (§§1.4, 3.2, 5.1–5.4) exist.
- Elaboration of `Suggested.lean`: five `sorry` warnings and nothing else.
- Dependency check: `depcheck: 47 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. Nothing outside the folder changes.
- The pull request's title and description: no sentence is contradicted by this head; the change (a route and a Check) alters nothing they describe.
- Overlap check: read HilbertCubeManifolds, SurgeryTheory, TopologicalManifolds (open), CerfTheory, HomotopySpheres, MorseNovikov (main) as in the previous review; the change adds no object, nothing shared. HilbertCubeManifolds excludes the triangulation of Q-manifolds and handle straightening, and the route of §4.3 no longer asks it for the former.

Source independence: changed passages only; 2 passages compared with 0 sources (none of the four works they cite could be opened), the wording being a formula and a restriction with no source phrasing recognisable; largest share Milnor, *Whitehead torsion*, 19 of 40 locators (the previous count less Theorem 6.4, plus the two new citations), not readable this round; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Whitehead torsion and the s-cobordism theorem underlie surgery and the classification of manifolds (Milnor 1966; Kervaire 1965); Bass–Heller–Swan 1964 is the origin of the fundamental theorem of K-theory. The open SurgeryTheory, TopologicalManifolds and PseudoIsotopy roadmaps cite Layers 1–5. Rests on BassHellerSwan1964 as read and on those READMEs.

Scope: mainstream mathematics — headline targets in Bass–Heller–Swan, Publ. Math. IHÉS 22 (1964) (venue read on the Numdam copy by the previous review) and Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966) (read by an earlier review; not opened this round); Kervaire, Comment. Math. Helv. 40 (1965), Chapman, Amer. J. Math. 96 (1974), by citation. No source is the author's own.

## Not verifiable

- Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966): the publisher's page refused the request again (HTTP 403). Lemma 6.7, p. 375, and Lemma 11.4, p. 401, behind the changed Check of §5.5, and Theorem 9.3, p. 391 (§5.1), were not read.
- Bass, Milnor and Serre 1967 (`SK₁(ℤ[ℤ/m]) = 0`) and Alperin, Dennis and Stein, Invent. Math. 82 (1985): not readable at a legal host; the Check's two attributions are standard but were not read at the text.
- Chapman 1974 and 1976: not readable at a legal host; the shortened route of §4.3 was checked by the mathematics, not against Chapman.
- Milnor, *Lectures on the h-cobordism theorem*; Cohen; Kervaire 1965: as in the previous review (untouched passages).

## Source issues

- none

## For the human reviewers

- Not tested: Milnor's *Whitehead torsion* (19 of 40 locators) could not be opened this round or the last; Lemma 6.7 and Lemma 11.4 in the changed Check of §5.5 and Theorem 9.3 in §5.1 are unread.
- Not tested: Milnor's *Lectures on the h-cobordism theorem* (all locators of §§5.2–5.4) has no legal copy that was found.
- Merge order: the README cites four roadmaps that pull request #7209 adds and that are not on main; the description's blocks now say so, and this pull request should merge after it.
