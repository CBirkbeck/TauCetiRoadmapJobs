# Review of ConcreteFusionCategories (pull request #4752 at a8f4ac8)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons. The braided quotient of 2.2 is stated for any subgroup of the radical of `b_q`, which is false unless `q` is also trivial on the subgroup; this roadmap and FusionExtensionsAndBrauerPicard each name the other as a supplier, so no merge order exists; and the folder has no `Suggested.lean`. The remaining mathematics that could be read against its sources is correct, including the corrected conjugation relation of 1.2, whose cocycle identity was recomputed. There are eight small corrections and two format notes, and two points for a human (the Tambara–Yamagami paper could not be read; the scope is standard).

## R01 (P2) — The braided quotient of 2.2 needs `q|_B = 1` as well as `B ⊂ rad(b_q)`

An implementer reading 2.2 would try to construct a quotient that does not exist. The text defines isotropic, then says "If B⊂rad(b_q), construct the braided quotient with group A/B and descended q" (line 139), with no isotropy hypothesis in that sentence. For `b ∈ rad(b_q)` one has `q(a+b) = q(a)q(b)`, so `q` descends to `A/B` exactly when `q|_B = 1`. The roadmap's own worked example is the counterexample: `A = B = C₂`, `q(1) = −1` has `rad(b_q) = C₂`, and `q(1) ≠ q(0)`, so nothing descends. EGNO Example 8.23.7 (p. 251) assumes both conditions.

The smallest change: "If B is isotropic and B⊂rad(b_q), construct …". The next sentence ("An arbitrary isotropic subgroup need not …") then reads correctly as the other half.

## R02 (P1) — This roadmap and FusionExtensionsAndBrauerPicard supply each other, so neither can merge first

3.2 and the contract "From FusionExtensionsAndBrauerPicard" (lines 179–181, 307–312) consume that roadmap's O₃/O₄ construction, and the summary calls it a supplier. At its open head, FusionExtensionsAndBrauerPicard 1.2 lists "ConcreteFusionCategories Layers 0–2" under *Needs:*, its 4.2 needs "the independent TY construction", and it has a contract "From ConcreteFusionCategories". The dependency check reports: `CYCLE through open pull requests: ConcreteFusionCategories (#4752) cites FusionExtensionsAndBrauerPicard; FusionExtensionsAndBrauerPicard (#4753) cites ConcreteFusionCategories (no merge order exists while all of these stand)`. Line 312's remark that the layer-level graph is acyclic is true but does not help: a roadmap merges whole, and supply runs in one direction.

The object causing it also has two owners. FusionExtensionsAndBrauerPicard 4.2 already states the `C₂`-extension computation for `Vec_A` (Shapiro vanishing, `H⁴(C₂,k×)=0`, the two classes realised as `TY(A,χ,τ)`, compared with 3.1 here), which is the comparison 3.2 asks for again. The smallest repair is to leave that comparison to FusionExtensionsAndBrauerPicard 4.2: in 3.2 prove the classification directly from the pentagon equations, as the cited [TY] does, drop the clause "recover the classification via the O₃/O₄ construction", the contract "From FusionExtensionsAndBrauerPicard" and the supplier sentence of the summary, and say in "Scope and ownership" that the extension-theoretic derivation is that roadmap's 4.2. Supply is then one way (this roadmap first).

## R03 (P2) — The folder has no `Suggested.lean`

The acceptance test is missing, so nothing was built and there is no statement the finished roadmap is tested against; the description says so itself ("no Suggested.lean or implementation is included"). A roadmap folder holds the README and a `Suggested.lean` that states the headline theorems statable at the pins and names, in its module docstring, each one that is not and the carrier it lacks.

At the pins the carriers of the three headlines are absent: the pinned Tau Ceti has no `Vec^ω_G` (PivotalSpherical 8.1 plans `VecTwisted`; no such declaration exists), and neither pinned library has a fusion-category class or the Tambara–Yamagami fusion rules. So a short file is acceptable: `import Mathlib`, `namespace TauCetiRoadmap.ConcreteFusionCategories`, and a docstring listing the pointed module classification (1.2), the Tambara–Yamagami classification (3.2) and the group-theoretical characterisation (4.1) as not statable, each with its missing carrier. Two statements use only functions on a group and look statable now, with a definition of abelian 3-cocycle as a predicate on a pair of functions: that `q(a) = c(a,a)` is a quadratic form whose bicharacter is `c(a,b)c(b,a)` (2.1), and the Eilenberg–Mac Lane isomorphism it feeds. I did not elaborate these; whether to state them is for the author.

