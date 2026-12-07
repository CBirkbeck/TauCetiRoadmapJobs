# Review of FuchsianOrbifolds (pull request #4172 at 4e1efbc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `f141f54`. The one changed paragraph, Layer 2's Dependencies, now cites §§3.1, 3.2 and 3.4 with Convention 6 instead of the whole of Layer 3. Each cited section supplies a cusp notion that one of §§2.2, 2.5 and 2.6 uses in its statements, and at the pinned Tau Ceti none of the files behind these notions imports a polygon, so the layer-level cycle through §3.3 is gone and no section-level cycle replaces it. Accepted, with one format note and no finding or small correction (the previous review had no finding to repair); two standing items are left to the human reviewers, about sources the change does not cite.

## N01 — The changed sentence names only the cusp points of §3.1, but §§2.5 and 2.6 also use its cusp orbits

`SidePairing.finite_cuspOrbit` (§2.5) and `natCard_cuspOrbit_of_doubleTriangle` (§2.6) conclude about `Γ.CuspOrbit`, the cusp-orbit type of §3.1. In Layer 2's Dependencies (line 563), "the cusp points and cusp orbits of §3.1" would name both; the section cited is already the right one.

## Verified sound

| Statement | Instances | Values computed (README side / pin or computation) | Result |
|---|---|---|---|
| Layer 2 Dependencies (changed): §§3.1, 3.2, 3.4 cover the cusp statements of §§2.2, 2.5, 2.6 | §2.2 locally-finite theorem; §2.5 cusp-datum, cycle and meridian theorems; §2.6 cusp count | Hypotheses/conclusions use `IsCuspPoint`, `CuspOrbit` (§3.1), `CuspDatum` (§3.2), `qCoordinate`, `meridian` (§3.4, Convention 6); nothing else from Layer 3 | holds |
| "which use no polygon" (changed) | imports of `Cusp/Basic`, `Datum`, `Coordinate`, `Meridian` at the pin | chain Meridian → Coordinate → Datum → Basic; none imports a `Polygon` or `SidePairing` file | holds |
| No section cycle after the change | edges §2.2→§3.1; §2.5→§§3.1, 3.2, 3.4; §3.4→§3.3 (horodisc definition); §3.3 compact part→§2.2 | §2.2 reaches only §3.1 → §2.1, Layer 0; §2.5→§3.4→§3.3→§2.2 is a chain, §2.2 never reaches §2.5 | no cycle; depcheck 0 problems |
| §3.1 cusp orbits, finiteness | image of PSL(2,ℤ); image of Γ(2); (2,3,7) group | 1 orbit {∞}; 3 orbits {∞,0,1}, widths 2+2+2 = 6 = index; 0 orbits | finite in each case |
| §3.2 selected positive generator | Γ(2) at cusp 0, σ = S = [[0,−1],[1,0]]; PSL(2,ℤ) at ∞ | S·[[1,0],[2,1]]·S⁻¹ = [[1,−2],[0,1]], z ↦ z−2, so generator is the inverse, width 2; z ↦ z+2 has index 2, no datum | as stated |
| §3.4 change of scaling | PSL(2,ℤ) at ∞, σ′ = 2σ + 1/2 | w′ = 2·1 = 2; q′ = exp(2πi·(1/2)/2) q = i q; formula without division gives exp(πi) q = −q | holds, matches `cuspDatum_coordinate_eq` |
| §2.5 / Convention 6 meridian orientation | PSL(2,ℤ) triangle, ideal vertex ∞, cycle map T | lift z + t ends at z + 1 = T z; q(t) = q·exp(2πit), counterclockwise; n = −1 ends at T⁻¹ z | holds; `coe_meridian` gives coordinate·exp(n·2πi·t) |
| §2.6 triangle cusp count and area | (2,3,cusp), (2,cusp,cusp), (2,3,7) | 1, 2, 0 cusps; areas 2π(1−5/6) = π/3, 2π(1−1/2) = π = 3·π/3 for Γ₀(2) of signature (0;2;2), π/21 | consistent with §5.7 |

