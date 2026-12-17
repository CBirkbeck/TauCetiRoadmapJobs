# Review of PrincipalDiagonalHopfLiftings (pull request #6833 at 6be06dd)
**Verdict:** needs changes

**Summary.** Changes are needed: four findings (all P2). The adapted stratification of §1.1 asks every stratum to consist of primitives while the last one is the full set of Cartan root-vector powers, which is false already in type A₂; §2.1 plans a certificate-checking procedure instead of a theorem; and the supplier citations for bosonization over a non-group coradical and for pre-Nichols rigidity point at sections that do not state what is used. There are six small corrections and two format notes; nothing but the routine scope confirmation is left for a human.

## R01 (P2) — §1.1 requires every stratum to consist of primitives and the last stratum to be the Cartan root-vector powers; these are incompatible

§1.1 (line 47) asks for a partition "such that each stratum spans a Yetter–Drinfeld submodule of primitives in B_j" and then to "arrange the final stratum to consist of powers of Cartan root vectors". An implementer following this must prove that every `x_α^{N_α}`, α a Cartan root, is primitive in the distinguished pre-Nichols algebra, which is false. In type A₂ with q of order 3 the power `x_{12}³` of the non-simple root vector is not primitive there: its coproduct has a nonzero cross term in `x_1³ ⊗ x_2³`, and this is why Andruskiewitsch–Angiono–García Iglesias (arXiv:1509.01622, §5) pass through intermediate quotients, killing `x_{(kl)}³` by increasing length `l − k` (their (5.15)), saying that the Nichols algebra is there a quotient by an ideal "not generated exclusively by (skew-)primitive elements". The sources state the condition accordingly: primitivity is required only for the strata before the last (arXiv:1509.01622, (3.2)–(3.3); footnote 2 on p. 9 of arXiv:1605.03113), and the last stratum is refined into sub-strata that are primitive successively (proof of Proposition 3.3(a) of arXiv:1509.01622).

The same slip propagates to §3.2 (line 125), which extracts r̃ "for every r∈G_j" from a coaction of the shape `γ_j(r) ↦ r̃⊗1 + g_r⊗γ_j(r)`; for the last stratum this is available only along the refinement. Smallest change: in §1.1 require primitivity for the strata G_j with j<ℓ, and for G_ℓ require a refinement `G_ℓ = G_ℓ^(0) ⊔ … ⊔ G_ℓ^(s)` whose pieces are primitive in the successive quotients; in §3.2 say that r̃ for r∈G_ℓ is extracted along that refinement. §1.3 already treats the last stratum separately and needs no change.

## R02 (P2) — §2.1 plans a certificate format and a regeneration procedure, not mathematics

§2.1 (line 75) asks to "Build a noncommutative rewriting certificate interface", to "Provide specialization of symbolic coefficients with explicit invertibility guards", and to "regenerate a small certificate from the displayed relations and verify it with Lean"; the scope paragraph (line 181) lists "certified nonzeroness" as owned and the contracts (line 199) "Noncommutative rewriting certificates". These are implementation instructions for a computation; a roadmap states theorems. The mathematics behind them is one theorem and a family of statements: Bergman's diamond lemma (a reduction system compatible with a monomial order satisfying the descending chain condition, all of whose overlap and inclusion ambiguities resolve, has the irreducible words as a basis of the quotient; reference [B] of arXiv:1605.03113, used in its Lemma 3.7), and, for each diagram, the statement that the deformed pre-Nichols algebra is nonzero.

Smallest change: restate §2.1 as (a) the diamond lemma with its hypotheses and its locator in Bergman's paper, with the corollary that the quotient is nonzero when the empty word is irreducible; (b) the quotient-map criterion (an algebra map to a nonzero algebra killing the relations); (c) the rank-one and isolated-vertex bases. Drop the sentences about certificates, regeneration, verification in Lean and computer logs, and replace "certified" in the scope and contract paragraphs by "nonzeroness". How a proof of a given case is found is the implementer's business.

## R03 (P2) — Yetter–Drinfeld modules and bosonization over a general cosemisimple H are cited to sections that treat only abelian groups or pointed Hopf algebras

