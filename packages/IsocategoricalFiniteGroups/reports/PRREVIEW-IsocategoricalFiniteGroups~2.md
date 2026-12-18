# Review of IsocategoricalFiniteGroups (pull request #7021 at 8f51cab)
**Verdict:** needs changes

**Summary.** Changes are needed: four findings. Section 1.5 asks for a classification of isomorphism classes by a quotient of the data `(A,R)` that the source does not state and that fails on the dihedral group of order eight; section 1.1 states the subgroup `A ≤ G` before the change of twist that produces it; the routes of 1.1 and 3.3 use theorems that no section, supplier or library declaration provides; and `Suggested.lean` states none of the headline theorems, although several are statable with its two definitions. There are eight small corrections and three format notes, none blocking. Nothing is left for a human beyond the usual final approval.

## R01 (P2) — Section 1.5 demands a classification of isomorphism classes by a quotient of the data, which Theorem 1.3 does not state and which is not injective for any of the relations named

An implementer is told to "Package the result as a classification of isomorphism classes, quotienting the input data by the precise automorphism, gauge and coboundary relations", and not to "state only surjectivity". [EG] Theorem 1.3 has exactly two parts: `G_b` is isocategorical to `G`, and every group isocategorical to `G` is some `G_b`. That is surjectivity of `(A,R) ↦ G_b` onto the isocategory class, and nothing more; the relations are not named in the README either, so the target has no statement.

The map is not injective modulo automorphisms of `G`, gauge changes of `J` or coboundaries of `b̃`. Take `G` dihedral of order eight and `A = {1, r², s, r²s}`. `A` is normal of order `2²`, and the unique nondegenerate alternating form on `A^∨ ≅ 𝔽₂²` is fixed by all of `GL₂(𝔽₂)`, hence `G`-invariant. So `(A,R)` is an admissible datum, and `G_b` is a group of order eight isocategorical to `G`: not abelian (five simple objects, not eight), not the quaternion group (Remark 1.5), hence `G_b ≅ G`. The trivial datum `A = 1` also gives `G`. The two data have supports of different order, so none of the three relations identifies them.

The smallest repair: state 1.5 as the two parts of Theorem 1.3 and delete the last two sentences of its second paragraph. If a parametrisation is wanted, define the relation as `G_b ≅ G_b'` and say that the source gives no finer description.

## R02 (P2) — In 1.1 the algebra `H_J` is said to be `k[A]` for a subgroup `A ≤ G` before the twist is changed; that holds only afterwards

Section 1.1 reads "Prove that `H_J` is a minimal triangular Hopf subalgebra and is a group algebra `k[A]` for an abelian subgroup `A≤G`. After a gauge change, arrange `J∈k[A]⊗k[A]`." In the source the order is the reverse: Proposition 3.3 gives only that `H_J` is isomorphic to the group algebra of an abelian group (it is a Hopf subalgebra for the twisted coproduct), Proposition 3.4 replaces `J` by a twist lying in `H_J ⊗ H_J`, and only then does `H_J = ℂ[A]` with `A ≤ G₁` follow ([EG] p. 7, the sentence after Proposition 3.4).

Before the replacement the statement is false. Let `G` be dihedral of order eight, `A` the four-group above, `J' ∈ k[A]⊗k[A]` its nontrivial twist, `x` a unit with `ε(x)=1`, and `J = Δ(x)J'(x⁻¹⊗x⁻¹)`. By cocommutativity `R^J = (x⊗x)R^{J'}(x⁻¹⊗x⁻¹)`, so `H_J = x·k[A]·x⁻¹`. In the two-dimensional representation `k[A]` maps onto the diagonal matrices, while the images of the elements of `G` are monomial, and the only two-dimensional commutative spans of them are three tori. For `x` whose `M₂(k)`-component is not monomial, `x·k[A]·x⁻¹` is none of the three, so it is spanned by no subgroup of `G`.

Repair: "Prove that `H_J` is a minimal triangular Hopf subalgebra of `k[G]^J`, isomorphic to the group algebra of an abelian group. Replace `J` by a twist `Ĵ ∈ H_Ĵ ⊗ H_Ĵ` with `k[G]^J ≅ k[G]^Ĵ` as triangular Hopf algebras; then `H_Ĵ = k[A]` for an abelian subgroup `A ≤ G`."

