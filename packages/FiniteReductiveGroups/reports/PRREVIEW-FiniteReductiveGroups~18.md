# Review of FiniteReductiveGroups (pull request #3027 at f9436a3)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 34 lines changed since `61d121e`: the rational Borel pairs, the rational maximal tori and the Lang torsor are now cited as ReductiveGroups §§7a.4–7a.6 (the numbers 7a.1–7a.3 belong on `main` to the Frobenius, Lang's theorem and fixed-coset lifting), and the two small corrections of the previous review are made. Accepted: every renumbered citation resolves to the section that states what is used, and no statement changed. There is no finding and no small correction; one format note, not blocking. Three points are left for the human reviewers, as before.

## N01 — In 4.8 the pointer after "has exactly one label" now leads to the definition, not to the uniqueness

In the statement of 4.8 (line 1558), "has exactly one label (5.2)": 5.2 defines the label, while the sentence "every irreducible character of `GL_n(𝔽_q)` has exactly one label" stands in 5.7 (line 2068) and 4.8 gives its own route. "has exactly one label (defined in 5.2)" would say what the pointer is for.

## Previous findings

- C01 — repaired: the *Needs:* line of 4.8 reads "1.2, 4.7 (c), 5.2 (the definition of the label)"; the Dependencies of Layer 4 open "Layers 0–3, with 5.1 and 5.2" and say "(5.2), which rests on 4.2–4.4, 4.7 and 4.9".
- C02 — repaired: the entry for the theta-chain roadmaps reads "labels and their idempotents (5.2, 5.7)".

(The previous review had no finding R01, R02, …: it was an acceptance with these two small corrections.)

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.1, "*Corollary of:* ReductiveGroups §7a.4" | ReductiveGroups README at this head and on `main`; `GL₂(𝔽_q)`; `U₃(𝔽_q)` | Head: "7a.4 Rational Borel pairs and the rational Bruhat decomposition". `GL₂`: `q(q−1)² + q²(q−1)² = q(q−1)(q²−1)`. `U₃`: `q³(q+1)(q²−1)(1+q³)`, the order of `U₃(𝔽_q)` | resolves; states what 0.1 uses | none |
| 0.2, "ReductiveGroups §7a.5 (rational maximal tori)" | `GL₂`, `w = 1`, `w = s` | Head: "7a.5 Rational maximal tori", types ↔ `F`-classes, `N_{G^F}(T)/T^F`. `T₁^F`: `(q−1)²`; `T_s^F = {diag(a, a^q)}`: `q²−1`; two `F`-classes of `S₂` | resolves; agrees with the Check of 0.2 | none |
| 4.1 (a), "ReductiveGroups §7a.6 (the Lang map as a finite étale torsor)" | `𝔾_a` | Head: "7a.6", `ℒ` surjective, finite, étale, a `G^F`-torsor, quotients `ℒ⁻¹(Y)/G^F = Y`. `𝔾_a`: `ℒ(x) = x^q − x`, differential `−1`, fibres of `q` points | resolves; states what 4.1 uses | none |
| Acyclicity of Layers 4 and 5 after the pointer changes | every *Needs:* line of Layer 4; 5.2, 5.4, 5.7 | 4.8 → 1.2, 4.7 (c), 5.2; 5.2 → 4.2–4.4, 4.7, 4.9, 5.1, 2.4 (c); 4.4 → 4.5 (b), 5.1; 4.5 → 1.1, 5.1; 4.7 → 4.4, 5.1; 4.9 → 4.5 (b), 4.7. No path from 5.2 to 4.8 | no cycle; the Dependencies paragraph now matches the *Needs:* lines | none |
| 4.8, "has exactly one label (5.2)" | `GL₂(𝔽_q)` | Labels of `1`, `St`: `(X−1)²`; of a cuspidal `σ_θ`: `P_O`, degree 2. Count `(q−1) + ½(q−1)(q−2) + ½q(q−1) = q² − q` monic quadratics with nonzero constant term | true; pointer leads to the definition | N01 |

