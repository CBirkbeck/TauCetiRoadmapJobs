# Review of PivotalSpherical (pull request #7706 at e30e9f5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 310 changed lines since `75ec326`. Checked: Layer 12 with its Checks, Examples and Dependencies, its eight Lean declarations, the new sentences in the Summary, the consumer list, the supplier contracts and the references, and the fingerprint record. Both findings of the previous review are repaired (12.5 now defines the product pivotal structure it compares, and the Check of 12.4 now separates monoidal from `ℂ`-linear monoidal equivalence), and no finding remains. There are three small corrections (two on untouched text) and one format note, none blocking; nothing is left for a human beyond the final approval.

## C01 — The pull request's fingerprint record has a stale entry for the other roadmap it changes

The record `goals/fingerprint-changes/PivotalSpherical-galois-conjugation.toml` classifies the 37 PivotalSpherical units correctly: each changes only through the sentence the Summary's guide gains, and the check reads all 37 as editorial. Its other entry, for ModularCategoryCongruenceAndGalois (digest `1606d396…`), no longer matches that roadmap's text since its Summary sentence was reworded, so it classifies nothing and nine units of that roadmap are left unclassified; the repository's fingerprint check fails on the pull request until the entry is refreshed. `tauceti-roadmap fingerprints --pr 7706 --kinds FILE` regenerates it; the nine changes are editorial, as before.

## C02 — Untouched text: README, supplier contracts, "Traces and spherical structures": `TauCeti.leftDim_ne_zero_of_simple` does not exist at the pin

Line 1027 names nondegeneracy as `TauCeti.leftDim_ne_zero_of_simple`. The pinned Tau Ceti has `TauCeti.leftDim_ne_zero_of_surjective` and `TauCeti.rightDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`) and no declaration of the first name. A separate pull request would replace the name.

## C03 — Untouched text: README 6.4, the "Split Deligne products" contract and the Layer 6 line of the module docstring predate Tau Ceti's Deligne product

The pinned Tau Ceti has `TauCeti.DeligneProduct` with `TauCeti.DeligneProduct.lift` and `liftUnique`, `TauCeti.LinearTensor.instMonoidalCategory`, `TauCeti.LinearTensor.instRigidCategory` (which 12.5 now cites) and the semisimple instances (`TauCeti/CategoryTheory/Linear/DeligneProduct/`). The contract at line 1046 still says the universal property and the monoidal and rigid structures remain those of 6.4, and the module docstring of `Suggested.lean` still lists the Deligne product among the carriers that do not exist at the pin. A separate pull request would name these declarations on an `*In Tau Ceti:*` line in 6.4, keeping its statement, and correct the two sentences.

## N01 — The module docstring's Layer 12 line accounts for 12.4 only

The equivalence of 12.5 can be written against `TauCeti.DeligneProduct`, and the monoidal and braided structure of 12.6 against `CategoryTheory.Center`; neither is stated, and the docstring names only 12.4 as absent. A clause saying that 12.5 and the braided structure of 12.6 are left to the README would tell a reader the omission is deliberate.

## Previous findings

