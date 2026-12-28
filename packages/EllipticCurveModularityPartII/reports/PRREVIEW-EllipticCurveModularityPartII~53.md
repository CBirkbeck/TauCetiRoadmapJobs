# Review of EllipticCurveModularityPartII (pull request #9843 at 4652196)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `ece7efb`. The four corrected sentences (the Summary's paragraph on the second theorem, the citations of 1.8 and of `deletion_level_full_two_realization` in 5.6, and the third Check of 5.6) are now true: Bennett–Siksek's F, G and H on p. 360 carry the square roots, as Kraus's equations (7)–(9) do, so their Theorem 4 has the threshold H♯ and 169 at level 11 is only the value of the majorant H_K. Accepted with no findings and no small corrections; one format note on untouched text is carried over from the previous review for a separate pull request, and nothing is left for a human to decide.

## N01 — Untouched text: two citations of ImaginaryQuadraticClassNumber still use its former id §H3.6

In `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`, two places cite ImaginaryQuadraticClassNumber §H3.6: the scope paragraph (line 1036) and the class-number contract (line 1096). Two others use the supplier's present heading §3.6, "Recovering D and the field theorem": the *Needs:* line of 5.0a (line 475) and Layer 5's Dependencies (line 569). The supplier's renumbering note maps H3.6 to §3.6, so no citation breaks. Writing §3.6 in all four places would make them uniform. This is for a separate pull request.

## Previous findings

