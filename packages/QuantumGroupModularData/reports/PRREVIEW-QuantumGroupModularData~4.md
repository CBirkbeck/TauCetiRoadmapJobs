# Review of QuantumGroupModularData (pull request #5349 at 9eaab83)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 123 lines changed since c1632ea; the previous review had no finding, and its five small corrections and three format notes are all repaired at this head: `C_K` is now the supplier's category over `ℚ(s)`, the arithmetic of §4.1 is stated as targets here instead of being attributed to roadmaps that take it as hypotheses, and the dimension hypothesis of §3.3 covers nonabelian `G`. There are three new small corrections (a missing locator for the new congruence target, a sentence about the supplier that an open revision will make false, and a supplier section described as stating traces) and two format notes, none blocking. Two points remain for the human reviewers.

## C01 — The new congruence and finite-order targets of §4.1 carry no locator, and the theorem that gives them is cited two paragraphs later for its other parts only

§4.1 now says (lines 288–294) "Prove here that the chosen phase τ+/Δ and κ have finite order, and establish the actual lift's congruence-kernel containment with a proved level", and adds that when the hypotheses of a generic theorem "have not been proved, the corresponding arithmetic conclusion remains conditional". An implementer is given a target with no source and is not told whether it is to be proved or assumed.

The source is already in the references: Dong–Lin–Ng, Theorem II(i) (DLN line 128) states, for every modular category over an algebraically closed field of characteristic zero and every modular representation `ρ` of it, that `ker ρ` is a congruence subgroup of level `n = ord(ρ(t))` with `N ∣ n ∣ 12N`, `N` the order of the twist matrix. Its only hypotheses are that the category is modular and that `(sMat, tMat)` is one of its lifts; finite level and the cyclotomic field are its conclusions (i) and (ii), not hypotheses, so the sentence at lines 336–338 that lists "finite-level" among the hypotheses of Theorem II misdescribes it. On A₁ at `k = 1` the numbers are `τ⁺ = 1 + i`, `Δ = √2`, `τ⁺/Δ = exp(πi/4)`, `κ = exp(πi/12)`, `n = 24`, `N = 4`.

Smallest change: cite Theorem II(i) at the new target, say that what must be discharged for the nondegenerate quantum category is that it is a modular category over ℂ and that `(sMat, κT)` is a modular representation of it, and drop the clause that leaves the conclusion "conditional".

## C02 — The sentence on what TensorGroupActionsAndEquivariantization §3.2 "currently" states describes a state of another roadmap that an open revision changes

§3.3 (lines 239–240) says "Its current §3.2 states the adjacent faithful-grading criterion, not this full-centre corollary." That is true of the roadmap on main today. The open revision of that roadmap in pull request #5360 adds exactly this statement to its §3.2 ("Under the additional full-centre equality E=D′ … prove that D_G is an ordinary nondegenerate braided fusion category", with the same use of Proposition 4.56(i), (iii)–(iv)); once it merges the sentence is false, and a reader of this README will look for a gap that is no longer there.

Smallest change: delete that one sentence. The sentence before it, which says where the general statement belongs and that this roadmap records only the quantum specialization, stays true in either order of merging.

## C03 — PivotalSpherical §6.4 states the Deligne product, not traces on it

The `*Needs:*` line of §2.3 (line 176) now reads "PivotalSpherical §6.4's inherited trace contracts". §6.4 of that roadmap defines `C ⊠ D`, gives its simple classes as the product of those of the factors, its universal property and tensor product, and that it is fusion when both factors are; it gives the product no pivotal structure and states nothing about traces or dimensions on it. The section number came from the previous review's note, which named the section without checking this wording against it. A reader would take the product formula `d_(X⊠Y) = d_X d_Y`, on which the Kronecker formula for S rests, to be supplied.

Smallest change: write "PivotalSpherical §6.4's Deligne product of fusion categories and its simple classes", and say in the body of §2.3 that the pivotal structure on the product and the multiplicativity of traces are proved here, with the product formulas for `d`, `θ` and S that the section already lists as its targets.

## N01 — The field `K_D` keeps the letter the repair retired

The quotient category is now `C_quot` and D is reserved for the squared-length ratio, but its splitting field is still `K_D` (§4.1 lines 268–276 and 340–342, §4.2 line 369). `K_quot` would match.

## N02 — Small locator points in §4.1

