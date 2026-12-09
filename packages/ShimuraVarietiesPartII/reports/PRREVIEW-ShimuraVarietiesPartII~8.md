# Review of ShimuraVarietiesPartII (pull request #5059 at 55cb48f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 28 changed lines since `b1afaa5`. The change turns three declared supplier gaps into citations of ShimuraData §§4.10–4.11 and GlobalShtukasAndFunctionFieldLanglands §6.6. Each cited section exists at this head and states what the rewritten contract says. One finding remains. The new §4.10 contract sentence says the direct-sum datum is of Hodge type only once some symplectic forms are negated, but §5.2 still fixes `Ψ_3=Ψ_1⊕Ψ_2` with no sign choice and calls `ι_3` a morphism of Shimura data, and the rewritten §5.3 proof sketch relies on that. For one of the two signs of `Ψ_2` this is false. There is also one small correction and one format note, both on untouched text and carried over from the previous review. Nothing is left for a human to decide.

## R01 (P2) — §5.2 sets Ψ_3=Ψ_1⊕Ψ_2 with no choice of sign and calls ι_3 a morphism of Shimura data. That is false for one of the two signs of Ψ_2, and the change now says so in this README's own contract

The change makes the README contradict itself. The rewritten ShimuraData paragraph of the supplier contracts (line 1343) says the common-multiplier datum is of Hodge type "through the direct-sum embedding once some of the symplectic forms are replaced by their negatives". The construction of §5.2 (line 959), which the change leaves in place, says "Ψ_3=Ψ_1⊕Ψ_2 and ι_3:(G_3,X_3)→(GSp(V_3),S_3^±)" with no sign choice. The rewritten proof sketch of §5.3 (line 987) cites ShimuraData §4.10 for "the Hodge-type datum (G_3,X_3) with its embedding ι_3". It also concludes that "total reality makes `Ψ′(x, h(i)x)` definite", and its first Check calls `Ψ′(x,h(i)x)` "a sum of two values of one sign". All three need `Ψ_3(x,h(i)x)` to be definite on `X_3`. An implementer who follows §5.2 literally gets a map that is not a morphism of Shimura data.

Here is why. Take any instance of §5.2 and replace `Ψ_2` by `−Ψ_2`. Then `ι_2` is still a Hodge embedding into the same `GSp(V_2)`, with the same `S_2^±` and the same `c_2`, and `G_3` and `X_3` do not change. For `h=(h_1,h_2)∈X_3`, the form `Ψ_3(x,h(i)x)` is `q_1(x_1)+q_2(x_2)`, where each `q_i` is definite, and the sign change flips `q_2`. So for exactly one of the two choices `q_1` and `q_2` have opposite signs, the sum is indefinite, and `h∉S_3^±`. In coordinates: on `ℚ²` with `Ψ(x,y)=x_1y_2−x_2y_1` and `h(i):(x_1,x_2)↦(−x_2,x_1)`, we get `Ψ(x,h(i)x)=x_1²+x_2²`, and `−Ψ` gives `−(x_1²+x_2²)`. The unsigned sum on `V_1⊕V_2` is `x_1²+x_2²−x_3²−x_4²`. The product of the two signs is the same at every point of `X_3`, because `g∈G_3(ℝ)` rescales both forms by `c_1(g_1)=c_2(g_2)`. So one choice of sign works on all of `X_3`. ShimuraData §4.10(d) at this head makes exactly that choice.

Smallest repair, in §5.2: write `Ψ_3=Ψ_1⊕εΨ_2`, with `ε∈{±1}` chosen so that `Ψ_3(x,h(i)x)` is definite for one `h∈X_3`, hence for every `h∈X_3` because `c_1=c_2` on `G_3(ℝ)` (ShimuraData §4.10(d)). Changing the sign of `Ψ_2` changes neither `GSp(V_2)` nor `c_2`. The API, the Checks of §5.2, §5.3 and the product polarization of §5.4 then stand as written.

## C01 — Untouched text: the README and `Suggested.lean` say the pinned Tau Ceti does not register conjugation as a comodule algebra, but it does

This is in the supplier contracts, "From Tau Ceti" (line 1325), in Scope and ownership (line 1315), and in the module docstring of `Suggested.lean` (line 27). The previous review raised it, and this head leaves it unchanged. At the Tau Ceti pin `f98bd9c`, `TauCeti/Algebra/AlgebraicGroup/Hopf/Conjugation/Coaction.lean` declares `TauCeti.HopfAlgebra.conjugationComoduleAlgebra` and `TauCeti.HopfAlgebra.conjugationInvariants`, and `TauCeti/AlgebraicGeometry/Quotient/Conjugation.lean` declares `TauCeti.HopfAlgebra.conjugationQuotient` and `conjugationQuotientMap`. What the pin still lacks is finite generation of the invariants for a reductive group and the classification of the quotient's geometric points by semisimple classes, so no headline becomes statable. A separate pull request would reword the three sentences to name these declarations and say only what is still missing.