The rows for untouched statements stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ReductiveGroups §7a.4 | head line 3606 | yes: rational Borel pairs, `U₀^F` Sylow of order `q^{|Φ⁺|}`, rational Bruhat decomposition with cell sizes | on `main` Layer 7a has 7a.1–7a.3 only; 7a.4 is the next free number |
| 0.1, 0.2, 4.1 | ReductiveGroups Layer 9E | head line 6380 | yes: extension of Layers 7a–7f, 7h, 7i to Steinberg endomorphisms | unchanged |
| 0.2 | ReductiveGroups §7a.5 | head line 3634 | yes: types, the bijection with `F`-classes, the normaliser quotient | |
| 4.1 | ReductiveGroups §7a.6 | head line 3654 | yes: the Lang map as a finite étale `G^F`-torsor and the quotient of `ℒ⁻¹(Y)` | |
| 4.1 | EtaleCohomologyFoundations §F.2.5a; DeligneLusztigTheory §1.1 | as in the previous review | yes | *Needs:* otherwise unchanged |
| 4.8 | ReductiveGroups §7h.2 | head line 4244 | yes: cuspidal support and Harish-Chandra series | unchanged |
| 4.8 | DeligneLusztigTheory §§2.4, 2.7 | as in the previous review | yes | unchanged |
| Layer 0 and Layer 4 Dependencies, scope, supplier table | ReductiveGroups §§7.5, 7a.4–7a.6, 7b.1, 7c.1, 7C.6, 7h.1–7h.3, 7i.1–7i.3 | head lines 3268, 3606–3654, 3772, 3874, 3426, 4224–4261, 4300–4344 | yes | no "7a.1", "7a.2" or "7a.3" remains in the README or the Lean file |

- Source locators checked against the text: 0 new; the changed lines carry no source locator, and the seeded sample (0.1, 0.2) falls in them only through the supplier section numbers.
- Cross-roadmap citations resolved at this head: 8 rows above (17 section ids of ReductiveGroups opened).
- Record against the merge base: no layer, section or statement added, removed or renumbered by this change.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean`: three `sorry` warnings (lines 125, 187, 206) and nothing else; the Lean file is unchanged, so the one-tactic probe and the `#check @name` comparison of the earlier reviews stand.
- The pull request's text: its sentence on this folder names ReductiveGroups §§7.5, 7a.4–7a.6, 7b.1, 7c.1, 7C.6 and Layers 7h, 7i and says the label is defined in §5.2, as the head does; nothing it describes changed otherwise.
- Files outside the folder: the branch merged `main`, which brought Layer 7a (7a.1–7a.3) of ReductiveGroups; this pull request's three sections follow as 7a.4–7a.6, and no other README in the tree cites them under the old numbers. The family index changes no line about this roadmap.
- Overlap check: read ReductiveGroups (Layer 7a), BaseChangeAndGaloisRepresentationsForUnitaryGroups, CongruenceModulesOfThetaLifts, SeesawForThetaChains, SmoothRepresentationsOfLocalGroups, LocalFactorsOfTwistsAndTypes, IntegralRepresentationsOfGeneralLinearGroups (scopes as in the previous review); rational Borel pairs, rational maximal tori and the Lang torsor: owner ReductiveGroups §§7a.4–7a.6, cited here; nothing else shared by the change. No other open pull request changes this roadmap.
- Source independence: 2 passages compared with 0 sources, changed passages only (supplier section numbers and pointers in the roadmap's own words). Largest share of the locators: Green 1955, 17 of about 162, which could not be read. The arrangement was not compared: the diff adds, removes and reorders no layer.
- Research link: Layers 4 and 5 are the character theory of finite reductive groups and of `GL_n(𝔽_q)` of Deligne–Lusztig (1976) and Green (1955), with Kondo (1963) and Shintani (1976); Layer 6 is the depth-zero theory of Moy–Prasad (1996). The README ties them to Alpöge's 2026 formal proof of GRH for Dirichlet `L`-functions. Rests on the README and the sources read.

## Not verifiable

- Digne–Michel 1991, Proposition 10.15, and Deligne–Lusztig 1976, Proposition 6.4 (3.4): no legal copy; untouched by this change.
- Green 1955, Carter 1985, Digne–Michel 2020, Macdonald 1995, Brundan–Dipper–Kleshchev 2001, Piatetski-Shapiro 1983, Kawanaka 1987: not read, as in the previous reviews; the change does not touch what cites them.

## Source issues

- none

## For the human reviewers

- This roadmap is on `main` and names as a supplier DeligneLusztigTheory, a roadmap this same pull request adds (README, supplier contracts, "From TauCetiRoadmap.DeligneLusztigTheory"); the dependency check reports no upward edge. Whether that is acceptable is yours to decide.
- The family's Method labels and the formal-proof declaration names rest on [FormalProof], Alpöge's Lean formalisation (README, References, entry [FormalProof]), a public repository that states no licence; names and paths are cited, no code.
- Not tested: Green 1955, the source with the largest share of the locators, could not be read, so the wording was not compared with it.
- The recorded decisions on sections leaving the family's roadmaps were not needed for this change: it removes no layer or section of this folder.
