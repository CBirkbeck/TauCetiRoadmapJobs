# Review of DiagonalNicholsAlgebrasAndPointedGeneration (pull request #6822 at e03c70e)

**Verdict:** needs changes

**Summary.** Changes are needed. The mathematics that is stated checks out against Angiono's paper (Lemma 3.2, Theorems 3.1, 4.13 and 4.15) and the worked examples compute correctly, but the central definition, the relation family of §2.1, is not stated in the roadmap; §2.3 asks for a computational procedure; `Suggested.lean` states none of the headline theorems although the pointed-generation theorem is statable at the pins; §0.2 plans, without a citation, objects that QuantumEnvelopingAlgebras §1.0 owns in the symmetric case; and one supplier is cited for what it does not state. There are five findings, three small corrections and two format notes; two points are left for the human reviewers.

## R01 (P2) — §2.1 does not state the relation family it defines, so the presentation theorem of §2.2 has no statement in the roadmap

An implementer cannot write down the ideal of §2.2 from the README: 26 of the 29 families are given only by a TeX label of the source and a nickname ("Special rank-three commutator", "First super F4 relation"), with neither the relation nor its guard. The labels are not printed in the paper; a reader holding arXiv:1104.0268v4 sees equations (40)–(68) of Theorem 3.1 (Ang11 lines 617–751), which I matched to the 26 rows in order. The gap already bites inside the roadmap: §4.2 (line 333) says the extra relation "has exactly the relacion vertice -1 guard", and that guard, `q_jj = −1`, `q̃_ik = q̃_ij q̃_kj = 1`, `q̃_ij ≠ −1` (equation (44)), appears nowhere in the README.

The smallest change: give each row its relation and its guard in the roadmap's own notation (the formulas are forced by the mathematics and may be written out), and replace the label column by the printed locator "Theorem 3.1, (43)" … "(68)"; the first three families are (40)–(42). The two bracket ambiguities the text mentions are in (50) and (67).

## R02 (P2) — §2.3 makes a verification procedure and remote computation a target

A roadmap states mathematics, not executable procedures. Lines 247–250 ask for "an actual terminating relation/reflection verification procedure for finite root inputs and its correctness" and add that "Heavy table checks and computations run remotely". The first is an algorithm with a correctness proof; the second describes how work is carried out, not a result.

Replace the two sentences by the theorem the procedure would rest on, for example: for a bicharacter with finite root system the set of reflected bicharacters is finite, and each relation of §2.1 is a homogeneous identity in one fixed multidegree, so that membership in the Nichols ideal is decided in a finite-dimensional graded piece. Delete the sentence about remote computation.

## R03 (P2) — `Suggested.lean` states no headline theorem, although the pointed-generation theorem is statable at the pins

The file is the acceptance test, and it tests nothing the roadmap exists for: its eight declarations concern a product of powers, a geometric sum and `uv − q·vu`. The headline of §3.3 needs only carriers that exist at the pins: Mathlib `HopfAlgebra`, `IsGroupLikeElem`, `Coalgebra.IsSkewPrimitiveElem` (`Mathlib/RingTheory/Coalgebra/Primitive.lean`) and Tau Ceti `TauCeti.Subcoalgebra` (`TauCeti/Algebra/Coalgebra/Subcoalgebra/Basic.lean`). The following elaborates against the pinned libraries with `sorry` as its only warning:

```lean
def IsPointedCoalgebra (k H : Type*) [Field k] [AddCommGroup H] [Module k H]
    [Coalgebra k H] : Prop :=
  ∀ D : TauCeti.Subcoalgebra k H, IsAtom D → Module.finrank k D.carrier = 1

theorem pointed_generation (k H : Type*) [Field k] [IsAlgClosed k] [CharZero k] [Ring H]
    [HopfAlgebra k H] [FiniteDimensional k H] (hp : IsPointedCoalgebra k H)
    (hab : ∀ g h : H, IsGroupLikeElem k g → IsGroupLikeElem k h → g * h = h * g) :
    Algebra.adjoin k ({a : H | IsGroupLikeElem k a} ∪ {a : H | ∃ g h : H,
      IsGroupLikeElem k g ∧ IsGroupLikeElem k h ∧
        Coalgebra.IsSkewPrimitiveElem k g h a}) = ⊤ := by
  sorry
```

