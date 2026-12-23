# Review of HopfBiGaloisFoldings (pull request #6838 at b69b321)
**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: §1.4 says that the function algebra `k^K` of a nonabelian group has only the trivial grouplike, which is false as soon as `K` has a nontrivial character (`K=S₃`, the sign). The three findings of the previous review are repaired: the inverse-eigenvalue grading of §3.2, the first-index coproduct of §3.1 and the generator images of §3.3 were recomputed here and are consistent. There are two small corrections and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — §1.4 asserts that for nonabelian `K` the Hopf algebra `k^K` has only the trivial grouplike; its grouplikes are the characters `K→kˣ`

A reader takes from the sentence that `k^K` has no central grouplikes to quotient by, and an implementer who tests the blockwise argument on `S₃` finds a second grouplike that the text says is not there.

In the second paragraph of §1.4 (line 73): "For nonabelian K, k^K has only the trivial grouplike, so that section does not apply". With `Δ(f)(g,h)=f(gh)`, an element `f` of `k^K` is grouplike exactly when it is a homomorphism `K→kˣ`, so `G(k^K)=Hom(K,kˣ)`, the dual of `K/[K,K]`. For `K=S₃` the sign is a grouplike different from `1`; it is central in `A` because `k^K` is. The sentence holds only for perfect `K`. What is true, and is all the paragraph needs: the grouplikes span `k^(K/[K,K])`, a proper subalgebra of `k^K` when `K` is nonabelian, so `k^K` is not the group algebra of a group of central grouplikes; applying HopfCentralQuotients §0.1 to `Hom(K,kˣ)` gives the quotient `⊕_(t∈[K,K])B_t`, not `H`.

Smallest change: replace the clause by, for example, "For nonabelian K the grouplikes of k^K are the characters of K and span only k^(K/[K,K]), so k^K is not a group algebra of central grouplikes and that section does not give the quotient H".

## C01 — The Check of §3.1 is computed on a Hopf algebra outside the standing finite-dimensional hypothesis

The Check (line 119) takes `Γ=1` and `M=kx`. Then the braiding is the flip and `B(M)=k[x]` in characteristic zero, so `H` and every `B_t` are infinite-dimensional, while Conventions require `H` and the `B_t` finite-dimensional. The two coefficients in the Check are right (recomputed: `t₁(p)⁻¹` on both sides for the first index; `t₂(p)⁻¹` against `t₂(p)⁻¹t₃(p)⁻¹` for the second), since they use only the coproduct. Would you either say that the Check is a computation in `T(M)#kΓ`, as the Check of §3.3 does, or take `Γ=C₂=⟨g⟩` with `x` in degree `g` and `g·x=−x`, so that `B(M)=k[x]/(x²)` and the same coefficients appear?

## C02 — `metadata.toml` lacks `core = true`

The roadmap is in algebra (Hopf algebras and tensor categories, topic `math.QA`); the other `math.QA` roadmaps on main, for example BraidedFusionAndModularData and ConcreteFusionCategories, carry `core = true` after the topic. Without the key the roadmap is passed over by workers that choose among core roadmaps.

## N01 — The Check of §3.3 narrates a computation

"This was computed in degrees at most three of T(M)#kΓ" and "The same computation shows" (line 141) describe how the facts were found. The facts stand without it: the family `(x)_t` of `x∈M̃_g` has coproduct `X⊗1+ḡ⊗X` because `u_(t′)(x)=t′(p)⁻¹x` and `g=p·s(h)` maps to `∑_t t(p)⁻¹h_t`. State them as facts in `T(M)#kΓ`.

## N02 — The five declaration names of `Suggested.lean` do not appear in the README

§0.3 states the idempotent identities in prose only, so the Lean statements `single_mul_fourierIdempotent`, `fourierIdempotent_mul_self` and `fourierIdempotent_mul_of_ne` cannot be matched to it by name. Naming them in §0.3 would do.

## Questions for the author

- In the order-27 Check of §3.2, all three generators lie in degree `b` and `b` acts by `ω`, so the braiding is `ω` times the flip on a three-dimensional space (Cartan matrix of the triangle). Is `B(M)` finite-dimensional there? If it is not, the example tests the grading and the skew-primitive elements but is not an instance of §3.3, which assumes `B(M)` finite-dimensional. I did not open a source for the dimension.

## Verified sound

The previous review's remarks at this head:

- Previous R01 (grading of §3.2): repaired. "M_h^p={x∈M_h | u_t(x)=t(p)⁻¹x for all t}" and "g·M_h^p=M_h^([s(g),s(h)]p)" (line 127); recomputed below.
- Previous R02 (Nichols algebras over `G`): repaired. §§3.1–3.3 now need "CoalgebraFiltrationsAndChevalley §3.1", §4.1 needs its "§§0.2, 3.1"; the contract says HopfologicalAlgebra §7.3 "is not used for Layer 3".
- Previous R03 (central quotient owned twice): repaired. §§1.4, 2.4, 4.2 take the quotient "from HopfCentralQuotients §0.1"; the scope section gives it that roadmap. The repair introduced the sentence of R01.
- Previous C01–C04 and N01: repaired (QuantumGroups §8.5 cited; the two Mathlib theorems named; statements over `k` with orthogonality added and the block lemma marked a sanity check; the docstring names each headline and its missing carriers; printed theorem numbers).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `dim B=dim H` | `B⊗B≅B⊗H`, `B≠0` | `(dim B)²=dim B·dim H` | holds | none |
| 0.2 coherent systems | trivial system `B_t=H` | `(Δ⊗id)Δ=(id⊗Δ)Δ`; ALS §6.3 and L Remark 3.9 read | holds | none |
| 0.3 idempotents | general Σ; `C₃` | `p·e_t=t(p)e_t`; coefficient of `r` in `e_te_u` is `|Σ|⁻²u(r)⁻¹∑_p(u/t)(p)=0`; `e_t↦δ_t` | holds | none |
| 0.3 commutator | abelian Γ | `[s(g),s(h)]=τ(g,h)τ(h,g)⁻¹` | holds; L Claim 2 | none |
| 1.1 `dim A` | blocks | `∑_t dim B_t=|K|·dim H` | holds | none |
| 1.2 coproduct, counit | `K=C₃` | `Δ(e_1)` has three terms; `ε(e_a)=0` | holds | none |
| 1.3 antipode | `b∈B_t` | `S(b₁)b₂∈B_(u⁻¹)B_v`, nonzero only if `uv=1`; on `B_1` gives `ε_H·∑_u1_(B_u)` | consistent | none |
| 1.4 exact sequence | abelian `K`; `K=S₃` | coinvariants of `δ_(t,1)` are `k·1_(B_t)`; `G(k^(S₃))={1,sgn}` | statements hold; reason for nonabelian `K` false | R01 |
| 2.1 grading | `e_t` on `V_u⊗W_v` | acts through `∑_(ab=t)e_a⊗e_b`: degree `uv`; `S(e_t)=e_(t⁻¹)` | holds; ALS Remark 3.8 | none |
| 2.4 inverse | Σ central, `K=Σ̂` | `Δ(e_ta)=∑_(uv=t)(e_u⊗e_v)Δ(a)`; ALS §6.3 states it for central Σ | holds as scoped | none |
| Conventions, `B_t=H_(σ_t)` | grouplikes; `x∈M_h`, `g∈Γ` | `g·h=σ_t⁻¹(g,h)gh`; left `Δ` and right `(id⊗u_t)Δ` are algebra maps; `g∗x∗g⁻¹=g·x` | holds | none |
| 3.1 `H^σ=B(F_σM)#kΓ` | `g`, `x∈M_h` in two-sided twist | adjoint action `σ(g,h)σ(gh,g⁻¹)σ(g,g⁻¹)⁻¹g·x=σ(g,h)σ(h,g)⁻¹g·x` | holds; ALS Lemma 3.1 | none |
| 3.1 `δ=(id⊗u_(t′))Δ` | cotensor condition; product; coherence | needs `f=u_(t′)` for `x₁⊗u_(t′)(x₂)⊗f(x₃)=x₁⊗f(x₂)⊗f(x₃)`; algebra map; both sides `x₁⊗u_t(x₂)⊗u_(tu)(x₃)` | holds; second index fails | none |
| 3.1 Check | `Γ=1`, `M=kx` | first index `t₁(p)⁻¹` both sides; second `t₂(p)⁻¹` vs `t₂(p)⁻¹t₃(p)⁻¹` | true; `H=k[x]` infinite-dimensional | C01 |
| 3.2 folded module | general; Heisenberg order 27 | `u_t(g·x)=t([s(g),s(h)]p)⁻¹g·x`; `g̃(ps(h))g̃⁻¹=[s(g),s(h)]ps(h)`; `a·v` has eigenvalue `ω²=t(z)⁻¹`, degree `zB=ABA⁻¹` | holds | none |
| 3.3 degree zero | `s(g)s(h)` | image `σ_t⁻¹(g,h)(gh)_t=t(τ)⁻¹(gh)_t`; `e_(t⁻¹)↦1_(B_t)` | holds | none |
| 3.3 generators | `x∈M_h^p`, `g=ps(h)` | `Δ(X)=X⊗1+(∑_t t(p)⁻¹h_t)⊗X` | `(g,1)`-skew-primitive | N01 |
| 3.4 change of section | `s′=a·s` | `M′_h^q=M_h^(qa(h))`; `M̃′_g=M_h^(gs(h)⁻¹)=M̃_g`; `∂(t∘a)` symmetric | holds | none |
| 4.1 filtered systems | ALS §6.3 | comparisons are input data, as the source's sketch needs | supported as hypotheses state | none |
| 4.2 doubled `A₂` | ALS Example 6.5 | `x=z±q_ij z̄`; `μ_i` in the symmetric relations, `λ_i` in `½(x²−x̄²)` | matches source | none |
| `fourierIdempotent` theorems | one-tactic probes | none of the three closes by `simp` with the definition, `rfl` or `aesop` | not padding; not headlines, as the docstring says | none |
| `blockIdempotent_mul_of_ne` | proved in the file | marked "Sanity check, not a target" | kept as marked | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NonsymmetricTannakaReconstruction §§7.1–7.2 | yes | yes | |
| 0.1 | HopfologicalAlgebra §1.2 | yes | yes | antipode bijective |
| 1.3 | HopfologicalAlgebra §1.2 | yes | yes | |
| 1.4 | HopfCentralQuotients §0.1 | yes, at its open head | yes | central finite group of grouplikes; same field hypotheses |
| 2.1 | QuantumGroups §8.5 | yes | yes | finite-dimensional modules, duals |
| 2.1 | HopfologicalAlgebra §2.1 | yes | yes | all modules |
| 2.1 | FiniteTensorAndExactModuleCategories §§0.1–0.2, 1.1 | yes | yes | |
| 2.2 | FiniteTensorAndExactModuleCategories §§1.1, 2.1–2.2 | yes | yes | |
| 2.2 | TensorMoritaAndCentres §§2.1–2.2 | yes | yes | |
| 2.2 | NonsymmetricTannakaReconstruction §7.2 | yes | yes | |
| 2.3 | TensorMoritaAndCentres §2.1 | yes | yes | |
| 2.4 | HopfCentralQuotients §0.1 | yes, at its open head | yes | quotient, coinvariants, dimension, flatness |
| 3.1 | NonsymmetricTannakaReconstruction §§4.2, 5.4, 7.1–7.2 | yes | yes | cocycle twist, left-left Yetter–Drinfeld modules |
| 3.1 | CoalgebraFiltrationsAndChevalley §3.1 | yes, at its open head | yes | `B(V)=T(V)/I` over any Hopf algebra |
| 3.2 | NonsymmetricTannakaReconstruction §5.4 | yes | yes | |
| 3.2 | CoalgebraFiltrationsAndChevalley §3.1 | yes, at its open head | yes | |
| 3.3 | NonsymmetricTannakaReconstruction §5.4 | yes | yes | bosonization |
| 3.3 | CoalgebraFiltrationsAndChevalley §3.1 | yes, at its open head | yes | |
| 3.4 | FiniteTensorAndExactModuleCategories §0.4 | yes | yes | Deligne product |
| 4.1 | PrincipalDiagonalHopfLiftings §§0.2–0.3, 3.2–3.3 | yes, at its open head | yes | |
| 4.1 | CoalgebraFiltrationsAndChevalley §§0.2, 3.1 | yes, at its open head | yes | coradical filtration is §0.2 |
| 4.2 | HopfCentralQuotients §0.1 | yes, at its open head | yes | |
| 4.2 | PrincipalDiagonalHopfLiftings §§1.2, 3.2–3.3 | yes, at its open head | yes | normalized parameters |