The roadmap's H is any finite-dimensional cosemisimple Hopf algebra, but its `B(V)#H`, `T(V)#H`, `E_j(λ)#H` and `gr L = R#H` are cited to HopfologicalAlgebra §7.3 (lines 25, 51, 121, 191: "supplies YD/graded braided objects and bosonization"). That section builds graded vector spaces over an abelian group with a bicharacter braiding and bosonization in that setting only. Likewise §3.1 (line 117) takes `gr(L)=R#H` with R coradically graded from CoalgebraFiltrationsAndChevalley §§1.1, 3.1, 3.3; of these §1.1 is about pointed coalgebras, §3.3 about generation, and the decomposition `gr H ≅ R#k[G(H)]` is its §3.2, stated "For pointed H". So for non-pointed H nothing cited provides the category `YD(H)`, the biproduct `R#H`, or the Hopf structure on `gr L`.

The owners exist: NonsymmetricTannakaReconstruction §5.4 constructs left-left Yetter–Drinfeld modules over an arbitrary Hopf algebra K, the biproduct `R#K` and Radford's isomorphism for a split projection; CoalgebraFiltrationsAndChevalley §0.2 owns the coradical filtration and §2.2 the graded Hopf algebra `gr H` when the coradical is a Hopf subalgebra; its §3.1 defines B(V) in that Yetter–Drinfeld category. Smallest change: in the *Needs* lines of §§0.1, 1.1, 3.1 and 3.2 and in the two contract paragraphs, cite NonsymmetricTannakaReconstruction §5.4 for `YD(H)` and bosonization and CoalgebraFiltrationsAndChevalley §§0.2, 2.2, 3.1 for the filtration, `gr L` and B(V); keep HopfologicalAlgebra §7.3 only for the abelian-group case; and in §3.1 say that R is the coinvariants of the projection `gr L → H` by §5.4, with `Prim(R)=R₁` proved here for non-pointed L (the cited §3.2 covers only the pointed case).

## R04 (P2) — §3.1 cites the supplier's worked examples for the pre-Nichols rigidity theorem

§3.1 (line 121) proves `R=B(V)` "using the Nichols supplier's dual/pre-Nichols rigidity argument" and cites DiagonalNicholsAlgebrasAndPointedGeneration §§0.3, 4.1–4.3; the contract paragraph (line 187) says that §§3.1–3.3 and 4.1–4.3 supply "dual/pre-Nichols rigidity". At that roadmap's head §0.3 is the diagonal double, and §§4.1–4.3 are examples (one generator and quantum linear spaces, rank-two controls, a ℤ/4 lifting). The rigidity theorem is its §3.2 (finite abelian Γ, S finite-dimensional graded, generated by S₁) and the graded-dual argument its §3.3, neither of which §3.1 lists. Replace "§§0.3, 4.1–4.3" by "§§3.2–3.3" in line 121; the restriction to Γ=⟨gᵢ⟩ that §3.1 already describes is what makes §3.2's finite-abelian hypothesis apply.

Two more *Needs* lines omit a section they use: §1.1 uses the normalized root vectors and the Cartan-root orbit, which are that roadmap's §1.4 (not cited anywhere here), and §§3.3–3.4 use injectivity of a coalgebra map that is injective on the first term of the coradical filtration (Montgomery 5.3.1 in the sources), which is CoalgebraFiltrationsAndChevalley §1.2.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | DiagonalNicholsAlgebrasAndPointedGeneration §§0.1, 0.3, 1.1–1.2 | yes (open head) | §0.1 yes; §§0.3, 1.1–1.2 not used by the statement | §0.1 there already has the finite-abelian weight decomposition (C04) |
| 0.1, 1.1, 3.1 | HopfologicalAlgebra §7.3 | yes (main) | no | abelian-group gradings only (R03) |
| 0.2, 0.3 | NonsymmetricTannakaReconstruction §§4.2, 7.1–7.2 | yes (main) | yes | twists `H_σ`, bi-Galois objects, cotensor equivalence |
| 1.1 | DiagonalNicholsAlgebrasAndPointedGeneration §§1.1–1.3, 2.1–2.2, 3.1–3.3 | yes | partly | Cartan root vectors are §1.4 (R04) |
| 1.3, 2.2–2.4 | DiagonalNicholsAlgebrasAndPointedGeneration §§2.1–2.2, 3.1–3.3 | yes | yes | relation family and presentation |
| 3.1 | CoalgebraFiltrationsAndChevalley §§1.1, 3.1, 3.3 | yes (open head) | no | pointed only; filtration is §0.2, `gr` is §2.2 (R03) |
| 3.1 | DiagonalNicholsAlgebrasAndPointedGeneration §§0.3, 4.1–4.3 | yes | no | rigidity is §§3.2–3.3 (R04) |
| 3.2 | CoalgebraFiltrationsAndChevalley §§1.1, 3.1 | yes | no | as for 3.1 (R03) |
| 3.3 | NonsymmetricTannakaReconstruction §4.2 | yes | yes | cocycle twist |
| 3.4 | DiagonalNicholsAlgebrasAndPointedGeneration §§3.1–3.3 | yes | partly | first-layer injectivity is CoalgebraFiltrationsAndChevalley §1.2 (R04) |
| 4.3 | NonsymmetricTannakaReconstruction §§7.1–7.2 | yes | yes | §7.2 gives the monoidal equivalence from a bi-Galois object |
| 4.3 | HopfBraidingAndDoubles §§3.1–3.2 | yes (main) | yes | `Rep(D(H)) ≃ Z(Rep H)` and the Yetter–Drinfeld comparison |

