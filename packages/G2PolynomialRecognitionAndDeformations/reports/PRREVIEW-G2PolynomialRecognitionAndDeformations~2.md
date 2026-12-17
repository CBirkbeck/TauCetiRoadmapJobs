# Review of G2PolynomialRecognitionAndDeformations (pull request #6755 at a62a099)

**Verdict:** needs changes

**Summary.** One finding blocks: §2.2 and the supplier contracts take the "coherent formal category construction" from DeligneSkeinRecognitionAndDeformations §4.2, but that section builds the inverse-limit category only for ribbon towers of Sₜ deformations and rests on that roadmap's Sₜ layers, so it does not cover the pivotal G₂ towers. The mathematics of the recognition theorem, the coefficient system and the deformation corollary was recomputed and agrees with the sources. There are six small corrections and four format notes, none blocking; the human reviewers are asked to note that the main source is a 2026 preprint.

## R01 (P2) — §2.2 cites DeligneSkeinRecognitionAndDeformations §4.2 for a construction that section makes only for ribbon towers of Sₜ deformations

An implementer of §2.2 who follows its *Needs:* line is sent to a section that cannot be applied to a pivotal tower with no braiding, and is placed behind the whole Sₜ development for a statement about G₂.

The *Needs:* line of §2.2 (line 214) lists "DeligneSkeinRecognitionAndDeformations §§0.3, 4.2", and the supplier contracts (lines 303–305) describe §4.2 as "coherent formal category construction". At the head of that roadmap's pull request, §4.2 is titled "Finite-order and formal ribbon families": it applies "the §3.2 argument" to obtain equivalences with Sₜₙ(Aₙ), and builds the h-adically complete inverse-limit category with "composition, tensor, duality and ribbon structure"; its own *Needs:* line is §§0.3, 2.3, 3.1–3.2, 4.1 of that roadmap (the singleton-free basis, the four-box ribbon recognition, the Deligne completion). Its scope section lists the "nilpotent/formal ribbon comparison" as what it owns and says the one-colour G₂ material is "not inputs here". A finite-order deformation of G₂(ℂ,x) is a pivotal category without a chosen braiding, so it is not an input of that section. The summary of this README itself lists only marked evaluation, rescaling and nilpotent lifting as the shared infrastructure, which are §§0.1–0.3.

Smallest change: §2.2 already constructs the pivotal inverse-limit category itself (lines 204–211), so drop §4.2 from its *Needs:* line and from the contract entry (leaving §§0.1–0.3), and add one clause saying that the tower construction here is the pivotal one and differs from the ribbon one of that roadmap by carrying no braiding. If one shared tower construction is wanted instead, it has to be a braiding-free statement in Layer 0 of that roadmap, cited by both; as §4.2 stands it is not that statement.

## C01 — The idempotent-lifting proposition cited in §2.3 is in a different book

The Source line of §2.3 (line 236) and the last reference (lines 340–341) give Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*, Proposition 9.1.1. That proposition says that the Hochschild cohomology of a separable algebra vanishes in positive degrees; it says nothing about idempotents. Snyder–Spencer §2.2 cite Proposition 9.1.1 of Etingof, Golberg, Hensel, Liu, Schwendner, Vaintrob and Yudovina, *Introduction to Representation Theory* (AMS Student Mathematical Library 59, 2011): an idempotent modulo a nilpotent ideal lifts, uniquely up to conjugation by 1 + I (Proposition 7.3 of arXiv:0901.0827). Replace the reference by that book.

## C02 — The k = −2 sentence of the scope holds only for the product of one braided Fibonacci category with itself

The scope (lines 289–292) says that Fib⊠Fib has two mixed channels of (X⊠X)² with "the same braiding scalar". For braided Fibonacci categories A and B with eigenvalues r_A, r_B of the braiding on the τ channel (so r² on the unit channel), the two mixed scalars are r_A·r_B² and r_A²·r_B, equal exactly when r_A = r_B. For the product of the two Galois-conjugate categories (r_A = e^(3πi/5), r_B = e^(πi/5)) they are −1 and e^(7πi/5), the other two are e^(8πi/5) and e^(4πi/5), all four channels are separated and B₂ does generate. Say "the product of a braided Fibonacci category with itself". The index k is also used without a definition: it is Martirosyan–Wenzl's index, with squared parameter a primitive (k+12)-th root of unity, and one clause would say so.

