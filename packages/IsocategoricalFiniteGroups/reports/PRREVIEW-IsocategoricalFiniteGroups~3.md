# Review of IsocategoricalFiniteGroups (pull request #7021 at 6d18ffd)
**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both repaired by a citation. Section 3.3 takes the simplicity of `Sp_{2n}(𝔽₂)` for `n ≥ 3` as a target of its own and says no pinned declaration gives it, while the pinned Tau Ceti proves the simplicity of `PSp_{2m}(K)` and the order of the finite symplectic group; and the first item of the hierarchy in 0.1 uses the uniqueness of neutral fibre functors, which the one section it cites does not state. All four findings of the previous review are repaired, and its eight small corrections are applied. There are three small corrections and one format note, none blocking, and one question; nothing is left for a human beyond the final approval.

## R01 (P2) — Section 3.3 plans as its own target the simplicity of `Sp_{2n}(𝔽₂)`, which the pinned Tau Ceti already proves, and says that no pinned declaration provides it

An implementer who follows 3.3 proves again a theorem of the library, and the sentence about the pin is not true. The text reads "this section owns the finite classical-group lemma that `Sp_{2n}(𝔽₂)` is nonabelian simple for `n≥3`" and "the classical-group lemma is a target, not an existing pinned declaration certified here"; it also asks to "Prove the order inequality as part of this argument".

