# Review of ClassicalAdicEtaleCohomologyPartII (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 140 lines changed since `c60dbbb`: the change drops 91 extraction line numbers from source locators and rewrites one supplier citation by section id, and touches no statement. No finding. The previous review's point on the slug citation is repaired; its point on line-number locators is repaired in part (54 remain) and the inherited supplier gaps stand, so there are two small corrections and no format note, none blocking. Nothing is left for a human to decide.

## C01 — The supplier contracts still carry eleven supplier gaps inherited from main

Sections 0.2, 0.3, 1.1 and later ones rest on statements that no supplier section states, written as "What <Supplier> must provide (gap:…)": gap:valuation-formal-proper-mapping, gap:finite-formal-quotients and gap:polystable-uniformization-zigzag (AdicSpacesPartIII); gap:finite-branched-covers and gap:proper-generic-smoothness (AdicSpacesPartV); gap:valuation-upper-shriek, gap:valuation-duality-amplitude and gap:valuation-canonical-reflexivity (SchemeAndStackFoundations); gap:general-nearby-coherence and gap:integral-toric-field-extension (PadicHodgeTheory); gap:quasi-excellent-direct-images (EtaleCohomologyFoundations). The contract paragraph this change edits (line 1306) still closes on them: "The three SchemeAndStackFoundations contracts extend its §§2.19–2.21".

The repair would state each one in its supplier as a new section at the end of the layer the contract names and cite it by its id, or state it here if it is special to this roadmap. The gaps are on main already, so this does not block.

## C02 — Fifty-four source locators still end with a line number of a text extraction, one of them in a layer, and the description reads as if the layers were clear of them

A reader holding the arXiv or published text cannot resolve "H line 802" or "Z line 3188". The change removed 91 of the 145 (counted in the diff); 54 remain: one in §7.7 (line 1150, "p. 279; H line 802"), 45 in the contracts for AdicSpacesPartIII, AdicSpacesPartV, EnhancedDerivedSheaves, PadicHodgeTheory and EtaleCohomologyFoundations (lines 1226–1356), and the rest in the References (lines 1368–1373), whose opening sentence "Line locators refer to the source-service extraction for the specified version" explains them. Each stands beside a theorem number and printed page that locate the statement alone, so deleting the "<key> line N" parts, and that sentence with them, loses nothing.

The description says "Ninety-one line numbers of a text extraction, which ended source locators in the layers, the worked examples, Scope and ownership and that contract, are dropped". The count is right, but §7.7 keeps one. Either drop the remaining 54 as well, or add to the description: "one in §7.7 and those in the other supplier contracts and the References stay".

## Previous findings

- none: the review of `c60dbbb` accepted with no finding (no R-numbered point). Of its small corrections: C01 (inherited gaps) not repaired, C01 above; C02 (line locators) partly repaired, "(Z Theorem 5.5.2, pp. 81–82 …)" now without its line number, 54 others left, C02 above; C03 (slug citation) repaired, "AdicCoefficientsAndComparisons §L2.4 and §L2.5 (`fpStrictCofiltered`)", and the description now has this roadmap's entry.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.6 finite p-power duality (locator changed; Z Theorem 5.5.2) | X a point, d=0; X=ℙ¹, d=1 | point: Λ_n⊗Λ_n→Λ_n is multiplication, adjoint the identity. ℙ¹: left Λ_n⊕Λ_n(−1)[−2]; right RHom(Λ_n(1)⊕Λ_n[−2],Λ_n)[−2]=Λ_n(−1)[−2]⊕Λ_n | sides agree; matches Z line 3920 | none |
| §3.5 top map, quotient by (1−ζ_p)-torsion (locator changed; Z Theorem 4.2.30) | d=0, R⁺=O_C | R⁰ν_*Ô⁺=O_𝔛, torsion 0, quotient O_𝔛; ω_𝔛(0)=O_𝔛; the principal-ideal quotient would give O/(1−ζ_p)≠O | torsion reading is the source's (Z line 2804) | none |
| AdicCoefficientsAndComparisons §L2.5, cited by the rewritten contract paragraph | B=C=Y⊔Y over a point Y, u=id, v=fold | (u,v): b₁↦(1,1), b₂↦(2,1); diagonal {(1,1),(2,2)}; equaliser {b₁}, a strict open-closed piece | "strict refinements over every qcqs base" is what §L2.5 states | none |

