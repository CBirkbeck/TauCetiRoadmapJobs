# Review of GeometricTopology (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `992c940`. The change rewrites one bullet of *Downstream consumers*; I checked each of its claims against LinkDiagrams and KhovanovHomology at this head, recomputed the orientation convention it cites from 6.5, and reran the dependency check, the section check and the elaboration. The roadmap is accepted with no finding and two small corrections, none blocking: the bullet no longer records that KhovanovHomology consumes Layer 1.3's gluing (raised by the previous review, and this head is the one it read, so it stands), and one remark on untouched text. Nothing is left for a human to decide.

## C01 — The rewritten bullet no longer records that KhovanovHomology consumes Layer 1.3's gluing along the boundary

The change moves the Layer 1 sentence of the bullet (line 10483) from KhovanovHomology to LinkDiagrams, so a reader of *Downstream consumers* concludes that KhovanovHomology uses only Layer 4. At this head it still uses Layer 1:
- the *Needs:* line of KhovanovHomology §7.6 cites "GeometricTopology Layer 1", and its route builds the cell model "using the movie normal forms and GeometricTopology's Layer 1 gluing";
- its `### From TauCetiRoadmap.GeometricTopology` contract lists "Layer 1 (§1.3: gluing along the boundary) … consumed in §7.6".

What moved to LinkDiagrams is the collars and tubular neighbourhoods (its §§3.1–3.2); the gluing of §7.6 stayed. One sentence after the LinkDiagrams sentence would restore the record: "KhovanovHomology also consumes Layer 1.3's gluing along the boundary, for the movie-handle cell model of its §7.6."

## C02 — Untouched text: the Kirby–Siebenmann bullet of *Scope and ownership* (`TauCetiRoadmap/GeometricTopology/README.md`, line 10840) still names FourManifolds' contract `gap:tangent-microbundle-stable-classifier`

This text is `main`'s and the change does not affect it. In a separate pull request: either state the stable classification of tangent microbundles here as a new section and cite it, or describe the missing statement in words and name the roadmap that would own it, without the token.

## Verified sound

Previous review (same head): it had no finding; its C01 and C02 are not repaired, since the head has not moved, and are carried above.

Adversarial table:

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Changed bullet: LinkDiagrams' `∂Σ = −L₀ ⊔ L₁`, related by 6.5 to its own convention | cylinder `L × [0, 1]` oriented `(v_L, ∂_t)`, outward normal first | `t = 1`: `(∂_t, v)` positive iff `v = −v_L`; `t = 0`: `(−∂_t, v)` positive iff `v = v_L`. So `L×{0} ∪ −L×{1}`; `−Σ` gives `−L₀ ⊔ L₁` | agrees with 6.5 (lines 7610–7615) and LinkDiagrams §3.1 | none |
| Changed bullet: LinkDiagrams consumes Layer 1's collars, gluing, tubular neighbourhoods | its *Needs:* lines and contract | §3.1: "Layer 1 (collars and gluing along the boundary)"; §§2.1, 3.2: tubular neighbourhoods; contract: §§1.1, 1.3, 1.5 | holds | none |
| Changed bullet: LinkDiagrams and KhovanovHomology consume Layer 4's presentations and comparisons | *Needs:* lines and contracts of both | LinkDiagrams §§2.1, 2.6, 2.9 → Layer 4 (§§4.2, 4.2.3 in its contract); KhovanovHomology §§5.6, 6.4, 6.5 → §§4.2, 4.2.3, 4.5, 4.8.1 | holds for both | none |
| Changed bullet: LinkDiagrams builds its own collared, component-labelled link cobordisms | LinkDiagrams §3.1 | labelled `SmoothLinkEmbedding` families, product collars, boundary parametrizations; plain carrier compared through Layer 1 gluing | holds | none |
| Sentence the change drops: KhovanovHomology's use of Layer 1 | KhovanovHomology §7.6 *Needs:* and contract | head: "GeometricTopology Layer 1"; "§1.3 … consumed in §7.6"; this bullet: nothing | omission | C01 |
| 6.5's own Check (cited by the bullet): with `∂Σ = L₀ ⊔ L₁` the cylinder is no cobordism `L → L` | both orientations of the cylinder | boundaries `L ⊔ −L` and `−L ⊔ L`, never `L ⊔ L` | consistent | none |
| Direction of supply | dependency check, section check | `depcheck: 52 roadmaps, 189 edges, 0 problem(s)`; `sections: 0 finding(s) against 992c940595bd`; LinkDiagrams named only as a consumer | no UPWARD, CYCLE, UNRESOLVED or HELD | none |