## N01 — Untouched text: the "From Mathlib" and "From Tau Ceti" paragraphs give line numbers at revisions that are not the pins

Line 1321 is dated at Mathlib `1b1ccf4b`, and line 1325 gives line numbers at Tau Ceti `2fd255d`; the pins are Mathlib `9a422c5` and Tau Ceti `f98bd9c`. Several numbers have drifted. The declaration name and file alone would not drift.

## Previous findings

The previous review of this folder (at the head of another pull request) had no finding. Its small correction C01 and format note N01 lie in untouched text that this change does not affect, and neither is repaired at this head. They are carried over above as C01 and N01 under "Untouched text".

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / source side | Result |
|---|---|---|---|---|
| §5.2 construction, `Ψ_3=Ψ_1⊕Ψ_2` (affected) | V_i=ℚ², h(i):(x₁,x₂)↦(−x₂,x₁); Ψ₂=+Ψ₁ and Ψ₂=−Ψ₁ | ι_3 lands in S_3^± | +: x₁²+x₂²+x₃²+x₄² definite; −: x₁²+x₂²−x₃²−x₄² indefinite | R01 |
| §5.3 proof sketch, centre of G_3 via ShimuraData §§4.10, 4.11 (changed) | G_1=G_2=Res_{K/ℚ}G_m, K imaginary quadratic | Z_{G_3} extension of G_m by Z^c_{G_1}×Z^c_{G_2} | G_3={(a,b):N a=N b}, dim 3=1+1+1; Z^c=K¹×K¹; quotient by N(a) | agrees |
| §5.3 first Check, "sum of two values of one sign" (touched by R01) | K′=ℚ(√2), V_3 as in row 1 | two copies of Ψ_3(x,h(i)x) | +: definite; −: each copy indefinite | holds only after R01 |
| §5.3 Check GU(1,1)×GU(1,1) at p=5 (cites §4.10) | Z_{G_2}={(a,b):aā=bb̄} | rank 3, kernel U(1)×U(1) | 2+2−1=3; aā maps onto G_m, kernel rank 2 | agrees |
| Contract §4.10 (changed) vs ShimuraData §4.10(a)–(d) | GSp_{2g}: Z=G_m | 1→Z^c→Z_G→G_m→1, sign clause | Z^c=μ₂, t↦t² kernel μ₂; §4.10(d) negates ψ_i | agrees |
| Contract §4.11 (changed) vs ShimuraData §4.11 | G=G₂=GL₂, α=id | Z^c(G_3)≅Z^c×Z^c under torus hypothesis | G_3 diagonal GL₂, Z^c(G_3)=μ₂ (order 2) vs μ₂×μ₂ (order 4): hypothesis needed and present | agrees |
| §§2.3–2.5, Layer 2 *Needs:* → ShimuraData §4.10 (changed) | §2.5 "combine simple factors with a common multiplier" | needs §4.10(d) | §4.10(d) is the common-multiplier datum of a finite product | agrees |
| §2.5 locator (seeded, changed *Needs:*) | KPZ Prop 7.2.19, pp.83–84 | p>2, π₁ 2-group, splitting, R-smooth centre, very good embedding, torsion-free clause | (1)–(4) and final clause of KPZ p.83 | agrees |
| §2.1 locator (seeded, cited by changed §5.3) | KZ Def 4.2.2, p.34 | Hodge type, split Weil-restricted G_der, Z^c induced tori, very special | three bullets plus very special parahoric | agrees |
| §5.6 *Needs:* → ShimuraData §4.11 (changed) | Z^c tori from §2.1, §2.6 | product of Z^c, diagonal Z_{G_3^der} | §4.11(a),(b) at head | agrees |
| §7.4 *Needs:* and contract → GlobalShtukas §6.6 (changed) | L=Q̄_ℓ⊕M, Frob_M=−1, deg x=d; ℓ=2, ℓ′=3, Frob 3 on A¹/F₅ | semisimple companions on open curves | P_x=(T−1)(T−(−1)^d); 3∈ℤ₂^× but 3∉ℤ̄₃^× | agrees |
| §7.4 curve hypothesis | §6.3 curve geometrically integral | §6.6 needs geometrically connected C | dense open of a geometrically integral curve is geometrically connected | agrees |
| Headlines (line 1315; unchanged) | `Suggested.lean` | states no theorem | no integral models or tower local systems at the pins; file elaborates, exit 0 | agrees |

