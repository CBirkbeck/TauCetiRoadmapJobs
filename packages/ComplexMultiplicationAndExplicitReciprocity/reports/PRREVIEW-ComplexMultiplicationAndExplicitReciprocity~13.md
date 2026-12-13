# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The three changed lines (§4.1, the Layer 4 Dependencies, the scope table) now cite AutomorphicGaloisRepresentationsPartII §AG2.0.4 instead of its layer AG2.0. That section is on `main`. It states the `l`-adic character of an algebraic Hecke character with the geometric Artin normalisation, and it lists the three API names cited. The Frobenius value §4.1 derives from it is correct: I recomputed it at the prime above 5 for `y²=x³−x`, and the §4.1 locators in MilneCM and BT check out. The verdict is accepted: there is no finding. There is one small correction: two other citations of the same section in this README still name the layer, although the description says such citations now name the section. There are also two format notes on untouched text, carried over from the previous review. Nothing is left for a human to decide.

## C01 — Two other citations of §AG2.0.4 still cite the whole layer AG2.0, against the description and the sentence two lines above

A reader tracing section dependencies sees two different inputs for one unit. The *Needs:* line of "One-dimensional CM components of the Tate module" (§4.1, line 452) makes it need all of Layer AG2.0, which includes the automorphic attachment of §§AG2.0.8 and AG2.0.14. The unit's own prose (line 450) needs only §AG2.0.4. Two citations do this. The *Needs:* line (452) cites `AutomorphicGaloisRepresentationsPartII:AG2.0/AlgHeckeChar.galoisChar`, `galoisChar_local` and `galoisChar_mul`. The first contract under "From the geometric and arithmetic roadmaps" (line 837) cites `AutomorphicGaloisRepresentationsPartII:AG2.0` with the title of §AG2.0.4. Both name that section's declarations or title. The description says "Citations elsewhere that name a single section's title or object now name that section". On `main`, all three declarations stand in the API list of §AG2.0.4 and nowhere else in Layer AG2.0.

Writing `AG2.0.4` for `AG2.0` at lines 452 and 837 would make the unit agree with itself and with the description. Lines 444 ("using AutomorphicGaloisRepresentationsPartII AG2.0") and 867 ("the AutomorphicGaloisRepresentationsPartII AG2.0 contract above") could follow. The other option is to narrow that sentence of the description.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "which we call the CM Serre tensor", or plain text without code font, would fix it.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158, 167 and 173 (§1.2): target titles are used as lower-case noun phrases

The phrases are "a non-galois quartic CM type and its reflex supplies …", a sentence that opens "the conductor-three Gaussian order is …", and three times "serre tensoring by a CM ideal". Each would read correctly with the title quoted or capitalised as in its heading.

## Previous findings

The previous report, on another pull request's head that changed this folder, had no finding and no small correction. Its format notes are checked at this head:

