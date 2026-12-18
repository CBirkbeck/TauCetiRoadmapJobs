# Review of TensorCategorySemisimplificationFunctoriality (pull request #7028 at 4acce29)
**Verdict:** needs changes

**Summary.** Changes are needed: nine findings. Three statements lack a hypothesis and fail on small instances (the comparison functor of 3.1 without `|L|` invertible, the dimension identity of 4.1–4.2 without the dimension-scaling assumption, the reverse implication of 2.2 for a splitting as 0.2 defines it), two sentences assert false mathematics (the composite in the Conventions, the variance in 2.3), 1.1 cites a roadmap that does not exist, 3.3 plans again what TensorGroupActionsAndEquivariantization §1.1b states, several prerequisites have no owner, and `Suggested.lean` states none of the headline theorems although two are statable at the pins. There are six small corrections and two format notes; the humans are asked about the venue of the main source and about how closely the layers track it.

## R01 (P1) — 1.1 needs a roadmap `TannakaReconstruction` that exists nowhere.

An implementer of 1.1 is sent to a supplier that is not there, and the merge order built from the needs lines loses the real edge. The `*Needs:*` line of 1.1 (line 91) names `TannakaReconstruction`; there is no roadmap of that name on main, among the open roadmap pull requests, or in the merge order. The roadmaps on main that hold this material are TannakianCategories (§1.2 recovers the group from the fibre functor, §2.2 is the reconstruction theorem `C ≃ Rep(Aut^⊗(ω))`, §3.1 has `Rep_k(G)` neutral) and NonsymmetricTannakaReconstruction. Replace the name by `TannakianCategories §§1.2 and 2.2` (or the sections actually used), and give the section of NonsymmetricTannakaReconstruction on the same line.

## R02 (P2) — The comparison functor of 3.1 does not exist without `|L| ≠ 0` in `k`.

3.1 asks to construct `overline(C^L) ⥤ C̄^L` for any finite group acting by spherical functors, and only 3.2 assumes `|L|` invertible. Take `C = Vec_k` with `char k = p ≥ 5` and `L = ℤ/p` acting trivially. Then `C^L = Rep_k(ℤ/p)`, so `overline(C^L) = Ver_p`, while `C̄^L = Rep_k(ℤ/p)`. The forgetful functor `Rep_k(ℤ/p) → Vec_k` sends the identity of the regular representation, which is negligible (its endomorphisms are multiplications by `x = Σ a_g g`, of trace `p·a_e = 0`), to the identity of `k^p`, which is not negligible in `Vec_k`; and no `k`-linear monoidal functor `Ver_p → Rep_k(ℤ/p)` exists at all, since composing with the forgetful functor would give a fibre functor on a fusion category with non-integer Frobenius–Perron dimensions. The source constructs the functor inside the proof of Proposition 3.15, by the average over `L` ([EO] p. 13). Keep in 3.1 the descent of the action to `C̄` (true as stated) and move the construction of the comparison functor under the hypothesis `|L| ≠ 0`, in 3.1 or 3.2; the instance above is a ready negative-control Check.

## R03 (P2) — 4.1 and 4.2 deduce `dim F(Y) = dim Y` and `Tr(I(h)) = d·Tr(h)` from `d ≠ 0` alone; both need `I` dimension-scaling.

4.1 defines "dimension-scaling" but never assumes it: "If `d≠0`, deduce `dim(F(Y))=dim(Y)`", and 4.2 opens "Under §4.1". Without the assumption both fail. Let `C = D = Vec_{ℤ/2}` over a field of characteristic not 2, `C` with the standard spherical structure (dimensions `1, 1`) and `D` with the one twisted by the sign character (dimensions `1, −1`), `F = I = Id`. Then `d = dim_C(𝟙) = 1 ≠ 0`, but for the odd line `g`: `dim_D(F(g)) = −1 ≠ 1 = dim_C(g)`, and `Tr_C(I(id_g)) = 1 ≠ −1 = d·Tr_D(id_g)`. Proposition 3.20 and Lemma 3.21 of [EO] assume `I` dimension-scaling. Write the hypothesis into the deduction of 4.1 ("if `d ≠ 0` and `I` is dimension-scaling") and into the first sentence of 4.2.

## R04 (P2) — 2.3 says a tensor functor on corepresentations is contravariant in the Hopf-algebra map; it is covariant.

