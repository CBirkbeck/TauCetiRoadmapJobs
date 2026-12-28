# Review of NeronModelsAndSemistableAbelianVarieties (pull request #9869 at ccd0601)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 59 changed lines since `01b6db9`. The change adds §6.16, a supplier addition. The section is correct: its statement (a)–(d), its route and its three Checks hold on every instance I computed, and its Milne locators match the author's text. One finding blocks. The route takes its main input, and the henselian comparison for the non-torsion sheaf `M`, from two sections that are on neither main nor this head. It cites them only by description, as whole layers. Both sections are added by #8864, which also gives the first of them the id 6.16. There are two small corrections (the id collision with #8864, and the supplier and consumer lists) and one question. Nothing is left for the human reviewers.

## R01 (P2) — §6.16 derives (a) and (b) from two sections that are on neither main nor this head, and cites them only by description, as whole layers

**Why it matters.** At this head a reader cannot find the main input of (a)–(b). The *Needs:* line, read section by section, records two needs:

- "Layer 6", which is the layer §6.16 itself ends;
- the whole of SchemeAndStackFoundations Layer 2.

The real dependence, on two sections of #8864, is recorded nowhere in the text.

**What the route cites.**

- For the injectivity of `H¹(U, M) → H¹(K, A)` and its image, it cites "the localization description over a Dedekind scheme of finite type over `ℤ` (Layer 6, its section of that title)". That is line 4154, and the *Needs:* line repeats it at line 4174.
- For the step that a class trivial at `Spec κ(v)` is `0` on `Spec O^h_v`, it cites "SchemeAndStackFoundations Layer 2 (its section on cohomology of henselian local rings with arbitrary coefficients)", at lines 4157 and 4176.

**Neither section is on main or at this head.**

- No heading in this README carries the first title. Layer 6 runs from 6.0 to 6.16, and the only 6.16 is the new section itself. Section 6.4b, cited beside it, is stated only over opens of `Spec 𝒪_F`.
- On main, SchemeAndStackFoundations Layer 2 has no such section. Its §2.15 proves the henselian comparison (Gabber) for torsion sheaves only, and `M` is not torsion.

**Where they are.** Both are added by #8864 (DivisorClassesOnSurfacesOverFiniteFieldsPartIII), and both state what §6.16 uses:

- This roadmap's §6.16, *The localization description over a Dedekind scheme of finite type over ℤ*. Its base is an integral regular scheme of dimension one whose local rings are G-rings, which covers `U`.
- SchemeAndStackFoundations §2.27, *Cohomology of henselian local rings with arbitrary coefficients*. It covers `M` over `O^h_v`.

**Repair.** The description's merge order already puts #8864 first.

1. Rebase this branch onto #8864.
2. Give this unit the next free id, §6.17 (see C01).
3. Cite the two inputs by id, as "§6.16" and "SchemeAndStackFoundations §2.27", in the route and on the *Needs:* line (lines 4154, 4157, 4174 and 4176).
4. In the description, the merge-order paragraph lists the open revisions whose numbering this pull request cites; that list would then name #8864 for SchemeAndStackFoundations as well as for this roadmap.

## C01 — #8864 also adds a §6.16 at the end of Layer 6; the second to merge renumbers its addition and its citations

The description's merge order puts #8864 first. On that order this unit becomes §6.17, and FunctionFieldLeadingTermsPartII's citations of "NeronModelsAndSemistableAbelianVarieties §6.16" must follow it.

#6719 also conflicts with this README, but only because its head predates main's §6.15. #6719 is the one to rebase onto main; nothing here changes for it.

## C02 — The supplier and consumer lists do not record what §6.16 brings

- **Supplier.** §6.16 needs AbelianSchemesAndArithmeticModuliPartII §F5.1 (line 4175). That roadmap is named neither under `## Exact supplier contracts` (line 4619) nor in Layer 6's `### Dependencies` (line 4206).
- **Consumer.** `## Downstream consumers` (line 4216) has no entry for FunctionFieldLeadingTermsPartII, which cites clause (d).

A reader of those lists cannot tell that this roadmap now takes Lang's theorem for abelian varieties from another roadmap, or that §6.16 has a consumer. One sentence in each place would fix it:

- under the supplier contracts: "From AbelianSchemesAndArithmeticModuliPartII: §F5.1 (Lang's theorem for an abelian variety over a finite field), for 6.16";
- in the consumers: "FunctionFieldLeadingTermsPartII: 6.16(d)".

## Questions for the author

