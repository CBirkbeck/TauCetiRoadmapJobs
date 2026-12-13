# Review of ClassicalAdicEtaleCohomologyPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The change only rewrites three citations of AdicCoefficientsAndComparisons (in the *Needs:* lines of §§0.3 and 1.1 and in the scope paragraph) from slugs to §§L2.4, L2.5. At this head those ids are exactly the two sections the slugs named, because the same pull request numbers that supplier's Layer L2. Those sections state what §§0.3 and 1.1 use (Z Lemma 2.1.4 and Corollary 2.1.5), and no layer, item or Lean declaration is removed. There are no findings. There are two small corrections and one format note, all on text the change did not write, and none blocks. Nothing is left for a human to decide.

## C01 — Untouched text: Exact supplier contracts still carry eleven supplier gaps inherited from main

Sections 0.3, 1.1 and later sections rest on statements that no supplier section states yet. They are written as "What <Supplier> must provide (gap:…)" contracts: gap:valuation-formal-proper-mapping, gap:finite-formal-quotients and gap:polystable-uniformization-zigzag (AdicSpacesPartIII, lines 1224–1234); gap:finite-branched-covers and gap:proper-generic-smoothness (AdicSpacesPartV, lines 1282–1284); gap:valuation-upper-shriek, gap:valuation-duality-amplitude and gap:valuation-canonical-reflexivity (SchemeAndStackFoundations, lines 1300–1304); gap:general-nearby-coherence and gap:integral-toric-field-extension (PadicHodgeTheory, lines 1328–1330); and gap:quasi-excellent-direct-images (EtaleCohomologyFoundations, line 1354). The *Needs:* lines this change edits still point at two of them ("with the valuation-upper-shriek contract"), as they did on main.

