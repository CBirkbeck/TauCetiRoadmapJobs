# Review of HomogeneousDynamicsOnHyperbolicManifolds (pull request #7159 at d83a510)
**Verdict:** accepted

**Summary.** Accepted: the change since the previous review rewrites only the list of downstream consumers, and the three roadmaps it now names do cite the sections it gives. No statement changed and there is no finding. There are two small corrections (two labels in the new consumer bullet, and the `core` key of `metadata.toml`) and one format note carried from the previous review, none blocking; nothing is left for a human to decide.

## C01 — The new consumer bullet labels §4.4 and §6.3 by something other than what the consumer takes from them.

In `## Downstream consumers` (README lines 1076–1079) the bullet for SurfaceSubgroupsOfHyperbolicThreeManifolds reads "the spectral gap of finite-volume 3-manifolds (§4.4), exponential mixing (§§6.2, 6.3)". At its open head that roadmap takes from §4.4 the height function `ht` (its conventions say its height "is HomogeneousDynamicsOnHyperbolicManifolds §4.4's `ht`", and its supplier contract lists "§4.4 (heights)"); it never cites the spectral gap itself, which reaches it only through §6.2. And §6.3 is the effective equidistribution of horospheres and spheres, not exponential mixing; the consumer cites it once, in a Check, for the growth of the errors with the height. A reader who revises §4.4 or §6.3 would look for the wrong dependency.

Would read correctly as: "the height function of the cusps (§4.4), exponential mixing (§6.2), effective equidistribution (§6.3)".

## C02 — `metadata.toml` has no `core = true` line.

`TauCetiRoadmap/HomogeneousDynamicsOnHyperbolicManifolds/metadata.toml` is the single line `topic = "math.DS"`. The repository README on main ("Filing a roadmap") asks for `core = true` after the topic for roadmaps in geometry, topology and analysis, and the roadmaps this one builds on carry it there (ClassicalErgodicTheory, also `math.DS`; FuchsianOrbifolds; KleinianGroups). Without the key, workers that choose a roadmap for themselves pass this one over. The branch predates the convention (no `metadata.toml` at its merge base has the key), so the repair is one added line, `core = true`.

## N01 — The hypothesis of `totallyGeodesic_equidistribution` is written differently in the README and in Lean, and no sentence says they agree.

Carried from the previous review; §2.6 and the Lean file are unchanged. §2.6 assumes that `Γ ∩ gHg⁻¹` is a lattice in `gHg⁻¹`; the Lean statement assumes an `H`-invariant probability carried by the orbit `x H`. The two agree; one clause in §2.6 after the name would let a reader match them.

## Previous findings

- The previous report (of `5bc6b35`) had no finding: R01 and R02 of the round before it were recorded there as repaired, and the passages they concern (§§7.2, 7.3) are unchanged at this head.
- N01 (format note of the previous report) — not taken up: §2.6 still reads "`Γ ∩ gHg⁻¹` is a lattice in `gHg⁻¹`" with no clause relating it to the Lean hypothesis; written again above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.7 as used by GeometricallyFiniteKleinianGroups (`δ(Γ) = 2` for lattices) | `n = 3`, Poincaré series `Σ e^{−s d(x, γy)}` | `vol(B_R) = 4π∫₀^R sinh² = π(sinh 2R − 2R) ~ (π/2)e^{2R}`; count `~ c e^{2R}`; series converges iff `s > 2` | true; §2.7 covers every lattice, torsion allowed | none |
| 1.5 finite generation as used by GeometricConvergenceOfHyperbolicManifolds | lattice of `PSL(2, ℂ)` with torsion; `Γ = {1}` | §1.5: "every lattice of `G_2` and `G_3`", route through Macbeath's lemma with no torsion-free hypothesis; `{1}` is not a lattice (`m(ℍⁿ) = ∞`) | covers the use | none |
| 4.4 as used by SurfaceSubgroupsOfHyperbolicThreeManifolds | what §4.4 defines | `ht(x) = r` on cusps, `0` on the core, `vol{ht ≥ h} ≤ C e^{−(n−1)h}`; consumer cites `ht`, not `λ₁ > 0` | section supplies it; README label wrong | C01 |
| 6.3 label "exponential mixing" | heading and statement of §6.3 | §6.3: `|∫ψ(u) f(x u a_t) du − ∫ψ∫f| ≤ C e^{−δt} e^{k·ht(x)}…`: equidistribution with height-dependent error; mixing is §6.2 | label wrong | C01 |
| Kahn–Markovic "Theorem 4.2", "Lemma 4.4"; Kahn–Wright "Theorem 3.2" (named in the bullet) | the cached texts | KM2012 lines 2127 and 2193; KW2021 line 683: the numbers exist and are the mixing theorem, the connection lemma and the count of connections | true | none |

