# Review of NeronModelsAndSemistableAbelianVarieties (pull request #8589 at b7db0ce)
**Verdict:** accepted

**Summary.** An incremental re-review of the 39 lines this folder gained since `6b03e1e`: the sentence in Layer 3's Dependencies, the supplier-contract entries and the consumer line that record what §3.15 uses and who uses it. Every added line was checked against the supplier section or library declaration it names and against the *Needs:* line of §3.15, and all agree; the pull request's title and description describe this folder's change correctly. There is no finding. One small correction on text that is not this pull request's, no format note, and nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, thirteen supplier lists on *Needs:* lines and in Dependencies paragraphs are written without a section sign

A list such as "AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1.1–A1.2 (…), A1.8" (line 400), "AbelianSchemesAndArithmeticModuli §A3.1 (isogenies) and A6.5" (line 1432) or "CrystallineCohomology CR.2.1, CR.2.3, CR.3.4" (lines 2955, 3055, 3414, 4214) names the roadmap once and then gives ids with no sign of their own; the tools that build the supplier edges from these lines are not sure that the later ids belong to the named roadmap, so an edge can be lost without warning. The other lines are 2645, 2674, 2952, 3171, 3447, 3746 and 3747. None of them is in this pull request's change (its added lines are 1637–1690, 1724–1730, 4268–4269, 4654–4655, 4727–4730, 4796–4816 and 4867–4869), so this is for a separate pull request: write each with `§§` after the roadmap's name ("AbelianSchemesAndArithmeticModuli §§A3.1 (isogenies) and A6.5", "CrystallineCohomology §§CR.2.1, CR.2.3, CR.3.4").

## Deferred findings

- D01 — stands

## Previous findings

- The previous review had no finding (no R0n). Its two small corrections:
- C01 (the number SchemeAndStackFoundations §4.26 is shared with other open pull requests) — not repaired: deferred (D01).
- C02 (unrecorded suppliers and consumer of §3.15) — repaired: "Section 3.15 uses SchemeAndStackFoundations §§0.11, 2.3, 2.6, 2.11, 2.20, 4.6 and 4.26 …" in Layer 3's Dependencies; two new `### From` subsections; a consumer line for DivisorClassesOnSurfacesOverFiniteFieldsPartII.

## Verified sound

| Statement | Instances tried | Values, this README | Values, supplier or library | Result |
|---|---|---|---|---|
| Layer 3 Dependencies sentence against §3.15's *Needs:* | item-by-item comparison | 7 + 2 + 2 + 1 = 12 sections, 2 declarations | *Needs:* of §3.15: the same 12 sections and 2 declarations | agree |
| 3.15 (b′) finiteness step (cited by the new Mathlib entry) | `g_F̄` proper and locally quasi-finite | "a proper, locally quasi-finite morphism is finite" | `IsFinite.of_isProper_of_locallyQuasiFinite [IsProper f] [LocallyQuasiFinite f] : IsFinite f`, `Mathlib/AlgebraicGeometry/ZariskisMainTheorem.lean` | agree |
| 3.15 (b′) descent step (new Tau Ceti entry) | base change along `Pic⁰_{C,F̄} → Pic⁰_{C/F}` | finite after surjective, flat, quasi-compact base change implies finite | instance `DescendsAlong @IsFinite (@Surjective ⊓ @Flat ⊓ @QuasiCompact)`, `TauCeti/AlgebraicGeometry/Descent/MorphismProperty.lean` | agree |
| Negative control of 3.15 (b), Check 2 | `X = E₁ × E₂`, `C = E₁ × {0}` | `u^*` from dimension 2 to 1; kernel of `Pic⁰` map `{0} × E₂^∨`, dimension 1 | a proper map with positive-dimensional kernel is not quasi-finite, so not finite | agree |
| Contract entry for SchemeAndStackFoundations §4.26 | (p) infinite field, (p′) finite field | "(p), over an infinite field, and (p′), over a finite one" | §4.26 at this head: (p) `k` infinite, `n ≥ 2`; (p′) `k` finite, every large `n`; the repair since `6b03e1e` touched (q) only | agree |
| Contract entry for AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.13 (i) | smooth `X` with `H⁰ = F` | separated commutative, locally of finite type, commutes with field extension; `G⁰` proper for geometrically normal `X` | §2.1 and §2.13 (i) at this head say the same; smooth implies geometrically normal | agree |
| Contract entry for GroupSchemesOverABase §4.6 | — | open, hence closed, normal, quasi-compact, geometrically irreducible, commutes with field extension | §4.6: the same clauses, "an open subgroup being also closed" | agree |
| Consumer line | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§3.7, 3.9 | 3.15 (a) for §3.7; 3.15 (a′) for §3.9 | consumer's routes: §3.7 cites §3.15 (a), §3.9 cites §3.15 (a′) | agree |

