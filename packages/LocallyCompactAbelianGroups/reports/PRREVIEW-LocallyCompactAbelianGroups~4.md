# Review of LocallyCompactAbelianGroups (pull request #7210 at e29f8b0)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `f50dae0`. Accepted. This folder is unchanged since the previous review; the two rewritten passages (the Lie-groups bullet of the Conventions and the "Not in this roadmap" paragraph) were checked again against LocallyCompactGroupsAndGleasonYamabe at this head, which still states the three theorems handed to it (§§4.1, 2.3, 3.4) and cites §§0.4 and 2.5 here without claiming them. The previous review had no findings; its two small corrections and its format note are not repaired and are repeated, two of the three in untouched text. None blocks, and nothing is left for a human to decide.

## C01 — The scope paragraph hands "no small subgroups ⇒ Lie" to LocallyCompactGroupsAndGleasonYamabe without excepting the commutative case that §2.5 proves here

Not repaired since the previous review. A reader of the boundary would conclude that §2.5's equivalence (1) ⇔ (5) is out of scope, or that two roadmaps own it. The changed sentence (lines 1544–1547) lists "the theorem that a locally compact group with no small subgroups is a Lie group" under **Not in this roadmap**, but §2.5 proves it for every LCA group: `ℝ × ℤ` has no small subgroups and gets a Lie structure of dimension 1. LocallyCompactGroupsAndGleasonYamabe §2.3 ("Agreement with the commutative case") and its scope section both assign that case to §2.5 here. Writing "the theorem that a locally compact group with no small subgroups is a Lie group, beyond the commutative case of §2.5" would make the two READMEs agree.

## C02 — Untouched text: README §0.4 (lines 316–366) names none of the Tau Ceti declarations that now realise its predicate and five of its items

An implementer reading §0.4 would prove these again. The pinned Tau Ceti has the predicate with the same body (`TauCeti.HasNoSmallSubgroups`, in `TauCeti/Topology/Algebra/Group/NoSmallSubgroups.lean`), and in the same file permanence for subgroups (`TauCeti.HasNoSmallSubgroups.subgroup`), products (`TauCeti.hasNoSmallSubgroups_prod_iff`), discrete groups (`TauCeti.hasNoSmallSubgroups_of_discreteTopology`) and normed additive groups (`TauCeti.hasNoSmallAddSubgroups_of_normedAddCommGroup`). The Lie-group item is `TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup` in `TauCeti/Geometry/Lie/NoSmallSubgroups.lean`.

Add an `*In Tau Ceti:*` line after the item list naming these declarations and keep the statements. This pull request did not write §0.4, so this belongs in a separate one.

## N01 — Untouched text: `Suggested.lean`, line 218, uses the deprecated `continuous_subtype_val`

The pinned Mathlib renames it `continuous_subtypeVal`. This is the only warning other than `sorry` when the file elaborates.

## Verified sound

Previous review (at 5e144d1): no findings. C01 not repaired (changed text; raised again as C01). C02 and N01 not repaired (untouched text; raised again as remarks for a separate pull request). Between that head and this one the folder did not change; the pull request changed only ExtensionsAndCocyclesOfMeasurePreservingSystems.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, Lie groups (line 129) | LocallyCompactGroupsAndGleasonYamabe §4.1 | yes, at this head | yes: Hilbert's fifth problem, "and so it has no small subgroups" | a pointer to a later roadmap; nothing here uses it; no supply edge |
| Not in this roadmap (line 1544) | LocallyCompactGroupsAndGleasonYamabe, locally Euclidean groups | yes, §4.1 and its Scope | yes | as above |
| Not in this roadmap (line 1545) | LocallyCompactGroupsAndGleasonYamabe, no small subgroups ⇒ Lie | yes, §2.3 | yes; its Scope owns it | commutative case is §2.5 here (C01) |
| Not in this roadmap (lines 1545–1547) | LocallyCompactGroupsAndGleasonYamabe, Gleason–Yamabe | yes, §3.4 items 1–3 read | yes; its Scope owns it | — |

