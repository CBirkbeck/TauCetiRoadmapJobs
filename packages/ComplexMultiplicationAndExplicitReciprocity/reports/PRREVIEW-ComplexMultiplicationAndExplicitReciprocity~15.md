# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The three changed lines (§4.1, the Layer 4 Dependencies, the scope table) cite AutomorphicGaloisRepresentationsPartII §AG2.0.4 in place of its layer AG2.0; I read that section on `main`, recomputed the Frobenius value §4.1 derives from it at the prime above 5 of `y²=x³−x`, and read the §4.1 locators in MilneCM and BT. The folder is the same as at the head the previous review read, so its small correction stands unrepaired. The verdict is accepted: no finding, one small correction (two further citations of the same section still name the layer) and two format notes on untouched text. Nothing is left for a human to decide.

## C01 — Two other citations of §AG2.0.4 still name the whole layer AG2.0, against the description and the sentence two lines above

A reader tracing what the unit "One-dimensional CM components of the Tate module" needs finds two different inputs. Its prose (§4.1, line 450) applies §AG2.0.4. Its *Needs:* line (line 452) cites `AutomorphicGaloisRepresentationsPartII:AG2.0/AlgHeckeChar.galoisChar`, `galoisChar_local` and `galoisChar_mul`, which makes the unit depend on all of Layer AG2.0, including the automorphic attachment of §§AG2.0.8 and AG2.0.14. The first contract under "From the geometric and arithmetic roadmaps" (line 837) cites `AutomorphicGaloisRepresentationsPartII:AG2.0` followed by the title of §AG2.0.4. On `main` the three declarations stand in the API list of §AG2.0.4 and in no other section of the layer, and the description says "Citations elsewhere that name a single section's title or object now name that section".

Writing `AG2.0.4` for `AG2.0` at lines 452 and 837 makes the unit agree with itself and with the description. Lines 444 ("using AutomorphicGaloisRepresentationsPartII AG2.0") and 867 ("the AutomorphicGaloisRepresentationsPartII AG2.0 contract above") could follow. The other option is an entry for this roadmap in the description saying that these citations stay layer citations.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "which we call the CM Serre tensor", or the name without code font, would fix it.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158, 167 and 173 (§1.2): target titles are used as lower-case noun phrases

"a non-galois quartic CM type and its reflex supplies …", a sentence opening "the conductor-three Gaussian order is …", and three times "serre tensoring by a CM ideal". Each would read correctly with the title quoted or capitalised as in its heading.

## Previous findings

The previous review had no finding. Its other remarks at this head, which leaves the folder as that review read it:

