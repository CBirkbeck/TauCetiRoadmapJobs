# Review of BeilinsonFlach (pull request #4458 at 2f85327)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the symmetric-tensor carrier of §0.1) is repaired, and the 86 changed lines introduce no finding. The new improved-Eisenstein route of §§2.1–2.2 is consistent with KLZ15 and with the Asai model it cites; two small corrections concern it (the series replacing the depleted one is p-ordinary only on the slice `j=k`, and KLZ15 Corollary 6.5.7 already states the identity before depletion). There are also two format notes, none blocking. The small-prime extensions and the merge-order position of AutomorphicCongruences remain for the human reviewers.

## C01 — The series that replaces the depleted Eisenstein series is p-ordinary, and of nonpositive weight, only on the slice `j=k`

§2.1 (the paragraph "Improved analytic input") constructs `L_p^imp(f,g,1+j)` by "replacing the nonpositive-weight p-depleted Eisenstein series in this pairing by its p-ordinary counterpart", and §2.2 then displays the direct identity for every geometric `j`. An implementer at `j<k` finds no such counterpart and cannot tell whether the display is meant there.

In the pairing the depleted series is `F^[p]_(k−k′,k′−j+1,b)` (KLZ15 (6.5.1)), of weight `k−k′`, and the series it is the depletion of, `F^(p)_(k−k′,k′−j+1,b)` of KLZ15 Definition 4.5.2, is a `U_p`-eigenvector with eigenvalue `p^(k−j)` (KLZ15, text before Lemma 6.5.8). At `(k,k′,j)=(2,1,1)` the weight is `+1` and the slope is 1; at `(1,1,1)` the weight is 0 and the slope 0. The other formal stabilisation has eigenvalue `p^(−(k′−j+1))`, never a unit in the geometric range. So "p-ordinary" and "nonpositive-weight" hold exactly when `j=k≤k′`, which contains the zero locus `j=k=k′` but not the range of the display.

Either of two changes would make the text definite: say "its p-stabilisation `F^(p)` (ordinary on `j=k`)", which defines `L_p^imp` for every geometric `j`; or state that `L_p^imp` and the direct identity live on the slice `j=k≤k′`. The removed factors are then explicit: by KLZ15 Lemma 6.5.8 with `λ=a_p(g)`, `μ=ε_g(p)p^(k′+1)`, `ν=p^(k−j)` the depletion contributes exactly `(1−β_fα_g/p^(1+j))(1−β_fβ_g/p^(1+j))`, and the two remaining factors of `E(f,g,1+j)` have complex absolute value `p^(j−(k+k′+2)/2)<1` in their second terms, so never vanish.

## C02 — KLZ15 Corollary 6.5.7 already states the regulator identity before depletion, with no condition on `E(f,g,1+j)`

§2.2 says the direct improved identity "is a proof target beyond the explicit statements of KLZ" and points to the Asai paper as proof model. KLZ15 Corollary 6.5.7 computes the same pairing as `(−1)^(k′−j+1) N^(k+k′−2j) k′! binomial(k,j) G(ε_g⁻¹)(1−β_f/(pα_f))` times the pairing of `η_f^(α,ord)` with the overconvergent projection of `g·F^(p)_(k−k′,k′−j+1,b)`, then divides by `P_g(p⁻¹α_f⁻¹)`; the hypothesis `E(f,g,1+j)≠0` enters only afterwards, at (6.5.1). Its standing hypotheses are `p∤N` and `α_f` of valuation `<k+1`. So the direct identity is that corollary with `L_p^imp` defined through this pairing, and what is new here is the normalisation (the comparison with KLZ17 Theorem 2.7.4 and the factor `E*(f)`).

Citing Corollary 6.5.7 and Lemma 6.5.8 in §2.2 and in the `*Sources:*` line would give the target its locator. Two sentences then lose their purpose and could go: the caveat about a "genuine obstruction", and the instruction to compute the contribution of a pole. At `j=k=k′` the series is `F^(p)_(0,1,b)=−(1−φ)log g_(0,b/N)` (KLZ15, after Theorem 4.5.7), which is regular; the pole of LZ25 Proposition 3.5 belongs to a family whose constant term is `ζ_p(1−κ)` and does not occur for this series at fixed level.

## N01 — Three targets are worded as conditional instructions

§2.2 ("identify it for a human decision on revision"), §3.1 ("prove their extensions wherever valid … identify any step that actually requires odd p") and §3.2 ("If an obstruction is found, state exactly which assertion fails") leave it open whether the dyadic statement is owed. Would the author state each as a target with its hypotheses, and move the caution to the pull request's description? For §2.2 see C02.

## N02 — The label on "ModularCurves Layers 1 and 4" does not match Layer 4

