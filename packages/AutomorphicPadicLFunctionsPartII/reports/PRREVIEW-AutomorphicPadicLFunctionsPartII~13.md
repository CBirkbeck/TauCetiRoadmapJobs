# Review of AutomorphicPadicLFunctionsPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The change converts three citations of AutomorphicGaloisRepresentationsPartII from the layer AG2.0 to its section §AG2.0.4. That section exists on `main` and states the `l`-adic character of an algebraic Hecke character with the explicit formula at `l` that §§8.3–8.5 use. Under its geometric Artin normalization, the inverse character reproduces the avatar formula and the §8.3 Check (7⁻⁴ = 1/2401). There is no finding. There are two small corrections: the supplier contract still cites the same character as "AG2.0", and an inherited supplier gap sits in untouched text. There are two format notes, one of them on untouched text. Nothing is left for a human to decide.

## C01 — The supplier contract still cites Layer AG2.0 for the character that the converted lines now cite as §AG2.0.4

Three lines of the change now cite this character as §AG2.0.4: the *Needs:* of §8.3, the Layer 8 Dependencies and the ownership bullet. The supplier contract under `### From TauCetiRoadmap.AutomorphicGaloisRepresentationsPartII` (line 1331) still opens "Consume AG2.0, “The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character”, at l=p". The title it quotes belongs to §AG2.0.4. Layer AG2.0 is "Algebraic weights, characters and good-place attachment". The same paragraph names AG2.0 twice more: "AG2.0 normalizes local Artin maps geometrically" and "the explicit formula of AG2.0 at p". Both are statements of §AG2.0.4 (AutomorphicGaloisRepresentationsPartII on `main`, line 435).

As a result, the README cites one supplier unit in two ways. The description's sentence "Citations elsewhere that name a single section's title or object now name that section" does not hold at this place. The content of the paragraph is correct (rows 1–4 of the table below). The repair is to write §AG2.0.4 for AG2.0 in those three places.

## C02 — Untouched text: §5.9 still rests on the declared gap `gap:hecke-motive-periods`

This gap is inherited from `main`. It stands at §5.9 (the hypothesis sentence, line 854, and *Needs:*, line 866), in the Layer 5 Dependencies (line 874) and in the PeriodsAndSpecialValues contract (line 1389). Because of it, the rank-one Hecke motives with their realizations, norm pullback, restriction of scalars and finite-order and Tate-twist comparisons have no owner, and the conditional period comparison of §5.9 is unsupported.

It does not block. The repair is to state these in PeriodsAndSpecialValues as a new section PS.0.6 at the end of Layer PS.0, after PS.0.5 "The Tate and elliptic normalizations", and cite it. If the statement is special to this roadmap, state it here instead.

## N01 — Repeated entries in two Dependencies lines

The Layer 8 Dependencies (line 1262, a line this change edits) list Mathlib `AbstractMeasure.dirac` twice and cite PadicMeasuresIwasawaAlgebras as three separate items (§1.2, §2.1, §3.1). The Layer 5 Dependencies (line 874, untouched) list both "GlobalNumberFields Layers 9–10" and "GlobalNumberFields Layers 2, 7 and 9". Each could be one entry.

## N02 — Untouched text: two locator slips in §6.1 and §7.3

§7.3 (line 1057) cites "(5.5.9)–(5.5.11), pp.71–72", but all three equations are on printed p. 72 (KS-v4 lines 3303–3313). §6.1 (line 884) cites "Propositions 5.4–5.6", but 5.5 is a Lemma (KS-v4 line 2684). "Proposition 5.4, Lemma 5.5 and Proposition 5.6, pp. 57–58" would be exact.

## Previous findings

