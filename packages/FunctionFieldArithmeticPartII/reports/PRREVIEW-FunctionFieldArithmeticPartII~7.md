# Review of FunctionFieldArithmeticPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `b1afaa5`. The change replaces the declared gap for the residue quadratic character in §10.14 by a citation of ClassicalArithmeticCompletion §1.14 at n=2. That section is on `main`, covers local fields of odd characteristic, and its tame formula gives exactly the clause §10.14 uses when the first argument is a unit and v(b) is odd. Accepted with no finding: one small correction and three format notes, none blocking, two of the four about untouched text for a separate pull request. Nothing is left for a human to decide.

## C01 — Untouched text: README §3.157, line 5941, names `TauCeti.AlgHom.convInv_apply`, which the pinned Tau Ceti does not declare

An implementer who looks up the pointwise formula for the convolution inverse under this name finds nothing: the string `convInv_apply` occurs nowhere in the pinned Mathlib or Tau Ceti. The pinned statement is `WithConv.algHom_inv_apply` (the inverse of f sends h to f(S h), S the antipode) in `TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean`. Replace the name in the *Needs:* line of §3.157. The text predates this change, so the repair belongs in a separate pull request.

## N01 — The new contract with ClassicalArithmeticCompletion (line 9534) could name the pinned declarations that already prove what it consumes

Both clauses the contract takes from §1.14 are proved at the pin for every nonarchimedean local field: the Artin action on an n-th root is `TauCeti.normResidueSymbol_spec`, and the tame formula is `TauCeti.coe_normResidueSymbol_eq_fst_unitFiltrationZeroEquivProd_pow` (hypothesis: the residue characteristic does not divide n). Naming them would send an implementer of §10.14 straight to the statements.

## N02 — In the same contract F is a local field, while Layer 10 uses F for the global field k(X)

"a ramified quadratic extension F(√b) of local function fields" and "(u,b)_(F,2)" follow §1.14's notation, but in §§10.13–10.14 F=k(X) and H lies in I_F. Writing F_x for the completion at the branch place ("F_x(√a)/F_x", "(u,a)_(F_x,2)") would remove the clash.

## N03 — Untouched text: the README gives source locators as line numbers of a text extraction throughout

There are 558 locators of the form "line N", for example "line 7896 — A.3.4, p. 525" under §10.14. A reader holding the published paper cannot use the line number; nearly every one is followed by the theorem and page, so dropping "line N" loses nothing. This predates the change.

## Previous findings

- none: the previous review (of this same head) accepted with no finding. Its small correction and three format notes are unchanged and repeated above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract (line 9534): Art(u) acts on √b by (u,b)_(F,2); for v(b) odd this is the quadratic character of the residue of u | Tame formula with v(u)=0: u^(−v(b)(q−1)/2). 𝔽₅((t)), b=t, u=2, 4; 𝔽₃((t)), b=t, u=−1, 1+t | 2^(−2)=4^(−1)=4≡−1, (2/5)=−1; 4^(−2)=1, (4/5)=1; (−1)^(−1)=−1=(−1/3); residue of 1+t is 1, value 1 | holds | none |
| Same, negative control for "v(b) odd" | 𝔽₃((t)), u=−1, b=−t² (v=2) and b=t³ (v=3) | v=2: (−1)^(−2)=1, F(√−1) unramified, Legendre gives −1, so the formula would fail; v=3: (−1)^(−3)=−1, Legendre value | hypothesis needed and stated | none |
| Orientation and Frobenius normalisation at n=2 | (b,u) against (u,b); Art against Art⁻¹; 𝔽₅, u=2, b=t | skew symmetry gives (b,u)=(u,b)⁻¹=(u,b) in ±1; an order-two character is unchanged by inversion; all four read −1 | convention cannot change the value | none |
| "At a branch place the extension has this form with b=a" (chart t²=a of §10.9) | s²=t over 𝔽₃ at 0 and ∞ | at 0: a=t, v=1; at ∞: (s/t)²=1/t, a=1/t, v_∞=1; R reduced and X′ smooth force v_x(a)=1, odd | holds | none |
| §10.14 Check at the branch point 0, recomputed through §1.14 | 𝔽₃((t)), b=t, residues −1 and 1 | (−1,t)=−1 and (1,t)=1, the Check's values; norms c²−td² of units have residue c², a square, so −1 is not a norm | agrees | none |
| §1.14's hypotheses at n=2 in odd characteristic | char F=p odd | −1≠1 is a primitive square root of unity in F; residue characteristic p∤2, so the definition and the tame bullet both apply | holds | none |
| Proof route sentence "ClassicalArithmeticCompletion §1.14 at n=2 states this identification" | §1.14 bullets: Artin action on β, tame formula, n=2 norm criterion | (u,b)=1 iff u is a norm from F(√b) (n=2 bullet); tame bullet gives the residue character; together the sentence's claim | supported | none |
| Headline `rootChartComparison_injective_iff` / `_surjective_iff` (unchanged) | A=ℤ, n=2, f=2 | 2 a nonzerodivisor: injective; 2 not a unit: not surjective | consistent with the README | none |