- The route gets a rational point on the closed fibre from ReductiveGroupsPartII §RG2.3.7, adding AbelianSchemesAndArithmeticModuliPartII §F5.1 "for an abelian variety". In general `G_v` is an extension of an abelian variety by a connected affine group. Is RG2.3.7 meant for every smooth connected group, as F5.1 reads it? Or should the route also cite 2.3 (the Chevalley decomposition) to combine the affine and abelian cases? What stopped me: ReductiveGroupsPartII's Conventions introduce only affine group schemes (Hopf algebras), while RG2.3.7 says "smooth connected group" without "affine".

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.16(a) image is `L_U(A)` | `A = 0`; `U = B`; constant `E₀/𝔽₃(T)` with `U = 𝔾_m` | `A = 0`: both sides 0. `U = B`: `L_B = Ш`, Milne III 9.2 first sequence. `E₀`: class of `T` lands in `L_U(A)`, nonzero at `v = 0` | holds | none |
| 6.16(b) kernel = coker of the component map | split `I_n` at one `v ∈ U`; `M` in place of `G` | kernel `= coker(A(K) → ℤ/n)`: 0 if a point meets a generating component, `ℤ/n` if `A(K) = G(U)`; with `M`: 0 (Leray, `M = j_*A`) | holds | none |
| 6.16(b) exact sequence | exactness at each term | `G(U) ⊂ M(U) = A(K)`; kernel of the component map is `G(U)`; `H¹(U,(i_v)_*Φ_v) = H¹(κ(v),Φ_v)`, since `i_v` is finite | holds | none |
| 6.16(c) `Ш ⊆ L_U(A)` | `U = B`; `U = B ∖ {v₀}` | `U = B`: no condition, `Ш = L_B`; `B ∖ {v₀}`: `Ш = ker(L_U → H¹(K_{v₀},A))`, which is the definition | holds | none |
| 6.16(d) abelian-scheme case | `E₀ × 𝔾_m` over `𝔽₃(T)`; `U = B = ℙ¹` | `Φ = 0` gives injectivity; preimage of `Ш` is the classes trivial at `0, ∞`; `U = B`: `H¹(ℙ¹,E₀) = 0 = Ш` | holds | none |
| Check 1 (`Ш = 0` for constant `E₀` over `ℙ¹`) | any `E₀/𝔽_q` | `H¹(k,E₀) = 0` (Lang); `H¹(ℙ¹_k̄,E₀)_tors = 0`: ℓ-part by simple connectivity, p-part `H¹(ℙ¹_k̄, α_p/μ_p/ℤ/p) = 0` | true | none |
| Check 2 (identity component needed) | `Φ_v ≠ 0` | `H¹(U,M) → H¹(K,A)` injective by Leray, so the cokernel term arises only for `G` | true | none |
| Check 3 (`L_U ⊋ Ш`) | `y² = x³ − x` over `𝔽₃`, `H = ⟨(0,0)⟩` | `disc = 4 ≢ 0 mod 3`; `v₀(T) = 1` odd; image of `(E₀/H)(O₀)` lies in `O₀^×/O₀^{×2}`, so `T` survives | true | none |
| #8864 §6.16 (input of R01) | `U` open in a curve over `𝔽_q`; `A = 𝔾_m` | local rings of finite type over `𝔽_q` are excellent, hence G-rings: covers `U`. `H¹(B,η_*𝔾_m) = 0 = H¹(K,𝔾_m)` | covers the use; absent here | R01 |
| SchemeAndStackFoundations §2.27 (input of R01) | `R = O^h_v`, sheaf `M` (not torsion) | main's §2.15 covers torsion sheaves only (Stacks 09ZI); arbitrary coefficients are needed for `M` | absent from main | R01 |
| 6.4b (sample; §6.16 relies on it) | its Milne locators | I 3.8 p. 46; I Rem. 3.10 pp. 47–48; II 5.5 and (5.5.1) pp. 201–202; III 2.1 p. 246; III 9.2 pp. 295–296 | all verified | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.16 | ReductiveGroupsPartII §RG2.3.7 | yes, on main | yes: `H¹(F_q, H) = 1` for smooth connected `H` | affine reading: see the question |
| 6.16 | AbelianSchemesAndArithmeticModuliPartII §F5.1 | yes, on main | yes: `H¹(F_q, B) = 0` for an abelian variety | not in the supplier lists (C02) |
| 6.16 | SchemeAndStackFoundations §0.14 | yes, on main | yes: Elkik lifting for smooth algebras over a henselian pair | applied to the torsor's affine chart, as in 6.4b |
| 6.16 | SchemeAndStackFoundations §1.15 | yes, on main | yes: `torsorRepresentability`, fppf torsors are algebraic spaces | — |
| 6.16 | SchemeAndStackFoundations Layer 2 (henselian, arbitrary coefficients) | no; only §2.27 at #8864's head | at #8864's head, yes | R01 |
| 6.16 | Layer 6 (localization description over a Dedekind scheme of finite type over ℤ) | no; only §6.16 at #8864's head | at #8864's head, yes | R01; id clash, C01 |

