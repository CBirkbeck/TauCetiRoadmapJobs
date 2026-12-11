# Review of CharacteristicClasses (pull request #5314 at d35dedd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 118 changed lines since `8671a3a`. Checked: the two added sections, §5a.8 (indecomposables of connected graded algebras) and §6.6 (the suspended Chern character on the Bott generators of π_(2n−1)U(m)), the six added list lines, every supplier citation of the new sections against TopologicalKTheory and AlgebraicTopology, the Tau Ceti and Mathlib declarations §5a.8 names at the pins, and the consumer BorelRegulators. The folder's text is the same as at the head read before; the earlier review had no finding, and none arises now: ⟨s(chₙ),Hur(εₙ)⟩=1 follows for every n≥1 from ch(u)=−v and §6.3's ordered suspension, the hypothesis m≥n is the stable range, every declaration named exists at the pin, and no layer or item of `main` is removed. Accepted with two small corrections (one in untouched text, for a separate pull request) and one format note, none blocking; nothing is left for a human to decide.

## C01 — §5a.8 is stated over every field, characteristic two included, while the opening of Layer C5a says that all general exterior statements of the layer have coefficients ℚ or ℝ

A reader who takes the layer's opening convention at its word will read §5a.8's exterior comparison as a statement over ℚ or ℝ, or will think its characteristic-two clause lies outside the layer. The opening of C5a (lines 2377–2378) says "All general exterior and primitive statements below have coefficients Q or R", and adds that positive-characteristic analogues are not inferred. §5a.8 takes an arbitrary field k (line 2780) and proves that V→Q(Λ(V)) is an isomorphism "including in characteristic two" (line 2800). The mathematics is right at that generality: over 𝔽₂ with V=⟨x,y⟩ in degree 1, A₊=⟨x,y,xy⟩ and A₊·A₊=⟨xy⟩, so Q=V; and it is the generality the consumer asks for.

The layer's existing lines stay as they are, so one sentence at the start of §5a.8 settles it: this section, unlike the rest of C5a, is graded algebra over an arbitrary field k, and no compact group enters it.

## C02 — Untouched text: README, C2.1 (line 1102), names `TauCeti.exists_isThomClass_of_compactSpace`, which the pinned Tau Ceti does not declare

A reader looking for the mod 2 existence result finds nothing under that name. The pinned declaration is `TauCeti.exists_isThomClass_of_two_eq_zero` in `TauCeti/Topology/VectorBundle/MayerVietoris/DirectedUnion.lean`: a Thom class without an orientation whenever 2=0 in the coefficient ring, with no compactness hypothesis on the base. The sentence at line 1102 gives the result a compact base and a single-unit hypothesis that this theorem does not have. In a separate pull request, name the pinned declaration with its own hypotheses.

## N01 — The new row of the supplier table (line 3554) names no declaration and points to §5a.8 instead

The other rows of the table list what they consume by name, and the sentence under the table says "Every declaration named in this table is consumed". Listing the Tau Ceti and Mathlib names in the row would let the table be read on its own.

## Verified sound

Adversarial table: one row per statement the change adds, and the sampled locators the new sections rest on.

