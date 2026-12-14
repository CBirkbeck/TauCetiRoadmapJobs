# Review of ShimuraCompactifications (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `c50442c`. Checked: the revised 7.33 against AbelianSchemesAndArithmeticModuli A1.6a as this pull request adds it, against Moret-Bailly's *Pinceaux* XI 4.2–4.5 (read at its locator), and against ArakelovGeometryAndAbelianHeights §5.0b. Every supplier section that 7.33's *Needs:* line cites was resolved. The new identification is correct: Moret-Bailly's "isotrivial" (constant after a finite extension unramified in codimension one) is, on a smooth proper curve over an algebraically closed field, A1.6a's finite étale notion. No finding; one small correction (the new need is missing from Layer 7's Dependencies and the supplier contracts), no format notes, and nothing left for a human to decide.

## C01 — The new need A1.6a of 7.33 is listed neither in Layer 7's Dependencies nor in the supplier contracts

A reader who looks up what Layer 7 takes from AbelianSchemesAndArithmeticModuli finds A2.5, A2.8 and A3.6 in Layer 7's Dependencies (line 3125), and A0.1 through A5.3 in that roadmap's entry under the supplier contracts (line 4719). A1.6a appears in neither, although 7.33 now uses it in its text and its *Needs:* line (lines 3066 and 3073). The smallest repair is to add "A1.6a" to the AbelianSchemesAndArithmeticModuli list in Layer 7's Dependencies, and "A1.6a (isotrivial abelian schemes)" to the AbelianSchemesAndArithmeticModuli entry of the supplier contracts. That also makes the description's bookkeeping sentence ("supplier contracts name the new sections") true of this roadmap.

