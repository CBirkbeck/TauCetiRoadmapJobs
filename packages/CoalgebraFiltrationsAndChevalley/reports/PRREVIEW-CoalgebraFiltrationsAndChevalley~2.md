# Review of CoalgebraFiltrationsAndChevalley (pull request #6418 at 44006b4)

**Verdict:** needs changes

**Summary.** Needs changes: the folder is unchanged since the previous review (0 lines; the new commit touches only BraidedFusionWittAndCores and FusionArithmeticAndLifting), so both findings stand. The folder still has no `Suggested.lean` although Chevalley's theorem of 2.3 and the absence of primitives of 3.3 are statable at the pins, and 3.1 still builds on a "native Yetter–Drinfeld interface" that neither pinned library has, without citing its owner NonsymmetricTannakaReconstruction §5.4. No stated theorem was found false. The eight small corrections and two format notes of the previous review are also unaddressed; two points remain for the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, and headline theorems of the roadmap are statable at the pins

The folder holds `README.md` and `metadata.toml` only, so the module `TauCetiRoadmap.CoalgebraFiltrationsAndChevalley.Suggested` does not exist and the roadmap has no acceptance test. Nothing in the README says that the headlines cannot be stated.

They can. Both of the following were elaborated again at this head against the pinned Mathlib, with `sorry` as the only warning: for `ρ : Representation k G V` and `σ : Representation k G W` over a field with `CharZero k`, `V` and `W` finite-dimensional, `[ρ.IsIrreducible] [σ.IsIrreducible]`, the conclusion `IsSemisimpleRepresentation (ρ.tprod σ)` (2.3); and for `[Bialgebra k H] [Module.Finite k H]` with `CharZero k`, `Bialgebra.IsPrimitiveElem k x → x = 0` (3.3). The Lie-algebra form of 2.3 is statable in the same way with `LieModule`. The injectivity criterion of 1.2 and the injectivity of `U(Prim(H)) → H` of 4.1 need only short definitions with real bodies (the wedge, the coradical as the supremum of the simple `TauCeti.Subcoalgebra`s, the Lie subalgebra of primitives).

Add `Suggested.lean` stating these, and name in its module docstring the headlines that are not statable and the carrier each lacks (the Loewy bound of 2.1 for a tensor category with the Chevalley property, the bosonization of 3.2, the Nichols algebra of 3.1, the decomposition of 4.2 if the smash product is not written as a definition).

## R02 (P2) — Section 3.1 uses a "native Yetter–Drinfeld interface" that the pinned libraries do not have; its owner, NonsymmetricTannakaReconstruction §5.4, is not cited

In 3.1 (line 99) the text still says "Use the native Yetter–Drinfeld/centre interface over a Hopf algebra with bijective antipode", and the Needs line (line 105) lists "Tau Ceti braided Hopf and centre APIs" and HopfBraidingAndDoubles §§3.1–3.2. An implementer who looks for that interface finds nothing: a search of the pinned Mathlib and the pinned Tau Ceti for Yetter–Drinfeld modules returns no declaration (the libraries have the monoidal centre only). The category `YD(K)` of left-left Yetter–Drinfeld modules, with exactly the compatibility `δ(h·v) = h₁v₋₁S(h₃) ⊗ h₂·v₀` and the braiding `c(v⊗w) = v₋₁·w ⊗ v₀` that 3.1 spells out, is a target of NonsymmetricTannakaReconstruction §5.4 on main, and HopfBraidingAndDoubles (line 12 of its README on main) itself names that section as the supplier of general Yetter–Drinfeld modules. So 3.1 is written as if supplied by the library, restates a definition another roadmap owns, and its Needs line misses the section it rests on.

Replace "the native Yetter–Drinfeld/centre interface" by the Yetter–Drinfeld category of NonsymmetricTannakaReconstruction §5.4, add §5.4 to the Needs line of 3.1 (and correct the matching sentences of the Summary, line 5, and of the supplier contracts), and keep the two displayed formulas as the convention check against that section rather than as a new definition. §5.4 does not assume a bijective antipode; the sentence should say where 3.1 needs it (invertibility of the braiding, the finite duals).