A reader who follows the sentence builds the functor in the wrong direction. For a Hopf algebra map `f : H' → H`, an `H'`-comodule `(M, ρ)` becomes an `H`-comodule by `(id ⊗ f) ∘ ρ`, so `f` induces `Corep(H') ⥤ Corep(H)`: covariant. Here the surjection `H̄ → H` induces `Corep(H̄) ⥤ Corep(H)`, which is the splitting `S*`. What is contravariant is the passage from group homomorphisms to Hopf algebra maps (`G = Spec H`). Replace the sentence (lines 167–168) by: "The map `s : H̄ → H` induces `Corep(H̄) ⥤ Corep(H)` by corestriction, and this functor is the splitting; the semisimplification functor goes the other way and is not induced by a Hopf algebra map."

## R05 (P2) — The Conventions give the splitting equation with the composite reversed, contradicting 0.2.

The third convention (lines 32–33) says a splitting has "`S ⋙ S*` interpreted in diagrammatic order as the identity on `C̄`". In diagrammatic order `S ⋙ S*` is `C ⥤ C̄ ⥤ C`, an endofunctor of `C`, and 0.2 says of exactly this composite that it "need not be the identity". The composite that is isomorphic to the identity of `C̄` is `S* ⋙ S`, as 0.2, 1.1 and the Lean structure have it. Change the convention to `S* ⋙ S ≅ 𝟭 C̄`.

## R06 (P2) — The reverse implication of 2.2 uses `S*(X̄) ≅ X`, which the splitting of 0.2 does not give.

The stated route applies `S*` to `X̄ ⊗ Ȳ ≅ T̄` and reads off `X ⊗ Y ≅ T`. That needs `S*(X̄) ≅ X` for every indecomposable `X` of nonzero dimension. From `S* ⋙ S ≅ Id` one gets only `S*(X̄) ≅ X ⊕ N_X` with `N_X` a sum of zero-dimensional indecomposables; applying `S*` then gives `Z ⊕ T ⊕ (terms with N_X, N_Y) ≅ ⊕ (T_i ⊕ N_{T_i})`, which Krull–Schmidt does not contradict. 0.2 says expressly that a section is only a section, and no target proves `N_X = 0`. Theorem 3.1 of [EO] lists the property among those of the splitting, and its Remark 3.9 speaks of a splitting "with the properties stated in Theorem 3.1"; the proof of Corollary 3.11 uses it silently. Either put the property into condition 2 of 2.2 ("a monoidal splitting with `S*(X̄) ≅ X` for every indecomposable `X` of nonzero dimension", which the splitting of 2.1 has because the section of André–Kahn 13.2.1 is the identity on objects, and say so in 2.1), or add the lemma `N_X = 0` as a target with its proof.

## R07 (P2) — 3.3 plans the equivalence `Rep_k(N)^L ≃ Rep_k(G)` that TensorGroupActionsAndEquivariantization §1.1b already states.

Two roadmaps would own the same construction. That section, on main, constructs for a finite group `E` with normal subgroup `N` and `Q = E/N` the action of `Q` on `Rep_fd(N)` with its coherence and "the actual tensor equivalence `Rep_fd(E) ≃ Rep_fd(N)^Q`" over any field, citing the same exercise of [EGNO] as Lemma 3.14 of [EO]. In 3.3 replace "construct the natural `L`-action … and the equivalence" by a citation of `TensorGroupActionsAndEquivariantization §1.1b` on the needs line and keep the deduction of `overline(Rep_k(G)) ≃ overline(Rep_k(N))^L`. If infinite `N` is wanted (the supplier has `E` finite), say in one clause that this is the difference, and state that `L` is finite.

## R08 (P2) — `Suggested.lean` states no headline theorem, though the closure criterion 2.2 and the descent of 0.1 are statable at the pins.

The file holds one predicate, two proved one-line facts about it and two structures that nothing uses; no statement carries `sorry`, so the finished roadmap is tested against nothing. The pinned Tau Ceti has `TauCeti.leftTrace`, `TauCeti.leftDim`, `TauCeti.PivotalCategory` and `TauCeti.SphericalCategory` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Trace.lean`, `Spherical.lean`), and Mathlib has `CategoryTheory.Indecomposable`. With the file's own definitions the following elaborated in a scratch copy, `sorry` the only warning:

```lean
example (F : C ⥤ D) [F.Monoidal] (I : MonoidalIdeal C) (J : MonoidalIdeal D)
    (h : PreservesMonoidalIdeal F I J) : Nonempty (MonoidalQuotientDescent F I J) := sorry

