# Review of GowersUniformityNorms (pull request #7210 at 5e144d1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `f50dae0`. I checked the two rewritten boundary passages (the overview's paragraph on the ergodic neighbour, and the ClassicalErgodicTheory and HostKraSeminormsAndCubeMeasures bullets of the scope section) against HostKraSeminormsAndCubeMeasures §4.1 at this head, and tested the comparison they state on `ZMod 2`, including the case where the range is not dense. The new comparison is correct, and it repairs the old sentence, which had the uncountable group `G` acting on itself. There are no findings. There are two small corrections, both about how the text points at the new roadmap: the scope bullet credits §4.1 with a wider class of acting groups than it states, and the list of downstream consumers does not name the new consumer. Nothing is left for a human to decide.

## C01 — The scope bullet says §4.1 of HostKraSeminormsAndCubeMeasures handles "a countable group", but §4.1 is stated for countable commutative groups only

A reader who takes a non-abelian acting group will not find that case in the cited section. An example is the free group on two generators, sent densely into the 2-torus by two irrational rotations. In the scope section, lines 783–784, the bullet speaks of the action "by translations of a countable group mapped densely into `G`, which is proved there (its §4.1)". HostKraSeminormsAndCubeMeasures fixes `[CommGroup Γ] [Countable Γ]` in its Conventions. It also lists seminorms of actions of non-commutative groups as not part of that roadmap. §4.1 is stated under those Conventions.

The identity itself still holds for such a group, because the cube measures of a rotation depend only on the translations `c(Γ)`. So only the attribution is too wide. The smallest repair is to write "of a countable commutative group mapped densely into `G`".

## C02 — The downstream consumers do not name HostKraSeminormsAndCubeMeasures, which this pull request adds as a consumer

A reader of `## Downstream consumers` (lines 734–743) learns of GowersInverseTheorem and of the users of Layer 7, but not of the new roadmap. §4.1 of the new roadmap needs 0.1, 0.2, 3.2 and 3.3 of this roadmap, and its Checks use 4.2. The overview and the scope section already name it, so only this section is behind. One sentence would close the gap, for example: "HostKraSeminormsAndCubeMeasures §4.1 identifies the Host–Kra seminorms of an ergodic rotation of a compact metrizable abelian group with the Gowers norms of 3.2, using 0.1, 0.2, 3.2 and 3.3."

## Verified sound

