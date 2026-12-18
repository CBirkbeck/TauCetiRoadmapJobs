# Review of LocallyCompactAbelianGroups (pull request #7210 at 5e144d1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `f50dae0`. Accepted. The two rewritten passages (the Lie-groups bullet of the Conventions and the "Not in this roadmap" paragraph) hand three theorems to LocallyCompactGroupsAndGleasonYamabe: locally Euclidean groups have no small subgroups, a locally compact group with no small subgroups is Lie, and Gleason–Yamabe. That roadmap, added by the same pull request, states each one (§§4.1, 2.3, 3.4) and cites §§0.4 and 2.5 here without claiming them, so each object has one owner and no supply edge is added. There are two small corrections, one of them in untouched text, and one format note in untouched text. None blocks, and nothing is left for a human to decide.

## C01 — The scope paragraph hands "no small subgroups ⇒ Lie" to LocallyCompactGroupsAndGleasonYamabe without excepting the commutative case that §2.5 proves here

A reader of the boundary would conclude that §2.5's equivalence (1) ⇔ (5) is out of scope, or that two roadmaps own it. The changed sentence (lines 1544–1547) lists "the theorem that a locally compact group with no small subgroups is a Lie group" under **Not in this roadmap**. But §2.5 proves it for every LCA group: for example `ℝ × ℤ` has no small subgroups and gets a Lie structure of dimension 1. LocallyCompactGroupsAndGleasonYamabe's overview and its §2.3 ("Agreement with the commutative case") both assign that case to this roadmap's §2.5. Writing "the theorem that a locally compact group with no small subgroups is a Lie group, beyond the commutative case of §2.5" would make the two READMEs agree.

## C02 — Untouched text: README §0.4 (lines 316–366) names none of the Tau Ceti declarations that now realise its predicate and five of its items

An implementer reading §0.4 would prove these again. The pinned Tau Ceti has the predicate with the same body (`TauCeti.HasNoSmallSubgroups`, in `TauCeti/Topology/Algebra/Group/NoSmallSubgroups.lean`). The same file has permanence for subgroups (`TauCeti.HasNoSmallSubgroups.subgroup`), for products (`TauCeti.hasNoSmallSubgroups_prod_iff`) and for discrete groups (`TauCeti.hasNoSmallSubgroups_of_discreteTopology`). It also has normed additive groups (`TauCeti.hasNoSmallAddSubgroups_of_normedAddCommGroup`, under `NormSMulClass ℤ E`, which covers real normed spaces). The Lie-group item is `TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup` in `TauCeti/Geometry/Lie/NoSmallSubgroups.lean`; it holds for any model with corners on a finite-dimensional real space and needs neither the Hausdorff nor the boundaryless hypothesis that §0.4 states.

LocallyCompactGroupsAndGleasonYamabe already cites the predicate as "LocallyCompactAbelianGroups §0.4 (Tau Ceti `TauCeti.HasNoSmallSubgroups`)". Add an `*In Tau Ceti:*` line after the item list naming these declarations and keep the statements. The route of the Lie-group item may shrink to a sentence. This pull request did not write §0.4, so this belongs in a separate one.

## N01 — Untouched text: `Suggested.lean`, line 218, uses the deprecated `continuous_subtype_val`

The pinned Mathlib renames it `continuous_subtypeVal`. This is the only warning other than `sorry` when the file elaborates.

## Verified sound

The previous review (of the pull request that added this roadmap) had no findings. Its corrections are repaired on `main`:

