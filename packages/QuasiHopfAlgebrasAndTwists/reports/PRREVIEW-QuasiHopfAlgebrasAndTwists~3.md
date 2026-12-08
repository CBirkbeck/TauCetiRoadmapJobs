# Review of QuasiHopfAlgebrasAndTwists (pull request #4748 at 601e7b3)

**Verdict:** accepted

**Summary.** Accepted: no finding. All four findings of the previous review are repaired (the mutual dependency with TensorFibreFunctorsAndReconstruction is gone, `Suggested.lean` exists and elaborates, the centre comparison of 4.2 now rests on Majid's Propositions 3.2–3.3, and the one-sided rigidity theorem behind the bijectivity of `S` is owned in 1.2 with its base change). Every displayed formula was recomputed, including both quasi-hexagons from the stated module associator and `c = τ∘R`, and the Lean axioms match the README term by term. There are three small corrections and four format notes, none blocking; two points are left to the human reviewers (an errata list that could not be located, and Kassel's book, which could not be read).

## C01 — `twistedAssociator_eq_one_iff` is cancellation of units and uses nothing about `Δ` or the quasi-bialgebra axioms

As an acceptance test it asks an implementer for nothing about bialgebra twists. With `Φ = 1` the definition reads `a⁻¹ b⁻¹ c d` with `a = 1⊗J`, `b = (id⊗Δ)(J)`, `c = (Δ⊗id)(J)`, `d = J⊗1`, and in any monoid `a⁻¹ b⁻¹ c d = 1 ⇔ b a = c d`. A trial proof from exactly that monoid statement, applied to `Units.map` of `includeRight` and of `map (AlgHom.id k H) q.comul`, closed the theorem with one `simpa [twistedAssociator, hΦ]`; `IsQuasiBialgebra q` is not even among its hypotheses.

If it is kept as a check that the Lean twist equation is the one of 2.2 (which it does pin: the order `(id⊗Δ)(J)(1⊗J)`, not `(1⊗J)(id⊗Δ)(J)`), its docstring could say so. If a statement with content is wanted from 2.2, the antipode one would serve: for an ordinary Hopf algebra and a twist satisfying the twist equation, `Q = Σ S(a_i) b_i` is a unit with inverse `Σ a'_i S(b'_i)`.

## C02 — FiniteTensorAndExactModuleCategories §0.1 is a supplier of 1.2 but has no entry under the supplier contracts, and the description's supplier sentence omits it

A reader of "Exact supplier contracts" does not learn that 1.2 depends on a roadmap that works over an algebraically closed field. The `*Needs:*` line of 1.2 (line 114) cites "FiniteTensorAndExactModuleCategories §0.1 for finite algebra models"; that section exists at that roadmap's open head (its Conventions fix `k` algebraically closed, which fits the use after base change). The five `### From …` subsections do not mention it, and the description's "Suppliers: Mathlib and Tau Ceti; HopfBraidingAndDoubles; InductionRestriction; PivotalSpherical and PresentationsOfMonoidalCategories; NonsymmetricTannakaReconstruction" leaves it out, although the generated dependency list below it has it.

Add a subsection, for example "From FiniteTensorAndExactModuleCategories: §0.1 supplies the finite algebra model and projective covers of a finite category over an algebraically closed field, used in 1.2 only after extension of scalars to the algebraic closure", and add the name to the description's sentence.

## C03 — "Quasi-R-matrix" is the literature's name, and QuantumGroupsAtRootsOfUnity's, for a different object

