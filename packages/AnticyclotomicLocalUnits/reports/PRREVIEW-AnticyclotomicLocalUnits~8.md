# Review of AnticyclotomicLocalUnits (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `b1afaa5`. The two closed contracts and the sentence added to the third were checked against the suppliers at this head and against BKO21: ModularCurvesPartII §5.22(3)–(4) states the mixed-level disk comparison §5.8 uses, at the three levels the roadmap picks; §17.11(3)–(4) states the Hecke relation on characteristic-zero points that §§6.3–6.4 apply; the sentence on GrossZagierAndArithmeticHeights §3.7 is accurate. The head is the one the previous review read, which raised no finding; its three small corrections and one format note still apply and are restated below. Accepted with three small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The contract the new sentence keeps asks for a second route to a theorem GrossZagierAndArithmeticHeights §3.7 already states at §5.2's hypotheses

An implementer of ModularCurvesPartII is still asked for the degree and congruence identity and the cokernel comparison of AU96, although no target needs them once §5.2 cites §3.7, and the good-prime Manin-unit statement keeps two homes: §3.7, and §5.2 with the EllipticCurveModularity contract (line 1168), which says it "is proved here".

GrossZagierAndArithmeticHeights is on `main` and earlier in the merge order. Its §3.7 states p∤c_φ for an X₀(N)-optimal φ and a semistable prime p>2, "in particular p∤2N suffices". §5.2 needs c_E∈ℤ_p× for the optimal E with p∤N and p≥5: a prime of good reduction, hence semistable, and p>2. The rest of §5.2 needs no more than it already cites: the extension to the smooth models is the Néron mapping property, and the reduction of c_E·f(q)dq/q is nonzero because its first q-coefficient c_E is a unit, by the integral q-expansion of ModularCurvesPartII §13.7.

The smallest change: add GrossZagierAndArithmeticHeights §3.7 to §5.2's *Needs* line (line 655) for c_E∈ℤ_p×, and turn the contract paragraph (line 1160) into a "Use §3.7 …" sentence with the gap withdrawn; line 1168 and the last sentence of the scope bullet at line 1077 then follow. If the AU96 route is meant to stay this roadmap's own, the contract could say why §3.7 is not used instead.

## C02 — The scope bullet on the modular-curve suppliers omits the two sections the change now relies on

The bullet at line 1077 lists ModularCurvesPartII §§3.2, 3.9, 5.2–5.3, 9.9–9.11, 13.2, 13.7 and 16.5 as what that roadmap supplies. It does not list §5.22 (the mixed-level disk used by §5.8) or §17.11 (the Hecke action on points used by §§6.3–6.4), so the scope section and the contracts at lines 1156–1158 disagree about what is consumed. Adding "5.22" and "17.11" to the list settles it.

## C03 — Two open pull requests rewrite three of the lines this change rewrites, and the description gives no order for them

#4628 and #4629, whose heads agree in this file, change the Layer 5 Dependencies (line 783 on `main`), the *Needs* line of §6.3 (line 852) and the Layer 6 Dependencies (line 888): they turn `LT.4` into `Layer 4` and `LT.7/lattice-neighbors` into `§7.6`, and they still carry `gap:good-model-hecke-comparison` and `gap:mixed-level-disk-comparison`. This change rewrites the same three lines. The description states an order only for #4811; its sentence that the new units "sit at the ends of layers, away from existing text" holds for the suppliers but not for this consumer, whose edits fall inside existing *Needs* lines. One sentence saying which is rebased on which (as the description already does for #4811) would settle it.

## N01 — The added citations repeat §9.11, which the route on points does not use

§6.3's *Needs* line (852) cites §9.11 inside "§§9.9–9.11" and again in "§§9.11, 17.11"; the Layer 6 Dependencies (888) carry "ModularCurvesPartII §§9.11, 17.11" twice. §9.11 is the integral coherent Hecke trace, which the characteristic-zero route of §§6.3–6.4 does not use; "§17.11" alone would do in the added items (lines 852, 866, 888).

## Verified sound