The rows for untouched statements stand as in the previous review, of `6b03e1e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 3 Dependencies (for 3.15) | SchemeAndStackFoundations §§0.11, 2.3, 2.6, 2.11, 2.20, 4.6 and 4.26 | yes | yes: `unramified_criteria` in §0.11, `ample_serre_vanishing` and flat base change in §2.6, `hilbert90` in §2.11, `cm_serre_duality` in §2.20, Bertini (p), (p′) in §4.26 | §4.26 number shared (D01) |
| Layer 3 Dependencies (for 3.15) | AlgebraicModuliForArithmeticGeometry §§7.3 and 7.6.1a | yes | yes: `picard_infinitesimal_lifting`, `sectionPicardSplit` | |
| Layer 3 Dependencies (for 3.15) | AlgebraicModuliForArithmeticGeometryPartII §§2.1 and 2.13 | yes | yes: Picard scheme over a field; properness of `G⁰` | §2.13 added by this pull request |
| Layer 3 Dependencies (for 3.15) | GroupSchemesOverABase §4.6 | yes | yes: identity component over a field | |

- Source locators checked: none in the change (the added lines cite no source). The seeded sample (1.9a, 2.2, 4.3, 4.5, 4.6, 4.11, 4.12, 4.13, 5.0b, 5.2, 5.3, 5.3h, 6.1, 6.8, 6.10) falls in no changed or affected passage.
- Library declarations opened at the pins: 2 (table above); the Zariski entry's "in the same file" is right.
- Cross-roadmap citations resolved at this head: 12 sections in four roadmaps, and the six backticked supplier names in the new contract lines, each found in the section the line gives.
- Supplier direction: GroupSchemesOverABase §§4.2 and 4.8 need §§2.3 and 2.2 of this roadmap, and §3.15 needs GroupSchemesOverABase §4.6; nothing in either roadmap needs §3.15, so there is no cycle of sections. Dependency check: `depcheck: 147 roadmaps, 755 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ee1648fd958d (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` warnings at lines 68, 83, 112, 124 only; the file is unchanged since the merge base. No change outside the pull request's own folders and record.
- Fingerprints: 16 units of this folder (Layer 3, §§3.1–3.14, 3.9a) change by the sentence appended to Layer 3's Dependencies; the record calls each editorial and that is right: the sentence names suppliers of §3.15 only, and no hypothesis or conclusion of an older unit changes.
- The pull request's text against this head: the paragraph on supplier additions names §3.15, its entries in Layer 3's Dependencies, the supplier contracts with the two new subsections and the downstream consumers; the fingerprint sentence names the 16 units; the shared number §4.26 is stated. Nothing contradicted or left out for this folder.
- Filed text: none found.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli and ArithmeticGaloisRepresentations; nothing shared. No open pull request drops an id this README cites. #6719 conflicts textually with this head and the description lists it under "Also changed by"; #6810 and #8864 merge cleanly.

Source independence: changed passages only. The 39 added lines cite no source and hold no source wording; 0 passages compared with 0 sources. No layer was added, removed or reordered, so the contents were not compared.

Research link: §3.15 is the curve-section step behind 3.10's quotient-of-a-Jacobian lemma (Milne, *Jacobian Varieties*, Theorem 10.1, as the README cites it); its finite-field form rests on Poonen 2004. The consumer uses it toward finiteness of Ш and Birch–Swinnerton-Dyer over global function fields. The line rests on this README and the consumer's README.

Scope: mainstream mathematics — the change adds §3.15, a curve-section result stated in Poonen, Ann. of Math. (2) 160 (2004), 1099–1127, Theorems 3.3 and 3.7 (venue verified from the arXiv record's journal reference), and in Milne, *Jacobian Varieties* (Springer, 1986), §10, as the README cites it (not opened). No cited author is the pull request's author.

## Not verifiable

- Milne, *Jacobian Varieties*, Theorem 10.1: not opened in this round. The change does not cite it; it bears only on the `Research link:` and `Scope:` lines, which say so.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
