# Review of GeometricTopology (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `992c940`. I checked the rewritten *Downstream consumers* bullet against LinkDiagrams and KhovanovHomology at this head. LinkDiagrams consumes Layer 1's collars, gluing and tubular neighbourhoods and Layer 4's presentations, as the bullet says. The orientation remark agrees with 6.5 and with LinkDiagrams §3.1, checked on the product cylinder. The roadmap is accepted with no finding and two small corrections, none blocking. One is an omission the change makes: KhovanovHomology still consumes Layer 1.3's gluing, and the bullet no longer says so. The other concerns untouched text. Nothing is left for a human to decide.

## C01 — The rewritten bullet no longer records that KhovanovHomology consumes Layer 1.3's gluing along the boundary

The change moves the Layer 1 sentence of the bullet (line 10483) from KhovanovHomology to LinkDiagrams. A reader of *Downstream consumers* now concludes that KhovanovHomology uses only Layer 4. This is not so at this head:
- The *Needs:* line of KhovanovHomology §7.6, the movie Euler count, cites "GeometricTopology Layer 1".
- Its route builds the movie-handle cell model "using the movie normal forms and GeometricTopology's Layer 1 gluing".
- Its `### From TauCetiRoadmap.GeometricTopology` contract lists "Layer 1 (§1.3: gluing along the boundary) … consumed in §7.6".

What moved to LinkDiagrams is the collars and tubular neighbourhoods of the former §§7.1–7.2, now its §§3.1–3.2. The gluing of §7.6 stayed in KhovanovHomology. One sentence after line 10486 would restore the record: "KhovanovHomology also consumes Layer 1.3's gluing along the boundary, for the movie-handle cell model of its §7.6."

## C02 — Untouched text: the Kirby–Siebenmann bullet of *Scope and ownership* (`TauCetiRoadmap/GeometricTopology/README.md`, line 10840) still names FourManifolds' contract `gap:tangent-microbundle-stable-classifier`

This text is inherited from `main`, and the change does not affect it. In a separate pull request, take one of two routes:
- If this roadmap should own the stable classification of tangent microbundles, state it here as a new section and cite that section.
- Otherwise, describe the missing statement in words and name the roadmap that would own it, without the token.

## Verified sound

Adversarial table:

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Changed bullet: LinkDiagrams uses `∂Σ = −L₀ ⊔ L₁`, which 6.5 relates to its own convention (lines 10484–10485) | product cylinder `L × [0, 1]` oriented by `(v_L, ∂_t)`, outward normal first | at `t = 1`: `(∂_t, v)` positive iff `v = −v_L`; at `t = 0`: `v = v_L`. So 6.5 gives `L×{0} ∪ −L×{1}`, and `−Σ` gives `−L₀ ⊔ L₁` (LinkDiagrams §3.1) | consistent with 6.5's sentence | none |
| LinkDiagrams §3.1 Check: with `∂Σ = L₀ ⊔ L₁` the cylinder is not a cobordism from `L` to itself | both orientations of the cylinder | the boundaries are `L ⊔ −L` and `−L ⊔ L`; neither is `L ⊔ L` | the Check holds | none |
| Changed bullet: LinkDiagrams consumes Layer 1's collars, gluing and tubular neighbourhoods | its *Needs:* lines and supplier contract | §3.1 cites Layer 1 "(collars and gluing along the boundary)"; §§2.1, 3.2 cite tubular neighbourhoods; contract: §§1.1, 1.3, 1.5 | holds | none |
| Changed bullet: LinkDiagrams, KhovanovHomology consume Layer 4's presentations and comparison theorems | the two roadmaps' *Needs:* lines and contracts | LinkDiagrams §§2.1, 2.6, 2.9 → GT §§4.2, 4.2.3; KhovanovHomology §§5.6, 6.4, 6.5 → GT §§4.2, 4.2.3, 4.5, 4.8.1 | holds for both | none |
| Changed bullet: LinkDiagrams builds its own collared, component-labelled link cobordisms | LinkDiagrams §3.1; KhovanovHomology Layer 7 headings | §3.1: labelled `SmoothLinkEmbedding` families, product collars; KhovanovHomology Layer 7 now starts at §7.5 | holds | none |
| Sentence the change drops: KhovanovHomology's Layer 1 consumption | KhovanovHomology §7.6 *Needs:*, its GT contract | head: "GeometricTopology Layer 1"; "§1.3 … consumed in §7.6"; GT bullet: none recorded | omission | C01 |
| 1.3 (cited by the changed text): gluing Checks | two solid tori; `[0, ∞)`; `D³` plus a `1`-handle | identity of `T²`: `S¹ × S²`, `π₁ = ℤ`; factor swap: genus-one splitting of `S³`, `π₁ = 1`; double `ℝ` non-compact; solid torus | Checks hold | none |
| 6.5 (cited by the changed text): slice genus bound | trefoil, `T(2, 5)` | `|−2| ≤ 2g_s` gives `g_s ≥ 1`, and genus 1 gives `= 1`; `|−4| ≤ 2g_s`, genus 2, `g_s = 2` | consistent | none |
| Direction of supply | dependency check | `depcheck: 45 roadmaps, 161 edges, 0 problem(s)`; GT names LinkDiagrams only as a consumer | no UPWARD or CYCLE | none |

