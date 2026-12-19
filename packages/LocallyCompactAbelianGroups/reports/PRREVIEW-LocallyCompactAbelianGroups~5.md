# Review of LocallyCompactAbelianGroups (pull request #7210 at f3055c9)
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `e29f8b0`, and a check of the pull request's title and description against this head. Accepted: there are no findings. The scope paragraph now excepts the commutative case of §2.5 from the hand-off to LocallyCompactGroupsAndGleasonYamabe, and `Suggested.lean` uses the pinned Mathlib's `continuous_subtypeVal`; both repairs are correct and introduce nothing new. The title and description agree with the head. One small correction is carried over, in text this pull request does not touch; it does not block, and nothing is left for a human to decide.

## C01 — Untouched text: README §0.4 (lines 316–366) names none of the Tau Ceti declarations that now realise its predicate and five of its items

Carried over (C02 of the previous review). An implementer reading §0.4 would prove these again. The pinned Tau Ceti has the predicate with the same body (`TauCeti.HasNoSmallSubgroups`, in `TauCeti/Topology/Algebra/Group/NoSmallSubgroups.lean`), and in the same file permanence for subgroups (`TauCeti.HasNoSmallSubgroups.subgroup`), products (`TauCeti.hasNoSmallSubgroups_prod_iff`), discrete groups (`TauCeti.hasNoSmallSubgroups_of_discreteTopology`) and normed additive groups (`TauCeti.hasNoSmallAddSubgroups_of_normedAddCommGroup`). The Lie-group item is `TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup` in `TauCeti/Geometry/Lie/NoSmallSubgroups.lean`.

Add an `*In Tau Ceti:*` line after the item list naming these declarations and keep the statements. This pull request did not write §0.4, so this can go in a separate one.

## Previous findings

The previous review (of `e29f8b0`) had no findings (no R-numbered point). Its small corrections and format note:

- C01 — repaired: "the theorem that a locally compact group with no small subgroups is a Lie group beyond the commutative case of §2.5, and the Gleason–Yamabe structure theory … which belong to LocallyCompactGroupsAndGleasonYamabe" (lines 1544–1547).
- C02 — not repaired: §0.4 still has no `*In Tau Ceti:*` line (untouched text; carried as C01 above).
- N01 — repaired: `⟨H.subtype, continuous_subtypeVal⟩` (`Suggested.lean`, line 218); the file now elaborates with `sorry` warnings only.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Not in this roadmap (lines 1544–1545) | LocallyCompactGroupsAndGleasonYamabe, locally Euclidean ⇒ no small subgroups | yes, §4.1 at this head | yes: Hilbert's fifth problem, "and it has no small subgroups" | a boundary pointer; nothing here uses it; no supply edge |
| Not in this roadmap (lines 1545–1546) | LocallyCompactGroupsAndGleasonYamabe, no small subgroups ⇒ Lie beyond the commutative case | yes, §2.3 | yes; its "Agreement with the commutative case" item and its scope section assign the commutative case to §2.5 here | the two READMEs now agree |
| Not in this roadmap (lines 1546–1547) | LocallyCompactGroupsAndGleasonYamabe, Gleason–Yamabe | yes, §3.4 | yes; its scope section owns it | — |

| Statement | Instances | Side A (computed) | Side B (computed) | Result |
|---|---|---|---|---|
| Scope sentence: no small subgroups ⇒ Lie handed over "beyond the commutative case of §2.5" | `ℝ×ℤ` (commutative); `ℤ_p`; a compact non-abelian `SU(2)` | §2.5 (1)⇔(5): `(m,n,D)=(1,0,ℤ)`, Lie of dimension 1, owned here; `p^nℤ_p` small, not Lie; noncommutative, not covered by §2.5 | §2.3 there: equivalence for all locally compact groups, commutative case cited to §2.5 here | one owner per case; consistent |
| §2.5 (1) ⇔ (5), cited by the changed sentence | `ℂ^× ≅ ℝ×𝕋`; `𝕋^ℕ` | no small subgroups, `(1,1,1)`; coordinate kernels inside every neighbourhood | Lie, dimension 2; not Lie | true on each |
| `inclusion` (`Suggested.lean`, line 217) | `H = ⊥`; `H = ⊤`; `H = ℤ ≤ ℝ` | underlying map `H.subtype`, continuity by `continuous_subtypeVal : Continuous Subtype.val` | pinned Mathlib declares it in `Mathlib/Topology/Constructions.lean`; `continuous_subtype_val` is its deprecated alias | same term, same type; no statement changed |

The rows of the previous review for untouched statements stand as in that review, of `e29f8b0`.

- Library declarations opened at the pins: `continuous_subtypeVal` and its deprecated alias (`Mathlib/Topology/Constructions.lean`); `TauCeti.HasNoSmallSubgroups` and its companions (`TauCeti/Topology/Algebra/Group/NoSmallSubgroups.lean`), for C01.
- Cross-roadmap citations resolved at this head: LocallyCompactGroupsAndGleasonYamabe §§2.3, 3.4, 4.1, its scope section and its contract "From TauCetiRoadmap.LocallyCompactAbelianGroups" (§§0.4 and 2.5 only, both existing here).
- Seeded sample: none of the fifteen sampled targets lies in a changed passage; §2.5 is cited by the changed sentence, and its statement is unchanged. The others were not re-checked.
- Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`: 63 `sorry` warnings, no other message, no error. The automatic checks all passed.
- Record against the merge base: no heading, layer or Lean declaration removed, retitled or added; the folder differs from the base by 12 lines (two boundary passages and one proof term).
- Pull request text: title and description read against the head. "adjusts the boundary sentences of three existing ones", "the Conventions and the scope paragraph name `LocallyCompactGroupsAndGleasonYamabe` as the owner …", "its `Suggested.lean` uses `continuous_subtypeVal`" and "No section numbers change in these three" each agree with the folder's diff against the base; no change outside the six folders the pull request owns. Nothing is contradicted or left unstated.
- Overlap check: read LatticesInLieGroups, OperatorAlgebraDynamics and GlobalFields (open heads), and HeisenbergImprimitivity, AmenableGroups and GlobalFields (main); nothing shared. No other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only. One changed sentence of prose compared with one source (tao2012hilbert5, Theorem 1.1.13 and its surroundings); nothing shared beyond standard names. The arrangement was not compared, since no layer was added, removed or reordered. The largest share of locators is Hewitt–Ross, which is not readable.

Research link: §§0.4 and 2.5 are the commutative inputs that LocallyCompactGroupsAndGleasonYamabe uses for the Gleason (1952)–Yamabe (1953) theorem and Hilbert's fifth problem (Montgomery–Zippin 1952; Tao 2012, Theorem 1.1.13). §2.7's pairs are those Bruhat (1961, §9) uses for p-adic representations. This rests on both READMEs and on tao2012hilbert5 and bruhat1961.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are stated in Hewitt–Ross (Springer, 1979 and 1970), Weil (Acta Math. 111, 1964) and Bruhat (Bull. Soc. Math. France 89, 1961, verified on Numdam). The textbook venues are as the README gives them.

## Not verifiable

- §2.5's locators (Morris, Ch. 6; Hewitt–Ross I, §§9 and 24; Deitmar–Echterhoff, Cor. 4.2.5–4.2.6): no legal copy; Hewitt–Ross and Deitmar–Echterhoff are recorded as uncertified, and Morris is not in the sources cache.

## Source issues

- none

## For the human reviewers

- none
