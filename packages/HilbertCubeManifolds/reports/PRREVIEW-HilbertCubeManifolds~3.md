# Review of HilbertCubeManifolds (pull request #7209 at 0b9ba33)
**Verdict:** accepted

**Summary.** Accepted: the 21 changed lines add the locators the previous review asked for in §§1.2, 4.1, 6.1 and 6.2, change no statement, and say for which case each cited paper proves its part; nothing in them contradicts the layers. No finding and no small correction; two format notes, neither blocking. The new locators (Anderson–Schori, Chapman, West 1970, Keller) could not be read against their texts, and the item for the human reviewers stands: the most-cited sources were not readable, so wording and arrangement were compared with Toruńczyk 1980 only.

## N01 — The Needs line of §2.1 may lack §1.2

Unchanged from the previous review. "`Q` and every Q-manifold have the disjoint cells property" (§2.1, line 192) has no route; for a general Q-manifold the evident one is `M ≅ M × Q`, which is §1.2, and the Needs line (line 196) lists §1.1 only. Add §1.2, or say which route is meant.

## N02 — Klee is named in §6.2 without a locator

§6.2 (line 540) states Keller's theorem "in the form of Klee" and now locates Keller (§6, p. 756); Klee's paper is in the references but the statement gives no theorem or page of it for the locally convex form. A number there would complete the repair.

## Previous findings

The previous report had no finding; its two other remarks are accounted for here.

- C01 — repaired (one residue, N02): §1.2 "Anderson and Schori, …, Theorem II, for `M × Q ≅ M`; Chapman, …, Theorem 15.1"; §4.1 "West, …, Theorem 4.2 for the homeomorphism `|L| × Q ≅ |L'| × Q`"; §6.1 names the paper and its factors; §6.2 "§6, p. 756, for `E = ℓ²`".
- N01 — not repaired: line 196 still reads "*Needs:* HilbertCubeAndZSets §1.1; AbsoluteRetractsAndExtensors §§2.1, 2.3; §1.1." Carried as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.2 stability, with the new scoping "Theorem II, for `M × Q ≅ M`" | `M = Q`; `M = ∅`; `ℝ` for `M` | interleaving with `k` coordinates fixed is within `Σ_{n≥k} 2⁻ⁿ⁻¹ = 2⁻ᵏ` of the projection; ∅ trivial; `ℝ × Q ≇ ℝ`. A homeomorphism alone is weaker than the near-homeomorphism, as the text now says | holds | — |
| §4.1 West's theorem, with "Theorem 4.2 … when `L` collapses to `L'`" | `L` a simplex, `L'` a vertex; dunce hat `D` | `Iⁿ × Q ≅ Q = pt × Q`; `D` is contractible, not collapsible, but `D × I` collapses, so `D × Q ≅ D × I × Q ≅ Q`: the cited case feeds the statement, and is not claimed to be it | holds | — |
| §6.1 products, with "for factors `X n` with `X n × Q` homeomorphic to `Q`" | all `X n` triods; all points; circles | triod `× Q ≅ Q`, product `≅ Q`; point `× Q ≅ Q` but the product is a point, excluded by "at least two points" in the statement; `S¹ × Q ≇ Q`. With §4.2 item 8 the cited case covers every compact AR | holds | — |
| §6.2 Keller, with "§6, p. 756, for `E = ℓ²`" | page against the reference entry; `K` in a finite-dimensional subspace | 756 lies in 748–758; a finite-dimensional `K` is excluded by the hypothesis; the locally convex form reduces to `ℓ²` by the affine embedding target | holds | N02 |

The rows for the untouched statements stand as in the previous review, of `6e363da`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | HilbertCubeAndZSets §1.1 | yes | yes | reindexing, `ρ` |
| 1.2 | CellLikeMapsAndNearHomeomorphisms §1.1 | yes | yes | near-homeomorphisms |
| 1.2 | CellLikeMapsAndNearHomeomorphisms §1.2 | yes | yes | convergence criterion |
| 1.2 | CellLikeMapsAndNearHomeomorphisms §1.3 | yes | yes | Bing's criterion |
| 4.1 | HilbertCubeAndZSets §1.1 | yes | yes | — |
| 4.1 | HilbertCubeAndZSets §3.1 | yes | yes | — |
| 4.1 | CellLikeMapsAndNearHomeomorphisms §1.3 | yes | yes | — |
| 4.1 | CellLikeMapsAndNearHomeomorphisms §1.4 | yes | yes | inverse limits |
| 4.1 | CellLikeMapsAndNearHomeomorphisms §4.3 | yes | yes | mapping cylinders |
| 4.1 | AbsoluteRetractsAndExtensors §3.4 | yes | yes | this head adds "the cone of the empty space is a point", which agrees with §4.2 item 3 here |
| 4.1 | AlgebraicTopology §8.11 (main) | yes | yes | metric realization |
| 6.1 | AbsoluteRetractsAndExtensors §1.4 | yes | yes | countable products |
| 6.2 | AbsoluteRetractsAndExtensors §1.2 | yes | yes | its ball sentence changed (radii); the convex-set statement used here did not |
| 6.2 | HilbertCubeAndZSets §1.1 | yes | yes | convex model |

