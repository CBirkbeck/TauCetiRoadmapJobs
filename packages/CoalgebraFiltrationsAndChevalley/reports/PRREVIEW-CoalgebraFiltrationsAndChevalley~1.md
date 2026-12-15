# Review of CoalgebraFiltrationsAndChevalley (pull request #6418 at 5f1fd72)

**Verdict:** needs changes

**Summary.** Needs changes, for two reasons. The folder has no `Suggested.lean`, although at least two of its headline theorems (Chevalley's theorem of 2.3 and the absence of primitives of 3.3) can be stated against the pinned Mathlib as it is. Section 3.1 builds on a "native Yetter–Drinfeld interface" that neither pinned library has; the Yetter–Drinfeld category it describes is a target of NonsymmetricTannakaReconstruction §5.4, which 3.1 does not cite. No stated theorem was found false. There are eight small corrections (two misdirected EGNO locators among them) and two format notes; two points are left for the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, and headline theorems of the roadmap are statable at the pins

The folder holds `README.md` and `metadata.toml` only, so the module `TauCetiRoadmap.CoalgebraFiltrationsAndChevalley.Suggested` does not exist and the roadmap has no acceptance test; every roadmap on main carries one. Nothing in the README says that the headlines cannot be stated.

They can. Two were elaborated against the pinned Mathlib with `sorry` as the only warning: for irreducible finite-dimensional `ρ : Representation k G V` and `σ : Representation k G W` over a field with `CharZero k`, `IsSemisimpleRepresentation (ρ.tprod σ)` (2.3, with `Representation.IsIrreducible` and `Representation.tprod`); and for a finite-dimensional `Bialgebra k H` with `CharZero k`, `Bialgebra.IsPrimitiveElem k x → x = 0` (3.3). The Lie-algebra form of 2.3 is statable in the same way with `LieModule`. The injectivity criterion of 1.2 and the injectivity of `U(Prim(H)) → H` of 4.1 need only short definitions with real bodies (the wedge, the coradical as the supremum of the simple `TauCeti.Subcoalgebra`s, the Lie subalgebra of primitives).

Add `Suggested.lean` stating these, and name in its module docstring the headlines that are not statable and the carrier each lacks (the Loewy bound of 2.1 for a tensor category with the Chevalley property, the bosonization of 3.2, the Nichols algebra of 3.1, the decomposition of 4.2 if the smash product is not written as a definition).

## R02 (P2) — Section 3.1 uses a "native Yetter–Drinfeld interface" that the pinned libraries do not have; its owner, NonsymmetricTannakaReconstruction §5.4, is not cited

In 3.1 (line 99) the text says "Use the native Yetter–Drinfeld/centre interface over a Hopf algebra with bijective antipode", and the Needs line (line 105) lists "Tau Ceti braided Hopf and centre APIs" and HopfBraidingAndDoubles §§3.1–3.2. An implementer who looks for that interface finds nothing: neither the pinned Mathlib nor the pinned Tau Ceti declares Yetter–Drinfeld modules (the only matches for the name are bibliography entries and Davydov–Yetter cohomology; the libraries have the monoidal centre, `CategoryTheory.Monoidal.Center` and Tau Ceti's `CategoryTheory/Monoidal/Center`). The category of left-left Yetter–Drinfeld modules over a Hopf algebra, with exactly the compatibility `δ(h·v) = h₁v₋₁S(h₃) ⊗ h₂·v₀` and the braiding `c(v⊗w) = v₋₁·w ⊗ v₀` that 3.1 spells out, is a target of NonsymmetricTannakaReconstruction §5.4, and HopfBraidingAndDoubles §3.2, which 3.1 does cite, itself takes the Yetter–Drinfeld model from that section. So 3.1 is written as if supplied by the library, restates a definition another roadmap owns, and its Needs line misses the section it rests on.

Replace "the native Yetter–Drinfeld/centre interface" by the Yetter–Drinfeld category of NonsymmetricTannakaReconstruction §5.4, add §5.4 to the Needs line of 3.1, and keep the two displayed formulas as the convention check against that section rather than as a new definition. §5.4 does not assume a bijective antipode; the sentence should say where 3.1 needs it (invertibility of the braiding, the finite duals).

## C01 — The source line of 0.1 points at sections that contain no socle, radical or Loewy length

Line 21 cites EGNO §§1.3, 1.5 and 1.12. In EGNO these are the definition of an abelian category, length and Jordan–Hölder, and the finite dual of an algebra. The socle filtration, the Loewy length and the least-length characterization are in §1.13 (Definition 1.13.1 and the paragraph after it, pp. 16–17). Cite §1.13 there, with §1.5 for length; §1.12 supports nothing in 0.1.

## C02 — The bosonization of 3.2 is cited to EGNO §5.11, which does not contain it

EGNO §5.11 has pointedness, the Hopf filtration (Remark 5.11.5), the generation conjecture and Proposition 5.11.9. The statement `gr H ≅ R # k[G(H)]` is Proposition 8.25.5 (p. 258), Radford's theorem is Theorem 8.25.3 (p. 257), and the Nichols comparison in the degree-one-generated case is the discussion before Proposition 8.25.9. Cite those in 3.2; the References entry for EGNO lists neither §8.25 nor §1.5.

## C03 — In 3.2 the "additional primitive-space condition Prim(R)=R₁" always holds

For the coinvariants `R` of `gr H → k[G(H)]`, `gr H` is coradically graded, so `R(0) = k` and `R(1) = Prim(R)` without any further hypothesis (Andruskiewitsch–Schneider, the properties (a) and (b) stated before Definition 1.15 in §1; arXiv:math/0110136v1). Hence in the degree-one-generated case `R → B(R₁)` is an isomorphism outright, and the sentence reads as if a case were left open. Say that `Prim(R) = R₁` is proved here for the diagram, and keep the warning about a general pre-Nichols algebra for braided Hopf algebras that are not diagrams.

## C04 — The "equivalence" of 2.1 between the Chevalley property and closure under tensor is the definition

Conventions (line 13) define the Chevalley property as: the tensor product of two semisimple objects is semisimple. The first target of 2.1, its equivalence with closure of the semisimple subcategory under tensor, holds by unfolding, so it asks an implementer for nothing. If a comparison is meant, the one with content is EGNO Remark 4.12.7: the bound `Lw(X⊗Y) ≤ Lw(X)+Lw(Y)−1` for simple `X`, `Y` implies the property (for simple objects it reads `Lw(X⊗Y) ≤ 1`).

## C05 — The Check of 2.2 computes nothing

"A filtration formed without tensor-closed C₀ has no asserted multiplicative associated graded Hopf structure" describes what the text does not claim; no candidate definition can fail it. An instance that can: for `G = S₃` over a field of characteristic 2 and `H` the coordinate Hopf algebra of `G`, the two-dimensional simple module `V` is projective, `V⊗V` is projective of dimension 4 and contains the trivial module, so it contains its two-dimensional uniserial projective cover and is not semisimple; hence `H₀·H₀ ⊄ H₀` (compare EGNO Exercise 4.12.8).

## C06 — The scope gives the Nichols algebra to 3.1 without saying how it relates to HopfologicalAlgebra §7.3

Line 147 says "§3.1 owns the Nichols algebra interface". On main, HopfologicalAlgebra §7.3 constructs Nichols algebras in the bicharacter-braided graded ambient (the rank-one `k[d]/(d^N)` and its bosonization, the Taft algebra), and NonsymmetricTannakaReconstruction's scope records that split. The general `B(V)` over `YD(K)` of 3.1 is a different generality and is not planned elsewhere, but a reader cannot tell that from this README. Add one clause in the scope: 3.1 owns `B(V)` for an arbitrary Yetter–Drinfeld module, of which the diagonal cases of HopfologicalAlgebra §7.3 are instances; and take the Taft example of 3.3 from that section.

## C07 — Library facts the layers rest on exist at the pins and are not named

4.1 uses "the primitive-element description of an enveloping algebra" and then says to construct any comparison "not supplied by the native enveloping-algebra API". The pinned Tau Ceti proves it: `UniversalEnvelopingAlgebra.isPrimitiveElem_iff_mem_range_ι` and `primitiveEquiv` in `TauCeti/Algebra/Lie/UniversalEnveloping/Primitive.lean`, over a commutative ℚ-algebra. Likewise the skew-primitive convention of line 12 is Mathlib's `Coalgebra.IsSkewPrimitiveElem R g h` (`Δ a = g ⊗ a + a ⊗ h`, counit zero) with the submodule `Coalgebra.skewPrimitive`, and the matrix-coefficient and subcoalgebra facts are `TauCeti.Subcoalgebra`, `TauCeti.Subcoalgebra.exists_finiteDimensional_subcoalgebra_mem` and `TauCeti.Comodule.matrixCoefficientSubcoalgebra`. Name them in the Needs lines and in the supplier contracts, so that "native" can be checked and nothing is rebuilt.

## C08 — Three of the four references are never cited, and none has a locator

Taft–Wilson, Montgomery and Andruskiewitsch–Schneider appear only in the References list. EGNO itself attributes the two results the roadmap leans on to Montgomery (Corollary 1.13.6 to her Theorem 5.4.1, Proposition 1.13.8 to her Theorem 5.3.1), and the diagram, the bosonization of `gr H` and the Nichols algebra are §§1–2 of Andruskiewitsch–Schneider (Definition 2.1, Proposition 2.2). Put these locators at 1.1, 1.2, 3.1 and 3.2, or drop the entries that support nothing.

## N01 — Two terms are not the literature's

"finite-image algebraic envelopes" (2.3) seems to mean the Zariski closure of the image of the group in `GL(V)`, which is not finite; "the infinitesimal Yetter–Drinfeld module" (3.2) is `R(1)`, whose braiding Andruskiewitsch–Schneider call the infinitesimal braiding (Definition 1.15). Use those names or define the new ones.

## N02 — A Check pinning the index shift in 0.2 would help

0.2 compares socle layers with "coefficient support in Cₙ" without the index. With `Soc⁰ = 0` the comparison is `Socⁿ⁺¹(M) = ρ⁻¹(M ⊗ Cₙ)`; for `C` as a right comodule over itself, `Socⁿ⁺¹(C) = Cₙ`, and the group coalgebra has `Soc¹ = C₀ = C`. A version shifted by one fails the second.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 Loewy length; Check | nonsplit extension of simples; zero object | socle simple, so `Soc¹ ≠ M`, `Soc² = M`: length 2; `Lw(0) = 0` | true; EGNO Def. 1.13.1 agrees | C01 (locator) |
| 0.2 wedge, `Cₙ = C₀∧Cₙ₋₁`, `Cₙ = (J^{n+1})^⊥` | group coalgebra; dual of `k[x]/(x²)` | `J = 0`, `C₀ = C`; `J = (x)`, `J² = 0`: `C₀ = k·1*`, `C₁ = C` | true; EGNO uses `Cₙ⊗C + C⊗C₀`, same filtration (Ex. 1.13.3) | N02 |
| 0.3 `f(C₀)⊆D₀ ⇒ f(Cₙ)⊆Dₙ` | induction step | `Δf(x) ∈ f(C₀)⊗D + D⊗f(Cₙ₋₁) ⊆ D₀⊗D + D⊗Dₙ₋₁` | true; hypothesis needed for noninjective maps | none |
| 1.1 Taft–Wilson; orientation | `g−h`; 2-dim right comodule `e₁↦e₁⊗g`, `e₂↦e₁⊗x+e₂⊗h` | `Δ(g−h) = g⊗(g−h)+(g−h)⊗h`; coassociativity forces `Δx = g⊗x+x⊗h`: class in `Ext¹(h,g)` | true; matches EGNO Cor. 1.13.6 and Mathlib's convention | C08 |
| 1.1 Check | group coalgebra; `x = g−h` | `C₁ = C₀`; comodule with coefficient `g−h` splits by `e₂ ↦ e₂ + e₁` | true | none |
| 1.2 injectivity on `C₁` | `k[x] → k[x]/(xᵖ)` in characteristic p; identity map | `xᵖ` is primitive in `k[x]`, so it lies in `C₁` and in the kernel: not injective on `C₁`, not injective | consistent; EGNO Prop. 1.13.8, no finiteness assumed | none |
| 2.1 Loewy bound | `X = Y = 0`; `X = 0, Y ≠ 0`; simples | `0 ≤ −1` false; `0 ≤ Lw(Y)−1` true; `Lw ≤ 1` is the Chevalley property | true for nonzero objects as the README states | C04 |
| 2.1 pointed ⇒ Chevalley, group of simples | invertible `X`, `Y` | `X⊗Y` invertible, hence simple; inverse `X*` | true; EGNO Prop. 4.12.4 | none |
| 2.2 Chevalley ⇔ `H₀` subbialgebra | `k^{S₃}`, char 2 | `V⊗V` projective, dim 4, contains `P(1)`: not semisimple; `H₀H₀ ⊄ H₀` | consistent | C05 |
| 2.3 Chevalley theorem | char p: `S₃`, p = 2 as above; Lean probe | fails in char 2; characteristic-zero statement elaborates | true; EGNO Thm 4.12.1 | R01 |
| 3.1 Yetter–Drinfeld formulas; Nichols ideal | homogeneous ideal `I`, `I∩(k⊕V) = 0` | equivalent to `I ⊆ ⊕_{m≥2}V^{⊗m}`: EGNO Prop. 8.25.9 | formulas equal NonsymmetricTannakaReconstruction §5.4 | R02, C06 |
| 3.2 `gr H ≅ R#k[G]`, `R → B(R₁)` | diagram `R` | `R(0) = k`, `R(1) = Prim(R)` always (AS §1) | true; extra hypothesis automatic | C02, C03 |
| 3.3 no primitives; Check | `k[x]/(xᵖ)` char p; `U(𝔤)`; Heisenberg functions | `x` primitive, dim p; primitives `𝔤 ≠ 0`, infinite-dim; `z` not generated by skew primitives | true; EGNO Cor. 5.9.1, §5.11 | R01 |
| 4.1 `U(Prim H) → H` injective | `k[x]/(xᵖ)` char p | `U(kx) = k[x] → H` has kernel `(xᵖ)`; char 0 needed | true; EGNO Prop. 5.10.1 | C07 |
| 4.2 Cartier–Gabriel–Kostant; Check | `k[x]/(xᵖ)`; finite-dimensional `H` | `G = 1`, `Prim = kx`, `U#k[G] = k[x] ≠ H`; char 0: `Prim = 0`, `H = k[G]` | true; EGNO Thm 5.10.2 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FiniteTensorAndExactModuleCategories §0.1 | yes (main) | yes: finite algebra models | |
| 0.1 | ArtinAlgebras §2.3 | yes (main, folder `RepresentationTheory/ArtinAlgebras`) | yes: finitely generated injective hulls | |
| 0.2 | NonsymmetricTannakaReconstruction §0.3 | yes (main) | yes: matrix coefficients, coefficient subcoalgebras | |
| 1.1 | NonsymmetricTannakaReconstruction §5.3 | yes | yes: one-dimensional comodules ↔ group-likes | |
| 2.1 | FiniteTensorAndExactModuleCategories §§0.2, 0.6 | yes (§0.6 added by this pull request) | yes: tensor exactness, units | |
| 2.2 | NonsymmetricTannakaReconstruction §§0.2–0.3, 2.1–2.4 | yes | yes: duals, coefficients, bialgebra and Hopf reconstruction | |
| 3.1 | HopfBraidingAndDoubles §§3.1–3.2 | yes (main) | yes for the double/centre; the Yetter–Drinfeld model is not there | R02 |
| 3.2 | NonsymmetricTannakaReconstruction §5.4 | yes | yes: Radford projection and biproduct | |
| 3.3 | NonsymmetricTannakaReconstruction §§0.3, 6.2–6.4 | yes | yes: sub-bialgebras, generation, finiteness | |

Dependency check output: `depcheck: 30 roadmaps, 119 edges, 0 problem(s)`.

Overlap check: read HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, GenericQuantumGroupTensorCategories (and HopfologicalAlgebra §7.3); Yetter–Drinfeld modules and Radford's projection: NonsymmetricTannakaReconstruction §5.4 (R02); diagonal Nichols algebras and the Taft algebra: HopfologicalAlgebra §7.3 (C06); the finite double: HopfBraidingAndDoubles; coradical filtration, Chevalley property, general `B(V)`, Cartier–Gabriel–Kostant: no other owner found on main or at the open heads.

Downstream use: Cartier–Gabriel–Kostant (4.2), 6 clauses: cocommutative Hopf algebra → Mathlib `HopfAlgebra`, `Coalgebra.IsCocomm`; algebraically closed, characteristic zero → Mathlib; pointed → 1.1; `G(H)` → Mathlib `GroupLike`; Lie algebra `Prim(H)` and `U(Prim H) → H` → 4.1; smash product and the isomorphism → 4.2.
Downstream use: first-layer injectivity (1.2), 3 clauses: coalgebra map → Mathlib; `C₁` → 0.2; injectivity → 1.2.
Downstream use: Loewy bound (2.1), 4 clauses: locally finite tensor category → FiniteTensorAndExactModuleCategories §§0.2, 0.6; Loewy length → 0.1; Chevalley property → Conventions; nonzero objects → 2.1.

Source independence: 13 passages compared with 2 sources (EGNO, Andruskiewitsch–Schneider), none shared; largest share EGNO, 13 of 13 source lines; contents compared with EGNO: independent (Layers 0–1 draw on §1.13, Layer 2 on §4.12, Layer 3 on §§5.9, 5.11 and 8.25, Layer 4 on §5.10; Layer 3 precedes Layer 4 because 4.2 needs 3.2).

Research link: Layers 1–3 are the framework of the Andruskiewitsch–Schneider classification of pointed Hopf algebras (2002: diagram, bosonization, Nichols algebra, generation conjecture, EGNO Conjecture 5.11.7); Layer 4 is the Cartier–Gabriel–Kostant theorem. Rests on the README's references and on EGNO §§5.11, 8.25 and the Andruskiewitsch–Schneider text as read.

- Source locators checked against the text: 13 (EGNO §§1.13, 4.12, 5.9–5.11, 8.25; all section-level lines of the README), plus 2 in Andruskiewitsch–Schneider.
- Library declarations opened at the pins: `Coalgebra.IsSkewPrimitiveElem` and `Coalgebra.skewPrimitive` (`Mathlib/RingTheory/Coalgebra/Primitive.lean`), `Bialgebra.IsPrimitiveElem`, `Representation.tprod`, `IsSemisimpleRepresentation`, `Representation.IsIrreducible`, `UniversalEnvelopingAlgebra.isPrimitiveElem_iff_mem_range_ι`, `TauCeti.Subcoalgebra`; searched and absent: Yetter–Drinfeld modules, Nichols algebras, coradical filtration, Loewy length of an object.
- Cross-roadmap citations resolved: 9 (table above), all on main or in this pull request.
- Automatic checks: the one failure (no `Suggested.lean`) is real, R01; dependency check clean.
- Elaboration: there is no Lean file to elaborate; two probe statements (2.3 for groups, 3.3) elaborated with `sorry` as the only warning.
- Description: read against the folder's change; it says no Lean is added, which the head confirms.

## Not verifiable

- Montgomery, *Hopf Algebras and Their Actions on Rings*, and Taft–Wilson 1974: no legal copy was looked for beyond the citations EGNO gives; the README cites neither with a locator.
- The published pagination of Andruskiewitsch–Schneider: the arXiv version (v1) was read, cited here by its own numbering.

## Source issues

- **Gap** in EGNO at Proposition 4.12.6, p. 81: the source says the Loewy bound holds for all objects of a tensor category with the Chevalley property; it should be for nonzero objects, since for two zero objects it reads 0 ≤ −1; affects nothing.
- **Misprint** in EGNO at Theorem 8.25.3, p. 257: the source says the projection `p` is defined by a formula whose left side is written with `π`; it should be `p(a) = a₁S(π(a₂))`, as in the proof of Proposition 8.25.5; affects nothing.

## For the human reviewers

- Personal data: `TauCetiRoadmap/CoalgebraFiltrationsAndChevalley/README.md` line 149 carries a contribution line with an email address and the names of AI tools, inside "Scope and ownership".
- Source checking: the description says EGNO locators were "checked against existing index summaries", not the text; two of thirteen were found misdirected (C01, C02). EGNO was read here in the authors' final version on an author's page.