| statement | instances tried | values computed (README / independent) | result |
| --- | --- | --- | --- |
| §6.6 target of Φ | X=S^(2n−1) | K^(−1)(S^(2n−1))=K̃(S^(2n)∨S¹)=ℤ⊕0; README: ℤ·u^n | agrees |
| §6.6 bullet 1, m≥n | n=1,m=1; n=2,m=2; n=2,m=1 | π₁U(1)=ℤ; π₃U(2)=π₃S³=ℤ; π₃U(1)=0, not ℤ, so m≥n cannot be dropped | holds; hypothesis needed |
| §6.6 stability route | U(m)→U(m+1)→S^(2m+1) | π_(2n)S^(2m+1)=π_(2n−1)S^(2m+1)=0 exactly when 2n<2m+1, i.e. n≤m | matches m≥n |
| §6.6 degree of s(chₙ) | §6.3: Hper^(−1)=Π H^(2j−1)·v^j | coefficient of v^n lies in H^(2n−1) | consistent |
| §6.6 bullet 2, value 1 | n=1,2,3 | ch(−u)=v; ch(u²)=(−v)²=v²; ch(−u³)=−(−v)³=v³: value 1 each; without (−1)^n: −1, 1, −1 | holds; sign needed |
| §6.6 against §6.3's endpoint normalization | n=1 | §6.3: γ↦u has ch^(−1)(γ)=−U_R·v, so −γ gives +U_R·v, pairing 1 with ∫dt=1 | agrees |
| §6.6 complex form | n=2,3 | (2πi)²=−4π²; (2πi)³=−8π³i | holds |
| §6.6 SU clause, n≥2 | n=1; n=2 | π₁SU(m)=0≠ℤ, excluded; π₃SU(m)→π₃U(m) iso since π₃S¹=π₂S¹=0 | holds |
| §6.6 free vs based classes | U(m) | path-connected topological group, π₁ acts trivially on π_k | holds |
| §6.6 against a source | hatcher-vbkt, Prop. 4.3 and line 4438 | ch on K̃(S^(2n)) has image H^(2n)(S^(2n);ℤ): values ±1 on generators; §6.6 fixes the sign by εₙ | consistent |
| §5a.8 Q^q for q>0; Q⁰=0 | A=k; k[u], \|u\|=2; Λ(x₃,x₅) | Q=0; Q²=k·u, Q⁴=0 although u²≠0; Q³=Q⁵=k, Q⁸=0 while A⁸=k·x₃x₅ | holds |
| §5a.8 V≅Q(Λ V), every field | 𝔽₂, V=⟨x,y⟩ degree 1; ℚ, V=⟨x₃⟩ | A₊=⟨x,y,xy⟩, A₊²=⟨xy⟩, Q=V; Q=ℚ·x₃ | holds |
| §5a.8 graded commutativity of Λ(V) | V odd; char 2 | words of lengths ℓ,ℓ′ commute up to (−1)^(ℓℓ′), equal to the Koszul sign for odd generators; char 2: commutative | holds; oddness used here only |
| §5a.8 tensor-algebra Check | k[x], \|x\|=1 | Koszul rule forces 2x²=0; x²≠0, so only in characteristic 2; Q=k·x | holds |
| §5a.8 extension by zero for `lift` | A=k⊕A₊ | pinned `lift` takes g on all of A vanishing on A₊·A₊; extension by zero on A⁰ supplies it | matches the pin |
| §5a.8 identification with QI of §5a.2 | SU(2); U(2) | I=ℝ[det], QI=ℝ·det; in polynomial degree 2, ⟨tr²,det⟩/⟨tr²⟩ is one-dimensional | matches §5a.2's Checks |
| §5a.8 cotangent comparison | k[u] | (u)/(u²)=k·u; `Ideal.Cotangent I` is I⧸I•⊤ | holds |
| §5a.8 against the pinned free graded-commutative basis | 𝔽₂[e], \|e\|=1 | pinned basis theorem assumes 2 invertible (its docstring: the class of e² vanishes over 𝔽₂); §5a.8's all-characteristic claim is for Λ(V) only, where e²=0 | no conflict, no duplication |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.6 | TopologicalKTheory §T1 | yes (`main`; unchanged by this pull request) | yes | item 4: clutching over disc and cone decompositions, homotopy dependence; T1.6a: stable classification with clutching naturality |
| §6.6 | TopologicalKTheory §T3.4 | yes | yes | iterated right reduced suspension, coordinates appended last, order x then y; cone parameter 0→1 with signs − and + |
| §6.6 | TopologicalKTheory §T4.8 | yes | yes | K*(pt)=ℤ[u,u⁻¹], \|u\|=−2, u=β, Σ²S⁰≃ℂ⁺ by x+iy |
| §6.6 | AlgebraicTopology §5.5 | yes (this head; the pull request's changes to that README are insertions elsewhere) | yes | owns the homotopy long exact sequence of a Serre fibration |
| §6.6 | AlgebraicTopology §8.3 | yes | yes | Hurewicz map and its comparison with the sphere normalization, sign in every degree |
| §5a.8 | no other roadmap (§5a.2 internally) | — | — | Tau Ceti and Mathlib names checked at the pins, below |

Downstream use: BorelRegulators §2.1's calibration, 4 clauses: s(chₙ) → §6.6's definition; εₙ=(−1)^n clutch(u^n) → §6.6 bullet 1 with TopologicalKTheory §T4.8's u; Hur → AlgebraicTopology §8.3 with §6.6's orientation; values 1 and (2πi)^n → §6.6 bullet 2 (stated for n≥1; the consumer asks for n≥2).

Downstream use: BorelRegulators §4.1, 3 clauses: Q(A) and its homogeneous parts → `TauCeti.Indecomposables`, `TauCeti.Indecomposables.homogeneousSubmoduleEquiv`; extension of the field → `TauCeti.Indecomposables.baseChangeEquiv`, `TauCeti.Indecomposables.homogeneousBaseChangeEquiv`; Q(Λ(V))≅V and agreement with QI of §5a.2 → §5a.8 (stated for associative algebras; the consumer asks for graded-commutative ones).

- Source locators checked: 4 in hatcher-vbkt §4.1 (the definition of ch, hatcher-vbkt line 4191; Proposition 4.2, line 4220; Proposition 4.3, line 4237; Proposition 4.5, line 4266), plus hatcher-vbkt line 4438 as independent support for §6.6. The new sections carry no source locator; §6.6's statement follows from §§6.2–6.3 and the cited supplier sections, as recomputed above.
- Library declarations opened at the pins: the 17 Tau Ceti names of §5a.8, all present under the stated namespaces in `TauCeti/RingTheory/GradedAlgebra/PositivePart.lean`, `TauCeti/RingTheory/GradedAlgebra/PositivePart/BaseChange.lean` and `TauCeti/RingTheory/GradedAlgebra/FreeGradedCommutative.lean` (ℤ-graded carriers, hence the README's extension by zero in negative degrees; the two-sided-ideal lemmas assume the negative pieces vanish); Mathlib's `ExteriorAlgebra.toTrivSqZeroExt` and `ExteriorAlgebra.ι_leftInverse` in `Mathlib/LinearAlgebra/ExteriorAlgebra/Basic.lean`, `Ideal.Cotangent` and `Ideal.mapCotangent` in `Mathlib/RingTheory/Ideal/Cotangent.lean`.
- Cross-roadmap citations resolved: 5 supplier sections (table above) and the 5 consumer sections BorelRegulators §§2.1, 2.3, 4.1, 5.2, 6.0a on `main`, each of which carries the matching need; the added Downstream line is true.
- Added list lines (6, at lines 2862–2863, 3114, 3472–3473, 3554): each true, each names only what a new section needs or which roadmap uses it; none carries a statement, proof, instruction or change to an old entry. The supplier table already had rows for TopologicalKTheory T1, T3.4, T4.8 and AlgebraicTopology 5.5, 8.3.
- The record is kept: 118 insertions, 0 deletions; no layer or item removed or renumbered; §5a.8 follows §5a.7 and §6.6 follows §6.5, each at the end of its layer before Examples; neither id occurs in the README at the merge base. No file outside the pull request's ten folders changes.
- Automatic checks: all passed (one note on the form of the import header, not a remark). Dependency check output: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CharacteristicClasses/Suggested.lean` gives six `declaration uses sorry` warnings and nothing else. The file is unchanged by the pull request; the new sections are supplier units, not headline theorems.
- Seeded sample and earlier remarks: of the sampled targets only §§6.2–6.3 and §5a.2 bear on the change; the others lie in untouched, unaffected text and were not re-read. The earlier review had no finding; its two small corrections and its format note stand unrepaired (the folder's text has not changed) and are repeated above. The pull request's text agrees with this folder's change (two units for BorelRegulators, whose tokens stay on `main`).

Overlap check: read TopologicalKTheory (`main`; it leaves the Chern character to this roadmap), AlgebraicTopology (`main` and this head; owner of the fibration sequence and Hurewicz, both cited), TangentialBordism (`main`; nothing shared). §5a.8 owns only the comparisons it adds to the Tau Ceti declarations it consumes; §6.6 has no other owner (the only other mentions are BorelRegulators' requests for it). The open pull requests that also change this folder merge cleanly with it here, and the description gives their order.

Source independence: changed passages only; 6 passages compared with 1 source (hatcher-vbkt §4.1 and the passage around line 4438), none shared beyond formulas; largest share of the README's locators: dupont-ccc (uncertified, text not held), by the earlier count about 12 of 70; contents not compared, since the change adds, removes and reorders no layer.

Research link: C6's Chern character and Riemann–Roch statements are those of Atiyah–Hirzebruch (1959); C2.4a is Thom (1954). The new §6.6 fixes the normalization BorelRegulators uses for Borel's regulator (Borel 1977; Burgos 2002, Proposition 9.22, as that roadmap cites them). Rests on the README's references and BorelRegulators' citations.

## Not verifiable

- dupont-ccc, Proposition 8.3 (cited by §5a.2, which §5a.8 consumes): uncertified, no legal text held; not checked.

## Source issues

- none

## For the human reviewers

- none
