# Review of CategoricalOperatorAlgebras (pull request #6785 at 909aba8)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 71 changed lines since `1508465`. The two new sections CA2c and CA2d were checked statement by statement, with their sources and their nine supplier citations. Changes are needed: the crossed-product paragraph of CA2c names neither its ambient category nor the hypotheses (evenness, transparency) without which its conclusion fails; the compact-group reconstruction of CA2c is planned a second time beside RelativisticQuantumFieldTheory §4.6 and QuantumGroups §6.1; and its compact-group input is attributed to Mathlib, which does not have it. There are four small corrections and one format note; one locator (Doplicher–Roberts §7) could not be read and is left as a question.

## R01 (P2) — The crossed-product paragraph of CA2c states no ambient category and omits the hypotheses under which the construction exists and keeps the braiding

An implementer cannot write the statement: "For a full symmetric kernel whose objects realize as sums of the unit, construct the corresponding compact-group crossed-product enlargement" (CA2c, second paragraph, lines 659–660) does not say of what category the kernel is a subcategory, what "kernel" means, or with respect to which functor its objects are sums of the unit. The source it points to has exact hypotheses: a braided C*-tensor category C with conjugates and simple unit, and a replete full symmetric subcategory S closed under conjugates, direct sums and subobjects, which is *even* (Müger, *Galois theory for braided tensor categories and the modular closure*, §3.1 before Definition 3.1); the result is a C*-tensor category with conjugates, sums and subobjects (Theorem 3.13), and the braiding of C extends to it if and only if S lies in the Müger centre of C (Lemma 3.10). The consumer of this section (AccessibleTensorTowersAndCompactReconstruction §6.3) asks for the enlargement "with the original braiding", so both conditions are used.

They cannot be dropped. Take C = S = the super Hilbert spaces with odd simple f: S is full, symmetric and transparent, but not even. If f became the unit with the braiding kept, the self-braiding of f, which is −1, would become the self-braiding of the unit, which is +1. Without transparency Lemma 3.10 gives no braiding at all. The paragraph also promises "the universal property for extending the fiber functor on the kernel" without stating it, and its source is cited with no locator.

The smallest repair is to restate the paragraph's first sentence with its data: C a braided C*-tensor category with conjugates and simple unit; S a replete full symmetric subcategory closed under conjugates, finite sums and subobjects, with z = 1 in the reconstruction of the first paragraph (so S ≃ Rep(G) with an ordinary Hilbert fiber functor F); the Hom spaces `⊕_k Hom_C(γ_k ρ, σ) ⊗ F(γ_k)` over the simple classes of S; the braiding extended exactly when S is transparent. State the universal property as a sentence (which functors out of C factor through the enlargement, and uniquely up to what), cite Müger Definition 3.1, Lemma 3.10 and Theorem 3.13, and add the odd object above as a negative Check.

## R02 (P2) — The Doplicher–Roberts embedding and the reconstruction from a fiber functor are already planned in two roadmaps on main, and CA2c names neither

CA2c says "These reconstruction theorems are targets of this section" (line 668). RelativisticQuantumFieldTheory §4.6 on main already plans the first of them, for a symmetric C*-tensor category with simple unit, subobjects, finite direct sums and standard conjugates: it constructs "the compact graded gauge pair (G,z), z central with z²=1, and a faithful … unitary tensor fiber functor", compared with the Bose/Fermi graded flip, and says the roadmap is to "own the specified DR embedding". QuantumGroups §6.1 on main plans the second step: for an essentially small rigid C*-tensor category with sums, subobjects, simple unit and a unitary fiber functor, the unitary monoidal equivalence with the finite-dimensional representations of the reconstructed object, with full faithfulness and essential surjectivity; composed with the forgetful functor from super Hilbert spaces, CA2c's functor is such a fiber functor. So the embedding theorem has two owners, and the reconstruction step is planned twice in different generality with no sentence relating them. This README's own scope section still says "Compact quantum groups and their Tannaka realization are in QuantumGroups" and does not mention CA2c.