The repair would state each one in its supplier, as a new section at the end of the layer the contract names (SchemeAndStackFoundations after §2.21's run, AdicSpacesPartIII R2, AdicSpacesPartV RZ.1/RZ.2, PadicHodgeTheory Layer 2, EtaleCohomologyFoundations F), and cite it by its id. A statement special to this roadmap would instead be stated here. This does not block: the gaps predate the change.

## C02 — Untouched text: 145 source locators end with a line number of a text extraction, which no reader can resolve

Examples are "AC line 5504" in §0.3, "Z line 831" in §1.1, and "SW line 3295" in the scope paragraph, which this change edited but in a clause it did not write. The count is 65 for Z, 35 for BH, 22 for Han, 12 for AC, 4 for FQ, 3 for H, 2 for PS, and 1 each for SW and U. A reader holding the arXiv or published version has no such line numbers. Each one already stands beside the theorem number and the printed page, which locate the statement on their own, so deleting the "<key> line N" parts loses nothing.

## N01 — Untouched text: the SchemeAndStackFoundations contract paragraph (line 1306) still cites the two supplier sections by slug

The three citations this change rewrote now read "AdicCoefficientsAndComparisons §§L2.4, L2.5". Line 1306 still reads "L2/fp-compactification-limit (`fpCompactificationLimit`) and L2/fp-strict-cofiltered (`fpStrictCofiltered`)", and `fpCompactificationLimit` is only a proposed target name in the supplier's §L2.4: its `Suggested.lean` declares `fpStrictCofiltered` alone. One possible wording is "AdicCoefficientsAndComparisons §§L2.4, L2.5 (`fpStrictCofiltered`)".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.3 almost coherent proper duality (sample; *Needs:* changed) | n=0, f=id, A=B=O_Cᵃ/p; n=1 | n=0: both sides O_Cᵃ/p in degree 0. n=1: resolution of O_C/p over O_C/p² has differential p, Hom kills it, Extⁱ=O_C/p for all i≥0, so H¹=O_Cᵃ/p | Check true | none |
| §0.3, other Checks; locator | smooth curve; two-point split cover; AC §5.5 | Ω¹[1] has H⁻¹=Ω¹; counit B⊕B→B is a sum, (1,0)↦1. AC Def 5.5.2, Thm 5.5.5 p.129, Lemma 5.5.6 (A∈D⁻_acoh, B∈D⁺_aqc), Thm 5.5.7 p.130 match | locator and hypotheses agree | none |
| §1.1 formal dualizing complexes (*Needs:* changed) | Spf O_K (d=0); Spf O_K⟨T₁,T₂⟩; Z §2.4 | d=0: ω•=O_K, amplitude [0,0]. d=2: generator dT₁∧dT₂ in degree −2. Z Thm 2.4.4(1)–(3) p.19, Cor 2.4.5 p.20: amplitude [−d,0], Ω̂ᵈ[d], flatness | locator agrees | none |
| Supplier §L2.4, as cited by §§0.3, 1.1 | Spec(O_C/pⁿ⁺¹) as a limit of noetherian affine schemes | colimit of Comp_fp is an equivalence: directed system, least index, affine transitions, as in Z Lemma 2.1.4 p.10; covers the valuation quotient | states what is used | none |
| Supplier §L2.5, as cited by §§0.3, 1.1 | u=v; B=C=Y⊔Y with id and fold | u=v gives E=B. Fold: E = first copy, preimage of the interior is all of E, so E→B is strict. Matches Z Cor 2.1.5(1)–(3) p.11 | states what is used | none |
| §3.7 headline `monomial_root_duality` | m=0; n=0; p=2, n=1, m=1 | m=0: τ=id, pairing is multiplication, Ext^k(A,A)=0. n=0: A=𝔽_p, positive-exponent monomials vanish on both sides. p=2: A₁≅A⊕A/(y)⊕A/(x), τ(x²)=x | consistent | none |
| §3.7 Ext vanishing at p=2, n=1, m=1 | Ext^k_A(A/(y),A), k≥1 | periodic resolution by x and y; Hom complex A→A by y, then x; ker x/im y=(y)/(y)=0 and ker y/im x=0 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 | SchemeAndStackFoundations §§2.18–2.21 | yes (on main and at head) | on its stated bases | valuation-quotient case is the inherited gap:valuation-upper-shriek (C01) |
| §0.3 | AdicCoefficientsAndComparisons §§L2.4, L2.5 | yes, at this head; on main the same sections carry the slugs only | yes | ids created by this same pull request; no other open pull request renumbers them |
| §0.3 | EnhancedDerivedSheaves §§0.1–0.4, E1.1–E1.5 | yes | yes: ringed-site enhancement 0.1–0.4, tensor–Hom 0.3 and E1.4 | unchanged item |
| §1.1 | SchemeAndStackFoundations §§2.18–2.21 | yes | on its stated bases | the valuation-base cases are the inherited contracts (C01) |
| §1.1 | AdicCoefficientsAndComparisons §§L2.4, L2.5 | yes, at this head | yes | as above |
| §1.1 | AdicSpacesPartIII §§R2.2–R2.8 | yes | yes: admissible formal schemes, generic fibres, flattening, completions | unchanged item |
| §1.1 | DerivedModuleAlgebra §§1.1–1.8 | yes | yes: derived limits, derived completion, Tor amplitude | unchanged item |

- Merge base against head: no heading removed or added, no Lean declaration removed, added or restated; the three changed lines change citations only.
- Source locators checked against the text: 5 (AC Def 5.5.2, Thm 5.5.5, Lemma 5.5.6, Thm 5.5.7; Z §2.4; Z Lemma 2.1.4 and Cor 2.1.5 behind §§L2.4–L2.5), all correct. The other sampled targets (§§1.4, 1.7, 2.4, 2.7, 3.1, 3.3, 3.5, 3.8, 5.2, 5.3, 5.6, 5.8, 5.9, 7.3) lie outside the change and were not re-read.
- Cross-roadmap citations resolved: the 7 rows above, plus AInfCohomology §§AI.6.1–AI.6.2, ClassicalAdicEtaleCohomology §§1.1–1.4 and AdicSpacesPartV RZ.0–RZ.5 for the overlap check. The only other open pull request that changes this folder leaves its README and the supplier's L2 headings as they are, and the two heads merge cleanly.
- Automatic checks: all passed. The dependency check printed `depcheck: 35 roadmaps, 158 edges, 0 problem(s)`: no UPWARD or CYCLE line. AdicCoefficientsAndComparisons is on main and earlier in the merge order.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/Suggested.lean` gives one warning, `declaration uses 'sorry'` (the headline), and no error. The file is unchanged by this pull request. The elaborated types of its 8 declarations were compared with §3.7, and none lost a binder.
- Overlap check: read ClassicalAdicEtaleCohomology, AInfCohomology and AdicSpacesPartV (on main and as open heads). Shared objects and their owners: rigid étale sites and coefficients, ClassicalAdicEtaleCohomology §§1.1–1.4; the one-block semistable chart and tower, AInfCohomology §§AI.6.1–AI.6.2 (§3.1 here extends it to products); rigid Zariski geometry and resolution, AdicSpacesPartV RZ.0–RZ.5. This change moves no ownership.
- Source independence: changed passages only. 3 changed citation clauses were compared with 2 sources (AC §5.5, Z §§2.1 and 2.4); none is shared, since the clauses carry section ids only. The largest share of locators is Z, 66 of 123. The arrangement was not compared, since no layer is added, removed or reordered.
- Research link: Layers 0–5 develop Zavyalov's mod-p and p-adic Poincaré duality for smooth proper rigid spaces (Zavyalov 2021, Z). Layer 7 develops Bhatt–Hansen's all-torsion Zariski-constructible proper base change (2021, BH), and §7.7 Heuer's constant proper cohomology sheaves (2025, H). This rests on the README summary and Z and BH.

## Not verifiable

- none in the changed passages. H (Heuer 2025) is settled as uncertified, and none of its locators lies in the change.

## Source issues

- **Misprint** in AC at Theorem 5.5.5, p. 129: the source writes the pushforward Rf_* from the almost category of Y to that of X; it should go from X to Y, as in Theorem 5.5.8(3); affects nothing.
- **Misprint** in AC at Lemma 5.5.6, p. 130: the source says the comparison is an isomorphism in the almost derived category of X; both sides are complexes on Y, as its proof says; affects nothing.
- **Misprint** in Z at Theorem 2.2.3, p. 11: the source defines the upper-shriek pseudofunctor on separated finitely presented R-schemes; the section fixes the base S, so it should read S-schemes; affects nothing.

## For the human reviewers

- none
