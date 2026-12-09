# Review of FunctionFieldArithmeticPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `b1afaa5`. The change closes the declared gap for the residue quadratic character in §10.14 by citing ClassicalArithmeticCompletion §1.14 at n=2. That section is on `main`, applies in positive characteristic, and its tame formula gives exactly the clause §10.14 needs when the unit is u and v(b) is odd; the pinned Tau Ceti already proves it for every nonarchimedean local field. Accepted with no finding: one small correction and three format notes, none blocking; two of the four concern untouched text and belong in a separate pull request. Nothing is left for a human to decide.

## C01 — Untouched text: README §3.157, line 5941, names `TauCeti.AlgHom.convInv_apply`, which the pinned Tau Ceti does not declare

An implementer who looks for the pointwise formula for the convolution inverse under this name finds nothing: the string `convInv_apply` occurs nowhere in the pinned Mathlib or Tau Ceti, and `#check @TauCeti.AlgHom.convInv_apply` fails with an unknown identifier. The pinned statement is `WithConv.algHom_inv_apply` (`f⁻¹ h = f (S h)`, with S the antipode) in `TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean`, beside the group instance `AlgHom.convGroupOfSemiring`. Replace the name in the *Needs:* line of §3.157. The text predates this change, so the fix belongs in a separate pull request.

## N01 — The new contract with ClassicalArithmeticCompletion (line 9534) could name the pinned declarations that already prove what it consumes

The pinned Tau Ceti already proves the two clauses the contract takes from §1.14, for every nonarchimedean local field, including characteristic p. The Artin action on an n-th root is `TauCeti.normResidueSymbol_spec`. The tame formula is `TauCeti.coe_normResidueSymbol_eq_fst_unitFiltrationZeroEquivProd_pow`, or `TauCeti.coe_normResidueSymbol_of_mem_unitFiltration_zero` with `TauCeti.normResidueSymbol_swap`. Naming them would send an implementer of §10.14 straight to the statements.

## N02 — In the same contract, F names a local field, while Layer 10 uses F for the global field k(X)

"a ramified quadratic extension F(√b) of local function fields" and "(u,b)_(F,2)" follow §1.14's notation. In §§10.13–10.14, however, F=k(X), and the next sentence ("At a branch place the extension has this form") means the completion. Writing F_x for the completion at x, as in "F_x(√a)/F_x", would remove the clash.

## N03 — Untouched text: the README cites sources by line numbers of a private text extraction throughout

The README has 558 locators of the form "line N", for example "line 7896 — A.3.4, p. 525" under §10.14. A reader holding the published paper cannot use these numbers. Nearly every one also gives the theorem and page, so dropping "line N" loses nothing. This also predates the change.

## Previous findings

- none: the previous review (r5) accepted with no finding.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract (line 9534): Art(u)√b=(u,b)_(F,2)·√b, and with v(b) odd the tame formula gives the residue quadratic character | 𝔽₅((t)), b=t, u=2 and u=4; 𝔽₃((t)), b=t, u=−1 and u=1+t | (2,t)≡2^(−2)=4≡−1 and (2/5)=−1; (4,t)≡4^(−2)≡1 and (4/5)=1; (−1,t)=−1=(−1/3); (1+t,t)=1, and 1+t is a square by Hensel | holds | none |
| Same, negative control: the hypothesis that v(b) is odd | 𝔽₃((t)), b=−t² (v=2) and b=t³ (v=3), u=−1 | v=2: u^(−2)=1, so units act trivially (F(√−1) is unramified), whereas the Legendre symbol gives −1; v=3: (−1)^(−3)=−1, the Legendre value | hypothesis needed and stated | none |
| Orientation and normalisation at n=2 | skew symmetry; Art against Art⁻¹ (geometric normalisation); 𝔽₅, u=2, b=t | (b,u)=(u,b)⁻¹=(u,b) in ±1; an order-2 character takes the same values under Art and Art⁻¹; all four conventions give −1 | conventions do not affect the result | none |
| "At a branch place the extension has this form with b=a" (§10.9 chart t²=a) | s²=t over 𝔽₃ at 0 and at ∞ | at 0, a=t with v=1; at ∞, (s/t)²=1/t, so a=1/t with v_∞=1; R reduced and X′ smooth force v_x(a)=1 | holds | none |
| §10.14 Check at the branch point 0, recomputed through §1.14 | 𝔽₃((t)), b=t, residue of u equal to −1 or 1 | (−1,t)=(−1)^(−1·1)=−1 and (1,t)=1, matching the Check's −1 and +1; the norm c²−td² has square residue, so −1 is not a norm | agrees | none |
| §1.14 hypotheses at n=2 in odd characteristic | char F=p odd; residue characteristic p and n=2 | −1 is a primitive square root of unity and p∤2, so both §1.14 and its tame bullet apply; ClassFieldTheory Layer 6 covers every nonarchimedean local field | holds | none |
| One Artin map on both sides | FunctionFieldArithmetic §4.2 against the pinned `TauCeti.normResidueSymbol` | both use `TauCeti.ClassFieldTheory.artinMap K`; on a quadratic L/F any two surjections Fˣ→Gal(L/F) with kernel N(Lˣ) coincide | consistent | none |
| Headline `rootChartComparison_injective_iff` / `_surjective_iff` (unchanged) | A=ℤ, n=2, f=2 | 2 is a nonzerodivisor, so injective; 2 is not a unit, so not surjective; this matches the README overview | holds | none |