## C03 — The two theorems of the Lean file are polynomial identities in a free ring element and ask an implementer for nothing

`circle_division_free` closes by unfolding the three definitions and `ring`, and `recognitionParameter_mul` by `simp [recognitionParameter]` (both tried on a copy of the file). Neither mentions a category, a basis or a functor. If they are kept as sanity checks of the coefficients, mark them so in their docstrings, or move them to the README as Checks of §1.1 and §1.2; the module docstring already says that the carriers of the real statements do not exist at the pins.

## C04 — The description reports controls that the head does not contain

The description says "13 exact circle-recovery controls and six exact Laurent-parameter controls". The README has no Checks and the Lean file two theorems, so a reader cannot find either set. Either add them to the README as Checks (the values at x = 2, where circle, bigon and triangle are 7, −6 and 3, would be natural ones) or drop the sentence.

## C05 — The coefficient names A₀, B₀, C₀, D₁, D₂, E₁, E₂ are not Kuperberg's

§1.1 (lines 127–128) calls these "Kuperberg's older coefficient names". His paper uses a, b, c, d₁, d₂, e₁, e₂ (Theorem 1.1 and §2.3), and the README's own a, b of §0.2 are Snyder–Spencer's square coefficients (a = −d₁, b = d₂), not Kuperberg's circle and bigon. Either use his letters with a sentence warning of the clash, or say that the capitals are this roadmap's renaming of them.

## C06 — Two remarks about Martirosyan–Wenzl describe version 1 only

The README cites arXiv v1, and its remarks are accurate for v1: there the vertex is normalised by a positive bigon [3](q⁴+q⁻⁴) (§6.4) and Theorem 5.10 claims braid surjectivity for all k ≥ −2. In v3 the bigon is −[3](q⁴+q⁻⁴), the graphical section is §6.6, and the surjectivity theorem (now Theorem 5.5) assumes k ≥ 1. A sentence in the reference saying that v3 makes both changes would keep a reader of the current version from looking for a discrepancy that is no longer there.

## N01 — Locators are by section where the sources number their statements

For Snyder–Spencer the items are Definition 2.6 and Lemma 2.7 (rescaling), Lemma 2.2, Definition 2.8, Definition 3.1, Proposition 3.2, Theorem 5, Corollary 3.5 and Remark 3.6; for Kuperberg's 1994 paper the coefficient equations are in §2.3. Citing these would let a reader land on the statement.

## N02 — "The fetched TeX snapshot" in the reference to Kuperberg's 1994 paper describes how the text was obtained

Say "the arXiv version" (the equation in question is in §2.3 there).

## N03 — Form of the Lean file

The namespace is `G2PolynomialRecognitionAndDeformations` rather than `TauCetiRoadmap.G2PolynomialRecognitionAndDeformations`; `bigon` and `triangle` have no docstring; the module docstring could name the headline statements that are not statable (recognition, the deformation classification, the generic comparison) and the carrier each lacks.

## N04 — The parameter conventions have no computed witness