- C01 (two citations of §AG2.0.4 naming the layer): not repaired. Line 452 still reads `AutomorphicGaloisRepresentationsPartII:AG2.0/AlgHeckeChar.galoisChar` and line 837 still reads `AutomorphicGaloisRepresentationsPartII:AG2.0`. Carried as C01.
- N01: not repaired; `cmSerreTensor M A` stands in code font at line 154. Untouched text, carried as N01.
- N02: not repaired; the lower-case title phrases stand at lines 79, 107, 158, 167 and 173. Untouched text, carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1 line 450: `r_{l,η}(χ_{A,τ}⁻¹)` has arithmetic Frobenius value `j(ψ_A(v))` (geometric Artin, §AG2.0.4) | `y²=x³−x`, `K=ℚ(i)`, `P=(5,i−3)=(−1+2i)`, both `j` | `χ⁻¹(ϖ)=τ(ψ)⁻¹` on geometric Frobenius, so arithmetic value `j(ψ)=−1±2i`: trace −2, product 5. Point count over `𝔽₅`: 1+1+2+2+1+∞=8, `a₅=−2`, `X²+2X+5` | Pass | None |
| Same sentence, plausible wrong variant (no inverse) | same prime | arithmetic values `(−1∓2i)/5`: trace `−2/5`, not integral, `≠ a₅` | Pass: the inverse is needed | None |
| `ψ(P)=−1+2i` (§4.1 Check, used above) | `i≡3 mod P` | `−1+2·3=5≡0`, so `−1+2i∈P`; norm 5; `−1+2i−1=i(2+2i)`, primary | Pass | None |
| §AG2.0.4 normalisation relied on by line 450 and the scope table (line 719) | `‖·‖` over `ℚ`, `p≠l` | geometric Frobenius ↦ `‖p‖_p=p⁻¹=ε_l(Frob_geom)`, so `r(‖·‖)=ε_l`; arithmetic convention gives `ε_l⁻¹`, as the section says | Pass | None |
| Layer 4 Dependencies, line 536: §AG2.0.4 with `galoisChar`, `galoisChar_local`, `galoisChar_mul` | API list of §AG2.0.4 on `main` | 3 of its 8 API bullets; no other section of Layer AG2.0 declares them | Pass | None |
| Sample 4.1: MilneCM Proposition 7.3, p.53 | v0.10, printed p.53 (MilneCM line 2170) | (a): `V_ℓA` free of rank 1 over `E_ℓ`; README's first sentence | Pass | None |
| Sample 4.1: MilneCM Theorem 9.10 and footnote 25, p.78 | printed p.78 (MilneCM lines 3264, 3290) | footnote: `T_ℓA` free of rank one over `R_ℓ` for `ℓ∤(O_E:R)`; README's integral clause | Pass | None |
| Sample 4.1: BT §3.1, proof of Theorem 1.1, p.6 | arXiv v2, p.6 (BT line 253) | `ψ` attached to `E/K`, `L(E/K)=L(ψ)L(ψ̄)`, Selmer group split into two components | Pass | None |
| Headline `canonicalGrossExistence` (untouched) | `disc=−3,−4,−7,−8,−20` | right side: F, F, T, T, F (`−4`, `−20`: even and `8∤`) | Pass | None |
| Headline `classPolynomialHeightBound` (untouched) | `D=4`, `D=3` | `D=4`: `|j(i)|=1728 ≤ e^{2π}+2114.567≈2650.06`; coefficients 1, 1728 ≤ 2652. `D=3`: `0 ≤ e^{π√3}+2114.567≈2345.3` | Pass | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1, "One-dimensional CM components of the Tate module" (line 450) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on `main` | yes: the unique `r_{l,ι}(χ)` of an algebraic `χ` with `ι∘r∘Art_{F_v}=χ_v` for `v∤l`, uniformisers ↦ geometric Frobenius | its `ι` is this README's `η`; the inverse of an algebraic character is algebraic |
| §4.1, same unit, *Needs:* (line 452) | AutomorphicGaloisRepresentationsPartII AG2.0 with the three API names | yes | yes, in §AG2.0.4 | names the layer: C01 |
| §4.1, same unit, *Needs:* (line 452) | ArithmeticGaloisRepresentations §§6.1–6.2 and 6.4 | yes, on `main` | yes: the Tate module as a Galois representation, the Weil pairing, and in 6.4 `V_ℓA=⊕_λ V_λA` with `dim V_λA=2g/d` | for full CM `d=2g`: each summand has dimension 1 |
| §4.1, same unit, *Needs:* (line 452) | GlobalNumberFields Layers 9 and 10 | yes, `Completed/` on `main`; both anchors match the headings | yes: Hecke characters; infinity types | — |
| §4.1, same unit, *Needs:* (line 452) | AbelianSchemesAndArithmeticModuli §A6.11 `charpolyTate` | yes, on `main` | yes: `P_α(X)=det(X−V_ℓα)`, integer coefficients independent of `ℓ` | `α=−1+2i` on rank-one `V_ℓ` over `E_ℓ`: `X²+2X+5` |
| Layer 4 Dependencies (line 536) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 and its three API names | yes | yes | — |
| Scope and ownership table (line 719) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes: Galois avatar, geometric normalisation | — |
| §4.1, "The algebraic Hecke character of a CM abelian variety", *Needs:* (line 448, untouched) | ShimuraVarieties §§5.4–5.11 | yes, on `main`: eight headings 5.4–5.11 | yes: rank-one rational Tate module (5.4), potential good reduction (5.6), Frobenius `π∈O_E` with `ππ̄=q` (5.7), Shimura–Taniyama (5.8), ideal reciprocity (5.9), main theorem (5.10) | 5.7–5.8 assume CM by `O_E` and `k/ℚ` Galois; the unit's order exceptions sit in its working modulus `m` |
| same unit of §4.1, *Needs:* (line 448, untouched) | GlobalNumberFields Layers 8, 9 and 10 | yes, `Completed/` on `main`; the three anchors match the headings | yes: Hecke characters and infinity types (9, 10), on the Layer 8 carriers | — |
| same unit of §4.1, *Needs:* (line 448, untouched) | ArithmeticGaloisRepresentations §§6.1–6.2 and 6.4 | yes, on `main` | yes: Tate module, Weil pairing, coefficient decomposition | — |
| same unit of §4.1, *Needs:* (line 448, untouched) | AbelianSchemesAndArithmeticModuli §A6.11 `charpolyTate` | yes, on `main` | yes: `P_α(X)=det(X−V_ℓα)` in `ℤ[X]`, independent of `ℓ` | — |
| §4.1, "Frobenius and infinity-type identities", *Needs:* (line 456, untouched) | AutomorphicGaloisRepresentations §§1.5 and 7.3 | yes, at this head (the pull request changes that folder; both headings stand) | yes: rank-two newform realisation with good polynomial `X²−a_pX+ψ(p)p^{k−1}`; the fixed-eigenform compatible family | the unit's own statement names no modular object; the comparison is made in §4.2 |
| same unit of §4.1, *Needs:* (line 456, untouched) | GL2AutomorphicRepresentationsAndTransfer §R17.4.16 | yes, on `main` | yes: `AI_{K/F}(θ)` with local parameter the induction of `θ_w`, `L_F(s,AIθ)=L_K(s,θ)`, cuspidal iff `θ≠θ^σ` | split and inert local shapes match the unit's `X²−Tr(π_v)X+q` and trace 0 |
| same unit of §4.1, *Needs:* (line 456, untouched) | NeronModelsAndSemistableAbelianVarieties §5.3i | yes, on `main` | yes: `WeierstrassCurve.localPolynomial` equals `L_v(V_ℓE^∨,X)`; at good reduction the linear coefficient is minus the Frobenius trace | at `P∣5` of `y²=x³−x`: `1+2X+5X²`, trace −2 |
| same unit of §4.1, *Needs:* (line 456, untouched) | AbelianSchemesAndArithmeticModuli §A6.11 `charpolyTate`; GlobalNumberFields Layer 10 | yes | yes, as above | — |
| Layer 4 Dependencies (line 536), listing what §§4.1–4.3 cite | ArithmeticGaloisRepresentations §§1.3, 1.12, 2.1–2.5, 3.1–3.5, 5.1, 5.3, 6.1–6.4 | yes, on `main`: all 18 headings | yes: continuous induction (1.3, 1.12), local groups and factors (2.1–2.5), conductors (3.1–3.5), Frobenius density and recognition (5.1, 5.3), Tate module and local Euler factors (6.1–6.4) | the union of the §§4.1–4.2 *Needs:* lines |
| Layer 4 Dependencies (line 536) | AutomorphicGaloisRepresentations §§1.5 and 7.3 | yes, at this head | yes, as in the §4.1 row | — |
| Layer 4 Dependencies (line 536) | GL2AutomorphicRepresentationsAndTransfer §R17.4.16 | yes | yes, as in the §4.1 row | — |
| Layer 4 Dependencies (line 536) | NeronModelsAndSemistableAbelianVarieties §§5.1, 5.3i and 5.6 | yes, on `main` | yes: Néron–Ogg–Shafarevich over a henselian DVR, `ℓ≠char k` (5.1); the local-polynomial comparison (5.3i); `P_v(A,T)` on inertia invariants of `H¹` with geometric Frobenius (5.6) | 5.1 is used by §4.3, 5.6 by §4.2 |
| Layer 4 Dependencies (line 536) | GlobalNumberFields Layers 8–10 | yes, `Completed/` | yes | — |