## C01 — The reference [TY] gives the wrong journal

The paper is in the Journal of Algebra 209 (1998), 692–707, as Siehler's bibliography and the DOI record give it; the README has "J. Math. Soc. Japan 50 (1998), 181–191" (lines 334–336). A reader following the citation finds a different article.

## C02 — "[ENO] 9.4" in 3.2 is Example 9.4, inside §9.2

That paper has no §9.4; the Tambara–Yamagami derivation is Example 9.4 of §9.2, which is also what the reference list cites. Write "[ENO] §9.2, Example 9.4" at line 180.

## C03 — The coset names in the conventions are the reverse of the standard ones

Lines 38–39 call `H\G` the left cosets and `G/H` the right cosets. The symbols are right (left `A(H,ψ)`-modules are supported on the sets `Hg`), but `Hg` is a right coset in the usual terminology and in Mathlib, where `G ⧸ H` is the set of left cosets `gH`. The same wording recurs at line 78. Swap the two words, or drop them and keep the symbols.

## C04 — Most statements carry no locator; here are the ones I verified

Sections 0.1, 0.2, 1.1, 1.3, 2.2, 3.1 (beyond the associator table), 4.1 and 4.2 cite no source at their claims, and the reference list gives EGNO §§2.6, 7.12, 8.9, 9.7 without saying which statement each supports. Locators that I read and that support the text as written: EGNO Proposition 2.6.1 (p. 33–34) for 0.1 and the torsor statement of 0.2; EGNO Example 9.7.2 (p. 287) and Natale §1 for 1.1 and the exhaustion in 1.2; Natale Theorem 1.1 with (3.1) and Lemma 3.2 for the coordinate criterion of 1.2 (Theorem 1.2 is only its reformulation); Natale §2.1 and EGNO Example 9.7.4 (p. 288) for 1.3 and 4.1; EGNO Lemma 8.4.2, Theorems 8.4.9 and 8.4.12 for 2.1; EGNO Example 8.13.5 (p. 224) for the S-matrix and Example 8.23.7 (p. 251) for the quotient in 2.2; EGNO Definition 9.7.1 for the Morita characterisation of 4.1. §8.9 of EGNO (the Drinfeld morphism) is not used by any statement I could find.

## C05 — Supplier citations of the new tensor-category roadmaps name no section

"TensorMoritaAndCentres module-functor/bimodule equivalence", "that supplier's centralizer, ribbon and modular matrix APIs", "CohomologyOfGroups", "FiniteTensorAndExactModuleCategories" and "NonsymmetricTannakaReconstruction" are cited by name only (lines 66–67, 117–118, 146–147, 246, 256 and the contracts), so a reader cannot find what is assumed or notice when it moves. Only "PivotalSpherical Layer 8" and "InductionRestriction Layer 7" resolve to a place. Give each the section or target consumed.

## C06 — 0.1 asks again for what PivotalSpherical already states

PivotalSpherical 8.1 states that cohomologous cocycles give linearly monoidally equivalent categories (EGNO Proposition 2.6.1), its conventions fix the dual `δ_{g⁻¹}` with evaluation `1` and coevaluation `ω(g,g⁻¹,g)⁻¹`, and its 9.1 identifies the universal grading group of `Vec^ω_G` with `G`. In 0.1, "inverse-degree duals and evaluation/coevaluation scalars" and the identity-`f` case of the equivalence are those items. Cite them, and keep here what is new: the equivalence along a group isomorphism `f`, the converse classification, and tensor functors.

## C07 — "Bare conjugation of ψ is correct only for ω=1" says more than is true

At line 106. The uncorrected relation also gives the right answer whenever `Ω_g|_L` is a coboundary, for instance for every `ω` when the subgroups are cyclic (Natale, remark after Theorem 1.1). "Bare conjugation of ψ is correct for ω=1 and fails in general (Example 3.6)" says what is meant.

## C08 — The description does not state the suppliers and describes a different set of changes

It lists four roadmaps as "Foundations" but not FusionExtensionsAndBrauerPicard, NonsymmetricTannakaReconstruction or TensorFibreFunctorsAndReconstruction, which the README consumes, and the first of these is the mutual dependency of R02. Its list of corrections ("centre braiding inversion", "projective-weighted FP dimension", "nondegenerate separable-Frobenius bases") names nothing in this folder. A reader needs: that the pull request adds one new roadmap folder, its suppliers by name, and that it has no Lean file.

## N01 — Say which numbering of Meir–Musicantov is cited