The fusion decompositions said to be "supplied there" (line 301, under §§9.2–9.4) are QuantumGroupsAtRootsOfUnity §9.5; the braiding and twist are its §§2.2–2.3, carried to the quotient by §9.1. The `*Needs:*` line could name §9.5. The field `K` is used at line 268 before line 299 defines it.

## Previous findings

The previous review, of c1632ea, had no finding (no R item). Its small corrections and format notes at this head:

- C01 — repaired: "Take C_K to be QuantumGroupsAtRootsOfUnity §§9.2–9.4's category C(G,q,s) at k=K=ℚ(s) … Do not construct a second K-linear ribbon category. Own here the specified ribbon equivalence C_K ⊗_K ℂ ≃ C_orig".
- C02 — repaired: "Neither supplier proves these hypotheses for the actual quantum data. Prove here that the chosen phase τ+/Δ and κ have finite order"; the signed-permutation identity is a target (lines 318–325). The new target lacks its locator: C01 above.
- C03 — repaired: "θ_b=1 and d_b equal to the positive integer dimension of the corresponding G-representation for every transparent simple b".
- C04 — repaired: `C_orig` and `C_quot` throughout; the subscript of `K_D` remains (N01 above).
- C05 — repaired: "The general full-centre de-equivariantization statement belongs with TensorGroupActionsAndEquivariantization Layer 3; it is recorded here only for this quantum specialization". The sentence added after it: C02 above.
- N01 — repaired: "Layers 1–2", "§§1.2, 2.2 and 3.3", "§0.4 for quantum Weyl dimensions and Layers 1–3 and 8–9".
- N02 — repaired: sections named in §§2.3, 3.3, 4.1, 4.2, 4.3, and the `*Needs:*` line of §4.1 stands at its end. The description of §6.4 in §2.3: C03 above.
- N03 — repaired: "Ownership, layer dependencies and acceptance"; "not statable in the pinned libraries"; "Type A1 quantum modular data: target signatures".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.3 dimension hypothesis | `Rep(S₃)`; `Rep(ℤ/2)` | dimensions 1, 1, 2: old "d_b = 1" fails, new condition holds; pointed case 1, 1 | covers nonabelian G | none |
| 3.3 trivial centre of the quotient | DGNO 4.56 with `E = C_orig′` | (iv): `D′∩E = E = Rep(G/H)` forces H trivial; (i): `C₁ = E′_G` is the whole quotient; (iii): `D′∨E = E = (C₁′)^G` gives `C₁′ = Vec` | correct | C02 (wording only) |
| 4.1 `C_K` over `ℚ(s)` | supplier 9.1–9.4 at `k = ℚ(s)` | 9.2 defined for every field and `q ∈ kˣ`; `q = sᴸ ∈ k`; 9.3–9.4 need char 0 and Sawin's bound, both kept | consumed, not rebuilt | N02 |
| 4.1 finite order of `τ⁺/Δ`, `κ` | A₁, k = 1 | `θ = 1, i`; `τ⁺ = 1+i`; `Δ = √2`; `τ⁺/Δ = exp(πi/4)` of order 8; `κ = exp(πi/12)` of order 24 | true; general: `(τ⁺/Δ)² = τ⁺/τ⁻` | C01 |
| 4.1 congruence level | A₁, k = 1 against DLN II(i) | `tMat = κ·diag(1, −i)`, `n = 24`, `N = 4`, `4 ∣ 24 ∣ 48` | consistent | C01 |
| 4.1 signed permutation | A₁, k = 1, `a = 5`, `lL = 12` | `5·1 → 6−5 = 1`, `5·2 = 10 → 4 → 2`, each sign −1; `sin(5xyπ/3) = −sin(xyπ/3)`; `S = B/B₀₀` fixed; `√2 ∉ ℚ(ζ₁₂)` | identity with sign and normalisation as stated | none |
| 2.3 product formulas | supplier §6.4 | §6.4: simples of `C ⊠ D` are pairs, fusion; no trace statement | product traces are targets here | C03 |
| 4.3 rank-one supplier | supplier 10.1 | labels `0…ℓ−2`; bound `2ℓ−4−a−b = 2k−a−b` at `ℓ = k+2` | agrees | none |
| 4.2 integral base change | QuantumEnvelopingAlgebras 3.2 | base change of `U_A` and its Hopf maps to every commutative `A`-algebra | states what is used | none |