- Source locators read against the text: 4 (MilneCM Proposition 7.3 p.53; Theorem 9.10 p.78; footnote 25 p.78; BT proof of Theorem 1.1 p.6).
- Supplier sections opened: AutomorphicGaloisRepresentationsPartII §AG2.0.4 (the pull request leaves that folder as on `main`); ArithmeticGaloisRepresentations §§1.3, 1.12, 2.1–2.5, 3.1–3.5, 5.1, 5.3, 6.1–6.4; AbelianSchemesAndArithmeticModuli §A6.11; GlobalNumberFields Layers 8–10; ShimuraVarieties §§5.4–5.11; AutomorphicGaloisRepresentations §§1.5 and 7.3; GL2AutomorphicRepresentationsAndTransfer §R17.4.16; NeronModelsAndSemistableAbelianVarieties §§5.1, 5.3i and 5.6: 20 citations resolved, all present.
- `Suggested.lean` is unchanged by the pull request; it elaborates with `sorry` warnings only (lines 72 and 95); no `set_option`; 4 imports, of Mathlib and Tau Ceti modules.
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The README as a record: against the merge base no heading is removed, retitled or added, the 6 layers are the same and no Lean declaration changes. The pull request changes 87 files, all README files of roadmap folders it owns.
- Title and description: no layer of this roadmap is divided and the description lists none; the change matches its sentence on citations naming a section, except for C01. The other open pull request whose head conflicts in this README falls under the description's stated rule (whichever merges second is rebased onto the first).
- Downstream use: not run; a review of a change, and no statement changed.

Overlap check: read ComplexMultiplicationAndExplicitReciprocityPartII, NonordinaryCMSpecialValues, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared by the change. The one object it touches, the Galois avatar of an algebraic Hecke character, is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4 and cited here.

Source independence: changed passages only; 3 passages compared with 2 sources (MilneCM Proposition 7.3, Theorem 9.10 with footnote 25; BT p.6), none shared beyond statements of a dozen words that the mathematics forces; largest share MilneCM; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: Layer 4's attached character, `L(E/K)=L(ψ)L(ψ̄)` and the Tate-module splitting are inputs of Burungale–Tian's rank-zero `p`-converse (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1); Layers 2–3 state explicit CM reciprocity (MilneCM §9). Rests on the README's References and on BT read at p.6.

## Not verifiable

- The seeded-sample targets other than 4.1 lie outside the changed and affected passages and were not re-read.
- The description's counts for other folders belong to those folders' reviews and were not recomputed.

## Source issues

- none

## For the human reviewers

- none
