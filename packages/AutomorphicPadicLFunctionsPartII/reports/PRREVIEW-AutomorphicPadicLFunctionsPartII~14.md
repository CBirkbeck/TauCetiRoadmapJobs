# Review of AutomorphicPadicLFunctionsPartII (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The folder is unchanged since the head the previous review read; the change still converts three citations of AutomorphicGaloisRepresentationsPartII from the layer AG2.0 to its section §AG2.0.4, which exists on `main` and states the `l`-adic character of an algebraic Hecke character with the explicit formula at `l` that §§8.3–8.5 use (recomputed: its inverse gives the §8.3 value 7⁻⁴ = 1/2401). There is no finding. There are two small corrections (the supplier contract still writes "AG2.0" for the same section; an inherited supplier gap in untouched text) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The supplier contract still cites Layer AG2.0 for the character that the converted lines cite as §AG2.0.4

The *Needs:* of §8.3 (line 1202), the Layer 8 Dependencies (line 1262) and the ownership bullet (line 1285) now cite §AG2.0.4. The contract under `### From TauCetiRoadmap.AutomorphicGaloisRepresentationsPartII` (line 1331) still opens "Consume AG2.0, “The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character”, at l=p", and goes on "AG2.0 normalizes local Artin maps geometrically" and "the explicit formula of AG2.0 at p". The quoted title, the geometric normalization and the explicit formula are all §AG2.0.4 (AutomorphicGaloisRepresentationsPartII on `main`, the unit headed "AG2.0.4 The `l`-adic character …", line 433); Layer AG2.0 is "Algebraic weights, characters and good-place attachment" and has fifteen sections.

So the README names one supplier unit in two ways, and the description's sentence "Citations elsewhere that name a single section's title or object now name that section" does not hold here; the description has no entry for this folder that says otherwise. The paragraph's content is right (rows 1–4 of the table below). Writing §AG2.0.4 for AG2.0 in those three places repairs it.

## C02 — Untouched text: §5.9 still rests on the declared gap `gap:hecke-motive-periods`

Inherited from `main`: the hypothesis sentence of §5.9 (line 854), its *Needs:* (line 866), the Layer 5 Dependencies (line 874) and the PeriodsAndSpecialValues contract (line 1389, "What PeriodsAndSpecialValues must provide"). The rank-one Hecke motives, with their realizations, norm pullback, restriction of scalars and finite-order and Tate-twist comparisons, therefore have no owner, and the conditional period comparison of §5.9 has no stated supplier.

It does not block. The repair is to state these in PeriodsAndSpecialValues as a new section PS.0.6 at the end of Layer PS.0 (after PS.0.5 "The Tate and elliptic normalizations") and cite it, or to state them here if they are special to this roadmap.

## N01 — Repeated entries in two Dependencies lines

The Layer 8 Dependencies (line 1262, edited by this change) list Mathlib `AbstractMeasure.dirac` twice and PadicMeasuresIwasawaAlgebras as three items (§1.2, §2.1, §3.1). The Layer 5 Dependencies (line 874, untouched) list both "GlobalNumberFields Layers 9–10" and "GlobalNumberFields Layers 2, 7 and 9". Each could be one entry.

## N02 — Untouched text: two locator slips in §6.1 and §7.3

§7.3 (line 1057) cites "(5.5.9)–(5.5.11), pp.71–72"; all three equations are on printed p. 72 (KS-v4 lines 3303–3313). §6.1 (line 884) cites "Propositions 5.4–5.6"; 5.5 is a Lemma (KS-v4 line 2684): "Proposition 5.4, Lemma 5.5 and Proposition 5.6, pp. 57–58" would be exact.

## Previous findings

The previous review (this pull request at `233ef48`) had no finding; the folder has not changed since. Its remarks against this head:

- C01 (contract cites AG2.0): not repaired; line 1331 is unchanged. Carried as C01.
- C02 (`gap:hecke-motive-periods`): not repaired; untouched text. Carried as C02.
- N01 (repeated Dependencies entries): not repaired. Carried as N01.
- N02 (two locator slips): not repaired; untouched text. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §8.3 character via §AG2.0.4 (contract, line 1331) | L=ℚ(i), p=5, f=(3), χ((λ))=λ⁻⁴, u=7 | χ_∞(z)=z⁴, so a_id=−4, a_c=0; AG2.0.4 formula: r(Art^geom(7_p))=7⁴=2401; r⁻¹ gives 7⁻⁴=1/2401 | Equals the §8.3 Check (1/2401; idelic 2401); none |
| Ideal-theoretic inclusion q_f(u)=Art^geom(u_p) | idele (7 at p) times principal 7⁻¹ | Components 7⁻¹ at v=(7), killed at 3 since 7≡1 mod 3: ideal (7)⁻¹ for Art^arith, so (7) for Art^geom | Agrees with "ι(u)=Art(u_p)⁻¹"; none |
| "takes χ(v) at arithmetic Frobenius, so r_(p,ι)(χ)⁻¹" | F=ℚ, χ=‖·‖, l=5, v=2 | AG2.0.4: r=ε₅, ε₅(Frob₂^arith)=2; ideal value χ(2)=‖2‖₂=1/2=ε₅⁻¹(Frob₂^arith) | Inversion is right (without it: 2); none |
| χ(q_f(u))=χ_fin(u)u^(β−α) | x=u_p in AG2.0.4; α=4, β=0, χ_p trivial | r(Art^geom(u_p))=χ_p(u)·u^(α−β)=u⁴; inverse χ_p(u)⁻¹u^(β−α)=u⁻⁴ | χ_fin is the inverse p-component, as stated; none |
| §8.3 smoothing atom vs KS-v4 Theorem 5.27, Step 1 | Nc=49, χ(c)=7⁻⁴ | Source factor Nc−χ(c⁻¹); README Nc−χ(c)⁻¹=49−2401=−2352; ε(1,3,0)=(−1)^(0+4+0+1)=−1; product +2352 | Same; none |
| §8.3 conductor-one Check | c′=(3), χ(c′)=1/81 | χ(c′)⁻¹−1=80; 2352·80=188160; ·1/81=62720/27=2352·80/81 | Check arithmetic holds; none |
| §8.3 kernel vs ClassFieldTheory §13.2 | f=(3) in ℤ[i] | ±1, ±i pairwise distinct mod 3, so U_f=1; kernel (O_L⊗ℤ₅)^×, not modulo μ₄ | README uses closure(U_f), as §13.2 does; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.3 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on `main` (identical at this head) | yes | any number field, any l, unique r_{l,ι}(χ), explicit formula, geometric Art; used inverted at l=p |
| §8.3 | GlobalNumberFields Layers 2, 7, 9 | yes (Completed) | yes | ray class carriers, ray-class dictionary, Hecke characters |
| §8.3 | ClassFieldTheory Layers 11–13 (§13.2) | yes | yes | §13.2 "The ray class tower of a modulus f·p^∞"; it names this roadmap as consumer |
| §8.3 | ComplexMultiplicationAndExplicitReciprocity §1.2 | yes | yes | Serre tensor, Lie and period comparisons, for A_i=(a_i⁻¹f)⊗A |
| §8.3 | PadicMeasuresIwasawaAlgebras §§1.2, 2.1 | yes | yes | convolution and finite measure algebras; moments, weighting, Amice transform |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.1.3 | yes | yes | local epsilon factors and Gauss sums |
| Layer 8 Dependencies | PadicMeasuresIwasawaAlgebras §3.1 | yes | yes | pseudo-measures and admissible evaluation |
| Layer 8 Dependencies | Mathlib `AbstractMeasure`, `AbstractMeasure.dirac`, `AbstractMeasure.diracHom` | yes, at the pin | yes | `Mathlib/NumberTheory/Padics/Measure/Basic.lean`, `Monoid.lean` |
| Scope and ownership | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | "owns the p-adic Galois character": stated for every l |
| Scope and ownership | ShimuraVarieties §5.1; MordellLawrenceVenkatesh §§1.4, 1.6; ClassFieldTheory Layers 7, 11–13; GlobalNumberFields Layers 2, 7, 9–10 | yes | yes | CM types; largest CM subfield and Artin–Weil factorization; Artin maps; Hecke characters |

- Revision against the base: 6 lines, no heading removed or added, no layer or item removed, `Suggested.lean` unchanged; every file the pull request changes is a `README.md` in a folder it declares as its own.
- Seeded sample: none of the fifteen targets lies in the changed or affected text (citation phrases only). The locator of the changed section §8.3 was read in the arXiv v4 text: Theorem 5.27 p. 74, Step 1 p. 74, (5.7.1)–(5.7.3) p. 75, (5.7.4) p. 77, Step 3 p. 78, Step 4 p. 79.
- Source locators checked against the text: 5 (Theorem 5.27 and its Steps 1, 3, 4; (5.7.1)–(5.7.4); (5.5.9)–(5.5.11); Proposition 5.4, Lemma 5.5, Proposition 5.6; the Step 1 exact sequence).
- Library declarations opened at the pin: 2 (`AbstractMeasure.dirac`, `Basic.lean`; `AbstractMeasure.diracHom`, `Monoid.lean`).
- Cross-roadmap citations resolved: 10 rows above, all suppliers on `main`.
- Dependency check output: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `Suggested.lean` with `lake env lean`: only the two `sorry` warnings (lines 67 and 91). Automatic checks: all passed; one inherited gap (C02).
- Downstream-use check not run (review of the change). The clause the change touches, the continuous character of G_f of §§8.3–8.5, is provided by AutomorphicGaloisRepresentationsPartII §AG2.0.4, inverted as the contract states.

Overlap check: read ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues, BeilinsonFlach; nothing shared. The first two consume this roadmap and BeilinsonFlach is disjoint; the p-adic character of an algebraic Hecke character is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4 and cited here. The one other open pull request that changes this README merges cleanly with this one.

Source independence: changed passages only; the three changed passages are citation phrases with no source wording, so 0 passages were set beside a source; largest share KS-v4, 56 of 59 parenthesised source locators (62 mentions of its key); no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for p-ordinary CM types (Theorem 5.27). Rests on the README's references and on KS-v4 as read.

## Not verifiable

- The description's counts for the whole pull request (layers sectioned, unresolved-citation totals) concern other folders and were not recounted.

## Source issues

- **Error** in KS-v4 at the proof of Theorem 5.27, Step 1, printed p. 74: the source says the kernel of Gal(L(p^∞f)/L)→Gal(L(f)/L) is the local unit group modulo the closure of all global units; it should be modulo the closure of the units congruent to 1 mod f (equal only when every unit is); affects the proof.

## For the human reviewers

- none