example [RigidCategory C] [PivotalCategory C] [HasBinaryBiproducts C] (I : MonoidalIdeal C)
    (hI : ∀ (X Y : C) (f : X ⟶ Y), f ∈ I.hom X Y ↔ ∀ g : Y ⟶ X, leftTrace (f ≫ g) = 0) :
    (∀ X Y Z T : C, Indecomposable X → Indecomposable Y → Indecomposable Z →
        leftDim X ≠ 0 → leftDim Y ≠ 0 → Nonempty (X ⊗ Y ≅ Z ⊞ T) → leftDim Z ≠ 0) ↔
      Nonempty (MonoidalSplitting (toMonoidalQuotient I)) := sorry
```

(the second still needs the hypotheses of QuantumGroupsAtRootsOfUnity §9.1 and the repair of R06 to be true). State these two, and 2.1 and the negligible-preservation statement of 4.2 if their hypotheses can be written on the same carriers; for each headline that stays out (1.1, 1.2, 3.2, 3.3, 4.3), the module docstring should name it and the carrier it lacks. The docstring now says only that these "are roadmap targets".

## R09 (P2) — Several prerequisites are named in prose only, and one of them, Nichols–Zoeller freeness, has no owner in any roadmap.

An implementer cannot tell where these inputs come from, and the needs lines carry no edges for them. Searched on main and in the open roadmap pull requests, the theorem that a finite-dimensional Hopf algebra is free over a Hopf subalgebra is stated by no roadmap and is in neither pinned library; 4.3 rests on it. State it here as a target with its locator, or cite the roadmap that should own it once it does. The other prose items have owners that the lines should name with a section:

- 1.1 "the general semisimplification supplier", 2.2 and 4.2 implicitly: `QuantumGroupsAtRootsOfUnity §9.1`;
- 1.2 "characteristic-zero Tannakian reconstruction": `TannakianCategories §§1.2 and 2.2`;
- 3.1 `TensorGroupActionsAndEquivariantization` with no section (its §1.1 is the category `C^G`; the simple objects used in 3.2 are its §1.2); 3.3 "the group extension/equivariantization interface": its §1.1b;
- 4.1 `FiniteTensorAndExactModuleCategories` with no section: its §0.3 (adjoints) and §0.5 (surjective functors and their right adjoints);
- 2.1 "Artin-algebra Jacobson radicals and Krull–Schmidt decompositions", 1.3 "finite-dimensional `sl₂` representation theory", 2.3 "Hopf corepresentations and pivotal structures", 3.2 "finite-group Maschke theory", 4.2 "categorical trace of nilpotents", 4.3 "finite Hopf module categories": a section or a pinned declaration each;
- 1.3 `NilpotentOrbits §2.1`: that section is over `ℂ`, for connected `G`, in terms of `sl₂`-triples, with conjugacy under `C_G(e)°`; 1.3 uses the statement for a unipotent element of a reductive group. Say that 1.3 is over `ℂ`, or state the unipotent-element form here.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1, 2.1 | QuantumGroupsAtRootsOfUnity §9.1 | yes, on main | yes | negligible ideal as a `TauCeti.MonoidalIdeal`, quotient semisimple, simples = nonzero-dimensional indecomposables; any field, residue field `k` |
| 1.1 | TannakaReconstruction | no | — | no such roadmap (R01) |
| 1.1, 2.3 | NonsymmetricTannakaReconstruction (no section) | roadmap on main | cannot be said: no section named | R09 |
| 1.3 | NilpotentOrbits §2.1 | yes, on main | in part | over `ℂ`, connected `G`, triple form (R09) |
| 3.1 | TensorGroupActionsAndEquivariantization (no section) | roadmap on main | §1.1 states `C^G`; pivotal actions in its Conventions | section missing (R09) |
| 4.1 | FiniteTensorAndExactModuleCategories (no section) | roadmap on main | §§0.3 and 0.5 state adjoints and surjective functors | section missing (R09) |

## C01 — The negative controls of 1.1 are in Remark 3.9(1) of [EO], not "Remark 3.3".

The source line of 1.1 (lines 92–93) cites "[EO] Theorem 3.1 and Remark 3.3"; 3.3 is the theorem on the universal property, and the two failures (`Ver_p`, `GL(n|1)`) are in Remark 3.9(1), p. 10–11. The first holds for `p ≥ 5` only (`Ver_2 = Vec`, `Ver_3 = sVec` have integer dimensions); "can fail" is true, and adding `p ≥ 5` would make the control usable as a Check.

## C02 — In 3.2 the stabilizer representation is a projective one.

"an irreducible stabilizer representation" reads as an ordinary representation. For `C = Vec_k` with `L = (ℤ/2)²` acting through a nontrivial class in `H²(L, kˣ)`, `char k ≠ 2`, `C^L` has one simple object, of dimension 2, while `L` has four irreducible representations of dimension 1. TensorGroupActionsAndEquivariantization §1.2 states the classification with the stabilizer cocycle; cite it and write "irreducible projective representation for the stabilizer's cocycle". The nonvanishing of its dimension still follows from `|L| ≠ 0`.

## C03 — The isomorphisms in the two Lean structures are plain natural isomorphisms; 0.2 asks for a monoidal one.

`MonoidalSplitting.rightInverse` is `Nonempty (section_ ⋙ S ≅ 𝟭 D)` and `MonoidalQuotientDescent.commutes` likewise, and the monoidal structure of the section is only `Nonempty`, so monoidality of the isomorphism cannot even be said. The identity functor of `Vec_G` with the monoidal structure of a nontrivial 2-cocycle is naturally but not monoidally isomorphic to the identity, so the two notions differ as data; for existence they agree (replace `S*` by `S* ∘ (S S*)⁻¹`). Either make the monoidal structure a field and add `NatTrans.IsMonoidal` (Mathlib, `Mathlib/CategoryTheory/Monoidal/NaturalTransformation.lean`) for the isomorphism, or say in 0.2 that the Lean structure records the weaker datum.

## C04 — The two proved theorems of `Suggested.lean` ask an implementer for nothing.

`preservesMonoidalIdeal_id` closes by `simp [PreservesMonoidalIdeal]` and `PreservesMonoidalIdeal.comp` by one `exact`. If they are kept as sanity checks of the predicate, mark them as such in a docstring; the targets they stand for are already in 0.1.

## C05 — The description counts 13 sections and says nothing is duplicated.

The README has 14 numbered sections (0.1–0.2, 1.1–1.3, 2.1–2.3, 3.1–3.3, 4.1–4.3). "The existing construction of … group actions/equivariantization … are consumed rather than duplicated" does not hold for 3.3 until R07 is repaired. The text would be right as "add a 14-section roadmap", with the second sentence left as it is after the repair.

## C06 — 2.2 states its equivalence with no hypotheses on `C`.

"Prove the equivalence between" (line 145) names no category. Open it with "For `C` as in 2.1 (a Karoubian pivotal category satisfying the hypotheses of QuantumGroupsAtRootsOfUnity §9.1)". In the closing paragraph the critical path "0.1 → 4.2 → 4.3" omits 4.1, which 4.2 needs.

## N01 — The "Authorship and sources" paragraph is process text.

Lines 18–21 give a personal e-mail address, the tools used and how the scope was "selected … from Etingof–Ostrik's development". Credit belongs in the pull request; the README would read better with the paragraph removed or reduced to the sources.

## N02 — Form of `Suggested.lean`.

The two theorems carry instance binders they do not use (`[MonoidalPreadditive C]`, `[MonoidalPreadditive D]`), which the build reports as warnings: write `omit … in` or carry the binders explicitly. The same two theorems have no docstring.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, splitting | types of `S ⋙ S*` and `S* ⋙ S` | `S ⋙ S* : C ⥤ C`; `S* ⋙ S : C̄ ⥤ C̄` | convention reversed | R05 |
| Conventions, `N(C)=rad(C)` | `Rep_k(ℤ/p)`; semisimple `C` | regular rep: identity in `N`, not in `rad`; semisimple: both `0` | equivalence with "no zero-dimensional indecomposable" holds | none |
| 0.1 preservation and descent | `F = Id`, `I = J`; `I = 0`, `J = ⊤` | identity preserved; quotient by `⊤` is trivial, descent exists | sound; uniqueness strict since the quotient is the identity on objects and full | none |
| 0.2 splitting | semisimple `C` (`S` an equivalence); `Rep_k(ℤ/3)`, `char 3` | `S* = S⁻¹`; `C̄ = sVec`, odd line must lift to an invertible object, only `𝟙` exists: no splitting | definition separates the cases | C03 |
| 1.1 Tannakian splitting | `G = G_a`, char 0; `ℤ/p`, `p ≥ 5`; `GL(n|1)` | `S*` = restriction along `G_a ⊂ SL₂`; `Ver_p` non-integer FPdim; `sdim ∧^k V = C(n−1, k)`, zero at `k = n` | matches [EO] Thm 3.1, [AK] Thms 1–2 | C01 |
| 1.2 reductive envelope | `G` reductive; `G = G_a` | `Ḡ = G`; `Ḡ = SL₂` | matches [EO] Def 3.2, Thm 3.3, Cor 3.7, Def 3.8 | none |
| 1.3 `G_a` adapter | char 0; char `p` | `J_n ↦ V_{n−1}`; in char `p`, `dim J_p = 0` so `J̄_p = 0` | char 0 only, inherited from the layer; supplier over `ℂ` | R09 |
| 2.1 radical criterion | `Rep_k(ℤ/2)`, char 2; tilting modules | `P` has dimension 0, `N ≠ rad`; [AK] 13.2.1 needs Wedderburn, End(𝟙)-bimodules commutative | matches [EO] Thm 3.10 | none |
| 2.2 closure criterion | `Rep_k(ℤ/3)`; `Rep_k(S₃)`, char 3; `(ℤ/2)²`, char 2 | `J₂⊗J₂ = J₁⊕J₃`, (i) fails, no splitting (invertibles); same for `S₃`; `Vec_ℤ` has no lift | statement consistent on instances; route step unsupported | R06, C06 |
| 2.3 Hopf envelope | `H = O(G)` commutative | `H̄ → H` is `G → Ḡ`; `Corep(H̄) ⥤ Corep(H)` is restriction | variance sentence false | R04 |
| 3.1 descent and comparison | `Vec_k`, `L = ℤ/p` trivial action, `p ≥ 5` | `overline(C^L) = Ver_p`, `C̄^L = Rep_k(ℤ/p)`, no monoidal functor | comparison needs `|L| ≠ 0` | R02 |
| 3.2 equivalence | `L = 1`; `Vec` with `(ℤ/2)²` cocycle action | identity; one simple of dimension 2 against four ordinary characters | theorem matches Prop 3.15; "representation" is projective | C02 |
| 3.3 extension corollary | `N = 1`; `ℤ/2 ⊂ ℤ/4`, char ≠ 2 | `Rep(L)` both sides; four characters both sides | matches Lemma 3.14, Cor 3.16; duplicated construction | R07 |
| 4.1 index, projection formula | `F = Id` on `Vec_{ℤ/2}` with two spherical structures; `K = H` | `d = 1`, `dim F(g) = −1 ≠ 1`; `d = 1`, identity | deduction needs dimension-scaling | R03 |
| 4.2 trace scaling | same; `h = id_g` | `Tr(I(h)) = 1`, `d·Tr(h) = −1` | same hypothesis missing | R03 |
| 4.3 Hopf restriction | `K = k`; `K = H`; `ℤ/p ≤ ℤ/p²`, char `p` | `d = dim H`, coinduction `Hom_k(H, V)` scales by `dim H`; `d = 1`; `d = p = 0`, excluded | matches Cor 3.23; Nichols–Zoeller unowned | R09 |
| `PreservesMonoidalIdeal` | `𝟭 C`; composition | closes by `simp`; one `exact` | padding | C04 |
| `MonoidalQuotientDescent`, `MonoidalSplitting` | `#check` types; twisted identity of `Vec_G` | no `Preadditive` needed for the splitting; iso not monoidal | weaker than 0.1, 0.2 | C03, R08 |

