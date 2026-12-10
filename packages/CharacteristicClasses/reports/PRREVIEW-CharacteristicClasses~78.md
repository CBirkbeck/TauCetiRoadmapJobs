# Review of CharacteristicClasses (pull request #5314 at 1b86216)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 118 changed lines since `8671a3a`. Checked: the two added sections, §5a.8 (indecomposables of connected graded algebras) and §6.6 (the suspended Chern character on the Bott generators of π_(2n−1)U(m)); the five added list lines; every supplier citation of the new sections against TopologicalKTheory and AlgebraicTopology on `main`; the Tau Ceti and Mathlib declarations at the pins; and the consumer BorelRegulators. Both sections are correct as stated. The value ⟨s(chₙ),Hur(εₙ)⟩=1 follows from ch(u)=−v and the ordered suspensions of §6.3 for every n≥1, every declaration §5a.8 names exists at the pin, and no layer or item of `main` is removed, so there is no finding. Accepted with two small corrections (one of them in untouched text, for a separate pull request) and one format note, none blocking; nothing is left for a human to decide.

## C01 — §5a.8 works over every field, including characteristic two, but the opening of Layer C5a still says that all general exterior statements of the layer have coefficients ℚ or ℝ

A reader who trusts the layer's opening convention will take §5a.8's exterior comparison to be a statement over ℚ or ℝ, or will think the characteristic-two clause is outside the layer's scope. The opening of C5a (lines 2379–2380) says "All general exterior and primitive statements below have coefficients Q or R". §5a.8 (line 2780) takes an arbitrary field k and proves that V→Q(Λ(V)) is an isomorphism "including in characteristic two" (line 2800). The mathematics holds in that generality: over 𝔽₂ with V=⟨x,y⟩ in degree 1, A₊=⟨x,y,xy⟩ and A₊·A₊=⟨xy⟩, so Q=V. This is also the generality that BorelRegulators asks for.

The layer's existing lines stay as they are, so one sentence at the start of §5a.8 would settle it: say that this section, unlike the rest of C5a, is graded algebra over an arbitrary field k, and that no compact group enters it.

## C02 — Untouched text: README, C2.1 (line 1102), names `TauCeti.exists_isThomClass_of_compactSpace`, which the pinned Tau Ceti does not declare

A reader looking for the mod 2 existence result finds nothing under that name. The pinned declarations are:

- `TauCeti.exists_isThomClass_of_two_eq_zero`: a Thom class without an orientation, over an arbitrary base, whenever 2=0 in the coefficient ring;
- `TauCeti.existsUnique_isThomClass_of_subsingleton_units`: uniqueness when 1 is the only unit.

Both are in `TauCeti/Topology/VectorBundle/MayerVietoris/DirectedUnion.lean`. The sentence also gives the existence result a compact base and a single-unit hypothesis, which the pinned existence theorem does not have. In a separate pull request, name these two declarations with their own hypotheses.

## N01 — The new row of the supplier table (line 3554) names no declaration and refers to §5a.8 instead

The other rows list what they consume by name. Listing the Tau Ceti and Mathlib names in this row as well would let the table be read on its own.

## Verified sound

Adversarial table: one row per statement the change adds, plus the sampled locators the new sections rest on.