State it (in this or a better form), and let the module docstring name the two headlines that are not statable and what each lacks: the presentation theorem of §2.2 and the rigidity theorem of §3.2 need the Yetter–Drinfeld category and the Nichols quotient, which neither pinned library declares.

## R04 (P2) — §0.2 plans the pairing-radical quotient and skew derivations that QuantumEnvelopingAlgebras §1.0 owns for symmetric bicharacters, and does not cite it

Two roadmaps would build the same object with no stated relation between them. On main, QuantumEnvelopingAlgebras §1.0 takes a symmetric bicharacter `χ` on the root lattice, builds the twisted coproduct on the free algebra, the bilinear form with `B(θᵢ,θⱼ) = δᵢⱼ`, its radical `J`, the quotient `f = T/J`, and the left and right skew derivations with their `χ`-Leibniz rules. §0.2 here (lines 79–86) plans "braided Leibniz derivations" and "the paired positive/negative Hopf pairing and its radical description of the Nichols ideal" for a general bicharacter; when `q_ij = q_ji` this is the same algebra and the same derivations. The roadmap never names QuantumEnvelopingAlgebras.

Keep the general (non-symmetric) construction, cite QuantumEnvelopingAlgebras §1.0 in the `*Needs:*` line of §0.2 and in the supplier contracts, and add the comparison as a target: for symmetric `χ` the Nichols algebra `B(V)` with its pairing and derivations is `f` of that section. The same sentence would settle §1.4 against QuantumEnvelopingAlgebras §2.1 (braid automorphisms for a Cartan datum).

## R05 (P2) — HopfBraidingAndDoubles §§3.1–3.2 is cited for conventions it does not state

§0.2 lists HopfBraidingAndDoubles §§3.1–3.2 in its `*Needs:*` line and the supplier contracts say it "supplies Yetter–Drinfeld, braided tensor-Hopf and finite-double conventions". On main, §3.1 constructs the Drinfeld double of a finite-dimensional Hopf algebra and §3.2 proves `Rep_fd(D(H)) ≃ Z(Rep_fd(H))` and compares with a Yetter–Drinfeld model it takes from NonsymmetricTannakaReconstruction §5.4. Neither states a braided tensor Hopf algebra, and the Yetter–Drinfeld category and its braiding `c(v ⊗ w) = v₋₁·w ⊗ v₀` are defined in NonsymmetricTannakaReconstruction §5.4; the braided tensor Hopf algebra `T(V)` is CoalgebraFiltrationsAndChevalley §3.1, which §0.2 already cites.

In §0.2 drop the HopfBraidingAndDoubles citation or say what is used from it, cite NonsymmetricTannakaReconstruction §5.4 for the Yetter–Drinfeld conventions (in §0.1 and §3.2 as well), and reduce the contract sentence to what §§3.1–3.2 supply: the finite double and its cross relation, used in §0.3 for comparison only.

## C01 — The five theorems of `Suggested.lean` each close in one tactic

On a copy of the file, `latticeBicharacter_add_left` and `_add_right` close by `simp [latticeBicharacter, add_mul, zpow_add, Finset.prod_mul_distrib]` (with `mul_add` for the second), `quantumInteger_geometric` by `exact mul_geom_sum q n` (Mathlib `Mathlib/Algebra/Ring/GeomSum.lean`), `quantumInteger_one` by `simp [quantumInteger]`, and `braidedCommutator_one` by `simp [braidedCommutator, sub_smul, Algebra.algebraMap_eq_smul_one]`. As targets they ask an implementer for nothing. Mark them as sanity checks of the three definitions, or move them to the README as Checks of §§0.1–0.3.