- Source locators checked against the text: 24 into [EO] (arXiv v4, §§2.1–2.3, 3.1–3.3; all found except "Remark 3.3"), 6 into [AK] (Théorèmes 1–4 in the introduction, 12.1.1, 13.2.1 at their statements).
- Library declarations opened at the pin: `TauCeti.MonoidalIdeal`, `MonoidalQuotient`, `toMonoidalQuotient` (`TauCeti/CategoryTheory/Monoidal/Envelope/Quotient/Basic.lean`); `leftTrace`, `rightTrace`, `leftDim`, `rightDim` (`…/Pivotal/Trace.lean`); `SphericalCategory`, `trace`, `quantumDim` (`…/Pivotal/Spherical.lean`); Mathlib `NatTrans.IsMonoidal`. No negligible ideal, equivariantization or Nichols–Zoeller declaration at the pins.
- Cross-roadmap citations resolved: 6 (table under R09); 1 not found.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. All suppliers named are on main.
- Elaboration: `Suggested.lean` elaborates with no `sorry` and two unused-section-variable warnings; `#check` of the five declarations compared with 0.1–0.2 (the structures and the predicate keep only the binders their types mention; nothing the statements need is lost). One-tactic probe and the two statability probes run in a scratch copy.
- Changes outside the folder: none.
- Downstream use: restriction along a Hopf subalgebra (4.3, used by the open ModularRepresentationSemisimplification), 7 clauses: involutive finite-dimensional `K ≤ H` → no carrier cited; spherical structure on `Rep` → none cited; freeness of rank `d` → no provider (R09); right adjoint = coinduction → FiniteTensorAndExactModuleCategories §0.3; dimension-scaling → 4.1; `d ≠ 0` ⇒ negligible preserved → 4.2 (R03); descended functor → 0.1.
- Downstream use: `overline(Rep_k(G)) ≃ overline(Rep_k(N))^L` (3.3), 4 clauses: `Rep_k(N)^L ≃ Rep_k(G)` → TensorGroupActionsAndEquivariantization §1.1b (R07); descent of the action → 3.1; comparison functor → 3.1 (R02); equivalence for `|L| ≠ 0` → 3.2.

