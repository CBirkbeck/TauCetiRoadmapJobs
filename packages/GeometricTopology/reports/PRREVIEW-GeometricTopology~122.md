# Review of GeometricTopology (pull request #7224 at 6a29589)
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `c9bb4bd`, and of the pull request's title and description: the Kirby–Siebenmann bullet of *Scope and ownership* now says in words what FourManifolds asks of this roadmap and names TopologicalManifolds as the owner, in place of the gap token. The new sentences are true against FourManifolds and against TopologicalManifolds at its open head, no statement changed, and no finding remains; the deferred point on the product theorem in `T² × [0, 1]` is settled by the other folder of this pull request. Accepted; two small corrections to the description and no format note, none blocking, and nothing for a human to decide.

## C01 — The description's sentence on Waldhausen's theorem describes an earlier state of DehnSurgeryIntersectionGraphs §§4.3 and 6.1

The description says "DehnSurgeryIntersectionGraphs §4.3 states Waldhausen's theorem on incompressible surfaces in `F × I` and proves it for `F` a torus, a statement whose closed case is this product theorem, and its §6.1 uses it." At this head §4.3 (`TauCetiRoadmap/DehnSurgeryIntersectionGraphs/README.md`, lines 667–672) says "For `F` a torus the closed case is GeometricTopology §8.1's product theorem … prove here the case with boundary", and §6.1 (lines 835 and 865) applies "GeometricTopology §8.1's product theorem" and lists GeometricTopology §8.1 on its *Needs:* line, not §4.3. A reader of the description expects two proofs of the closed case and a §6.1 that rests on §4.3; the files have one proof, in GeometricTopology 8.1, cited twice. The sentence that would be right: "DehnSurgeryIntersectionGraphs §4.3 cites this product theorem for the closed case of Waldhausen's theorem on surfaces in `T² × I` and proves the case with boundary, and its §6.1 applies the product theorem." The list of what the new roadmap consumes from GeometricTopology could then name the product theorem as well.

## C02 — The description names TopologicalManifolds as the owner without saying that it is still an open pull request

The Kirby–Siebenmann bullet (`TauCetiRoadmap/GeometricTopology/README.md`, lines 10875–10876) now points to TopologicalManifolds §§1.2, 1.3, 1.5, 2.2 and 5.2, and the description repeats it. TopologicalManifolds is not on `main`: it is the roadmap added by the open pull request "feat: add TopologicalManifolds roadmap", where the five sections exist under those ids and state what the bullet says. If this pull request merges first, `main` points for a while to sections of a roadmap a reader cannot open there. Nothing is consumed (the bullet names a consumer, and the dependency check has no edge), so no order is forced; one clause in the description, "TopologicalManifolds, a roadmap added by an open pull request", tells the reader where to look.

## Deferred findings

- D01 — resolved: DehnSurgeryIntersectionGraphs §4.3 now cites GeometricTopology §8.1's product theorem for the closed case and proves only the case with boundary; §6.1 cites §8.1.

## Previous findings