## R03 (P2) — The routes of 1.1 and 3.3 rest on four theorems that no section of this roadmap, no cited supplier section and no pinned declaration provides

Each is used by the source's proof at the step the README reproduces, and none is on a `*Needs:*` line:

- 1.1, "After a gauge change, arrange `J∈k[A]⊗k[A]`": Proposition 3.4 needs (a) a twist `J' ∈ H_J ⊗ H_J` with the same R-matrix (a special case of Etingof–Gelaki 1998, Theorem 2.1), and (b) that a symmetric twist of `k[G]` is gauge equivalent to `1` (Etingof–Gelaki 2000, Corollary 3.3). Proposition 3.3 needs (c) Radford's self-duality of a minimal triangular Hopf algebra. `HopfBraidingAndDoubles` §1.1 and `QuasiHopfAlgebrasAndTwists` §§2.1–2.2 state none of the three. (b) follows from `NonsymmetricTannakaReconstruction` §4.2 (fibre functors up to gauge) with `MotivesAndAlgebraicCycles` §6.8 (two neutral fibres over an algebraically closed field are isomorphic); 1.1 cites neither. The open roadmap `TriangularHopfClassification` plans (c) in its §2.1 and (b) in its §2.3.
- 3.3, "the unique normal subgroup `V` of its order": the source derives uniqueness from the simplicity of `Sp(V)` over `𝔽₂` for `dim Y ≥ 3` ([EG] p. 10). No roadmap on main or open states that simplicity, and Mathlib at the pin has it only for alternating groups and `PSL₂`.
- 3.3, "for `n≥4`, its small degree gives an independent nonisomorphism witness": this is the Landazuri–Seitz lower bound for projective representations of `Sp_{2n}(2)`, which no roadmap states and the README does not list as a source.

Repair: add each as a target here with its hypotheses and locator (or cite the owner by roadmap and section where one exists) and list it on the `*Needs:*` line of 1.1 or 3.3. For the Landazuri–Seitz remark, the alternative is to state it as a cited fact outside the targets, with the reference added.

## R04 (P2) — `Suggested.lean` states no headline theorem, although several are statable at the pins with the two definitions it already has

The file contains two definitions and three proved closure laws, and no `sorry`. Its docstring explains why Theorem 1.3 cannot be stated (twists, the transgression and `G_b` are absent at the pins, which I confirmed), but the consequences the roadmap is built to reach need none of those carriers. Appended to a copy of the file, with imports for `IsAlgClosed`, `DihedralGroup`, `QuaternionGroup`, `IsSimpleGroup` and `ℂ`, each of these elaborates with `sorry` as its only warning:

    theorem odd_rigid (k : Type u) [Field k] [IsAlgClosed k] [CharZero k]
        (G : Type v) [Group G] [Fintype G] (h : Odd (Fintype.card G)) :
        CategoricallyRigid k G := by sorry
    theorem simple_rigid … [IsSimpleGroup G] : CategoricallyRigid k G := by sorry
    theorem d8_q8 (k : Type u) [Field k] [IsAlgClosed k] [CharZero k] :
        ¬ Isocategorical k (DihedralGroup 4) (QuaternionGroup 2) := by sorry
    theorem exists_nonrigid : ∃ (G : Type) (_ : Group G) (_ : Fintype G),
        ¬ CategoricallyRigid ℂ G := by sorry
    theorem prime_to_char (k : Type) [Field k] [IsAlgClosed k] (p : ℕ) [Fact p.Prime]
        [CharP k p] (G H : Type v) [Group G] [Fintype G] [Group H] [Fintype H]
        (hG : ¬ p ∣ Fintype.card G) (hH : ¬ p ∣ Fintype.card H) :
        Isocategorical k G H ↔ Isocategorical ℂ G H := by sorry

These are Corollary 1.4 (with the case of order twice an odd number stated likewise), Remark 1.5, the existence half of Theorem 1.2 and Theorem 3.10. Repair: state them, each with a docstring and its locator, and keep the docstring's sentence on Theorem 1.3.

## C01 — The three closure laws ask an implementer for nothing