Previous findings: the previous report (of this roadmap's original pull request, at `5178f29`) raised no finding, small correction or format note, so there was nothing to repair.

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Overview: §4.1 identifies the seminorms with Layer 3 Gowers norms for ergodic rotations | `K = ZMod 2`, `Γ = ℤ`, `c 1 = 1`, `f = 1_{0}`, `k = 1` | `μ^[1] = μ⊗μ` (ergodic), so `\|\|\|f\|\|\|₁ = \|∫f\| = 1/2`; `gowersNorm 1 f = \|∫f\| = 1/2` | holds |
| Same, `k = 2` | same data | `μ^[2]` uniform on 8 parallelograms, product 1 only at `x = h₁ = h₂ = 0`: `1/8`; Gowers `1/8`; Fourier `2·(1/2)⁴ = 1/8` | holds |
| Scope bullet: density of `c` is required | trivial `c` on `ZMod 2`, `f = 1_{0}`, `k = 1` | invariant σ-algebra is everything: `\|\|\|f\|\|\|₁² = ∫\|f\|² = 1/2`, norm ≈ 0.707; `gowersNorm 1 f = 1/2` | "densely" needed and present |
| Scope bullet: "a countable group" against §4.1 | free group `F₂ → 𝕋²`, generators to `(α,0)`, `(0,β)`, α, β irrational | §4.1 requires `[CommGroup Γ]`: not covered; cube measures depend only on `c(Γ)`, so the identity holds | true, too wide a citation: C01 |
| "compact metrizable" against this roadmap's "second-countable compact Hausdorff" | `𝕋 = AddCircle`, `ZMod N` | compact Hausdorff: metrizable ⟺ second countable; dense countable subgroup `ℤα` (α irrational) exists | agree |
| Old sentence replaced (`G` acting on itself) | `G = 𝕋` | `𝕋` is uncountable; HostKra requires `[Countable Γ]`; new text uses a countable dense group | repair correct |
| Range of `k` | `k = 0` | this README: every norm theorem assumes `1 ≤ k`; §4.1 assumes `k ≥ 1` | consistent |
| "proved there … from Layer 3 of this roadmap" | §4.1 *Needs:* line | cites this roadmap §§0.1, 0.2, 3.2, 3.3 | true (Layer 0 as well) |
| Downstream consumers against the new consumer | HostKra §4.1 *Needs:* and Checks | uses 0.1, 0.2, 3.2, 3.3, 4.2; section names only GowersInverseTheorem and Layer 7 users | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Overview, ergodic neighbour (lines 49–52) | HostKraSeminormsAndCubeMeasures §4.1 | yes, at this head | yes: `K` compact metrizable, `c` with dense range, `k ≥ 1`, `f ∈ L^{2^k}` | named as a neighbour and consumer, not a supplier |
| Scope, HostKraSeminormsAndCubeMeasures bullet (lines 781–785) | HostKraSeminormsAndCubeMeasures §4.1 | yes, at this head | for commutative `Γ` only | C01 |
| Scope, ClassicalErgodicTheory bullet (line 780) | ClassicalErgodicTheory (factor maps, §0.1) | yes, on main and at this head | yes | wording unchanged, sentence on Host–Kra moved to the next bullet |

Downstream use: not rerun. The change alters no target, and the statements the roadmap exists for (the Layer 3 norms that GowersInverseTheorem consumes) are untouched.

- Source locators checked against the text: none. The changed passages cite no source, and none of the seeded sample (0.1–7.2) falls in changed or affected text.
- Library declarations opened at the pin: none needed. The change names none.
- Cross-roadmap citations resolved: HostKraSeminormsAndCubeMeasures §4.1, its Conventions, its scope section and its supplier contract "From TauCetiRoadmap.GowersUniformityNorms" (§§0.1, 0.2, 3.2, 3.3, 4.2, all present here); ClassicalErgodicTheory at this head.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`. HostKraSeminormsAndCubeMeasures is named as a consumer, not as a supplier, so no edge of this roadmap points to a roadmap off `main`.
- Elaboration of `TauCetiRoadmap/GowersUniformityNorms/Suggested.lean` (unchanged): 27 `sorry` warnings and nothing else. The signature report's dropped binders are all on `def`s except `[DecidableEq A]` on `exists_freimanIso_finite`, which the statement does not use.
- Automatic checks: all passed. The bare `import Mathlib` note is not a remark. No file outside the pull request's six named folders changed.
- Pull-request text read against the head: the description says the overview and scope section "now name `HostKraSeminormsAndCubeMeasures` and its comparison theorem" and that no section numbers change. Both hold: 0 headings removed or added, 8 layers kept with their titles.
- Overlap: #5417 also changes this folder and merges cleanly with this head.

Overlap check: read GowersInverseTheorem, NilsequenceEquidistribution, AlmostPeriodicityAndBohrSets, NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups, NilpotentLieHeightsAndFiltrations. The one object the change touches, the comparison of the Host–Kra seminorms of a rotation with Gowers norms, is owned by HostKraSeminormsAndCubeMeasures §4.1 and cited here; nothing else is shared. A search of all open heads and `main` for Host–Kra seminorms found one other attribution: PolynomialOrbitsAndCubeGroups (open), line 783, still assigns them to ClassicalErgodicTheory. That is another roadmap's text and not a remark here.

Source independence: changed passages only; 2 passages compared with 0 sources (they cite none, only HostKraSeminormsAndCubeMeasures §4.1), none shared. Largest shares are Green–Tao 2010 and Kravitz–Kuca–Leng, about 8 each of about 23 locators in the layers. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 3, 4 and 6 are the Gowers-norm inputs that GowersInverseTheorem takes for the quasi-polynomial inverse theorem of Leng–Sah–Sawhney (2024). Layers 1, 3 and 5 state Appendix B of Green–Tao (2010), and HostKraSeminormsAndCubeMeasures §4.1 compares Layer 3 with the seminorms of Host–Kra (2005). This rests on the README's references and downstream consumers.

Scope: mainstream mathematics — Gowers, GAFA 11 (2001); Green–Tao, Ann. of Math. 171 (2010); Host–Kra, Ann. of Math. 161 (2005): venues verified through Crossref (DOIs 10.1007/s00039-001-0332-9, 10.4007/annals.2010.171.1753, 10.4007/annals.2005.161.397). The change adds no target or source. No cited author matches the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