The rows for the roadmap's other statements stand as in the previous review, of `c60dbbb`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract for SchemeAndStackFoundations (line 1306) | AdicCoefficientsAndComparisons §L2.4 | yes, heading "L2.4 Finitely presented compactifications over a limit" | yes | the slug stands in the heading; `fpCompactificationLimit` no longer named |
| contract for SchemeAndStackFoundations (line 1306) | AdicCoefficientsAndComparisons §L2.5 | yes, heading "L2.5 Strict cofilteredness …" | yes: qcqs base, no noetherian hypothesis | `fpStrictCofiltered` is declared in that roadmap's `Suggested.lean` |
| Examples of Layer 1 (line 288, locator changed) | AdicSpacesPartIII §R2.12 | yes, "R2.12 formal models with reduced special fibre over an algebraically closed field" | yes | algebraically closed hypothesis as the example says |

- Change since `c60dbbb`: 70 lines replaced in the README, none in `Suggested.lean`; 91 "<key> line N" parts removed (counted), one citation rewritten; no heading, layer, target or source added or removed; all 7 layers keep id and title against the merge base `05dde72`.
- Source locators checked against the text, where the seeded sample falls in changed passages: 15 sections (§§1.1, 1.2, 1.6, 2.2, 2.5, 3.1, 3.2, 3.4, 3.5, 3.7, 3.8, 3.9, 4.1, 4.6, 5.6), over sixty numbered items of Z located with their printed pages (Z lines 820–3920); every theorem number and page range agrees; statements read in full for Theorem 2.4.4, Lemmas 2.4.7, 2.7.3, 3.2.3–3.2.4, Theorem 4.2.30, Lemma 4.4.23, Theorem 5.5.2.
- Cross-roadmap citations resolved: the 3 rows above, headings opened at this head.
- Pull-request text: title and description (as quoted, to the cut) read against this head. The entry for this roadmap agrees with the head: no layer divided; §§0.3, 1.1, the scope paragraph and the contract cite §§L2.4, L2.5; ninety-one line numbers dropped. "the 91 changed READMEs" agrees with the diff against the merge base (91). One sentence is imprecise, C02.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 42 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 89, no error; the file is unchanged since `c60dbbb` and its 8 elaborated types lost no binder.
- Overlap check: read ClassicalAdicEtaleCohomology, AInfCohomology, AdicSpacesPartV; rigid étale sites and coefficients are owned by ClassicalAdicEtaleCohomology §§1.1–1.4, the one-block semistable chart and tower by AInfCohomology §§AI.6.1–AI.6.2 (§3.1 here extends it to products), rigid Zariski geometry and resolution by AdicSpacesPartV RZ.0–RZ.5; nothing shared has two owners. No cited id is dropped by an open pull request; the other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 15 passages compared with 1 source (Z), none shared (the change deletes locator fragments and writes no prose); largest share Z; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 0–5 develop the mod-p and p-adic Poincaré duality for smooth proper rigid spaces of Zavyalov (2021, Z); Layer 7 the Zariski-constructible proper pushforward and base change of Bhatt–Hansen (2021, BH); §7.7 serves Heuer (2025, H). Rests on the README summary and on Z and AC as read.

Scope: mainstream mathematics — arithmetic geometry; the duality headlines are Zavyalov, Annals of Mathematics 201 (2025), 647–773 (journal page read); base change is Bhatt–Hansen, read as arXiv:2101.09759v2, journal not verified; no cited author is the pull request's author; rests on ClassicalAdicEtaleCohomology on main.

## Not verifiable

- H (Heuer 2025) is settled as uncertified; its publisher page sits behind a sign-in, so its venue and the locator of §7.7 were not read.
- The journal of BH was not verified: its arXiv page carries no journal reference.

## Source issues

- none

## For the human reviewers

- none
