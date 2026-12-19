# Review of GeometricTopology (pull request #7224 at c9bb4bd)
**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed since `966ff0b`: four long lines broken (Layers 5.3 and 8.1, the module docstring of `Suggested.lean`) and the *Downstream consumers* entry for DehnSurgeryIntersectionGraphs extended by Layers 2.1 and 11.2.1. No statement changed, the entry is true at this head, and no finding remains; the earlier finding on the product theorem in `T² × [0, 1]` is deferred to DehnSurgeryIntersectionGraphs and is not counted. Accepted; two small corrections and no format note, none blocking, and nothing for a human to decide.

## C01 — The description says DehnSurgeryIntersectionGraphs cites Layer 8.1's product theorem, and the head does not show that

The description says "DehnSurgeryIntersectionGraphs §§4.3 and 6.1 cite the same theorem for the closed case of Waldhausen's theorem on surfaces in `T² × I`", and lists "the product theorem for incompressible tori in `T² × [0, 1]`" among what that roadmap consumes from GeometricTopology. At this head §4.3 of that roadmap (line 640–644) states Waldhausen's Proposition 3.1 and ends "prove it here for `F` a torus"; §6.1 (line 799) says "By Waldhausen's theorem (§4.3)" and its *Needs:* line names §4.3; and the entry for §8.1 under *From TauCetiRoadmap.GeometricTopology* lists Alexander's theorem, Dehn's lemma, the loop theorem and the knot-group theorem only. A reader of the description expects a citation that is not in the files. Either the description says what the head does ("§4.3 states Waldhausen's theorem for `F` a torus and §6.1 uses it"), or it is left until the files make the sentence true.

## C02 — Untouched text: the Kirby–Siebenmann bullet of *Scope and ownership* (`TauCetiRoadmap/GeometricTopology/README.md`, line 10872) names FourManifolds' contract `gap:tangent-microbundle-stable-classifier` and says no roadmap meets it

Inherited from `main`; this pull request does not touch it. In a separate pull request: either add the stable classification of tangent microbundles as a new section here and cite it, or describe the missing statement in words and name the roadmap that would own it, without the token.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 (description's taming lemma absent from the head) — repaired: DehnSurgeryIntersectionGraphs §6.1 now has "Prove the **taming lemma** … `S` is bicollared (Brown's theorem, GeometricTopology §2.1) … (GeometricTopology §11.2.1)", and the consumer entry lists 2.1 and 11.2.1.
- C02 (inherited gap token) — not repaired: untouched text; C02 above.
- N01 (128-character docstring line) — repaired: the line now breaks after "which starts from these statements;"; no line of `Suggested.lean` exceeds 100 characters.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 2.1 codimension-one collaring (two-sided locally flat closed hypersurface is bicollared), newly listed as consumed | `T² × {1/2}` in `T² × (0,1)`; core circle of the Möbius band; `ℝP²` in `ℝP³` | torus: bicollar `T² × (1/4, 3/4)`; Möbius core: neighbourhood is a Möbius band, not `S¹ × (−1,1)`; `ℝP²`: complement connected, one-sided | holds; two-sidedness needed, and the taming lemma assumes it | none |
| 11.2.1 every surface has a smooth structure, newly listed as consumed | compact torus `S` in the taming lemma | smooth structure on `S` times `(−1,1)` gives one on the open bicollar; 11.2's relative form extends it over `X` | supports the use | none |
| 5.3 `gordon_luecke_theorem` as cited in the re-wrapped passage | unknot, slope `1/n`; trefoil, `+1`; meridian | unknot: `S³` (nontriviality needed); trefoil: Poincaré sphere, `|π₁| = 120 ≠ 1`; meridian: `S³` (excluded) | consistent with the hypotheses stated | none |
| 5.3 Property R, Gabai's form as the case `s = 0` | unknot, `s = 0`; trefoil, `s = 0` | unknot: `S¹ × S²` (excluded by nontriviality); trefoil: torus bundle with `H₁ ≅ ℤ`, `π₁` nonabelian, not `S¹ × S²` | consistent | none (line break only) |
| 8.1 incompressibility of `T = g⁻¹(∂X_J)` in the re-wrapped sentence | `J` nontrivial; `J` the unknot | nontrivial: `π₁(∂X_J) → π₁(X_J)` injective, else `X_J` a solid torus; unknot: kernel `⟨λ⟩`, excluded by the case split | holds | none (line break only) |

