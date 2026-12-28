# Review of AbelianDualityOnToriPartII (pull request #9800 at 5da47b8)
**Verdict:** accepted

**Summary.** Accepted for human final approval: the grid-lemma attribution has the correct hypotheses and sign and preserves the more general statement used by the looms. Three previous small corrections are repaired; the supplier-section renumbering remains deferred. There are no findings or small corrections and one carried format note, none blocking; no new question requires a human decision.

## N01 — The family suppliers' section ids remain in the Dependencies paragraphs

In `TauCetiRoadmap/AbelianDualityOnToriPartII/README.md`, lines 869–871 still direct readers to the layer's Dependencies for the supplier sections, which lines 1176–1177 supply. As previously noted, these ids could also appear directly in the *Needs:* lines.

## Deferred findings

- D01 — stands

## Previous findings

The previous report contained no P1 or P2 findings.

- C01 — repaired: the description now names all six family suppliers, says each must reach main first, and separates them from consumers.
- C02 — not repaired: deferred (D01).
- C03 — repaired: `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 11232–11234, supplies the Tate 1968 bibliographical entry and both cited locators.
- C04 — repaired: README lines 811–813, 1211–1213 and 1284–1287 identify the pinned theorem, its exact-middle-row identity-map case, and the looms' more general map.
- N01 — not repaired: README lines 869–871 retain the indirect *Needs:* references; the explicit section ids remain at lines 1176–1177.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.7(a), including the newly cited Tau Ceti case | Integral grid of README lines 875–882; all-zero grid | Integral: left α; right −(−α) = α, unsigned right −α. Zero: 0 = −0. | Same negative sign; integral middle row is short exact | Attribution repaired |
| §3.7(a), identification of the loom's map | n = 1, p = 3, z = 2, a = id; n = 0 | dot(2)(a(1)) = 2·1 = 2, whereas id(1) = 1; empty sum gives 0 | General f is retained, not replaced by id | No target changed |
| Residue trace cited by the supplier's added list entries | ℙ¹ over 𝔽₃, S = {∞}; pair t⁻² with t dt and dt | t⁻¹dt = −u⁻¹du: residue −1 = 2; t⁻²dt = −du: residue 0; dual coordinates −1 and 0 | Matches JacobianChallenge §B.2 and the cited trace convention | Bibliography and dependency entries repaired |

Rows for untouched statements stand as in the previous review, of `0cf6c37`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.7 | AbelianDualityOnTori §1.1 | yes, #9832 | yes: pockets, compact complexes and their exact sequences | Recalled from CrystalsAndSyntomicWindowsPartVI |
| 3.7 | AbelianDualityOnTori §2.8(b) | yes, #9832 | yes: functoriality and natural connecting maps | Same cohomology convention |
| 3.7 | AbelianDualityOnTori §3.10(c) | yes, #9832 | yes: cap is trace of the row-extension boundary | Flip gives the formula used |
| 3.7 | AbelianDualityAndLifting §3.6(d) | yes, #9810 | yes: row extensions and their existence | Applies to the chosen points |
| SchemeAndStackFoundations 3.9, added list entries | JacobianChallenge §B.2 | yes, main | yes: residue trace, residue theorem and Serre duality | Supplier README lines 7497, 11102–11103 |

- Filed text: one section compared, §7 of board issue 45409; departures: none. Its grid statement, loom formula and statuses are unchanged.
- Sources: Tate 1968, §3 Theorem 3 and Corollary, p. 155; §4 Theorem 5, p. 158, and Corollary, p. 159: four locators checked for the added reference.
- Pinned library: one newly cited declaration opened, `TauCeti/Algebra/Homology/HomologySequenceLemmas.lean:622`; its six short-exactness hypotheses and composition order match the attribution.
- Cross-roadmap citations: five rows resolved against main and the supplied open heads; no new supplier edge.
- Automatic checks at this head: all passed, including the targeted build, dependency, section and supplier-gap checks; no failure set aside.
- Direct verification: targeted build and `lake env lean` pass with six `sorry` warnings only; a fresh `#check @` probe of all ten declarations retains the stated ring and prime hypotheses.
- Change boundary: only the two declared roadmap folders and their fingerprint record differ from the base; no statement or Lean declaration changed since `0cf6c37`; `core = true`.
- PR text: title, `roadmap-summary` block and prose agree with the new folder, its headline statements, supplier addition and dependency roles.

Fresh dependency-check output:

```text
depcheck: 159 roadmaps, 1070 edges, 0 problem(s)
```

Fresh section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 9ba955ae56d7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read AbelianDualityOnTori, CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartII, FunctionFieldLeadingTerms and CrystalsAndSyntomicWindows. Owners remain Part I for cap and compact-cohomology functoriality, Part VI for pockets, Part II for Cartier and pulses, and CrystalsAndSyntomicWindows for the Artin–Schreier sequence; FunctionFieldLeadingTerms consumes the family. The general grid statement remains here; the exact identity-map case is cited from Tau Ceti. The search of open heads and main found no second owner of the general grid statement.

Source independence: changed passages only: six passages compared with pinned Tau Ceti, Tate 1968 and JacobianChallenge §B.2; no copied expression beyond mathematical terminology. Largest external-source share remains OAI26lib, 30 of 52 locators as counted previously. No layer was added, removed or reordered; the previous independent-arrangement assessment stands.

Research link: 3.9 and 3.12 are the `p`-part of flat duality for abelian schemes over an open curve over a finite field, in the setting of Milne (ADT III, Theorem 9.4, 2006) and Suzuki (2020); Milne III, Corollary 9.7 uses that duality for finiteness of `Ш` and Birch–Swinnerton-Dyer for Jacobians. Rests on the README's 3.10 and those texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published and personal mathematics: laws, the residue character, the watches and the duality instance are carried by the OpenAI formal library (Duality.lean, Spec.lean, Residue.lean read at 25d68c0), built on arithmetic tensor geometry (OAI26TCD §1.3). Field: arithmetic geometry. No cited author is the pull request's author. Fit: 0.11 is at the pins.

## Not verifiable

- Untouched source proofs and source-version comparisons were not repeated; the corresponding limitations of the review of `0cf6c37` remain.

## Source issues

- none

## For the human reviewers

- none