- Source locators checked against the text: 21 (ALS 11: §§3.1, 3.2, 6.3, Lemma 3.1, Definition 3.2, Remarks 3.4, 3.5, 3.8, Theorems 3.6, 3.7, Example 6.5; L 7: §3.2, Definitions 3.2, 3.5, Remarks 3.4, 3.9, Theorem 3.6 with Claims 1–2, Corollary 3.8; FMM 3: Theorem 2.7, Lemma 4.1, Theorem 4.5).
- Library declarations opened at the pin: Mathlib `GroupTheory/FiniteAbelian/Duality` (`CommGroup.exists_apply_ne_one_of_hasEnoughRootsOfUnity`, `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`), `RingTheory/HopfAlgebra` (instances for monoid algebras, quotients, tensor products; none for a function algebra); Tau Ceti searched for bi-Galois objects, cotensor products of bicomodule algebras and Nichols algebras: none.
- Cross-roadmap citations resolved: 23 rows above; five suppliers on main, three at their open heads.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 103 roadmaps, 446 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with HopfCentralQuotients, CoalgebraFiltrationsAndChevalley and PrincipalDiagonalHopfLiftings read at their open heads. No file outside the folder changes.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else. The elaborated types were compared with §0.3: no binder lost; `[CharZero k]` is present where `|Σ|⁻¹` must be nonzero; the Lean is over any field of characteristic zero, more general than the README's `k` and true there.
- Downstream use: the Hopf algebra of a coherent system (ALS §6.3, L Remark 3.9), 6 clauses: `k` → Conventions; `H` → Mathlib `HopfAlgebra`; `B_t` bi-Galois → NonsymmetricTannakaReconstruction §7.1; cotensor as bicomodule algebra → §0.1; coherent `δ` → §0.2; Hopf structure → §§1.1–1.3. Not statable at the pins, as the docstring says.
- Downstream use: `A≅B(M̃)#kG` (ALS Theorem 3.7), 5 clauses: central extension, `σ_t` → §0.3; folding data and `δ` → §3.1; `M̃` → §3.2; `B(M̃)` over `G` → CoalgebraFiltrationsAndChevalley §3.1 with NonsymmetricTannakaReconstruction §5.4; isomorphism → §3.3.
- Downstream use: `Rep(A)` faithfully `K`-graded with neutral component `Rep(H)` (ALS Remark 3.8), 3 clauses: components → §2.1; neutral component → §§1.4, 2.1; invertible bimodules and coherence → §§2.2–2.3.
- Pull request text: 17 sections in five layers, the three suppliers still open and the contents of `Suggested.lean` agree with the head.

