# Review of EllipticCurveModularityPartII (pull request #9843 at 4652196)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `ece7efb`. The four changed sentences (the Summary's paragraph on the second theorem, the citation of 1.8, the citation of `deletion_level_full_two_realization` in 5.6 and the third Check of 5.6) were read against Kraus's equations (7)–(9) and Bennett–Siksek's §2, and each is true: Bennett–Siksek's F, G and H carry the square roots, so their Theorem 4 has the threshold H♯, and 169 is only the value of the majorant H_K at level 11. Accepted with no findings and no small corrections; one format note on untouched text is for a separate pull request, and nothing is left for a human to decide.

## N01 — Untouched text: two citations of ImaginaryQuadraticClassNumber still use its former id §H3.6

In `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`, the scope paragraph (line 1036) and the class-number contract (line 1096) cite ImaginaryQuadraticClassNumber §H3.6, while the *Needs:* line of 5.0a (line 475) and Layer 5's Dependencies (line 569) use the supplier's present heading §3.6, "Recovering D and the field theorem". The supplier's renumbering note maps H3.6 to §3.6, so nothing breaks; writing §3.6 in all four places would make them uniform. This is for a separate pull request.

## Previous findings

- The previous review of this folder read this same head and had no findings and no small corrections.
- Its N01 stands as it was: "ImaginaryQuadraticClassNumber §H3.6" is still at lines 1036 and 1096, in text the change neither touches nor affects. It is carried above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Summary (changed): at level 11 H♯ is 13+4√3 and the majorant without square roots is 169 | N=11 | μ(11)=12, g⁺=1, μ(44)=72; F♯=3+2√2≈5.828, G♯=(√12+1)²≈19.928; F_K=9, G_K=13²=169 | true | none |
| Summary and 1.8 (changed): Bennett–Siksek's F, G, H are Kraus's F♯, G♯, H♯ | arXiv:1709.01022v1 TeX, §2; Kraus (7)–(9); BS Lemma 2.2 | TeX has `\sqrt{\frac{\mu(n)}{6}}+1` to the power 2g₀⁺(n), and `\sqrt{\frac{\mu(\lcm(n,4))}{6}}+1` squared; Kraus (7), (8) print radicals | true | none |
| 1.8: F♯≤F_K, G♯≤G_K, H♯≤H_K for N>0 | N=1, 2, 3, 4, 11, 15 | N=1,2,4: 1≤1, 4≤4; N=3: 9≤25; N=11: 5.83≤9, 19.93≤169; N=15: 9≤25, 34.80≤625 | true | none |
| 1.8 locator: Kraus (7)–(9), pp. 1143–1144 | printed running heads | (7) on the page before the one headed 1144; (8), (9) and Théorème 4 on p. 1144 | true | none |
| 1.6, 1.7 (seeded; cited by 1.8 and 5.6): G♯ with lcm(N,4), H♯=max | Kraus (8), (9), p. 1144; N=1, 4 | (8) has ppcm(4,n) under the radical, squared; (9) is Max(F,G); sharpG(1)=sharpG(4)=4, sharpH(1)=4 | agrees | none |
| 5.6 citation (changed): BS Theorem 4 has the same threshold and assumes irreducibility | BS §2, pp. 358–360 | ℓ≥3; "notation as in Theorem 3", whose hypothesis is E[ℓ] irreducible; full 2-torsion; ℓ>H(M₀), H=max(F,G) with radicals; conductor M₀ | true | none |
| 5.6 Check 3 (changed) | ℓ=7, 19, 23 at M₀=11 | 7>5.828; 19<19.928<23<169 | true | none |
| 5.6 statement, degenerate ℓ | ℓ=2, 3; N=1, 2, 4 | least H♯ is 4 (levels with lcm(N,4)=4), so ℓ≤3 never satisfies the hypothesis; Lean has `sharpH (deletionLevel E ell) < ell` | ℓ≥5 forced, as stated | none |
| 5.6 first Check (untouched, same section) | N=15 | μ(15)=24, μ(60)=144; F♯=9, G♯=(√24+1)²=25+4√6≈34.80 | true | none |
| 4.7 (seeded; cites Kraus Théorème 4; unaffected) | Kraus p. 1144 | p≥5, modular, ρ̄ irreducible of weight 2, p>H(N(ρ̄)); curve of conductor N(ρ̄) with full rational 2-torsion | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.6 | EllipticCurves Layer 4 | yes, on main | yes: kernel of reduction torsion-free at odd p, so rational torsion injects into the reduction | citation unchanged by the diff |
| 5.6 | SerreWeightAndLevelOptimisation §§6.1–6.3 (deletion-level-lowering contract) | yes: headings 6.1, 6.2, 6.3 | yes: M₀, the level-M₀ newform, trace congruences at good and removed primes | through the contract, unchanged |
| 5.6 | EllipticCurveModularity Layers R29.3–R29.4 (elliptic-modularity contract) | yes | yes: one attached newform; exact conductor | through the contract, unchanged |
| 5.6 | AutomorphicGaloisRepresentations §§6.1, 6.2, 6.4 (newform-quotient contract) | yes | yes by headings: Tate-module decomposition, residual representation, conductors | through the contract, unchanged |
| 5.6 | AutomorphicGaloisRepresentations §§6.2–6.3 (newform-residual-representation contract) | yes | yes by headings: residual representation, full Hecke algebra | through the contract, unchanged |
| 5.6 | WeightsInEtaleCohomology §6.1 in Layer R34.6 (coefficient-bound contract) | yes | yes: Ramanujan bound at good primes in every embedding | through the contract, unchanged |