The repair is one owner for each statement. RelativisticQuantumFieldTheory is earlier in the merge order and does not cite this roadmap, so CA2c can cite its §4.6 for the existence of the fiber functor and of the pair (G,z), and keep as its own targets only what that section does not state (the equivalence with Rep(G,z), independence of the choice of fiber functor, the crossed product). QuantumGroups consumes CA1a and CA2a, so it cannot be cited from here: say in one clause in CA2c, and in the scope section, how CA2c's reconstruction differs from QuantumGroups §6.1 (a symmetric functor is constructed and the output is a compact group with a central involution, rather than a compact quantum group from a given functor). If the author prefers CA2c to own the abstract embedding, say so in the scope section and in the description, so that §4.6 of the other roadmap can be repointed in a change of its own.

## R03 (P2) — CA2c attributes to Mathlib the compact-group representation theory its essential-surjectivity step needs

The needs line of CA2c ends "Mathlib compact Hausdorff groups, finite-dimensional unitary representations and Haar probability measure" (lines 671–672). Essential surjectivity onto Rep(G,z) needs that every irreducible continuous unitary representation of G occurs in the image of the fiber functor; the route is density of the image's matrix coefficients (Stone–Weierstrass) against orthogonality of the coefficients of inequivalent irreducibles. The pinned Mathlib has no Schur orthogonality or Peter–Weyl theorem for compact groups (no file or declaration of that name under `Mathlib/`); they are RepresentationTheory/CompactGroups §4.2 (`ContRepresentation.schur_orthogonality`) and Layer 5 on main, realised in Tau Ceti under `TauCeti/RepresentationTheory/Compact/` (`SchurOrthogonality.lean`, `PeterWeyl.lean`, `Haar.lean`, `Unitarizable.lean`). As written, an implementer is sent to Mathlib for a theorem it does not contain.

Replace the prose clause by the sections used: RepresentationTheory/CompactGroups Layer 0 (Haar probability measure), §§1.2 and 2.2 (unitarizability, complete reducibility) and §4.2 (orthogonality for inequivalent irreducibles), keeping Mathlib only for compact Hausdorff groups and the Stone–Weierstrass theorem.

## C01 — The equivariantization paragraph of CA2d cites Reutter's Theorems 2 and 5 for steps that are his Theorem 1 or are not in his paper

"Source: Reutter, *Uniqueness of unitary structure for unitarizable fusion categories*, Theorems 2 and 5" (lines 705–706) covers the whole paragraph. Theorem 2 gives unitarity of monoidal natural isomorphisms between unitary equivalences (the compositors) and Theorem 5 the braided case, but replacing each tensor autoequivalence by a unitary one is Theorem 1, and the paper does not treat equivariantization: the averaging `b=|G|⁻¹Σ_g u_g u_g†`, `v_h=b⁻¹ᐟ²u_h T_h(b¹ᐟ²)` is this roadmap's own argument. (It is correct: with unitary compositors `u_h T_h(b) u_h† = |G|⁻¹Σ_g u_(hg)u_(hg)† = b`, so `v_h v_h† = 1`, and `v_(hg) = v_h T_h(v_g) γ_(h,g)`.) Cite Theorems 1, 2 and 5 for the first three sentences and say that the unitarization of equivariant objects is proved here.

## C02 — The README's own lists were not extended for the two new sections

A reader of the bookkeeping sections does not learn that CA2c and CA2d exist or what they rest on. The references list none of the six new sources, and two are cited in the text without a title ("Carpi–Gaudio–Giorgetti–Hillier, unitary module categories", "Galindo–Hong–Rowell, Theorem 5.3"), so they cannot be found; the supplier contracts name none of TannakianCategories, TensorMoritaAndCentres, FiniteTensorAndExactModuleCategories and TensorGroupActionsAndEquivariantization; the scope section's list of what the roadmap owns, the guide to the layers and the Dependencies of CA2 are unchanged; the downstream consumers do not name AccessibleTensorTowersAndCompactReconstruction. Add the entries: full references (for instance Carpi, Gaudio, Giorgetti, Hillier, *Haploid algebras in C*-tensor categories and the Schellekens list*, Corollary 3.8; Galindo, Hong, Rowell, *Generalized and quasi-localizations of braid group representations*, Theorem 5.3), one supplier-contract line per roadmap with the sections used, and one clause each in the scope section and the layer guide.

## C03 — CA2d uses Q-systems, which are defined in CA3, and its needs line does not list CA3

CA2d says "Realize it by modules over a connected Q-system" (line 684); a Q-system is defined at the start of CA3, the layer after. CA3 does not need CA2d, so there is no cycle: add CA3's definition of a Q-system and of its modules to the needs line of CA2d, marked as a forward reference.

