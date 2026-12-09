# Review of AnticyclotomicLocalUnits (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `b1afaa5`. The review checked the two closed contracts and the sentence added to the third. ModularCurvesPartII §5.22(3)–(4) supplies the fine mixed-level disk comparison §5.8 uses, at generic j and at N=27,32 for p=5,7,11. §17.11(3)–(4) supplies the Hecke relation on characteristic-zero points that §§6.3–6.4 now apply to the generic points of the z_s. The sentence on GrossZagierAndArithmeticHeights §3.7 is accurate. Accepted with three small corrections and one format note, none blocking. The main correction (C01) is that §3.7 already covers what §5.2 needs, so the contract kept beside it could be withdrawn. Nothing is left for a human to decide.

## C01 — The integral-congruence contract that the new sentence keeps asks for a second proof of a theorem GrossZagierAndArithmeticHeights §3.7 already states at §5.2's hypotheses

As written, ModularCurvesPartII is still asked for the degree–congruence identity and the cokernel comparison of AU96, Propositions 3.3–3.4. No target needs them once §5.2 cites §3.7, and the good-prime Manin-unit theorem keeps two owners: §5.2 and the EllipticCurveModularity contract (line 1168) say it "is proved here".

GrossZagierAndArithmeticHeights is on `main` and earlier in the merge order. Its §3.7 states that p∤c_φ for an X₀(N)-optimal φ and a semistable prime p>2, "in particular p∤2N suffices". §5.2 needs c_E∈ℤ_p× for the optimal E with p∤N and p≥5, which this covers. The rest of §5.2 needs no more. The extension to the smooth models is the Néron mapping property. The nonzero reduction of c_E·f(q)dq/q needs only the integral q-expansion map of ModularCurvesPartII §13.7, which §5.2 already cites: if the differential were p times an integral one, that one would have first coefficient c_E/p∉ℤ_p. AU96 itself says that Theorem A for p>2 is Mazur's (p.269).

The smallest change: add GrossZagierAndArithmeticHeights §3.7 to §5.2's *Needs* line (line 655) for c_E∈ℤ_p×, and turn the contract paragraph (line 1160) into a "Use §3.7 …" sentence with the gap withdrawn. Line 1168 and the last sentence of the scope bullet at line 1077 would then follow. If the AU96 route is meant to stay this roadmap's own, the contract could say why §3.7 is not used instead.

## C02 — The scope bullet on the modular-curve suppliers omits the two sections the change now relies on

The bullet at line 1077 lists ModularCurvesPartII §§3.2, 3.9, 5.2–5.3, 9.9–9.11, 13.2, 13.7 and 16.5 as what that roadmap supplies. It does not list §5.22, the mixed-level disk used by §5.8, or §17.11, the Hecke action on points used by §§6.3–6.4. Adding "5.22" and "17.11" to that list makes it match the contracts at lines 1156–1158.

## C03 — Two open pull requests rewrite the same lines of this README, and the description gives no order for them

#4628 and #4629, whose heads are identical in this file, rewrite the Layer 5 Dependencies (line 783), the *Needs* line of §6.3 (line 852) and the Layer 6 Dependencies (line 888). Those are three of the lines this change rewrites. They turn `LT.4` into `Layer 4` and `LT.7/lattice-neighbors` into `§7.6`, and they still carry `gap:good-model-hecke-comparison`. The description states an order only for #4811. Its sentence that the new units "sit at the ends of layers, away from existing text" holds for the suppliers but not for this consumer, whose edits fall inside existing *Needs* lines. A sentence saying which of the three is rebased on the other would settle it.

## N01 — The added citations repeat §9.11, which the new route on points no longer uses

§6.3's *Needs* line (852) now cites §9.11 twice: inside "§§9.9–9.11" and again in "§§9.11, 17.11". The Layer 6 Dependencies (888) repeat "ModularCurvesPartII §§9.11, 17.11" twice. §9.11, the integral coherent trace on ω^k, is not used by the characteristic-zero route of §6.3 or by §6.4. "§17.11" alone would do in the added items, here and in §6.4's *Needs* line (866).

## Verified sound