- C01: `annihilator_range_pow` is gone.
- C02: the range clauses are in `Suggested.lean`, lines 300–320.
- C03: the Tau Ceti names are cited in §§0.2, 0.6, 2.3, 2.5, 3.1 and 4.1.
- C04: locators are added to §§0.6, 1.1 and 1.5.
- N02: the module docstring now explains the prefixes.
- N01 still stands in untouched text: the proposed name `IsElementary` collides with Tau Ceti's `TauCeti.IsElementary`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, Lie groups (line 129) | LocallyCompactGroupsAndGleasonYamabe §4.1 | yes, at this head | yes: Hilbert's fifth problem, then "so it has no small subgroups" | points to a later roadmap; nothing here uses it; depcheck shows no edge |
| Not in this roadmap (line 1544) | LocallyCompactGroupsAndGleasonYamabe, locally Euclidean groups | yes, §4.1 and its Scope | yes | as above |
| Not in this roadmap (line 1545) | LocallyCompactGroupsAndGleasonYamabe, no small subgroups ⇒ Lie | yes, §2.3, `isLieTopologicalGroup_iff_hasNoSmallSubgroups` | yes; its Scope owns it | commutative case is §2.5 here (C01) |
| Not in this roadmap (lines 1545–1547) | LocallyCompactGroupsAndGleasonYamabe, Gleason–Yamabe | yes, §3.4 items 1–5 | yes; its Scope owns it | — |

| Statement | Instances | Side A (computed) | Side B (computed) | Result |
|---|---|---|---|---|
| Conventions: locally Euclidean ⇒ no small subgroups (LocallyCompactGroupsAndGleasonYamabe §4.1) | `ℝ`; `SO(3)`; `ℝ_d`, charts on `EuclideanSpace ℝ (Fin 0)` | locally Euclidean of dimension 1, 3, 0 | `U=(−1,1)`; Lie, so §0.4; `U={1}` | true on each |
| same, one direction only | `ℚ ≤ ℝ`; `ℤ_p` | `ℚ` has no small subgroups, not locally compact or Euclidean | `ℤ_p` has no isolated point, totally disconnected; `p^nℤ_p` in every neighbourhood | consistent; statement is one-way |
| Scope: locally compact, no small subgroups ⇒ Lie (§2.3 there) | `ℝ×ℤ`; `𝕋^ℕ`; `ℚ` as subspace | none; coordinate kernels are small subgroups; none | Lie dimension 1; not Lie; not locally compact, not Lie | true; local compactness needed |
| §2.5 (1) ⇔ (5), the commutative case | `ℂ^× ≅ ℝ×𝕋`; `ℚ_p`; `ℝ_d` | `(m,n,D)=(1,1,1)`; small subgroups `p^nℤ_p`; `(0,0,ℝ_d)` | Lie dimension 2; not Lie; Lie dimension 0 | agrees with §2.3 there |
| Scope: Gleason–Yamabe (§3.4 there) | `ℤ_p`, `U ⊇ p^nℤ_p`; `ℝ`, any `U` | `G'=G`, `K=p^nℤ_p ⊆ U`; `K=⊥` | `G/K=ℤ/p^n`, Lie dimension 0; `G/K=ℝ` | true |
| Gleason–Yamabe, open subgroup needed | `ℤ ⋉ (ℤ/2)^ℤ` by the shift | compact normal `K ⊆ {x₀=0}` is shift-invariant, so `K=⊥`; `G` not Lie | `G'=(ℤ/2)^ℤ`, `K={x : x=0 on [−m,m]}` | true; `G'` needed |
| C01: "no small subgroups ⇒ Lie" excluded | `ℝ×ℤ` | §2.5 gives a Lie structure, `d=1` | scope sentence excludes the theorem with no exception | commutative case is owned here |
| C02: §0.4 predicate against Tau Ceti | the two definitions | README: `∃ U ∈ 𝓝 1, ∀ H, H ⊆ U → H = ⊥` | `TauCeti.HasNoSmallSubgroups`: the same body | identical |
| C02: Lie item against Tau Ceti | `[LieGroup I ∞ G]`, `E` finite-dimensional | README assumes Hausdorff and boundaryless | Tau Ceti theorem assumes neither (Hausdorff is derived) | Tau Ceti is more general |