## C04 — Several terms of CA2c are neither defined in the README nor standard as written

"super Hilbert spaces" (and "sHilb" in the Check), "Bose/Fermi parity statements from permutation statistics", "the standard positive duality", "full symmetric kernel" and "The ordinary symmetric category" are used without definition; elsewhere the README writes the same object as `Hilb(ℤ/2)` with its sign braiding. One clause each would do: ℤ/2-graded finite-dimensional Hilbert spaces with the Koszul sign symmetry; the statement that each simple object has twist ±1 and integer dimension, read from the action of the symmetric groups on tensor powers; the standard solutions of CA2a; and, in the Check, `Hilb_fd` with the flip.

## N01 — CA2c and CA2d stand after the Examples and Dependencies of CA2

The two sections follow the layer's closing subsections (lines 618–640), so they read as outside CA2's units and CA2's Dependencies do not cover them. Would the author move them after CA2b, before `### Examples`?

## Questions for the author

- Is §7 of Doplicher–Roberts, *A new duality theory for compact groups*, the place where the statement with the central involution z is made? Müger's summary of that paper (his §2, before Definition 2.8) gives its Theorem 6.1 for the even case only. The article is behind a paywall and was not read.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA2c: fiber functor to super Hilbert spaces, pair (G,z), equivalence with Rep(G,z) | `Hilb_fd` with flip; `Hilb(ℤ/2)` with sign braiding; Rep(U(1)) | G trivial, z=1; G=ℤ/2, z the generator, f odd; simples indexed by ℤ, G=U(1) infinite compact | sound; Checks true | R02, R03 |
| CA2c: integer dimension ⇒ Schur-functor hypothesis of TannakianCategories §4.4 | bosonic simple of dimension d | trace of the antisymmetrizer on d+1 factors is `d(d−1)⋯(d−d)/(d+1)! = 0`; positive faithful trace ⇒ `Λ^(d+1)=0` | hypothesis met | none |
| CA2c: "Forgetting parity … not a symmetric functor" | odd f in `Hilb(ℤ/2)` | symmetry on f⊗f is −1; flip on ℂ⊗ℂ is +1 | sound | none |
| CA2c: crossed product by a symmetric subcategory | C=S=`Hilb(ℤ/2)` super (not even); S even transparent | braiding −1 on f⊗f against +1 on 1⊗1: no braided enlargement; even case: Hom `⊕_k Hom(γ_k ρ,σ)⊗H_k`, Müger Def. 3.1 | statement lacks hypotheses | R01 |
| CA2d: unitary model of an indecomposable semisimple module category | C=`Hilb(ℤ/2)`, M=`Hilb_fd` | A=ℂ[ℤ/2], Hom(1,A) of dimension 1 (connected); dual Rep(ℤ/2), unitary | sound (CGGH Cor. 3.8; GHR Thm 5.3) | C02 |
| CA2d: every braiding on a unitary fusion category is unitary | `Hilb(ℤ/2)`, both associators; `Hilb(ℤ)` (not fusion) | c(g,g)=±1 or ±i, modulus 1; on `Hilb(ℤ)` the bicharacter `2^(mn)` is a non-unitary braiding | sound; finiteness needed and stated | none |
| CA2d: `b=|G|⁻¹Σu_g u_g†`, `v_h=b⁻¹ᐟ²u_h T_h(b¹ᐟ²)` | general (V,u); G trivial; u already unitary | `u_h T_h(b) u_h†=b`, `v_h v_h†=1`; `v_(hg)=v_h T_h(v_g)γ`; G trivial or u unitary: b=1, v=u | sound | C01 |
| CA2d: equivariant morphisms closed under adjoints | f:(V,v)→(W,w), v,w unitary | `f v_h=w_h T_h(f)` ⇒ `f† w_h=v_h T_h(f†)` | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CA2c | TannakianCategories §2.2 | yes, on main | yes | Deligne's reconstruction from a fiber functor; tensor category over k = abelian rigid symmetric, End(1)=k |
| CA2c | TannakianCategories §4.4 | yes, on main | yes | super fiber functor when every object is annihilated by a Schur functor; Rep(G,ε) |
| CA2d | TensorMoritaAndCentres §§0.1–0.2 | yes, on main | yes | relative tensor products; module functors as bimodules |
| CA2d | TensorMoritaAndCentres §1.1 | yes, on main | yes | dual tensor category `Fun_C(M,M)`, unit simple iff M indecomposable |
| CA2d | TensorMoritaAndCentres §2.2 | yes, on main | yes | Morita witnesses |
| CA2d | FiniteTensorAndExactModuleCategories §§1.1–1.2 | yes, on main | yes | module functors; modules over an algebra object |
| CA2d | FiniteTensorAndExactModuleCategories §3.1 | yes, on main | yes | internal end `[m,m]` |
| CA2d | TensorGroupActionsAndEquivariantization §0.1 | yes, on main | yes | coherent actions with compositors, braided actions |
| CA2d | TensorGroupActionsAndEquivariantization §1.1 | yes, on main | yes | equivariantization as a (braided) tensor category, semisimple case included |