## C01 — Locators are TeX labels; a reader of the paper needs the printed numbers

Every source line cites labels of the TeX source (`eqn:components`, `lem:cut1`, `thm:E`, the 44 `subsec:type-…` rows), which appear nowhere in the PDF or the published article. By content, the printed numbers in arXiv:1605.03113v4 are: (2.1), (1.1) for §0.1; §2.2 and (2.4) for §§0.2–0.3; (2.3), Remark 2.2, §2.2 for §1.1; (1.2), (2.5), Lemma 2.3, Lemma 3.1 for §1.2; Lemmas 3.4, 3.5, 3.6, 3.7, 3.8 for §1.3; §§A.2.1–A.2.2 and Example A.3.2 for §2.1; Lemmas A.2, A.3, A.4 for §2.2; §§A.3–A.4 for §2.3; §§A.5–A.9 for §2.4; Theorem 3.2, Corollary 3.3, §3.1 for §2.5; Theorem 1.1 for §3.1; (1.3), §3.2, (3.6) for §3.2; Theorem 3.10, Theorem 1.1, Corollary 1.2 for §3.3; Lemma 4.1, (4.2), Proposition 4.2 for §3.4; (5.1), (5.3), Theorem 5.3 for §4.1; Lemmas 5.5, 5.6, Proposition 5.7, Remark 5.4 for §4.2. The inventory rows are §§A.3.1–A.3.7, A.4.1–A.4.2, A.5.1–A.5.6, A.6.1–A.6.2, A.7.1–A.7.12, A.8.1–A.8.2, A.9.1–A.9.13, in that order; the row `subsec:type-bgl(4,alpha)` is printed as type wk(4,α) (§A.9.1). I could not see the labels themselves, so check the pairing.

Several targets are proved in other papers and are cited only through the main one ("citing Schauenburg and the adapted-cleft construction", "the cited adapted lifting method"). The locators the main source gives are: the cleft decomposition `A=E#H`, Andruskiewitsch–Angiono–García Iglesias–Masuoka–Vay, *Lifting via cocycle deformation*, J. Pure Appl. Algebra 218 (2014), Proposition 5.8 (§§0.2, 2.5) and its Corollary 5.12 (§3.2) and Theorem 3.1 (§1.3); Angiono, *Distinguished pre-Nichols algebras*, Transform. Groups 21 (2016), Proposition 21 and Theorem 31 (the q-polynomial subalgebra of §1.1); arXiv:1509.01622, Proposition 3.3, Theorem 3.5, Theorem 3.9, Lemmas 3.10–3.11 (§§3.2, 3.3, 4.1). The first two works are not in the reference list.

## C02 — `Suggested.lean` states no headline theorem and does not say which are not statable

The file declares a predicate on free data (`g : ι → G`, characters `G →* kˣ`, scalars) and three theorems that hold by unfolding it: each closes with one term (`hparam r (Or.inr hr)`, `hparam r (Or.inl hr)`, `fun _ _ => rfl`), checked by elaboration. As targets they ask an implementer for nothing, and none mentions an object the roadmap builds. The headlines (every lifting is some `u(λ)`; it is a cocycle deformation of `B(V)#H`; the isomorphism classification; the comodule tensor equivalence) need Nichols algebras, Yetter–Drinfeld modules and coradical filtrations, none of which the pinned Mathlib or Tau Ceti has, so they are not statable. The module docstring should say exactly that, headline by headline with the missing carrier. The three theorems would then be marked as sanity checks of the definition or moved to the README as a Check.

