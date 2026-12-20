# Review of G2PolynomialRecognitionAndDeformations (pull request #6755 at d9acaeb)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one blocking finding of the previous review (the citation of the ribbon tower section of DeligneSkeinRecognitionAndDeformations for a pivotal tower) is repaired, and so are its six small corrections. The coefficient system, the division-free solution of Kuperberg's eleven overlap equations, the rescaling exponents and the parameter bridge were recomputed and agree with the sources. There are five small corrections and three format notes, none blocking; the humans who approve should note that the supplier DeligneSkeinRecognitionAndDeformations is itself still an open pull request.

## C01 — The first sentence of the Summary says this roadmap builds G₂(R,x) and its bases, which the scope section gives to SpidersAndWebs

The Summary opens "Build the one-colour G₂ pivotal skein categories G₂(R,x) over every commutative ring and every x∈R, with finite bases of non-elliptic webs" (line 3), while §0.1 adopts SpidersAndWebs §7.4 as that category and the scope section (lines 349–350) says SpidersAndWebs owns the arbitrary-ring basis. A reader of the overview alone sees two owners. "On the one-colour G₂ categories G₂(R,x) of SpidersAndWebs, with their bases of non-elliptic webs, recognize …" would say what the layers do.

## C02 — §0.1 and §2.3 do not say which of their constructions are imported from DeligneSkeinRecognitionAndDeformations

The third paragraph of §0.1 (lines 76–81) asks to construct evaluation from the free presentation, to define generation as fullness of that evaluation, and to construct composition and change of marking; §2.3 (lines 295–297) asks to lift idempotents and their splittings across nilpotent ideals. At the head of the supplier, its §0.1 already constructs the free planar trivalent categories, their evaluation, generation as fullness, and marked functors with composition and extensionality, and its §0.3 already constructs nilpotent lifting of idempotents, conjugacy of lifts and lifting of corner isomorphisms. Both sections cite those supplier sections on their *Needs:* lines, so nothing is unowned, but an implementer cannot tell from the prose what is new here. One clause each would do: in §0.1, that evaluation and marked functors are those of the supplier's §0.1 and the new content is the factorization through G₂(R,x); in §2.3, that idempotent lifting is the supplier's §0.3 and the new content is its application to the towers of §§2.1–2.2.

## C03 — The third Check of §0.1 argues for avoiding division by the square coefficient from the zeros of the triangle and the bigon

The Check (lines 103–106) lists the zeros of the triangle `x²−1` and of the bigon and concludes that the recognition theorem "must avoid dividing by the square coefficient". The coefficient that Kuperberg's solution divides by is the square coefficient d₂ = x+1 itself (his equation (1), `b² = bd₁ + d₂ + ad₂`, solved for a; Snyder–Spencer, footnote to Theorem 5), and it vanishes at x = −1; the other square coefficient −x vanishes at x = 0. Naming `x+1` at `x = −1` would make the Check test what it says it tests.

## C04 — The third Check of §0.2 gives the wrong reason for the one-point box space being zero

"The lollipop relation kills the only diagram" (lines 148–149): there are infinitely many planar trivalent diagrams with one boundary point, and most contain no lollipop. The value 0 is right, for another reason: no non-elliptic diagram has one boundary point (by the Euler-characteristic count, a diagram with fewer than six boundary points is acyclic or has an internal face with at most five sides, and an acyclic trivalent graph has no single leaf), so every diagram reduces to the empty family by the relations together.

## C05 — §§2.1–2.2 are stated over ℂ[h]/(hⁿ⁺¹) although every step of their route holds for a commutative ring A with a nilpotent ideal I

The route uses only: lifts of a basis modulo a nilpotent ideal are a basis for finite projective modules; an element congruent to 1 modulo a nilpotent ideal is a unit; and the recognition functor of §1.2 over A. None uses ℂ or a principal ideal, so the same argument gives: a finite-free marked deformation over (A, I) of G₂(A/I, x) is marked-equivalent, after a rescaling by units congruent to 1, to G₂(A, x′) with x′ ≡ x mod I. Snyder–Spencer state Corollary 3.5 over ℂ, so the text is not narrower than its source; the general form would cost nothing and would give §2.1 and the finite-order half of §2.2 as instances.

## N01 — Checks of §§1.1 and 1.2 name their Lean counterparts, and four Lean names are absent from the README

Lines 191–192 and 229 name `circle_division_free` and `recognitionParameter_mul`; a Check is prose and names no Lean declaration. Conversely `circle`, `bigon`, `triangle` and `recognitionParameter` of `Suggested.lean` appear nowhere in the README.