Overlap check: read ModularRepresentationSemisimplification (open), ExactSequencesOfTensorCategories (open), FusionArithmeticAndLifting (open), ConcreteFusionCategories, GenericQuantumGroupTensorCategories, HopfBraidingAndDoubles (main), and the suppliers QuantumGroupsAtRootsOfUnity, TensorGroupActionsAndEquivariantization, FiniteTensorAndExactModuleCategories; shared: the equivalence `Rep(N)^L ≃ Rep(G)`, owner TensorGroupActionsAndEquivariantization §1.1b (R07); ModularRepresentationSemisimplification names this roadmap as owner of the descent criterion and restates nothing.

Source independence: 19 passages compared with 2 sources (EO, AK), none shared beyond formulas and hypothesis lists; largest share EO, 24 of 30 locators; contents compared with EO §3: Layers 1–2 ↔ §3.1, Layer 3 ↔ §3.2, Layer 4 ↔ §3.3, in the source's order, not one to one (Layer 0 is the roadmap's own, §3.1 is split in two); EGNO not opened this round.

Research link: The targets are §3 of Etingof–Ostrik (arXiv 2018), which that paper uses for the normalizer theorem on modular representations (its §4) and Verlinde-category functors (§6); Layers 1–2 are the splitting theorems of André–Kahn (2002). Rests on the sources read.

