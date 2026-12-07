# Review of Orbifolds (pull request #4352 at cdf5b6b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `5bf1356`. The change replaces "moment" by "momentum" in two sentences of the ownership paragraph of `TauCetiRoadmap/Orbifolds/README.md`; both sentences were read against the sections they cite (§§1.4, 4.2, 7.3 here, HamiltonianReduction R3 and ConvexityToric Layer 4 at this head) and remain true, no layer, item or Lean declaration changes, the dependency check reports no problem and `Suggested.lean` elaborates with `sorry` as its only warning. There is no finding and no small correction; one format note, not blocking. One point is left for a human: the pull request also edits the README of a completed roadmap.

## N01 — "its momentum, kernel and descent application" no longer says momentum of what

In the paragraph "Owned elsewhere and applying this roadmap" (README line 1776), the bare "moment" stood for the moment map of the level; after the rename the list reads as if a momentum were one of R3's objects. HamiltonianReduction §R3.0 at this head calls the three items the momentum map differential identity, the kernel formula and the form descent, so "its momentum map, kernel and descent application" would match it. Offered, not required.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed sentence: R3 owns its level presentation, restricted form and identification with §1.4 and §4.2 (line 1775) | `S¹` on `S³`, weights `(a, b)` coprime; weights `(2, 2)` | §1.4: stabilizers `ℤ/a`, `ℤ/b`, trivial; `(2,2)`: `ℤ/2` everywhere. R3.0e Check: `ℤ/p`, `ℤ/q`, trivial; `(2,2)`: `ℤ/2` everywhere | agree; R3.0e claims the restriction, descent and identification as its own | none |
| Changed sentence: no second momentum map, reduction or toric classification here (§7.3, line 1782) | search of the folder for "moment"; §7.3 on the trivial gerbe `K × N ⇒ N` | "moment" occurs only in the two changed lines; `∫_full = (1/|K|)∫_N`, `∫_effective = ∫_N`, ratio `|K| = k` | true; §7.3's formula `∫_effective = k · ∫_full` holds on the instance | none |
| §4.2 invariant forms (cited by the changed text) | `[ℝ/(ℤ/2)]`, `x ↦ −x` | pullback of `g(x) dx` is `−g(−x) dx`: invariant iff `g` odd; `d(x²) = 2x dx` invariant; `dx ↦ −dx` | Check true | none |
| "Both consume this roadmap, and this roadmap takes no input from either" (same paragraph) | every `*Needs:*` line naming either roadmap | none in Orbifolds; dependency check: 51 roadmaps, 233 edges, 0 problems | true | none |
| Headline: Yang's theorem, `isTriangulable_orbitRel_quotient` (§3.1) | `M = ∅`; `K = 1`, `M = ℝ` | empty quotient = realization of the empty complex; `ℝ` triangulated with vertex set `ℤ`, fits the `Type 0` index | consistent with `TauCeti.IsTriangulable` | none |

- Source locators checked against the text: 2 (Yang1963 line 119, Theorem on printed p. 407; Verona1980 lines 512–519, Corollary 3.8 on printed p. 443). The seeded sample has no target in the changed or affected passages.
- Library declarations opened at the pin: 1 (`TauCeti.IsTriangulable`, `TauCeti/Topology/Triangulable/Basic.lean`).
- Cross-roadmap citations resolved at this head: HamiltonianReduction §R3.0, §R3.0e; ConvexityToric Layer 4 (§§4.1–4.2) and its scope paragraph; the former-label table (O1.4, O2, O4.2, O7) still resolves their citations of this roadmap.
- Record: the README at the merge base and at the head have the same 7 layers, headings and items; the diff is two words.
- Dependency check output: `depcheck: 51 roadmaps, 233 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at the single theorem; its elaborated type keeps all binders (`#check` signature compared with §3.1). No declaration changed, so no one-tactic probe was needed.
- Pull request text: title and description agree with the folder's change (Orbifolds is named; the bare "moment" → "momentum" rule is stated; Lean identifiers unchanged).
- Overlap check: read StringOrientation, ImplicitAtlases, HamiltonianReduction; nothing shared (StringOrientation cites Orbifolds for the manifold diffeology, ImplicitAtlases leaves orbifold geometry and integration to Orbifolds, HamiltonianReduction owns its Hamiltonian restriction and descent and cites O1.4, O2, O4.2). The other open pull requests that conflict with this one conflict in other folders, not in this one.

Source independence: 2 passages compared with 0 sources (changed passages only: the two changed sentences are ownership bookkeeping citing no source), none shared; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap builds proper étale groupoid presentations of orbifolds, their rational and de Rham comparisons and Yang's triangulation theorem (Yang 1963, proved by Verona 1980), following Moerdijk 2002 and Moerdijk–Pronk 1997/1999; these feed Hamiltonian reduction at locally free levels and Duistermaat–Heckman applications. Rests on the README and its sources.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders flagged the one-word rename in the README of the completed roadmap AnalyticToricGeometry; that is a roadmap folder, the description names it as part of the rename, and the changed sentence stays true. It is passed to the human reviewers below rather than raised against this folder.

## Source issues

- none

## For the human reviewers

- Scope of the edit: the pull request changes one word ("moment maps" → "momentum maps") in `Completed/AnalyticToricGeometry/README.md`, a completed roadmap outside the active folders; the description names it. Whether a completed roadmap's README takes a terminology rename is yours to decide.
- Terminology: the README now says "momentum map" while the pinned Tau Ceti declarations keep `IsMomentMap` and similar names (description, "Unchanged"). Whether prose and Lean names may differ until a library rename is a project decision.
