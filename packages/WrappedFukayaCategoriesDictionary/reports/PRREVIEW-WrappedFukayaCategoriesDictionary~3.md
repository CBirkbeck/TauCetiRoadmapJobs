# Review of WrappedFukayaCategoriesDictionary (pull request #6552 at 948bfc1)

**Verdict:** accepted

**Summary.** Accepted: the two points of the previous review are repaired and the repairs introduce nothing new. §10.2 now says that the microsheaf category depends on the polarization only through its homotopy class, which is what NS20 says at the locator, and the ContactGeometry contract lists only sections the roadmap cites. There are no findings, no small corrections and no format notes; one earlier correction stays deferred to GeneralizedCohomology, one question to the author stands, and one point is left for the human reviewers.

## Deferred findings

- D01 — stands

## Questions for the author

- §10.2 takes "a Lagrangian subbundle of the symplectic normal bundle `ν_V` (§5.3) corresponding to `σ` under NS20 Lemma 9.1". The lemma compares sections of stable Lagrangian Grassmannian bundles up to homotopy. Is the passage to an actual subbundle of `ν_V` the stable-range argument of §5.4 (`N` large against `dim V`)? NS20 §9.1 does not say; a clause naming §5.4 would close it. (Carried from the previous review; the passage is unchanged.)

## Previous findings

- R01 — repaired: §10.2 now reads "The construction is independent of the embedding, and depends on `σ` only through its homotopy class (NS20 §9.1, after Remark 9.3)."
- C01 — repaired: the ContactGeometry contract now reads "Layer 5 with §§5.3, 5.4 and 5.6 (Legendrians, their neighbourhoods, unit conormals)"; no section of the README cites ContactGeometry §5.1.

## Verified sound

| target | instances tried | values computed on each side | result |
|---|---|---|---|
| §10.2 dependence on `σ` | `J¹S¹`, zero section, `C = D(ℤ)`; NS20 line 1837–1842 | source: homotopic polarizations give equivalent categories. Non-homotopic: untwisted `Ext¹(ℚ(t), ℚ(t)) = 0`, twisted by `[1]` `Hom(X, X[1]) ≅ End X ≠ 0`; the new sentence allows this | holds |
| §10.2 agreement with Maslov data | polarization change of Maslov degree `d` on `S¹` | `π₂ B(U/O) = ℤ → π₀ Pic(D(ℤ)) = ℤ` isomorphism (Check of §10.2): monodromy `[d]`, trivial only for `d = 0`; consistent with "through its homotopy class" | holds |
| ContactGeometry contract | each listed section against ContactGeometry on main and the README's *Needs:* lines | §§1.2, 2.2, 3.2, 4.1, 4.3, 5.3, 5.4, 5.6, 6.4 exist with the named subjects; each is cited by a *Needs:* line; §5.1 cited by none | holds |

The rows of the previous review for untouched statements stand as in that review, of `ca0ac59`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts | ContactGeometry §§1.2, 2.2, 3.2, 4.1, 4.3, 5.3, 5.4, 5.6, 6.4, Layers 2, 4, 5 | yes | yes | headings on main: coorientations; flows of contact vector fields; Darboux; symplectization; Liouville collars; Legendrians; strict Legendrian neighbourhoods; unit conormals; Liouville boundary interface |
| §10.2 | ContactGeometry Layers 4–5; GeneralizedCohomology §§2.8, 2.11; EnhancedDerivedSheaves E0.8 | yes | yes | *Needs:* line unchanged; the changed sentence is a cited fact of NS20 §9.1 |

- Source locators read at the text this round: 1 (NS20 §9.1, the paragraph after Remark 9.3), for the one changed statement; no sampled section other than §10.2's neighbourhood is touched by the change.
- Cross-roadmap citations resolved on main: the nine ContactGeometry sections of the changed contract entry.
- Elaboration of `Suggested.lean`: five `sorry` warnings and nothing else; the file is unchanged since `ca0ac59`.
- Dependency check: `depcheck: 35 roadmaps, 137 edges, 0 problem(s)`. Automatic checks: all passed. Changes outside the folder: the two supplier additions only, unchanged since `ca0ac59`.
- Pull-request text read against the head: the change alters nothing the title or description states.

Overlap check: read ContactGeometry, CotangentLagrangian, DGFloer, FukayaTheory, EmbeddedContactHomologyDictionary, GaugeQuiltFieldTheory; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only; 2 passages compared with 1 source (NS20), none shared; largest share GPS24a, 84 of 340 locators; contents compared with GPS24a: independent (no layer added, removed or reordered).

Research link: the vocabulary of Ganatra–Pardon–Shende (2020, 2024) on sectorial descent, stop removal and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, Nadler–Shende (2020) on sheaf quantization, Côté–Kuo–Nadler–Shende (2022) on perverse microsheaves; README Downstream consumers and the sources read.

## Not verifiable

- KS90: no certified copy; not touched by the change.

## Source issues

- none

## For the human reviewers

- HomotopySpheres §4B.1 also constructs the space `U/O`, in its Bott chain; §5.4 here builds it again as a colimit and Scope is silent on it. Whether one of the two should cite the other is a project decision.