In the `*Needs:*` line of §0.1, Layers 1 and 4 are glossed "Tate-module and Hodge-line realizations". Layer 4 of ModularCurves is Drinfeld level structures; the p-divisible group and Tate modules are its §7.1. Cite §7.1 for the Tate module, or gloss Layer 4 as the torsion level structures.

## Previous findings

- R01 — repaired: "use the implemented `TensorPower.symmetricTensors` … for TSym and AbelianSchemesAndArithmeticModuliPartII §§P0.1, P0.3, P0.5–P0.6 for its functoriality, shuffle multiplication, divided-power comparison and multigrading. Construct the coproduct, the determinant pairing …"; the contract paragraph says the same.
- C01 — repaired: "using the adelization and Hecke/diamond normalization of AutomorphicFormsOnReductiveGroups §§7.2–7.3; ModularForms §8.0 supplies arithmetic q-expansion rationality"; both sections exist on main and are in the `*Needs:*` line.
- C02 — partly repaired: the locus is stated ("a zero of E can occur only at `j=k=k′`, with `β_fα_g=p^(k+1)` or `β_fβ_g=p^(k+1)`") and a route given; the sentence about revision is kept (N01, C02 above).
- C03 — repaired: the docstring names "the Artin-twisted L(E₀,ρ,s) continued to s=1 and the ρ-isotypic p-infinity Selmer group over the splitting field".
- N01 — repaired: all six citations carry sections (ModularCurvesPartII §§9.1, 9.9, 15.1–15.2; AutomorphicGaloisRepresentations §§1.1–1.6; KatoEulerSystems §§5.3–5.6; PadicMeasuresIwasawaAlgebras §§1.1–1.7, 4.6; SelmerIwasawaCohomology §§3.10, 2.19), each present; both duplicates removed.
- N02 — repaired: the Summary has "unequal weights", "`p∤N_fN_g`", "(H.4a) at p=3"; §0.2 cites KLZ15 §§2.1–2.5.
- Question on `p=2` in §§3.1–3.2 — answered: §3.1 owns the check of KLZ17 §§4–6 with Theorem 6.2.4 on the dyadic tower, §3.2 the passage to the class of Theorem 6.3.4 (stated there for `p≥3`).

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 0.1 TSym carrier and comparison | a=b=1; pin; main | `v^[1]v^[1]=2v^[2]`; `TensorPower.symmetricTensors` in `TauCeti/LinearAlgebra/TensorPower/Symmetric.lean`; P0.1, P0.3, P0.5, P0.6 headings on main | cited, not restated | none |
| 2.1 depletion comparison `L_p=E·L_p^imp` | Lemma 6.5.8, λ=a_p(g), μ=ε_g p^(k′+1), ν=p^(k−j) | factor `(1−α_gβ_f/p^(1+j))(1−β_gβ_f/p^(1+j))`; other two factors of modulus ≠1 | consistent after normalising by nonvanishing factors | C01 |
| 2.1 "p-ordinary", "nonpositive weight" | (2,1,1); (1,1,1); (0,0,0) | weight `k−k′`: 1, 0, 0; `U_p`-eigenvalue `p^(k−j)`: p, 1, 1 | holds only on `j=k≤k′` | C01 |
| 2.2 direct improved identity | E≠0; E=0 | E≠0: `c·E(f)E*(f)·L_p/E`, the divided formula; KLZ15 Cor. 6.5.7 has no condition on E | agrees; already in source | C02 |
| 2.2 zero locus of E | absolute values `p^((k+1)/2)`, `p^((k′+1)/2)` | first two factors: `j=(k+k′+2)/2>min`; last two: `j=(k+k′)/2`, so `j=k=k′`, `β_fα_g` or `β_fβ_g=p^(k+1)` | as stated | none |
| 2.2 Check on the undivided identity | E=0, improved value regular | `L_p=0·L_p^imp=0`, both sides 0; signs −1 at (0,0,0), −2 at (2,1,1) | true | none |
| 2.2 pole at `j=k=k′` | k=0 | `F^(p)_(0,1,b)=−(1−φ)log g_(0,b/N)` regular; LZ25 Prop. 3.5 pole from constant term `ζ_p(1−κ)`, residue `1−1/p` | no pole at fixed level | C02 |
| 3.1–3.2 dyadic passage | KLZ17 Thms 6.2.4, 6.3.4 | 6.2.4 is the twist-compatibility diagram of §6.2; 6.3.4 stated for `p≥3`, c prime to `6mNp`; `ℤ₂ˣ={±1}×(1+4ℤ₂)` as in Conventions | targets, not source claims | N01 |
| Summary's Selmer statement | §§6.1, 6.3 | p odd, `p∤N_fN_g`, (H.4a) at p=3, equal weights give empty interval | agrees | none |
| LZ25 locators | arXiv v2 | Prop. 3.3 family with constant term `ζ_p(1−κ)`; Def. 3.8 improved function; Lemma 3.12 and Prop. 3.13 two-factor comparison; Appendix A zeta integrals | all present, Asai case as the README says | none |