Scope: mainstream mathematics — tensor categories (math.QA/RT). André–Kahn, Rend. Sem. Mat. Univ. Padova 108 (2002), verified from the article's first page; Etingof–Ostrik read as arXiv:1801.04409v4, its published venue not verified (publisher page not readable); EGNO, AMS 2015, not opened. No cited author matches the pull request's author.

## Not verifiable

- The published version of [EO]: the arXiv record carries no journal reference and the publisher's page for the chapter could not be read; locators were checked against arXiv v4, the version the README cites.
- [EGNO] §§4.15 and 6.1–6.3: cited in the references only; not opened this round.

## Source issues

- **Misprint** in EO at Remark 3.9(1), p. 11: the source says the exterior power of degree n−1 of the image of the vector representation of GL(n|1) vanishes; it should be degree n, since the dimension of the k-th exterior power is the binomial coefficient C(n−1, k); affects nothing.
- **Gap** in EO at Corollary 3.11, proof of (ii) ⇒ (i), p. 12: the source applies the splitting to an isomorphism in the quotient and recovers the original objects; it should first show the splitting returns each nonzero-dimensional indecomposable, which a monoidal section alone does not give; affects the proof.
- **Gap** in EO at Proposition 3.15, proof, p. 13–14: the source describes equivariant simple objects by an irreducible representation of the stabilizer; it should be an irreducible projective representation for the stabilizer's cocycle; affects the proof.

## For the human reviewers

- Scope: the headline results of Layers 3–4 are carried by Etingof–Ostrik alone, read as arXiv:1801.04409v4; its refereed venue could not be confirmed from a readable publisher page.
- Arrangement: every numbered section is a result of [EO] §3, and Layers 1–2, 3, 4 follow its §§3.1, 3.2, 3.3 in order; the description says the roadmap "follows" them. Not one to one, so not raised as a finding.
- The README (lines 18–21) prints a personal e-mail address and names the drafting tools.
