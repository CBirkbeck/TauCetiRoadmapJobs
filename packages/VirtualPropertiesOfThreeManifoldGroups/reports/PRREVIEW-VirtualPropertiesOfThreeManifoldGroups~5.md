# Review of VirtualPropertiesOfThreeManifoldGroups (pull request #7251 at e57a7f9)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous round is repaired, since the properness step of §7.1 now says that the closed-surface walls act properly only together with cusped walls, and no new finding arises from the 52 changed lines. The four small corrections of that round are repaired as well. There are two small corrections and one format note, none blocking: the locator for the agreement of the two notions of relative quasiconvexity in 0.3 should be MMP, Corollary A.11 and not Theorem A.10, and the locator for finite generation of lattices in 0.6 states the fact without a proof. One point is left for a human to decide.

## Deferred findings

- D02 — stands
- D03 — stands

## C01 — The agreement of AGM09's relative quasiconvexity with that of 0.2 is MMP, Corollary A.11; Theorem A.10 compares a different pair of definitions

The second item of 0.3 (line 250) says that AGM09's relative quasiconvexity "agrees with that of 0.2 for finitely generated `H` (MMP, Theorem A.10)". The definition of 0.2 is Osin's, by geodesics of the relative Cayley graph (MMP, Definition 3.4). Theorem A.10 states that, for finitely generated `H`, AGM09's definition agrees with a definition by geodesics of the cusped space, which is Hruska's and not the one 0.2 gives (MMP line 776); the agreement with Definition 3.4 is Corollary A.11, obtained from A.10 and Hruska's equivalence (MMP lines 911–917), and it is the corollary that MMP's own Remark 4.5 cites for this purpose. A reader who opens A.10 finds a statement about a definition the roadmap never introduces. Writing "MMP, Corollary A.11" settles it.

## C02 — The locator for "a Kleinian group of finite covolume is finitely generated" in 0.6 states the fact and gives no proof

The lattices item of 0.6 (lines 403–404) now rests the bound on finite subgroups on finite generation, cited as "DK18, §12.2". That section does assert that every lattice in a linear semisimple Lie group is finitely generated, but as a remark: it calls the fact non-trivial, proves it nowhere, and continues with Gelander's rank bound (DK18 lines 20631–20637). The statement is true and the derivation in 0.6 is no longer circular; what an implementer lacks is a route. It would help to name one, for instance the source DK18 has in mind, or the argument for `ℍ³` that the roadmap's own suppliers support.

## N01 — Three lines of the README run past the width of the rest

The reflowed passages left one overlong line each in 0.2 (line 190), 0.6 (line 409) and §7.1 (line 1252).

## Previous findings

- R01 — repaired: "It gives finitely many closed-surface walls which, together with cusped walls among the `2m`, act properly; taking all `2m` cusped walls keeps the action proper, since the number of walls separating `1` from `g` only grows".
- C01 — repaired: §2.4 reads "This section belongs to RelativelyHyperbolicGroupsAndDehnFilling Layer 12 (relative cubulation), whose §12.1 states it"; the Scope section says "whose §§12.1 and 12.3 state them", which that roadmap's head confirms.
- C02 — repaired: 0.2 reads "in the family form of CoarseGeometryOfGroupsDictionary §6.2, taken in its graph form".
- C03 — repaired: 0.3 now gives the map from AGM09, Lemma 3.1 and the quasiconvex image from the agreement of definitions for finitely generated `H`; the locator for that agreement is C01 of this report.
- C04 — repaired: 0.6 derives the bound from finite generation and Selberg's lemma (0.1), "each injecting into the quotient by a torsion-free normal subgroup of finite index", and its `*Needs:*` line lists 0.1; see C02 on the locator.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 relative hyperbolicity, graph form | `ℤ²` relative to `(ℤ²)`; finite `G`, `P = ∅` | graph form: one-vertex graph, infinite stabiliser, holds; dynamical form: fails for `{G}` and for finite `G` | graph form is the one the Checks of §§2.3, 2.5 use | none |
| 0.3 Lipschitz map with quasiconvex image | `H = ⟨a²⟩ ≤ F(a,b)` relative to `(⟨a⟩)`; `H` not finitely generated | horoball on `⟨a²⟩` maps 2-Lipschitz into the horoball on `⟨a⟩`, image quasiconvex; no cusped space of `H` on a finite generating set | true with "finitely generated"; MMP A.10 is (QC-H) ⇔ (QC-AGM), A.11 is Definition 3.4 ⇔ AGM | C01 |
| 0.6 lattices are geometrically finite | `PSL(2, ℤ[i])`; finite `F ≤ Γ`, torsion-free normal `Γ₀` of index `n` | `F ∩ Γ₀ = 1`, so `|F| ≤ n`; infinite free product of `ℤ/k` has unbounded torsion and is not finitely generated, infinite covolume | bound holds once `Γ` is finitely generated; no cycle with the later "geometrically finite ⇒ finitely generated" | C02 |
| 2.4 pointer to the open supplier | RelativelyHyperbolicGroupsAndDehnFilling §12.1 at its head | defines `U*(Y)`, `C*(Y)`; states `X = GK ∪ ⋃ g C*(P_i)` with the isolation clause, for finitely generated relatively quasiconvex `H_i` | same statement as §2.4 | none |
| Scope: §2.5 and the supplier's §12.3 | `P = ∅`; `ℤ²` relative to `(ℤ²)` | §12.3 has the same separation and peripheral hypotheses and concludes "finitely many such walls give a proper action" | same statement as §2.5 | none |
| 7.1 properness step | walls of `H_{α,i}` alone, `p = αⁿ ∈ P_i`; walls of `H_{α,i}` and `H_{β,i}`; a superset of a proper family | one slope: separating walls bounded along `αⁿ`; two slopes: count tends to infinity on `P_i`; count of separating walls is monotone in the family | sentence true as rewritten | none |

