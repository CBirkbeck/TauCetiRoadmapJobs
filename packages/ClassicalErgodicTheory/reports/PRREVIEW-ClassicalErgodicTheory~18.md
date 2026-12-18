# Review of ClassicalErgodicTheory (pull request #7210 at 5e144d1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `f50dae0`. It checks the new sentence of `## Scope and ownership` against ExtensionsAndCocyclesOfMeasurePreservingSystems and HostKraSeminormsAndCubeMeasures at this head, and against §§0.1, 0.7, 0.8, 0.11, 1.5, 2.3, 2.4 and 4.8 here. Accepted with no finding. There are two small corrections: the list of sections the new roadmap uses leaves out §0.2, and "factor σ-algebras and inverse limits of systems" also covers §§0.7 and 4.8, which stay here. There are also two format notes; none of these blocks acceptance, and nothing is left for a human to decide.

## C01 — The sections ExtensionsAndCocyclesOfMeasurePreservingSystems is "built on" leave out §0.2

A reader who uses the sentence to see what the new roadmap needs from this one, for example before changing the Koopman conventions of §0.2, would miss a dependency. The sentence lists "§§0.1, 0.8, 1.5, 2.3 and 2.4 here" (README line 2806). At this head the new roadmap's `### From TauCetiRoadmap.ClassicalErgodicTheory` also lists "§0.2: the Koopman representation of a group action on `L²`". Its §1.1 cites "ClassicalErgodicTheory §§0.2, 2.3, 2.4" in its needs line, and so does its §3.3, and its Conventions define the action on functions as §0.2's Koopman representation up to inversion. The fix is to read "§§0.1, 0.2, 0.8, 1.5, 2.3 and 2.4".

## C02 — "Factor σ-algebras and inverse limits of systems", read with this README's own sense of "system", covers §§0.7 and 4.8, which stay here

The new roadmap means systems in its own sense: measure-preserving actions of countable groups, which are invertible. In this README's Conventions, though, a system is a measure-preserving `T : X → X` that "need not be invertible". Read that way, the sentence gives away two things this roadmap owns and keeps:

- §0.7's natural extension, which is the inverse limit of `X ← X ← ⋯` with each bonding map `T`. For the doubling map, which is 2-to-1 and so is not a system of the new roadmap, the only place this inverse limit is constructed is §0.7.
- §4.8's realization, by a standard Borel factor, of "every countably generated sub-σ-algebra preserved by the endomorphism modulo null sets" (lines 1700–1703).

The new roadmap's own §0.1 realization is stated only for group actions, so the two do not overlap. Only the wording is too broad. One fix would be "Factor σ-algebras of actions of countable groups and inverse limits of sequences of such actions". Another would be to keep the wording and add "the natural extension of §0.7 and the realization of §4.8 stay here".

## N01 — "Compact extensions" has a second meaning in §0.11

§0.11 (line 597) calls a Lie group `B` with compact normal `K` and `B ⧸ K ≅ ℝ` or `ℤ` a "compact extension of `ℝ` or of `ℤ`". The new sentence already separates the two meanings of "Kronecker factor", and it could separate this homonym in the same clause.

## N02 — The new sentence names the sections ExtensionsAndCocyclesOfMeasurePreservingSystems uses but not those HostKraSeminormsAndCubeMeasures uses

HostKraSeminormsAndCubeMeasures uses §§0.1, 0.8, 2.4 and 2.5 (its `### From TauCetiRoadmap.ClassicalErgodicTheory`). Naming them here, or adding both new roadmaps to `## Downstream consumers`, would tell a reader of §2.5 who depends on it.

## Previous findings