- Source locators checked against the text: 5 of 6 new ones (CGGH Corollary 3.8, arXiv 2211.12790 line 664; Galindo–Hong–Rowell Theorem 5.3, arXiv 1105.5048 line 674; Galindo Theorem 3.2, arXiv 1209.2022 line 134; Reutter Theorems 1, 2, 5, arXiv 1906.09710 lines 30, 50, 72; Müger §3.1, Lemma 3.10, Theorem 3.13, arXiv math/9812040 lines 556–600, 1183, 1297). The seeded sample named no target.
- Library and repository checks: no Schur orthogonality or Peter–Weyl under `Mathlib/` at the pin; `TauCeti/RepresentationTheory/Compact/` holds `SchurOrthogonality.lean`, `PeterWeyl.lean`, `Haar.lean`, `Unitarizable.lean`.
- Cross-roadmap citations resolved: 9 of 9 (table above); all four suppliers are on main and none cites this roadmap.
- Record: the diff is 71 insertions and no deletion; no layer, item or id of the README at the merge base is removed or renamed. `Suggested.lean` is unchanged, declares nothing, and neither new section is statable at the pins (no dagger or C*-category).
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 148 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. `lake env lean` on `TauCetiRoadmap/CategoricalOperatorAlgebras/Suggested.lean`: exit 0, no output.
- Outside the folder: only the pull request's own folders (AccessibleTensorTowersAndCompactReconstruction, OcneanuRigidity, RepresentationTheory/SchurWeyl). The other open pull request that changes this folder (#5417) merges cleanly with this one.
- Previous review: the earlier report of this folder is of another pull request (#888 at b9c0a6f) and had no open finding; its repaired passages are untouched here.
- The pull request's text: the description states that CA2c–CA2d are added to this roadmap as supplier sections, which is what the head shows; no sentence about this folder is contradicted.

Overlap check: read Subfactors, PivotalSpherical, QuantumGroups, and also RelativisticQuantumFieldTheory, TannakianCategories and RepresentationTheory/CompactGroups; the Doplicher–Roberts embedding is shared with RelativisticQuantumFieldTheory §4.6 (owner on main, earlier in the merge order) and the reconstruction from a fiber functor with QuantumGroups §6.1 (R02); nothing shared with Subfactors or PivotalSpherical.

Source independence: changed passages only; 6 passages compared with 5 sources, none shared beyond the eight-word statement of Galindo's Theorem 3.2, which the mathematics forces; no source has a majority of the six new locators; the diff adds no layer, so the arrangement was not compared.

Research link: the README's headline results are those of Penneys (2018), Chen–Hernández Palomares–Jones–Penneys (2021), Hartglass–Penneys (2014) and Henriques–Penneys (2020); the new sections state Doplicher–Roberts duality, Müger's crossed product (1999), and unitarizability results of Galindo–Hong–Rowell, Galindo, Reutter (2019) and Carpi–Gaudio–Giorgetti–Hillier, used by the accessible-tower argument of the same pull request. Rests on the README and the sources read.

## Not verifiable

- Doplicher–Roberts, *A new duality theory for compact groups*, §7: the publisher's page is paywalled and no open copy was found through the sources service; the statement was checked only against Müger's summary of it.

## Source issues

- none

## For the human reviewers

- Not tested: Doplicher–Roberts (Invent. Math. 1989), cited by CA2c for its main theorem at §7, could not be read (paywalled); the locator and the wording comparison against it were not done.
- Scope: the pull request's description says the supplier references "have not all been independently checked" and that it was prepared with two AI tools; five of the six new sources were read here and support what is cited from them.
