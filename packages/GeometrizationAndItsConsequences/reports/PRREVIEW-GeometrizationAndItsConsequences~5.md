# Review of GeometrizationAndItsConsequences (pull request #7213 at 48d91d3)
**Verdict:** needs changes

**Summary.** Changes are still needed: this head changes only the list of downstream consumers (13 lines), and the two findings of the previous review stand as they were. §8.3 still asks for the corollary "CA ⟺ CSA ⟺ all JSJ pieces hyperbolic", which is false for torus bundles with Anosov monodromy, and 45 supplier citations still name six roadmaps that are not on main. There are five small corrections (three carried, two on the new consumer list and the description) and three format notes, all carried; the order of merging with the six suppliers is left for a human.

## R01 (P2) — The deduced corollary "CA ⟺ CSA ⟺ all JSJ pieces hyperbolic" is false for Anosov torus bundles

**Why it matters.** §8.3 (line 1159) still asks an implementer to deduce "Corollary 3.11 (CA ⟺ CSA ⟺ all JSJ pieces hyperbolic, for non-abelian `π₁`)" for every compact orientable irreducible `N` with empty or toroidal boundary. The implication from CA to hyperbolic pieces cannot be proved, because it fails.

**How I know.** Let `N` be a torus bundle over the circle with Anosov monodromy `A`; it is closed, orientable and irreducible, and `π₁(N) = ℤ² ⋊_A ℤ` is non-abelian. For `v ≠ 0` in `ℤ²`, an element `(u, m)` commutes with `v` only if `Aᵐ v = v`, which forces `m = 0`, so the centralizer of `v` is `ℤ²`. For `g = (w, n)` with `n ≠ 0`, the centralizer meets `ℤ²` in the fixed points of `Aⁿ`, which are `0`, so it injects into `ℤ` and is cyclic. Every centralizer of a nontrivial element is abelian: the group is CA. But the JSJ family of `N` is one fibre (the source says so, AschenbrennerFriedlWilton line 640), with complementary piece `T² × (0, 1)`, which is Seifert fibred and not hyperbolic; and the group is not CSA, since its maximal abelian subgroup `ℤ²` is normal. The three conditions read true, false, false. I read the source's statement again at this round (AschenbrennerFriedlWilton line 1308).

**Smallest change.** State the corollary as: for non-abelian `π₁(N)`, all JSJ pieces are hyperbolic if and only if `π₁(N)` is CSA; and these are equivalent to CA unless `N` is a torus bundle with Anosov monodromy, whose group is CA and not CSA. Add the Anosov bundle as a Check of §8.3.

## R02 (P2) — 45 supplier citations name six roadmaps that are not on main, so the needs lines that carry them cannot be scheduled

**Why it matters.** The project schedules work from the `*Needs:*` lines. Read against main, every citation of GeometricTopologyPartII, SeifertFiberedSpaces, ResidualFinitenessAndSubgroupSeparability, SphereSystemsInThreeManifolds, MinimalSurfacesInThreeManifolds and CharacteristicSubmanifoldsOfThreeManifolds names a roadmap that does not exist there (for example line 217, "GeometricTopologyPartII §8.2", and line 319, "SeifertFiberedSpaces §§1.6, 2.1, 2.2, 3.4").

**How I know.** I ran the repository's check of section needs at this head: 45 lines, all of the form "no roadmap has that name", all for these six roadmaps, as at the previous head. None of the six folders is on main; all six are open pull requests that add the roadmap, and the description lists them as merging first. The mathematics is supplied at their heads (the previous review's table); what fails is the schedule at this head.

**Smallest change.** Either of two. Leave the text as it is and merge after the six suppliers, when every one of these citations resolves without an edit. Or, for a supplier that will not merge first, state what is used from it here in a section of its own, with the sentence saying where it belongs, as §1.5 already does for SeifertFiberedSpaces Layer 4.

## C01 — CSA and commutative-transitive groups are defined in FreeGroupsAndLimitGroups §1.7, which §8.3 does not cite

§8.3 defines CA groups in a parenthesis (line 1153) and uses "CSA" (line 1159) without defining it. FreeGroupsAndLimitGroups §1.7 on main defines both notions and proves that CSA implies commutative transitive. Cite that section where the two terms first appear and add it to §8.3's *Needs* line (line 1170).