- Source locators: 8 checked against Milne's own text of *Arithmetic Duality Theorems* (milne-adt).
  - For §6.16: III Prop. 9.2, statement p. 295 (milne-adt line 10583) and proof pp. 295–296; II Lemma 5.5 with (5.5.1), pp. 201–202 (line 7365; function fields included by II §2, line 6063); I Prop. 3.8, p. 46 (line 1767).
  - For §6.4b: I Rem. 3.10, pp. 47–48; III Prop. 2.1, p. 246 (line 8912); I §3, pp. 45–46.
  - Every locator §6.16 uses already appears in the README's References entry for Milne.
- Cross-roadmap citations of the changed section: 6 resolved, in the table above. 4 are on main and state what is used; 2 exist only at #8864's head (R01).
- Libraries at the pins: Mathlib and Tau Ceti searched for Néron models and the connected-model localization. Nothing found; Tau Ceti's Néron hits are Néron–Tate height files only. Other roadmaps (main and all open heads): no other statement of the connected-Néron localization over a function field.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 167 roadmaps, 1145 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 01b6db9e5158 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/Suggested.lean` gives four `sorry` warnings (lines 68, 83, 112, 124) and nothing else. The change adds no declaration, and §6.16 is not a headline.
- Record: merge base against head is 59 insertions and 0 deletions. No layer, item or id is removed, retitled or renumbered; no fingerprint changes; `metadata.toml` is unchanged (`core = true`, math.AG).
- Scope tests:
  - Field: algebraic geometry and arithmetic.
  - Published: Milne ADT (Academic Press 1986).
  - Personal mathematics: no cited author (Milne, Mazur, Bosch, Lütkebohmert, Raynaud, Grothendieck) matches the pull request's author.
  - Importance and fit: the change is the function-field form of 6.4b, used by FunctionFieldLeadingTermsPartII.
- Filed text: none found.

Downstream use: FunctionFieldLeadingTermsPartII 3.10 via 6.16(d), 5 clauses:
- base `ℙ¹_(𝔽_p)` smooth projective and geometrically connected → 6.16 hypotheses;
- torus a dense open → 6.16 hypotheses;
- abelian scheme over `U` → 6.16(d) with 1.8;
- classes trivial at `0` and `∞` → 6.16(d);
- identification with `Ш(A_η)` → 6.16(c)–(d).

Overlap check: searched the following for §6.16's objects:
- AbelianSchemesAndArithmeticModuli (main and the open heads);
- FaltingsFinitenessAndIsogenyTheorems;
- ArithmeticGaloisRepresentations;
- ArithmeticGaloisDuality;
- HeightsRationalPointsAndObstructions;
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864).

Nothing is shared. The non-connected localization description is #8864's §6.16 of this roadmap; §6.16 here uses it and does not restate it.

Source independence: changed passages only. 5 passages of §6.16 were compared with 1 source (milne-adt at I 3.8, II 5.5, III 9.2):
- the statement (a)–(d);
- the Leray sentence;
- the Lang-and-lift sentence;
- the component-sequence sentences;
- Check 3.

The longest shared run is 4 words ("over a finite field"). milne-adt carries 3 of the 3 new locators. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: §6.16 is the function-field counterpart of 6.4b, which serves Mazur (1977), III Lemma 3.3. It extends Milne's ADT (1986), III Prop. 9.2, to opens, and Milne applies III §9 to the Birch–Swinnerton-Dyer conjecture for Jacobians over function fields. This rests on the README and milne-adt III §9.

Scope: mainstream mathematics — BLR, Néron Models (Springer, Ergebnisse 21, 1990; as the README cites it, not opened) and SGA 7 I, Exp. IX (Springer LNM 288, 1972; its DOI) carry the headlines; the added §6.16 rests on Milne, ADT (Academic Press 1986; second edition 2006, venue read in its front matter).

## Filed text

Filed text: none found.

## Not verifiable

- The seeded-sample targets other than 6.4b (1.1, 1.3, 1.11, 2.5, 3.5, 3.12, 4.5, 4.13, 5.0c, 5.1, 5.3d, 5.3e, 6.0, 6.9) lie in untouched text that the change does not affect, so this review did not re-verify them.
- The locator Mazur 1977, III Lemma 3.3, p. 149 in 6.4b is not used by §6.16 and was not opened.
- Bosch–Lütkebohmert–Raynaud is paywalled and was not opened; its venue is given as the README cites it.

## Source issues

- **Misprint** in milne-adt at III, Theorem 9.4(a), p. 297: the source doubles the definite article at the start of (a); it should have one; affects nothing.

## For the human reviewers

- none