- Downstream use: §10.14's clause that η on O_x^× is the residue quadratic character for x in R, 4 clauses: η as idele class character → FunctionFieldArithmetic §§0.1, 4.1–4.2, 4.5; local extension F_x(√a), v_x(a)=1 → §10.9; Artin action equals (u,a)_(F_x,2) → ClassicalArithmeticCompletion §1.14 (`TauCeti.normResidueSymbol_spec`); value equals Legendre symbol of the residue → §1.14 tame bullet.
- Merge base against head: 10 layers, none removed or retitled; no item, Check or Lean declaration removed. Removed text: the gap token in the *Needs:* line of §10.14, its contract sentence, and "Request the completion/Hensel/residue adapter there". The seven other gap contracts remain (lines 9496–9540). The design plan's gap list still carries the closed slug.
- Source locators checked: 1 (YZ19 A.3.4 and Proposition A.12, YZ19 lines 7880–7916: the character on F^×\𝔸^×/O^×_√R with values +1 split, −1 inert at ϖ_x⁻¹, as §10.14 states).
- Library declarations opened at the pin: `TauCeti/NumberTheory/LocalField/NormResidueSymbol/Basic.lean` (`normResidueSymbol`, `normResidueSymbol_spec`); `.../Tame.lean` (`coe_normResidueSymbol_of_mem_unitFiltration_zero`, `coe_normResidueSymbol_eq_fst_unitFiltrationZeroEquivProd_pow`); `.../Steinberg.lean` (`normResidueSymbol_swap`); `TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean` (`WithConv.algHom_inv_apply`).
- Cross-roadmap citations resolved: ClassicalArithmeticCompletion §1.14 (on `main`, unchanged by this pull request, does not cite this roadmap); FunctionFieldArithmetic §§0.1, 4.1, 4.2, 4.5 (headings present at this head). §10.14 is cited by §§10.17 and 10.22 and the Layer 6 guide for its statement only, which the change leaves alone.
- Automatic checks: all passed. Dependency check output: `depcheck: 34 roadmaps, 165 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line). Elaboration of `Suggested.lean` (unchanged): exit 0, three `declaration uses sorry` warnings (lines 89, 97, 107), nothing else.
- Seeded sample: none of the 15 targets (§§1.12, 2.3, 2.10, 3.13, 3.29, 3.50, 3.54, 3.58, 3.139, 3.143, 7.21, 7.24, 10.12, 10.16, 10.30) lies in changed or affected text; the README flags no locator as unverified.
- Title and description against the head: ClassicalArithmeticCompletion §1.14 is a section `main` already had, is cited by this roadmap for the first time, and does not cite it back; README only, no Lean file; all hold. The other open pull requests that change the tree conflict with this one in other folders only.
- Overlap check: read AlgebraicModuliForArithmeticGeometry, NeronModelsAndSemistableAbelianVarietiesPartII, StableReductionPartII; nothing shared. The norm-residue symbol is owned by ClassicalArithmeticCompletion §1.14, which this roadmap now cites; the change adds no object.

Source independence: changed passages only; 4 passages (proof-route sentence, *Needs:* line, Layer 10 dependency clause, new contract) compared with 2 sources (YZ19 A.3.4; ClassicalArithmeticCompletion §1.14's cited definition), none shared; largest share TV17, 239 of 558 locators; no layer added, removed or reordered, so contents not compared.

Research link: Layer 10 ends in the ramified geometric class field theory on the root Picard stack that Yun–Zhang 2019 (Appendix A, Proposition A.12) use for the higher Taylor-expansion formula; Layers 1–3 develop the infinite root stacks of Talpo–Vistoli 2017. Rests on the README overview and YZ19 A.3.4, which was read.

## Not verifiable

- none in the changed text.

## Source issues

- none

## For the human reviewers

- none