Overlap check: read PrincipalDiagonalHopfLiftings, ArithmeticNicholsRigidity, ReducedYetterDrinfeldPrimeRibbonCategories, CoalgebraFiltrationsAndChevalley, DiagonalNicholsAlgebrasAndPointedGeneration, HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, TensorFibreFunctorsAndReconstruction, HopfCentralQuotients; bi-Galois objects and cotensor: NonsymmetricTannakaReconstruction §§7.1–7.2 (cited); Nichols algebras: CoalgebraFiltrationsAndChevalley §3.1 (cited); central group-algebra quotient: HopfCentralQuotients §0.1 (cited); cleft objects and left Hopf algebras: PrincipalDiagonalHopfLiftings §§0.2–0.3 (cited); nothing else shared.

Ownership against open pull requests was checked with the search over open heads for folding data and bi-Galois objects: no other roadmap states the coherent system, the folded module or the reconstructed Hopf algebra.

Filed text: none found.

Source independence: 12 passages compared with 3 sources, none shared beyond formulas; largest share ALS, 25 of 44 source citations; contents compared with ALS (§3.1, §3.2, Remark 3.8, §6.3 against Layers 3, 0 and 3, 2, 1 and 4): independent.

Research link: Layers 1–3 are the folding construction of Lentner (thesis 2012; J. Algebra 2014) as used by Angiono–Lentner–Sanmarco (2023) to classify pointed Hopf algebras over nonabelian groups; Layer 2 is the Hopf case of invertible bimodule categories of Femić–Mejía Castaño–Mombelli (2014). Rests on the sources read.

Scope: mainstream mathematics — Angiono–Lentner–Sanmarco, Proc. London Math. Soc. 127 (2023) 1185–1245; Lentner, J. Algebra 419 (2014) 1–33; Femić–Mejía Castaño–Mombelli, J. Pure Appl. Algebra 218 (2014) 2096–2118; venues verified in Crossref metadata. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Lentner, *Orbifoldizing Hopf- and Nichols algebras* (LMU dissertation, 2012), Theorems 1.6, 1.13, 3.6: not read; checked only as restated in ALS §6.3 and L Remark 3.9, which is how the README cites them. The antipode construction of §1.3 rests on it.
- Schauenburg, Comm. Algebra 24 (1996), and EGNO §§7.12, 7.16, 8.24: not opened; used only through the suppliers and FMM, or for context.
- The dimension of `B(M)` in the order-27 Check (see the question above).

## Source issues

- **Error** in ALS at Theorem 3.6 with Remark 3.5, printed pp. 14–15: the source says that with `u_t:F_(σ_t)(M)→M` and eigenspaces `u_t(m)=t(p)m` the grading `M̃_g=M_ḡ^(g s(ḡ)⁻¹)` is Yetter–Drinfeld; it should be the inverse eigenvalue, since `g·M^p=M^([g,h]⁻¹p)`; affects a stated result.
- **Error** in ALS at Remark 3.4(c) and Theorem 3.7, printed pp. 14–15: the source says the comparison and coproduct apply the symmetry of the second factor to the second tensor leg; it should be the symmetry of the first factor, which the cotensor condition for the right coaction `(1⊗u)Δ` forces; affects a stated result.

## For the human reviewers

- none