| Statement | Instances tried | Values computed (README side / supplier or source side) | Result |
|---|---|---|---|
| §5.8 via ModularCurvesPartII §5.22(3) | p=5, N=27, M=6 | n=54, 6n=324, 5∤324; 3≡3 mod 4 and 9∣27, so Aut(E,C)={±1} by (4) | holds |
| §5.8 via §5.22(3) | p=7, N=32, M=8 | n=32, 6n=192, 7∤192; 4∣32 and 2≡2 mod 3 | holds |
| §5.8 via §5.22(3) | p=11, N=27, M=12 | n=108, 6n=648, 11∤648; j=0 is supersingular since 11≡2 mod 3 | holds |
| §5.8, boundary cases | p=3; N=1 at j=1728 | p=3 divides 6n, so (3) fails, but the README assumes p≥5. At N=1, Aut/{±1} has order 2 and gives no disk isomorphism; the README uses N=32 | excluded as intended |
| §5.8, the dropped p∤φ(M) | M=p+1, p=5,7 | φ(6)=2, φ(8)=4; §5.22 needs only M≥4 and p∤6n | contract is not narrower than its use |
| §6.3 via §17.11(3)–(4) | p=5, s=1 | 6 subgroups D: 5 conjugates of z₂ ([Ψ′₂:Ψ′₁]=30/6=5) plus the inward one, z₀ via [p] | T₅x₁=Tr x₂+x₀ |
| §6.3 via §17.11, s=0 | p=5 | [Ψ′₁:Φ]=6 equals the 6 subgroups, so the Δ′-orbit of z₁; a₅=0 since #E(𝔽₅)=6 for y²+y=x³ | Σ_{Δ′}x₁=0 |
| §6.3, hypotheses of §17.11 | E of conductor 27, K=Ψ′_s | 5∤27; a_p∈ℤ; char K=0; z_s non-cuspidal; φ=[36]∘λ∘q∘AJ_∞ is allowed (λ arbitrary) | all met |
| §6.4 recomputed from §17.11 | p=5 | y₀=[a₅]x₀=0; Tr_{Ψ′₂/Ψ′₁}x₂=−Q; Tr_{Ψ₁/Φ}y₁=Tr_{Ψ′₁/Φ}(−Q)=−6Q=−y; Tr_{2/1}y₂=−y₀=0 | matches the Check |
| GZ §3.7 sentence at line 1160 | p=5, N=27; 11a3; p=3, N=27 | 5∤54, so 5∤c (GZ; AU96 Thm A); 11a3 nonoptimal c=5, excluded by "optimal"; 3²∣27 not semistable, no claim | sentence true; see C01 |
| §5.2 with GZ §3.7 in place of the contract | p≥5, p∤N | GZ: p>2 semistable ⇒ p∤c; reduction nonzero since the first coefficient c_E/p∉ℤ_p | contract unneeded (C01) |
| `exists_auxiliaryQuadraticField` (headline, unchanged) | p=3, 5 with D=−7 | h=1; −7≡1 mod 8, so 2 splits; (−7/3)=(2/3)=−1 and (−7/5)=(3/5)=−1 | holds |

- Source locators checked against the text: 6. BKO21 formal CM point, pp.957–958 (sample target 5.8), and Theorem 5.5 with its proof, p.959. AU96 Theorem A, p.269; Propositions 3.3–3.4, pp.276–277; Lemma 3.2, p.278; proof of Theorem A, p.279.
- Cross-roadmap citations resolved: 5. ModularCurvesPartII §5.22 and §17.11 at this head (absent on `main`, added by this pull request); §§9.11 and 13.7 at this head; GrossZagierAndArithmeticHeights §3.7 on `main`, identical at this head; the LubinTate table entry `LT.7/lattice-neighbors` maps to its §7.6.
- Record check: no heading, layer or item of the README at `b1afaa5` is removed or retitled; no Lean declaration changed; no id dropped.
- Dependency check: `depcheck: 34 roadmaps, 165 edges, 0 problem(s)`. Merge order: ModularCurvesPartII 79, GrossZagierAndArithmeticHeights 373, AnticyclotomicLocalUnits 382; both suppliers are on `main`; GrossZagierAndArithmeticHeights does not cite this roadmap.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean` gives one warning, `declaration uses sorry` at line 62. The file is unchanged, and the elaborated signature keeps p, hp and hp2, as in the README's §4.1.
- Automatic checks: the worker's gate passed. Re-run here, it differs only by the false positive below.
- Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts and ModularIwasawaMainConjecturesPartII. None of them shares the changed objects (mixed-level local disks, the Hecke action on CM points). The good-prime Manin-unit theorem is shared with GrossZagierAndArithmeticHeights §3.7, which owns it (C01).
- The downstream-use check is a full-review step and was not run for this change.

Source independence: changed passages only; 4 passages compared with 2 sources (BKO21 pp.957–959, AU96 pp.269–279) and with GrossZagierAndArithmeticHeights §3.7. None shares wording beyond forced terms. Largest share BKO21, with 107 of 181 source citations. The arrangement was not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap formalises Burungale–Kobayashi–Ota's proof (2021) of Rubin's conjecture (Rubin 1987) on the signed structure of anticyclotomic local units at inert primes. The changed citations feed Layers 5–6, BKO21 §5's modular construction of the optimal local points. Rests on the README summary and BKO21 §5.

## Not verifiable

- none in the changed passages. Wiles78 and Kato93 are recorded as uncertified and are cited only in untouched text.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review (so that no unreviewed file rides along) flagged, when run without the list of the pull request's own folders, the 22 other roadmap folders this pull request revises; each is one of the pull request's own roadmaps, reviewed on its own, so none is a change outside the folder.

## Source issues

- **Misprint** in BKO21 at §5.0.2, p.958: the source gives the degree of the ring-class field as that of a field written Φ′_s; it should be Ψ′_s, the field just named; affects nothing.
- **Misprint** in BKO21 at proof of Theorem 5.5(ii), p.959: the source writes the first-type lattices with the scalar coefficient (1+ap^s)/p^(s+1) times t, which makes all p of them equal; the coefficient must involve an element of O outside ℤ_p; affects the proof.
- **Misprint** in BKO21 at proof of Theorem 5.5(ii), p.959: the source says each first-type lattice gives σx_s; it should be σx_(s+1), as the display that follows uses; affects nothing.
- **Misprint** in BKO21 at proof of Theorem 5.5(ii), p.959: in the case s=0 the source permutes the p+1 lattices by Δ and sums over Δ; it should be Δ′, the subgroup of order p+1; affects nothing.

## For the human reviewers

- none
