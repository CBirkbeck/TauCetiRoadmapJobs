# Review of WhiteheadTorsionAndSCobordism (pull request #7153 at 0950bb2)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 7 lines changed since 51d7d29: the doubling Check of §5.5 now claims only what a nonzero `SK₁(ℤ[G])` gives, which repairs the previous review's small correction, and the new sentence is true. There are four format notes, none blocking, and one question carried. Milnor's *Whitehead torsion* was again not opened, so Lemma 6.7 and Lemma 11.4 behind that Check are unread; a human should know that.

## N01 — The conditional in the doubling Check of §5.5 can be made a fact

The Check (lines 532–535) now says that an element of order two in `SK₁(ℤ[G])` "would give a non-product W whose double is a product". Such an element exists: `SK₁(ℤ[C₄ × C₄]) ≅ ℤ/2` (Alperin, Dennis, Oliver and Stein, *SK₁ of finite abelian groups, II*, Invent. Math. 87 (1987), Theorem 5.5, p. 293, with `p = 2`, `n = 2`; also the Remark after the proof of Proposition 4.6, p. 286). The sentence is true as it stands; naming the group with this locator would turn it into a negative control that can be computed.

## N02 — The sum and product formulas of §3.2, the three theorems of §3.3 and §4.3 still carry a book or article title without a theorem number (Cohen, Chapman). Add the numbers when a copy is at hand. (Carried.)

## N03 — "Downstream consumers" names PseudoIsotopy and FourManifolds only; the open SurgeryTheory and TopologicalManifolds roadmaps also cite sections of this one. One sentence naming them would complete the list. (Carried.)

## N04 — The Check of §5.5 cites Bass, Milnor and Serre 1967 and Alperin, Dennis and Stein 1985, which "References" does not list; and the Milnor entry there (line 653) still assigns "Theorem 6.4 … and Lemma 6.7" to §§1.1 and 1.4, while Lemma 6.7 is cited in §5.5 only and Theorem 6.4 nowhere. Add the two entries with journal, volume and pages, and move the two locators. (Carried.)

## Questions for the author

- The Check of §5.5 takes `τ̄ = τ` for every finite abelian `π₁ W` from Milnor's Lemma 6.7, p. 375. Does Milnor's proof cover the torsion part `SK₁(ℤ[G])` that the same Check now mentions? For the order-two element of the new sentence it does not matter (`τ̄ = ±τ` gives `τ + τ̄ = 0` either way if the involution preserves `SK₁`), but the general sentence rests on it; to my recollection A. Bak, *The involution on Whitehead torsion*, General Topology Appl. 7 (1977), is the reference. Neither text could be opened. (Carried; the passage is unchanged.)

## Previous findings