- R01 (12.5, undefined "product pivotal structure"): repaired. 12.5 now reads "define the product pivotal structure `a ⊠ b` of `C ⊠ D`", gives its components `a_X ⊠ b_Y : X ⊠ Y ⟶ Xᘁᘁ ⊠ Yᘁᘁ` on the componentwise duals, asks for the proof that it is pivotal, and cites `TauCeti.LinearTensor.instRigidCategory` and `CategoryTheory.Mat_.instRigidCategory`, both at the pin.
- R02 (Check of 12.4): repaired. It now says the composite with the identity functor "gives a monoidal equivalence … acting on morphisms by complex conjugation" and that the two "are not `ℂ`-linearly monoidally equivalent", with the classification cited.
- C01 (Lean pointer of 12.6): repaired; the pointer says "the underlying equivalence of categories" and names the linearity statement.
- C02 (one-step theorems): repaired; `finrank_hom` and `centerEquivalence_functor_linear` are marked as checks of the definition.
- C03 (`leftDim_eq` narrower than 12.3): repaired; it is stated over a commutative ring under `Function.Bijective (algebraMap k (End (𝟙_ C)))`.
- C04 (docstring on 12.5): repaired by narrowing the line to 12.4 (see N01).
- C05 (two Checks that tested nothing): repaired; 12.1 uses `γ(ζ₅) = ζ₅²` and 12.6 the Fibonacci centre, each keeping the old case as a stated non-test.
- C06 (consumer entry): repaired; the entry agrees with the citations of ModularCategoryCongruenceAndGalois at this head.
- C07 (no source): repaired; the layer opens with [ENO] Remarks 3.6 and 8.26.
- C08, C09 (untouched text): not repaired, as expected of this change; they are C02 and C03 above.
- N01, N02: repaired; the layer ends with Examples and Dependencies, and 12.1 and 12.6 name the three declarations.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 12.1 semilinearity, direction | `a`, `f` general | `a•f = γ⁻¹(γa)•f = γ(a)⋆f`; `homEquiv_smul` elaborates with proof | true | none |
| 12.1 Check `ζ₅` | `γ(ζ₅)=ζ₅²`, `f = ζ₅•g` | need `γ⁻¹(a)=ζ₅`: `a=ζ₅²`; opposite convention `a=γ⁻¹(ζ₅)=ζ₅³` (2·3≡1 mod 5); `√2` case: both give `−√2` | true, separates | none |
| 12.2 Hom dimensions, FPdim | semilinear bijection | bases to bases; `finrank_hom` proved; fusion coefficients equal, FPdim equal | true | none |
| 12.3 `dimL(C^γ)=γ(dimL C)` over a ring | `leftDim X = r•𝟙` | `r•𝟙 = γ(r)⋆𝟙`; `leftDim_eq` proved under bijective `algebraMap` | true | none |
| 12.3 pseudo-unitary iff | `dim C^γ = γ(FPdim C)`, `FPdim C^γ = FPdim C` | equal iff `γ` fixes `FPdim C` | true | none |
| 12.3 Checks | Fibonacci `γ(√5)=−√5`; Ising | `γ(φ)=−φ⁻¹`, dims `1+φ⁻²≈1.382` vs `1+φ²≈3.618`; Ising `4=4`, `γ(√2)=−√2` | true | none |
| 12.4 Check `Vec^ω_(C₃)` | `ω` `μ₃`-valued generator, `γ` conjugation | `γ∘ω=ω⁻¹`; `Aut(C₃)` acts on `H³≅ℤ/3` by `(−1)²=1`; `[ω]≠[ω⁻¹]`; identity functor monoidal, not linear | true | none |
| 12.5 Hom map | relations on both sides | `(γ⁻¹a)m⊗n = m⊗(γ⁻¹a)n`; `a⋆(m⊗n) = (a⋆m)⊗n` | true | none |
| 12.5 product pivotal structure | `X ⊠ Y`, biproducts | `(X⊠Y)ᘁᘁ = Xᘁᘁ⊠Yᘁᘁ` by pinned `rightDual_def`; `a_X⊠b_Y` monoidal as `a`, `b` are; same morphisms in the conjugates | well defined | none |
| 12.6 `Z(C)^γ ≃ Z(C^γ)` | half-braidings | same data; scalars `γ⁻¹(a)` on both sides; linearity proved in Lean | true | none |
| 12.6 Check Fibonacci centre | `Fib ⊠ Fib^rev`, `θ_τ = ζ₅²` | twists `1,1,ζ₅²,ζ₅³`; `γ`: `ζ₅²↦ζ₅⁴`, `ζ₅³↦ζ₅⁶=ζ₅`; `γ(√5)=γ(ζ+ζ⁴−ζ²−ζ³)=−√5` | true, separates | none |
| 12.6 Check `Z(Vec(C₂))` | `θ_(g,χ)=χ(g)` | `1,1,1,−1`, fixed by every `γ` | true, stated as a non-test | none |
| Example `Vec^ω_(C₂)` | `H³(C₂,ℂˣ)≅ℤ/2` | representative `±1`, fixed by `γ`; `γ(P)=P` | true | none |
| Example Yang–Lee ⊠ Fibonacci | dims `(5−√5)/2`, `(5+√5)/2` | product `(25−5)/4 = 5`; FPdim `((5+√5)/2)² = 5(3+√5)/2 ≈ 13.09`; `γ(5)=5` | true; [ENO] Remark 8.26 gives both values | none |
| 6.2 (cited by 12.3; sample) | [ENO] Definition 2.2, p. 4 | global dimension = sum of squared norms | supported | none |
| 6.4 (cited by 12.5; sample) | [EGNO] Def. 1.11.1, Prop. 1.11.2, p. 15 | Deligne product and its existence | supported | C03 |
| 11.1, 11.3 (cited by 12.6; sample) | [ENO] Prop. 5.4; Theorem 2.15, p. 6 | `I(V)|_C = ⊕ Y⊗V⊗Y*`; `Z(C)` fusion of dimension `dim(C)²` | supported | none |
| 11.5 (cited by 12.6; sample) | deduction from 10.1 and 11.3 | no source locator; pinned `Center.pivotalCategory` exists | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.4 | PresentationsOfMonoidalCategories §0.1 | yes, main | yes: F- and R-symbols | |
| 12.4 | PresentationsOfMonoidalCategories §0.2 | yes, main | yes: entrywise base change | |
| 12.4 | PresentationsOfMonoidalCategories §1.1 | yes, main | yes: the model | |
| 12.4 | PresentationsOfMonoidalCategories §1.2 | yes, main | yes: its monoidal structure | |
| 12.4 | PresentationsOfMonoidalCategories §1.3 | yes, main | yes: base change of models | |
| 12.4 | PresentationsOfMonoidalCategories §2.2 | yes, main | yes: extraction | |
| 12.4 | PresentationsOfMonoidalCategories §2.3 | yes, main | yes: reconstruction | |
| 12.4 | PresentationsOfMonoidalCategories §2.4 | yes, main | yes: abelian comparison | |
| 12.4 | PresentationsOfMonoidalCategories §4.1 | yes, main | yes: braidings from R-symbols | |
| 12.4 | PresentationsOfMonoidalCategories §4.2 | yes, main | yes: extraction of R-symbols | |
| 12.4 (Check) | PresentationsOfMonoidalCategories §3.2 | yes, main | yes: linear equivalence iff gauge equivalent up to relabelling | named in Dependencies as used by the Check |
| 12.4 (Check) | PresentationsOfMonoidalCategories §3.4 | yes, main | yes: `Vec^ω_G` as a model, cohomologous cocycles gauge equivalent | with [EGNO] Remark 4.10.4 for the orbit statement |

