<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48300#issuecomment-8148835898 -->
Red team round 1 pass a (claude) of 5b99b0e

Verdict: needs_changes

**Source independence:** 12 passages compared with 4 sources (MilneADT III §5; OAI26TCD at four places; Asok09 §4; OAI26lib, two files), none shared beyond formulas; largest share OAI26lib, 43 of 53 locators; contents compared with OAI26lib by the folders its locators name, no full listing read: independent (1.1 and 2.3 each draw on several folders, 1.5 and 1.6 are taken out of theirs, and the order rings, maps, sequence is forced by the needs lines of 2.3 and 3.4).

**Research link:** The sequence is the step at the characteristic in the formal proof (OpenAI 2026, library and preprint) that the Birch and Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of `Ш`; its nearest published form is Milne 2006, III Theorem 5.1. Rests on the README and on MilneADT, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the sequence, `pc`, `ṽ`, the box algebra, windows and test rings, carried by the OpenAI formal library (two files read); 3.7 is the same sequence for `E(A)`. Field: arithmetic geometry. Refereed neighbour: Milne, Arithmetic Duality Theorems (BookSurge 2006, read). No cited author is the pull request's.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) AbelianDualityAndLiftingPartII §1.1(a) is cited for four facts about weak completions that it does not state

   An implementer who opens the cited clause to find the extension property finds a definition and three
   other facts, and the edge from these clauses to the section that does state it is missing from the
   needs lines. The opening of 1.2 (README lines 473–477) says that weak completions are those of
   AbelianDualityAndLiftingPartII §1.1(a) "with its extension property"; the routes of 1.1(e) (line 229)
   and 1.2(d) (lines 528–531) cite that clause for the extension property and for "the weak completion
   keeps the regularity of `p`"; 1.6 (lines 739–740) uses `W/pⁿW = A/pⁿA` and the separatedness of `W`
   under the same citation; and the Conventions (lines 101–103) say that AbelianDualityAndLiftingPartII
   "restates them in its §§1.1(a) and 3.5(d)". At that roadmap's current head, §1.1(a) gives the
   definitions and proves (i)–(v): completeness implies weak completeness, functoriality with `A → W`
   bijective for weakly complete `A` and the case `C = A`, dagger-finite rings, two further cases, and
   flatness. The unique extension of ring maps, `W/pⁿW ≅ A/pⁿA`, the weak completeness of `W`, the
   regularity of `p` on `W` and the integral clause are all in clause (a) of the section on weak
   completeness relative to a subring that the same package adds at the end of AdicSpacesPartIV Layer F1,
   which §1.1(a) names only as the source of its definitions and of (ii). Only 1.2(a) lists that section
   on its needs line. The mathematics is available; the citation points one hop short. Smallest repair:
   in the opening of 1.2, in the routes of 1.1(c), 1.1(e), 1.2(b)–(d), 1.2(g) and 1.6, and in the entry
   for §1.1(a) under the supplier contracts, attribute these four facts to that section of AdicSpacesPartIV
   Layer F1 (as 1.2(a) already does for the integral clause), add it to the needs lines of those clauses
   and to the Dependencies of Layer 1, and change "restates them" in the Conventions to say what §1.1(a)
   restates (the definitions and (i)–(v)).

2. **F02** (P2) SchemeAndStackFoundations §2.9 does not give the vector group `𝔾_aⁿ` as a smooth commutative group scheme, which 3.4(h) needs from it

   3.4(h) (README lines 1126–1130) presents `Rⁿ` as "the vector group `Z = 𝔾_aⁿ` with its coordinates
   (SchemeAndStackFoundations §2.9)" and then applies the fibrewise criterion 3.4(a), whose hypotheses are
   that `Z` is a smooth commutative group over `Spec R` in the sense of the Conventions (a group object of
   `Over S`, separated and of finite type) with a Lie algebra of dimension `n` at every field point; the
   supplier contract (line 1464) repeats "`𝔾_a` on the big site and the vector groups". On main, §2.9
   defines `bigSheaf F`, a sheaf of modules on the big site, and `𝔾_a` as the abelian sheaf under
   `(O_S)^a`; it states representability only for `μ_n`, and has neither a group scheme `𝔾_aⁿ`, nor its
   smoothness, nor its points `Rⁿ` as a scheme. The filed text (board issue 45401, "Owned elsewhere" and
   §4(h)) has the same citation, so it is carried as filed; the finding is that the cited section does
   not state what is used. Smallest repair: keep §2.9 for the sheaf and cite beside it the owner of the
   scheme: the vector group `V(F) = Spec_S Sym(F^∨)` that AbelianSchemesAndArithmeticModuli §A4.2 takes
   from AlgebraicVectorBundles L2B (3.7 already reaches its vector group this way), with `F = O_Sⁿ`, or
   Mathlib's `AlgebraicGeometry.AffineSpace`; and say in one clause that `Z` is smooth of relative
   dimension `n` with connected fibres, which (h) uses twice.