## N02 — Three sentences narrate how the text came about

"including the new §§0.5 and 7.4" (line 350), "v1 is what was read" (line 410), and the last sentence of the reference [IRT] (lines 440–443), which explains which book is not meant. A reader a year from now needs only the sections and the reference.

## N03 — Two Source lines cite a section where the source numbers the statement

§2.1 cites "[SS] §3" for Corollary 3.5, and §2.2 "the nilpotent argument of [SS] §3" for Remark 3.6; the reference list already gives both numbers.

## Earlier findings

- R01 (the *Needs:* line of §2.2 cited the supplier's §4.2, a ribbon tower construction for Sₜ): repaired. The line now reads "DeligneSkeinRecognitionAndDeformations §0.3", the text says "Nothing of §4.2 is used; only the nilpotent lifting of §0.3 is imported", and the contracts say §4.2 "is *not* a supplier here".
- C01 (idempotent lifting cited from the wrong book): repaired; §2.3 cites "[IRT] Proposition 9.1.1 (= Proposition 7.3 of arXiv:0901.0827)".
- C02 (the k = −2 sentence): repaired; the scope now says "the product of one braided Fibonacci category with itself" and defines k.
- C03 (two Lean theorems asking nothing): repaired as offered; both are proved and their docstrings say "a sanity check … not a target".
- C04 (controls the head did not contain): repaired; the README has eleven Checks and the description counts eleven.
- C05 (coefficient names attributed to Kuperberg): repaired; "These capitals are this roadmap's renaming of Kuperberg's a,b,c,d₁,d₂,e₁,e₂".
- C06 (remarks true of version 1 only): repaired; the reference [MW] says what v3 changes.
- N01–N04: repaired except for the two Source lines of N03 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 coefficients and its Checks | x = Q+Q⁻¹ at 14 rational Q; x = 2; x = −1, 1 | circle, bigon, triangle equal the three Laurent forms; 7, −6, 3; bigon(−1) = 0, triangle(1) = 0, circle(−1) = −2 | agrees with Snyder–Spencer Def. 3.1 and Sikora–Westbury S1, S4–S7 | C03 |
| 0.2 small bases | acyclic diagrams at 0…5 points; rotation orbits | 1, 0, 1, 1, 4, 5+5; orbits {I,H}, {A,B}, {Tᵢ}, {Fᵢ}; invariants of a free permutation module are orbit sums over any ring | holds; reason of the one-point Check wrong | C04 |
| 1.1 overlap system | Kuperberg's 11 equations at E₁=1, E₂=−1, D₁=−x, D₂=x+1, C₀=x²−1, B₀, A₀ | all 11 hold at 14 rational x; (5) gives e₂ = −e₁², (3) d₂ = 1−d₁, (4) c = d₁²−1, (2) b = (c−1)(d₁−1), no division | division-free as claimed | none |
| 1.1 circle recovery | bc = 2e₁b+2e₂+ae₂+e₁c at e₂ = −1 | a = 2b−2+c−bc = x⁵+x⁴−5x³−4x²+6x+3 | equal | none |
| 1.1 Checks 2, 3 | E₂D₁ vs E₁D₂+E₁E₂; E₂ vs E₁² | x and x; −1 and 1 | hold; Kuperberg §2.3 prints e₂ = e₁² | Source issues |
| 1.2 recognition | rescaling by u = v = e₁⁻¹; diagram in Hom(m,0) with V vertices scales by u^((m−V)/2)v^V | pentagon v⁵, T: uv³, F: u²v, square v⁴, I: uv², A: u²; e₁′ = e₁v²/u = 1, a′ = e₁⁻¹a, e₂′ = e₂e₁⁻² | agrees with Snyder–Spencer Thm 5; fullness only | none |
| 2.1 infinitesimal | A = ℂ[h]/(h²); general nilpotent (A, I) | e₁′ ≡ 1 so a unit; x′ = (e₁′)⁻¹a′ ≡ x; x′ is invariant under rescaling (a and e₁ both scale by v²/u) | agrees with Cor. 3.5; holds for any nilpotent I | C05 |
| 2.2 towers | Aₙ → Aₘ | xₙ is read off the diagram bases, so maps to xₘ | compatible; no supplier tower used | none |
| 2.3 transport | idempotent modulo nilpotent ideal | arXiv:0901.0827 Prop. 7.3: lift exists, unique up to conjugation by 1+I | supports the statement | C02 |
| 3.1 parameters | Q = t⁶, v = t³; (2ρ, short positive roots) | 2, 8, 10, so v^±2, v^±8, v^±10 plus 1; equals Q⁵+Q⁴+Q+1+Q⁻¹+Q⁻⁴+Q⁻⁵; 49 = 1+7+14+27 | agrees with SpidersAndWebs §7.3 | none |
| Scope: Fibonacci channels | r_A = e^(3πi/5), r_B = e^(πi/5); r_A = r_B | e^(8πi/5), −1, e^(7πi/5), e^(4πi/5) distinct; equal factors give r³ twice | as stated | none |
| Scope: dx/dv | v ↦ v²+v⁻² | 2v − 2v⁻³ = 0 iff v⁴ = 1 | holds | none |
| `circle_division_free`, `recognitionParameter_mul` | elaboration | both proved in the file; no warning | marked as sanity checks | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SpidersAndWebs §§0.1–0.3 | yes (main) | yes | linearization, tensor ideals, pivotal presentations |
| 0.1 | SpidersAndWebs §7.4 | yes (this pull request) | yes | G₂(R,x), relations, box bases, scalar extension, bending |
| 0.1 | DeligneSkeinRecognitionAndDeformations §§0.1–0.2 | yes (its open head) | yes | marked trivalent evaluation; rescaling |
| 1.1 | DeligneSkeinRecognitionAndDeformations §0.2 | yes (its open head) | yes | integer exponents of units |
| 1.1 | SpidersAndWebs §7.4 | yes (this pull request) | yes | relations |
| 1.2 | TemperleyLieb §§7.1, 8.1 | yes (main) | yes | envelope; monoidal extension |
| 2.1 | DeligneSkeinRecognitionAndDeformations §0.3 | yes (its open head) | yes | basis lifting modulo a nilpotent ideal |
| 2.2 | DeligneSkeinRecognitionAndDeformations §0.3 | yes (its open head) | yes | same |
| 2.3 | TemperleyLieb §§7.1, 8.1 | yes (main) | yes | |
| 2.3 | DeligneSkeinRecognitionAndDeformations §0.3 | yes (its open head) | yes | idempotent lifting, corners: C02 |
| 3.1 | SpidersAndWebs §§7.3–7.4 | yes (main; this pull request) | yes | ℂ(t), t⁶ = q, representations at t³ |
| 3.1 | QuantumGroupsAtRootsOfUnity §§1.1, 3.2 | yes (main) | yes | Rep_q(G); complete reducibility |
| 3.1 | TemperleyLieb §§7.1, 8.1 | yes (main) | yes | |

- Source locators checked against the text: 14 (Snyder–Spencer Lemma 2.2, Defs 2.3, 2.6, 2.8, Lemma 2.7, §2.2, Def. 3.1, Prop. 3.2, Thm 5 with its footnote, Cor. 3.5, Rem. 3.6; Kuperberg 1994 §2.3; Sikora–Westbury Def. 7.1 and Thm 7.2; Martirosyan–Wenzl v1 §6.4 and Thm 5.10; arXiv:0901.0827 Prop. 7.3; Kuperberg 1996 §4 and Thms 5.1, 5.3, 6.10 located).
- Library: the pinned Tau Ceti has monoidal presentations (TauCeti/CategoryTheory/Monoidal/Presentation/Basic.lean) and pivotal categories (TauCeti/CategoryTheory/Monoidal/Pivotal/Basic.lean), but no monoidal structure on `CategoryTheory.Free R C` and no linear pivotal presentation, trivalent category or G₂ spider; the module docstring's reasons for "not statable" hold.
- Cross-roadmap citations resolved: 13 rows above. Dependency check: `depcheck: 53 roadmaps, 181 edges, 0 problem(s)`.
- Section check: six lines `UNRESOLVED: … DeligneSkeinRecognitionAndDeformations §0.x: no roadmap has that name`; set aside below.
- Elaboration of `Suggested.lean`: no error and no warning (no `sorry`); the six elaborated types compared with the README, no binder lost. No sorried theorem, so no one-tactic probe applies.
- Downstream use: recognition (§1.2), 7 clauses: commutative ring → Mathlib; marked trivalent category → DeligneSkeinRecognitionAndDeformations §0.1; bases through five points → §0.2; coefficients a, e₁ → §0.2; G₂(R,x) → SpidersAndWebs §7.4; rescaled marking → DeligneSkeinRecognitionAndDeformations §0.2; full pivotal functor → §§1.1–1.2.
- Downstream use: infinitesimal classification (§2.1), 5 clauses: ℂ[h]/(h²) → Mathlib; finite-free marked deformation with reduction equivalence → Conventions and DeligneSkeinRecognitionAndDeformations §0.3; equivalence up to units ≡ 1 → DeligneSkeinRecognitionAndDeformations §0.2; lifted bases → DeligneSkeinRecognitionAndDeformations §0.3; equivalence with G₂(A,x′) → §1.2.
- Downstream use: generic comparison (§3.1, consumed by G2TensorCategoryReconstruction), 4 clauses: representations at v = t³ → QuantumGroupsAtRootsOfUnity §§1.1, 3.2; one-colour functor → SpidersAndWebs §§7.3–7.4; envelope equivalence → TemperleyLieb §8.1; vertex normalisation → §3.1. None of the three is statable in Lean at the pins (no carrier for G₂(R,x)); the docstring says so.

Overlap check: read DeligneSkeinRecognitionAndDeformations, G2TensorCategoryReconstruction, CubicBraidAlgebrasAndPathRigidity, SpidersAndWebs, TemperleyLieb, QuantumGroupsAtRootsOfUnity; G₂(R,x) and its basis are owned by SpidersAndWebs §7.4 and cited here (C01); marked evaluation, rescaling and nilpotent lifting are owned by DeligneSkeinRecognitionAndDeformations §§0.1–0.3 and cited here (C02); G2TensorCategoryReconstruction consumes §§0.1, 1.1, 1.2, 3.1; nothing has two owners.

Source independence: 14 located passages and 5 further passages of prose compared with 5 sources, none shared; largest share Snyder–Spencer, 8 of 15 source citations in the layers; contents compared with Snyder–Spencer §§2–3: independent (the source puts rescaling and deformations in its background and the quantum-group theorems before recognition; the roadmap's order model → recognition → deformation → comparison is forced by the *Needs:* lines of §§1.2, 2.1 and 2.3).

Research link: §1.2 is the ring form of Kuperberg's recognition theorem (1994) as stated by Snyder–Spencer (2026, Theorem 5); §§2.1–2.2 are their Corollary 3.5 and Remark 3.6; §3.1 is Kuperberg's spider theorem (1996), used by Martirosyan–Wenzl (2025). Rests on the sources read.

Scope: mainstream mathematics — Kuperberg, Internat. J. Math. 5 (1994) and Comm. Math. Phys. 180 (1996); Sikora–Westbury, Algebr. Geom. Topol. 7 (2007); venues read in the bibliographies of the texts. The ring form and the deformation corollary are in the Snyder–Spencer preprint (2026), counted together with these; no cited author is the pull request's author.

## Not verifiable

- Version 3 of Martirosyan–Wenzl (the changed bigon sign and the hypothesis k ≥ 1 that the reference [MW] reports): only v1 was read in this round.
- Rowell §3.2, the agreement of the ℓ = 10 fusion rules with a product of two Fibonacci categories: the section was located, the sentence was not found in the extracted text.
- The printed numbering (Proposition 9.1.1) in the AMS edition of Etingof et al.: only the arXiv version (Proposition 7.3) was read; the number is as Snyder–Spencer give it.
- The identity that two adjacent pentagons give: not recomputed from the graphs.

Automatic checks set aside as false positives: the check of section needs reports six citations of DeligneSkeinRecognitionAndDeformations §§0.1–0.3 as naming no roadmap; that roadmap is added by an open pull request which the description declares as a dependency, its head has the three sections, and the check reads only the main branch.

## Source issues

- **Misprint** in Kuperberg, *The quantum G₂ link invariant* (arXiv:math/9201302) at §2.3, second two-pentagon equation, p. 8 of the arXiv version: the source says e₂ equals e₁ squared; it should be consistent with its equation (5), which gives e₂ = −e₁²; affects nothing.
- **Gap** in Snyder–Spencer, arXiv:2609.19329v1, at Proposition 3.2: the source says non-elliptic diagrams are a basis over every ring and every x by confluence; it should say how, since Sikora–Westbury's Theorem 7.2 assumes q²−1+q⁻² and q+1+q⁻¹ invertible; affects the proof.
- **Misprint** in Snyder–Spencer, arXiv:2609.19329v1, at §2.1, definition of a symmetric self-duality: the source says the inverse pivotal map composed after the dual of s equals s, which does not compose; it should be s*∘p_X = s; affects nothing.

## For the human reviewers

- Dependency: the supplier DeligneSkeinRecognitionAndDeformations (§§0.1–0.3 cited on five *Needs:* lines) is an open pull request of the same author; this folder cannot merge before it.
- Licence: Snyder–Spencer (arXiv:2609.19329v1) and Martirosyan–Wenzl (arXiv:2510.09922) are preprints with no journal version; the README cites them by arXiv version.