Consumers named by the changed bullet (it has no *Needs:* clause; each claim is checked against the consumer's own citations):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (line 10481) | LinkDiagrams, consumer of Layer 4 | yes | yes: §§2.1, 2.6, 2.7, 2.9 | added by this pull request |
| Downstream consumers (line 10483) | LinkDiagrams, consumer of Layer 1 | yes | yes: §§1.1, 1.3, 1.5, used in §§2.1, 2.4–2.5, 3.1–3.2 | — |
| Downstream consumers (line 10484) | LinkDiagrams §3.1, boundary convention | yes | yes: `∂Σ = −L₀ ⊔ L₁`, outward normal first | agrees with 6.5 |
| Downstream consumers (line 10481) | KhovanovHomology, consumer of Layer 4 | yes | yes: §§4.2, 4.2.3, 4.5, 4.8.1 | also §1.3 (C01) |

- Source locators: 0 re-read; none of the 15 seeded targets lies in or is affected by the changed lines, and the change adds no locator.
- Cross-roadmap citations resolved: LinkDiagrams' 10 citations of this roadmap and its contract; KhovanovHomology's 9 and its contract. This README cites no section of KhovanovHomology, so no moved section breaks a citation here; lines 7443 and 10822 name it without a section and stay true.
- Record: the head differs from the merge base in 3 lines of *Downstream consumers*; no layer, heading or item is removed, renumbered or retitled; `Suggested.lean` is unchanged.
- Pull request's text: its sentence on this folder ("The lists of consumers in DifferentialGeometry and GeometricTopology now name LinkDiagrams where they named KhovanovHomology") agrees with the head; the four other open pull requests that change this folder have a stated order (whichever merges second is rebased).
- Automatic checks: all passed; the one inherited gap is C02.
- Elaboration: `Suggested.lean` elaborates with 38 warnings, all `declaration uses sorry`, and no error.

Overlap check: read GeometricTopologyPartII, DehnSurgeryIntersectionGraphs, TanglesLongKnotsAndSatellites, SurfacesInFourManifolds, GraphManifolds, TeichmullerGeometry against the object the change touches. Plain link cobordisms and concordance are GeometricTopology 6.5's; the collared, component-labelled link cobordisms are LinkDiagrams §3.1's (moved from KhovanovHomology §7.1), and each says so; nothing else shared.

Source independence: changed passages only; 1 passage (the bullet, 3 lines) compared with 0 sources: it carries no locator and paraphrases none. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the headline targets include the Kneser–Milnor prime decomposition (Milnor 1962), Mostow rigidity, Moise's triangulation theorem, Reidemeister's and Markov's theorems, on which KhovanovHomology and CombinatorialHeegaardFloer build their link invariants; this rests on the README's overview and *Downstream consumers*.

Scope: mainstream mathematics — the change adds no section, target or source and only renames a consumer. The roadmap's headline sources include Milnor, Amer. J. Math. 84 (1962), and Piccirillo, Ann. of Math. 191 (2020); I verified both venues through Crossref records.

## Not verifiable

- The locators of 1.3 and 6.5 (Hirsch; Milnor's h-cobordism lectures; Gompf–Stipsicz): settled as uncertified or not cached; both sections are untouched and only cited by the changed text.

## Source issues

- none

## For the human reviewers

- none