A Check that pins x = Q + Q⁻¹ against Q = v² would help: at Q = 1 (x = 2) the circle is 7, the bigon −6, the triangle 3, and the square is −2(I+H) + 3(A+B).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 coefficients | x = Q+Q⁻¹ expansion; x = 2 | Q⁵+Q⁻⁵ = x⁵−5x³+5x, Q⁴+Q⁻⁴ = x⁴−4x²+2; sum with x+1 gives x⁵+x⁴−5x³−4x²+6x+3; at x=2: 7, −6, 3 | agrees with Kuperberg Thm 1.1 and Snyder–Spencer Def 3.1 | N04 |
| 0.1 square, pentagon | Kuperberg d₁ = −q−q⁻¹, d₂ = q+1+q⁻¹, e₁ = 1, e₂ = −1 | −x(I+H)+(x+1)(A+B); ΣT−ΣF | agrees; pentagon signs as corrected by Sikora–Westbury S7 | none |
| 0.2 small bases | acyclic planar trivalent graphs at 0…5 points | 1, 0, 1, 1, 4 (A,B,I,H), 5 trees + 5 arc-plus-tripod = 10 | agrees with 1,0,1,1,4,10 | none |
| 0.2 rotation invariance | quarter turn on square, fifth turn on pentagon | I↔H, A↔B; Tᵢ→Tᵢ₊₁, Fᵢ→Fᵢ₊₁; basis uniqueness gives two coefficients each | holds | none |
| 1.1 circle recovery | A₀ = 2B₀−2+C₀−B₀C₀ | B₀C₀ = −x⁵−x⁴+3x³+3x²−2x−2; right side x⁵+x⁴−5x³−4x²+6x+3 | equal to d(x); no division | none |
| 1.1 other equations | Kuperberg (2),(3),(4),(5), two-pentagon equation | (3): −x+x+1 = 1; (4): c = x²−1; (2): b = −x³−x²+2x+2; (5): e₂ = −1; e₂d₁ = x = e₁d₂+e₁e₂ | consistent; e₂ = e₁² fails (−1 ≠ 1 unless 2 = 0) | Source issues |
| 1.2 rescaling | diagram in Hom(m,0) with V vertices scales by u^((m−V)/2)·v^V | square v⁴, I: uv², A: u²; pentagon v⁵, T: uv³, F: u²v; a and e₁ both scale by v²/u, e₂ by v⁴/u² | a/e₁ invariant; u = v = e₁⁻¹ normalises e₁ with no square root | none |
| 1.2 recognition | Snyder–Spencer Thm 5 | functor G₂(R, e₁⁻¹a) → (C, X, e₁⁻¹s, e₁⁻¹τ), e₁ a unit only | same statement; fullness from generation, no faithfulness claimed | none |
| 2.1 infinitesimal | A = ℂ[h]/(h²), Lemma 2.2 of Snyder–Spencer | e₁′ ≡ 1, x′ = (e₁′)⁻¹a′ ≡ x; iso mod h of finite free modules is iso | agrees with Cor 3.5 | none |
| 2.2 finite order, formal | Aₙ = ℂ[h]/(hⁿ⁺¹); supplier §4.2 | §4.2 is ribbon and Sₜ-specific | statement sound; citation not | R01 |
| 2.3 envelope transport | idempotent lifting along nilpotent ideal | Etingof et al. Prop 7.3 (arXiv) gives lift, unique up to 1+I; EGNO 9.1.1 is Hochschild vanishing | statement sound; reference wrong | C01 |
| 3.1 parameters | Q = t⁶, v = t³; (2ρ, short roots) = 2, 8, 10 | circle = v¹⁰+v⁸+v²+1+v⁻²+v⁻⁸+v⁻¹⁰ = Q⁵+Q⁴+Q+1+…; MW bigon [3]_{q²}(q⁴+q⁻⁴) = q⁶+q⁴+q²+q⁻²+q⁻⁴+q⁻⁶ = minus Kuperberg's | agrees with SpidersAndWebs §7.3 and MW v1 §6.4 | C06 |
| Scope: dx/dv | v ↦ v²+v⁻² | derivative 2v−2v⁻³, zero iff v⁴ = 1 | holds | none |
| Scope: k = −2 | X = τ⊠τ in A⊠B | channels r_A²r_B², r_A r_B², r_A² r_B, r_A r_B; three distinct values iff r_A = r_B | true for equal factors only | C02 |
| `circle_division_free`, `recognitionParameter_mul` | one-tactic probe | unfold + `ring`; `simp [recognitionParameter]` | both close | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SpidersAndWebs §§0.1–0.3 | yes (main) | yes | linearization, tensor ideals, pivotal presentations |
| 0.1 | SpidersAndWebs §7.4 | yes (this pull request) | yes | G₂(R,x), bases, scalar extension, bending |
| 0.1 | DeligneSkeinRecognitionAndDeformations §§0.1–0.2 | yes (its open head) | yes | marked trivalent evaluation; rescaling |
| 1.1 | DeligneSkeinRecognitionAndDeformations §0.2 | yes | yes | units u, v with integer exponents |
| 1.1 | SpidersAndWebs §7.4 | yes | yes | relations |
| 1.2 | TemperleyLieb §§7.1, 8.1 | yes (main) | yes | envelope; monoidal extension to idempotent-complete targets |
| 2.1 | DeligneSkeinRecognitionAndDeformations §0.3 | yes | yes | basis lifting over a nilpotent ideal |
| 2.2 | DeligneSkeinRecognitionAndDeformations §0.3 | yes | yes | |
| 2.2 | DeligneSkeinRecognitionAndDeformations §4.2 | yes | no | ribbon towers of Sₜ only: R01 |
| 2.3 | TemperleyLieb §§7.1, 8.1 | yes | yes | |
| 2.3 | DeligneSkeinRecognitionAndDeformations §0.3 | yes | yes | idempotent lifting, corners |
| 3.1 | SpidersAndWebs §§7.3–7.4 | yes | yes | ℂ(t), t⁶ = q, Rep at t³ |
| 3.1 | QuantumGroupsAtRootsOfUnity §§1.1, 3.2 | yes (main) | yes | type-1 category; complete reducibility at generic parameter |
| 3.1 | TemperleyLieb §§7.1, 8.1 | yes | yes | recognition criterion for the envelope |