## C03 — Restricting H to finite dimension narrows the construction below the sources

The Conventions (line 9) take H finite-dimensional throughout. The construction half (the algebras `E_j(λ)`, cleftness, `u(λ)`, `gr u(λ) ≅ B(V)#H`, the cocycle deformation, linking) is proved in the sources for every cosemisimple H (arXiv:1605.03113, §1 and Corollary 3.3; arXiv:1509.01622, Remark 3.1 explains that finite dimension is not needed). Finite dimension of L is needed only for exhaustion (§§3.1, 3.3), where the roadmap rightly has it although Theorem 1.1 of the source omits it (see Source issues). The roadmap would lose nothing by stating Layers 1–2 and §3.2 for cosemisimple H and keeping finite dimension in §§3.1, 3.3 and 4.3.

## C04 — §0.1 plans again the finite-abelian weight decomposition that its supplier states

"For finite abelian G, diagonalize the group action on each homogeneous component and construct a principal basis" (line 21) is the simultaneous weight and character decomposition of finite-dimensional Yetter–Drinfeld modules over a finite abelian group in DiagonalNicholsAlgebrasAndPointedGeneration §0.1, which the same *Needs* line cites. Say "by DiagonalNicholsAlgebrasAndPointedGeneration §0.1, every such module over a finite abelian group has a principal basis" instead of planning the proof here.

## C05 — The claim that normalizing the `g_r=1` parameters "changes no Hopf algebra" has no source and no stated hypothesis

§3.3 (line 133) asks to prove this. The sources only choose `λ_r=0` when `g_r=1` in the exhaustion argument (arXiv:1509.01622, proof of Theorem 3.5), because the relation `r̃ = λ_r(1−g_r)` does not see λ_r; they do not compare `u(λ)` for two families differing in such a coordinate, whose cleft objects differ at later strata (and, with `g_r=1` and `λ_r≠0`, lie outside the set R for which the algebras are constructed). Either state the precise claim (for which families the algebras are defined and equal) or reduce the sentence to what the sources use: in the extraction, the parameter may be taken to be zero when `g_r=1`.

## C06 — The description says the Lean theorems use "native algebra-character data"

They use monoid homomorphisms `G →* kˣ` of a group G with no finiteness hypothesis, not algebra maps `H → k`, and the "finite-group case" of the module docstring has no finiteness instance either. Text that would be right: "a normalized-parameter predicate on group characters `G →* kˣ` and three consequences of its definition".

## N01 — Reference entries without publication data

Schauenburg's paper is Comm. Algebra 24 (1996), 3797–3825; the two liftings papers and Angiono's presentation paper are cited by arXiv number only, though the main source's own list gives IMRN 2017 and J. Reine Angew. Math. 683 (2013).

## N02 — Lean file form and wording

The module docstring lacks the usual title line and calls the file a "prototype"; `AdmissibleParameters` and the three theorem names do not occur in the README; "No PDF", "original TeX" and the "GAP log" sentence describe how the text was prepared.

## Questions for the author