A reader arriving from quantum groups will take Layer 3 to be about Lusztig's `Θ`. QuantumGroupsAtRootsOfUnity (open, Layer 2 "quasi-R-matrix, braiding and twist", §2.1 "The quasi-R-matrix `Θ`") uses the term in Lusztig's sense, and the Scope paragraph here sends generic quantum-group braidings to that very roadmap. The object of 3.1 is the universal R-matrix of a quasitriangular quasi-bialgebra (Drinfeld's term; the Summary already says "quasitriangular quasi-Hopf algebras").

One sentence where 3.1 defines the term would do: that it means the R-matrix of a quasitriangular quasi-bialgebra and is unrelated to Lusztig's quasi-R-matrix `Θ` of QuantumGroupsAtRootsOfUnity §2.1. Renaming it "R-matrix of a quasi-bialgebra" would also work.

## N01 — The `*Needs:*` lines of 3.1 and 4.1 omit suppliers their statements use: 3.1 recovers HopfBraidingAndDoubles Layer 1 at `Φ = 1` and reuses its §1.2 recovery of `R`; 4.1 identifies modules with PivotalSpherical 8.1 `Vec_G^ω` and uses its equivalence for cohomologous cocycles.

## N02 — Process wording: the README's authorship paragraph ("author-side source/interface repairs"), "the fibre roadmap" in 4.2 (name it: TensorFibreFunctorsAndReconstruction §2.3), and in the Lean module docstring "OD elaboration evidence is recorded separately".

## N03 — The six Lean names (`QuasiData`, `IsQuasiBialgebra`, `IsNormalizedTwist`, `twistedAssociator`, `normalized_twist`, `twistedAssociator_eq_one_iff`) appear nowhere in the README, so 0.1, 2.1 and 2.2 cannot be matched to their formal statements; and the module docstring would be clearer if it named the two Summary headlines it does not state (`Rep(Hᴶ) ≃ Rep(H)` lacks the module category of a quasi-bialgebra; `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)` lacks `VecTwisted` and `D^ω(G)`).

## N04 — [DPR] is listed under References but cited by no section.

## Questions for the author

- The References cite "the authors' corrections dated November 8, 2026" for [EGNO], and 4.1 relies on them ("with its corrected `α`"). Where is that list? The page of the author from which the book was read links only a general errata file for papers, with no date. The corrected `α` itself is right by computation (see the table), so nothing depends on the answer except the citation.

## Earlier findings

- R01 (mutual supply with TensorFibreFunctorsAndReconstruction): repaired. 4.2 now reads "Construct `D^ω(G)` directly as the function/group cocycle crossed presentation of [GM] §2 with `N=1`"; that roadmap's §2.3 consumes §4.2 as "a comparison, not the existence proof"; the dependency check reports no cycle.
- R02 (no `Suggested.lean`): repaired. The file states the structure, the normalized twist, `Φᴶ` and two theorems, and elaborates with `sorry` as the only warning.
- R03 (no source for the centre equivalence): repaired. 4.2 cites "[Majid] §2, Proposition 3.2 and Proposition 3.3" and says "[EGNO] Example 8.5.4 treats only the untwisted double".
- R04 (unowned duality input for bijectivity of `S`): repaired. 1.2: "Own the required one-sided-rigidity theorem here … Over an arbitrary field use algebraic closure, finite-dimensional scalar extension of the quasi-antipode data, and descent of the nonzero determinant of `S`."
- C01 repaired ("After this substitution its normalization is `α=1`, `β=Σ_g ω(g,g⁻¹,g)⁻¹p_g`"); C02 repaired ("of 2.1–2.2 and the braided twist of 3.2"); C03 repaired ("It is a conclusion of 2.3, not a prerequisite of the algebraic 2.2 cocycle criterion"); C04 repaired except for the omission in C02 above. N01–N03 repaired (the Summary states two theorems; the cocycle pair is `(σ,τ)`; the `C₃` example is there).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 0.1 axioms; Lean `IsQuasiBialgebra` | each conjunct against [EGNO] (5.21)–(5.24); carrier of each factor of the pentagon | all five factors land in `H⊗(H⊗(H⊗H))`; pentagon on `k^G_ω`: `ω(g,h,lm)ω(gh,l,m)=ω(h,l,m)ω(g,hl,m)ω(g,h,l)` | README = Lean = source |
| 0.2 module category | `Φ=1`; zero ring | associator identity; `H=0` admits no counit to a field, so no data | ok |
| 1.1 change by unit `t` | `S'=tSt⁻¹, α'=tα, β'=βt⁻¹` in (5.27) | `S'(h₁)α'h₂ = tε(h)α`; `h₁β'S'(h₂)=ε(h)βt⁻¹` | ok; [EGNO] (5.29) |
| 1.2 duals, bijectivity route | zigzag; `S(h)=0` | zigzag `=Φ¹βS(Φ²)αΦ³=1`; `S(h)=0` ⇒ `h` kills every `V*`, dual essentially surjective ⇒ `h=0` | ok; Prop. 4.2.10 states it |
| 2.1 `Δᴶ`, `Φᴶ`; Lean `twistedAssociator`, `normalized_twist` | conjugate (5.21); counit axioms; `(id⊗ε⊗id)(Φᴶ)` | `(id⊗Δᴶ)Δᴶ=Φᴶ(Δᴶ⊗id)Δᴶ(Φᴶ)⁻¹`; `(id⊗ε⊗id)(Φᴶ)=J⁻¹J=1` using both normalizations | true; not closed by `simp`, `rfl` or the untwisted witness |
| 2.1 tensor comparison | `m=J⁻¹·` | `J⁻¹Δ(h)=Δᴶ(h)J⁻¹` | ok |
| 2.2 twist equation; Lean iff | `Φ=1`; `α=β=1` | `a⁻¹b⁻¹cd=1 ⇔ ba=cd`; `αᴶ=Q`, `βᴶ=Q⁻¹`, change by `t=Q⁻¹` gives `Q⁻¹SQ,1,1` | true; C01 |
| 2.2 gauge equivalence | counit of `J₂` | `(ε⊗id)(J₂)=ε(t)⁻¹`, so `ε(t)=1` needed and stated | ok |
| 2.3 convolution twist of `kG` | grouplikes | `σ(g,h)·gh·σ⁻¹(g,h)=gh`; agrees with the supplier's product formula | ok |
| 3.1 first quasi-hexagon | `a=Φ·`, `c=τ∘R`, leg rule of 3.1 | `Φ₂₃₁(id⊗Δ)(R)Φ = R₁₃Φ₂₁₃R₁₂` after moving `τ₂₃τ₁₂=τ_{1,23}` left | equals README |
| 3.1 second quasi-hexagon | same | `Φ₃₁₂⁻¹(Δ⊗id)(R)Φ⁻¹ = R₁₃Φ₁₃₂⁻¹R₂₃` | equals README; `Φ=1`: `R₁₃R₂₃` |
| 3.2 `Rᴶ` | almost-cocommutativity | `(Δᴶ)ᵒᵖ=(J₂₁⁻¹RJ)Δᴶ(J₂₁⁻¹RJ)⁻¹` | ok |
| 4.1 antipode data | both (5.28); cocycle at `(g,g⁻¹,g,g⁻¹)` | `α_g=ω(g,g⁻¹,g)⁻¹`; `ω(g,g⁻¹,g)ω(g⁻¹,g,g⁻¹)=1` | ok; source prints uninverted |
| 4.1 cohomologous cocycles | `J=Σψ(g,h)p_g⊗p_h` | `Φᴶ(g,h,l)=ω(g,h,l)ψ(gh,l)ψ(g,h)/(ψ(h,l)ψ(g,hl))` | ok |
| 4.2 [GM] dictionary | coproduct coefficient `γ_x`; `t` | `dγ_x(a,b,c)=ω(aˣ,bˣ,cˣ)/ω(a,b,c)`, so `Φ=ω⁻¹` in README's convention; `t·1=α` of 4.1, `βt⁻¹=1` | ok |
| 4.2 centre equivalence, `dim=|G|²` | [Majid] Prop. 3.2, 3.3; `G=1`; `ω=1` | objects: graded spaces with cocycle action; algebra on `kG⊗k(G)`; general field; `G=1`: `k`; `ω=1`: `D(G)` | supported |
| Worked examples | `C₂`; `C₃` | `H³(C₂,k×)=μ₂(k)`, `α_g=−1`; `ω(1,2,1)=ζ`, `α₁=ζ⁻¹` | ok |

- Downstream use: finite quasi-Hopf reconstruction (TensorFibreFunctorsAndReconstruction §§2.1–2.2), 5 clauses: quasi-bialgebra → 0.1 and `IsQuasiBialgebra`; quasi-antipode and its change by a unit → 1.1; rigid finite modules → 1.2; bijective `S` in finite dimension → 1.2 (owned there); twist equivalence with orientation → 2.1 and `normalized_twist`.
- Downstream use: `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)` braided (Summary; consumed by TensorFibreFunctorsAndReconstruction §2.3), 6 clauses: finite `G`, normalized `ω` → 4.1; `Vec_G^ω` → PivotalSpherical 8.1; centre → Mathlib `CategoryTheory.Center`; `D^ω(G)` → 4.2; R-matrix and braiding → 3.1; half-braiding direction → HopfBraidingAndDoubles §3.1.
- Source locators checked against the text: 12 in EGNO (EGNO lines 3689, 5725–5728, 5733, 5754–5760, 5808–5830, 5853, 5856, 5873, 5915–5943, 10004, 10268), 1 in GM (line 83 ff.), 3 in Majid (lines 106, 208, 231).
- Library declarations opened at the pin: `Algebra.TensorProduct.assoc` (Mathlib/RingTheory/TensorProduct/Maps.lean), `CategoryTheory.HalfBraiding` (Mathlib/CategoryTheory/Monoidal/Center.lean), `TauCeti.FiniteHopfModuleCat` (TauCeti/Algebra/Category/FiniteHopfModuleCat); no quasi-bialgebra, twist or `VecTwisted` in either library.
- Cross-roadmap citations resolved: 9 (HopfBraidingAndDoubles Layer 1, §1.2, §§3.1–3.2; InductionRestriction Layer 7; PivotalSpherical 8.1; PresentationsOfMonoidalCategories; NonsymmetricTannakaReconstruction §4.2 with its product formula; FiniteTensorAndExactModuleCategories §0.1; TensorFibreFunctorsAndReconstruction §2.3 as consumer).
- Automatic checks: all passed; nothing changed outside the folder. Dependency check: `depcheck: 49 roadmaps, 188 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (two). Elaborated types of the six declarations compared with the README: no binder lost, nothing changed.
- One-tactic probe: `twistedAssociator_eq_one_iff` closes from a monoid cancellation lemma (C01); `normalized_twist` does not close.

Overlap check: read HopfBraidingAndDoubles, TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories, PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity; nothing shared: ordinary R-matrices and `D(H)` are owned by HopfBraidingAndDoubles and compared here at `Φ=1`, `ω=1`; `Vec_G^ω` by PivotalSpherical; quasi-fibre reconstruction by TensorFibreFunctorsAndReconstruction; quasi-bialgebras, twists and `D^ω(G)` here, and no other roadmap states them.

Source independence: 11 passages compared with 3 sources (EGNO, GM, Majid), none shared beyond formulas the mathematics fixes; largest share EGNO, 13 of 29 locators; contents compared with EGNO §§5.12–5.14: independent (twisting, which the source spreads over three sections, is one layer; reconstruction is excluded; the order 0 → 1 → 2 is forced by the `*Needs:*` lines of 1.1 and 2.1). Kassel (8 locators) could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik 2015 §§5.12–5.14; the twisted double of Dijkgraaf–Pasquier–Roche 1990, Majid (arXiv 1997) and Goff–Mason (arXiv 2009); used by finite quasi-Hopf reconstruction (EGNO Theorem 5.13.7). Rests on the README's sources and the texts read.

## Not verifiable

- [Kassel] Chapter XV (§§XV.1–XV.5, Propositions XV.1.2 and XV.2.2, pp. 371–372, and `F = J⁻¹`): no legal copy; the formulas attributed to it were checked by computation only.
- The [EGNO] corrections "dated November 8, 2026": not located.
- [DPR]: not read; no section cites it.

## Source issues

- **Error** in EGNO at Example 5.13.6, printed page 114: the source says the element α has coefficient ω(g,g⁻¹,g) at p_g, with β = 1; it should be ω(g,g⁻¹,g)⁻¹, as the first identity of (5.28) forces; affects a stated result.
- **Misprint** in Majid at the proof of Proposition 3.3, printed page 8: the source says the category is that of Proposition 4.1, which does not exist; it should be Proposition 3.2; affects nothing.
- **Misprint** in Majid at equation (1), printed page 2: the source says the counit axiom twice in the form with the counit on the right; it should give one with the counit on the left; affects nothing.

## For the human reviewers

- Licence: the README relies on an [EGNO] corrections list "dated November 8, 2026" (README References and 4.1) that could not be located; the book was read from an author's page (author's final version).
- Not tested: [Kassel] Chapter XV, second in locators (8 of 29) and the only source of Layer 3, could not be read; wording and arrangement were not compared with it.
- Scope: the README carries an authorship paragraph naming a drafting assistant and a GitHub handle (README lines 25–29); whether roadmap text carries such a paragraph is a project decision.