`isocategorical_refl`, `Isocategorical.symm` and `Isocategorical.trans` are proved in the file by the library's identity, inverse and composite monoidal equivalences. As acceptance tests they are already met. If they are kept as sanity checks that the definition is an equivalence relation, say so in a docstring on each.

## C02 — The group `T` of 3.4 is not extraspecial

Section 3.4 says "Build the extraspecial central extension `T` of `V`". In the source `T = (E × ℤ/4)/Γ`, where `E` is the Heisenberg group of order `2^{2n+1}`; `T` has order `2^{2n+2}` and centre `ℤ/4` ([EG] p. 15–16), whereas an extraspecial group has centre of prime order. `E` is the extraspecial group. Write "the central product `T` of the extraspecial group `E` with `ℤ/4`", and say that `Aut₀(T)` is the group of automorphisms fixing the centre pointwise.

## C03 — Section 4.1 asks for gauge equivalence of categorical isomorphisms without saying what the relation is

"Define gauge equivalence and trivial categorical isomorphisms" gives no relation, and the source only calls it obvious ([EG] p. 13). Sections 4.2 and 4.3 depend on it through "trivial". State it: for instance `(J,A,f) ∼ (J^x, A', f∘Ad(x)⁻¹)` for a unit `x` of `k[G₁]` with `ε(x)=1`, and trivial meaning equivalent to a triple with `J = 1`, `A = 1` and `f` induced by a group isomorphism. The triple is written `(A,J,f)` in 4.1 and `(J,A,f)` in 4.2; use one order.

## C04 — The criterion of 4.2 has lost its quantifier

"an isomorphism exists exactly when `J·f⁻¹(J₂)` is gauge equivalent to `J₁`" leaves `J` and `f` free. Theorem 5.2 says: exactly when there exists a categorical isomorphism `(J,A,f) : G₁ → G₂` such that `J·f⁻¹(J₂)` is gauge equivalent to `J₁`.

## C05 — Three locators point beside the place

Strong categorical rigidity (2.1) is defined in §5, in the paragraph before Corollary 5.3, not in Corollary 1.4 or Remark 1.5. The twist `(-1)^⟨v,f'⟩` of 3.1 is in the proof of Lemma 4.2, after Theorem 4.1, not "before Theorem 4.1". "§6.4" in 3.4 is item 4 of §6; the paper also has a Remark 6.4, which is a different statement.

## C06 — The simple-group sentence of 2.1 does not cover cyclic simple groups

"The simple-group conclusion uses absence of a nontrivial proper normal abelian subgroup": for `G = ℤ/p` the subgroup `A = G` is not proper. The conclusion holds because every alternating bicharacter of a cyclic group is trivial (for `ℤ/2`, `⟨Rχ,χ⟩ = −1` for the only isomorphism `R`). Add that clause.

## C07 — Four supplier citations name no section, and one names no roadmap

"`HopfBraidingAndDoubles` ordinary R-matrix API" (1.1) is its §1.1; "projective representations from `InductionRestriction`" (3.3) is its §7.2; the two corresponding bullets of the dependency map likewise. "the relevant algebraic-topology roadmaps" in the dependency map names nothing: name the roadmap and section, or drop the clause, since the `*Needs:*` lines of 1.3 and 3.2 use only Mathlib's `groupCohomology`.

## C08 — The description's list of suppliers is shorter than the README's

The description says the roadmap consumes "`QuasiHopfAlgebrasAndTwists` §2.2 and … `NonsymmetricTannakaReconstruction` §§4.2–4.3". The README also consumes `QuasiHopfAlgebrasAndTwists` §2.1, `NonsymmetricTannakaReconstruction` §§2.2 and 4.1, `HopfBraidingAndDoubles` and `InductionRestriction`. Add them.

## N01 — Lean form

The three `letI` lines in the proofs of `Isocategorical.symm` and `Isocategorical.trans` raise a style warning each (`let` is asked for in a proof of a proposition), so the file does not build with `sorry` as its only warning. The three theorems have no docstring.

## N02 — Text that is not timeless

The "Authorship and sources" paragraph (a name, an e-mail address, the tools used) is process narrative in a README; credit belongs in the pull request. In 1.3, "The current Mathlib … does not yet identify" dates the text: "At the pin, Mathlib does not identify `H²(K,A)` with extension classes" says the same as a fact.