- The previous report reviewed another pull request's change to §5.3 (head `092563e`) and had no finding. Its format notes N01–N03 are about a passage of §5.3 that is neither on `main` nor at this head, so they do not apply. Its N04 is repaired: `Suggested.lean` lines 112–118 now use `measurable_subtypeVal`, and elaboration shows no deprecation warning.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| New: §0.11's Kronecker factors are a different notion from the measure-theoretic one | `ℤ`-rotation of `UnitAddCircle` by irrational `α`; §0.11 with `A = ℤ` | §0.11: `χ(ℤ)` countable, never onto `UnitAddTorus (Fin d)`, `d ≥ 1`: no Kronecker factor. Measure-theoretic one: the full σ-algebra | true, the notions differ |
| New: the classification up to isomorphism belongs to the new roadmap; §2.3 keeps the spectral form | Rotations by `a` and `-a`; by `a` and `2a`, `a` irrational | Equal groups `{e^{2πina}}`, so isomorphic via `x ↦ -x`. `e^{2πia} = e^{4πina}` would force `(2n−1)a ∈ ℤ`, so neither equivalent nor isomorphic | consistent, no overlap |
| New: built on §§0.1, 0.8, 1.5, 2.3, 2.4 | New roadmap's ClassicalErgodicTheory contracts and needs lines | Sentence `{0.1, 0.8, 1.5, 2.3, 2.4}`; contracts `{0.1, 0.2, 0.8, 1.5, 2.3, 2.4}` | §0.2 missing (C01) |
| New: factor σ-algebras and inverse limits of systems belong to the new roadmap | Doubling map (2-to-1); a `T`-preserved sub-σ-algebra of §4.8 | Not a group system, so no inverse limit there; §0.7 builds it. §4.8 realizes for `ℕ`, new §0.1 for groups | wording too broad (C02) |
| New: cube measures, seminorms and `Z_k` belong to HostKraSeminormsAndCubeMeasures | Searched open and main roadmaps for Host–Kra seminorms and cube measures | Owners found: 1, HostKra Layers 0–2. GowersUniformityNorms builds none; PolynomialOrbitsAndCubeGroups owns cube groups of filtered groups only | true |
| §0.11, sampled (cited by the change) | SpatzierVinhage2019 lines 91–98, 214–218 | Def. 1.3 on printed p. 3 asks faithful locally free actions; Thm 1.9 on p. 5, "no non-Kronecker `C^(1,θ)` rank-one factor" of finite covers | locators and the README's exemption correct |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership (new sentence) | ExtensionsAndCocyclesOfMeasurePreservingSystems Layers 0–4 (factor σ-algebras … Furstenberg–Zimmer) | yes, at this head: §§0.1–0.4, 1.1, 1.3, 2.1–2.4, 4.1–4.2 | yes, each item is in its scope list | ownership; no supplier edge from here |
| Scope and ownership (new sentence) | ExtensionsAndCocyclesOfMeasurePreservingSystems, "built on §§0.1, 0.8, 1.5, 2.3 and 2.4 here" | yes, its contracts from this roadmap | partly: it also uses §0.2 | C01 |
| Scope and ownership (new sentence) | HostKraSeminormsAndCubeMeasures (cube measures, seminorms, factors) | yes, at this head, Layers 0–2 | yes, its scope list | ownership |

- **Change and record.** 8 lines inserted and 1 changed, all in `## Scope and ownership`. No heading, layer, item, Check, needs line or Lean declaration changes. The 9 layers at the merge base are all present with their titles. No file outside the pull request's own folders changes.
- **Source locators checked: 2** (SpatzierVinhage2019, Definition 1.3, p. 3, and Theorem 1.9, p. 5, arXiv v5). Venues checked on the cached first pages: Bowen1972 (Trans. Amer. Math. Soc. 164, 1972) and Misiurewicz1976 (Astérisque 40, 1976).
- **Cross-roadmap citations resolved: 3** (table above), plus the new roadmap's §§0.1, 0.2, 1.1 and 1.3, its scope and its contracts, and HostKraSeminormsAndCubeMeasures' scope and contracts. No library declaration is cited by the change. The resolver's lead `WeakMixing.ergodic_prodMap_of_ergodic` (README line 726) is declared at `Suggested.lean` line 257.
- **Elaboration.** `lake env lean` on `Suggested.lean` gives 39 `sorry` warnings and no other message.
- **Automatic checks and dependency check.** All automatic checks passed; the one note is the bare `import Mathlib`, which is never a finding. Dependency check: `depcheck: 42 roadmaps, 141 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Downstream-use check: not made (incremental review; no headline or declaration changed).
- Overlap check: read HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards, DimerModelsAndLozengeTilings, PrimeOrbitTheoremForSuspensionFlows and ProbabilisticAndMetricNumberTheory; nothing shared with the change. PolynomialOrbitsAndCubeGroups (open) attributes "Host–Kra seminorms and cube measures of general systems" to this roadmap (its line 782). After this change their owner is HostKraSeminormsAndCubeMeasures; that line is the other pull request's to update. The one other open pull request changing this folder merges cleanly with this one, and no id is dropped or added twice.
- Source independence: changed passages only. 1 passage (the new sentence) compared with 1 source (SpatzierVinhage2019, Definition 1.3, for its Kronecker-factor clause); nothing shared, since the sentence is a list of notions and owners. Largest share Sarig2023 (35 key citations, the most of any source). No layer added, removed or reordered, so the contents were not compared.
- Research link: Layers 7–8 carry the variational principle and Bowen's uniqueness of equilibrium states (Bowen 1972; Walters 1982), used by HyperbolicDynamicsAndThermodynamicFormalism. The changed sentence ties §§0.1, 0.2, 0.8, 1.5, 2.3–2.4 to the Furstenberg–Zimmer and Host–Kra structure theory the two new roadmaps plan. Rests on the README and the two new READMEs.
- Scope: mainstream mathematics — the change adds no section, target or source. The headline targets rest on Bowen, Trans. Amer. Math. Soc. 164 (1972), and Misiurewicz, Astérisque 40 (1976), both checked on their cached first pages, and Walters, Springer GTM 79 (1982), not opened.

## Not verifiable

- none

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in SpatzierVinhage2019 at Definition 1.3, p. 3 (arXiv version 5): the source says every rank-one factor, Kronecker factors included, carries a locally free faithful action of a compact extension of ℝ or ℤ; it should exempt Kronecker factors from faithfulness, since a faithful transitive translation action on a torus would make that noncompact group compact; affects nothing.

## For the human reviewers

- none