## C02 — `metadata.toml` lacks the line `core = true`

The file has only `topic = "math.GT"`. The roadmap is in topology, a core area; without the line it is passed over by workers that choose among core roadmaps.

## C03 — The reference list and the text do not match

Cited in the text and absent from the References: Thurston, *Hyperbolic structures on 3-manifolds I*, §7 (§5.3, line 815); Orlik, *Seifert manifolds* (§2.4, lines 421–425); Hopf (§2.3, line 395). Listed in the References and cited nowhere: Agol–Storm–Thurston, and "Theorem 5.5" of Calegari–Freedman–Walker (line 1521). Lemma 3.10 of Aschenbrenner–Friedl–Wilton is a target of §8.3 and is missing from the locators listed with that reference (lines 1517–1518).

## C04 — Four entries of the consumer list name sections that the consumers do not cite, or describe another use

The list is how a reader finds who depends on which section; read against the consumers at their heads, four entries do not match.
- *VirtualFibering* (new, line 1328): it takes from §4.1 only that finite covers of compact orientable irreducible manifolds with toral boundary are irreducible (its §§2.4, 4.3 and its supplier contract), not the decomposition. Say "irreducibility of finite covers (§4.1, Theorem 1.15 for torus-ended manifolds)".
- *TamenessAndTheCoveringTheorem* (changed, line 1325): it cites §§3.5, 4.2, 5.1–5.2 and 8.2 of this roadmap and no §1.3 (the "§1.3" beside §8.2 in its §4.1 route is its own). Drop "(§1.3)" or say that the notion comes with §4.2.
- *PositivityOfUniversalPairings* (changed, line 1322): it cites §3.4 and not §4.1; its contract lists §§3.4, 5.1, 5.2–5.3, 7.4.
- *VirtualPropertiesOfThreeManifoldGroups* (line 1317): it cites no section of this roadmap; its reduction quotes GeometricTopology §8.6 and `TauCeti.GeometrizationConjecture`. It belongs with the roadmaps of the paragraph after the list, which use the statement that §3.4 proves.

## C05 — The description's list of consumers omits VirtualFibering

The description says "Its downstream consumers are VirtualPropertiesOfThreeManifoldGroups (the virtual Haken endpoint), PositivityOfUniversalPairings (the universal pairing endpoint), TopologicalQuantumFieldTheories and TamenessAndTheCoveringTheorem." The head adds VirtualFibering to the README's list. Add it there too (and move VirtualPropertiesOfThreeManifoldGroups if C04 is applied).

## N01 — The last sentence of the module docstring is a note about the pull request

`Suggested.lean` line 41 says that no supplier that is "an open pull request" is imported; the sentence can go.

## N02 — Three *Needs* lines cite a whole layer of another roadmap

"DifferentialGeometry Layer 2" (§7.4), "SeifertFiberedSpaces Layer 2" (§§6.1, 8.3, 8.5) and "FreeGroupsAndLimitGroups Layer 4" (§8.4) are each used for one item; citing the item lets the section be scheduled without the rest of the layer.

## N03 — §1.5 uses the smoothing comparison without listing it

The last step of §1.5 ("homeomorphic, hence (Convention 1) diffeomorphic", line 305) uses GeometricTopology §11.2, which is not on its *Needs* line (line 319).

## Questions for the author

- The theorem numbers cited from Aschenbrenner–Friedl–Wilton are those of arXiv:1205.0202v3, which I read; the References give the EMS book of 2015 first. Does the book keep this numbering? I could not read it (not openly available). If it does not, would the reference say that the numbers are those of the arXiv version?

## Previous findings

- R01 — not repaired: "Corollary 3.11 (CA ⟺ CSA ⟺ all JSJ pieces hyperbolic, for non-abelian `π₁`)" stands unchanged at line 1159; written again as R01.
- R02 — not repaired: the 45 citations of the six roadmaps that are not on main stand unchanged; written again as R02.
- C01, C02, C03, N01, N02, N03 and the question of the previous report: unchanged at this head, written again above.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §8.3 Corollary 3.11 (R01) | Anosov torus bundle `ℤ² ⋊_A ℤ` | CA true (centralizers `ℤ²` or cyclic); JSJ piece `T² × (0,1)` Seifert, not hyperbolic; CSA false (`ℤ²` normal) | false (R01) |
| §4.1, Theorem 1.15 for torus-ended manifolds (cited by the new VirtualFibering entry) | figure-eight exterior, double cover; `S¹ × D²`, cover of degree `n` | cover hyperbolic, irreducible, toral boundary; cover `S¹ × D²`, irreducible | holds; states what VirtualFibering §§2.4, 4.3 use |
| §5.1 doubles (cited by the changed PositivityOfUniversalPairings and Tameness entries) | `S × [0,1]`, genus two; genus-two handlebody | double `S × S¹` Seifert, annuli essential, hypothesis fails; boundary compresses, double `#₂(S² × S¹)` reducible | holds |