- Downstream use: `deletion_level_full_two_realization`, 6 clauses: E/ℚ elliptic → Mathlib `WeierstrassCurve`, `IsElliptic`; full rational 2-torsion → §5.1 `FullRationalTwo`; M₀ → §2.2 `deletionLevel`; H♯ → §1.7 `sharpH`; exact conductor → Tau Ceti `WeierstrassCurve.algorithmicConductor`; Galois isomorphism → §2.0 `GeometricTorsion`, `torsionRepresentation`.
- Source locators checked: 8. Kraus: equations (7), (8), (9), Théorèmes 3 and 4 (pp. 1143–1144). Bennett–Siksek: equation (3) (p. 358), Theorem 3 and Lemma 2.2 (p. 359), F, G, H and Theorem 4 (p. 360), the formulas read in the arXiv v1 TeX. Of the seeded targets, 1.6, 1.7 and 4.7 are cited by or share a source statement with the change and were checked; the other twelve lie in untouched, unaffected text.
- Fingerprints: 66 units, all recorded `editorial` and read so. Only 1.8 and 5.6 change in their own text (a citation's wording in each, and one Check's closing clause in 5.6); the rest move through the Summary. No statement, hypothesis, conclusion or check value changes, so `editorial` is right for each.
- The record is kept: no layer, heading or item removed or retitled since ece7efb; `Suggested.lean` unchanged; `core = true` present.
- Automatic checks at this head all passed; none set aside. Own runs: `depcheck: 164 roadmaps, 1134 edges, 0 problem(s)`; `sections: 0 finding(s) against ece7efb6978e`. `lake env lean` on `Suggested.lean`: 17 `sorry` warnings, no other diagnostic.
- Open work: pull request #4629 changes one other line of this README; merging its head with this one leaves this README without conflict (its three conflicts are in folders this pull request does not touch). Pull request #6810 merges cleanly.
- Pull request text: the title and description agree with the diff: four sentences, no statement, target or Lean change, 66 editorial fingerprints, no supplier added or dropped.
- Filed text: none found.

Overlap check: read ErdosProgressionPowers, EisensteinIdealAndRationalTorsion and EllipticCurveModularity. ErdosProgressionPowers consumes §§1.5–1.8 through its contract EC.2; this roadmap owns F♯, G♯, H♯ and the majorants F_K, G_K, H_K. Its §1.11 calls H_K "the exact Kraus threshold", which no longer matches this roadmap's attribution: a matter for that roadmap. The other two are suppliers and share nothing with the changed text.

Source independence: changed passages only; 4 changed sentences compared with 2 sources (Kraus 1997, pp. 1143–1144; Bennett–Siksek 2020, pp. 359–360, and its arXiv v1 §2), nothing shared beyond the formulas. Largest share of the linked locators: Kraus, 14 of 44. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–4 are the effective residual comparisons of Kraus (1997) and Bennett–Siksek (2020), used by ErdosProgressionPowers for Erdős's problem on perfect powers in products of terms of arithmetic progressions; Layers 5–6 carry Mazur (1978), Kenku (1982) and later work on rational isogenies and Serre's uniformity question. Rests on the README's summary and references.

Scope: mainstream mathematics — number theory; the change adds no section, target or source. Headlines: Bennett–Siksek, Annals of Mathematics 191 (2020); Kraus, Canadian Journal of Mathematics 49 (1997); Mazur, Inventiones mathematicae 44 (1978); venues read from the texts' running heads and first pages. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The radical in Bennett–Siksek's displayed F and G on the published p. 360 is not in the text extraction of the published PDF (the glyph has no text mapping); it was read in the authors' arXiv v1 source, §2, and is consistent with the published Lemma 2.2 and with Kraus (7)–(8).
- Kenku1982 is settled as uncertified; it is cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