- N01: not repaired. `cmSerreTensor M A` still stands in code font at line 154. This is untouched text, carried as N01.
- N02: not repaired. The lower-case title phrases stand at lines 79, 107 and 158, and the same phrase also stands at lines 167 and 173. This is untouched text, carried as N02.
- Its question concerned that other pull request's description and does not apply here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1 line 450: `r_{l,η}(χ_{A,τ}⁻¹)` has arithmetic Frobenius value `j(ψ_A(v))` (geometric Artin, §AG2.0.4) | `y²=x³−x`, `K=ℚ(i)`, `𝔭∣5`, `ψ(𝔭)=−1+2i`, both `j` | Frobenius values `−1±2i`: trace −2, product 5. `#E(𝔽₅)=8`, so `a₅=−2` and the polynomial is `X²+2X+5`, as the §4.1 Check says | Pass | None |
| Same sentence, wrong variant (character not inverted) | same prime | values `(−1∓2i)/5`: trace `−2/5≠−2`, not integral; the inverse in the text is needed | Pass | None |
| §AG2.0.4 normalisation that line 450 relies on | `‖·‖` over `ℚ` at `p∤l` | geometric Frobenius ↦ `‖p‖_p=p⁻¹` = `ε_l(Frob_geom)`, so `r(‖·‖)=ε_l` as stated; the arithmetic convention gives `ε_l⁻¹` | Pass | None |
| Layer 4 Dependencies, line 536: §AG2.0.4 `galoisChar`, `galoisChar_local`, `galoisChar_mul` | API list of §AG2.0.4 on `main` | all 3 names are among its 8 API bullets; none is in another section of Layer AG2.0 | Pass | None |
| Scope table, line 719: "geometric Artin normalization" at §AG2.0.4 | its opening sentence and Checks | uniformisers ↦ geometric Frobenius stated; Check: finite-order `ω` has `r(ω)(Frob_geom)=ω_p(p)` | Pass | None |
| Sample 4.1: MilneCM Proposition 7.3, p.53 | v0.10, printed p.53 | (a) `V_ℓA` is free of rank 1 over `E_ℓ`, which is the README's first sentence | Pass | None |
| Sample 4.1: MilneCM Theorem 9.10 and footnote 25, p.78 | printed p.78 | footnote: `T_ℓA` is free over `R_ℓ` for `ℓ∤(O_E:R)`, which is the README's integral clause | Pass | None |
| Sample 4.1: BT §3.1, proof of Theorem 1.1, p.6 | arXiv v2, printed p.6 | `ψ` attached to `E/K`, `L(E/K)=L(ψ)L(ψ̄)`, Selmer split into two components; supports the elliptic case | Pass | None |
| Headline `canonicalGrossExistence` (untouched) | `D=−3,−4,−7,−8,−20` | Lean right side: F, F, T, T, F. README: excluded, excluded, exists, exists, none for `D≡4 mod 8` | Pass | None |
| Headline `classPolynomialHeightBound` (untouched) | `D=3`, `D=4` | `D=4`: `j(i)=1728 ≤ e^{2π}+2114.567≈2650.1`; `H=X−1728`, coefficients ≤ 2652. `D=3`: `j=0 ≤ ≈2345.3` | Pass | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1, "One-dimensional CM components of the Tate module" (line 450) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on `main` | yes: the unique `r_{l,ι}(χ)` for algebraic `χ` with local compatibility at `v∤l`, geometric Artin | its `ι` is this README's `η`; the inverse of an algebraic character is algebraic |
| Layer 4 Dependencies (line 536) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 and its three API names | yes | yes, all three are in its API list | — |
| Scope and ownership table (line 719) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes: Galois avatar with the geometric normalisation | — |
| §4.1, "The algebraic Hecke character…" (Needs, line 448) | ShimuraVarieties §§5.4–5.11 | yes, on `main`; unchanged at this head | yes: rank-one CM Tate module (5.4), Frobenius `π∈O_E`, `ππ̄=q` (5.7), Shimura–Taniyama reflex-norm ideal (5.8), CM reciprocity (5.9–5.11) | 5.7–5.8 take `k/ℚ` Galois containing E's conjugates; §4.1's smaller `k` goes through its base-change bullet (line 463) |
| §4.1, Needs lines 448 and 452 | ArithmeticGaloisRepresentations §§6.1–6.2 and 6.4 | yes, on `main`; unchanged | yes: `G_K` acting on `AbelianTate` (6.1), Weil pairing with multiplier `χ_ℓ` (6.2), `V_ℓA=⊕_λV_λA`, `dim V_λA=2g/d` (6.4) | for full CM `d=2g`, so each summand is one-dimensional, as line 450 uses |
| §4.1, Needs lines 448, 452 and 456 | AbelianSchemesAndArithmeticModuli §A6.11 `charpolyTate` | yes, on `main`; unchanged | yes: `det(X−V_ℓα)=P_α`, integer coefficients independent of `ℓ≠p` | with `α=π_v=−1+2i` on rank-one `V_ℓ`: `(X+1−2i)(X+1+2i)=X²+2X+5`, the §4.1 Check |
| §4.1, Needs line 448 | GlobalNumberFields Layer 8 | yes, `Completed/` on `main`; unchanged | yes: idele norm maps, composition in towers, local-degree formula | supplies `N_{k′/k}` of the base-change bullet |
| §4.1, Needs lines 448 and 452 | GlobalNumberFields Layer 9 | yes, `Completed/` on `main`; anchor matches | yes: `HeckeCharacter` carrier, local components, finite conductor ideal | the least conductor `f(ψ_A)` is this conductor |
| §4.1, Needs lines 448, 452 and 456 | GlobalNumberFields Layer 10 | yes, `Completed/` on `main`; anchor matches | yes: `AlgebraicInfinityType`, `IsAlgebraic` (type `A₀`), ideal-side character, base change | elliptic type `(1,0)` ideal, `(−1,0)` idelic, as the §4.1 Check states |
| §4.1, "Frobenius and infinity-type identities" (Needs, line 456) | AutomorphicGaloisRepresentations §1.5 | yes, on `main`; at this head only a citation inside it changes | yes: rank-two newform realisation, good polynomial and `det ρ=ψχ_ℓ^{k−1}` | route input for the elliptic case; the unit's statement names no newform |
| §4.1, Needs line 456 | AutomorphicGaloisRepresentations §7.3 | yes, on `main`; identical at this head | yes: compatible family `ρ_{π,λ}`, `P_v=X²−t_vX+q_vs_v` at good `v` | route input over a totally real base, here `ℚ` |
| §4.1, Needs line 456 | GL2AutomorphicRepresentationsAndTransfer §R17.4.16 (quadratic induction) | yes, on `main`; unchanged | yes: `AI_{K/F}θ` with induced local parameters, `L_F(s,AIθ)=L_K(s,θ)` | inert `7`, `θ_w(Frob_w)=−7`: induced Frobenius has `X²+7`, trace 0, the §4.1 value |
| §4.1, Needs line 456 | NeronModelsAndSemistableAbelianVarieties §5.3i | yes, on `main`; unchanged | yes: at good reduction the local polynomial's linear coefficient is `−frobeniusTrace`, equal to `L_v(V_ℓE^∨,X)` | its Check `a₅=−2` for `y²=x³−x` agrees with §4.1's `X²+2X+5` |