- §1.3: "the braided tensor/cocycle comparison of component scalar algebras" — is this the representation of T(V) on the tensor product of the component algebras in the proof of Lemma 3.6, or a stronger statement (an isomorphism of `E(λ)` with a twisted tensor product)? The source proves only the former; I could not tell which is planned.

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 principal data | H=kG, G grouplike h in YD pair condition | `h gᵢ h⁻¹ χᵢ(h) = χᵢ(h) gᵢ` ⇒ gᵢ central in G(H); `q_ij=χ_j(g_i)` vs source `χᵢ(g_j)=q_ji` | agree (§2.1.3) | none |
| 0.1 negative control (C₅)³⋊C₃ | q_ii=ζ, q_ij=1 | dim B(V)=5³=125, \|G\|=375, product odd; `c aᵢ c⁻¹=a_{i+1}` so aᵢ not central | example true | none |
| 0.3 `L(A,K) ≅ K_σ` | A=K trivial cleft | L=K, σ trivial | consistent with NTR §7.2 | none |
| 1.1 stratification | A₂, N=3, r=`x_{12}³` | coproduct has nonzero `x_1³⊗x_2³` term; not primitive in B_ℓ | statement false for last stratum | R01 |
| 1.2 set R | Taft data N=5: g_r=g⁵=1, χ_r=ε | R={0}; `k[x]/(x⁵−1)` has the point x=1, nonzero | Check true; README's refusal of a converse is right, source's "iff" wrong | Source issues |
| 1.2 H-stability | χ_r≠ε, λ_r≠0, h with χ_r(h)≠1 | `h·(γ(r)−λ_r)=χ_r(h)γ(r)−ε(h)λ_r` gives `(χ_r(h)−1)λ_r` in the ideal, so E=0 | matches Lemma 3.1 / Prop 3.3(b) | none |
| 1.3 combining lemma | strata k≤ℓ only | `ϱ(γ(r))=γ(r)⊗1+1⊗r` needs r primitive; last stratum by q-polynomial freeness | README separates the two cases as Lemmas 3.4, 3.5 do | none |
| 2.1 tools | B₂, N=5 | source displays a three-element Gröbner basis at §A.3.2 | locator right; section is procedural | R02 |
| 2.3 / 2.4 families | count of appendix subsections | 7+2 (§2.3); 6+2+12+2+1+12=35 (§2.4); total 44 = 44 rows; "fourteen" = 12+2 | agree | C01 (labels) |
| 2.5 nonzeroness | λ∈R only | Theorem 3.2 "if" direction, Corollary 3.3 | agree | none |
| 3.1 R=B(V) | rank one, H=kℤ, R = graded dual of k[x] (infinite-dimensional) | `gr L=L≠B(V)#H`; with dim L<∞ excluded | README's finite-dimension hypothesis is needed and present | Source issues; R03, R04 (citations) |
| 3.2 relations | rank one over C_{N²}, `x^N=μ(1−g^N)` | r̃=`x^N`, g_r=`g^N`≠1, χ_r=χ^N=ε; basis `g^a x^b`, dim N²·N=N³ | agree with (3.6) and the worked check | R01 (last stratum) |
| 3.3 exhaustion | Theorem 3.10, Cor 1.2 | hypotheses: lifting, principal realization, λ∈R | agree | C05 |
| 3.4 linking | i≁j | relation `ad(x_i)(x_j)=λ_ij(1−g_i g_j)`, λ_ij=0 if `χ_iχ_j≠ε` or `g_ig_j=1` | agrees with (4.2) | none |
| 4.1 isomorphism data | `φ(g_j)=g′_σ(j)`, `χ′_σ(j)∘φ=χ_j`; L block group on equal pairs | (5.3) and L as on p. 16; README index convention identical | agree | none |
| 4.2 gluing | one-dimensional components with all entries −1 | Remark 5.4(b) is exactly this mixing | agree | none |
| 4.3 comodule equivalence | source introduction | comodule categories tensor equivalent; extends to Yetter–Drinfeld categories in finite dimension | agree; NTR §7.2 supplies the functor | none |
| Lean `AdmissibleParameters` and three theorems | one-term proofs | all three elaborate with no error | hold by unfolding | C02 |

- Source locators checked against the text: 39 label locators of arXiv:1605.03113v4 (by content) and the 44 appendix headings; 6 places in arXiv:1509.01622v2.
- Library declarations opened at the pin: none needed (the file uses only `Group`, `Field`, `MonoidHom`, `Units`); no Nichols, Yetter–Drinfeld or coradical declarations at the pins.
- Cross-roadmap citations resolved: 12 rows above, against main and the open heads of the two unmerged suppliers.
- Dependency check: `depcheck: 39 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: three `sorry` warnings only. `#check` comparison: the four elaborated types keep all binders; none lost.
- Downstream use: "every finite-dimensional L with coradical H and principal infinitesimal braiding V is `u(λ)` and a cocycle deformation of `B(V)#H`" (Summary; consumers ArithmeticNicholsRigidity, HopfBiGaloisFoldings), 7 clauses: H cosemisimple → Conventions; principal realization → §0.1; B(V) → CoalgebraFiltrationsAndChevalley §3.1; `B(V)#H` over non-group H → no cited provider (R03); λ∈R → §1.2; `u(λ)` → §3.2 (last stratum: R01); `L≅(B(V)#H)_σ` → §3.3 with NonsymmetricTannakaReconstruction §4.2.
- Downstream use: "finite comodules of `u(λ)` and `B(V)#H` are tensor equivalent", 3 clauses: bicleft object → §§0.3, 2.5; equivalence → NonsymmetricTannakaReconstruction §7.2; Yetter–Drinfeld extension → HopfBraidingAndDoubles §§3.1–3.2. In Lean: not statable at the pins (C02).
- Ownership against open pull requests: cleft objects and Schauenburg's left Hopf algebra are stated in no other roadmap on main or at an open head; HopfBiGaloisFoldings and ArithmeticNicholsRigidity cite §§0.2–0.3, 1.2, 3.2–3.3 of this roadmap and do not restate them.

