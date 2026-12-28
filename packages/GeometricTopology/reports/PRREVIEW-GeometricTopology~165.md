# Review of GeometricTopology (pull request #7657 at cc6e25f)
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `d4bfef3`: accepted. Both findings of the previous report are repaired: the claim about nonconstant depth functions in §1.6a now says "need not be PL", which is true, and the shared goals list is back to the base version, so the pull request changes nothing outside the roadmap folder and its own fingerprint record. One small correction on text this pull request does not touch, not blocking; no format note. The two Rourke–Sanderson locators of §1.6a remain uncertified, for the human reviewers.

## Deferred findings

- D01 — resolved: this head restores `goals/GRH-items.md` to the base version; the pull request's diff outside the folder and its fingerprint record is empty.

## C01 — Untouched text: `Suggested.lean`, line 184, restates the pinned slope-equivariance theorem

An implementer is asked for a theorem the library already has. The target `slopeEquivStd_congr` has the signature of `TauCeti.slopeEquivStd_congr` in `TauCeti/LowDimTopology/DehnSurgery/Slope.lean` (same binders `g : GL (Fin 2) ℤ`, `s : Slope (ℤ × ℤ)`, same equation), which the pin proves. This pull request neither changes nor affects the target. In a separate pull request, keep the statement in README §5.1, name the pinned declaration there on an `*In Tau Ceti:*` line, and drop the admitted restatement from `Suggested.lean`.

## Previous findings

- R01 — repaired: "which need not be PL for a nonconstant depth function (for `a(x) = x/4` on `[0, 1]` it is `x/4 + s − xs/2`, affine on no open set)", README §1.6a, lines 749–750.
- R02 — repaired: `goals/GRH-items.md` is the base version at this head (the deferred finding D01, resolved above); nothing outside the folder and the record file changes.
- C01 — repaired: the description now says "The pull request records this editorial change in `goals/fingerprint-changes/GeometricTopology-pl-boundary-pinned.toml`."
- C02 — not repaired: untouched text, written again as C01 above for a separate pull request.
- N01 — repaired: "SurgeryTheory consumes this roadmap, which needs none of its sections", README lines 11220–11221.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.6a, the pinned push "need not be PL for a nonconstant depth function" | `a(x) = x/4` on `[0,1]`; two-point base with depths `0`, `1/4` | first: `s' = x/4 + (1 − x/2)s`, mixed derivative `−1/2 ≠ 0`; second: fibres `s` and `s+1/4`, `1/4+s/2`, `s`, all affine | non-PL example and PL nonconstant example both exist; "need not" is exact | none |
| §1.6a, the pinned formula quoted | `push a s` at `0 ≤ s ≤ 1/2`, endpoints | `a + (1 − 2a)s`; at `s=0`: `a`; at `s=1/2`: `1/2`; matches `push_of_mem_Icc` in the pinned Brown collar file | quotation agrees with the pin | none |
| Scope and ownership, "needs none of its sections" | every occurrence of SurgeryTheory in the README | 2 occurrences: Downstream consumers and Scope and ownership; 0 on a `*Needs:*` line or in a Dependencies paragraph | true | none |
| Outside change | diff from the merge base outside the folder and the record | 0 files (was 1: `goals/GRH-items.md`, 4 insertions, 2 deletions) | repaired | none |

The rows for the untouched statements stand as in the previous review, of `d4bfef3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (Layer 1.6a bullet) | SurgeryTheory §1.2 | yes, on main: "1.2 Regular neighbourhoods and collars" | yes: regular neighbourhoods and collars in general | an ownership citation, not a prerequisite; §1.6a's own Needs cite no other roadmap |

- Source locators: none in the changed lines; the Hatcher locator (proof of Theorem 2.10, p. 112) beside them is unchanged and stands as checked before. Seeded sample: 0 of the 15 targets lie in the changed or affected passages.
- Library declarations opened at the pin: 2 (`push` and `push_of_mem_Icc` in `TauCeti/Geometry/Manifold/Boundary/Collar/Brown.lean`; `slopeEquivStd_congr` in `TauCeti/LowDimTopology/DehnSurgery/Slope.lean`).
- Cross-roadmap citations resolved: 1 (SurgeryTheory §1.2 on main; SurgeryTheory's `*Needs:*` lines cite GeometricTopology §§1.3, 1.5, 1.6, 2.1, 3.3, 3.4 and 11.3, the consumer direction).
- Automatic checks: all passed, including the targeted build, the dependency check, the section check and the supplier-gap check. Run again: `depcheck: 165 roadmaps, 1116 edges, 0 problem(s)`; `sections: 0 finding(s) against 9ba955ae56d7 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: `Suggested.lean` is unchanged since `d4bfef3`; it elaborates with exit code 0 and 40 `sorry` warnings, nothing else.
- Record: 11 layers of the merge base all kept, 1 heading added (§1.6a), 0 removed; 0 Lean declarations changed. Fingerprints: 1 transition, `GeometricTopology.commitf98bd9c3`, recorded and read as editorial; the unit gains three pinned declaration names and no target, so editorial is right.
- Pull request text: title and description read against this head; no sentence is contradicted (the description's "need not be PL for a nonconstant partition function" now matches the README) and no change is left unstated. Overlaps: no dropped or revision-only ids; the description states that whichever of two conflicting pull requests merges second is rebased.
- Filed text: none found.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs, SuturedManifoldsAndTautFoliations, TopologicalManifolds, SurfacesInFourManifolds and SurgeryTheory, as in the previous review; the change touches no ownership. GeometricTopology owns PL collars of finite combinatorial manifolds and their marked form; SurgeryTheory §1.2 owns general regular neighbourhoods and collar uniqueness.

Source independence: changed passages only; 2 passages compared with 1 source (Hatcher) and the pinned Brown collar file, none shared; Rourke–Sanderson has the largest share of the added locators (2 of 3), text unread; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: PL boundary collars and gluing supply the PL and triangulation comparisons of §§1.6 and 11.3 and the surgery foundations of SurgeryTheory §1.2. This is the role the READMEs assign to Rourke–Sanderson (1972), Chapters 2–3.

Scope: mainstream mathematics — the collar theorem, its pair form and the gluing of PL manifolds are textbook PL topology: Rourke–Sanderson, *Introduction to Piecewise-Linear Topology*, Springer Berlin Heidelberg 1972 (book, DOI 10.1007/978-3-642-81735-9, venue verified through Crossref). The change adds no new source.

## Filed text

Filed text: none found.

## Not verifiable

- Rourke–Sanderson, Chapter 2, Corollary 2.26, and Chapter 3, Corollary 3.17: settled as uncertified; no text was available, so neither locator nor wording was checked. The changed lines do not touch them.

## Source issues

- none

## For the human reviewers

- Rourke–Sanderson carries the collar statements of README §1.6a, lines 729–730. Its two locators and wording remain uncertified; the text was unavailable.