- Source locators read against the text: 4 (MilneCM Proposition 7.3 p.53, Theorem 9.10 p.78, footnote 25 p.78; BT proof of Theorem 1.1 p.6).
- Supplier sections opened: AutomorphicGaloisRepresentationsPartII §AG2.0.4. It is the same on `main` and at this head, because the pull request leaves that folder unchanged. Its Layer AG2.0 headings were read to confirm where the three declarations stand. The other supplier citations of §4.1's three units were also resolved on `main`, giving 10 further rows in the table above. They point to ShimuraVarieties, ArithmeticGaloisRepresentations, AbelianSchemesAndArithmeticModuli, GlobalNumberFields, AutomorphicGaloisRepresentations, GL2AutomorphicRepresentationsAndTransfer and NeronModelsAndSemistableAbelianVarieties, and every cited section exists.
- `Suggested.lean` is unchanged. Its 5 declarations were elaborated with `#check`, and their types agree with the README. The file elaborates with `sorry` warnings only (lines 72 and 95).
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The supplier is on `main` and earlier in the merge order.
- The README as a record: against the merge base, no heading is removed, retitled or added; the 6 layers are the same; no Lean declaration changes. The pull request changes 87 READMEs, all in folders it owns, and nothing outside `TauCetiRoadmap/`.
- Title and description: this folder is not in the list of layers divided, which is correct, since no layer here was divided. Its change matches "AutomorphicGaloisRepresentationsPartII … cites its sections by main's ids", except for the two citations of C01. The conflict with #5277 in this README falls under the description's stated rule: whichever merges second is rebased.
- Downstream use: not run, since this is a review of a change and no statement changed.

Overlap check: read ComplexMultiplicationAndExplicitReciprocityPartII, NonordinaryCMSpecialValues, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared by the change. The only object it touches, the Galois avatar of an algebraic Hecke character, is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4 and cited here.

Source independence: changed passages only; 3 passages compared with 2 sources (MilneCM Proposition 7.3, Theorem 9.10 and footnote 25; BT p.6), none shared beyond forced statements of a dozen words; largest share MilneCM, 18 of 74 locators; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: Layer 4's attached character, `L(E/K)=L(ψ)L(ψ̄)` and Tate-module splitting are the input of Burungale–Tian's rank-zero `p`-converse (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1); Layers 2–3 state explicit Shimura reciprocity (MilneCM §9; Streng 2024). Rests on the README's References and on BT, read at p.6.

## Not verifiable

- The seeded-sample targets outside the changed passages (all but 4.1) were not re-read: the change does not reach them.
- The description's counts for other folders (sections per layer, unresolved and cycle counts) concern those folders' reviews and were not recomputed.

## Source issues

- none

## For the human reviewers

- none