- Downstream use: §10.14's statement that η restricted to O_xˣ is the residue quadratic character for x∈R, 4 clauses: η as an idele class character → FunctionFieldArithmetic §§0.1, 4.2 (`TauCeti.ClassFieldTheory.artinMap`); local extension F_x(√a) with v_x(a)=1 → §10.9 and FunctionFieldArithmetic §§2–4; Artin action as (u,a)_(F_x,2) → ClassicalArithmeticCompletion §1.14 (`TauCeti.normResidueSymbol_spec`); value = Legendre symbol of the residue → §1.14 tame bullet (`TauCeti.coe_normResidueSymbol_eq_fst_unitFiltrationZeroEquivProd_pow`).
- Merge base against head: 10 layers at b1afaa5, none removed or retitled; no item or Check removed. The only text removed is the gap token, its contract and the sentence "Request the completion/Hensel/residue adapter there". The seven other declared gaps are still declared at lines 9496–9540. The design plan still lists the closed slug, so whoever maintains it should drop it.
- Sources: YZ19 A.3.4 and Proposition A.12, p. 525 (YZ19 line 7880–7916), supports η: Fˣ\𝔸ˣ/O^×_√R→{±1} with the split and inert values as §10.14 states them. Milne CFT III.4, Theorem 4.4 (MILNE-CFT line 5111), was read for wording only.
- Library declarations opened at the pin: `TauCeti/NumberTheory/LocalField/NormResidueSymbol/Basic.lean` (`normResidueSymbol` l.115, `normResidueSymbol_spec` l.133); `.../Tame.lean` (l.162, l.261, hypotheses `IsNonarchimedeanLocalField K`, `HasEnoughRootsOfUnity K n` and residue characteristic ∤ n); `.../Steinberg.lean` (`normResidueSymbol_swap` l.166); `TauCeti/NumberTheory/ClassFieldTheory/Local/Quadratic.lean` l.57 and l.87; `TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean` l.108, l.119 and l.129.
- Cross-roadmap citations resolved: ClassicalArithmeticCompletion §1.14 (main, line 428; it does not cite this roadmap); ClassFieldTheory Layers 6–7 (main, lines 759 and 813); FunctionFieldArithmetic §§0.1, 4.2 and 4.5 (at this head, lines 121, 889 and 1143); this roadmap's §10.9. The roadmaps that cite §10.14 (lines 9192 and 9273) use only its statement, which the change leaves alone.
- Automatic checks at 55cb48f: all passed. Dependency check: `depcheck: 34 roadmaps, 165 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line; ClassicalArithmeticCompletion is on `main`. Elaboration of `Suggested.lean` (unchanged): exit 0, with three `declaration uses sorry` warnings at lines 89, 97 and 107 and nothing else.
- Seeded sample: none of the 15 targets (§§1.20, 1.30, 1.73, 1.86, 3.17, 3.35, 3.42, 3.54, 3.55, 3.105, 3.158, 3.162, 3.180, 3.181, 10.8) lies in changed or affected text; no locator in the README is flagged as unverified.
- Title and description: the statements that ClassicalArithmeticCompletion §1.14 was already on `main`, is cited by this roadmap for the first time, does not cite it back, and that every cited roadmap is on `main` and no Lean file changed all hold at this head. Seven open tree-wide pull requests change this README only at line 6671, which this pull request does not touch, so no conflict in this folder.
- Overlap check: read AlgebraicModuliForArithmeticGeometry, NeronModelsAndSemistableAbelianVarietiesPartII and StableReductionPartII (scope and ownership); none mentions a norm-residue symbol or quadratic residue character. The symbol's owner is ClassicalArithmeticCompletion §1.14 on `main`, which this roadmap cites. The change adds no object, so nothing is shared.

Source independence: changed passages only; 4 passages (the proof-route sentence, the *Needs:* line, the Layer 10 dependency clause, the new contract) compared with 2 sources (YZ19 A.3.4, Milne CFT III.4); none shared, longest common run 3 words; largest share TV17, 239 of 558 locators; no layer added, removed or reordered, so contents not compared again.

Research link: Layer 10's end theorem is the ramified geometric class field theory on the root Picard stack that Yun–Zhang 2019 (Appendix A, Proposition A.12) use for their higher Taylor-expansion formula. Layers 1–3 develop the infinite root stacks of Talpo–Vistoli 2017. This rests on the README overview and the sources, and on YZ19 A.3.4, which was read.

## Not verifiable

- none in the changed text.

## Source issues

- none

## For the human reviewers

- none