The arXiv v2 file carries two numberings: "Proposition 1.1–1.3" with the σ-action in §9.2, and "Theorem 1–3" with it in §9.1 (Lemma 27). The README's §§9.1–9.5 match the second, which is the journal's; one clause in the reference would spare a reader the mismatch.

## N02 — 0.1, 1.1 and 3.2 have no *Needs:* line

3.2 in particular uses 3.1 and, as written, the extension roadmap.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `A(H,ψ)` associative iff `dψ = (ω\|_H)⁻¹` | associativity on `e_g,e_h,e_l` with associator `ω(g,h,l)` | left `ψ(g,h)ψ(gh,l)`; right `ω(g,h,l)ψ(h,l)ψ(g,hl)`; quotient gives `dψ = ω⁻¹` | holds; agrees with PivotalSpherical's associator convention | none |
| 0.1 equivalence and classification | `f = id`; EGNO Prop. 2.6.1(iii) | classes `H³(G,k×)/Out(G)`; identity case is PivotalSpherical 8.1 | holds | C06 |
| 0.2 fibre functor iff `[ω]=1` | `G=1`; `G=C₂`, nontrivial `ω`; trivial-`A` TY | `G=1`: one functor; `C₂`, `ω≠1`: none; TY(1,χ,−1) has no rank-one module | holds; H² torsor per Prop. 2.6.1(ii) | none |
| 1.1 rank `[G:H]` | `H=1`, `H=G` | `H=1`: `\|G\|` simples; `H=G`: one simple, needs `ω\|_G` trivial; Natale proof of Thm 1.1: rank `[G:H]` | holds | C03 |
| 1.2 criterion `ξ⁻¹ψ^gΩ_g⁻¹` | `ω=1`; `S₃` with a random rational coboundary `ω`, all `g` | `ω=1`: `Ω=1`, reduces to `ξ ~ ψ^g`; `S₃`: `dΩ_g = ω/ω^g` at all 216 triples for each `g`; product has `d = ω·(ω^g)⁻¹·ω^g/ω = 1` | holds; inverse of Natale's `Ω_g` matches her associator `ω⁻¹` | C07 |
| 1.3 bimodule coordinates | direction of functors; `H=L=G` | functors `M(H)→M(L)` are `(A(L),A(H))`-bimodules (Natale §2.1); stabiliser of `LgH` is `L∩gHg⁻¹` | holds | none |
| 2.1 `q`, `b_q` | `C₂` with `q(1)=−1`, `q(1)=i` | `q(1)=−1`: `b_q(1,1)=q(0)/q(1)²=1`; `q(1)=i`: `b_q(1,1)=−1`, not of form `B(g,g)` | holds; EGNO 8.4.2, 8.4.9, 8.4.12 | none |
| 2.2 quotient by `B ⊂ rad(b_q)` | `A=B=C₂`, `q(1)=−1` | `rad = C₂`; `q(1)=−1 ≠ q(0)=1`, no descent | fails as written | R01 |
| 2.2 twist and S-matrix | `C₂`, `q(1)=i` | twist `q`; `S = (b_q(a,b))`, rows `(1,1),(1,−1)`, invertible; EGNO Ex. 8.13.5 | holds | none |
| 3.1 associator table, dimensions | table against Siehler §2.2; `A=1`; `A=C₂` | all seven entries agree; `A=1`: `m⊗m=1`, `τ=±1`; `C₂`: dims `1,1,√2`, total `4 = 2\|A\|` | holds | C01 |
| 3.2 classification | trivial `A`; `C₂` | `A=1`: `Vec_{C₂}` with the two classes of `H³(C₂,k×)`; ENO Ex. 9.4: two structures per `(A,χ)` | holds; supply is cyclic | R02, C02 |
| 3.3 module branches | `A=1`; MM Prop. 25, Lemmas 27–28, §§9.2–9.5 | induced branch restricts to `N⊕σN`; `σM(H,ψ)=M(R⊥,ψ̃)`; `A=1`: rank-one module iff `τ=+1` | holds | N01 |
| 4.1 group-theoretical | `H=1`; `H=G`, `ω=1` | `H=1`: `Vec^ω_G`; `H=G`: `Rep(G)`; `FPdim = \|G\|` in both | holds; EGNO Def. 9.7.1, Ex. 9.7.4 | none |
| 4.2 transport along the Morita witness | `Vec_G` versus `Rep(G)` | bijection of module classes (Natale §2.3) | holds | none |
| Worked example: TY with `\|A\|` non-square | `A=C₂`, `C₃` | `FPdim(m)=√2, √3`, not integers | holds | none |

