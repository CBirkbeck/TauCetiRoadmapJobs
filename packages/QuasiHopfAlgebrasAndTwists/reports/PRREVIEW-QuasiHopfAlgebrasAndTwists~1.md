# Review of QuasiHopfAlgebrasAndTwists (pull request #4748 at f659edf)

**Verdict:** needs changes

**Summary.** Changes are needed. The algebra itself checks out: every displayed formula (quasi-coassociativity, pentagon, twist, twisted antipode, change of antipode, quasi-hexagons, `Rᴶ`, the `k^G_ω` data) was recomputed and is consistent with the stated module associator. Four findings block: the roadmap and TensorFibreFunctorsAndReconstruction supply each other, there is no `Suggested.lean` although the first headlines are statable, the braided equivalence `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)` is cited to sources that do not state it, and the bijectivity of `S` in finite dimension rests on a duality result no supplier provides. There are four small corrections and three format notes; two points are left to the human reviewers (an errata list that could not be located, and one source that could not be read).

## R01 (P1) — Section 4.2 builds `D^ω(G)` through TensorFibreFunctorsAndReconstruction, which itself needs Layers 0–2 of this roadmap, so the two roadmaps supply each other

No merge order exists while both citations stand: whichever lands first cites a roadmap that is not there. Section 4.2 (lines 193–195 and 280–285) says "use TensorFibreFunctorsAndReconstruction to construct `D^ω(G)`", and that roadmap's §2.1 has "*Needs:* Layers 0–1 and that roadmap's Layers 0–1", §2.2 identifies its changes of comparison with "the normalized twists of QuasiHopfAlgebrasAndTwists", and it has a contract "From QuasiHopfAlgebrasAndTwists: Layers 0–2". The dependency check reports:

    CYCLE through open pull requests: QuasiHopfAlgebrasAndTwists (#4748) cites TensorFibreFunctorsAndReconstruction; TensorFibreFunctorsAndReconstruction (#4749) cites QuasiHopfAlgebrasAndTwists (no merge order exists while all of these stand)

That is the only problem it reports among the 47 roadmaps and 201 supplier citations it read. The rule is that suppliers come before consumers in the merge order, so two roadmaps that cite each other cannot both be placed.

There is a second cost: that supplier, and TensorMoritaAndCentres, work over an algebraically closed field, while this README works over any field, so the reconstructed `D^ω(G)` would exist only over closed `k`.

The smallest change keeps everything 4.2 already describes except the route. Define `D^ω(G)` by the crossed presentation the section already gives (it needs only 4.1 and Layers 0–3, over any field), prove the quasi-Hopf and quasi-R-matrix identities on it, and prove the braided equivalence with the centre directly from the description of a half-braiding on a `G`-graded space. Hand the sentence "the quasi-Hopf algebra reconstructed from the centre's quasi-fibre functor is isomorphic to this one up to twist" to TensorFibreFunctorsAndReconstruction as an example of its §2.2, and drop that roadmap from the Summary's supplier clause, from the `*Needs:*` of 4.2 and from the supplier contracts.

## R02 (P2) — The folder has no `Suggested.lean`, although the roadmap's first headline statements can be written against the pinned Mathlib

Without it nothing fixes what "quasi-bialgebra" means in Lean: whether `Φ` lives in `H ⊗ (H ⊗ H)` or `(H ⊗ H) ⊗ H`, where the reassociation sits, on which side `Φ⁻¹` multiplies. These are exactly the choices the Conventions section says must not be left to leg notation. The carriers exist at the pin: a structure with `comul : H →ₐ[k] H ⊗[k] H`, `counit : H →ₐ[k] k`, `Φ : (H ⊗[k] (H ⊗[k] H))ˣ` and the field

    quasi_coassoc : ∀ h, map (AlgHom.id k H) comul (comul h)
      = Φ * (Algebra.TensorProduct.assoc k k k H H H) (map comul (AlgHom.id k H) (comul h)) * ↑Φ⁻¹

elaborates under `import Mathlib` with `[Field k] [Ring H] [Algebra k H]` and no further instance. Neither Mathlib nor Tau Ceti at the pins has a quasi-bialgebra, a Drinfeld twist or a quasi-R-matrix, so nothing is duplicated.

Add the file: the quasi-bialgebra structure with real fields, the notion of normalized twist, and as sorried theorems at least "the twisted data of 2.1 satisfy the quasi-bialgebra axioms" and "a twist of an ordinary bialgebra has `Φᴶ = 1` iff the twist equation of 2.2 holds". Its module docstring should name the headlines that are not statable and what each lacks: the statements of 4.1 and 4.2 need `Vec_G^ω`, which the pinned Tau Ceti does not have (PivotalSpherical 8.1 plans it as `VecTwisted`), and a finite centre.

## R03 (P2) — None of the three sources given for 4.2 states the braided equivalence `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)`

This is the section's main theorem and an implementer has nowhere to read its proof. [EGNO] Example 8.5.4 describes the centre of the untwisted `Vec_G` as equivariant graded spaces and gives `FPdim = |G|²`; it contains no 3-cocycle and no quasi-Hopf algebra. [GM] §2 defines the multiplication, coproduct, associator and antipode of `D^ω(G, N)` and proves morphism properties; it says nothing of the centre. [DPR] introduces the algebra, not the centre comparison.

A source that does contain it, read for this review: S. Majid, *Quantum double for quasi-Hopf algebras*, arXiv:q-alg/9701002, §2 (the double of a quasi-Hopf algebra is built so that its modules are the centre of the module category, as braided monoidal categories) and Proposition 3.3 (for `k^G` with a 3-cocycle it is the Dijkgraaf–Pasquier–Roche algebra). Cite it for the equivalence, with its cocycle convention compared to 4.1 as is already done for [GM], and keep Example 8.5.4 for the comparison at `ω = 1` only.

## R04 (P2) — The route to "a finite-dimensional quasi-bialgebra with a quasi-antipode has bijective `S`" uses a duality theorem that no cited supplier states, and it is stated over a field the route does not cover

Section 1.2 (lines 95–99) proves bijectivity "by the finite-category duality argument", needs "FiniteTensorAndExactModuleCategories Layer 0" and cites "the finite duality results of §4.2". The result used is [EGNO] Proposition 4.2.10 (a finite ring category with left duals also has right duals), as Remark 5.13.3 says. FiniteTensorAndExactModuleCategories does not state it: its conventions define a finite tensor category as already rigid, and its §0.2 derives exactness "from rigid adjunctions". It also assumes `k` algebraically closed, as [EGNO] does in the proof of 4.2.10 (through Frobenius–Perron dimensions), whereas this README works over an arbitrary field. So the input is unowned, and for non-closed `k` the route does not reach the statement, which is nevertheless true.

Either state the missing theorem as a target (here, or as an addition to that supplier's §0.2) with its hypotheses, and add the two steps the route needs: base change (`S` is bijective iff `S ⊗ k̄` is, and `H ⊗ k̄` is again a quasi-bialgebra with quasi-antipode) and the passage from right duals of `Rep_fd(H)` to bijectivity of `S`; or replace the route by a direct algebraic proof with its own locator.

## C01 — In 4.2, "Its quasi-antipode normalization has α=1 and β=Σ_g ω(g,g⁻¹,g)⁻¹p_g" is not what [GM] prints

[GM] §2 has `Φ = Σ ω(g,h,k)⁻¹ …`, `α = 1`, `β = Σ ω(g,g⁻¹,g)` in its own parameter. The README's formula is the result after the substitution `ω ↦ ω⁻¹` announced in the previous sentence (it is then correct: with `Φ = ω`, `α = 1`, identity (5.28) forces `β_g = ω(g,g⁻¹,g)⁻¹`). Say "after this substitution its normalization reads …", so that a reader comparing with the paper does not see a sign error.

## C02 — The last worked example points to "the ordinary antipode and R-matrix formulas of Layer 2", but Layer 2 has no R-matrix formula

The antipode formula `Sᴶ = Q⁻¹SQ` is in 2.2; the R-matrix formula `Rᴶ = (J₂₁)⁻¹RJ` is in 3.2. Write "of 2.2 and 3.2".

## C03 — Section 2.2 consumes "the classification of fibre functors obtained from these twists" from NonsymmetricTannakaReconstruction, which states the dual result

That roadmap's §4.2 classifies monoidal structures on the forgetful functor of finite comodules by convolution 2-cocycles up to gauge, for finite-dimensional `H`. For tensor twists `J ∈ H ⊗ H` on modules this is [EGNO] Proposition 5.14.4 and is reached only through the finite-dual dictionary of 2.3, which comes after 2.2. Say that the classification is for finite-dimensional `H` and is obtained from that supplier through 2.3.

## C04 — The pull request's description lists corrections and dependencies that belong to its companion pull requests, and omits this folder's suppliers

"Corrections include … projective-weighted FP dimension, nondegenerate separable-Frobenius bases, pointed conjugation cochains, both TY module branches, and coherent product-dependent O4/PW data" names nothing in this folder. A reader needs instead: that the pull request adds a new roadmap with a README and a topic file and no Lean file; and its suppliers, which are HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres and TensorFibreFunctorsAndReconstruction (all still open pull requests, the last one mutually dependent, see R01), with InductionRestriction, PivotalSpherical and PresentationsOfMonoidalCategories on main.

## N01 — The Summary names topics but states no theorem with its hypotheses; two that the layers do make: for finite `G` and a normalized `ω ∈ Z³(G, k×)`, `dim D^ω(G) = |G|²` and `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)` as braided categories; a normalized twist `J` gives a monoidal equivalence `Rep(Hᴶ) ≃ Rep(H)` that is the identity on underlying modules.

## N02 — In the third worked example `(α,β) ↦ αβ` denotes two scalar 2-cocycles, while `α`, `β` are the quasi-antipode elements everywhere else; other letters would avoid the clash.

## N03 — The `C₂` example (`ω(g,g,g) = −1` gives `α_g = −1`) would serve as a Check under 4.1: it separates `ω(g,g⁻¹,g)⁻¹` from the uninverted scalar only for a group with an element where `ω(g,g⁻¹,g)² ≠ 1`, so a `C₃` value would be the sharper test of the corrected `α`.

## Questions for the author

- The References cite "the authors' corrections dated November 8, 2026" and 4.1 and 4.2 lean on them ("with its corrected `α`", "Example 8.5.4 with its corrections"). Where is that list, and which correction to Example 8.5.4 is meant? I could not locate it, so I checked 4.1's `α` by computation instead (it is right) and could not check the second.
- In 3.1 the placement convention for `Φ₂₃₁`, `Φ₃₁₂` is delegated to [Kassel] Proposition XV.2.2. With `Φ₃₁₂` meaning "first tensor factor in leg 3, second in leg 1, third in leg 2" the second hexagon is exactly what `τ∘R` and the module associator of the Conventions require (I derived it). Is that Kassel's reading? I could not read the book.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 0.1 quasi-coassociativity, pentagon, module associator `Φ·` | action of `h` before/after `a = Φ·`; `H = k^G_ω` on `(g,h,l,m)` | `Φ(Δ⊗id)Δ(h) = (id⊗Δ)Δ(h)Φ`; pentagon reads `ω(g,h,lm)ω(gh,l,m) = ω(h,l,m)ω(g,hl,m)ω(g,h,l)` | agrees with [EGNO] (5.21)–(5.25) |
| 0.2 module category | `Φ = 1` | associator identity; unitors identity by counit axiom | ok |
| 1.1 change of quasi-antipode by `t` | all four identities | `S'(h₁)α'h₂ = tε(h)α`; `h₁β'S'(h₂) = ε(h)βt⁻¹`; both (5.28) words give `1` and `t·1·t⁻¹` | ok; [EGNO] Ex. 5.13.4 |
| 1.2 duals | ev, coev, zigzag | `f(S(h₁)αh₂v) = ε(h)f(αv)`; `h₁βS(h₂) = ε(h)β`; zigzag `= Φ¹βS(Φ²)αΦ³ = 1` | ok |
| 1.2 bijectivity of `S` | route inputs | needs [EGNO] Prop. 4.2.10; supplier assumes rigid and closed `k` | R04 |
| 2.1 `Δᴶ`, `Φᴶ` | conjugate (5.21) by twist | `(id⊗Δᴶ)Δᴶ = Φᴶ(Δᴶ⊗id)Δᴶ(Φᴶ)⁻¹` with the stated `Φᴶ`; Kassel `F = J⁻¹` gives same | ok |
| 2.1 `αᴶ`, `βᴶ` | (5.27) for `Δᴶ` | `S(a'_i)αᴶb'_i = α` via `JJ⁻¹ = 1`; `a_jβᴶS(b_j) = β` | ok |
| 2.1 tensor comparison `J⁻¹·` | module-map and associativity axiom | `J⁻¹Δ(h) = Δᴶ(h)J⁻¹`; both sides equal `(1⊗J)⁻¹(id⊗Δ)(J)⁻¹Φ` | ok |
| 2.2 twist equation, `Q` | `Φ = 1` | `Φᴶ = 1 ⇔ (id⊗Δ)(J)(1⊗J) = (Δ⊗id)(J)(J⊗1)`; (5.28) gives `βᴶαᴶ = 1 = αᴶβᴶ`; `t = Q⁻¹` gives `Q⁻¹SQ, 1, 1` | ok |
| 2.2 gauge equivalence | twist equation and normalization for `J₂` | twist equation preserved; `(ε⊗id)(J₂) = ε(t)⁻¹`, so `ε(t) = 1` is needed | ok, hypothesis present |
| 2.3 cocycle twist of `kG` | grouplikes | `σ(g,h)·gh·σ⁻¹(g,h) = gh`; twisted group algebra `u_gu_h = α(g,h)u_gh` differs | ok |
| 3.1 second quasi-hexagon | derive from categorical hexagon with `c = τ∘R`, `a = Φ·` | `Φτ₁₂R₁₂Φ⁻¹τ₂₃R₂₃Φ = τ₁₂τ₂₃·Φ₃₁₂R₁₃Φ₁₃₂⁻¹R₂₃Φ₁₂₃` | ok; `Φ = 1`: `R₁₃R₂₃` |
| 3.2 `Rᴶ` | almost-cocommutativity | `(Δᴶ)ᵒᵖ = J₂₁⁻¹RJ·Δᴶ·(J₂₁⁻¹RJ)⁻¹` | ok |
| 4.1 `k^G_ω` antipode data | (5.27), both (5.28); `C₂` | `Σ_g ω(g,g⁻¹,g)α_g p_g = 1 ⇒ α_g = ω(g,g⁻¹,g)⁻¹`; second needs `ω(g,g⁻¹,g)ω(g⁻¹,g,g⁻¹) = 1`, true by cocycle identity at `(g,g⁻¹,g,g⁻¹)`; `C₂`: `α_g = −1` | ok; printed source has the uninverted scalar |
| 4.2 [GM] dictionary | `Φ = ω⁻¹`, `α = 1`, `β = Σω(g,g⁻¹,g)`; `t = Σω(g,g⁻¹,g)⁻¹p_g` | after `ω ↦ ω⁻¹`: `β_g = ω(g,g⁻¹,g)⁻¹`; `t·1 = α` of 4.1, `βt⁻¹ = 1` | ok; C01 |
| 4.2 `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)`, `dim = |G|²` | sources at locators | 8.5.4 untwisted only; [GM] no centre; Majid §2, Prop. 3.3 has it | R03; route R01 |
| Worked examples | twisted group algebra coproduct; `C₂` class | `Δ(u_gu_h) = α·u⊗u` vs `α²·u⊗u`; `H³(C₂,k×) = {±1}` nontrivial for char ≠ 2 | ok |

- Downstream use: finite quasi-Hopf reconstruction (TensorFibreFunctorsAndReconstruction §§2.1–2.2), 5 clauses: quasi-bialgebra → 0.1; quasi-antipode and its change by a unit → 1.1; rigid finite modules → 1.2; twist equivalence with orientation → 2.1; bijective `S` in finite dimension → 1.2, route unowned (R04).
- Downstream use: `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)` braided, 6 clauses: finite `G`, normalized `ω` → 4.1; `Vec_G^ω` → PivotalSpherical 8.1; centre → TensorMoritaAndCentres 3.1 (closed `k` only); `D^ω(G)` → 4.2 through a cyclic supplier (R01); quasi-R-matrix → 3.1; the equivalence → 4.2, source missing (R03).
- Source locators checked against the text: 13 in EGNO (Definitions 5.12.5 line 5733, 5.12.6 line 5754, 5.13.2 line 5828; (5.27)–(5.28); Remark 5.13.3 line 5853; Exercise 5.13.4 line 5856; Example 5.13.6 line 5873; §5.14 line 5915 incl. Exercise 5.14.2 and the gauge formula; Proposition 4.2.10 line 3689; Remark 8.3.24 line 10004; Example 8.5.4 line 10268), 1 in GM (§2), and Majid lines 157 and 231.
- Library declarations opened at the pin: `Algebra.TensorProduct.assoc` (Mathlib/RingTheory/TensorProduct/Maps.lean), `Bialgebra`, `HopfAlgebra` (Mathlib/RingTheory/Bialgebra/Basic.lean, HopfAlgebra/Basic.lean); no quasi-bialgebra, twist or quasi-R-matrix in Mathlib or Tau Ceti; `VecTwisted` absent from the pinned Tau Ceti.
- Cross-roadmap citations resolved: 9 (HopfBraidingAndDoubles Layers 1 and 3; InductionRestriction Layer 7; PivotalSpherical Layer 8; PresentationsOfMonoidalCategories; NonsymmetricTannakaReconstruction §4.2 and its cocycle convention; FiniteTensorAndExactModuleCategories Layer 0; TensorMoritaAndCentres §3.1; TensorFibreFunctorsAndReconstruction Layer 2).
- Automatic checks: the folder lacks its Lean file (real, R02); dependency check one CYCLE, no UPWARD line (R01); no change outside the folder. Elaboration: no `Suggested.lean` to elaborate; a probe statement of the structure of R02 elaborated without error.

Overlap check: read TensorFibreFunctorsAndReconstruction, HopfBraidingAndDoubles, GenericQuantumGroupTensorCategories (scope clause only), NonsymmetricTannakaReconstruction, PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity (scope only); nothing shared: quasi-Hopf algebras, twists and quasi-R-matrices are owned here and each of the others hands them here; quasi-fibre reconstruction is owned by TensorFibreFunctorsAndReconstruction.

Source independence: 16 passages compared with 2 sources (EGNO, GM), none shared beyond formulas and index letters the mathematics fixes; largest share EGNO, about 15 of 26 locators; contents compared with EGNO §§5.12–5.14: independent (Layers 0–2 follow the order the `*Needs:*` lines force, 1.1 on 0.1 and 2.1 on Layers 0–1, and their scope differs: the source's reconstruction content is excluded, twisting from three sections is gathered in Layer 2). Kassel and DPR could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as presented in Etingof–Gelaki–Nikshych–Ostrik 2015 §§5.12–5.14; the twisted double of Dijkgraaf–Pasquier–Roche 1990 and Majid 1998; consumed by finite quasi-Hopf reconstruction (EGNO Theorem 5.13.7). Rests on the README's sources and the texts read.

## Not verifiable

- [Kassel] Chapter XV (§§XV.1–XV.5, Propositions XV.1.2 and XV.2.2): no legal copy; the publisher's page is paywalled. The formulas attributed to it were checked by computation only.
- [DPR]: no legal copy found; not read.
- The errata list "dated November 8, 2026" for [EGNO]: not located on the author-page copy of the book that was read.

## Source issues

- **Error** in EGNO at Example 5.13.6, printed page 114: the source says the element α has coefficient ω(g,g⁻¹,g) at p_g, with β = 1; it should be ω(g,g⁻¹,g)⁻¹, as the first identity of (5.28) forces; affects a stated result.
- **Gap** in EGNO at Example 5.13.6, printed page 114: the source says the data define a quasi-Hopf algebra but gives no antipode map; it should name S(p_g) = p_{g⁻¹}; affects nothing.

## For the human reviewers

- Licence: the README relies on an [EGNO] corrections list "dated November 8, 2026" (README lines 289–291) that I could not locate; the book itself was read from an author's page (author's final version).
- Not tested: [Kassel] Chapter XV, the second most cited source (8 locators), could not be read; wording and arrangement were not compared with it.