| Statement | Instances | Side A (computed) | Side B (computed) | Result |
|---|---|---|---|---|
| Conventions: locally Euclidean ⇒ no small subgroups (§4.1 there) | `ℝ`; `ℝ_d` with charts of dimension 0 | locally Euclidean of dimension 1, 0 | `U=(−1,1)` holds no nonzero subgroup; `U={0}` | true on each |
| same, converse not claimed | `ℤ_p` | not locally Euclidean (totally disconnected, no isolated point) | `p^nℤ_p` inside every neighbourhood: small subgroups | consistent |
| Scope: locally compact, no small subgroups ⇒ Lie (§2.3 there) | `ℝ×ℤ`; `𝕋^ℕ`; `ℚ ≤ ℝ` | none; coordinate kernels are small subgroups; none | Lie, dimension 1; not Lie; not locally compact, not Lie | true; local compactness needed |
| §2.5 (1) ⇔ (5), commutative case | `ℂ^× ≅ ℝ×𝕋`; `ℚ_p` | `(m,n,D)=(1,1,1)`; small subgroups `p^nℤ_p` | Lie, dimension 2; not Lie | agrees with §2.3 there |
| Scope: Gleason–Yamabe (§3.4 item 1 there) | `ℤ_p`, `U ⊇ p^nℤ_p`; `ℝ` | `G'=G`, `K=p^nℤ_p`; `K=⊥` | `G/K=ℤ/p^n`, dimension 0; `G/K=ℝ` | true |
| C01: "no small subgroups ⇒ Lie" excluded | `ℝ×ℤ` | §2.5 gives a Lie structure, dimension 1 | scope sentence excludes the theorem, no exception | commutative case owned here |
| C02: §0.4 predicate against Tau Ceti | the two bodies | README: `∃ U ∈ 𝓝 1, ∀ H, H ⊆ U → H = ⊥` | `TauCeti.HasNoSmallSubgroups`: same binders, same body | identical |

- Source text checked: tao2012hilbert5 lines 481–488 (Theorem 1.1.13: a locally Euclidean topological group is isomorphic to a Lie group; Exercise 1.1.6). With §0.4 this supports the Conventions sentence.
- Library declarations opened at the Tau Ceti pin: the six of C02 and `TauCeti.HasNoSmallSubgroups.of_injective`, all present in the two files named.
- Cross-roadmap citations resolved at this head: LocallyCompactGroupsAndGleasonYamabe §§2.3, 3.4, 4.1, its scope section and its contract "From TauCetiRoadmap.LocallyCompactAbelianGroups" (§§0.4, 2.5 only, both existing here).
- Seeded sample: §2.5 is the only sampled target the change bears on; its statement and route use neither locally Euclidean groups nor the general theorem. The other fourteen sampled targets lie in untouched, unaffected text and were not re-checked.
- Dependency check: `depcheck: 49 roadmaps, 174 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request): 63 `sorry` warnings and the deprecation of N01; no errors.
- Pull request text: the description's sentence on this roadmap ("the Conventions and the scope paragraph name `LocallyCompactGroupsAndGleasonYamabe` … No section numbers change") agrees with the diff. No file outside the six folders the pull request owns is changed.
- Overlap check: read LatticesInLieGroups, OperatorAlgebraDynamics and GlobalFields (open heads), and HeisenbergImprimitivity, AmenableGroups and GlobalFields (main); nothing shared: none states any of the three theorems handed over, and no other open pull request changes this roadmap.

Source independence: changed passages only. Two passages compared with one source (tao2012hilbert5, Theorem 1.1.13); nothing shared beyond "locally Euclidean group". The arrangement was not compared, since no layer was added, removed or reordered. The largest share of locators is Hewitt–Ross, which is not readable.

Research link: §§0.4 and 2.5 are the commutative inputs that LocallyCompactGroupsAndGleasonYamabe uses for the Gleason (1952)–Yamabe (1953) theorem and Hilbert's fifth problem (Montgomery–Zippin 1952; Tao 2012, Theorem 1.1.13). §2.7's pairs are those Bruhat (1961, §9) uses for p-adic representations. This rests on both READMEs and on tao2012hilbert5 and bruhat1961.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are stated in Hewitt–Ross (Springer, 1979 and 1970), Weil (Acta Math. 111, 1964) and Bruhat (Bull. Soc. Math. France 89, 1961, verified on Numdam). The textbook venues are as the README gives them.

## Not verifiable

- §2.5's locators (Morris, Ch. 6; Hewitt–Ross I, §§9 and 24; Deitmar–Echterhoff, Cor. 4.2.5–4.2.6): no legal copy; Hewitt–Ross and Deitmar–Echterhoff are recorded as uncertified, and Morris is not in the sources cache.
- The numbering of Tao's preliminary version that LocallyCompactGroupsAndGleasonYamabe §4.1 cites beyond Theorem 1.1.13 and Exercise 1.1.6: that check belongs to that roadmap's review.

Automatic checks set aside as false positives: the report that the roadmap's Lean files do not build at this head. `Suggested.lean` elaborates with no error; the one message other than the `sorry` warnings is a deprecation warning at line 218 (`continuous_subtype_val`, renamed `continuous_subtypeVal` in the pinned Mathlib), in text the pull request does not touch. A warning is not a build failure; it is the format note N01.

## Source issues

- none

## For the human reviewers

- none