The rows for the untouched statements stand as in the previous review, of `5bc6b35`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | SurfaceSubgroupsOfHyperbolicThreeManifolds (consumer; open head) | yes | cites §§1.4, 1.5, 4.4, 6.2, 6.3, 7.1, 7.2, 7.4–7.7, and "§§6.2, 7.1–7.7" in its scope | §4.4 for heights, §6.3 in a Check: C01 |
| Downstream consumers | GeometricallyFiniteKleinianGroups (consumer; open head) | yes | its §5.1 and supplier contract cite §2.7 for `δ(Γ) = 2` | matches |
| Downstream consumers | GeometricConvergenceOfHyperbolicManifolds (consumer; open head) | yes | cites §1.5 for finite generation of lattices of `PSL(2, ℂ)` | matches |

- Source locators checked against the text this round: 3 (the theorem numbers named in the changed bullet).
- Cross-roadmap references resolved at the open heads: 3 consumers, all sections they cite here exist under those ids (§§1.4, 1.5, 2.7, 4.4, 6.2, 6.3, 7.1–7.7). The change adds no `*Needs:*` item and no supplier.
- Dependency check: `depcheck: 53 roadmaps, 183 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`. Sign check of the citations: `signs: 0 problem(s)`.
- Automatic checks: all passed at this head. No change outside the folder.
- Elaboration: `Suggested.lean` (unchanged since the previous review) elaborates at the pins with 12 `sorry` warnings and nothing else.
- Pull request text: title and description agree with this head; "which lie outside this roadmap" still holds, the consumers being named, not absorbed.
- `metadata.toml` compared with the suppliers' on main: C02.

Overlap check: read SurfaceSubgroupsOfHyperbolicThreeManifolds, GeometricallyFiniteKleinianGroups, GeometricConvergenceOfHyperbolicManifolds (open) at their heads this round, and SpecialFunctionsRankOneSymmetricSpaces, BallQuotientsAndComplexHyperbolicLattices, KleinianGroups (main) as in the earlier rounds; the change adds no object, so the owners stand: exponential mixing, lattice counting, finite generation of lattices and the Layer 7 counts → this roadmap, cited by the three open roadmaps and restated by none; Patterson–Sullivan theory and the critical exponent → GeometricallyFiniteKleinianGroups; `ℍⁿ`, `SO₀(n,1)`, spherical functions → SpecialFunctionsRankOneSymmetricSpaces; Selberg's lemma → BallQuotientsAndComplexHyperbolicLattices §6.3.

Source independence: changed passages only: 1 passage (the consumer list) compared with 2 sources (Kahn–Markovic 2012, Kahn–Wright 2021), none shared; largest share Kahn–Wright 2021, 7 of about 20 theorem-level locators; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: Layers 6 and 7 are the exponential-mixing and counting inputs of Kahn–Markovic's surface subgroup theorem (2012, Theorem 4.2, Lemma 4.4), of their proof of the Ehrenpreis conjecture (2015, Theorem 3.2, Appendix 2) and of Kahn–Wright's cusped theorem (2021, Lemma 3.1, Theorem 3.2); this rests on the sources read.

Scope: mainstream mathematics — the headline targets are stated in Kahn–Markovic, Ann. of Math. 175 (2012) and 182 (2015), Kahn–Wright, Duke Math. J. 170 (2021), and Eskin–McMullen, Duke Math. J. 71 (1993); venues as verified in the first round on the journal pages and arXiv journal references. The cited works' authors do not include the pull request's author.

## Not verifiable

- Eskin–McMullen 1993, Theorem 1.2 (docstrings of the statements of §2.6): no legal copy was found in the first round; unchanged since the previous review.
- Kahn–Wright, *Counting connections in a locally symmetric space*, Theorem 3.11 (§7.5): no legal source; unchanged since the previous review.

## Source issues

- none

## For the human reviewers

- none