The rows of the previous review, of `966ff0b`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 (lines 6735, 6741) | DehnSurgeryIntersectionGraphs §§6.5, 6.2 | yes | yes: §6.2 non-meridional filling of a nontrivial knot is not `S³`, every neighbourhood; §6.5 from §6.2 and Poincare3D §15.1 | proof pointers, not on a *Needs:* line |
| 8.1 (line 8381) | DehnSurgeryIntersectionGraphs §6.2 | yes | yes | proof pointer |
| *Downstream consumers* (line 10543) | DehnSurgeryIntersectionGraphs | yes | the Layers listed (1.5, 1.7.2, 2.1, 3.3, 4.11, 5.1–5.4, 8.1–8.4, 11.2, 11.2.1) are exactly the GeometricTopology sections that roadmap cites at this head | consumer entry |

- Source locators checked against the text: 0; the diff adds no locator and no sentence that rests on one. The seeded sample (1.1, 1.6, 4.3.4, 4.4, 4.4.3, 4.4.5, 4.5.3, 4.6, 4.7, 4.7.4, 4.10.2, 4.14, 6.4, 7.3.1, 8.6) lies outside the changed passages and was not rechecked.
- Layers opened for the consumer entry: 2.1 (codimension-one collaring, Brown 1962), 11.2 (smooth structures on `3`-manifolds, relative versions, homeomorphisms isotopic to diffeomorphisms), 11.2.1 (smooth structures on surfaces); headings 1.5, 1.7.2, 3.3, 4.11, 5.1–5.4, 8.1–8.4 exist under those ids.
- Cross-roadmap citations resolved: every `GeometricTopology §…` citation of DehnSurgeryIntersectionGraphs at this head (README lines 19–1118) against the consumer entry; DehnSurgeryIntersectionGraphs §§4.3, 6.1, 6.2, 6.5.
- Record: no heading, layer, item or Lean declaration removed, renumbered or retitled against the merge base; nothing changed outside the two roadmap folders of this pull request.
- Dependency check: `depcheck: 51 roadmaps, 185 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f50dae0cdcdd`.
- Elaboration of `Suggested.lean` (only its docstring changed): no error, `sorry` the only warning (38). Every automatic check passed.
- Overlap check: read DehnSurgeryIntersectionGraphs (this pull request), GeometricTopologyPartII (open head) and GraphManifolds (`main`); shared objects as in the previous review: the product theorem for closed incompressible tori in `T² × [0, 1]`, owner GeometricTopology 8.1 (D01); the Gordon–Luecke filling theorem and Property P, statements GeometricTopology 5.3 and 8.1, proofs DehnSurgeryIntersectionGraphs §§6.2 and 6.5. The other open pull requests that change this folder touch other passages; no order is needed for this change.

Source independence: changed passages only. 1 passage compared (the consumer entry) with 0 sources, none shared: the diff adds bookkeeping and line breaks, no wording that a source could carry and no locator. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5.3 and 8.1 state the Gordon–Luecke theorem (Gordon–Luecke 1989) and Property P (Kronheimer–Mrowka 2004), which DehnSurgeryIntersectionGraphs proves; 8.1's new deduction is the step Gordon–Luecke call an easy consequence. Rests on the README's overview and references.

Scope: mainstream mathematics — the change adds no section and no headline target; its one new statement, the product theorem in `T² × I`, is Waldhausen's (Ann. of Math. 87, 1968) and is asked for by the previous review; the theorems touched are Gordon–Luecke, J. Amer. Math. Soc. 2 (1989), venues read from the texts in the previous round.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