At the pinned Tau Ceti commit, `TauCeti.GLSymplecticFin.isSimpleGroup_quotient_center_of_two_le` (in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Simple.lean`) states that `GLSymplecticFin m K ⧸ center` is a simple group for a field `K` when `2 ≤ m` and (`3 ≤ m` or `K` has an element other than `0` and `1`); with `K = ZMod 2` and `m = n ≥ 3` this is the lemma. `TauCeti.GLSymplecticFin.mem_center_iff` (`…/Symplectic/Center.lean`) describes the centre as the scalar matrices `c` with `c² = 1`, which over `𝔽₂` is the identity alone, so the quotient is the group itself. `Matrix.card_symplecticGroup_field` (`TauCeti/LinearAlgebra/SymplecticGroup/Card.lean`) gives `|Sp_{2n}(K)| = q^(n²) ∏_{i=1}^{n} (q^(2i) − 1)`; for `q = 2`, `n = 3` this is `512 · 3 · 15 · 63 = 1451520 > 64 = |V|`. The previous review of this folder said that no library had the simplicity; it had searched Mathlib only, and that statement was wrong for Tau Ceti.

Repair: in 3.3 cite the three declarations (name and file) in place of the owned lemma and the order computation, put them on the `*Needs:*` line, and keep as targets of this section only what the library lacks: the identification of `Sp(Y⊕Y*)` with `GLSymplecticFin n (ZMod 2)`, the triviality of its centre over `𝔽₂` as a corollary, the unique-normal-subgroup argument and the transport of extension classes. Remove "not an existing pinned declaration certified here"; the entry for [Go] in the references is then no longer the source of a target. The description's phrase "classical-group … obligations" changes with it.

## R02 (P2) — Item 1 of the hierarchy in 0.1 needs the uniqueness of neutral fibre functors, which no section on its `*Needs:*` line states

Item 1 reads "a symmetric monoidal equivalence determines a group isomorphism by Tannakian reconstruction". Given a symmetric equivalence `F : Rep_k(G₁) → Rep_k(G₂)`, reconstruction applied to the two symmetric fibre functors `ω₁` and `ω₂∘F` on `Rep_k(G₁)` returns `G₁` and `G₂`; they are isomorphic only once `ω₁ ≅ ω₂∘F` as tensor functors. The one supplier section cited, `NonsymmetricTannakaReconstruction` §4.1, compares `Coend(ω)` with the group scheme `Aut^⊗(ω)` of one given fibre functor and says nothing about two. The missing input is on main: `MotivesAndAlgebraicCycles` §6.8 represents the tensor isomorphisms of two neutral fibres by a torsor, and a torsor under a finite group over an algebraically closed field has a point. Section 1.1 already says this of its own third lemma ("must additionally exhibit the isomorphism of the two fibres"). The previous review recorded the point only in its citation table.

Repair: add `MotivesAndAlgebraicCycles` §6.8 to the `*Needs:*` line of 0.1, with the clause that the torsor of tensor isomorphisms of the two fibres is trivial over algebraically closed `k`.

## C01 — Two of the three lemmas that 1.1 owns are also planned by the open roadmap `TriangularHopfClassification`, and 1.1 does not say so

The first lemma (the R-matrix of a minimal triangular Hopf algebra pairs it nondegenerately with its opposite dual) is the subject of `TriangularHopfClassification` §2.1 ("Establish the finite nondegenerate R-pairing … with the appropriate opposite finite dual"), and the third (a symmetric twist of `k[G]` is gauge equivalent to `1`) of its §2.3 ("Prove the symmetric-twist coboundary theorem"). That roadmap is still a pull request, so stating the lemmas here is right; a sentence saying that they belong in `TriangularHopfClassification` §§2.1 and 2.3 would let whichever of the two merges second cite the other instead of keeping two owners.

## C02 — Two locators that 1.1 calls unverified can be settled

[EG2] Corollary 3.3 (arXiv:math/9905168v2) states exactly the third lemma: for a finite group `G` and `k` algebraically closed, a twist `J` with `J₂₁ = J` is gauge equivalent to `1⊗1`. "is cited there but not independently verified here" can go. For [EG1], the theorem that [EG] calls Theorem 2.1 is Theorem 2.2 in arXiv:q-alg/9712033v1 (a semisimple triangular Hopf algebra is a twisted group algebra); the published numbering could not be read. Say which version the number belongs to, as the entry for [EG] does.

## C03 — The second lemma of 1.1 does not say for which Hopf algebra `J′` is a twist

"construct a twist `J′∈H_J⊗H_J` with `R^{J′}=R^J`, with the coproduct and twist convention explicitly recorded" leaves the convention to the implementer, and two readings are available: a twist for `k[G]` or for `(H_J, Δ^J)`. The route needs the second: `J(J′)⁻¹` is a twist of `k[G]` only when `(J′)⁻¹` is a twist of `k[G]^J`, and since `H_J` is commutative and cocommutative, `J′` is a 2-cocycle on the dual of the abstract abelian group with `(J′)₂₁⁻¹J′ = R^J`. Say so in the lemma.

## N01 — Text that is not timeless

Several sentences describe the state of the author's checking, not the mathematics: "not a separately verified theorem number in [R]", "is an indirect attribution", "require direct verification before being made additional proof targets", "its numbering has not been checked", "no book theorem number is certified here", "(not Remark 6.4)", "This explicit finite calculation is a derived check, not an example quoted from [EG]", and the closing paragraph on what `Suggested.lean` contains ("not validated proofs"). A locator that is given is enough; one that cannot be given is left out.

## Questions for the author

- With `TauCeti.GLSymplecticFin n (ZMod 2)` at the pin, is the explicit form of Theorem 1.2, that `ASp(V)` is not categorically rigid over `ℂ` for `n ≥ 3`, statable in `Suggested.lean` beside `exists_nonrigid`? I did not elaborate it: the object file of that Tau Ceti module was not built on the reviewing machine, and the semidirect product needs the action of the matrix group on `Multiplicative (Fin (n + n) → ZMod 2)` to be set up.

## Verified sound

Previous findings: R01 (1.5 quotient) repaired: "Define `d∼d′` exactly when the constructed groups … are group-isomorphic". R02 (1.1 order) repaired: "Only after this replacement identify `H_Ĵ=k[A]`". R03 (unowned inputs) repaired for the three support lemmas and Landazuri–Seitz ("Outside the formal targets"); for the simplicity its new ownership is R01 above. R04 repaired: six `sorry` headline statements. C01–C08 and N01–N03 applied.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `Isocategorical`, `CategoricallyRigid` | trivial group; non-linear functor | `FDRep k 1 ≃ Vect` forces `H = 1`; `F(a·f) = σ(a)F(f)`, untwisted by base change along `σ⁻¹` | matches Def 1.1 | R02 (item 1) |
| 0.2 Hopf-twist criterion | `J = 1` | Hopf iso `k[G₁] ≅ k[G₂]` ⇒ grouplikes ⇒ group iso | matches Lemma 3.1 | none |
| 1.1 support, three lemmas | `Ad(x)` on `k[G]^J`; lemma 3 in [EG2] | `Δ^{J^x}(xax⁻¹) = (x⊗x)Δ^J(a)(x⁻¹⊗x⁻¹)`; Cor 3.3 states `J₂₁=J ⇒ J ∼ 1⊗1` | order of steps now Prop 3.3, 3.4, then `A ≤ G` | C01–C03 |
| 1.2 reduction | `J₁′(x,y)=R₁(x/2,y)` | `R₁(y/2,x)⁻¹R₁(x/2,y) = R₁(x,y)`; `ℤ/4×ℤ/4` carries a form, not elementary | matches Lemma 3.6 | none |
| 1.3 transgression | `d z(gh)`, `d z(g)`, `d(z(h)^g)` | `J^{gh}J⁻¹ / (J^gJ⁻¹ · J^{gh}(J^g)⁻¹) = 1`, so `b̃` is a character | matches (1)–(2), Lemma 3.7 | none |
| 1.4 `G_b` | `b̃ = 1`; grouplikes | `G_b = G`; `φ(γ₁)φ(γ₂) = b̃(γ̄₁,γ̄₂)φ(γ₁γ₂)` | matches (3) | none |
| 1.5 classification | `D₈`: `A = 1`, `A = V₄` | both data give `D₈`; identified by `∼` as defined | bijection holds by definition of `∼` plus Thm 1.3 | none |
| Check, `D₈` | `T`, `J`, `z(q)`, `b̃(q,q)`, orders in the new group | `T(χ₁,χ₂)=(χ₁,χ₁+χ₂)`; `J^q/J=(−1)^{χ₁ψ₁}=d z(q)`; `b̃(q,q)=r²`; `(rs)⋆(rs)=r²`, `s⋆(rs)⋆s=r³s=(rs)⁻¹`; five involutions | true, new group is `D₈` | none |
| 2.1 rigidity; `odd_rigid`, `twice_odd_rigid`, `simple_rigid`, `d8_q8` | order odd, `2·odd`; `ℤ/p`; `Q₈` | `4 ∤ |G|`; alternating bicharacter on cyclic group trivial; order-4 normal subgroups of `Q₈` cyclic; `|DihedralGroup 4| = |QuaternionGroup 2| = 8` | matches Cor 1.4, Rem 1.5 | none |
| 2.2 and `prime_to_char` | `p = 2`; `|G₁| ≠ |G₂|` | orders odd, both sides are isomorphism; `FPdim Rep_k(G) = Σ dim² = |G|`, both sides false | matches Thm 3.10 with the adapter | none |
| 3.1 affine datum | `J((v,f),(v′,f′))=(−1)^⟨v,f′⟩` | `J/J₂₁ = (−1)^{⟨v,f′⟩+⟨v′,f⟩}`, diagonal `1` | symplectic form | none |
| 3.2 nontriviality | `u⁽¹¹⁾`; `n = 3` splitting of `S²Y* → Y*` | `β̃(u,u)(e₁) = i^{0−1−1} = −1 ≠ 0`; a section forces `c(λ)=0` and `c(λ+μ)=λ∧μ`, contradiction | matches Lemmas 4.2–4.5 | none |
| 3.3 nonisomorphism; `exists_nonrigid` | `n = 3`; `n = 2` | `|Sp₆(2)| = 1451520 > 64`; `Sp₄(2) ≅ S₆` not simple; library hypothesis `3 ≤ m` | argument sound; simplicity is in the library | R01 |
| 3.4 intrinsic model | `E`, `T` | `Z(E) = {±1}`, `|E| = 2^{2n+1}`; `|T| = 2^{2n+1}·4/2`, `Z(T) = ℤ/4` | matches §6 items 3–4 | none |
| 4.1–4.3 | `J = 1`; gauge move | `A = 1`, `f` a group iso; `f∘Ad(x)⁻¹ : k[G₁]^{J^x} → k[G₂]` | matches Def 5.1, Thm 5.2, Cor 5.3 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NonsymmetricTannakaReconstruction §4.1 | yes | partly | one fibre functor only; R02 |
| 0.2 | QuasiHopfAlgebrasAndTwists §2.2 | yes | yes | same cocycle identity and gauge formula as [EG] (4), (7) |
| 0.2 | NonsymmetricTannakaReconstruction §§2.2, 4.2–4.3 | yes | yes | every fibre functor a cocycle twist; `Fun(G,k)_σ = (k[G]^J)^∨` |
| 1.1 | HopfBraidingAndDoubles §1.1 | yes | yes | R-matrices, triangular, transport |
| 1.1 | QuasiHopfAlgebrasAndTwists §§2.1–2.2 | yes | yes | twisting and gauge comparison |
| 2.2 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | positive dimension character and its uniqueness, any characteristic |
| 3.3 | InductionRestriction §7.2 | yes | yes | projective representations and factor sets |
| 4.2 | QuasiHopfAlgebrasAndTwists §2.2 | yes | yes | exact ordinary gauge comparison |

- Source locators checked against the text: 27 in EG (arXiv v1, all fifteen sampled sections), 1 in EGNO (§9.18.1), 1 in EG2 (Corollary 3.3), 1 in EG1 (arXiv v1, Theorem 2.2).
- Library declarations opened at the pin: `TauCeti.GLSymplecticFin.isSimpleGroup_quotient_center_of_two_le`, `TauCeti.GLSymplecticFin.mem_center_iff`, `TauCeti.GLSymplecticFin.commutator_eq_top_of_two_le`, `Matrix.card_symplecticGroup_field`; Mathlib's group-extension file still lists the `H²` classification as a TODO.
- Cross-roadmap citations resolved: 8 (table above), all on main. Dependency check: `depcheck: 49 roadmaps, 170 edges, 0 problem(s)`.
- Elaboration: the file elaborates with six `sorry` warnings and nothing else; the eleven elaborated types were compared with the README statements, no binder lost. The one-tactic question was decided by reading: the three closure laws are proved and marked as sanity checks, none of the six `sorry` statements follows from a library lemma.
- The automatic checks all passed; nothing outside the folder is changed.
- Downstream use: Theorem 1.3, 7 clauses: finite `G` → Mathlib; `A ◁ G` abelian of order `2^{2m}` → Mathlib; invariant skew `R` → Conventions; `τ` → 1.3; `G_b` → 1.4; isocategorical → 0.1; "obtained this way" → 1.5. Not in Lean; the docstring's reason (twists, transgression, `G_b` absent) holds at the pins.
- Downstream use: Corollary 1.4, 3 clauses: order or simplicity → Mathlib; `CategoricallyRigid` → 0.1; ground field → Conventions. Stated (`odd_rigid`, `twice_odd_rigid`, `simple_rigid`).
- Downstream use: Theorem 1.2, 4 clauses: `Sp(V) ⋉ V` → 3.1; `G_b` → 1.4; isocategorical → 1.5; not isomorphic → 3.2–3.3 with the Tau Ceti simplicity (R01). Existence form stated (`exists_nonrigid`).

Overlap check: read TriangularHopfClassification (open), HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, TensorFibreFunctorsAndReconstruction; the minimal-part R-pairing and the symmetric-twist theorem are shared with TriangularHopfClassification §§2.1 and 2.3, which is still a pull request, so they are stated here (C01); isocategorical groups are stated nowhere else.

Source independence: 22 passages compared with 3 sources, none shared beyond formulas; largest share EG, 20 of 21 source lines; contents compared with EG: independent (its §2 is left to suppliers, Layer 2 gathers Corollary 1.4 and Theorem 3.10 from its §§1 and 3, its §6 is merged into Layer 3 ahead of its §5).

Research link: the headline targets are Theorems 1.2, 1.3 and 5.2 of Etingof–Gelaki (2001), taken up in Etingof–Gelaki–Nikshych–Ostrik (2015) §9.18.1 beside examples of Davydov and Izumi–Kosaki, and used for Hopf isomorphisms of triangular semisimple Hopf algebras; rests on both texts as read.

Scope: mainstream mathematics — Etingof–Gelaki, Internat. Math. Res. Notices 2001, no. 2, 59–76 (venue read in the bibliography of EGNO, text in arXiv v1); EGNO, Tensor Categories, AMS 2015, §9.18.1 (authors' final version). No cited author matches the pull request's author; the lowest rung is Mathlib's `FDRep`.

## Not verifiable

- The numbering of the published versions of [EG] and [EG1]: only the arXiv versions were read.
- [R] (Radford, J. Algebra 157) and [LS] (Landazuri–Seitz, J. Algebra 32): the publisher's pages are paywalled; the README cites both only through [EG].
- [Go] (Gorenstein's book): no legal copy found; after R01 it carries no target.

## Source issues

- **Misprint** in EG at §5, the paragraph after Definition 5.1, p. 13: the source says a trivial categorical isomorphism is a triple whose first two entries are `1` and `J`; it should be the order of the definition, twist then subgroup, both trivial; affects nothing.
- **Gap** in EG at §6, item 2, p. 15: the source says the Landazuri–Seitz bound for `Sp(V)` gives at once the same bound for projective representations of `Sp(V) ⋉ V`; it should say how a projective representation restricted to `V` is controlled; affects the proof.

## For the human reviewers

- none
