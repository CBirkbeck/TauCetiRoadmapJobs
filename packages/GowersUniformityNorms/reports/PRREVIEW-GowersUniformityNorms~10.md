# Review of GowersUniformityNorms (pull request #7210 at f3055c9)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 9 lines changed since `5e144d1`, together with a first reading of the pull request's title and description against this head. The two small corrections of the previous review are both repaired, and the repairs agree with HostKraSeminormsAndCubeMeasures §4.1 at this head (its acting group, its hypotheses, its *Needs:* line and its Checks). The title and description describe the change to this folder correctly. There are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

The previous report had no findings (R); its two small corrections are accounted for here.

- C01 — repaired: the scope bullet now reads "by translations of a countable commutative group mapped densely into `G`, which is proved there (its §4.1)", which is the group of §4.1's standing `[CommGroup Γ] [Countable Γ]`.
- C02 — repaired: `## Downstream consumers` now says "HostKraSeminormsAndCubeMeasures consumes 0.1, 0.2, 3.2 and 3.3 in its §4.1 … its Checks also use 4.2", which is §4.1's *Needs:* line and the Checks that cite §4.2.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Downstream consumers: §4.1 identifies seminorms with the Gowers norms of 3.2 | `K = ZMod 2`, `Γ = ℤ`, `c 1 = 1`, `f = 1_{0}`, `k = 1`, `k = 2` | `k = 1`: both sides `\|∫f\| = 1/2`. `k = 2`: both sides to the 4th power `1/8` (Fourier `2·(1/2)⁴ = 1/8`) | holds |
| Same sentence: inner products | `K = ZMod 2`, `k = 1`, family `(f₀, f₁) = (1_{0}, 1_{1})` | cube measure is `μ⊗μ` (ergodic): `∫f₀ · conj ∫f₁ = 1/4`; Gowers inner product `𝔼_{x,h} f₀(x) conj f₁(x+h) = 1/4` | holds |
| Same sentence: dual functions of 3.3 | `K = ZMod 2`, `k = 1`, `f = 1_{0}` | both duals are the constant `∫f = 1/2`; pairing with `f` gives `1/4 = ‖f‖_{U¹}²` on each side | holds |
| Same sentence: "ergodic rotation" | trivial `c` on `ZMod 2`, `f = 1_{0}`, `k = 1` | not ergodic: seminorm `= ‖f‖_{L²} ≈ 0.707`; Gowers norm `1/2` | "ergodic" needed and present |
| Scope bullet: "countable commutative group mapped densely" | `ℤ → 𝕋` by an irrational `α`; `ℤ → ZMod N` by `1`; free group `F₂` | dense countable commutative images in the first two; `F₂` not commutative, now excluded by the wording, as in §4.1 | agrees with §4.1 |
| Sections named as consumed (0.1, 0.2, 3.2, 3.3, 4.2) | headings of this README | 0.1 Discrete cubes, 0.2 Measured abelian groups, 3.2 inner product and norm, 3.3 Dual functions, 4.2 Compact abelian groups: all present | ids resolve |

The rows of the previous review for untouched statements stand as in the previous review, of `5e144d1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (new sentence) | HostKraSeminormsAndCubeMeasures §4.1 | yes, at this head | yes: three bullets give the seminorm, the inner product and the dual function, for `K` compact metrizable, `c` of dense range, `k ≥ 1` | a consumer, not a supplier; its *Needs:* is "GowersUniformityNorms §§0.1, 0.2, 3.2, 3.3" |
| Scope, HostKraSeminormsAndCubeMeasures bullet | HostKraSeminormsAndCubeMeasures §4.1 | yes, at this head | yes: `Γ` countable commutative by its Conventions, dense range in §4.1 | wording now matches |

- Source locators checked against the text: none. The changed passages cite no source and no target of the seeded sample falls in changed or affected text.
- Library declarations opened at the pin: none; the change names none.
- Cross-roadmap citations resolved: HostKraSeminormsAndCubeMeasures §4.1 (statement, *Needs:* line, Checks), its Conventions on `Γ`, its supplier contract "From TauCetiRoadmap.GowersUniformityNorms" (§§0.1, 0.2, 3.2, 3.3, 4.2), and its Layer 1 Checks, which also mention §§3.2, 3.3 and 4.2 of this roadmap as comparisons.
- Dependency check: `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. HostKraSeminormsAndCubeMeasures is named as a consumer only.
- Section check: `sections: 0 finding(s) against f50dae0cdcdd`.
- Elaboration of `TauCetiRoadmap/GowersUniformityNorms/Suggested.lean` (unchanged by the pull request): 27 `sorry` warnings and nothing else.
- Automatic checks: all passed. Nothing changed outside the pull request's six named folders.
- Pull-request text against the head: it says the pull request adds three roadmaps and "adjusts the boundary sentences of three existing ones"; for this folder, that "the overview and the scope section … now name `HostKraSeminormsAndCubeMeasures` and its comparison theorem, and the downstream consumers name it with the sections it uses", and that "No section numbers change in these three". All hold: 14 insertions and 9 deletions against the base, in exactly those three passages; 0 headings and 0 Lean declarations removed or added; 8 layers kept with their titles; no supplier added or dropped.

Overlap check: read GowersInverseTheorem, NilsequenceEquidistribution, NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups, NilpotentLieHeightsAndFiltrations, AlmostPeriodicityAndBohrSets, BooleanFunctionAnalysis (as at the previous round; the change touches none of them). The one object the changed text concerns, the comparison of the Host–Kra seminorms of a rotation with Gowers norms, is owned by HostKraSeminormsAndCubeMeasures §4.1 and cited here; nothing else is shared.

Source independence: changed passages only; 2 passages compared with 0 sources (they cite none, only HostKraSeminormsAndCubeMeasures §4.1), none shared. Largest shares are Green–Tao 2010 and Kravitz–Kuca–Leng, about 8 each of about 23 locators in the layers. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 3, 4 and 6 are the Gowers-norm inputs that GowersInverseTheorem takes for the quasi-polynomial inverse theorem of Leng–Sah–Sawhney (2024). Layers 1, 3 and 5 state Appendix B of Green–Tao (2010), and HostKraSeminormsAndCubeMeasures §4.1 compares Layer 3 with the seminorms of Host–Kra (2005). This rests on the README's references and downstream consumers.

Scope: mainstream mathematics — Gowers, GAFA 11 (2001); Green–Tao, Ann. of Math. 171 (2010); Host–Kra, Ann. of Math. 161 (2005): venues verified through Crossref (DOIs 10.1007/s00039-001-0332-9, 10.4007/annals.2010.171.1753, 10.4007/annals.2005.161.397). The change adds no target or source. No cited author matches the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