- Source locators checked against the text: 0 of the 4 new ones (see Not verifiable); the page 756 was checked against the reference entry's range only.
- Supplier changes since `6e363da` read in full: AbsoluteRetractsAndExtensors (Conventions on simplicial complexes, §§1.2, 3.1, 3.3, 3.4, 4.3, its Lean file) and HilbertCubeAndZSets (§3.2 Check). None changes a statement this roadmap uses.
- Cross-roadmap citations resolved: the 14 rows above, at this head and on main.
- Elaboration: `lake env lean` on `Suggested.lean` gives 20 `sorry` warnings and nothing else; the file did not change.
- Automatic checks: the worker's run passed all of them. Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Nothing changes outside the five folders the pull request adds.
- Pull request text: the title and the paragraph on this roadmap agree with this head; the change since `6e363da` adds locators only and alters nothing they describe.

Overlap check: read WhiteheadTorsionAndSCobordism, TopologicalManifolds (the on-main lists are empty); WhiteheadTorsionAndSCobordism cites this roadmap for Q-manifolds, cell-like maps between them and Edwards's theorem (owner: HilbertCubeManifolds); TopologicalManifolds excludes Hilbert cube manifolds; nothing else shared.

Source independence: changed passages only: 4 passages (the citations of §§1.2, 4.1, 6.1, 6.2), each a locator with a scoping clause of the roadmap's own; their sources (Anderson–Schori 1969, Chapman 1976, West 1970, Keller 1931) could not be read, so none was compared with a text; no layer added, removed or reordered; largest share West1977, about 12 of about 49 locators, not readable.

Research link: Layers 3–5 are Toruńczyk's characterisation (Toruńczyk 1980) on West's resolution of compact ANRs (West 1977); Toruńczyk applies it to the Curtis–Schori hyperspace theorem (his Appendix); Chapman's topological invariance of Whitehead torsion uses §§1.1, 3.1, 4.2 (WhiteheadTorsionAndSCobordism §§4.1–4.2). Rests on Torunczyk1980 and that README.

Scope: mainstream mathematics — Toruńczyk, Fund. Math. 106 (1980), read on the journal's scan; West, Ann. of Math. 106 (1977), Chapman, AMS CBMS 28 (1976), West, Trans. AMS 150 (1970), verified from Toruńczyk's reference list; general topology, in Mathlib's reach (`ChartedSpace`, `unitInterval`); no cited source is the author's.

## Not verifiable

- Anderson–Schori 1969, Theorem II, and West 1970, Theorem 4.2 and the three cases named in §6.1 (Trans. AMS): ams.org returned HTTP 403 again.
- Chapman 1976 (CBMS 28), Theorem 15.1: no open copy.
- Keller 1931, §6, p. 756: cited by locator only; no open text reached.
- As in the previous review: van Mill 1989, Sakai 2020, West 1977, Miller 1976, Klee 1955, West 1971, 1974, 1975.

Automatic checks set aside as false positives: a rerun of the checks on this folder alone reports the pull request's four other roadmap folders as changes outside the folder; they are the pull request's own new roadmaps, each with its own review.

## Source issues

- **Error** in Torunczyk1980 at §1, item (E), p. 34: the source says every contractible Q-manifold is homeomorphic to the Hilbert cube, which fails for the noncompact `Q × [0, 1)`; it should be every compact contractible Q-manifold; affects nothing.

## For the human reviewers

- Not tested: the most-cited source, West 1977 (about 12 of about 49 locators), and its contents could not be read, nor could van Mill 1989 or Sakai 2020. The wording and arrangement checks ran against Toruńczyk 1980 only.