Downstream use: §5.3 (good Hodge embedding of G_3 with G_3^fix=G_3°), 4 clauses that the change re-supplies: Z^c tori → §2.1, §2.6; Z_{G_3} extension of G_m → ShimuraData §4.10(c); Z^c_{G_3}=Z^c_{G_1}×Z^c_{G_2} → ShimuraData §4.11(b); Hodge embedding of (G_3,X_3) → §5.2, only once the sign is chosen (R01).

- Source locators checked against the text: KPZ Lemma 7.2.5 (p.78) and Proposition 7.2.19 with proof (pp.83–84); KZ Definition 4.2.2 (p.34), §4.3.7 and Lemma 4.3.8 with proof (pp.40–41).
- The seeded sample falls in changed or affected text at §2.5 and §2.1 (both verified). The other targets (0.3, 1.5, 1.7, 3.3, 3.4, 3.6, 4.1, 4.2, 4.10, 4.11, 4.13, 5.8, 7.2) lie in untouched text that the change does not affect.
- Cross-roadmap citations resolved at this head: ShimuraData §§4.10, 4.11 (new here, on a roadmap on `main`); GlobalShtukasAndFunctionFieldLanglands §§6.1, 6.2, 6.6 (§6.6 new here, on a roadmap on `main`). The README drops exactly three gap slugs (22 at the base, 19 at the head), and no other text mentions them.
- Library declarations opened at the Tau Ceti pin: `conjugationComoduleAlgebra`, `conjugationInvariants` (Coaction.lean), `conjugationQuotient`, `conjugationQuotientMap` (Quotient/Conjugation.lean).
- Automatic checks: all pass on the worker's run. My own gate run flags only the other changed folders as outside the folder (set aside below). Dependency check: `depcheck: 34 roadmaps, 181 edges, 0 problem(s)`.
- `lake env lean` on `Suggested.lean`: exit 0, no output. The file is unchanged and declares nothing, so there is no `#check` or one-tactic probe to run.
- The change against `main`: README only, 14+14 lines; no heading, layer, item or Lean declaration removed. No file changed outside the pull request's 23 roadmap folders.
- Pull request text against the head: three gaps closed here, §5.2 left unchanged, README files only. All of this agrees with the head.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII, ReductiveGroupsPartIII; nothing shared. The common-multiplier fibre product of ReductiveGroupsPartIII §1.5 is a Weil-restriction construction, not the Hodge-type multiplier sequence. Multiplier sequences and matched fibre products are owned by ShimuraData §§4.10–4.11, and open-curve companions by GlobalShtukasAndFunctionFieldLanglands §6.6, all cited here. The open pull request #4856 also changes this README, in other lines; its conflicts with this pull request are in other folders.

Source independence: changed passages only; 3 passages (the §5.3 parenthetical and the §4.10 and §4.11 contract sentences) compared with 2 sources (KPZ Lemma 7.2.5; KZ Lemma 4.3.8 and proof). Nothing is shared beyond the forced exact sequences. Largest share KZ, about 68 of 222 locators. Contents were not compared, since no layer is added, removed or reordered.

Research link: §5.3 is the matched-datum step of Kisin–Zhou's ℓ-independence of Frobenius classes (KZ Lemma 4.3.8, Theorem 5.1.4, 2024). It rests on the multiplier sequences of Kisin–Pappas–Zhou (KPZ Lemma 7.2.5, 2026), and §7.4 uses function-field companions (KZ §5.3). This rests on the README Summary and KZ §§4.3, 5.3.

## Not verifiable

- none: every changed or affected passage was read against its source at its locator, the suppliers at this head, and the library at the pin.

Automatic checks set aside as false positives: the outside-the-folder check, when run on this folder alone, lists the 22 other roadmap folders this pull request changes; those folders are the pull request's own.

## Source issues

- **Gap** in KZ at §4.3.7, p.40: the source says ι_3 on V⊕V_2, induced from ι and ι_2, is a Hodge embedding of (G_3,X_3), with no choice of sign for the forms; it should negate the form on V_2 when h and h_2 polarize with opposite signs; affects the proof.
- **Gap** in KPZ at the proof of Proposition 7.2.19, p.84: the source takes the plain direct sum of the factor forms as a Hodge embedding for any h in the product of the X^(i); it should negate some factor forms so that all factors polarize with one sign; affects the proof.

## For the human reviewers

- none