- Downstream use: conjugate modular data (ModularCategoryCongruenceAndGalois §6.1), 6 clauses: conjugate category → 12.1; braiding → 12.1; fusion → 12.2; spherical structure → 12.3; S-entries as traces → 12.3; twists → 12.1.
- Downstream use: multiplicativity of the signature (ModularCategoryCongruenceAndGalois §6.3), 4 clauses: `(C⊠D)^γ ≃ C^γ⊠D^γ` → 12.5; `dim(C^γ)=γ(dim C)` → 12.3; product formula → that section; positivity → 6.9.
- Source locators checked against the text: 9. [ENO] Remark 3.6 (p. 13, `eno` line 581), Remark 8.26 (p. 35, line 1592), Definition 2.2 (p. 4, line 179), Theorem 2.15 (p. 6, line 273), Proposition 5.4 (line 937); [EGNO] Definition 4.2.5 (p. 66, `egno` line 3641), Remark 4.10.4 (p. 78, line 4228), Definition 1.11.1 and Proposition 1.11.2 (p. 15, lines 1224–1232).
- Library declarations opened at the pins: `TauCeti.LinearTensor.instRigidCategory` and `rightDual_def` (`Linear/DeligneProduct/Rigid.lean`), `CategoryTheory.Mat_.instRigidCategory` (`Monoidal/Envelope/Mat/Rigid.lean`), `TauCeti.PivotalCategory` (`Monoidal/Pivotal/Basic.lean`), `TauCeti.SplitK0`, `TauCeti.fusionCoeff`, `TauCeti.frobeniusPerronGlobalDim`, `CategoryTheory.Center.instLinear`, `CategoryTheory.Center.pivotalCategory`, Mathlib `CategoryTheory.MonoidalLinear`; no monoidal instance on `TauCeti.FSymbols.Model`.
- Record: no layer, section, heading or declaration of the merge base is removed or retitled; Layer 12 and eight declarations are added. Fingerprints: 37 units of this folder, all through the Summary's new sentence, all editorial and read so (C01 concerns the other roadmap's entry).
- Automatic checks: all passed. Dependency check: `depcheck: 86 roadmaps, 341 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD block)`. Citation signs: 0 problems. `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else; the Layer 12 declarations carry proofs, and their elaborated types were compared with 12.1–12.3 and 12.6.
- Changes outside the folder: only ModularCategoryCongruenceAndGalois, the pull request's own, and its fingerprint record. The description's sentences on PivotalSpherical (Layer 12, the type synonym, what `Suggested.lean` proves, the editorial fingerprint changes) agree with this head.
- Filed text: none found.

Overlap check: read PresentationsOfMonoidalCategories (main: §§1.2, 3.2, 3.4 and its section list) and the ownership sections of OcneanuRigidity and BraidedFusionAndModularData on main, and searched every README on main and at the open heads for a conjugate category and for a pivotal structure on a Deligne product; nothing shared. PresentationsOfMonoidalCategories owns entrywise base change of F- and R-symbols and the classification, which 12.4 cites. The open TensorGroupActionsAndEquivariantization revision defines σ-semilinear functors for Galois descent (its Layer 5) but no conjugate category, so 12.1 has no second owner. Three other open pull requests change this folder; the description lists them with no fixed order between them.

Source independence: changed passages only; 7 passages compared with 2 sources (eno, egno) and the supplier PresentationsOfMonoidalCategories §§3.2 and 3.4, none shared; largest share egno; contents compared with egno, since a layer is added: independent (egno has no chapter on Galois conjugation).

Research link: Layer 12 makes precise the Galois conjugation of fusion categories that Etingof–Nikshych–Ostrik (2005, Remarks 3.6 and 8.26) use for the Galois images of the Yang–Lee category; ModularCategoryCongruenceAndGalois Layer 6 consumes it for conjugate modular data. Based on `eno` and the README.

Scope: mainstream mathematics — Galois conjugates of fusion categories appear in Etingof–Nikshych–Ostrik, On fusion categories, Ann. of Math. 162(2) (2005) 581–642 (venue read on the journal's page), Remarks 3.6 and 8.26. The added sections are deductions from them and from this roadmap's Layers 6 and 11. No source of Layer 12 is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- **Error** in egno at Remark 2.6.2, p. 34: the source says the classification of Proposition 2.6.1 holds for the categories `Vec^ω_G` when the monoidal functors considered are additive; it should require `k`-linear functors: complex conjugation gives an additive monoidal equivalence `Vec^ω_(C₃) ≃ Vec^(ω⁻¹)_(C₃)` for ω generating `H³`; affects nothing.

## For the human reviewers

- none
