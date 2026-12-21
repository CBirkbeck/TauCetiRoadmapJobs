# Review of QuasiIsometries (pull request #6800 at d4a2c11)
**Verdict:** needs changes

**Summary.** Changes are still needed, for the one reason of the previous review, which this head does not address: CoarseGeometryOfGroupsDictionary, on main, owns the objects of §§1.1–1.5, 2.3, 3.1–3.3, the Lipschitz property of §3.4, §4.1 and §5.1, and this README still claims them under *Owned here* without citing it. The 40 changed lines are correct: the previous small correction and three of its four format notes are repaired, the seven new locators into Cornulier–de la Harpe were read at the text, and no statement changed. There are one small correction and two format notes, none blocking. Three questions are left for a human, the first being whether the two roadmaps may both keep these objects.

## R01 (P2) — §§1.1–1.5, 2.3, 3.1–3.3, part of 3.4, 4.1 and 5.1 state objects that CoarseGeometryOfGroupsDictionary on main owns, and the README claims them without citing it

Two roadmaps would each have the library build quasi-isometries, the word metric space and metrically proper actions, in different conventions, and consumers already split: AsymptoticDimension on main cites sections of this roadmap for what the Dictionary's consumers take from its §§1.2 and 1.4. A roadmap on main is earlier than an open one, so the citation goes from here to there.

How I know, at this head and with the Dictionary as it stands on main. This README does not name that roadmap anywhere; *Scope and ownership* still opens "**Owned here.** Coarse Lipschitz and anti-Lipschitz maps, finite distance of maps, quasi-isometric embeddings, quasi-isometries, quasi-inverses …" (line 708). The Dictionary's *Scope and ownership* says of these same sections "Those objects are owned here" and maps them: §§1.1–1.5 here are its §§1.1–1.2, §2.3 its §1.3, §§3.1–3.3, the Lipschitz property of §3.4 and §5.1 its §1.4, §4.1 its §§2.1–2.2; it sends the Švarc–Milnor lemma to §§4.3–4.4 here. Both `Suggested.lean` files state `dist_cayleySimpleGraph` and the change of generators, and each defines its own pair of action predicates (`IsMetricallyProperSMul`, `IsCoboundedSMul` here; `IsMetricallyProperAction`, `IsCoboundedAction` there). The merge order places the Dictionary before this roadmap, so the citation creates no upward edge.

The smallest change keeps every section id, since roadmaps on main and open ones cite them. In each of those sections cite the Dictionary's section for the definition and the facts it states, say in one clause how the form here differs (constants in `ℝ≥0` with no bound `L ≥ 1`; quasi-dense range instead of a coarse inverse), and keep as targets only what it does not state: the coarse anti-Lipschitz half and the constants of §1.1, completions, products and `EuclideanSpace` in §§1.4–1.5, the criterion for quasi-geodesic spaces in §2.3, words and walks in §3.2, the fibre formula of §3.4. Add the Dictionary to those `*Needs:*` lines, replace the corresponding clauses of *Owned here* by a bullet "Left to CoarseGeometryOfGroupsDictionary", and list its sections under *From other roadmaps*. In `Suggested.lean`, drop `dist_cayleySimpleGraph`, `wordLength_le_mul_wordLength` and `exists_wordLength_le_mul_wordLength`, which the Dictionary's file states; the definitions a headline needs stay. What remains this roadmap's own is §1.6, §§2.1–2.2, §§4.2–4.4 and §§5.2–5.4. The description still says the choice "is for the author to decide"; if the intended answer is that the Dictionary should give way, that is a change to a roadmap on main and a maintainer's decision (last section), and until it is made the text on main stands.

## C01 — Theorem 4.C.5(1) of Cornulier–de la Harpe does not by itself state the lemma of §4.3

The new locator at the end of the proof sketch of §4.3 (line 555), "cornulierHarpe16, Theorem 4.C.5(1), for locally compact groups", sends a reader to a statement about another metric. That theorem takes a geometric action on a nonempty pseudo-metric space, pulls the distance of the orbit back to `G` and says that the orbit map from `G` with that pulled-back pseudo-metric is a quasi-isometry, and that `G` is compactly generated when the space is coarsely connected; the word metric does not occur in it. The form of §4.3, with the word metric as source, follows only after comparing the word metric of a compact generating set with that pseudo-metric, which the same source does with Proposition 3.B.9(2) (a metric coarse equivalence between large-scale geodesic spaces is a quasi-isometry; the proof of Proposition 4.B.8 gives the coarse equivalence). Write "Theorem 4.C.5(1) with Proposition 3.B.9(2)", or say that the theorem gives the lemma for the pulled-back pseudo-metric.