- Changed passage read in full: Layer 2 Dependencies (lines 561–568). Affected untouched passages read: How to read the build (lines 50–54), Convention 6 (95–100), §§2.2, 2.5, 2.6 (462–547), §§3.1–3.4 and Layer 3 Dependencies (572–662); none is contradicted.
- Tau Ceti declarations opened at the pin: 23, in `Fuchsian/Polygon/LocallyFinite.lean`, `Compactification/Polygon.lean`, `Cusp/Polygon.lean`, `Cusp/Meridian.lean`, `Cusp/Basic.lean`, `Cusp/Datum.lean`, `Cusp/Coordinate.lean`, `Cusp/ChangeScaling.lean`, `Cusp/Horodisc.lean`, `Cusp/Finite.lean`, `TriangleOrder/Signature.lean`; imports of 7 of these files read.
- Record: the README at the merge base and at the head differ in this paragraph only; 8 layers, no heading or id removed, added or retitled; `main`'s folder equals the merge base; `Suggested.lean` unchanged. Nothing changed outside the pull request's own folders.
- Previous review (of an earlier pull request, at `f7bf5f9`): no finding, small correction or format note, so nothing to repair; its two questions concern untouched §§0.1, 0.2 and 5.1 and are not repeated.
- Other open pull requests changing this roadmap (5): each carries this identical paragraph and merges cleanly with this head; no id this README cites is dropped by an open pull request.
- Automatic checks: all passed. Dependency check output: `depcheck: 51 roadmaps, 245 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `Suggested.lean` gives eight `sorry` warnings (lines 58, 74, 84, 98, 110, 118, 129, 138) and nothing else; the 9 elaborated signatures show no dropped binder.
- Overlap check: read FuchsianOrbifoldsPartII and KleinianGroups (the open list names them only through revision pull requests, so read on main) and NoncongruenceModularForms (main); the third list is empty. They cite FuchsianOrbifolds Layers 2–3 as wholes, which keep their ids. Cusp points, data, q-coordinates and meridians: Tau Ceti's, cited here; nothing shared is owned twice.

Source independence: changed passages only; 1 passage compared (Layer 2 Dependencies), which carries section numbers of this roadmap and no source locator or source wording; largest share Diamond–Shurman, 20 of 80 locators, text and contents not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 4a states Siegel's minimal covolume π/21 (Siegel 1945) and §5.7 the signature area formula; Martin (2013, Theorems 2.1–2.2) presents both as the two-dimensional case of Siegel's problem of the smallest covolume of hyperbolic lattices. Rests on Martin2013 lines 196–227 and the README's references.

## Not verifiable

- The sampled targets in the affected text, 2.6 (Beardon, Chapters 9–11; Katok, Chapters 3–4; Stillwell, Chapter 5) and 3.4 (Diamond–Shurman, §2.4): Beardon, Stillwell and Diamond–Shurman are settled as uncertified and Katok has no manifest entry; both were checked against the pinned Tau Ceti declarations instead.
- The other sampled targets (0.1, 0.4, 1.2, 1.3, 4.1, 4.3, 4.4, 5.2, 5.6, 5.7, 6.1, 6.2, 6.5) lie in untouched text the change does not affect.

Automatic checks set aside as false positives: the citation resolver lists the README's `RiemannSurface.riemannHurwitz` (Convention 14) as found nowhere, but `Suggested.lean` declares it through its `export` line in namespace `RiemannSurface`.

## Source issues

- **Misprint** in Martin2013 at Theorem 2.2, p. 6: the statement introduces the number of punctures as n, but the area formula writes it as N; it should use one letter in both places; affects nothing.

## For the human reviewers

- Not tested: Diamond–Shurman (20 of 80 locators, settled as uncertified) and Katok (17, not in the sources manifest) cannot be read, so wording and arrangement have been compared with Martin2013 alone.
- Licence: Katok and Miranda are cited in `TauCetiRoadmap/FuchsianOrbifolds/README.md` (References) but have no entry in the roadmap's sources manifest.
