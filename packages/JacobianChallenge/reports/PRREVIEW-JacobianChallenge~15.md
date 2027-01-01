# Review of JacobianChallenge (pull request #8015 at 023b736)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `0a8d8fc`: the folder is unchanged, and the only change of the pull request since then is inside §2.31 of SchemeAndStackFoundations, which this roadmap does not cite. This round also read the pull request's title and description against the head; every sentence about this folder agrees with it. There is no finding; one small correction, on untouched text and for a separate pull request, does not block. Nothing is left for the human reviewers to decide.

## C01 — Untouched text: README, C.3 (line 518), C.7 (line 698) and the SchemeAndStackFoundations contract (line 1561) present a proposed name as an existing declaration

These passages say the theorem on formal functions is exported as `Scheme.Modules.Cohomology.formalFunctionsIso` in `TauCeti/AlgebraicGeometry/Cohomology/FormalFunctions.lean`. The pinned Tau Ceti has neither the file nor the name, and SchemeAndStackFoundations itself calls both "a proposed file and name" (its README, line 10922). Saying that the name is proposed would make the two roadmaps agree. This is for a separate pull request; this one need not touch it.

## Previous findings

- C01 — not repaired: untouched text, not this pull request's; lines 518, 698 and 1561 still give `formalFunctionsIso` as existing. Repeated above as C01.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| E.8 (text unchanged; its three supplier citations re-resolved), `g = 2` | abelian surface `A^∨`, one equation | `N = M(−H)`; `Hᵃ(N) = 0` for `a ≤ 1 < g = 2`; restriction bijective on `H⁰`, injective on `H¹` | route's count holds | none |
| E.8, second Check | `A = E₁ × E₂` | no abelian surface in `ℙ³` (a quartic has `h¹(𝒪) = 0`, not 2), so `h⁰ = Γ²/2 ≥ 5`, `Γ² ≥ 10`, genus `1 + Γ²/2 ≥ 6 > 2` | Check true | none |
| Description: "nothing else there changes" | diff of the folder, merge base to head | 59 insertions, 0 deletions, all in `README.md`: E.8 (52 lines), Dependencies (2), contract (2), References (3) | sentence true | none |
| Description: "adds §E.8 and §2.31 … and the fingerprint record" | diff of the pull request outside its new roadmap folder | 3 files: this README (+59), SchemeAndStackFoundations README (+86, one hunk, the unit §2.31), the record (+7) | sentence true | none |

The rows for the untouched statements stand as in the previous review, of `0a8d8fc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| E.8 | SchemeAndStackFoundations §2.6 | yes (`ample_serre_vanishing`) | yes; untouched by the change since `0a8d8fc` | on main |
| E.8 | SchemeAndStackFoundations §2.20 | yes (`cm_serre_duality`) | yes; untouched by the change since `0a8d8fc` | on main |
| E.8 | SchemeAndStackFoundations §4.13 | yes (`bertini_smoothness`) | yes; untouched by the change since `0a8d8fc` | on main |

- Change since `0a8d8fc`: 0 lines in the folder; outside it, 52 insertions and 30 deletions in the SchemeAndStackFoundations README, all inside its §2.31 (five hunks between lines 7238 and 7302), which no section of this roadmap cites.
- Change of the pull request in the folder, merge base to head: 59 insertions in `README.md`, 0 deletions, one heading added (E.8); 6 layers at the merge base, none removed or retitled; `metadata.toml` (`math.AG`, `core = true`) unchanged.
- Fingerprint record: 8 units (Layer E, E.1–E.7) recorded and read as editorial; 0 lines of E.1–E.7 changed, the layer's Dependencies gain one sentence on E.8's suppliers; editorial is the right kind.
- Library: `formalFunctionsIso` absent from the pinned Tau Ceti (C01).
- Cross-roadmap citations resolved: 3 (table above); the consumer's citations of JacobianChallenge §§D.8, E.3, E.4 and E.8 resolve at this head.
- Automatic checks: all passed. Dependency check (`--movable`): `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 46c633c7ae03`. Supplier-gap check: passed. No change outside the three roadmap folders and the fingerprint record.
- `lake env lean` on `TauCetiRoadmap/JacobianChallenge/Suggested.lean`: exit 0, 14 warnings, all "declaration uses `sorry`".
- Pull request text: the title names the roadmap the pull request adds; the description says that JacobianChallenge is a supplier addition, names E.8 and its three list lines, the record file and §2.31, and states that nothing else in the folder changes; all agree with the head. The three roadmaps it calls "on main" are on main, and ArithmeticTensorPricesPartII is not. The other open pull request whose head conflicts with this README is named in the shared-folders paragraph with the rule for the order.
- Filed text: none found.

Overlap check: read JacobianChallengePartII, SchemeAndStackFoundations and AlgebraicCurves (main); no id is added by two pull requests, none is dropped; nothing shared.

Source independence: changed passages only; the folder did not change since `0a8d8fc`, so 0 passages compared; the comparison of E.8 stands as in the earlier review (6 passages, 2 sources, none shared). Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap constructs the Jacobian with its Albanese property (Milne, *Jacobian Varieties*, 1986; Kleiman, *The Picard scheme*, 2005). E.8 is the embedding step that OAI26TCD (2026, Proposition 13.2) uses to reduce finiteness of Ш over function fields to Jacobians. Rests on the README Summary and OAI26TCD p. 62.

Scope: mainstream mathematics — E.8 refines Milne, *Jacobian Varieties*, Theorem 10.1 (Cornell–Silverman, *Arithmetic Geometry*, Springer 1986, as the README cites it; same theorem read in Milne AV III). The closed-immersion step cites an unrefereed preprint (OAI26TCD), counted with that refereed literature; its pointer, Gabber, GAFA 11 (2001), not read.

## Not verifiable

- Seeded "Cohomology and base change", "Field base change", "Properness and geometric integrality", "Jacobian" (C.2, D.8): untouched by the change and by the pull request; not read again in this re-review.
- Milne, *Jacobian Varieties*, Theorem 10.1, pp. 198–200: settled as uncertified; as in the earlier review, read in Milne, *Abelian Varieties*, III §10.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