Supplier citations of the changed sections. The changed bullet has no *Needs:* clause. It names two consumers, and each claim was checked against the consumer's own citations of this roadmap:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (line 10481) | LinkDiagrams, as consumer of GT Layer 4 | yes | yes: §§2.1, 2.6, 2.7, 2.9 cite GT §§4.2, 4.2.3 | added by this pull request |
| Downstream consumers (line 10483) | LinkDiagrams, as consumer of GT Layer 1 | yes | yes: contract §§1.1, 1.3, 1.5, consumed in §§2.1, 2.4–2.5, 3.1–3.2 | — |
| Downstream consumers (line 10484) | LinkDiagrams §3.1, boundary convention | yes | yes: `∂Σ = −L₀ ⊔ L₁`, outward normal first | agrees with 6.5 |
| Downstream consumers (line 10481) | KhovanovHomology, as consumer of GT Layer 4 | yes | yes: §§4.2, 4.2.3, 4.5, 4.8.1 | also consumes §1.3 (C01) |

- **Sources.** None of the 15 seeded targets lies in the changed lines or in a passage the change affects. 1.3 and 6.5 are cited by the changed text, and their Checks were recomputed (above). Their locators (Hirsch, Ch. 4 Thm 6.1 and Ch. 8 §2; Milnor's h-cobordism lectures §3; Gompf–Stipsicz §4.1) are settled as uncertified or not cached, so they were not re-read. The change adds no locator.
- **Venues.** The venues of two headline sources were confirmed through Crossref: Milnor, Amer. J. Math. 84 (1962), DOI 10.2307/2372800; Piccirillo, Ann. of Math. 191 (2020), 581–591.
- **Cross-roadmap citations.**
  - LinkDiagrams at this head: 8 *Needs:* lines and its GT contract, all matching the bullet.
  - KhovanovHomology at this head: 9 GT citations, including §7.6 (Layer 1) and its contract. On `main` it also consumed §§1.1, 1.5 in §§7.1–7.2, which are now LinkDiagrams §§3.1–3.2.
  - GT cites no section of KhovanovHomology, so no moved section leaves GT with a broken citation. Lines 7443, 10797 and 10822 name KhovanovHomology without a section; they stay true, since KhovanovHomology still consumes this roadmap.
- **Record.** The README at the merge base was compared with the head: 3 lines changed, all in *Downstream consumers*. No layer, heading or item is removed, renumbered or retitled. `Suggested.lean` is unchanged.
- **Other open pull requests.** Five other open pull requests change this folder: #1791, #5417, #6794, #7156 and #7224. Each keeps the old wording of this bullet. #7156 rewrites a later sentence of the same bullet (CombinatorialHeegaardFloer's §3.10), and the two heads merge without conflict.
- **Automatic checks.** All passed. The inherited gap is C02.
- **Elaboration.** `Suggested.lean` elaborates with 38 warnings, all `declaration uses 'sorry'`, and no error. No declaration lost a section binder, and the file is unchanged.

Overlap check: I read the scopes of GeometricTopologyPartII, DehnSurgeryIntersectionGraphs, TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations, SurfacesInFourManifolds, GraphManifolds and TeichmullerGeometry against the objects the change touches. I also searched every open head and `main` for collared link cobordisms.
- Plain link cobordisms and concordance for the slice genus bounds are GeometricTopology 6.5's.
- The collared, component-labelled link cobordism category is LinkDiagrams §3.1's, moved unchanged from KhovanovHomology §7.1 on `main`.
- Each of the two says so, and the change creates no second owner.
- Other open roadmaps cite KhovanovHomology §7.1 (GlNLinkHomologyFunctoriality, OddKhovanovHomology, EquivariantKhovanovHomology). That bears on the KhovanovHomology and LinkDiagrams folders, not on this one.

Source independence: changed passages only. I compared 1 changed passage (the bullet, 3 lines) with 0 sources: it carries no locator and paraphrases no source. The change adds, removes or reorders no layer, so I did not compare the arrangement.

Research link: The roadmap's headline targets include the Kneser–Milnor prime decomposition (Milnor 1962) and Mostow rigidity (Mostow 1968, 1973). They also include Moise's triangulation theorem and Markov's theorem, which underlie the knot invariants that KhovanovHomology and CombinatorialHeegaardFloer build on. Poincare3D uses the decomposition and geometrization statements. This rests on the README's overview and *Downstream consumers*.

Scope: mainstream mathematics — the change adds no section, target or source and only renames a consumer. The roadmap's headline sources include Milnor, Amer. J. Math. 84 (1962), and Piccirillo, Ann. of Math. 191 (2020); I verified both venues through Crossref records.

## Not verifiable

- The locators of 1.3 (Hirsch; Milnor, *Lectures on the h-cobordism Theorem*; Gompf–Stipsicz): settled as uncertified or not cached. 1.3 is untouched and only cited by the changed text, so they were not re-read.

## Source issues

- none

## For the human reviewers

- none