**Summary.** Two findings, both P2 and both about supplier citations that do not state what the text
takes from them; no stated result was found false. Three small corrections and three format notes, none
blocking. Every statement of the three layers was recomputed on boundary cases (table below), all
library names were opened at the pins, and all cross-roadmap citations were opened at main or at the
supplier's current head.

## C01 — The summary and the Lean docstring state the sequence over a base for every abelian scheme, 3.7 for one of constant relative dimension

The second headline bullet (lines 27–29) and the module docstring of `Suggested.lean` (lines 31–35)
state the sequence for an abelian scheme over any `S` with `p = 0`; 3.7 (line 1175) assumes the relative
dimension constant, equal to `g`. Nothing false results: the relative dimension is locally constant,
`S` is the disjoint union of the open and closed loci where it is constant, and every clause of 3.7(c)
is local on `S`. Either say that in one sentence of 3.7 (so the statement is the general one the summary
gives), or add the hypothesis to the two summaries.

## C02 — 1.1(e) rests on the `p`-adic completeness of `W(R)` without naming the declaration that gives it

The clause says `W(R)` is weakly complete "being `p`-adically complete" (lines 225–226) and its needs
line lists `WittVector.teichmuller`, `WittVector.frobenius` and `WittVector.equiv` only. Mathlib has the
fact, `WittVector.isAdicCompleteIdealSpanP` in `Mathlib/RingTheory/WittVector/Complete.lean`; name it on
the needs line and under the Mathlib contracts with the hypothesis on the coefficients it carries.

## C03 — The Dependencies of Layer 2 give 2.3(e) no supplier although its statement is about the universal vector extensions of AbelianDualityAndLiftingPartII §1.2(c)

"2.3(e) uses clause (d) of its section" (line 977), and the needs line of 2.3(e) is "(d)". The statement
takes two universal vector extensions "(all rings as test rings)" directly from §1.2(c), and its
Comparison uses the Comparison of §1.2. Add that clause, as 2.3(d), (f) and (i) have it.

## N01 — Two packages on the board add a section 4.27 to SchemeAndStackFoundations

This package adds Jouanolou's device as §4.27; the package of AbelianDualityAndLiftingPartII adds a
section on Hilbert schemes under the same id (and one as §4.26, an id main already uses). The second to
merge renumbers its addition and its citations.

## N02 — "§3.3 there" and "§3.4 there" in the Comparison of 3.4(d) stand for AdditivePolynomialsAndWoundUnipotentGroups inside a section numbered 3.4

Lines 1077–1078; likewise "§RD.0.4 there" in the Comparison of 1.1(h) (line 342). Writing the roadmap's
name before each id removes the ambiguity for a reader and for any tool that reads ids.

## N03 — The addition could say which clause of §2.3 and §2.6 it uses

The unit for SchemeAndStackFoundations §4.27 cites §2.3 (torsor classes) and §2.6 (quasi-coherent
cohomology) for the vanishing of the class of `g^*X̃` on an affine scheme; naming the statement of §2.6
used (vanishing of higher cohomology of quasi-coherent modules on affine schemes) would let a reader
check the step without reading the section.

## The pass: declarations of Suggested.lean

No Lean was run in this pass. The elaborated types the worker produced for the three declarations were
compared with the README; none lost a binder.