- R01 — not repaired: deferred (D01); see D01 above, now resolved outside this folder.
- C01 (description says DehnSurgeryIntersectionGraphs cites 8.1's product theorem while the files proved it there) — partly repaired: the files now cite GeometricTopology §8.1, but the description was rewritten the other way ("proves it for `F` a torus"); C01 above.
- C02 (inherited gap token in the Kirby–Siebenmann bullet) — repaired: "So neither supplies what FourManifolds asks of this roadmap for a topological `n`-manifold: its tangent microbundle … TopologicalManifolds, which consumes this roadmap, owns them"; no `gap:` token remains in the README.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Scope bullet: tangent microbundle as an `ℝⁿ`-bundle with group `TOP(n)`, classifier to `BTOP` (TopologicalManifolds §§1.2, 1.3, 1.5) | `M = ℝⁿ`; `n = 0`; `M = ℝP²` | `ℝⁿ`: bundle `ℝⁿ × ℝⁿ`, chart `(x, y) ↦ (x, y − x)`, classifier null; `TOP(0)` trivial; `ℝP²`: `w₁ ≠ 0`, classifier not null | the cited sections state it | none |
| Scope bullet: `BPL → BTOP`, Kirby–Siebenmann class as obstruction to a stable PL reduction (§§1.3, 5.2) | `Sⁿ`; `E₈`-manifold `× S¹`; `T⁵` | `Sⁿ`: `H⁴ = 0` for `n ≠ 4`, `S⁴` smooth, `ks = 0`; `E₈ × S¹`: `ks = σ/8 mod 2 = 1`, no PL structure; `T⁵`: `ks = 0`, torsor `H³(T⁵; ℤ/2)` of order `2¹⁰` | agrees with the bullet's theorem in dimension at least five | none |
| Scope bullet: proper locally flat Euclidean embedding with stable normal microbundle, unique stably (§2.2) | `Sⁿ ⊂ ℝⁿ⁺¹`; Alexander horned sphere | `Sⁿ`: trivial normal line, `ν ⊕ τ` trivial of rank `n + 1`; horned sphere: one side not simply connected, no normal microbundle, not locally flat | local flatness needed and stated | none |
| 8.1 product theorem, cited by C01 and D01 | incompressible `T² × {1/2}`; a torus bounding a solid torus in `T² × (0, 1)` | first: region `T² × [0, 1/2]`; second: meridian dies in `π₁`, compressible, excluded | one owner (8.1), two citations | none |

The rows of the earlier reviews stand for the untouched statements as in the previous review, of `c9bb4bd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| *Scope and ownership*, Kirby–Siebenmann bullet (line 10871) | FourManifolds, its contract addressed to GeometricTopology | yes, `TauCetiRoadmap/FourManifolds/README.md` line 3395 | yes: Kister–Mazur `ℝⁿ`-bundle with group `TOP(n)`, `BTOP(n)`, `BTOP`, `BPL → BTOP` with the class in `H⁴(BTOP; ℤ/2)`, proper locally flat embedding with stable normal microbundle | consumer's request, not a need |
| same bullet (lines 10875–10876) | TopologicalManifolds §§1.2, 1.3, 1.5, 2.2, 5.2 | yes, at the head `4c91697` of its open pull request | yes: §1.2 `TOP(n)` and Kister; §1.3 `BTOP(n)`, `BTOP`, `BPL → BTOP`; §1.5 `τ_M` and its stabilization; §2.2 embeddings and stable normal microbundles; §5.2 `ks` as the obstruction to a lift to `BPL` | not on `main` (C02); it consumes GeometricTopology §§1.1, 2.2, 11.2, 11.3 |

- Source locators checked against the text: 0; the diff adds no locator. The seeded sample (1.2, 1.3.1, 1.7.1, 3.4, 4.2.1, 4.3, 4.4.9, 4.7, 4.7.3, 4.7.8, 4.15, 5.4.1, 7.3.1, 10.2, 11.2) lies outside the changed passage and was not rechecked.
- Cross-roadmap citations resolved: 2 in the changed passage (table above); DehnSurgeryIntersectionGraphs §§4.3 and 6.1 and its supplier entry for §8.1 read for C01 and D01.
- Description read against the head sentence by sentence: the Kirby–Siebenmann sentence, "No section, layer or Lean declaration of GeometricTopology is removed or renumbered" (0 headings, 0 declarations, 0 layers changed against the merge base), the attributions of 5.3, 8.1, 8.5.2 and the consumer entry are true; C01 and C02 are the exceptions.
- Record: no heading, layer, item or Lean declaration removed, renumbered or retitled against the merge base; nothing changed outside the two roadmap folders of this pull request.
- Dependency check: `depcheck: 50 roadmaps, 181 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f50dae0cdcdd`.
- Elaboration of `Suggested.lean` (unchanged since `c9bb4bd`): no error, `sorry` the only warning (38). Every automatic check passed.
- Overlap check: read DehnSurgeryIntersectionGraphs (this pull request), GeometricTopologyPartII (open head) and GraphManifolds (`main`), and TopologicalManifolds (open head) for the changed bullet; shared objects: the product theorem in `T² × [0, 1]`, owner GeometricTopology 8.1, cited by DehnSurgeryIntersectionGraphs; microbundles, `BTOP` and the Kirby–Siebenmann class, owner TopologicalManifolds, not stated here. The other open pull requests that change this folder merge cleanly with this one.

Source independence: changed passages only. 1 passage compared (the Kirby–Siebenmann bullet) with 0 sources, none shared: the new sentences list what another roadmap asks and who owns it, with no locator. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5.3 and 8.1 state the Gordon–Luecke theorem (Gordon–Luecke 1989) and Property P (Kronheimer–Mrowka 2004), which DehnSurgeryIntersectionGraphs proves; 8.1's new deduction is the step Gordon–Luecke call an easy consequence. Rests on the README's overview and references.

Scope: mainstream mathematics — the change adds no section and no headline target; its one new statement, the product theorem in `T² × I`, is Waldhausen's (Ann. of Math. 87, 1968) and is asked for by the previous review; the theorems touched are Gordon–Luecke, J. Amer. Math. Soc. 2 (1989), venues read from the texts in the previous round.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
