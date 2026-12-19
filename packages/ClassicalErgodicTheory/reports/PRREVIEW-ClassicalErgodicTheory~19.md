# Review of ClassicalErgodicTheory (pull request #7210 at 5e144d1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `f50dae0`. The head is the one the previous review read, so the new sentence of `## Scope and ownership` was checked again against ExtensionsAndCocyclesOfMeasurePreservingSystems and HostKraSeminormsAndCubeMeasures at this head and against §§0.1, 0.2, 0.7, 0.8, 0.11, 1.5, 2.3, 2.4 and 4.8 here. Accepted with no finding. The two small corrections and two format notes of the previous review still stand unrepaired (the list of sections the new roadmap uses omits §0.2; "factor σ-algebras and inverse limits of systems" reads as covering §§0.7 and 4.8); none blocks, and nothing is left for a human to decide.

## C01 — The sections ExtensionsAndCocyclesOfMeasurePreservingSystems is "built on" leave out §0.2

A reader who uses the sentence to see what the new roadmap needs from this one, for example before changing the Koopman conventions of §0.2, would miss a dependency. The sentence lists "§§0.1, 0.8, 1.5, 2.3 and 2.4 here" (README line 2806). At this head the new roadmap's `### From TauCetiRoadmap.ClassicalErgodicTheory` also lists "§0.2: the Koopman representation of a group action on `L²`"; its §1.1 needs line cites "ClassicalErgodicTheory §§0.2, 2.3, 2.4", its Layer 3 cites §0.2 again (its line 820), and its Conventions define the action on functions as §0.2's Koopman representation up to inversion. The fix is "§§0.1, 0.2, 0.8, 1.5, 2.3 and 2.4".

## C02 — "Factor σ-algebras and inverse limits of systems", read with this README's own sense of "system", covers §§0.7 and 4.8, which stay here

The new roadmap's systems are measure-preserving actions of countable groups, hence invertible. In this README's Conventions a system is a measure-preserving `T : X → X` that "need not be invertible" (line 58). Read that way, the sentence hands away two things this roadmap keeps:

- §0.7's natural extension, the inverse limit of `X ← X ← ⋯` with every bonding map `T`. For the doubling map (2-to-1, so not a system of the new roadmap) §0.7 is the only place this inverse limit is built.
- §4.8's standard Borel factor realizing "every countably generated sub-σ-algebra preserved by the endomorphism modulo null sets" (lines 1700–1703); the new roadmap's §0.1 realization is for group actions only.

There is no overlap of content, only wording that is too broad. Either "Factor σ-algebras of actions of countable groups and inverse limits of sequences of such actions", or the present wording followed by "the natural extension of §0.7 and the realization of §4.8 stay here", would do.

## N01 — "Compact extensions" has a second meaning in §0.11

§0.11 (line 597) calls a Lie group `B` with compact normal `K` and `B ⧸ K ≅ ℝ` or `ℤ` a "compact extension of `ℝ` or of `ℤ`". The new sentence already separates the two meanings of "Kronecker factor" and could separate this homonym in the same clause.

## N02 — The new sentence names the sections ExtensionsAndCocyclesOfMeasurePreservingSystems uses but not those HostKraSeminormsAndCubeMeasures uses

HostKraSeminormsAndCubeMeasures uses §§0.1, 0.8, 2.4 and 2.5 (its `### From TauCetiRoadmap.ClassicalErgodicTheory`). Naming them here, or listing both new roadmaps in `## Downstream consumers`, would tell a reader of §2.5 who depends on it.

## Previous findings