| declaration | context | README | instances computed | result |
|---|---|---|---|---|
| `boxIdeal` (def, real body) | `(R) [CommRing R] {I} [Fintype I] (p : ℕ) (a : I → I → R)`; no section variables | 1.5, the ideal `(x_i^p − Σ_j a_ij x_j)` | `I = ∅`: span of the empty set, `⊥`; `I = {1}`, `p = 2`: `(x² − ax)` | agrees |
| `BoxAlgebra` (abbrev, real body) | same binders | 1.5, `K(a)` | `I = ∅`: `R`; `R = 0`: `0` | agrees |
| `exists_basis_boxMonomials` (theorem, `sorry`) | adds `{p} (hp : 1 < p)` | 1.5 | `R = 0`: both sides subsingleton, a basis exists; `I = ∅`: index type `∅ → Fin p` has one element, basis `{1}` of `R`; `p = 1`, `|I| = 1`, `a = 1`, `R = ℤ`: `K(a) = ℤ[x]`, index type of size 1, false, excluded by `hp`; `I = {1,2}`, `p = 2`, `a` the swap: basis `1, x₁, x₂, x₁x₂`, 4 = 2² | true as typed, at the README's generality |

Padding: none. The theorem does not follow from one library lemma: `MonomialOrder.IsGroebnerBasis.basisQuotient`
needs a Gröbner basis, which the S-polynomial computation of the route supplies. Headlines: the box
algebra is stated; 3.4 and 3.7 are named in the module docstring as not statable, and the pins bear that
out (Verschiebung exists in Tau Ceti for elliptic curves only; no universal vector extension in either
library).