## C01 — The source line of 0.1 points at sections that contain no socle, radical or Loewy length

Line 21 cites EGNO §§1.3, 1.5 and 1.12: the definition of an abelian category, length and Jordan–Hölder, and the finite dual of an algebra. The socle filtration, the Loewy length and the least-length characterization are in §1.13 (Definition 1.13.1 and the paragraph after it, pp. 16–17). Cite §1.13 there, with §1.5 for length; §1.12 supports nothing in 0.1.

## C02 — The bosonization of 3.2 is cited to EGNO §5.11, which does not contain it

Line 111. EGNO §5.11 has pointedness, the Hopf filtration (Remark 5.11.5), the generation conjecture and Proposition 5.11.9. The statement `gr H ≅ R # k[G(H)]` is Proposition 8.25.5 (p. 258), Radford's theorem is Theorem 8.25.3 (p. 257), and the Nichols comparison in the degree-one-generated case is the discussion before Proposition 8.25.9. Cite those in 3.2; the References entry for EGNO lists neither §8.25 nor §1.5.

## C03 — In 3.2 the "additional primitive-space condition Prim(R)=R₁" always holds

For the coinvariants `R` of `gr H → k[G(H)]`, `gr H` is coradically graded, so `R(0) = k` and `R(1) = Prim(R)` without further hypothesis (Andruskiewitsch–Schneider, properties (a) and (b) before Definition 1.15, arXiv:math/0110136v1). Hence in the degree-one-generated case `R → B(R₁)` is an isomorphism outright, and the sentence reads as if a case were left open. Say that `Prim(R) = R₁` is proved here for the diagram, and keep the warning about a general pre-Nichols algebra for braided Hopf algebras that are not diagrams.

## C04 — The "equivalence" of 2.1 between the Chevalley property and closure under tensor is the definition

Conventions (line 13) define the Chevalley property as: the tensor product of two semisimple objects is semisimple. Its equivalence with closure of the semisimple subcategory under tensor holds by unfolding and asks an implementer for nothing. The comparison with content is EGNO Remark 4.12.7: the bound `Lw(X⊗Y) ≤ Lw(X)+Lw(Y)−1` for simple `X`, `Y` implies the property.

## C05 — The Check of 2.2 computes nothing

"A filtration formed without tensor-closed C₀ has no asserted multiplicative associated graded Hopf structure" describes what the text does not claim; no candidate definition can fail it. An instance that can: for `G = S₃` in characteristic 2 and `H` the coordinate Hopf algebra of `G`, the two-dimensional simple module `V` is projective, `V⊗V` is projective of dimension 4 and contains the trivial module, hence its two-dimensional uniserial projective cover, and is not semisimple; so `H₀·H₀ ⊄ H₀` (compare EGNO Exercise 4.12.8).

## C06 — The scope gives the Nichols algebra to 3.1 without saying how it relates to HopfologicalAlgebra §7.3

Line 147 says "§3.1 owns the Nichols algebra interface". HopfologicalAlgebra §7.3 on main constructs Nichols algebras in the bicharacter-braided graded ambient (rank one, the Taft algebra as bosonization). The general `B(V)` over `YD(K)` is a different generality and is planned nowhere else, but the README does not say so. Add one clause: 3.1 owns `B(V)` for an arbitrary Yetter–Drinfeld module, of which the diagonal cases of HopfologicalAlgebra §7.3 are instances; and take the Taft example of 3.3 from that section.

## C07 — Library facts the layers rest on exist at the pins and are not named