- Source text checked: tao2012hilbert5 lines 481–488 (Theorem 1.1.13 and Exercise 1.1.6) and lines 5033–5041 (Subsection 1.6.3). A locally Euclidean group is Lie, and so has no small subgroups by §0.4. This supports the Conventions sentence.
- Library declarations opened at the Tau Ceti pin: the six of C02, and `TauCeti.HasNoSmallSubgroups.of_injective`. Tau Ceti has no declaration for Hilbert's fifth problem or Gleason–Yamabe.
- Cross-roadmap citations resolved at this head:
  - LocallyCompactGroupsAndGleasonYamabe §§2.3, 3.4 and 4.1, and its Scope.
  - Its citations of this roadmap all name sections that exist and state what it uses. §0.4 is cited in its §§0.1, 0.3, 1.1, 1.3, 2.2 and 2.3; §2.5 in its Conventions and §§1.3 and 2.3; both in its scope section and supplier contract.
- Seeded sample: §2.5 is the only sampled target the change bears on. Its statement and route do not use locally Euclidean groups or the general theorem. The other fourteen sampled targets lie in untouched text the change does not affect and were not re-checked.
- Dependency check: `depcheck: 42 roadmaps, 140 edges, 0 problem(s)`. There is no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`, which the pull request does not change, gives 63 `sorry` warnings and the deprecation of N01. There are no errors.
- Automatic checks: the worker's build warning is N01; the `import Mathlib` note is not raised. A gate run of my own gives 0 on every counter but changes outside the folder (below).
- Overlap check: read LatticesInLieGroups, AmenableGroups and GlobalFields (open heads), and OperatorAlgebraDynamics, HilbertModules/HeisenbergImprimitivity and GlobalFields (main).
  - None of them states any of the three theorems handed over. GlobalFields consumes only §§1.2–1.5 and 4.1–4.4.
  - A search of main and the open heads for Hilbert's fifth problem, Gleason–Yamabe and no small subgroups finds LocallyCompactGroupsAndGleasonYamabe as the only owner of the three. ArithmeticGaloisRepresentations and ArtinRepresentations own only special cases (normed algebras, profinite images).
  - The other open pull request that touches this roadmap leaves its README as on `main` and merges cleanly with this one.

Source independence: changed passages only. Two passages were compared with one source (tao2012hilbert5, Theorem 1.1.13); they share nothing beyond "locally Euclidean group". The arrangement was not compared, since no layer was added, removed or reordered. The largest share of locators is Hewitt–Ross, 23 of 93 source mentions in the layers, and it is not readable.

Research link: §§0.4 and 2.5 are the commutative inputs that LocallyCompactGroupsAndGleasonYamabe uses for the Gleason (1952)–Yamabe (1953) theorem and Hilbert's fifth problem (Montgomery–Zippin 1952; Tao 2012, Theorem 1.1.13). §2.7's pairs are those Bruhat (1961, §9) uses for p-adic representations. This rests on both READMEs and on tao2012hilbert5 and bruhat1961.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are stated in Hewitt–Ross (Springer, 1979 and 1970), Weil (Acta Math. 111, 1964) and Bruhat (Bull. Soc. Math. France 89, 1961, verified on Numdam). The textbook venues are as the README gives them.

## Not verifiable

- §2.5's locators (Morris, Ch. 6; Hewitt–Ross I, §§9 and 24; Deitmar–Echterhoff, Cor. 4.2.5–4.2.6): no legal copy. Hewitt–Ross and Deitmar–Echterhoff are recorded as uncertified, and Morris is not in the sources cache.
- The numbering of Tao's 2014 preliminary version that LocallyCompactGroupsAndGleasonYamabe §4.1 cites: the cache holds the 2012 draft. That check belongs to that roadmap's review.

Automatic checks set aside as false positives: my own gate run did not name this pull request's other roadmap folders, so it counted the eleven files of the five other folders the pull request adds or revises as changes outside the folder. They are its own.

## Source issues

- none

## For the human reviewers

- none