The rows for untouched statements stand as in the previous review, of `b1a7249`.

- Source locators checked against the text: LZ25 §§3.1–3.3 (5 items, LZ25 lines 189, 212, 238, 302, 358, 402), KLZ15 Definition 4.5.2, Theorem 4.5.7, Corollary 6.5.7, Lemma 6.5.8, (6.5.1) (KLZ15 lines 765, 817, 835, 1518, 1541–1564), KLZ17 Theorems 6.2.4, 6.3.4 (KLZ17 lines 1960, 2062); none wrong.
- Library declarations opened at the pin: `TensorPower.symmetricTensors` (`TauCeti/LinearAlgebra/TensorPower/Symmetric.lean`).
- Cross-roadmap citations resolved for the changed passages: 24 section ids in 9 roadmaps (AbelianSchemesAndArithmeticModuliPartII, AutomorphicFormsOnReductiveGroups, AutomorphicGaloisRepresentations, ModularCurves, ModularCurvesPartII, PadicMeasuresIwasawaAlgebras, KatoEulerSystems, SelmerIwasawaCohomology, PadicFamilies at this head); all present; one label loose (N02).
- Dependency check: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration of `TauCetiRoadmap/BeilinsonFlach/Suggested.lean`: no error, no warning; one import and a docstring, so no declaration for the one-tactic probe or the signature comparison; no `set_option`, no sorried data.
- Automatic checks: one form check flagged the anchor before the LZ25 entry (set aside below); the others passed.
- Changes outside the folder against the base: only AutomorphicCongruences, EulerSystemsAndKolyvaginSystems and PadicFamilies, the pull request's own. Title and description agree with this head: they state the reuse of the symmetric-tensor carrier, the improved-Eisenstein route with LZ25 as Asai model, and that no Lean declaration changes.
- No second copy: main has no BeilinsonFlach folder.

Overlap check: read KatoEulerSystems, ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, AutomorphicCongruences as in the previous review, and for the changed passages AbelianSchemesAndArithmeticModuliPartII Layer P0 and PadicFamilies §§0.12, 0.18; invariant tensors, shuffle product and divided-power comparison — AbelianSchemesAndArithmeticModuliPartII Layer P0 and the pinned Tau Ceti (now cited); ordinary Λ-adic Eisenstein family — PadicFamilies §0.12 (cited); the improved Rankin value has no other owner on main or in the open pull requests searched.

Source independence: changed passages only; 6 passages compared with 3 sources (LZ25, KLZ15, KLZ17), none shared beyond formulas; largest share KLZ17 as in the previous review (47 of 91 source mentions there, LZ25 adds 3); no layer added, removed or reordered, so the contents were not compared again.

Research link: The headline targets are Theorems A and B and the Selmer bounds of Kings–Loeffler–Zerbes (2017), the regulator formula of Kings–Loeffler–Zerbes (2015) and the Coleman-family results of Loeffler–Zerbes (2016), building on Lei–Loeffler–Zerbes (2014); AutomorphicCongruences §§2.15–2.16, 2.20 consume them. Rests on the README and the sources read.

## Not verifiable

- MR04 (Mazur–Rubin, *Kolyvagin systems*): no legal copy was read; (H.4a) was read only as EulerSystemsAndKolyvaginSystems §1.12 states it.
- LZ25 in the journal numbering: read as arXiv:2501.11472v2, the version the README cites.
- The dyadic statements of §§3.1–3.2 and the normalisation of `L_p^imp` against KLZ17 Theorem 2.7.4 have no source to check against; only their consistency with the cited statements was checked.

Automatic checks set aside as false positives: the HTML anchor placed before the LZ25 reference entry is the target of the README's two in-page links to that entry, not leftover process text.

## Source issues

- none

## For the human reviewers

- Scope: the family and reciprocity targets at `p=2` and `p=3` (§§3.1–3.2, 4.1–4.2, 5.1) and the Selmer theorems at `p=3` (§§6.1–6.4) are stated beyond KLZ15/KLZ17, which assume `p≥5` from §7.2 on; no refereed source states them.
- Merge order: AutomorphicCongruences stands before BeilinsonFlach in the candidate order, while at this head its §§2.15–2.16 and 2.20 consume BeilinsonFlach; that edge belongs to the review of AutomorphicCongruences.
- Not tested: MR04 was not read (no legal copy found); nothing in this folder states a result on its authority alone.