## The pass: README targets

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 1.1(a) returning elements, `φ = a⁻¹` | `p = 2`, `𝔽_8`, `α³ = α + 1` | `α⁴ = α² + α`; `a(α² + α) = α⁴ + α² = α` | holds |
| 1.1(c) `δσ = pσδ` | `T⁻¹`, `p = 2`; wrong model `d/dT` at `T` | `−2T⁻²` both sides; `pT^(p−1)` against `p` | holds; wrong model excluded |
| 1.1(c) Frobenius lift | `x = y + pz` | `σ(x) − x^p ≡ σ(y) − y^p ≡ 0` mod `p` | holds |
| 1.1(d) `c_i` unique | `x = 1/(1 − pT)` | `c_i = p^i` (`i ≥ 0`), `0` (`i < 0`); `c_0(T·T⁻¹) = 1 ≠ 0·0` | holds |
| 1.1(e) `ev_u` | `R = 𝔽_p`, `u = 1`, `p = 2`; `𝔽_4`, `u² ≠ u` | `1/(1 − 2) = −1`; `[u]² = [u²] ≠ [u]` | holds |
| 1.1(f)(ii) on `W` | Tau Ceti lemma with `f = d`, `s = {0, 1}`, `a_0 = 1`, `a_1 = −1` | `Σ a_i F^(d·i) x = x − F^d x`, `a_0` has constant coefficient `1 ≠ 0` | the instance is right |
| 1.1(f)(vi) | `m = 0`, `p = 2`; `n ≤ m` | `2` not a unit; `x = 1` | boundary as stated |
| 1.1(g) saturation, completeness | `A = k((T))`, `p = 0` in `A`; `p` regular | `px = 0` periodic, `x` not; `f^m(px) − px = p(f^m x − x)` | holds |
| 1.1(h) `ε_∞ = −1` | `T` | `ι_∞(δT) = T⁻¹`; `δ_∞(T⁻¹) = (−1)(−1)T⁻¹` | holds |
| 1.1(j) order bound | truncation at `n`; `n = 0`; `x = 1/(1 − pT)` | products of at most `k + 1 ≤ n` elements, order `≥ −cn`; `x ≡ 0` mod `1`; support `1`, not `0` (`p ≠ 0` mod `p²` at `i = 1`) | holds |
| 1.1(k)(ii) | overlap of the two prescriptions; `j = 0`, `g = 1` | `g_i = (x_0)_i` for `i < j`, `g_i = (x_∞)_(−i)` for `i > −j`, agree on `−j < i < j` iff projection `0`; `j = 0` leaves `g_0` free | holds, `j > 0` needed where stated |
| 1.1(k)(iii) | coefficient of the product at both ends; `p = 2`, `n = 1`, `b = T`, `j = 2`, `x = (1, 0)` | both ends give `b_(i−pk)·a(·)`; `|i − pk| > (p − 1)j ≥ cn`; `(0, 0, 1)` both sides | holds |
| 1.1(l) | `I = {1}`, `p = 3`, `ℤ/9` | `DE = 3`; `D(3, 0) = 0` | holds |
| 1.2(a) | free module over a separated ring; `B = 0` | `⋂ pⁿ(⊕A) = ⊕ ⋂ pⁿA = 0` | holds |
| 1.2(b), (c) | `A = 𝔽_p`, `S = 𝔽_p[X]` | `ker δ = (X²)`; `x − i(x(0)) ∈ (u)` twice | holds |
| 1.2(e) | `m = 0, 1`; `ℤ[x]/(2x)` | `0`, `R`; `ℤ ⊕ (ℤ/2)x` not projective | holds |
| 1.2(f) | `R = ℤ`, `f = 2`; `R = 0` | `𝔽_2 ⊗ f = 0`; hypothesis empty, `M = N = 0` | holds |
| 1.2(g) | `A = R × R` over `ℤ_p` | `(ker ε)^m = (x)`, `x ↦ 0` in every jet | domain hypothesis needed, as stated |
| 1.2(i), (j) | `𝔾_m`, `(ℤ_5, (5))` and `(ℤ, (5))` | units lift; `2 ∈ 𝔽_5^×` has no lift among `±1` | holds |
| 1.5 route | S-polynomial of `g_i`, `g_j`; `L_i = 0`; `R = 0` | `x_j^p g_i − x_i^p g_j = L_j g_i − L_i g_j`; exponents of `x_i`: `≥ p` against `≤ 1` | remainder `0`; holds |
| 1.6 | `T d/dT` on `Σ p^m T^m`; `p = 0`, `p = 1` | `Σ m p^m T^m = pT/(1 − pT)²`; `W = A`; `W = 0` | holds |
| 2.3(b) | `𝔾_a`, `𝔾_m` over `𝔽_p` | `V = 0`, `V = 1` | holds |
| 2.3(h) totality | `n = 1`, `M = 0`, `R = 𝔽_p`; `R = 𝔽̄_p[w]/(w^p)`; `n = 0`; `R = 0` | `S₀ = R[x]/(x^p)`, `x·v = 0` forces `v = 0` by 1.5; over fields alone `v = 1` passes | holds; local rings needed |
| 2.3(i) | `pc∘ṽ` | `Fr_E V_E x − F̃r Ṽ x = px − px` | holds |
| 3.4(a) | `0 → 𝔾_a → 𝔾_a²`; `g = F` on `𝔾_a`, `f = 0` | dimension count `2 ≠ 1`; kernel `α_p` has points over `K[ε]/(ε^p)`, hypothesis fails | hypotheses exclude both |
| 3.4(d) | induction on the functionals with no coassociativity assumed | `(Λ_b * λ_j)(w^d) = (b_j + 1)Λ_b(w^b)` at `d = b + e_j`, `0` at other `d` of degree `≤ |b| + 1`; `b_j + 1 < p` | holds as stated |
| 3.4 headline | `R = 𝔽_p`; `R = 0` | image of `pc` has `pⁿ|A(s)|/|A(s)| = pⁿ` elements; all groups `0` | holds |
| 3.7 | `y² = x³ + x` over `𝔽_5`; `g = 0`; rigidity with `λ = −u_V` | 4 points, trace 2, `C(𝔽_5)[5] = 0`, `t⁴ = m` has a root in `𝔽_5^×` iff `m = 1`; trivial groups; difference of `V_E` and `E(V)` is `0` | holds |
| addition §4.27 | `m = 0`; `ℙ^m`; one section on `ℙ¹` | `X̃ = X`; `Σ λ_j x_j = 1`; `π` the inclusion of `𝔸¹`, not onto | holds |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(a), (b) | NeronModelsAndHeights §1.1(a) | yes, at its open head | yes | end maps over every ring, injectivity, square with coefficient maps |
| 1.1(c), (e), 1.2(b)–(d), (g), 1.6 | AbelianDualityAndLiftingPartII §1.1(a) | yes, at its board head | in part | R01: extension property, quotients, regularity are in AdicSpacesPartIV Layer F1 |
| 1.1(f), (g), (h), (i), (l) | AbelianDualityAndLiftingPartII §1.1(b) | yes | yes | reductions |
| 1.2(a) | AdicSpacesPartIV Layer F1 (section on weak completeness relative to a subring) | as an addition of AbelianDualityAndLiftingPartII | yes | integral clause is its (a) |
| 1.2(h) | AbelianDualityAndLiftingPartII §1.1(a) | yes | yes | (iii) Noetherian, (iv) dagger-finite subrings |
| 1.2(i), (j) | SchemeAndStackFoundations §4.27 | the unit this package adds | yes | next free id on main (main ends at 4.26); N01 |
| 1.2(i) | AbelianDualityAndLiftingPartII §3.5(d) | yes | yes | second statement, smooth `A → B` |
| 1.2(i), (j) | AbelianDualityAndLiftingPartII §1.2(c) | yes | yes | |
| 1.2(j) | SchemeAndStackFoundations §0.14 | yes, on main | yes | *henselian_smooth_lifting* |
| 2.3(a), (g) | AbelianDualityAndLifting §1.1(g) | yes, at its board head | yes | |
| 2.3(a)–(c) | AbelianDualityAndLiftingPartII §1.1(c) | yes | yes | both maps to the same `R` |
| 2.3(b), (c), (i) | AbelianDualityAndLifting §3.5(a) | yes | yes | uniqueness gives naturality |
| 2.3(d), (f), (g), (i) | AbelianDualityAndLiftingPartII §1.2(b), (c) | yes | yes | |
| 2.3(f), 3.4(a) | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, at its open head | yes | |
| 2.3(g) | SchemeAndStackFoundations Layer 3 (tangent modules) | as an addition of AbelianDualityAndLifting | yes | |
| 2.3(g) | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle) | as an addition of NeronModelsAndHeights | yes | |
| 3.4(b) | AbelianDualityAndLifting §2.3 | yes | yes | |
| 3.4(g), headline | AbelianDualityAndLifting §3.5(c) | yes | yes | status there as the README reports it |
| 3.4(h) | SchemeAndStackFoundations §2.9 | yes, on main | no | R02 |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A4.2 | yes, on main | yes | |
| 3.7 | AbelianDualityAndLifting §3.5(a), (c) | yes | yes | |
| 3.7, last Check | AbelianDualityAndLifting §3.5(b); AbelianSchemesAndArithmeticModuli §A3.5 | yes | yes | |