4.1 uses "the primitive-element description of an enveloping algebra"; the pinned Tau Ceti proves it as `UniversalEnvelopingAlgebra.isPrimitiveElem_iff_mem_range_ι` and `primitiveEquiv` (`TauCeti/Algebra/Lie/UniversalEnveloping/Primitive.lean`), over a commutative ℚ-algebra. The skew-primitive convention of line 12 is Mathlib's `Coalgebra.IsSkewPrimitiveElem R g h` with `Coalgebra.skewPrimitive`, and the subcoalgebra facts are `TauCeti.Subcoalgebra`, `TauCeti.Subcoalgebra.exists_finiteDimensional_subcoalgebra_mem` and `TauCeti.Comodule.matrixCoefficientSubcoalgebra`. Name them in the Needs lines and in the supplier contracts, so that "native" can be checked and nothing is rebuilt.

## C08 — Three of the four references are never cited, and none has a locator

Taft–Wilson, Montgomery and Andruskiewitsch–Schneider appear only in the References list. EGNO attributes Corollary 1.13.6 to Montgomery's Theorem 5.4.1 and Proposition 1.13.8 to her Theorem 5.3.1, and the diagram, the bosonization of `gr H` and the Nichols algebra are §§1–2 of Andruskiewitsch–Schneider (Definition 2.1, Proposition 2.2). Put these locators at 1.1, 1.2, 3.1 and 3.2, or drop the entries that support nothing.

## N01 — Two terms are not the literature's

"finite-image algebraic envelopes" (2.3) seems to mean the Zariski closure of the image of the group in `GL(V)`, which is not finite; "the infinitesimal Yetter–Drinfeld module" (3.2) is `R(1)`, whose braiding Andruskiewitsch–Schneider call the infinitesimal braiding (Definition 1.15). Use those names or define the new ones.

## N02 — A Check pinning the index shift in 0.2 would help

With `Soc⁰ = 0` the comparison of 0.2 is `Socⁿ⁺¹(M) = ρ⁻¹(M ⊗ Cₙ)`; for `C` over itself `Socⁿ⁺¹(C) = Cₙ`, and the group coalgebra has `Soc¹ = C₀ = C`. A version shifted by one fails the second.

## Previous findings

- R01 — not repaired: the folder still holds `README.md` and `metadata.toml` only; no `Suggested.lean`.
- R02 — not repaired: line 99 still reads "Use the native Yetter–Drinfeld/centre interface over a Hopf algebra with bijective antipode"; the Needs line of 3.1 does not cite NonsymmetricTannakaReconstruction §5.4.
- C01 — not repaired: line 21 still reads "Source: EGNO §§1.3, 1.5 and 1.12."
- C02 — not repaired: line 111 still reads "Source: EGNO §5.11."
- C03 — not repaired: 3.2 still says "prove it is an isomorphism under the additional primitive-space condition Prim(R)=R₁".
- C04 — not repaired: 2.1 unchanged.
- C05 — not repaired: the Check of 2.2 unchanged.
- C06 — not repaired: line 147 still reads "§3.1 owns the Nichols algebra interface" with no mention of HopfologicalAlgebra §7.3.
- C07 — not repaired: no library declaration is named in 4.1, the Conventions or the supplier contracts.
- C08 — not repaired: the References list is unchanged.
- N01 — not repaired: both terms stand.
- N02 — not repaired: 0.2 has no such Check.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.3 Chevalley theorem (R01) | `S₃` in characteristic 2; Lean probe at the pins | `V⊗V` projective of dim 4, contains `P(1)`: not semisimple, so characteristic zero needed; `IsSemisimpleRepresentation (ρ.tprod σ)` elaborates | true; statable | R01 |
| 3.3 no nonzero primitives (R01) | `k[x]/(xᵖ)` in characteristic p; Lean probe | `x` primitive, dimension p: fails in char p; `Bialgebra.IsPrimitiveElem k x → x = 0` with `Module.Finite`, `CharZero` elaborates | true; statable | R01 |
| 3.1 Yetter–Drinfeld formulas (R02) | compared with NonsymmetricTannakaReconstruction §5.4 on main | both give `δ(h·v) = h₁v₋₁S(h₃) ⊗ h₂·v₀`, `c(v⊗w) = v₋₁·w ⊗ v₀`, left-left; pins: 0 Yetter–Drinfeld declarations | formulas agree; interface not native | R02 |
| 3.2 `R → B(R₁)` (C03) | diagram `R` of coradically graded `gr H` | `R(0) = k`, `R(1) = Prim(R)` always | hypothesis automatic | C03 |