- The previous review of this folder (of pull request #4629 at 5ec944d) had no R findings and no small corrections.
- Its N01 is not repaired: "ImaginaryQuadraticClassNumber §H3.6" is still at lines 1036 and 1096. The change does not touch or affect these lines, so the note is carried above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Summary (changed): at level 11 H♯ is 13+4√3 and the majorant is 169 | N=11 | μ(11)=12, g⁺=1, μ(44)=72; G♯=(√12+1)²=13+4√3≈19.93 > F♯=3+2√2≈5.83; H_K=max(9,169)=169 | true | none |
| Summary and 1.8 (changed): Bennett–Siksek's F, G, H are Kraus's F♯, G♯, H♯ | published p. 360 drawing operators; arXiv:1709.01022v1 TeX §2; Kraus (7)–(9) | p. 360: radical glyph, 24.0 pt vinculum over μ(n), 21.6 pt fraction bar, "+1" outside; TeX `\sqrt{\frac{\mu(n)}{6}}+1`; Kraus radicals | true | none |
| 1.8: F♯≤F_K, G♯≤G_K, H♯≤H_K for N>0 | N=1, 3, 11, 35 | N=1: 1=1, 4=4; N=3: G♯=9≤25; N=11: 5.83≤9, 19.93≤169; N=35: (1+√8)⁶≈3151≤9⁶=531441 | true | none |
| 1.8 locator: Kraus (7)–(9), pp. 1143–1144 | printed running heads | (7) on p. 1143; (8), (9) and Théorème 4 on p. 1144, all §3.1 | true | none |
| 5.6 citation (changed): BS Theorem 4 has the same threshold and assumes irreducibility | BS §2, pp. 358–360 | ℓ≥3 (§2), E[ℓ] irreducible (notation of Thm 3), full 2-torsion, ℓ>H(M₀) with H=H♯; conductor M₀ | true | none |
| 5.6 Check 3 (changed) | ℓ=7, 19, 23 at M₀=11 | 7>5.83; 19<19.93<23<169 | true | none |
| 5.6 statement, degenerate ℓ | ℓ=2, 3; M₀≥1 (§2.2) | μ(lcm(M₀,4))≥6 gives H♯(M₀)≥4, so ℓ≤3 never exceeds H♯; Lean hypothesis `sharpH (deletionLevel E ell) < ell` | ℓ≥5 forced, as stated | none |
| 4.7 (cites Kraus Théorème 4; unaffected) | Kraus p. 1144 | p≥5, ρ̄ irreducible of weight 2, p>H(N(ρ̄)); realization at N(ρ̄) with full 2-torsion | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.6 | EllipticCurves Layer 4 | yes, on main | yes: kernel of reduction torsion-free at odd p, so rational 2-torsion injects into E(𝔽_q) | citation unchanged |
| 5.6 | SerreWeightAndLevelOptimisation §§6.1–6.3 (deletion-level-lowering) | yes, headings 6.1, 6.2, 6.3 | yes: M₀, the level-M₀ newform, good and removed-prime congruences | through the contract |
| 5.6 | EllipticCurveModularity Layers R29.3–R29.4 (elliptic-modularity) | yes | yes: attached newform, level equals conductor | through the contract |
| 5.6 | AutomorphicGaloisRepresentations §§6.1, 6.2, 6.4 (newform-quotient) | yes | yes by headings: Tate-module decomposition, residual representation, conductors | through the contract, unchanged since main |
| 5.6 | AutomorphicGaloisRepresentations §§6.2–6.3 (newform-residual-representation) | yes | yes by headings: residual representation, full Hecke algebra | through the contract, unchanged since main |
| 5.6 | WeightsInEtaleCohomology R34.5–R34.6 (coefficient-bound) | yes, its §6.1 "Eigenform purity and the Ramanujan bound" | yes: \|c_q\|≤2√q | through the contract |

- Downstream use: `deletion_level_full_two_realization`, 6 clauses: E/ℚ elliptic → Mathlib `WeierstrassCurve`, `IsElliptic`; full rational 2-torsion → §5.1 `FullRationalTwo`; M₀ → §2.2 `deletionLevel`; H♯ → §1.7 `sharpH`; exact conductor → Tau Ceti `WeierstrassCurve.algorithmicConductor`; Galois isomorphism → §2.0 `GeometricTorsion`, `torsionRepresentation`.
- Source locators checked: 9. Kraus: equations (7)–(9), Théorème 4 and §3.3 (pp. 1143–1145). Bennett–Siksek: equation (3) (p. 358), Theorem 3 (p. 359), F, G, H and Theorem 4 (p. 360), read in the published PDF (sha256 equal to the manifest's) and in arXiv:1709.01022v1 §2. Of the seeded targets, 1.8 and 5.6 lie in the change; the other thirteen are in untouched, unaffected text.
- Fingerprints: 66 units, all recorded `editorial` and read so. Only 1.8 and 5.6 change in their own text; the others change through the Summary. No statement, hypothesis or check value changes, so `editorial` is right for each.
- The record is kept: from ece7efb to this head, no layer, heading or item is removed or retitled, and Suggested.lean is unchanged.
- Automatic checks at this head all passed; none was set aside. My own runs: `depcheck: 166 roadmaps, 1139 edges, 0 problem(s)`; `sections: 0 finding(s) against ece7efb6978e`. `lake env lean` on Suggested.lean gave 17 `sorry` warnings and no other diagnostic.
- Open work: pull request #4629 changes line 1122 of this README, which does not overlap lines 9, 156, 548 and 560. A merge of the two heads merges this README cleanly; its conflicts lie in three folders this pull request does not touch. Pull request #6810 merges cleanly.
- Pull request text: the title and description match the diff. Four sentences change, with no statement, target or Lean change, and 66 editorial fingerprints. `core = true` is present.
- Filed text: none found.

Overlap check: read ErdosProgressionPowers, EisensteinIdealAndRationalTorsion and EllipticCurveModularity. ErdosProgressionPowers consumes §§1.5–1.8 through its EC.2, and this roadmap owns F♯, G♯, H♯ and F_K, G_K, H_K. Its §1.11 still calls H_K "the exact Kraus threshold", which now disagrees with this attribution; that is a matter for that roadmap. The other two are suppliers, and the changed text shares nothing with them.

Source independence: changed passages only; 4 changed sentences compared with 2 sources (Kraus 1997, pp. 1143–1144; Bennett–Siksek 2020, p. 360, and arXiv v1 §2); they share no wording beyond the formulas. Largest share of the linked locators: Kraus, 14 of 44. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–4 are the effective residual comparisons of Kraus (1997) and Bennett–Siksek (2020), which ErdosProgressionPowers uses for Erdős's problem on products of consecutive terms of progressions. Layers 5–6 carry Mazur (1978), Kenku (1982), Lemos (2017), Bilu–Parent–Rebolledo (2013) and Darmon–Merel (2001) on rational isogenies and Serre's uniformity question. This rests on the README's summary and references.

Scope: mainstream mathematics — number theory; the change adds no section, target or source. Headlines: Bennett–Siksek, Annals of Mathematics 191 (2020); Kraus, Canadian Journal of Mathematics 49 (1997); Mazur, Inventiones mathematicae 44 (1978); Kato, Astérisque 295 (2004); venues read from each text's first page. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The radical on the published p. 360 could not be rendered, because no page renderer was available. It was read from the page's drawing operators instead (a radical glyph from the extension font and its vinculum), and it agrees with the arXiv v1 TeX.
- Kenku1982 is settled as uncertified, and it is cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