- The previous review, of this same head, had no finding. Its small corrections C01 and C02 and its format notes N01 and N02 are not repaired (the sentence at README lines 2801–2808 is unchanged) and are restated above under the same numbers.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| New: §0.11's Kronecker factors are a different notion from the measure-theoretic one | Irrational rotation of the circle as a `ℤ`-action; §0.11 with `A = ℤ` | §0.11: `χ(ℤ)` countable, never transitive on a torus of dimension ≥ 1, so no Kronecker factor. Measure-theoretic: whole σ-algebra | true, they differ |
| New: classification up to isomorphism belongs to the new roadmap; §2.3 keeps the spectral form | Rotations by `a` and `−a`; by `a` and `2a`, `a` irrational | Groups `{e^{2πina}}` equal for `±a` (isomorphic via `x ↦ −x`); `e^{2πia} = e^{4πina}` forces `(2n−1)a ∈ ℤ`, false | consistent; §2.3 states unitary equivalence only |
| New: built on §§0.1, 0.8, 1.5, 2.3, 2.4 | New roadmap's contracts and needs lines | Sentence `{0.1, 0.8, 1.5, 2.3, 2.4}`; contracts `{0.1, 0.2, 0.8, 1.5, 2.3, 2.4}` | §0.2 missing (C01) |
| New: factor σ-algebras and inverse limits of systems belong to the new roadmap | Doubling map; a `T`-preserved sub-σ-algebra of §4.8 | Doubling map is no group action, so no inverse limit there; §0.7 builds it. §4.8 realizes for endomorphisms, new §0.1 for groups | wording too broad (C02) |
| New: cube measures, seminorms and factors belong to HostKraSeminormsAndCubeMeasures | Open and main roadmaps searched for Host–Kra seminorms, cube measures, Furstenberg–Zimmer, Mackey group | Owners: HostKra Layers 0–2 only; NilmanifoldsAndNilsequences and PolynomialOrbitsAndCubeGroups own cube groups of filtered groups, a different object | true |
| §0.7, sampled (touched by C02) | Sarig2023 lines 1177–1199 | Definition 1.17 and Lemma 1.2 in §1.6.3, file page 32 = printed p. 24 (contents give §1.6.3 at p. 23); source assumes `T(X) = X` on a Lebesgue space, as the README says | locator and stated hypotheses correct |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership (new sentence) | ExtensionsAndCocyclesOfMeasurePreservingSystems (factor σ-algebras … Furstenberg–Zimmer) | yes, at this head, Layers 0–4 and its scope list | yes | ownership; no supplier edge from here |
| Scope and ownership (new sentence) | ExtensionsAndCocyclesOfMeasurePreservingSystems, "built on §§0.1, 0.8, 1.5, 2.3 and 2.4 here" | yes, its contracts from this roadmap | partly: it also uses §0.2 | C01 |
| Scope and ownership (new sentence) | HostKraSeminormsAndCubeMeasures (cube measures, seminorms, factors) | yes, at this head, Layers 0–2 | yes | ownership |

- **Change and record.** 8 lines inserted, 1 changed, all in `## Scope and ownership`; no heading, layer, item, Check, needs line or Lean declaration changes; the 9 layers of the merge base are all present with their titles. No file changes outside the pull request's own six folders.
- **Source locators checked: 1** (Sarig2023, Definition 1.17 and Lemma 1.2, p. 24). The other sampled sections lie outside the change and what it affects.
- **Cross-roadmap citations resolved: 3** (table above), with the two new roadmaps' contracts from this roadmap, the first's scope list and its needs lines citing §§0.1, 0.2, 0.8, 1.5, 2.3, 2.4. The change cites no library declaration.
- **Elaboration.** `lake env lean` on `Suggested.lean`: 39 `sorry` warnings, no other message.
- **Automatic checks and dependency check.** All automatic checks passed; the one note, the bare `import Mathlib`, is never a finding. Dependency check: `depcheck: 48 roadmaps, 165 edges, 0 problem(s)`, no UPWARD or CYCLE line. Downstream-use check: not made (review of a change; no headline or declaration changed).
- **Pull request text.** Its paragraph on this roadmap (scope section names the two new roadmaps; the Kronecker factor separated from §0.11's; no section numbers change) agrees with the head.
- Overlap check: read HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards, ProbabilisticAndMetricNumberTheory, PrimeOrbitTheoremForSuspensionFlows and GardenOfEdenTheorem; nothing shared with the change. PolynomialOrbitsAndCubeGroups (open, its line 782) still attributes Host–Kra seminorms of general systems to this roadmap; after this change the owner is HostKraSeminormsAndCubeMeasures, and that line is the other pull request's to update. No other open pull request changes this folder; no id is dropped or added twice.
- Source independence: changed passages only. 1 passage (the new sentence) compared with 1 source (SpatzierVinhage2019, Definition 1.3, for its Kronecker-factor clause); nothing shared, the sentence being a list of notions and owners. Largest share Sarig2023. No layer added, removed or reordered, so the contents were not compared.
- Research link: Layers 7–8 carry the variational principle and Bowen's uniqueness of equilibrium states (Bowen 1972; Walters 1982), used by HyperbolicDynamicsAndThermodynamicFormalism. The changed sentence ties §§0.1, 0.2, 0.8, 1.5, 2.3–2.4 to the Furstenberg–Zimmer and Host–Kra structure theory the two new roadmaps plan. Rests on the README and the two new READMEs.
- Scope: mainstream mathematics — the change adds no section, target or source. The headline targets rest on Bowen, Trans. Amer. Math. Soc. 164 (1972), and Misiurewicz, Astérisque 40 (1976), both checked on their cached first pages, and Walters, Springer GTM 79 (1982), not opened.

## Not verifiable

- none

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in SpatzierVinhage2019 at Definition 1.3, p. 3 (arXiv version 5): the source says every rank-one factor, Kronecker factors included, carries a locally free faithful action of a compact extension of ℝ or ℤ; it should exempt Kronecker factors from faithfulness, since a faithful transitive translation action on a torus would make that noncompact group compact; affects nothing.

## For the human reviewers

- none