- The previous report, of 51d7d29, was an acceptance with no finding (no R01). Its other remarks at this head:
- C01 (in §5.5, "nonzero for some" does not give an element of order two) — repaired: "`Wh(G)` can have torsion, namely `SK₁(ℤ[G])` (…), and an element of order two there would give a non-product W whose double is a product"; the claim is now what the reason supports.
- N01, N02, N03 — not applied; carried above as N02, N03, N04.
- Question (Milnor's Lemma 6.7 and `SK₁`) — open; carried above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §5.5 "an element of order two there would give a non-product W whose double is a product" | τ ∈ `SK₁(ℤ[G])`, `τ ≠ 0`, `2τ = 0`, n even, `τ̄ = τ` | W: torsion `τ ≠ 0`, not a product (§5.4); double: `τ + τ̄ = 2τ = 0`, dimension `n + 1 ≥ 6`, a product (§5.4) | true |
| same, existence of such τ | `G = C₄ × C₄` | `SK₁(ℤ[C_{pⁿ} × C_{p²}]) ≅ (ℤ/p)^{(n−1)(p−1)}` at `p = n = 2`: `(ℤ/2)¹` (AlperinDennisOliverStein1987 line 1643; line 1366) | the hypothetical is realised (N01) |
| §5.5 "this holds for every τ when `π₁ W` is cyclic" | `ℤ/5`; `C_n` general | `Wh(ℤ/5) ≅ ℤ` (rank 3 − 2 = 1, §1.4); `SK₁(𝒪[C_n]) = 1` for every ring of integers (AlperinDennisOliverStein1987 line 900, Theorem 3.3) | true; no element of order two |
| §5.5 "`Wh(G)` can have torsion, namely `SK₁(ℤ[G])`" | attribution to Alperin–Dennis–Stein I | Part II's introduction calls `SK₁(ℤ[G])` the torsion in the Whitehead group of a finite abelian G and credits Part I with its computation (lines 41–45) | consistent |
| §5.5 Consequence against the changed Check | `L(5, 1) × S²`, `π₁ = ℤ/5` | torsions `k[u]` pairwise distinct; doubles `2k[u] ≠ 0` for `k ≠ 0` | consistent |

The rows for the untouched statements stand as in the previous review, of 51d7d29.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.5 | GeometricTopology §§1.3, 1.5 | yes (main) | yes | gluing along the boundary; tubular neighbourhoods |

- Source locators: 3 places of AlperinDennisOliverStein1987 read (Theorem 3.3; Theorem 5.5, p. 293; the introduction) for the changed Check; Milnor's Lemma 11.4 and Lemma 6.7, Bass–Milnor–Serre 1967 and Alperin–Dennis–Stein I not read (see Not verifiable). Of the seeded sample only §5.5 falls in the changed passage.
- Library declarations: none touched; `Suggested.lean` is unchanged since 8d28d08.
- Cross-roadmap citations: 2 section ids of the changed section resolved on main (table above); its internal citations (§§1.4, 3.2, 5.1–5.4) exist.
- Elaboration of `Suggested.lean`: five `sorry` warnings and nothing else.
- Dependency check: `depcheck: 48 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. Nothing outside the folder changes.
- The pull request's title and description: no sentence is contradicted by this head; the change (the wording of one Check) alters nothing they describe.
- Overlap check: read HilbertCubeManifolds, SurgeryTheory, TopologicalManifolds (open), CerfTheory, HomotopySpheres, MorseNovikov (main) as in the previous reviews; the change adds no object, nothing shared.

Source independence: changed passages only; 1 passage compared with 1 source (AlperinDennisOliverStein1987, introduction and Theorems 3.3, 5.5), none shared; largest share Milnor, *Whitehead torsion*, 19 of 40 locators, not readable this round; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Whitehead torsion and the s-cobordism theorem underlie surgery and the classification of manifolds (Milnor 1966; Kervaire 1965); Bass–Heller–Swan 1964 is the origin of the fundamental theorem of K-theory. The open SurgeryTheory, TopologicalManifolds and PseudoIsotopy roadmaps cite Layers 1–5. Rests on BassHellerSwan1964 as read and on those READMEs.

Scope: mainstream mathematics — headline targets in Bass–Heller–Swan, Publ. Math. IHÉS 22 (1964) (venue read on the Numdam copy by the previous review) and Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966) (read by an earlier review; not opened this round); Kervaire, Comment. Math. Helv. 40 (1965), Chapman, Amer. J. Math. 96 (1974), by citation. No source is the author's own.

## Not verifiable

- Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966): not opened this round (the publisher refused the two previous rounds, and no copy is in the sources cache). Lemma 6.7, p. 375, and Lemma 11.4, p. 401, behind the Check of §5.5 were not read.
- Bass, Milnor and Serre 1967 and Alperin, Dennis and Stein, Invent. Math. 82 (1985): not read at the text; the two facts they are cited for were confirmed from Part II of the latter (Theorem 3.3 and the introduction).
- Chapman 1974 and 1976; Milnor, *Lectures on the h-cobordism theorem*; Cohen; Kervaire 1965: as in the previous reviews (untouched passages).

## Source issues

- none

## For the human reviewers

- Not tested: Milnor's *Whitehead torsion* (19 of 40 locators) could not be opened this round or the last two; Lemma 6.7 and Lemma 11.4 in the Check of §5.5 and Theorem 9.3 in §5.1 are unread.
- Not tested: Milnor's *Lectures on the h-cobordism theorem* (all locators of §§5.2–5.4) has no legal copy that was found.
- Merge order: the README cites four roadmaps that pull request #7209 adds and that are not on main; the description's blocks say so, and this pull request should merge after it.