## Verified sound

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.33 | AbelianSchemesAndArithmeticModuli A1.6a | yes, added by this pull request (`TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 545) | yes: finite étale surjective `S′ → S`, `A_{S′} ≅ B ×_k S′`, any `k`-scheme base | it names 7.33 in prose only, not as a need, so there is no cycle |
| 7.33 | AbelianSchemesAndArithmeticModuli A2.5 | yes (line 1012) | yes: polarizations | unchanged citation |
| 7.33 | AbelianSchemesAndArithmeticModuli A3.6 | yes (line 1373) | yes: theta groups and polarized descent | unchanged citation |
| 7.33 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes (line 10918) | yes: `(A × A^∨)^4` principally polarized, étale-locally polarizable `A` | 7.33 keeps the étale-local hypothesis |
| 7.33 | ArakelovGeometryAndAbelianHeights §5.0b | yes (line 1291) | yes: Hodge-degree criterion, isotrivial now also in A1.6a's sense | same notion on both sides |
| 7.33 | NeronModelsAndSemistableAbelianVarieties §1.8 | yes (line 389) | yes: abelian schemes are Néron models, so the isomorphism extends over the cover | |
| 7.33 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes (line 416) | yes: spreading out over Dedekind bases | |

Adversarial table:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.33: `ω^{⊗n} ≅ O_C` for some `n ≥ 1` | constant `E × C`; twist of `B` by a connected étale double cover of an elliptic curve `C/ℂ`, acting by `−1` | constant: `ω = O`, `n = 1`. Twist: `ω ≅ ω_B ⊗ η`, `η` of order 2, degree 0; `n = 1` fails, `n = 2` holds | holds; "some `n`" is needed | none |
| 7.33: `G/T` isotrivial in A1.6a's sense | the same twist; `C = ℙ¹` | twist: `S′ = C′ → C` finite étale, `A_{C′} ≅ B × C′`, not constant. `ℙ¹` simply connected: isotrivial means constant | holds; finite étale, not Zariski-local, is the right notion | none |
| 7.33, degenerate cases | `G = 𝔾_m × C`; `G = 0` | `T = G`, `G/T = 0`, `B = 0` (A0.1 admits the zero group); `deg ω = 0` | holds | none |
| 7.33, Checks | universal generalized elliptic curve over `X(3)`; norm-one torus along an Artin–Schreier cover in characteristic 2 | `X(3)`: 4 cusps of width 3, `deg ω^{⊗12} = 12`, so `deg ω = 1 > 0`. Characteristic 2: sign character trivial, `ω` trivial | both Checks true; the "characteristic ≠ 2" proviso is right | none |
| A1.6a against Moret-Bailly's Definition XI.4.3 | `C` smooth proper over `k = k̄` | constant moduli, `F′/F` unramified at closed points, so the normalization of `C` in `F′` is finite étale; `k″ = k`; the isomorphism extends by NeronModels §1.8 | the two notions agree | none |
| Locator: *Pinceaux* XI Theorem 4.5 and Proposition 4.4, pp. 235–236 | statement, hypotheses, printed page numbers | Theorem 4.5 on printed p. 235, proof ends p. 236; (v bis) `h^dif = 0` ⇒ (iv) via 3.2 and 4.4; `S` normal projective, `g ≥ 1` | supports 7.33 as written | none |
| Interface with ArakelovGeometryAndAbelianHeights §5.0b | principally polarized abelian generic fibre | `T_η = 0`, so `T = 0` and `G` is abelian; isotrivial in A1.6a's sense in both | consistent | none |
| Headline 8.55 (`proper_flat_globalFunctions_baseChange`, unchanged) | `f = id`; `ℙ¹_S → S`; `Spec k[ε] → Spec k`; `Spec(k × k) → Spec k` | id: bijective. `ℙ¹`: `Γ = O(U)`. `k[ε] ≠ k`, excluded by geometric reducedness. `k × k ≠ k`, excluded by connectedness | holds; each hypothesis is needed | none |

- Merge base against head: 9 layers, none removed, retitled or added; no heading and no Lean declaration changed; the old meaning of "isotrivial" (constant after a finite étale cover) is kept word for word.
- Of the seeded sample, only 7.33 falls in the changed text. Its 3 locators: Moret-Bailly XI 4.5 and 4.4 were checked at their printed pages (with 4.2–4.3 for the meaning of the word); Faltings–Chai V.2.2 is not verifiable.
- Cross-roadmap citations resolved: the 7 of 7.33 (table above); ArakelovGeometryAndAbelianHeights §5.0b and the consumer ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, which uses only 7.33's degree conclusion, unchanged by this revision.
- Library opened: Mathlib `AlgebraicGeometry/Geometrically/Connected.lean` (`GeometricallyConnected`, which includes nonempty fibres); the pinned Mathlib has no statement of 8.55.
- Automatic checks: all passed. Dependency check: `depcheck: 26 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ShimuraCompactifications/Suggested.lean` (unchanged): the only warning is `declaration uses 'sorry'` at line 42. The elaborated type of its one declaration matches 8.55 and has no dropped binders.
- Overlap check: read AutomorphicBundles (on main and at the heads of its two open pull requests), PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties. Nothing shared: the only object the change touches, isotriviality of abelian schemes, is owned by AbelianSchemesAndArithmeticModuli A1.6a. GroupSchemesOverABase's isotrivial groups are of multiplicative type, a different object. The two other open pull requests that change this roadmap touch other lines.

Source independence: changed passages only. The two changed sentences were compared with 2 sources (*Pinceaux* XI §4 read; Faltings–Chai V.2 unread) and share no wording: the new text is a cross-reference plus a seven-word gloss. Largest share is [Dimitrov], 54 of 176 citations by key. Contents not compared, since no layer was added, removed or reordered.

Research link: 7.33 is the degree-zero isotriviality criterion of Faltings–Chai (1990, V.2.2) and Moret-Bailly (1985, *Pinceaux* XI.4.5). It feeds the integral minimal compactifications of Faltings–Chai and Lan (2013) in 7.16, and Dimitrov's (2004) Hilbert boundary fibres in 8.37. This rests on README 7.16, 7.33 and 8.37 and on *Pinceaux* XI §4.

## Not verifiable

- Faltings–Chai, *Degeneration of Abelian Varieties*, Chapter V, Proposition 2.2, pp. 149–150 (cited in 7.33): a Springer monograph. It is not in the roadmap's source manifest and has no open-repository copy, so it was not fetched.

## Source issues

- none

## For the human reviewers

- none