| Statement | Instances tried | Values computed (README side / supplier or source side) | Result |
|---|---|---|---|
| §5.8 via ModularCurvesPartII §5.22(3)–(4) | p=5, N=27, M=p+1=6 | n=lcm=54, 6n=324=2²·3⁴, 5∤324; 9∣27 and 3≡3 mod 4, so Aut(E,C)={±1} everywhere | holds |
| same | p=7, N=32, M=8 | n=32, 6n=192=2⁶·3, 7∤192; 4∣32 and 2≡2 mod 3 | holds |
| same | p=11, N=27, M=12 | n=108, 6n=648, 11∤648; 11≡2 mod 3 so j=0 supersingular, level 27 kills the order-3 stabiliser | holds |
| §5.8 contract "p∤NM, M≥6" against §5.22's "p∤6n, M≥4" | p=3; M=p+1 | p=3 divides 6n but the standing hypothesis is p≥5; M=p+1≥6≥4; p∤φ(M) not needed by §5.22 | contract no wider than supplier under p≥5 |
| §5.8, stabiliser hypothesis | N=1, j=1728 | Aut/{±1} of order 2: §5.22(2) gives a proper ring of invariants; README takes N=32 there | excluded as intended |
| §6.3, s≥1, via §17.11(3)–(4) | p=5, s=1 | 6 subgroups D: 5 outward = conjugates of z₂ over Ψ′₁ ([Ψ′₂:Ψ′₁]=30/6=5), 1 inward with ψ_D(C)=pC=C, giving z₀ | T₅x₁=Tr x₂+x₀ |
| §6.3, s=0 | p=5 | 6 subgroups = [Ψ′₁:Φ]=6 conjugates of z₁ under Δ′; a₅=0: y²+y=x³ has 5+1=6 points over 𝔽₅ | Σ_{Δ′}d·x₁=[a₅]x₀=0 |
| §6.3, hypotheses of §17.11 | N=27, K=Ψ′_s | 5∤27; a_p(f)∈ℤ since K_f=ℚ; char K=0; z_s non-cuspidal (good reduction); λ arbitrary, so the cusp-normalised φ is covered | all met |
| §6.4 from §17.11 with a_p=0 | p=5 | y₀=Σ_{Δ′}x₁=0; Tr_{Ψ′₂/Ψ′₁}x₂=−x₀=−Q, so Tr_{1/0}y₁=6·(−Q)=−y; Tr_{2/1}y₂=−y₀=0 | matches the Check of §6.4 |
| Added sentence on GZ §3.7 (line 1160) | p=5, N=27; 11a3; p=3, N=27 | 5∤2·27 so 5∤c; 11a3 has c=5 but is nonoptimal; 9∣27 not semistable, no claim | sentence true; see C01 |
| `exists_auxiliaryQuadraticField` (headline, unchanged) | p=3, 5 with d=−7 | −7≡1 mod 8, 2 splits; (−7/3)=(2/3)=−1, (−7/5)=(3/5)=−1; h=1 | holds |

- Previous review (same head): no finding to repair; its C01, C02, C03 and N01 are unrepaired because the head did not move, and each was re-verified here.
- Source locators checked against the text: 3, all BKO21: the formal CM point, pp.957–958 (BKO21 lines 683–711); Definition 5.4 and Theorem 5.5, p.959 (lines 739–751); proof of Theorem 5.5(ii), p.959 (lines 752–768). The seeded sample targets do not fall in the changed passages.
- Cross-roadmap citations resolved: 5. ModularCurvesPartII §5.22 and §17.11 at this head (added by this pull request, absent on `main`); §§9.11 and 13.7 at this head; GrossZagierAndArithmeticHeights §3.7 on `main` (unchanged by this pull request).
- Record check: no heading, layer or item of the README at `b1afaa5` is removed or retitled; no Lean declaration changed.
- Dependency check: `depcheck: 34 roadmaps, 165 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: ModularCurvesPartII 79, GrossZagierAndArithmeticHeights 373, AnticyclotomicLocalUnits 382; both suppliers are on `main`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: one warning, `declaration uses sorry` at line 62. The file is unchanged; its elaborated signature keeps p, the primality and p≠2, as §4.1 states.
- Automatic checks: every check of the worker passed at this head; the pull request's other changes are all in the roadmap folders named as its own.
- Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; none shares the changed objects (the mixed-level disk, the Hecke action on CM points). The good-prime Manin-unit theorem is shared with GrossZagierAndArithmeticHeights §3.7, its owner (C01).
- The downstream-use check is a step of a full review and was not run for this change.

Source independence: changed passages only; 3 passages compared with 1 source (BKO21 pp.957–959) and with ModularCurvesPartII §§5.22, 17.11 and GrossZagierAndArithmeticHeights §3.7, none shared beyond forced terms; largest share BKO21 (the article whose main theorem the roadmap plans); the arrangement was not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap plans Burungale–Kobayashi–Ota's proof (2021) of Rubin's conjecture (Rubin 1987) on the signed decomposition of anticyclotomic local units at inert primes. The changed citations feed Layers 5–6, the modular construction of the optimal system of local points in BKO21 §5. Rests on the README summary and BKO21 §5.

## Not verifiable

- none in the changed passages. AU96 was not re-read this round (C01 rests on GrossZagierAndArithmeticHeights §3.7 and the README, not on it); Wiles78 and Kato93 are recorded as uncertified and are cited only in untouched text.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in BKO21 at §5.0.2, p.958: the source gives the degree of the local ring class field as that of a field written Φ′_s; it should be Ψ′_s, the field just defined; affects nothing.
- **Misprint** in BKO21 at proof of Theorem 5.5(ii), p.959: the source writes the first-type lattices with the scalar generator (1+ap^s)/p^(s+1) times t, which gives one lattice for all a; it should involve an element of O outside ℤ_p; affects the proof.
- **Misprint** in BKO21 at proof of Theorem 5.5(ii), p.959: the source says each first-type lattice is of the form σx_s; it should be σx_(s+1), as the display that follows uses; affects nothing.
- **Misprint** in BKO21 at proof of Theorem 5.5(ii), p.959: for s=0 the source permutes the p+1 lattices by Δ and sums over Δ; it should be Δ′, the torsion subgroup of order p+1; affects nothing.

## For the human reviewers

- none