Comparisons (not needs): AdicSpacesPartIV §F1.5, PadicDifferentialEquationsAndRigidCohomology §§RD.0.4
and RD.0.5, ReductiveGroupsPartII §RG2.3.7, ReductiveGroups §7a.2,
AdditivePolynomialsAndWoundUnipotentGroups §§1.4, 3.3, 3.4: all found on main under those ids.

## Dependency and section checks

    depcheck: 160 roadmaps, 1038 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
    sections: 0 finding(s) against a8baa2996bb7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and NeronModelsAndHeights
are earlier in the merge order; none of them names this roadmap as a supplier (each lists it as a
consumer).

## Verified sound

- Declarations read: 3 of 3. README targets read: all (1.1(a)–(l), 1.2(a)–(j), 1.5, 1.6, 2.3(a)–(i),
  3.4 with (a), (b), (d)–(h), 3.7), and the one addition.
- Library names opened at the pins: the 40 named theorems, definitions and instances of the Mathlib and
  Tau Ceti lists under the supplier contracts and of the comparisons (the Witt-vector, weak-completion,
  Gröbner, henselian, Frobenius and abelian-scheme declarations, `TauCeti.AlphaP.powerBasis`,
  `TauCeti.GroupScheme.surjective_langMap`, `TauCeti.AmiceRing`), each found under the name and file
  given, with the hypotheses the README attributes to it. The generic carriers listed beside them
  (`Module.Flat`, `MvPolynomial`, `DualNumber` and the like) were not opened one by one.