## N03 — Two Checks that would earn their place

The README has no Check. Two candidates: (i) the dihedral group of order eight with its four-subgroup, where an admissible datum exists and `G_b ≅ G`, which separates "has a datum" from "is not rigid" (the wrong reading of Corollary 1.4 as an equivalence fails here); (ii) for `Isocategorical`, that the definition does not ask the functor to be `k`-linear and need not: a monoidal equivalence is semilinear for the automorphism `σ` it induces on `End(𝟙) = k`, and composing with base change along `σ⁻¹` gives a linear one.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `Isocategorical`, `CategoricallyRigid` | trivial group; `ℤ/4` vs `(ℤ/2)²`; non-linear functors | identity equivalence; pointed categories on non-isomorphic dual groups; `F(a·f)=σ(a)F(f)`, untwist by `σ⁻¹` | matches Def 1.1 | N03 |
| 0.2 Hopf-twist criterion | `J=1` | `k[G₁]≅k[G₂]` Hopf ⇒ group iso ⇒ equivalence | matches Lemma 3.1 | none |
| 1.1 support | dihedral order 8, `J=Δ(x)J'(x⁻¹⊗x⁻¹)` | `H_J = x·k[A]·x⁻¹`, not a span of a subgroup for non-monomial `x` | false as ordered | R02; R03 |
| 1.2 reduction | odd part, `J₁'(x,y)=R₁(x/2,y)` | `R₁(y/2,x)⁻¹R₁(x/2,y)=R₁(x/2,y)²=R₁(x,y)` | matches Lemma 3.6 | none |
| 1.3 transgression | cocycle identity with left action | `b̃=(δz)⁻¹` in `C²(K,k[A]ˣ)`; `Δ(b̃)(b̃⁻¹⊗b̃⁻¹)=J^{gh}J⁻¹/(J^gJ⁻¹·(J^hJ⁻¹)^g)=1` | matches (1)–(2), Lemma 3.7 | none |
| 1.4 `G_b` | `b̃` trivial; grouplikes | `G_b=G`; `Δ_J(γ)=Δ(z)(z⁻¹γ⊗z⁻¹γ)` | matches (3), §3 | none |
| 1.5 classification | dihedral order 8: `A=1` and `A=V₄` | both give `G_b ≅ G`; `|A|` = 1 vs 4 | surjective, not injective | R01 |
| 2.1 rigidity | odd order; `2·odd`; `ℤ/2`, `ℤ/p`; quaternion | `4^m ∤ |G|`; `⟨Rχ,χ⟩=−1`, `ζ^c≠1`; order-4 normal subgroups cyclic | matches Cor 1.4, Rem 1.5 | C05, C06 |
| 2.2 change of characteristic | `p=2` | orders odd, both sides reduce to isomorphism | matches Thm 3.10 | none |
| 3.1 affine datum | `J((v,f),(v',f'))=(−1)^⟨v,f'⟩` | `J/J₂₁=(−1)^{⟨v,f'⟩+⟨v',f⟩}`, diagonal value `1` | symplectic form | C05 |
| 3.2 nontriviality | `n=1,2` | `Y≅Y*` as `GL(Y)`-modules, Lemma 4.5 fails; `n≥3` needed | matches Thm 4.1, 4.2–4.5 | none |
| 3.3 nonisomorphism | `n=2`, `n=3` | `Sp₄(2)=S₆` not simple; `Sp₆(2)` has a 7-dimensional representation `< 2³` | `n≥3`, `n≥4` as stated | R03 |
| 3.4 intrinsic model | order and centre of `T` | `2^{2n+2}`, `ℤ/4` | not extraspecial | C02 |
| 4.1 categorical isomorphisms | `J=1` | `A=1`, `f` a group isomorphism | matches Def 5.1 | C03 |
| 4.2 Hopf criterion | `J₂=1` | `φ:k[G₁]^{J₁}→k[G₂]`, `ψ` to `k[G₁]^J` | matches Thm 5.2 | C04 |
| 4.3 strong rigidity | `G₁` strongly rigid | maximal rank forces `A=1`, `J=1` | matches Cor 5.3 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NonsymmetricTannakaReconstruction §4.1 | yes | partly | the comparison with neutral reconstruction; uniqueness of the fibre is MotivesAndAlgebraicCycles §6.8 |
| 0.2 | QuasiHopfAlgebrasAndTwists §2.2 | yes | yes | twisted Hopf algebra and module equivalence |
| 0.2 | NonsymmetricTannakaReconstruction §§2.2, 4.2–4.3 | yes | yes | reconstruction; every fibre functor is a cocycle twist; `Fun(G,k)_σ=(k[G]^J)^∨` |
| 1.1 | HopfBraidingAndDoubles (no section) | §1.1 | yes for R-matrices; no for minimality | R03, C07 |
| 1.1 | QuasiHopfAlgebrasAndTwists §§2.1–2.2 | yes | yes | gauge comparison and `R^J` transport |
| 3.3 | InductionRestriction (no section) | §7.2 | yes | C07 |
| 4.2 | QuasiHopfAlgebrasAndTwists §2.2 | yes | yes | exact ordinary gauge comparison |