- Source locators checked against the text: 15 (Snyder–Spencer Defs 2.6, 2.8, 3.1, Lemmas 2.2, 2.7, Prop 3.2, Thm 5, Cor 3.5, Rem 3.6, §2.2; Kuperberg 1994 Thm 1.1 and §2.3; Kuperberg 1996 §4, Thms 5.1, 5.3, 6.10; Sikora–Westbury Def 7.1, Thm 7.2; Martirosyan–Wenzl v1 §6.4, Thm 5.10, Lemma 1.5; Rowell §3.2; EGNO Prop 9.1.1).
- Library: `TauCeti.PivotalCategory` (TauCeti/CategoryTheory/Monoidal/Pivotal/Basic.lean) present at the pin; no trivalent-category, G₂ spider or deformation-groupoid carrier in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 14 rows above; dependency check output: `depcheck: 40 roadmaps, 151 edges, 0 problem(s)`.
- Automatic checks: all passed; `Suggested.lean` elaborates with `sorry` the only warning (two declarations); elaborated types of the six declarations compared with the README, no binder lost.
- Downstream use: recognition (§1.2), 7 clauses: commutative ring → Mathlib; marked trivalent category → DeligneSkein §0.1; bases through five points → §0.2; coefficients a, e₁ → §0.2; G₂(R,x) → SpidersAndWebs §7.4 and §0.1; rescaled marking → DeligneSkein §0.2; full pivotal functor → §§1.1–1.2.
- Downstream use: infinitesimal classification (§2.1), 5 clauses: ℂ[h]/(h²) → Mathlib; finite-free marked deformation with reduction equivalence → Conventions and DeligneSkein §0.3; equivalence up to units ≡ 1 → DeligneSkein §0.2; lifted bases → DeligneSkein §0.3; equivalence with G₂(A,x′) → §1.2.
- Downstream use: generic comparison (§3.1, consumed by G2TensorCategoryReconstruction §5.1), 4 clauses: Rep at v = t³ → QuantumGroupsAtRootsOfUnity §1.1, 3.2; one-colour functor → SpidersAndWebs §§7.3–7.4; envelope equivalence → TemperleyLieb §8.1; vertex normalisation → §3.1. None is statable in Lean at the pins (no carrier for G₂(R,x) or a marked trivalent category).