| statement | instances tried | values computed (README / independent) | result |
| --- | --- | --- | --- |
| §6.6 bullet 1: Φ iso π_(2n−1)U(m)≅ℤ→K^(−1)(S^(2n−1)) for m≥n | n=1,m=1; n=2,m=2; n=2,m=1 (excluded) | π₁U(1)=ℤ, K̃(S²)=ℤ; π₃U(2)=π₃S³=ℤ; π₃U(1)=0≠ℤ, so m≥n is needed | holds; hypothesis needed |
| §6.6 stability route | U(m)→U(m+1)→S^(2m+1) exact sequence | π_(2n)S^(2m+1)=π_(2n−1)S^(2m+1)=0 iff n≤m; matches m≥n | holds |
| §6.6 degree of s(chₙ) | Hper^(−1)(X)=Π H^(2j−1)(X)v^j | coefficient of v^n lies in H^(2n−1); K^(−1)(S^(2n−1))=K̃(S^(2n)∨S¹)=ℤ | consistent |
| §6.6 bullet 2: ⟨s(chₙ),Hur εₙ⟩=1 | n=1,2,3 | ch(−u)=v; ch(u²)=v²; ch(−u³)=v³, so 1 each time; without the sign, n=3 gives −1 | holds |
| §6.6 complex form | n=2,3 | (2πi)²=−4π²; (2πi)³=−8π³i | holds |
| §6.6 SU clause, n≥2 | n=1; n=2 | π₁SU(m)=0≠ℤ, excluded; U(m)≅SU(m)×S¹ as spaces, so π₃ agree | holds |
| §6.6 against the source | hatcher-vbkt p.115 (proof of Prop 4.7) | there a suitable generator f gives ch_k(E_f)=h, sign unfixed; §6.6 fixes it by εₙ | consistent |
| §5a.8 Qᵖ for q>0; Q⁰=0 | A=k; k[u], \|u\|=2; Λ(x₃,x₅) | Q=0; Q²=k, Q⁴=0 although u²≠0; Q³=Q⁵=k, Q⁸=0 while A⁸=k | holds |
| §5a.8 exterior V≅Q(Λ V), every field | 𝔽₂, V=⟨x,y⟩ in degree 1; ℚ, V=⟨x₃⟩ | A₊=⟨x,y,xy⟩, A₊²=⟨xy⟩, Q=V; Q=ℚx₃ | holds |
| §5a.8 graded commutativity from exterior relations | V odd; V=⟨x₂,y₂⟩ (even, excluded) | words of lengths ℓ,ℓ′ anticommute by (−1)^(ℓℓ′)=(−1)^(pq); two even generators would need xy=yx but get −yx | odd hypothesis needed |
| §5a.8 tensor-algebra Check | k⟨x⟩=k[x], \|x\|=1 | x²≠0; the Koszul rule gives 2x²=0, so graded-commutative only in char 2; Q=kx | holds (Koszul-sign definition) |
| §5a.8 successive extensions | ℚ⊂ℝ⊂ℂ, A=Λ(x₃) | ℂ⊗_ℝ(ℝ⊗_ℚQ) and ℂ⊗_ℚQ are both ℂ in degree 3, x₃↦1⊗[x₃] | holds |
| §5a.8 identification with QI of §5a.2 | I(SU(2))=ℝ[det]; U(2) | I₊·I₊=(det²)=(I₊)², QI=ℝ·det; tr² is decomposable, so QI in polynomial degree 2 is ℝ·det | matches §5a.2 Checks |
| §5a.8 cotangent comparison | k[u] | (u)/(u²)≅k·u=Q | holds |
| §6.2–6.3 locators (sample) | hatcher-vbkt §4.1 | definition p.109 (line 4191); Prop 4.2 p.110 (line 4220); Prop 4.3 p.110 (line 4237); Prop 4.5 p.111 (line 4266) | as cited |
| §5a.2 locator used by §5a.8 | hatcher-at §3.G | SU(n) degrees 2,…,n; E8 2,8,12,14,18,20,24,30 (table p.326, line 14239) | as cited |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.6 | TopologicalKTheory §T1 | yes (`main`) | yes | item 4: clutching over disc and cone decompositions; T1.6a: stable classification; T1.5a: complex-frame sphere fibrations and their exact sequence |
| §6.6 | TopologicalKTheory §T3.4 | yes | yes | right reduced suspension with coordinates appended last; cone parameter 0→1, signs − at 0 and + at 1 |
| §6.6 | TopologicalKTheory §T4.8 | yes | yes | K*(pt)=ℤ[u,u⁻¹], u=β, Σ²S⁰≃ℂ⁺ by x+iy |
| §6.6 | AlgebraicTopology §5.5 | yes (`main`; unchanged at this head) | yes | homotopy long exact sequence of a Serre fibration |
| §6.6 | AlgebraicTopology §8.3 | yes | yes | Hurewicz map, with its sphere-normalization sign in every degree |
| §5a.8 | (no other roadmap; §5a.2 internally) | — | — | Tau Ceti and Mathlib names checked at the pins below |

Downstream use: BorelRegulators §2.1's calibration, 4 clauses: s(chₙ) → §6.6 definition; εₙ → §6.6 bullet 1 with TopologicalKTheory §T4.8's u; Hur → AlgebraicTopology §8.3 with §6.6's orientation; value 1 and (2πi)^n → §6.6 bullet 2.