The rows for the untouched statements stand as in the previous review, of `8b5cc7e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | CoarseGeometryOfGroupsDictionary §6.2 | main | yes | graph form, family form and their difference on elementary pairs are all stated there |
| 0.3 | CoarseGeometryOfGroupsDictionary §3.1 | main | yes | §3.1 defines `δ`-hyperbolic spaces (Gromov-product and Rips forms), which the uniform `δ′`-hyperbolicity of the filled cusped spaces and the hyperbolicity of `G(N)` use; the citation is unchanged by the diff |
| 0.6 | KleinianGroups §§1.1, 1.3; GeometricTopology §§7.1, 7.3, 7.3.1; CoarseGeometryOfGroupsDictionary §§2.2, 3.2, 4.1–4.3, 5.1–5.4, 6.2 | main | yes | unchanged by the diff; the added need is this roadmap's own 0.1 |
| 2.4, Scope | RelativelyHyperbolicGroupsAndDehnFilling §§12.1, 12.3 | open head | yes | named as the owner of the subject, not on a `*Needs:*` line |

Overlap check: read RelativelyHyperbolicGroupsAndDehnFilling (§§12.1, 12.3) at its open head and CoarseGeometryOfGroupsDictionary (§6.2) on main this round; GeometricallyFiniteKleinianGroups, SurfaceSubgroupsOfHyperbolicThreeManifolds, ResidualFinitenessAndSubgroupSeparability, RightAngledArtinGroupsAndSpecialCubeComplexes, GeometricTopology and GraphManifolds as in the previous review. HW14, Theorem 7.10 (1) and the relative boundary criterion are owned by RelativelyHyperbolicGroupsAndDehnFilling §§12.1 and 12.3 and stated here with that ownership named; geometrically finite ⇒ relatively quasiconvex is shared with SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7 (D02). Nothing is shared with a roadmap on main.

Dependency check output: `depcheck: 55 roadmaps, 189 edges, 0 problem(s)`.

Section check output: `sections: 0 finding(s)`.

- Source locators checked against the text this round: MMP, Appendix A (opening), Theorem A.10, Corollary A.11, Remark 4.5, Theorem 4.4 (MMP lines 474–483, 619–636, 776–777, 911–917); DK18, §12.1 standing hypotheses and §12.2, Lemma 12.4 and Theorem 12.5 (DK18 lines 20568–20642). Kapovich–Liu, Theorem 1.4 (4) and AGM09, Lemma 3.1 stand as read in the previous round.
- Cross-roadmap citations resolved: CoarseGeometryOfGroupsDictionary §6.2 on main (its three forms and its last Check); RelativelyHyperbolicGroupsAndDehnFilling §§12.1 and 12.3 at its open head, read in full.
- The seeded sample falls in the changed passages at 0.2, 0.6 and 7.1; each has a row above.
- Automatic checks: every check of the worker passed at this head; nothing changed outside the folder; the diff touches `README.md` only.
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and nothing else; the file is unchanged since `8b5cc7e`.
- Pull request text: read against this head; the description's account of Layer 0 and of §§2.4 and 2.5 agrees with it, and the change adds no section, target, source or supplier.
- Copying: the six changed passages compared with MMP, DK18 and the supplier's §§12.1 and 12.3; nothing shared beyond what the statements force.

Source independence: changed passages only; 6 passages compared with 2 sources and one open roadmap, none shared; largest share HW14, 30 of about 170 locators, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 3–4 prove Agol's Theorems 9.1 and 9.2 (Agol 2013); Layers 5–6 prove Manning–Martínez-Pedroza 2010, Proposition 5.3 unconditionally and Agol's Corollary 9.4; Layer 7 proves Groves–Manning 2021, Theorem A and Corollary B; Layer 8 answers Thurston's 1982 Questions 15–18 as in Aschenbrenner–Friedl–Wilton, Corollary 5.5. Rests on the README and the sources read.

Scope: mainstream mathematics — headline targets are in Agol, Doc. Math. 18 (2013); Groves–Manning, Amer. J. Math. 143 (2021); Manning–Martínez-Pedroza, Pacific J. Math. 244 (2010); Cooper–Futer, Geom. Topol. 23 (2019); Hruska, Algebr. Geom. Topol. 10 (2010). Venues confirmed through Crossref in the earlier rounds. No cited author matches the pull request's author.

## Not verifiable

- Kapovich–Liu, Theorem 1.4 (4), and AGM09, Lemma 3.1: not opened again this round; the changed sentences were checked against the previous round's reading of them.
- The primary source for finite generation of lattices that DK18, §12.2 alludes to: DK18 names none at that place, and none was read.
- The items of the previous review's list (Haglund–Wise, Scott, Bowditch, Beardon–Maskit, Yaman, Minasyan, Haglund, Morgan, Mal'cev, Wise, Morgan–Tian, Bing, Moise, Chesebro–DeBlois–Wilton, Burns, Romanovskii, Hatcher) stand as there; the change touches none of them.

## Source issues

- none

## For the human reviewers

- Layer 0 and §§2.4–2.5 state, in this folder, material whose owners are twelve roadmaps that are still open pull requests (eleven by the same author). Once those are on main, these sections duplicate them; whether this roadmap merges first is a decision about the order of merging.