- Source locators checked against the text: 21 (Natale 6, Meir–Musicantov 5, ENO 2, Siehler 2, EGNO 6); Tambara–Yamagami not readable.
- Library declarations opened at the pin: `TauCeti.frobeniusPerronDim` in `TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`; searches for `VecTwisted`, a fusion-category class and Tambara–Yamagami in both pinned libraries found nothing.
- Cross-roadmap citations resolved: PivotalSpherical Layer 8 and its conventions (main), InductionRestriction Layer 7 (main), CohomologyOfGroups (main), FusionExtensionsAndBrauerPicard 1.2, 4.2 and contracts (open head); the other open suppliers exist by name, sections not given.
- Dependency check: one line, the CYCLE quoted in R02; no UPWARD line.
- Automatic checks: one failure (no `Suggested.lean`), real. No elaboration and no one-tactic probe: there is no Lean file. The `#check` comparison of signatures was not possible for the same reason.
- Downstream use: pointed module classification (1.2), 5 clauses: `Vec^ω_G` → PivotalSpherical 8.1; module category and equivalence → FiniteTensorAndExactModuleCategories (no section given, C05); `A(H,ψ)` → 1.1; cocycle condition → conventions; `Ω_g` → 1.2.
- Downstream use: Tambara–Yamagami classification (3.2), 4 clauses: fusion category with the fusion rules → PivotalSpherical fusion bar and 3.1; `χ`, `τ` → 3.1; tensor equivalence → Mathlib monoidal functors; extension comparison → FusionExtensionsAndBrauerPicard 4.2 (cyclic, R02).
- Downstream use: group-theoretical iff Morita equivalent to pointed (4.1), 3 clauses: bimodule category → 1.3 and TensorMoritaAndCentres; Morita equivalence → TensorMoritaAndCentres (no section given); pointed → 0.1.

Overlap check: read FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization, TensorMoritaAndCentres, BraidedFusionAndModularData, TensorFibreFunctorsAndReconstruction, FiniteTensorAndExactModuleCategories, PivotalSpherical; shared objects: the `C₂`-extension derivation of the Tambara–Yamagami classification (owner FusionExtensionsAndBrauerPicard 4.2, R02), cohomologous cocycles give equivalent `Vec^ω_G` and its duals (owner PivotalSpherical 8.1, C06); the pre-metric quotient and the fibre-functor criterion appear elsewhere only as worked examples and are owned here. OcneanuRigidity and PresentationsOfMonoidalCategories were read by headings only; nothing shared.

Source independence: 21 passages compared with 5 sources, none shared; largest share EGNO, 7 of the README's 19 locators; contents compared with EGNO chapters 2, 7, 8, 9: independent (Layers 0–4 are organised by family of examples, not by its chapters).

Research link: Layer 1 is the module-category classification over pointed categories completed by Natale (2017); Layer 3 the classification of Tambara–Yamagami (1998) and the module categories of Meir–Musicantov (2012); Layer 4 the group-theoretical categories of Etingof–Nikshych–Ostrik. Rests on the README's references and the texts read.

## Not verifiable

- [TY] Tambara–Yamagami, J. Algebra 209 (1998): paywalled, no open copy found; the associator table was checked through Siehler §2.2 and the classification through Siehler Theorem 1.1 and ENO Example 9.4.
- The "authors' errata" to EGNO that the reference list mentions: not opened; the correction it would carry for Remark 9.7.3 was read in Natale instead.
- Section-level supplier contracts with TensorMoritaAndCentres, FiniteTensorAndExactModuleCategories, BraidedFusionAndModularData and NonsymmetricTannakaReconstruction: the README names no section, so there was nothing definite to resolve.

## Source issues

- **Error** in EGNO at Remark 9.7.3, p. 287: the source says two module categories over a twisted pointed category are equivalent exactly when the subgroups are conjugate and the conjugated cochain is cohomologous; it should be that the conjugated cochain is also multiplied by the restriction of the cochain Ω_g built from ω; affects a stated result; corrected in print at Natale, SIGMA 13 (2017) 042, Theorem 1.1.

## For the human reviewers

- **Not tested.** The Tambara–Yamagami paper (source of 3.1–3.2) is paywalled; its associator and classification were checked only through Siehler §2.2 and ENO Example 9.4.
- **Scope.** The sources are refereed (SIGMA, J. Algebra, JPAA, Quantum Topology, an AMS monograph) and the subject is standard fusion-category theory; the pull request states that drafting and its author-side review were machine-assisted.