Downstream use: BorelRegulators §4.1, 3 clauses: Q(A) and Qᵖ → Tau Ceti `TauCeti.Indecomposables`, `TauCeti.Indecomposables.homogeneousSubmoduleEquiv`; scalar extension → `TauCeti.Indecomposables.homogeneousBaseChangeEquiv`; the same construction as QI of §5a.2 → §5a.8's identification.

- Source locators checked: 7. These are hatcher-vbkt §4.1 pp.109–111 (four locators), hatcher-vbkt p.115 as independent support for §6.6, and hatcher-at §3.G (table p.326) and §3.C. The new sections carry no source locator.
- Library declarations opened at the pins:
  - The 17 Tau Ceti names of §5a.8 are all present, in `TauCeti/RingTheory/GradedAlgebra/PositivePart.lean`, `.../PositivePart/BaseChange.lean` and `.../FreeGradedCommutative.lean`. `Indecomposables.lift` takes a map on all of A that kills A₊·A₊, so the README's "extend by zero on A⁰" is right. `indecomposablesBasis` assumes `Invertible 2`, which matches "where 2 is invertible".
  - In Mathlib: `ExteriorAlgebra.toTrivSqZeroExt`, `ExteriorAlgebra.ι_leftInverse` (via `ιInv`), `Ideal.Cotangent` and `Ideal.mapCotangent`.
- Cross-roadmap citations resolved: 5 supplier sections (the table above) and 5 consumer sections, BorelRegulators §§2.1, 2.3, 4.1, 5.2, 6.0a on `main`. Each consumer section carries the matching declared need, so the added Downstream line is true.
- The record is kept: 0 lines removed, and no layer or item removed or renumbered. §5a.8 follows §5a.7 and §6.6 follows §6.5, each at the end of its layer. The AlgebraicTopology README changes by insertions only (496 lines added, 0 removed), and TopologicalKTheory is unchanged.
- Automatic checks: all passed. The only note is about the form of the `import Mathlib` header, which is not a remark. Dependency check output: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CharacteristicClasses/Suggested.lean` gives six `declaration uses sorry` warnings and nothing else. The file is unchanged by the pull request, and the new sections are not headline theorems, so they need no declaration.
- Seeded sample: only §6.2–§6.3 (cited by §6.6) and §5a.2 (cited by §5a.8) bear on the change. The other sampled targets lie in untouched text the change does not affect and were not re-checked.
- Overlaps: the open pull requests changing this roadmap (#2772, #4628) merge cleanly with this one in this folder, and the description fixes their order. No id this README cites is dropped elsewhere. Ownership against open pull requests was searched for graded indecomposables and for the Chern calibration; the only hit is the BorelRegulators revision (#4856), which consumes them.

Overlap check: read TopologicalKTheory (main; its scope sends the Chern character to this roadmap), AlgebraicTopology (main and this head; it owns the fibration sequence and Hurewicz, both cited), TangentialBordism (main; no shared object) and RationalHomotopyModels (main; its §1.2 plans the indecomposables of Sullivan algebras over characteristic zero, which Tau Ceti realises in the declarations §5a.8 consumes). Nothing is shared: §5a.8 owns only the comparisons it adds, and §6.6 has no other owner.

Source independence: changed passages only; 7 passages compared with 2 sources (hatcher-vbkt §1.2 p.22 and §4.1 pp.109–115; hatcher-at §3.C Example 3.13 and the paragraph on free graded-commutative algebras, §3.G table), none shared beyond formulas. Largest share of the README's named-source citations: dupont-ccc, about 12 of some 70, then Milnor–Stasheff and hatcher-vbkt. Contents not compared, since the change adds, removes and reorders no layer.

Research link: C6's Chern character and Riemann–Roch identities are those of Atiyah–Hirzebruch (1959), and C2.4a is Thom's representation theorem (1954). The new §6.6 fixes the normalization that BorelRegulators uses for Borel's regulator (Borel 1977; Burgos 2002, Proposition 9.22). This rests on the README's references and on BorelRegulators' citations.

## Not verifiable

- dupont-ccc, Proposition 8.3 (cited by §5a.2, which §5a.8 consumes): uncertified, and no legal text is held, so it was not checked.

## Source issues

- none

## For the human reviewers

- none