Overlap check: read DiagonalNicholsAlgebrasAndPointedGeneration, ArithmeticNicholsRigidity, HopfBiGaloisFoldings, NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, CoalgebraFiltrationsAndChevalley; shared objects: the finite-abelian weight decomposition (owner DiagonalNicholsAlgebrasAndPointedGeneration §0.1, C04), bosonization over a Hopf algebra (owner NonsymmetricTannakaReconstruction §5.4, R03), cotensor equivalence (owner NonsymmetricTannakaReconstruction §7.2, cited); the lifting construction is owned here alone.

Source independence: 18 passages compared with 2 sources, none shared; largest share arXiv:1605.03113, all 39 label locators and the 44 inventory rows; contents compared with arXiv:1605.03113: independent (Layer 0 ↔ §2, Layer 1 ↔ §§2.2–3, Layer 2 ↔ App. A, Layer 3 ↔ §§1, 3.2, 4, Layer 4 ↔ §5; the appendix is moved before §§3.2 and 4 and §3 is split, as the *Needs* lines of §§2.5 and 3.2 force), except that the inventory table lists the appendix's 44 headings in the appendix's order.

Research link: The headline targets are Theorems 1.1, 3.10 and 5.3 of Angiono–García Iglesias (2019), completing the Andruskiewitsch–Schneider classification of finite-dimensional pointed Hopf algebras with abelian coradical (Ann. Math. 171, 2010); rests on the source's introduction and reference list.

Scope: mainstream mathematics — Angiono–García Iglesias, Liftings of Nichols algebras of diagonal type II, Selecta Math. (Springer) 2019, venue taken from the DOI resolving at the publisher, article page not readable; companion paper IMRN 2017(9) per the source's reference list. Pull request author matches no cited author.

## Not verifiable

- The TeX labels themselves: only the PDF text of arXiv:1605.03113v4 was read, so the pairing of labels with printed numbers in C01 is by content.
- The 44 case proofs of the appendix and the computer logs they rest on were not checked; only their headings and the tools of §A.2.
- Angiono's *Distinguished pre-Nichols algebras*, *Lifting via cocycle deformation*, Günther, Schauenburg and Bergman were not opened; their locators above are as the main source cites them.
- arXiv:2411.02304 was not reread in this round; it carries no target here.

## Source issues

- **Error** in arXiv:1605.03113 at Theorem 3.2, p. 11: the source says the final algebra is nonzero if and only if λ lies in R; it should be: nonzero for every λ in R (rank one with `g^N=1` gives `k[x]/(x^N−λ)≠0` for λ outside R); affects nothing.
- **Gap** in arXiv:1605.03113 at Theorem 1.1, p. 2: the source does not assume L finite-dimensional, yet applies a generation theorem for finite-dimensional algebras; it should assume dim L finite (over kℤ, rank one, the braided divided-power algebra gives a counterexample); affects a stated result.
- **Error** in arXiv:1605.03113 at §1.1, p. 3: the source says every stratum consists of primitive elements of the corresponding quotient; it should be: every stratum but the last, which is refined as in arXiv:1509.01622, (3.2)–(3.3) and footnote 2, p. 9; affects nothing.
- **Misprint** in arXiv:1605.03113 at the proof of Lemma 3.1, p. 11: the source refers to Lemma 2.6 and to "(2.6) becomes (3.2)"; it should refer to Lemma 2.3 (there is no Lemma 2.6); affects nothing.

## For the human reviewers

- Scope: the journal of the main source was confirmed only through its DOI resolving at Springer (journal code of Selecta Mathematica); the article page itself was behind a login. A maintainer with access can confirm in a minute.