The rows for the other statements stand as in the previous review, of `5f1fd72`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | HopfBraidingAndDoubles §§3.1–3.2 | yes (main) | yes for the double/centre; the Yetter–Drinfeld model is not there (it defers to NonsymmetricTannakaReconstruction §5.4) | R02 |

No section changed; the other eight citation rows stand as in the previous review.

Dependency check output: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`.

Overlap check: read HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, GenericQuantumGroupTensorCategories (and HopfologicalAlgebra §7.3); Yetter–Drinfeld modules and Radford's projection: NonsymmetricTannakaReconstruction §5.4 (R02); diagonal Nichols algebras and the Taft algebra: HopfologicalAlgebra §7.3 (C06); the finite double: HopfBraidingAndDoubles; coradical filtration, Chevalley property, general `B(V)`, Cartier–Gabriel–Kostant: no other owner on main or at the open heads.

Source independence: changed passages only: none changed, 0 passages compared; as in the previous review, largest share EGNO, 13 of 13 source lines; contents compared with EGNO: independent (arrangement not compared again, no layer added, removed or reordered).

Research link: Layers 1–3 are the framework of the Andruskiewitsch–Schneider classification of pointed Hopf algebras (2002: diagram, bosonization, Nichols algebra, generation conjecture, EGNO Conjecture 5.11.7); Layer 4 is the Cartier–Gabriel–Kostant theorem. Rests on the README's references and on EGNO §§5.11, 8.25 and the Andruskiewitsch–Schneider text as read.

- Source locators checked against the text: 0 new (no passage changed); the 13 EGNO and 2 Andruskiewitsch–Schneider locators of the previous review stand.
- Library declarations checked at the pins (unchanged since `5f1fd72`): `Representation.tprod`, `IsSemisimpleRepresentation`, `Representation.IsIrreducible`, `Bialgebra.IsPrimitiveElem` (by elaboration), `UniversalEnvelopingAlgebra.isPrimitiveElem_iff_mem_range_ι` (Tau Ceti); searched and absent: Yetter–Drinfeld modules.
- Cross-roadmap citations resolved again: 2 (NonsymmetricTannakaReconstruction §5.4 and HopfBraidingAndDoubles on main).
- Automatic checks: the one failure (the folder has no `Suggested.lean`) is real, R01; dependency check clean.
- Elaboration: there is no Lean file to elaborate; the two probe statements of R01 elaborated with `sorry` as the only warning.
- Pull request text: read against this head. The count of 59 numbered sections over the five new roadmaps holds (11+13+11+14+10), "no Lean implementation or proof is added" holds, and the changes of the new commit lie in the two folders the description names; nothing to correct for this folder.

## Not verifiable

- Montgomery, *Hopf Algebras and Their Actions on Rings*, and Taft–Wilson 1974: not read; the README cites neither with a locator.
- The published pagination of Andruskiewitsch–Schneider: the arXiv version (v1) was read, cited here by its own numbering.

## Source issues

- **Gap** in EGNO at Proposition 4.12.6, p. 81: the source says the Loewy bound holds for all objects of a tensor category with the Chevalley property; it should be for nonzero objects, since for two zero objects it reads 0 ≤ −1; affects nothing.
- **Misprint** in EGNO at Theorem 8.25.3, p. 257: the source says the projection `p` is defined by a formula whose left side is written with `π`; it should be `p(a) = a₁S(π(a₂))`, as in the proof of Proposition 8.25.5; affects nothing.

## For the human reviewers

- Personal data: `TauCetiRoadmap/CoalgebraFiltrationsAndChevalley/README.md` line 149 carries a contribution line with an email address and the names of AI tools, inside "Scope and ownership".
- Source checking: the description says EGNO locators were "checked against existing index summaries", not the text; two of thirteen were found misdirected (C01, C02). EGNO was read in the authors' final version on an author's page.