The rows of the previous review for the statements this change does not touch (Conventions, 1.1–1.3, 2.1–2.2, 3.1–3.2, the A₁ formulas and the three Lean theorems) stand as in the previous review, of c1632ea. The diff changes no Lean statement: only the module docstring of `Suggested.lean`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumGroupsAtRootsOfUnity §0.4, Layers 1–3 and 8–9, §§2.3, 3.4 | yes | yes | Weyl dimension, twist, double-braiding scalar |
| 1.1 | BraidedFusionAndModularData §1.1; PivotalSpherical Layer 10 | yes | yes | unchanged |
| 2.3 | BraidedFusionAndModularData §0.2 | yes | yes | braided Deligne product is a target there |
| 2.3 | PivotalSpherical §6.4 | yes | the product and its simples, not traces | C03 |
| 2.3 | FiniteTensorAndExactModuleCategories | yes, §0.4 | yes | finite Deligne product |
| 3.3 | TensorGroupActionsAndEquivariantization §§2.1, 3.2, Layer 3 | yes | yes | regular algebra, modules, ordinary braiding when the embedding is central |
| 3.3 | ConcreteFusionCategories §§2.1–2.2 | yes | yes | unchanged |
| 3.3 | BraidedFusionAndModularData §1.2 | yes | yes | unchanged |
| 4.1 | QuantumGroupsAtRootsOfUnity §§9.1–9.4 | yes | yes | residue field `k` in 9.1; alcove labels and `d_λ ≠ 0` in 9.3–9.4; fusion rule is 9.5 (N02) |
| 4.1 | BraidedFusionAndModularData §§3.1–3.2 | yes | yes | Gauss sums, projective action |
| 4.1 | ModularRepresentationCertificates §§1.3, 4.2 | yes | yes, as described: they consume supplied witnesses | |
| 4.1 | ModularDataClassificationCertificates §2.1 | yes | yes, as described: level and Galois laws are hypotheses there | |
| 4.2 | QuantumEnvelopingAlgebras §3.2 | yes | yes | integral PBW basis and base change |
| 4.3 | QuantumGroupsAtRootsOfUnity §10.1 | yes | yes | rank-one labels and truncated rule |

- Source locators checked against the text: 2 in the changed passages (DGNO Proposition 4.56(i), (iii)–(iv), DGNO lines 2601–2622; DLN Theorem II(i)–(iv), DLN lines 123–137); both at the cited places. The three source issues of the previous review (Sawin06 Table 1, Theorem 6, Introduction) stand and are not listed again.
- Cross-roadmap citations resolved on main: 14 rows above, all found.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not yet in the merge order and is placed after its last supplier. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; the elaborated types of the ten declarations are those of the previous head, no binder lost.
- Automatic checks: all passed; the bare Mathlib import is noted and not raised.
- Pull request text: title and description read against this head; the last three paragraphs describe this change (C_orig, C_quot, the supplier of `C_K`, the arithmetic targets, documentation-only change of the Lean file) and nothing in them is contradicted.

Overlap check: read BraidedFusionAndModularData, TensorGroupActionsAndEquivariantization (main, and its open revision in #5360 at §3.2), GenericQuantumGroupTensorCategories; one shared object, the full-centre de-equivariantization statement: owner TensorGroupActionsAndEquivariantization once #5360 merges, and this roadmap states only the quantum specialization (C02).

Source independence: changed passages only; 4 passages compared with 2 sources (DGNO, DLN), none shared beyond formulas; largest share Sawin06, 13 of 18 locators; no layer added, removed or reordered, so the contents were not compared again (independent in the previous review).

Research link: Layers 1–2 are the modularity theorems of Sawin (2006) for quantum groups at all roots of unity; Layer 3 is Bruguières' modularization (2000) through Drinfeld–Gelaki–Nikshych–Ostrik, Proposition 4.56; §4.1 points to the Galois symmetry of Dong–Lin–Ng (2015). Rests on the README and the three texts read.

## Not verifiable

- The published version of Sawin (J. Knot Theory Ramifications 15): paywalled; only arXiv v2 was read.
- Bruguières, Math. Ann. 316: paywalled; used only as the original reference, the numbered argument is the DGNO proposition, which was read.
- Etingof–Gelaki–Nikshych–Ostrik and Chari–Pressley: not opened; cited only through the suppliers.
- Ng–Schauenburg, to which Dong–Lin–Ng attribute the projective congruence property: not opened.

## Source issues

- none

## For the human reviewers

- The type-B rows and signs of §2.2 differ from the one primary source (Sawin06, Table 1 and Theorem 6) and rest on computations by the author and by two reviews; no refereed source read here states them.
- The README opens with a paragraph naming the person who chose the scope, a GitHub handle and an AI drafting tool (lines 18–21).
