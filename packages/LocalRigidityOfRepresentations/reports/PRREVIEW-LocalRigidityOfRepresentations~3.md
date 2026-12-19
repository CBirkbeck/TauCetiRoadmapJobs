# Review of LocalRigidityOfRepresentations (pull request #7194 at ef11137)
**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of the 18 lines changed since `7a35036`: both small corrections of the previous review are applied correctly (§3.3 and its Lean statement no longer assume characteristic zero, and §4.8 excludes `SL₂(ℝ)` and `SL₂(ℂ)` from the Garland–Raghunathan statement), and the changes introduce no new problem. There is no finding and no small correction; one format note is carried over, not blocking. As before, none of the cited texts could be read legally, so no locator was compared with a source; that is left for a human.

## N01 — "equivalently" in the Summary's third headline

At line 34, "(equivalently, for an irreducible `Γ`, provided `G` is not locally isomorphic to `SL₂(ℝ)`)" still reads as if the density hypothesis and irreducibility were equivalent; they are not (a product lattice in `SL₃(ℝ) × SL₃(ℝ)` satisfies the first vacuously and is reducible). "in particular" says what §4.6 proves.

## Previous findings

- none: the previous report (of `7a35036`) had no finding. Its other remarks:
- C01 (Garland–Raghunathan in §4.8) — repaired: "in groups of real rank one not locally isomorphic to `SL₂(ℝ)` or `SL₂(ℂ)`", now consistent with the clause on cusped hyperbolic 3-manifolds.
- C02 (characteristic zero in §3.3) — repaired: the Summary, §3.3, the ownership bullet, the module docstring and `isLocallyRigid_points_of_subsingleton_H1` all drop the hypothesis; `𝔽_p((t))` is added as an instance.
- N01 ("equivalently") — not applied: written again above as a format note.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.3 `isLocallyRigid_points_of_subsingleton_H1`, no `CharZero` | route over `𝔽_p((t))`; `𝔾_a`, `ℤ/p`; `𝔾_m`, `ℤ/n`, `p ∤ n`; `𝔾_a ⋊ 𝔾_m`, `ℤ` | pick `r = rank dΦ` components: level set `N` a manifold, `df` onto `T N`, `f` open (implicit function theorem only); `H¹ = k ≠ 0`; `Hom = μ_n(k)` discrete, `H¹ = 0`; `H¹ = k` | holds in every characteristic | repaired |
| 3.3 orbit differential in char. `p` | `g ↦ gρg⁻¹` at `1` | `X ↦ X − Ad ρ(γ)X`, image `B¹ = Z¹ = ker dΦ` (§1.4); no separability of `G → O` used, since the target is `Hom`, smooth at `ρ` | holds | none |
| 4.8 Garland–Raghunathan | `SL₂(ℝ)`, `SL₂(ℂ)` non-uniform | free lattice of rank `r`: `dim H¹ = 3r − 3 > 0`; cusped 3-manifold: `dim_ℂ H¹ ≥ k > 0`; both now excluded | consistent | repaired |
| Summary, lines 29–30 and 51–52; ownership bullet | against §3.3 | same hypotheses: complete nontrivially normed field, any characteristic | agree | none |

The rows of the previous review for the untouched statements stand as in that review, of `7a35036`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.8 | GeometricTopology §7.2 | yes (main) | yes | Mostow rigidity |
| 4.8 | GeometricTopologyPartII §3.2 (open head) | yes | yes | `dim X₀ = k`, the number of cusps |
| 4.8 (Needs, line 651) | LatticesInLieGroups §§4.2, 4.3 (open head) | yes | yes | Borel density, centralizer `Z(G)`, `ΓZ(G)` discrete; irreducible lattices |
| 3.3 | no other roadmap | — | — | Needs are §§1.3, 1.4, 2.1, 2.3 and Tau Ceti `TauCeti.PointTopology.topology`, `isEmbedding_coeFn` |

- Source locators checked against the text: 0 (see Not verifiable).
- Library declarations: the changed theorem elaborates at the pins without `[CharZero k]`; no other declaration changed.
- Cross-roadmap citations resolved again at this date: LatticesInLieGroups §§4.2–4.3 at the head of its open pull request (headings and statements read), GeometricTopologyPartII §3.2 at its open head.
- Dependency check: `depcheck: 51 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: five lines `UNRESOLVED: … LatticesInLieGroups §4.2 / §4.3: no roadmap has that name` (README lines 484, 590, 618, 652 twice); set aside, see below. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration: `lake env lean` on `Suggested.lean` gives eight `sorry` warnings and nothing else.
- `metadata.toml` now has `core = true` after `topic = "math.GR"`: right for a roadmap in group theory and geometry. Nothing changed outside the folder.
- The pull request's title and description agree with this head ("the analytic form over complete fields", the eight stated headlines, LatticesInLieGroups merging first).
- Overlap check: read LatticesInLieGroups (open head), SurfaceGroupCharacterVarieties (main), BallQuotientsAndComplexHyperbolicLattices (main), RealSemisimpleLieGroups (main), GeometricTopologyPartII (open head), as in the previous review; the change touches no shared object; nothing has two owners.

Source independence: changed passages only; 0 passages compared with 0 sources (no cited text was legally readable); largest share Raghunathan, 35 of 62 source mentions; contents not compared again, since the change adds, removes and reorders no layer.

Research link: §§1.2–1.4 extend the first-order deformation theory that Landesman–Litt use (MappingClassGroupsAndCanonicalRepresentations §1.3) and that GeometricTopologyPartII §3.3 uses for cusped hyperbolic 3-manifolds; Layer 4 is Weil's rigidity (Ann. of Math. 80, 1964), compared in §4.8 with Mostow and Garland–Raghunathan. This rests on the README and the two roadmaps read.

Scope: mainstream mathematics — headline targets are in Weil, Ann. of Math. 80 (1964), and Raghunathan, *Discrete Subgroups of Lie Groups*, Springer Ergebnisse 68 (1972), with Lubotzky–Magid, Mem. AMS 58 no. 336 (1985), and Goldman, Adv. Math. 54 (1984); venues verified from the DOI records (JSTOR, Springer, AMS, Elsevier). No cited author is the pull request's author.

## Not verifiable

- Weil 1964, p. 149 (cited in §3.3 for the lemma over any complete valued field): the text could not be read legally; the statement was checked by the argument in the table instead.
- Raghunathan, Remark 7.68 (cited in §4.8 for Garland–Raghunathan): paywalled; how the remark words the excluded groups is unchecked.
- All other locators: unreadable as in the previous review (Weil 1964, Raghunathan 1972, Lubotzky–Magid 1985, Goldman 1984).

Automatic checks set aside as false positives: the section check reports the five citations of LatticesInLieGroups §§4.2 and 4.3 as naming no roadmap, because it reads only the roadmaps on main; LatticesInLieGroups is a new roadmap in an open pull request, its §§4.2 and 4.3 exist at that head and state what is used, and the description names it as merging first.

## Source issues

- none

## For the human reviewers

- Not tested: none of the four sources could be read legally, including Raghunathan, which has the largest share (35 of 62 mentions). No locator, no wording and no comparison with Raghunathan's table of contents was checked.
- Licence: Goldman 1984 appears on what looks like the author's own university page under his initials; the sources service could not confirm that, so it stayed unread.
