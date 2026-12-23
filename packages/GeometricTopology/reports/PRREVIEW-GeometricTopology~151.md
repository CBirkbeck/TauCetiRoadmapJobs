# Review of GeometricTopology (pull request #7229 at 5df2edb)
**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `16a3d48`, with the pull request's title and description read against this head. The added sentence of *Downstream consumers* repairs the previous review's C01 and is true of KhovanovHomology §7.6 at this head; the title and every sentence of the description about this folder agree with the head. The roadmap is accepted with no finding and one small correction, not blocking, on untouched text (the gap token of the Kirby–Siebenmann scope bullet, carried from the previous review). Nothing is left for a human to decide.

## C01 — Untouched text: the Kirby–Siebenmann bullet of *Scope and ownership* (`TauCetiRoadmap/GeometricTopology/README.md`, line 10842) still names FourManifolds' contract `gap:tangent-microbundle-stable-classifier`

This text is `main`'s and the change does not affect it; a reader meets a token that names a statement no roadmap states. In a separate pull request: either state the stable classification of tangent microbundles here as a new section and cite it, or describe the missing statement in words and name the roadmap that would own it, without the token.

## Previous findings

The previous report had no finding (no R item); its two small corrections:

- C01 (KhovanovHomology's use of Layer 1.3 dropped from the bullet) — repaired: "KhovanovHomology also consumes Layer 1.3's gluing along the boundary, for the movie-handle cell model of its §7.6." (lines 10486–10487).
- C02 (gap token in the Kirby–Siebenmann scope bullet) — not repaired: untouched text, written again as C01 above.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Added sentence: KhovanovHomology consumes Layer 1.3's gluing for the movie-handle cell model of its §7.6 | KhovanovHomology §7.6 statement, its *Needs:* line, its GeometricTopology contract; this README's heading 1.3 | §7.6: cell model of 0-, 1-, 2-handles "using … GeometricTopology's Layer 1 gluing"; *Needs:* "GeometricTopology Layer 1"; contract "§1.3: gluing along the boundary … consumed in §7.6"; heading "1.3 Gluing along the boundary and handle attachment" | holds | none |
| Neighbouring sentence the addition follows: LinkDiagrams' `∂Σ = −L₀ ⊔ L₁`, related by 6.5 | cylinder `L × [0,1]` oriented `(v_L, ∂_t)`, outward normal first | `t = 1`: `(∂_t, v)` positive iff `v = −v_L`; `t = 0`: `(−∂_t, v)` positive iff `v = v_L`; so `∂ = L×{0} ⊔ −L×{1}`, and `−Σ` gives `−L₀ ⊔ L₁` | agrees with 6.5 and LinkDiagrams §3.1 | none |
| Bullet as a whole after the addition: which roadmap uses which part of Layer 1 | contracts of LinkDiagrams and KhovanovHomology at this head | LinkDiagrams: Layer 1 collars, gluing, tubes (its §§2.1, 2.4–2.5, 3.1–3.2); KhovanovHomology: §1.3 only (its §7.6); both: Layer 4 | the two sentences do not contradict each other | none |
| Direction of supply | dependency check, section check | `depcheck: 85 roadmaps, 347 edges, 0 problem(s)`; `sections: 0 finding(s) against 992c940595bd` | no UPWARD, CYCLE, UNRESOLVED or HELD line | none |

The rows for untouched statements stand as in the previous review, of `16a3d48`.

Consumers named by the changed passage (it has no *Needs:* clause; the claim is checked against the consumer's own citations):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (lines 10486–10487) | KhovanovHomology §7.6, consumer of §1.3 | yes | yes: §7.6 builds the movie-handle cell model with Layer 1 gluing; its contract names §1.3 | KhovanovHomology is a consumer, not a supplier |

- Source locators: 0 re-read; none of the 15 seeded targets lies in or is affected by the changed lines, and the change adds no locator.
- Cross-roadmap citations resolved: 1 (KhovanovHomology §7.6, at this head, with its *Needs:* line and its `### From TauCetiRoadmap.GeometricTopology` contract).
- Record: the head differs from the merge base in 8 lines of one bullet of *Downstream consumers* (5 insertions, 3 deletions); no layer, heading or item is removed, renumbered or retitled; `Suggested.lean` is unchanged, so no library declaration was reopened.
- Pull request's text: the title (it adds LinkDiagrams) agrees with the head. Sentences about this folder checked: "The lists of consumers in DifferentialGeometry and GeometricTopology now name LinkDiagrams where they named KhovanovHomology" and "GeometricTopology's list still names KhovanovHomology for the gluing along the boundary of GeometricTopology §1.3, which the movie-handle cell model of KhovanovHomology §7.6 uses": both true at lines 10481–10487. "LinkDiagrams consumes only GeometricTopology, DifferentialGeometry and ConformalMapping": its three roadmap contracts are exactly these. The description says it adds one roadmap and revises the others, and names GeometricTopology among the revised; no section, headline or supplier of this folder changes, so nothing is left unstated.
- Other open pull requests that change this folder: those whose heads were compared merge cleanly with this one in this folder, and the description states the order (whichever merges second is rebased).
- Automatic checks: all passed; the one supplier gap inherited from `main` is C01. No change outside the roadmap folders of this pull request and its fingerprint-change record.
- Elaboration: `Suggested.lean` elaborates with 38 warnings, all `declaration uses sorry`, and no error.
- Filed text: none found.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, SurfacesInFourManifolds, DehnSurgeryIntersectionGraphs, GraphManifolds against the object the change touches (gluing along the boundary, 1.3): GeometricTopology owns it and KhovanovHomology §7.6 and LinkDiagrams §3.1 cite it; nothing shared.

Source independence: changed passages only; 1 passage (the added sentence, 2 lines) compared with 0 sources: it carries no locator and paraphrases none. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the headline targets include the Kneser–Milnor prime decomposition (Milnor 1962), Mostow rigidity, Moise's triangulation theorem, Reidemeister's and Markov's theorems, on which KhovanovHomology and CombinatorialHeegaardFloer build their link invariants; this rests on the README's overview and *Downstream consumers*.

Scope: mainstream mathematics — the change adds no section, target or source and only renames a consumer. The roadmap's headline sources include Milnor, Amer. J. Math. 84 (1962), and Piccirillo, Ann. of Math. 191 (2020); I verified both venues through Crossref records.

## Filed text

Filed text: none found.

## Not verifiable

- The locators of 1.3 (Hirsch; Milnor's h-cobordism lectures): settled as uncertified or not cached; the section is untouched and only named by the changed text.

## Source issues

- none

## For the human reviewers

- none