## C02 — Several targets say "prove" of statements the cited suppliers already state

§3.3 asks to "Prove Prim(R)=R₁" and to transport generation of `gr H` to `H` through the coradical filtration; CoalgebraFiltrationsAndChevalley §3.2 and §3.3 state both, and the contracts here say so. §4.1 asks to prove that the one-generator Nichols algebra is `k[x]/(x^N)` with its `q`-binomial coproduct, that `q = 1` gives `k[x]`, and that its bosonization is the Taft algebra; HopfologicalAlgebra §7.3 states the first and third and has the second as a Check. §4.3 constructs `k[x]/(x^p)` in characteristic `p`, which is a Check of CoalgebraFiltrationsAndChevalley §3.3. Write "use" with the citation in each place, and keep as targets only what is new (the graded-dual comparison, the quantum linear space, the comparison of the two liftings).

## C03 — Several locators cannot be followed by a reader of the papers

§1.3 names three papers without a theorem: the statements are Theorem 4 with Figure 1 of arXiv:math/0412458 (rank two), Theorem 12 with Table 2 of arXiv:math/0509145 (rank three; the example of §4.2 is row 8 there), and Theorem 16 of arXiv:math/0605795 (rank four; its introduction names Theorems 16 and 19 as the main results). §1.4 cites "the diagonal Lusztig-operator reference", which the References do not list; Angiono's Theorem 2.9 takes it from Heckenberger, *Lusztig isomorphisms for Drinfel'd doubles of bosonizations of Nichols algebras of diagonal type*, J. Algebra 323 (2010), Lemma 6.5 and Theorem 6.12. "Kharchenko and Rosso PBW references as cited in arXiv:1104.0268v4" should name them (Kharchenko, Algebra and Logic 38 (1999); Rosso's Lyndon-word texts). The TeX labels in §§3.1–3.3 ("label Lema:minimal es primitivo", "label thm:generationdegree") are not printed in the paper; the theorem numbers beside them suffice.

## N01 — Two phrases in Layer 4 read ambiguously

In §4.1 the condition "`q̃_ij=1`" for a quantum linear space is meant for `i ≠ j`. In §4.2 "four odd heights 2 and two even heights 5" means four odd roots of height 2 and two even roots of height 5.

## N02 — The Lean names and the README do not refer to each other

None of the eight declaration names appears in the README, and the module docstring has no title line and does not say that the file states headline theorems against the pinned APIs.

## Questions for the author

- §4.3 says the odd-dimensional nonabelian case is known and "requires the separate rack/solvable-group classification". Which paper is meant (the sibling roadmaps cite arXiv:2411.02304)? The README gives no reference, so I could not check the sentence.
- §2.2 says that "removing Cartan root powers produces a different pre-Nichols algebra". Is the intended target that this quotient is infinite-dimensional with the same root system (Angiono's intermediate algebra before Proposition 3.26)? The README does not say which statement is to be proved.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 lattice bicharacter `χ(α,β)=∏ q_ij^(α_i β_j)` | basis vectors; asymmetric `q_12≠q_21` | `χ(α_i,α_j)=q_ij`; both additivity laws close by `simp` | sound | C01 |
| 0.1 Yetter–Drinfeld realization `q_ij=χ_j(g_i)` | `c(x_i⊗x_j)=g_i·x_j⊗x_i` | `=χ_j(g_i)x_j⊗x_i`; agrees with Ang11 line 2600 | sound | R05 (owner of the convention) |
| 0.2 braided calculus, pairing radical | symmetric `q` | coincides with `f=T/J` of QuantumEnvelopingAlgebras §1.0 | duplicate in symmetric case | R04 |
| 0.3 `m_ij` least `n` with `(n+1)_(q_ii)(1−q_ii^n q̃_ij)=0` | `q_ii=−1`; `q_ii q̃_ij=1` | `m=1` in both; equals Ang11 (17) | sound | none |
| 1.1 reflections `s_i(α_j)=α_j−a_ij α_i` | Ang11 Def. 1.16, (17) | same formula; Cartan matrix changes with the object | sound | none |
| 1.2 Hilbert series `∏_α Σ_(r<N_α) t^(rα)` | one root, `q` of order `N`; `q=1` | `1+…+t^(N−1)`, dim `N`; `1/(1−t)`, infinite | sound | none |
| 1.3 classification | Hec04 Thm 4; Hec05 Thm 12; Hec06 Thm 16 | all over characteristic 0, up to twist equivalence; §4.2 example is Hec05 Table 2 row 8 | supported; no theorem numbers given | C03 |
| 1.4 Cartan vertex `q_pp^(−a_pj) q̃_pj=1` | Ang11 Def. 2.6 | identical condition; `O(χ)` as orbit of Cartan simple roots | sound | none |
| 2.1 relation family | Ang11 Thm 3.1 (40)–(68) | 29 families; 26 table rows match (43)–(68) in order; 5 alternatives in (48), 2 in (46), (59) | count right; statements absent | R01 |
| 2.2 presentation theorem | Ang11 Thm 3.1, hypothesis "root system finite" | README hypothesis the same; ideal depends on §2.1 | not statable from README | R01 |
| 2.3 presentation API | lines 247–250 | a procedure and remote computation | not a mathematical target | R02 |
| 3.1 minimal kernel element is primitive | Ang11 Lemma 3.2; least missing generator of degree `k` | kernel vanishes below `k`, so mixed terms of `Δ(x)` vanish | sound | none |
| 3.2 pre-Nichols rigidity | Ang11 Thm 4.13; root power `x_α^N` | `χ(Nα,Nα)=q_α^(N²)=1`; source also needs `S(0)=k`, generation by `S(1)`, Γ finite abelian: all present | sound | none |
| 3.3 pointed generation | Ang11 Thm 4.15; probe Lean statement | elaborates with `IsAlgClosed`, `CharZero`, `FiniteDimensional`, abelian grouplikes | sound; absent from Lean | R03 |
| 4.1 one generator, quantum linear space | `q` order `N`; `q=1`; `q̃_ij=1`, `i≠j` | dim `N`; `k[x]`; dim `∏N_i` | sound; partly supplier's | C02, N01 |
| 4.2 `A₂` at odd `N` | `q_ii=q²`, `q̃_12=q⁻²` | `q_ii^(a_12)=q̃_12`; root `α₁+α₂` has `χ=q²`; dim `N³` | sound | none |
| 4.2 rank-three super example, `q⁵=1` | six roots | self-braidings `q,−1,q⁻¹,−1,−1,−1`; heights `5,2,5,2,2,2`; dim `400`; guard of (44) holds, `q̃_12=q⁻¹≠−1` | sound | R01 (guard not in README), N01 |
| 4.3 liftings over `ℤ/4` | `x²=μ(1−g²)`, `Δx=x⊗1+g⊗x`, `gx=−xg` | `Δ(x²)=x²⊗1+g²⊗x²` since `xg+gx=0`; `1−g²` has the same coproduct shape; `χ²=1`, `g²≠1` | sound | none |
| Lean: five theorems | one tactic each | all five close | padding | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | HopfologicalAlgebra §7.3 | yes, main | yes | bicharacter-braided graded category |
| 0.1 | CoalgebraFiltrationsAndChevalley §3.1 | yes, open head | yes | left-left Yetter–Drinfeld conventions via NonsymmetricTannakaReconstruction §5.4 |
| 0.2 | CoalgebraFiltrationsAndChevalley §3.1 | yes, open head | yes | `T(V)`, `B(V)`, canonical quotient |
| 0.2 | HopfBraidingAndDoubles §§3.1–3.2 | yes, main | no | finite double only; R05 |
| 0.3 | HopfBraidingAndDoubles §§3.1–3.2 | yes, main | partly | finite double and cross relation, for comparison |
| 3.2 | CoalgebraFiltrationsAndChevalley §3.1 | yes, open head | yes | canonical `R→B(V)` for degree-one-generated `R` |
| 3.3 | CoalgebraFiltrationsAndChevalley §§1.1, 3.1–3.3 | yes, open head | yes | pointedness, `gr H≅R#k[G]`, `Prim(R)=R₁`, filtered generation; C02 |
| 4.1 | HopfologicalAlgebra §7.3 | yes, main | yes | `k[d]/(d^N)`, Taft bosonization; C02 |
| 4.1 | CoalgebraFiltrationsAndChevalley §3.2 | yes, open head | yes | bosonization of the diagram |
| 4.3 | CoalgebraFiltrationsAndChevalley §3.3 | yes, open head | yes | characteristic-`p` Check, generation hypotheses |

- Downstream use: pointed generation (§3.3; Summary and Ang11 Thm 4.15), 6 clauses: field alg. closed of char. 0 → Conventions; finite-dimensional Hopf algebra → Mathlib; pointed → CoalgebraFiltrationsAndChevalley §1.1 (in Lean: atoms of `TauCeti.Subcoalgebra`); abelian grouplikes → Mathlib `IsGroupLikeElem`; skew primitives → Mathlib `Coalgebra.IsSkewPrimitiveElem`; generated as an algebra → Mathlib `Algebra.adjoin`. Statable; R03.
- Downstream use: presentation of `B(V)` (§2.2; Ang11 Thm 3.1), 4 clauses: diagonal braided vector space → §0.1; finite root system → §1.1; `B(V)` → CoalgebraFiltrationsAndChevalley §3.1; the relation family → §2.1, which does not state it (R01).
- Downstream use: rigidity (§3.2; Ang11 Thm 4.13), 5 clauses: Γ finite abelian → statement; Yetter–Drinfeld category → NonsymmetricTannakaReconstruction §5.4 through CoalgebraFiltrationsAndChevalley §3.1 (R05); `S₀=k`, generated by `S₁` → statement; finite-dimensional → statement; canonical map to `B(V)` → CoalgebraFiltrationsAndChevalley §3.1.
- Source locators checked against the text: 14 (Ang11 Thm 3.1 with all 29 equations, Lemma 3.2, Def. 2.6, (17), Defs 1.16–1.17, Def. 2.1, Thm 2.9, Prop. 4.1, Lemmas 4.2–4.12 headings, Thms 4.13, 4.15; Hec04 Thm 4; Hec05 Thm 12 and Table 2 row 8; Hec06 Thm 16).
- Library declarations opened at the pin: `Coalgebra.IsSkewPrimitiveElem` and `Coalgebra.skewPrimitive` (`Mathlib/RingTheory/Coalgebra/Primitive.lean`), `IsGroupLikeElem` (`Mathlib/RingTheory/Coalgebra/GroupLike.lean`), `mul_geom_sum` (`Mathlib/Algebra/Ring/GeomSum.lean`), `TauCeti.Subcoalgebra` (`TauCeti/Algebra/Coalgebra/Subcoalgebra/Basic.lean`), `TauCeti.quantumInteger` (`TauCeti/QuantumGroups/QuantumInteger/Basic.lean`; the symmetric quantum integer, a different object from the sum of §0.3). No declaration named for Nichols algebras, Yetter–Drinfeld modules, coradicals or Taft algebras at either pin.
- Cross-roadmap citations resolved: 10 (table above); QuantumEnvelopingAlgebras §§0.2, 1.0, 1.5 and NonsymmetricTannakaReconstruction §5.4 read on main for ownership.
- Dependency check: `depcheck: 42 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. The one supplier not on main, CoalgebraFiltrationsAndChevalley, is an open pull request adding a new roadmap and is named in the description.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warnings (five). `#check`-level comparison of the eight elaborated types with the file: no section binder lost; nothing changed. One-tactic probe: all five theorems close.
- No change outside the roadmap folder; no `set_option`, no sorried data.
- Overlap check: read ArithmeticNicholsRigidity, PrincipalDiagonalHopfLiftings, NicholsObstructionsAndIntegralReduction, OddOrderNicholsSupport, ReducedYetterDrinfeldPrimeRibbonCategories, CoalgebraFiltrationsAndChevalley, HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, HopfologicalAlgebra, QuantumEnvelopingAlgebras; `B(V)` for arbitrary Yetter–Drinfeld modules: CoalgebraFiltrationsAndChevalley §3.1; Yetter–Drinfeld category: NonsymmetricTannakaReconstruction §5.4; symmetric pairing-radical half and its skew derivations: QuantumEnvelopingAlgebras §1.0 (R04); diagonal roots, presentation, characteristic-zero rigidity and abelian generation: this roadmap, which the four later Nichols roadmaps cite as supplier (ArithmeticNicholsRigidity §§0.2 and 4.1 restate the minimal-kernel lemma and the graded-dual argument at another generality, to be settled in that roadmap); Cartan graphs for tuples of simple Yetter–Drinfeld modules in any characteristic: NicholsObstructionsAndIntegralReduction §2.1, which disclaims the diagonal characteristic-zero case.
- Source independence: 12 passages compared with 4 sources (Ang11, Hec04, Hec05, Hec06), none shared beyond formulas and standard names; largest share Ang11, 10 of 15 locators; contents compared with Ang11 (1 Preliminaries: PBW, Weyl groupoids, relations; 2 Lusztig isomorphisms; 3 presentation; 4 generation): independent. Layer 0 puts doubles before roots, Layer 1 adds the classification from other sources, Layer 4 is the roadmap's own; the order presentation → rigidity → generation is forced by the `*Needs:*` lines of §§2.2, 3.2 and 3.3. The table of §2.1 follows the enumeration of Theorem 3.1, as a catalogue of that theorem must.
- Research link: The headline targets are Angiono (arXiv:1104.0268v4) Theorems 3.1 and 4.15, the abelian case of the Andruskiewitsch–Schneider generation conjecture, resting on Heckenberger's classification of arithmetic root systems (2005–2009); they feed the lifting method for pointed Hopf algebras. Rests on the README's references and on Ang11's introduction.

## Not verifiable

- EGNO §§5.11 and 8.25 (References): cited as motivation only; not reopened in this review.
- Angiono arXiv:1008.4144 and the Kharchenko and Rosso texts (§1.2): cited as proof routes; only the statements Ang11 quotes from them (Theorems 1.13, 1.25) were read.
- Heckenberger's Theorem 19 of arXiv:math/0605795 (rank above four): the introduction names it; the statement itself was not read.
- The sentence of §4.3 on the odd-dimensional nonabelian case: no reference given.

Automatic checks set aside as false positives: the word "catalogue" in §2.1 (line 221) names the list of relations of Theorem 3.1, not a working document, so it is not process residue.

## Source issues

- **Misprint** in Ang11 at Theorem 3.1, equation (50), printed page 14: the source says the outer bracket has entries written without a separating comma; it should be the braided commutator of `[x_ijk, x_j]_c` with `x_j`; affects nothing.
- **Misprint** in Ang11 at Theorem 3.1, equation (67), printed page 16: the source says the inner bracket of `x_iiij` with `x_iij` carries no subscript `c`; it should be a braided commutator like the outer one; affects nothing.

## For the human reviewers

- Dependency: every layer rests on CoalgebraFiltrationsAndChevalley, which is not on main (open pull request, same author); the description says so. This roadmap cannot merge before it.
- Scope of sources: the PBW route of §1.2 cites Rosso's Lyndon-word work through Angiono; Ang11's bibliography lists it as a 1999 talk and a 2003 preprint, not a refereed publication.