The previous review of this folder (pull request #4811 at `e402987`) had no finding. Its other remarks, against this head:

- Earlier C01 (`gap:hecke-motive-periods`): not repaired. It lies in untouched text and is carried as C02.
- Earlier N01 (repeated Dependencies entries): not repaired. Line 1262 was edited by this change and still repeats them. Carried as N01.
- Earlier N02 (AlgebraicTopology cited by Stage numbering): not carried. AlgebraicTopology on `main` (lines 73–76 and its mapping list) names "AlgebraicTopology Stage k item m" as an accepted citation form, equal to §k.m.
- Earlier N03 (two locator slips): not repaired. Re-verified against the arXiv v4 text this round and carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §8.3 avatar via §AG2.0.4 (contract, line 1331) | L=ℚ(i), p=5, f=(3), χ((λ))=λ⁻⁴, u=7 | AG2.0.4: a_id=−4, r(χ)(Art^geom(7_p))=7⁴=2401; roadmap χ=r⁻¹ at q_f(7)=Art^geom(7_p): 7⁻⁴=1/2401 | Equals §8.3 Check (1/2401 vs idelic 2401); none |
| "takes χ(v) at arithmetic Frobenius, so r_(p,ι)(χ)⁻¹" | F=ℚ, χ=‖·‖, l=5, v=2 | AG2.0.4: r=ε₅, ε₅(Frob₂^arith)=2; ideal value χ(2)=1/2=ε₅⁻¹(Frob₂^arith) | Inversion is right; without it the value would be 2; none |
| Same, finite order | ω unramified at q | AG2.0.4 Check: r(ω)(Frob_q^geom)=ω_q(q); r(ω)⁻¹(Frob_q^arith)=ω(q) | Agrees; none |
| χ_fin "inverse of the p-component" | x=u_p in AG2.0.4's explicit formula | r(χ)(Art^geom(u_p))=χ_p(u)u^(α−β); inverse χ_p(u)⁻¹u^(β−α); KS-v4 p. 73: χ((λ))=χ_fin(λ)λ^(β−α) | Agrees with §8.1/§8.3; none |
| §8.3 smoothing atom vs KS-v4 Thm 5.27 Step 1 | Nc=49, χ(c)=7⁻⁴ | Source factor Nc−χ(c⁻¹); README δ_c(χ)=Nc−χ(c)⁻¹=49−2401=−2352 | Same; none |
| §8.3 kernel vs ClassFieldTheory §13.2 | f=(3) in ℤ[i] | Units ±1,±i distinct mod 3, so U_f=1; kernel (O⊗ℤ₅)^×, not modulo μ₄ | README uses closure(U_f), as §13.2 does; none |
| §8.5 sign ε(d,α−1,β) (headline) | d=1 (3,0),(4,0),(2,1); d=2 α=(1,1),β=0 | (−1)^(0+4)=+1, (−1)^(0+5)=−1, (−1)^(0+4)=+1; (−1)^(1+2+1)=+1 | Matches the §8.5 Checks; none |
| Kronecker residue (headline, Suggested.lean) | d=1, Λ=ℤ[i], h=1, ν=0, z=w=0; w=1/2 | Σ′|λ|^(−2s)=4ζ(s)L(s,χ₋₄), residue 4·π/4=π; formula π/(Γ(1)·1)=π; w=1/2 ∉ Λd: phase (−1)^b, no pole | Agrees; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.3 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on `main`; kept at #5417's head | yes | any number field, any l, unique r_{l,ι}(χ), explicit formula, geometric Art; used inverted at l=p |
| §8.3 | GlobalNumberFields Layers 2, 7, 9 | yes (Completed) | yes | ray class carriers, ray-class dictionary, Hecke characters |
| §8.3 | ClassFieldTheory Layers 11–13 (§13.2) | yes | yes | arithmetic Frobenius; exact sequence modulo closure(U_f); ι(u)=Art(u_p)⁻¹ |
| §8.3 | ComplexMultiplicationAndExplicitReciprocity §1.2 | yes | yes | Serre tensor and period comparisons for A_i=(a_i⁻¹f)⊗A |
| §8.3 | PadicMeasuresIwasawaAlgebras §§1.2, 2.1 | yes | yes | convolution with Dirac atoms and pushforward; `AbstractMeasure.weight` with naturality under pushforward |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.1.3 | yes | yes | local epsilon factors and Gauss sums |
| Layer 8 Dependencies | PadicMeasuresIwasawaAlgebras §3.1 | yes | yes | pseudo-measures and admissible evaluation |
| Layer 8 Dependencies | Mathlib `AbstractMeasure`, `AbstractMeasure.dirac`, `AbstractMeasure.diracHom` | yes, at the pin | yes | `NumberTheory/Padics/Measure/Basic.lean`, `Monoid.lean` |
| Scope and ownership | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | "owns the p-adic Galois character": the section is stated for every l |

- Revision against the base: 6 lines, 0 headings removed or added, 9 layers before and after, no item removed, no Lean declaration changed; all 87 files the pull request changes are `README.md` files of folders it declares as its own.
- Seeded sample: none of the fifteen targets falls in the changed or affected text; the change touches citations only. §8.3's locator was checked against the arXiv v4 text: Theorem 5.27 p. 74, Step 1 pp. 74–77, (5.7.1)–(5.7.3) p. 75, (5.7.4) p. 77, Step 3 p. 78.
- Source locators checked: 5 (Theorem 5.27 with Steps 1 and 3, (5.7.1)–(5.7.4), (5.5.9)–(5.5.11), Propositions 5.4/5.6 and Lemma 5.5, χ_fin on p. 73).
- Library declarations opened at the pin: 3 (`AbstractMeasure`, `AbstractMeasure.dirac`, `AbstractMeasure.diracHom`).
- Cross-roadmap citations resolved: 9 rows above, all suppliers on `main`; AG2.0.4 is also present at the head of the other open pull request that changes this README.
- Dependency check output: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `Suggested.lean` with `lake env lean`: only the two `sorry` warnings (lines 67 and 91); the file is unchanged since the merge base. Automatic checks: all passed; one inherited gap (C02).
- Downstream-use check not run (review of the change). The clause the change touches, "the continuous character of G_f used in §§8.3–8.5", is provided by AutomorphicGaloisRepresentationsPartII §AG2.0.4, inverted as the contract states.

Overlap check: read ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues, BeilinsonFlach. The first two consume this roadmap (§§3.3–3.4; §§5.1, 6.1–6.2, 8.5) and own nothing it owns. BeilinsonFlach shares nothing. The p-adic character of an algebraic Hecke character is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4 and cited here. The other open pull request that changes this README is reported to merge cleanly with this one, and it keeps §AG2.0.4.

Source independence: changed passages only. The three changed passages are citation phrases with no source wording, so 0 passages were set beside a source for wording. The largest share is KS-v4, with 62 of 79 source-key mentions. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for ordinary CM types (Theorem 5.27), generalizing Damerell, Shimura and Katz (KS-v4 abstract, p. 1; Theorem 5.27, p. 74). This rests on the README's references and on KS-v4 as read.

## Not verifiable

- The description's counts for the whole pull request (48 layers sectioned, unresolved-citation totals) are outside this folder and were not recounted.

## Source issues

- **Error** in KS-v4 at the proof of Theorem 5.27, Step 1, printed p. 74: the source says the kernel of Gal(L(p^∞f)/L)→Gal(L(f)/L) is the local unit group modulo the closure of all global units; it should be modulo the closure of the units congruent to 1 mod f (equal only when every unit is, as for f=O_L); affects the proof.

## For the human reviewers

- none