- Source locators checked against the text: 24 in [EG] (arXiv v1), 1 in [EGNO] (§9.18.1).
- Library declarations opened at the pin: `CategoryTheory.Equivalence.inverseMonoidal` (Mathlib/CategoryTheory/Monoidal/Functor.lean); the extension-class statement is a TODO in Mathlib/GroupTheory/GroupExtension/Defs.lean; `IsSimpleGroup` instances only for alternating groups and `PSL₂`.
- Cross-roadmap citations resolved: 7 (table above). Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`.
- Elaboration: the file elaborates with three style warnings and no `sorry`; `#check @name` on the five declarations, no binder lost; the five probe statements of R04 elaborate.
- Nothing outside the folder is changed.
- Downstream use: Theorem 1.3, 7 clauses: finite `G` → Mathlib; `A ◁ G` abelian of order `2^{2m}` → Mathlib; invariant skew `R` → Conventions; `τ` → 1.3; `G_b` → 1.4; isocategorical → 0.1 and `Isocategorical`; "obtained this way" → 1.5 (R01). Not in Lean; the docstring's reason holds at the pins.
- Downstream use: Corollary 1.4, 3 clauses: order or simplicity → Mathlib; `CategoricallyRigid` → 0.1; ground field → Conventions. Statable, absent (R04).
- Downstream use: Theorem 1.2, 4 clauses: `Sp(V) ⋉ V` → 3.1; `G_b` → 1.4; isocategorical → 1.5; not isomorphic → 3.2–3.3 (R03). Existence form statable, absent (R04).

Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, TriangularHopfClassification (open), HopfCentralQuotients (open), GenericQuantumGroupTensorCategories; minimal triangular parts and the symmetric-twist theorem are owned by TriangularHopfClassification §§2.1 and 2.3 (R03); isocategorical groups are stated nowhere else.

Source independence: 20 passages compared with 2 sources, none shared beyond formulas; largest share EG, 16 of 17 source lines; contents compared with EG: independent (its §2 is left to suppliers, its §6 is merged into Layer 3 ahead of its §5).

Research link: the headline targets are Theorems 1.2, 1.3 and 5.2 of Etingof–Gelaki (2001), taken up in Etingof–Gelaki–Nikshych–Ostrik (2015) §9.18.1 beside examples of Davydov and Izumi–Kosaki, and used for Hopf isomorphisms of triangular semisimple Hopf algebras; rests on both texts as read.

Scope: mainstream mathematics — Etingof–Gelaki, Internat. Math. Res. Notices 2001, no. 2, 59–76 (venue read in the bibliography of EGNO, text in arXiv v1); EGNO, Tensor Categories, AMS 2015, §9.18.1 (authors' final version). No cited author matches the pull request's author; the lowest rung is Mathlib's `FDRep`.

## Not verifiable

- The numbering of the published version of [EG]: only arXiv v1 was read; the README cites both without saying whose numbering it uses.

## Source issues

- **Misprint** in EG at §5, the paragraph after Definition 5.1, p. 13: the source says a trivial categorical isomorphism is a triple whose first two entries are `1` and `J`; it should be the order of the definition, twist then subgroup, both trivial; affects nothing.

## For the human reviewers

- none