The rows for the untouched statements stand as in the previous review, of `2a15f4a`.

- Changed passages: the four changed or added consumer entries read against the consumers at their open heads (PositivityOfUniversalPairings, TamenessAndTheCoveringTheorem, VirtualFibering, and VirtualPropertiesOfThreeManifoldGroups for the entry beside them): every line of each that names this roadmap, and their supplier contracts for it (C04).
- No `*Needs:*` line, statement, section, target or source is added or changed; no file outside the folder is changed.
- Source locators checked against the text this round: AschenbrennerFriedlWilton Corollary 3.11 and the remark after Theorem 1.19 on Sol manifolds (for R01).
- Automatic checks: dependency check against the merge order, `depcheck: 53 roadmaps, 182 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 45 finding(s)`, all `UNRESOLVED … no roadmap has that name` for the six suppliers of R02; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Check of citation signs on needs lines: 0 problems. Text scanners: nothing.
- Elaboration: `lake env lean` of `Suggested.lean` gives 14 `declaration uses sorry` warnings and nothing else; the file is unchanged since `2a15f4a`.
- Overlap check: read CharacteristicSubmanifoldsOfThreeManifolds, ScalarCurvatureAndHyperbolicVolume, SeifertFiberedSpaces, HyperbolizationOfHakenManifolds, PositivityOfUniversalPairings, GraphManifolds, SingularRicciFlows, GeometricTopology at the previous review; the change adds no object, and no open pull request changes this roadmap or drops an id it cites. Owners as in the previous report.

No section that the change adds or changes cites another roadmap, so there is no table of supplier citations for this round; the previous review's table stands.

Source independence: changed passages only: 4 list entries compared with 0 sources (they cite none), none shared; largest share Aschenbrenner–Friedl–Wilton, 30 of about 90 source mentions; contents not compared again (no layer added, removed or reordered).

Research link: Layers 3–4 prove Perelman's geometrization (Perelman 2003; Kleiner–Lott 2008, 2014; Morgan–Tian 2007), which Agol's virtual Haken theorem uses; Calegari–Freedman–Walker (2010) use the acylindrical hyperbolization of §§5.2–5.3 (their Remark 5.2) and residual finiteness. Rests on the README and on Calegari–Freedman–Walker §5, which I read.

Scope: mainstream mathematics — geometrization and its consequences: Kleiner–Lott, Geom. Topol. 12 (2008); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Morgan–Tian, Clay Math. Monogr. 3 (2007); Aschenbrenner–Friedl–Wilton, EMS (2015). Venues as the arXiv records and the texts give them; no cited author matches the pull request's author.

## Not verifiable

- Laudenbach, Astérisque 12 (1974); Thurston 1982; Scott 1973 and 1983; Orlik; Hempel 1976 and 1987; Jaco–Shalen; Hamilton 2001; Long–Niblo 1991: not read, as at the previous review; no changed passage cites them.
- Aschenbrenner–Friedl–Wilton, EMS edition (2015): not openly available; Corollary 3.11 was read in arXiv:1205.0202v3 only.

## Source issues

- **Error** in AschenbrennerFriedlWilton at Corollary 3.11, p. 31 (arXiv:1205.0202v3): the source says that for non-abelian π₁ the conditions "every JSJ component hyperbolic", CA and CSA are equivalent; it should exclude torus bundles with Anosov monodromy from the equivalence with CA, whose groups are CA with a Seifert JSJ piece; affects a stated result.

## For the human reviewers

- Merge order: the README cites six roadmaps that are open pull requests (#3784, #7149, #7158, #7164, #7165, #7202, all by the same author); 45 citations resolve only after they merge (R02). Whether to hold this pull request for them is yours to decide.