## N01 — The criterion of §2.1 assumes less than Proposition 3.B.9(1)

The source assumes an upper control at every scale ("coarsely Lipschitz"); §2.1 assumes the bound `K` at the one scale `r`. The statement here is the stronger one and is true (table); "compare" before the locator, or a clause saying so, would tell the reader the hypotheses differ.

## N02 — Five sections still carry no source locator

§§2.2, 3.4, 4.2, 5.1 and 5.3 cite nothing; the other four of the previous note now do.

## Previous findings

- R01 — not repaired: the README names CoarseGeometryOfGroupsDictionary nowhere; *Scope and ownership* still opens "**Owned here.** Coarse Lipschitz and anti-Lipschitz maps, finite distance of maps, quasi-isometric embeddings, quasi-isometries, quasi-inverses …". Raised again as R01.
- C01 — repaired: "**HopfRinow**, a completed roadmap, defines length spaces and geodesic spaces in its Layer 4; Tau Ceti has them". HopfRinow's Layer 4 has the metric length-space and geodesic-space items.
- N01 — repaired: the References describe "Two Mathlib pull requests" by the file one adds and what the other proves, without numbers.
- N02 — partly repaired: §§1.1, 1.2, 2.1, 3.1, 4.1 and 4.3 gained locators; five sections have none (N02 above); one new locator is C01.
- N03 — not taken up (it was an option, not a defect); not raised again.
- N04 — repaired: "such as `Multiplicative ℚ`, it is false of the group and itself".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.2 finite distance, against Definition 3.A.3 | `x ↦ x + 1`, `x ↦ 2x` on `ℝ` | `sup |x + 1 − x| = 1`; `sup |2x − x| = ∞`; source: sup of distances finite | same notion | none |
| §1.1 two definitions, against Definition 3.A.8 | source's `d' ≥ c₋d − c'₋` | rearranged: `d ≤ c₋⁻¹ d' + c₋⁻¹ c'₋`, so `(L, C) = (c₋⁻¹, c₋⁻¹ c'₋)` | same notions | R01 |
| §2.1 coarse Lipschitz criterion, against Proposition 3.B.9(1) | walk of `n ≤ Ld + C` steps of size `≤ r`; source's control `Φ₊` | `d(fx, fx') ≤ Kn ≤ KLd + KC`; source's hypothesis gives `K = Φ₊(r)` | true; hypothesis here weaker | N01 |
| §2.1 invariance, against Proposition 3.B.7(5) | image chain under `(c, b)`-quasi-isometry, `D`-dense | steps `≤ cr + b`, two end steps `≤ D`, length `n + 2 ≤ L(c d' + cb + 2cD) + C + 2`-type bound | true; source item (5) is large-scale geodesicity | none |
| §3.1 word metric, against Definition 4.B.2 | `ℤ` with `(2, 3)` | `dist 0 1 = 2` (`3 − 2`), source uses `S ∪ S⁻¹`, as `wordLength` does | same metric | R01 |
| §4.1 two classes, against Definition 4.C.1 | discrete `G`; `ℤ` on `ℝ` | relatively compact = finite; `{n : |n| ≤ R}` finite; `F = [0,1]` of finite diameter | same notions | R01 |
| §4.3 Milnor–Schwarz, against Theorem 4.C.5(1) | `ℤ` on `ℝ`, `x₀ = 0` | pulled-back `d_G(m, n) = |m − n|`, orbit map isometric; word metric of `(2,3)` differs from it by factor `≤ 3` | lemma true; locator covers `d_G` only | C01 |
| §5.1 Check | `Multiplicative ℚ` | finite family `p₁/q₁, …, p_k/q_k` generates a subgroup of `(1/q)ℤ`, `q = lcm`; `1/(2q)` outside; no `Generators _ (Fin k)`, the existential is empty | true | none |

The rows of the previous review for the untouched statements stand as in that review, of `59a3a31`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary, *Neighbours* (prose, no `*Needs:*` line changed) | HopfRinow Layer 4 | yes, completed roadmap on main | yes: metric length-space and geodesic-space items | §2.2 cites the Tau Ceti declarations themselves |

- Source locators checked against the text: 7, all in the arXiv v4 of Cornulier–de la Harpe (Definition 3.A.3, cornulierHarpe16 lines 2328–2341; Definition 3.A.8, 2407–2419; Proposition 3.B.7, 2899–2909; Proposition 3.B.9, 2953–2958; Definition 4.B.2, 4140–4147; Definition 4.C.1, 4485–4503; Theorem 4.C.5, 4599–4616); Proposition 4.B.8 read for C01.
- Library declarations opened at the pin: none new; no Lean statement changed.
- Cross-roadmap citations resolved: HopfRinow Layer 4 (completed, on main); CoarseGeometryOfGroupsDictionary *Scope and ownership* and `Suggested.lean` on main read again for R01.
- Dependency check: `depcheck: 62 roadmaps, 219 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder.
- Elaboration of `Suggested.lean`: 21 `sorry` warnings, nothing else.
- Pull request text: read against this head; no sentence is contradicted by the change, and it still states the unresolved overlap.

Overlap check: read CoarseGeometryOfGroupsDictionary and AsymptoticDimension (main); the open HyperbolicGroups, EndsOfGroups, GrowthOfGroups, DehnFunctions, GromovHyperbolicGroups and LamplighterGroups stand as read in the previous review, the change touching nothing they share. Quasi-isometries, quasi-geodesics, word metrics, the Cayley distance, change of generators, metrically proper and cobounded actions: owner CoarseGeometryOfGroupsDictionary (R01). Coarsely geodesic spaces, the Švarc–Milnor lemma and its consequences: owner this roadmap.

Source independence: changed passages only; 7 passages compared with 1 source (cornulierHarpe16), none shared (at most 3 consecutive words, the source's own terms); largest share clayMargalit17, 13 of 36 locators, whose text could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the Švarc–Milnor lemma (Švarc 1955; Milnor 1968) is the entry point of quasi-isometry invariants of groups; the README names Dehn functions, hyperbolicity, ends, growth and asymptotic dimension as consumers, and AsymptoticDimension on main cites it. Rests on the README and on main.

Scope: mainstream mathematics — geometric group theory; headline targets in Clay–Margalit (eds.), Princeton University Press 2017, Bridson–Haefliger and Löh, Springer 1999 and 2017 (Springer DOI prefix), Cornulier–de la Harpe, EMS 2016 (arXiv text read, Theorem 4.C.5), Milnor, J. Differential Geom. 2 (1968) (Project Euclid record). No cited manuscript is the pull request author's.

## Not verifiable

- That the numbering of arXiv:1403.3796v4 agrees with the EMS printing of Cornulier–de la Harpe: the printed book was not read; the README says which numbering it cites.
- clayMargalit17, bridsonHaefliger99, loeh17, milnor68, svarc55: as in the previous review, no legal copy read; none of their locators changed.

Automatic checks set aside as false positives: of nine names in code font reported as claimed declarations of this roadmap, six are Mathlib or Tau Ceti declarations cited on `*Needs:*` lines (the word-length lemmas, the finite-generation criterion, Schreier's index formula), and three are marked in the text as proposed names where they are introduced.

## Source issues

- none

## For the human reviewers

- The description says the overlap with CoarseGeometryOfGroupsDictionary (main) is "not resolved" and the author's to decide. R01 applies the rule that the open roadmap cites the one on main; whether both may keep these objects is a maintainer's call.
- Two open pull requests state the Švarc–Milnor lemma for coarsely geodesic spaces with its consequences: this one (§§2.1, 4.2–4.4, 5.2–5.4) and GromovHyperbolicGroups (#7168, its §§1.1, 1.2, 1.4), which says it restates this roadmap's.
- The README (Conventions, *Names*; References) takes names from D. Kaysin's `lean-coarse-geometry` and two open Mathlib pull requests; I did not open that repository or its licence. The Clay–Margalit volume, the most cited source, could not be read: wording and arrangement are untested against it.
