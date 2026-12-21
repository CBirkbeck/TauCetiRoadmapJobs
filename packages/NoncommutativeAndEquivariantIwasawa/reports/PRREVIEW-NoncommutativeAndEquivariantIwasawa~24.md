# Review of NoncommutativeAndEquivariantIwasawa (pull request #7290 at 56452b5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 13 changed lines since `ead5979`. The change lies in §F.6 alone: it rewords the construction of the Bloch–Kato finite complex, writing out its four-term exact sequence, and adds the dimension formula `dim H¹_f(K,V) = dim t_V + dim H⁰(K,V)` for de Rham `V` over a finite `K/ℚ_p`. Both were recomputed (the exact sequence from the companion period sequence, the formula on `ℚ_p`, `ℚ_p(r)` and at `p = 2`) and hold with the hypotheses stated; the citations of §F.6 from the three consumer folders of this pull request agree with it. No finding, no small correction, no format note; the Bloch–Kato text could not be read, which is recorded for the human reviewers.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §F.6, exact sequence `0→H⁰(K,V)→D_cris→D_cris⊕t_V→H¹_f→0`, de Rham `V`, general base | derivation from the companion sequence; `K=ℚ_p`, `V=ℚ_p` | kernel `D_cris^{φ=1}∩Fil⁰=H⁰`; cokernel is `H¹_f` since `H¹(B_dR⁺⊗V)→H¹(B_dR⊗V)` is injective; `0→1→1→1+0→1→0` | Holds; none |
| §F.6, `dim_{ℚ_p} H¹_f = dim t_V + dim H⁰`, `K/ℚ_p` finite, `n=[K:ℚ_p]` | `V=0`, `ℚ_p`, `ℚ_p(1)`, `ℚ_p(r)` with `r≥2`, `ℚ_p(−1)` | right: `0`, `0+1`, `n+0`, `n+0`, `0+0`; left: `0`, unramified line `1`, `O_Kˣ⊗ℚ` of dimension `n`, all of `H¹` (`n`), `0` | Holds; none |
| Same formula at `p=2` | `K=ℚ₂`, `V=ℚ₂(1)`; unramified quadratic `K` | `1+0=1=rk ℤ₂ˣ`; `2·1+0=2=rk O_Kˣ` | Holds; factor `[K:ℚ_p]` needed |
| Same formula, de Rham hypothesis | nonsplit `0→ℚ_p→V→ℚ_p(1)→0` (not de Rham, from the Checks of §F.6) | `D_dR=Fil⁰`, so `t_V=0`; no four-term sequence is available | Outside the statement, as written |
| `dim_{ℚ_p} t_V=[K:ℚ_p]·dim_K t_V` and the Euler characteristic | finite `K` against a base with infinite `K₀/ℚ_p` | finite `K`: `D_cris` finite over `ℚ_p`, alternating sum `h−d_c+(d_c+d_t)−dim H¹_f=0`; otherwise `D_cris` infinite over `ℚ_p` | Holds; restriction to finite `K` is needed and present |
| `blochKatoF K V` for every continuous `V` | `V=ℚ_p`, `V=ℚ_p(1)` | kernel to `H¹(B_cris⊗V)`: unramified line; unit line, uniformizer excluded | Same definition as on `main` |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| F.6 | PadicPeriodRings §§2.8, 3.1–3.3, 5.1, 5.5–5.6, 6.1–6.3, 7.1–7.4 | yes, all fourteen headings at this head | yes: `B_cris`, `B_dR`, `D_cris`, `D_dR`, the dimension bounds of §7.2, the fundamental sequence of §7.4 | the line is unchanged; PadicPeriodRings changes in this pull request without removing a heading |
| F.6 | ArithmeticGaloisDuality §R02.1.2 | yes | yes: continuous cochains into inverse limits | unchanged line |
| F.6 | PerfectoidTowers §P9.0 | yes | yes: continuous cochains and inverse limits | unchanged line |

- Source locators checked against the text: 0. No target of the seeded sample falls in §F.6; the one source of the changed passages (Bloch–Kato) could not be read.
- Library declarations opened at the pin: none needed; the pinned Tau Ceti has no declaration of the Bloch–Kato finite subspace or of its dimension (a search for the name finds only credits in module docstrings).
- Cross-roadmap citations resolved at this head: SelmerIwasawaCohomology §4.9 (statement, route and `*Needs:*`), PadicHodgeRegulators §1.5 (statement and `*Needs:*`) and ShortGRH/CrystallineRepresentationsAndKisinModules §§4.1–4.2 cite §F.6 for what it states at this head; PadicHodgeRegulators §1.5 on `main` states the formula itself and at this head cites it.
- Record against the merge base: no heading and no layer removed, retitled or added; no Lean declaration changed.
- Fingerprints: §F.6 is recorded as strengthened, which is right (a statement is added).
- Automatic checks: all passed. Dependency check: `depcheck: 54 roadmaps, 197 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 7 `sorry` warnings and nothing else; the file is unchanged, so no padding probe was repeated.
- Changes outside the pull request's own folders: none. Pull request text: the bullet on §F.6 agrees with the head.

Overlap check: read SelmerIwasawaCohomology, IntegralIwasawaTheory and EulerSystemsAndKolyvaginSystems; the rational condition `H¹_f(K,V)`, its finite complex and the dimension formula are owned by §F.6 here, and SelmerIwasawaCohomology §4.9 owns only their propagation to lattices and quotients, citing §F.6.

Source independence: changed passages only. 2 passages compared with 0 sources (Bloch–Kato, the one source they cite, could not be read); no layer added, removed or reordered, so the arrangement was not compared.

Research link: §F.6 states the finite local condition and dimension formula of Bloch–Kato (1990), which the Tamagawa number conjecture and the Selmer-group counts of SelmerIwasawaCohomology §4.9 use; the roadmap's headline targets are the noncommutative main conjecture of Coates–Fukaya–Kato–Sujatha–Venjakob (2005) and Kakde (2013). Rests on the README's sources.

Scope: mainstream mathematics — the change adds one statement, the dimension formula of Bloch–Kato, *L-functions and Tamagawa numbers of motives*, The Grothendieck Festschrift I, Birkhäuser, pp. 333–400 (venue and pages verified from Crossref's record of the chapter); no source of the pull request's author carries it.

## Not verifiable

- Bloch–Kato, Corollary 3.8.4 and equation (3.8.5), pp. 355–356: behind a paywall and recorded as cited by its locator alone; the statement was recomputed instead, and the same locator already stands in PadicHodgeRegulators §1.5 on `main`.

## Source issues

- none

## For the human reviewers

- Not tested: the wording of the two changed passages of §F.6 was not compared with Bloch–Kato (1990), their only source, because no legal copy could be read.
