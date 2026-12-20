# Review of ResidualFinitenessAndSubgroupSeparability (pull request #7164 at 51fdd35)
**Verdict:** accepted

**Summary.** Accepted: the change since the last review adds three consumers to the list of downstream consumers (TamenessAndTheCoveringTheorem, VirtualFibering, SurfaceSubgroupsOfHyperbolicThreeManifolds), and each line agrees with the sections that roadmap cites at its open head; no statement and no Lean declaration changed. There are no findings, one small correction (the `core` key of `metadata.toml`) and one format note carried from the last review (targets without a source locator), neither blocking. Nothing is left for a human to decide.

## C01 — `metadata.toml` has `topic = "math.GR"` and no `core = true`, although group theory is one of the core areas.

Workers that choose a roadmap for themselves choose only among the core ones, so this roadmap would be passed over. The repository README's section on filing a roadmap lists algebra among the core areas and asks for the line `core = true` after the topic; the supplier FreeGroupsAndLimitGroups, with the same topic, has it on main (`TauCetiRoadmap/FreeGroupsAndLimitGroups/metadata.toml`). Add `core = true` as the second line of `TauCetiRoadmap/ResidualFinitenessAndSubgroupSeparability/metadata.toml`.

## N01 — Targets still without a source locator: §5.1, §§12.1–12.4 and §12.6. A theorem or section number where a source states each result would let a reader check it.

## Previous findings

The previous report had no finding (no R-numbered remark) and no small correction; its one format note is accounted for here.

- N01 — not repaired: §5.1, §§12.1–12.4 and §12.6 carry no source locator at this head (the text of these sections is unchanged); written again as N01 above.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 6.2 property (VRC), as the new VirtualFibering line cites it | `G = 1`; `G = ℤ`, `⟨n⟩`, `n = 0, 3`; integer Heisenberg group, `⟨z⟩` | trivial: holds; `ℤ`: `K = 3ℤ`, `ρ = id` (index 3), `n = 0`: `K = ℤ`, `ρ = 1`; Heisenberg: `[aᵏ, bᵏ] = z^(k²) ∈ K`, `ρ` gives `1 ≠ z^(k²)` | holds; `HasVRC` quantifies over `zpowers g`, as the README | none |
| 10.2 Scott's criterion, (1) ⇒ (2), as the new SurfaceSubgroupsOfHyperbolicThreeManifolds line cites it | `X = S¹`, `H = 1`, `C = [0, n] ⊆ ℝ`; `K = mℤ` | `m > n`: `ℝ → ℝ/mℤ` injective on `C`; `m ≤ n`: `0` and `m` have one image, so `K` must depend on `C`, as stated | holds; the consumer's form (a compact set of the cover embeds in an intermediate finite cover) is clause 2 | none |
| 5.2 virtual-fibre lemma, as the new TamenessAndTheCoveringTheorem line cites it | `G = G₀ = ℤ²`, `N = ℤ × 0`, `K = 2ℤ × 0`; `G = F(a, b)`, `N = ker(a ↦ 1, b ↦ 0)` | `K' = K`, `G₀ ⧸ K' = ℤ/2 × ℤ`, `K = ⋂ₘ (2ℤ × mℤ)`: separable; `N` not finitely generated: the index-2 `K ∌ b₀` is not separable (`aⁿ` would normalise it, `b_n ∈ K`, `aⁿ K a⁻ⁿ ∌ b_n`) | holds; finite generation of `N` is needed and stated | none |
| 1.5 with 8.2 (LERF passes to subgroups; free products), as TamenessAndTheCoveringTheorem §10.4 uses them | `G = ℤ ∗ ℤ = F₂`, `H = ⟨a²⟩`; `G ∗ 1` | `F₂` LERF both by §7.2 and by §8.2 from `ℤ`, `ℤ`; `G ∗ 1 ≅ G`: LERF iff `G` is | consistent | none |

