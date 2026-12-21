# Review of GeometricTopology (pull request #7660 at 2303059)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `8c9484b`. The one added section, §1.7.1a (a connected triangulated PL surface with nonempty boundary and Euler characteristic `1` is a PL disc), is true as stated, and its route through §§1.7, 11.2.1 and 11.3 is sound. Its Checks and its dunce-hat remark are correct, and no other roadmap, and nothing in Mathlib or Tau Ceti at the pins, already states it. Accepted, with one small correction (the hypothesis that the boundary is connected follows from the others) and one format note, neither blocking; one question for the author about the description; nothing for a human to decide.

## C01 — The hypothesis that the boundary is connected follows from the other hypotheses of §1.7.1a

As written (lines 881–882, "with nonempty connected boundary and Euler characteristic `1`"), the test asks a consumer to prove that the boundary is one circle. Such a proof is never needed. By the Euler characteristic formula of §1.7.1 item 2, `χ = 2 − 2p − q − r` for `p` handles, `q` crosscaps and `r` boundary circles. With `χ = 1` this gives `2p + q + r = 1`, so `r ≥ 1` forces `p = q = 0` and `r = 1`. The only connected compact surface with `χ = 1` and nonempty boundary is the disc, and the one with empty boundary is `ℝP²`. The statement stays true without "connected", and its proof sketch reads the same. You could write "with nonempty boundary", and perhaps add "(the boundary is then a single circle, by the classification)". Alternatively, keep the hypothesis and note in one clause that it is redundant.

## N01 — Neither Check shows that the boundary or connectedness hypothesis is needed

Both Checks fail the hypotheses at `χ` already (the Möbius band and the annulus have `χ = 0`). Two Checks would each fail exactly one hypothesis:
- the six-vertex `ℝP²` (`6 − 15 + 10 = 1`, empty boundary) shows that "nonempty boundary" cannot be dropped;
- a disc disjoint from a torus (`χ = 1 + 0 = 1`, one boundary circle) shows the same for connectedness of the realization.

## Questions for the author

- The description says that both sections are used by Dorn–Douglas's *Framed combinatorial topology* (arXiv:2112.14700). Which of their statements uses the surface disc test? I searched their arXiv v1 text: it never mentions the Euler characteristic or the classification of surfaces, and its PL-cell result (Corollary 3.36) goes through shellability. A pointer to the consuming roadmap or statement would settle where §1.7.1a is used. No open roadmap pull request cites §1.7.1a yet.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.7.1a: connected PL surface, `∂ ≠ ∅`, `χ = 1` ⇒ PL disc | orientable `(g, b)`; nonorientable `(k, b)`, `k ≥ 1` | `2 − 2g − b = 1` ⇒ `(0, 1)`; `2 − k − b = 1` ⇒ `(1, 0)`, excluded by `∂ ≠ ∅` | true | C01 (connected `∂` redundant) |
| §1.7.1a: each hypothesis needed? | `ℝP²`; disc ⊔ `T²`; dunce hat; Möbius band | `χ = 1`, `∂ = ∅`; `χ = 1`, one circle, disconnected; `χ = 1`, not a manifold; `χ = 0` | boundary, connectedness and manifold hypotheses all needed | N01 |
| §1.7.1a Check 1 | Möbius band; annulus | `χ = 0`, `b = 1`; `χ = 0`, `b = 2` | true; both fail `χ = 1` | none |
| §1.7.1a Check 2 | cone on an `n`-gon, `n ≥ 3` | `V − E + F = (n + 1) − 2n + n = 1`; boundary the `n`-gon | true | none |
| §1.7.1a remark: contractible does not suffice | dunce hat (§11.5, pattern `a a a⁻¹`) | contractible, so `χ = 1`; edges in 2 or 3 triangles, not a manifold | true | none |
| §1.7 classification as used (cited) | `S²`, `T²`, `ℝP²`, annulus, Möbius band, disc | `χ` = 2, 0, 1, 0, 0, 1; `b` = 0, 0, 0, 2, 1, 1 | agrees with §1.7 Checks and §1.7.1 item 2 formula | none |
| §11.2.1 item 4 (cited): PL surface ⇒ compatible smooth structure, Hauptvermutung | Hatcher, torus trick, §1, p. 2 | states that smooth and PL agree in dimension two (as well known); Theorems A and B as 11.2.1 gives them | supports item 4 as cited | none |
| §11.3 (cited; seeded sample) | Manolescu, arXiv 1607.08163, §2: closing diagram; Example 2.2 | PL∖smooth from dim 8; triangulated∖PL from dim 5 (`E8 × S¹`); cone-point link `ΣX` | matches 11.3 bullets and Check | none |
| §1.7.1a in Lean (probe statement) | `IsCombinatorialManifold K 2`, finite faces, connected `Realization K`, `manifoldBoundary K ≠ ⊥`, `eulerChar (Realization K) = 1` ⇒ `IsCombinatorialBall K 2` | elaborates at the pins; only `sorry` warning; no further hypothesis needed | statable on native carriers | none (not a headline) |
| Euler characteristic reading | homological `χ` of `Realization K` vs `V − E + F` | equal at the pin: `AbstractSimplicialComplex.eulerChar_realization` | the two readings agree | none |