- Locators verified in the texts: 9. MilneADT III Theorem 5.1 and Lemma 5.3, printed p. 267
  (MilneADT lines 9601–9620), with the last map the difference of the map induced by Verschiebung and
  the relative Frobenius; OAI26TCD Section 1.2 p. 2, Definition 13.3 p. 63, the two uses of Lang's
  theorem on p. 67 inside the proof of Lemma 13.7, and `FV = VF = p` on p. 69; Asok09 Proposition 4.3
  and Remark 4.4; OAI26lib `CrystallineCohomology/ASSpec.lean` (class `AS`, four fields as the README
  lists them) and `CrystallineCohomology/Box.lean` (hypothesis `1 < p`, the names listed).
- Checks tested: the 50 of the README and the 3 of the addition, recomputed; none false, none vacuous.
- Sibling citations checked: the 22 rows above and 7 comparison citations.
- Ownership: derivations of weak completions (1.6) searched for by object in the roadmaps on main and at
  the open heads; no other owner. The box algebra's neighbours (`U(M)`, `α_p`, standard monomials) are
  cited by the README. Ownership of the remaining 1.2 and 2.3 statements against open pull requests was
  not searched object by object.
- Policy: no `lemma`, no `set_option`, no pull-request number, no machine path in the README, the Lean
  file or the addition; the pull request changes only the package folder.
- Filed text: 4 sections compared (with the scope, ownership and notation paragraphs); departures: none.
  The route of §1(j) stands as corrected in the third repair round (`corrected: F01`); Jouanolou's
  device, filed as an addition of TransferToTheTorus at SchemeAndStackFoundations §4.1, is written by
  this package as §4.27 of the same roadmap, the same statement at the id the layer takes; §4(c) is 1.5
  with a route of its own beside the formal library's, the statement unchanged.

## Beyond the filed text

1.2(j) (lifting along henselian pairs), 1.6 (derivations of weak completions), 3.7 (the sequence for
`E(A)` over every base), the Checks, the Comparisons of 1.1(h), 2.3(e) and 3.7, and the unit for
SchemeAndStackFoundations §4.27. All were checked above.

## Not verifiable

- The formal library's files other than `ASSpec.lean` and `Box.lean`, with the declaration names the
  README lists after each: not opened in this pass; the status "Lean accepts a proof" is the
  repository's own account, as the README says.
- Jou73, Lemme 1.5: paywalled, cited by its locator.
- The T2 routes of 2.3(d) (existence of solutions) and 3.4(e): read for consistency with the definitions
  of AbelianDualityAndLiftingPartII §1.2(c); uniqueness and the degenerate case `ι = ∅` were recomputed,
  the existence step was not.

## Questions for the author

- none

Source independence: 12 passages compared with 4 sources (MilneADT III §5; OAI26TCD at four places;
Asok09 §4; OAI26lib, two files), none shared beyond formulas; largest share OAI26lib, 43 of 53 locators;
contents compared with OAI26lib by the folders its locators name, no full listing read: independent
(1.1 and 2.3 each draw on several folders, 1.5 and 1.6 are taken out of theirs, and the order rings,
maps, sequence is forced by the needs lines of 2.3 and 3.4).

Research link: The sequence is the step at the characteristic in the formal proof (OpenAI 2026, library
and preprint) that the Birch and Swinnerton-Dyer formula over function fields follows from finiteness of
one primary part of `Ш`; its nearest published form is Milne 2006, III Theorem 5.1. Rests on the README
and on MilneADT, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central
notions are carried by…") meets the published-mathematics test for the sequence, `pc`, `ṽ`, the box
algebra, windows and test rings, carried by the OpenAI formal library (two files read); 3.7 is the same
sequence for `E(A)`. Field: arithmetic geometry. Refereed neighbour: Milne, Arithmetic Duality Theorems
(BookSurge 2006, read). No cited author is the pull request's.

## Source issues

- none

## For the human reviewers

- **Licence.** `boxIdeal` and `BoxAlgebra` have the same mathematical shape as `ideal` and `AlgebraK` of
  `CrystallineCohomology/Box.lean` in github.com/openai/math (Apache-2.0), under other names and binders.
- **Not tested.** OAI26lib has the largest share of locators; two of its files were read, and its folder
  listing was not, so wording and arrangement were compared only there and by the paths cited.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5b99b0e7c92558815f101d8edd8eaa06c7a7553a", "job": "RT-CrystalsAndSyntomicWindows~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