The rows for the untouched statements stand as in the previous review, of `23710fb`. The diff changes no statement and no Lean declaration (`Suggested.lean` is unchanged).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | TamenessAndTheCoveringTheorem (as a consumer) | open head | yes | it cites §3.3 on a needs line of its §9.3 and §§1.5, 5.2, 8.2 in its §10.4 and its contract list: the four sections the new line names |
| Downstream consumers | VirtualFibering (as a consumer) | open head | yes | its §4.2 and two needs lines cite §6.2 (property (VRC)); its contract list names §6.2 only |
| Downstream consumers | SurfaceSubgroupsOfHyperbolicThreeManifolds (as a consumer) | open head | yes | its §11.8 cites §§7.2 and 10.2, and so does its contract list; "one immersed slope" is the title of that section |

- Changed passages read: the heading sentence of the further consumers and the three new list items; nothing else changed in the folder and nothing outside it.
- Consumers resolved at their open heads: 3 new ones (rows above). Every open roadmap that names this roadmap was listed: SeifertFiberedSpaces, RelativelyHyperbolicGroupsAndDehnFilling, GeometrizationAndItsConsequences, RightAngledArtinGroupsAndSpecialCubeComplexes, VirtualFibering, CubicalHierarchiesAndCombination, SurfaceSubgroupsOfHyperbolicThreeManifolds, TamenessAndTheCoveringTheorem, CubulatedHyperbolicGroupsAreVirtuallySpecial, VirtualPropertiesOfThreeManifoldGroups are all in the list; GromovHyperbolicGroups names it once, as the owner of separability in a scope sentence, and uses no section.
- Library declarations opened: none new; `HasVRC`, `HasLR` and `isSeparable_iff_scott` of `Suggested.lean` reread against §§6.2 and 10.2.
- Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. The three new names stand only under Downstream consumers, never on a `*Needs:*` line.
- Section check: `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line). The check of citation signs reports 0 problems.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (37 sorried theorems), as at `23710fb`.
- The pull request's title and description: no sentence is contradicted by this head. The description names the consumers by subject (special cube complexes, Hempel's theorem, virtual properties of 3-manifold groups) without claiming a complete list, so the three added consumers leave it true.
- Fingerprints: no unit of the folder changes fingerprint.

Overlap check: read RightAngledArtinGroupsAndSpecialCubeComplexes, VirtualPropertiesOfThreeManifoldGroups, CubicalHierarchiesAndCombination, SeifertFiberedSpaces, CubulatedHyperbolicGroupsAreVirtuallySpecial, FreeGroupsAndLimitGroups, FuchsianOrbifolds and FuchsianOrbifoldsPartII; nothing shared with two owners. VirtualPropertiesOfThreeManifoldGroups §0.1 at its head writes out separability, finite-index transfer, Selberg's lemma in `PSL(2, ℂ)`, the virtual-fibre lemma, M. Hall and Burns–Romanovskii with the sentence that the section belongs to this roadmap (Layers 1–5, 7 and 8), and lists them as not owned there: the owner is this roadmap.

Source independence: changed passages only; 3 passages (the three new list items) compared with the three consumers' READMEs, which are not sources, and with no source, since the diff cites none; none shared; largest share Wilton, 19 of about 89 source mentions, as before; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Scott's criterion and finite-index transfer are the separability inputs of Agol–Groves–Manning 2016 (§5.5) and Manning–Martínez-Pedroza 2010 (Corollary 2.4, §5.1); Layers 6 and 9 serve Minasyan 2021 and Wilton–Zalesskii 2010 (Theorem 3.7); Layers 7–8 are what Wilton 2007 builds on. Rests on the README and the sources read.

Scope: mainstream mathematics — Wilton, Proc. LMS 95 (2007); Minasyan, IMRN 2021; Manning–Martínez-Pedroza, Pacific J. Math. 244 (2010); Wilton–Zalesskii, Geom. Dedicata 147 (2010); Agol–Groves–Manning, Forum Math. Pi 4 (2016); Scott, J. LMS 17 (1978). Venues as verified in the previous round (Crossref, arXiv); kim-em authors none.

## Not verifiable

- The diff adds no source and no locator, so no source text was opened in this round.
- The items of the previous reviews' lists stand (Gruenberg 1957, Haglund 2008, the published edition of AFW, Scott 1978, Serre, Wehrfritz, Segal, Hatcher, and the sources the README marks not consulted).

## Source issues

- none

## For the human reviewers

- none