- Downstream use: the surface disc test (§1.7.1a), 6 clauses:
  - finite complex → Mathlib `AbstractSimplicialComplex` with `Finite (TauCeti.SetLike.Face K)`;
  - compact PL `2`-manifold → `PreAbstractSimplicialComplex.IsCombinatorialManifold K 2` (§11.3; §1.7.1 item 1);
  - connected → Mathlib `ConnectedSpace`;
  - nonempty boundary → `PreAbstractSimplicialComplex.manifoldBoundary` (§11.3);
  - `χ = 1` → `TauCeti.eulerChar` with `AbstractSimplicialComplex.eulerChar_realization`;
  - PL homeomorphic to `Δ²` → `IsCombinatorialBall K 2`, through §§1.7, 11.2.1 item 4 and 11.3.
- Record: the README at `8c9484b` against the head: 17 lines inserted, 0 deleted; no layer, section, item or tag removed or renumbered; metadata `core = true`, unchanged.
- Citations of the changed section: §§1.7, 1.7.1, 11.2.1 and 11.3 on its *Needs:* line, and §11.5 in a remark outside it. All are this roadmap's own, and each states what is used: classification; finite polyhedral surfaces as PL 2-manifolds, with the `χ` formula; PL smoothing and the Hauptvermutung; boundary of combinatorial manifolds; dunce hat. No other roadmap is cited, so no supplier table is needed.
- Library opened at the pins (Tau Ceti):
  - `AlgebraicTopology/SimplicialComplex/Realization/CWComplex/EulerCharacteristic.lean` (`eulerChar_realization`, `instFiniteCWTypeRealization`);
  - `AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean` (`eulerChar`);
  - `AlgebraicTopology/SimplicialComplex/CombinatorialManifold/Boundary.lean` (`manifoldBoundary`) and `Basic.lean` (`IsCombinatorialBall`, `IsCombinatorialManifold`);
  - `LowDimTopology/Surface/Disk.lean`, which has no disc-recognition theorem: no duplication.
- Overlap check: I read the summary of GeometricTopologyPartII, and searched TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations, SurfacesInFourManifolds, DehnSurgeryIntersectionGraphs and GraphManifolds, plus every open head and main, for a recognition of the disc among triangulated surfaces: nothing shared. The other open pull requests revising GeometricTopology add §§1.6a, 2.1a and 11.1b, and the heads merge cleanly with this one. #1791's conflict lies in a BelyiMaps file this pull request does not touch.
- Automatic checks, my own run at this head:
  - dependency check: "66 roadmaps, 243 edges, 0 problem(s)", with no UPWARD or CYCLE line;
  - section check: "0 finding(s) against 8c9484b1fba1";
  - gate: every key 0 except outside-folder, which counts the AlgebraicTopology README; that folder is this pull request's own, so the count is no defect;
  - fingerprints: no unit of the folder changes;
  - elaboration: `lake env lean` of `Suggested.lean` (unchanged by the pull request) exits 0, with 40 `sorry` warnings and nothing else.
- Source locators checked: Hatcher, torus trick §1 and Theorems A and B; Manolescu §2 (closing diagram, Example 2.2); Dorn–Douglas, introduction and searches for the Euler characteristic, shellability and surfaces.
- Filed text: none found.

Source independence: changed passages only; the added section (statement, remark, two Checks) compared with 3 sources (Hatcher, torus trick §1; Manolescu §2; Dorn–Douglas introduction): no shared wording. The change adds no source locator. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap's layers state research results its sources give: Property P (Kronheimer–Mrowka 2004), the Conway knot not slice (Piccirillo 2020), the triangulation conjecture (Manolescu 2016), virtual Haken (Agol 2013). §1.7.1a is the disc case of §1.7's surface classification, contrasted with Zeeman's dunce hat (§11.5). Rests on the README.

Scope: mainstream mathematics — §1.7.1a is the disc case of §1.7's surface classification (Hirsch, *Differential Topology*, Springer GTM 33, 1976, Chapter 9); the dunce hat is Zeeman's (Topology 2, 341–358); both venues checked on Crossref. Roadmap on main; one corollary section added, no new source, none by the author.

## Filed text

Filed text: none found.

## Not verifiable

- Hirsch, *Differential Topology*, Chapter 9, Theorems 3.5–3.11 (§1.7's classification, which §1.7.1a rests on): recorded as uncertified (paywalled); not opened.
- Munkres, Theorems 10.5 and 10.6, Whitehead 1940 and Rourke–Sanderson, Chapter 3 (locators of §11.3, cited by the change): no copy in the roadmap's source cache. This review fetches nothing into a manifest, and the change does not alter §11.3.
- The other targets of the seeded sample (1.3, 1.6, 2.1, 4.2.1, 4.3.5, 4.3.6, 4.4, 4.4.2, 4.5, 4.5.1, 4.7.2, 4.7.4, 4.7.5, 4.11.3) lie outside the changed and affected text, so this review of the change did not check them.

## Source issues

- none

## For the human reviewers

- none