Overlap check: read DeligneSkeinRecognitionAndDeformations, G2TensorCategoryReconstruction, SpidersAndWebs, TemperleyLieb, QuantumGroupsAtRootsOfUnity; the inverse-limit category of a deformation tower is built both here (§2.2, pivotal) and in DeligneSkeinRecognitionAndDeformations §4.2 (ribbon), see R01; G2TensorCategoryReconstruction consumes §§0.1, 1.1, 1.2, 3.1 and owns the small-level classification; SpidersAndWebs owns G₂(R,x) and its basis (§7.4).

Source independence: 15 located passages and 6 further passages of prose compared with 7 sources, none shared; largest share Snyder–Spencer, 7 of 14 source citations in the layers; contents compared with Snyder–Spencer §§2–3: independent (the source places the quantum-group theorems before recognition and has no small-box coordinates, coherent towers or envelope transport; the order model → recognition → deformation is forced by the *Needs:* lines of §§1.2 and 2.1).

Research link: §1.2 is the ring-theoretic form of Kuperberg's 1994 recognition theorem as stated by Snyder–Spencer (2026, Theorem 5), §§2.1–2.2 their Corollary 3.5 and Remark 3.6, and §3.1 Kuperberg's 1996 spider theorem; Martirosyan–Wenzl (2025) reconstruct G₂-type categories through the same trivalent presentation. Rests on the sources read.

## Not verifiable

- The AMS-book numbering (Proposition 9.1.1) of the idempotent-lifting statement in Etingof et al., *Introduction to Representation Theory*: only the arXiv version (Proposition 7.3) was read; the book number is as Snyder–Spencer give it.
- The identity that two adjacent pentagons actually give (presumably e₂ = −e₁²): not recomputed from the graphs.

## Source issues

- **Misprint** in Kuperberg, *The quantum G₂ link invariant* (arXiv:math/9201302) at §2.3, second two-pentagon equation, p. 8 of the arXiv version: the source says e₂ equals e₁ squared; it should be consistent with e₁ = 1, e₂ = −1 found three lines later (presumably e₂ = −e₁²); affects nothing.
- **Error** in Martirosyan–Wenzl, arXiv:2510.09922v1, at Theorem 5.10: the source says braid surjectivity holds for all n for every non-symmetric ribbon category of type G₂,k with k ≥ −2; it should exclude small k, since the square of one braided Fibonacci category has only three braiding eigenvalues on four channels; affects a stated result; corrected in print at arXiv v3, Theorem 5.5 (k ≥ 1).
- **Misprint** in Martirosyan–Wenzl, arXiv:2510.09922v1, at §6.4: the source says the vertex is normalised with bigon value [3](q⁴+q⁻⁴); it should be −[3](q⁴+q⁻⁴), matching Kuperberg's bigon; affects nothing; corrected in print at arXiv v3, §6.6.
- **Gap** in Snyder–Spencer, arXiv:2609.19329v1, at Proposition 3.2: the source says non-elliptic diagrams are a basis over every ring and every x by the confluence of Sikora–Westbury; it should say how, since their Theorem 7.2 is for the two-colour rules with q²−1+q⁻² and q+1+q⁻¹ invertible; affects the proof.
- **Misprint** in Snyder–Spencer, arXiv:2609.19329v1, at §2.1, definition of a symmetric self-duality: the source says the inverse pivotal map composed after the dual of s equals s, which does not compose; it should be s*∘p_X = s; affects nothing.

## For the human reviewers

- Scope: the main source (Snyder–Spencer, arXiv:2609.19329v1, 16 Sep 2026) and Martirosyan–Wenzl (arXiv:2510.09922) are unrefereed preprints; the recognition theorem they extend is Kuperberg's, Internat. J. Math. 5 (1994) and Comm. Math. Phys. 180 (1996).
- Dependency: the roadmap's supplier DeligneSkeinRecognitionAndDeformations is itself an open pull request (#6738) by the same author; this folder cannot merge before it.
