# Review of TriangularHopfClassification (pull request #6876 at 7bdd024)
**Verdict:** accepted

**Summary.** Accepted: no finding. The four findings of the previous review are repaired at this head: the supergroup carrier has one owner, the two uncited steps of Layer 3 are cited, the Larson–Radford target is cut down to the half no other roadmap states, and the Chevalley headline is in `Suggested.lean`. The whole roadmap was read again, with every sampled locator checked in the sources and every statement computed on small cases; nothing false was found. There are three small corrections and no format note, none blocking; nothing is left for a human to decide.

## C01 — The remaining target of §3.0 has a readable locator, and the paper listed for it is the other Larson–Radford paper

§3.0 (lines 293–296) asks to prove that a finite-dimensional semisimple Hopf algebra in characteristic zero is cosemisimple, and gives no locator for it; the reference entry [LR] (lines 608–611) says "no theorem number is given because the paper itself was not read", which is a remark about how the text was written and not a citation. The statement is EGNO Corollary 8.9.11 (p. 216), which is in the reference list already. EGNO attributes it to Larson and Radford, *Finite dimensional cosemisimple Hopf algebras in characteristic 0 are semisimple*, J. Algebra 117 (1988), 267–289; the American Journal paper listed as [LR] is the one that proves `S² = id` for semisimple cosemisimple Hopf algebras (EGNO Corollary 9.6.7). The sentence about what [AEG] cites is accurate: its proof of Proposition 5.3.6 does cite the American Journal paper at that step.

Cite EGNO Corollary 8.9.11 at the target, add the J. Algebra paper to the references, and drop the "was not read" clause. EGNO's proof computes `Tr(S²) ≥ 1` from the finite order of `S²` (its Corollary 8.9.9, from Radford's `S⁴` formula) and then applies its Corollary 7.18.10; if that is the intended route, the needs line would also name the section that gives the finite order of the antipode (DistinguishedObjectsAndQuasiHopfIntegrals §3.2 recovers the ordinary `S⁴` formula).

## C02 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.QA"`. The roadmap is algebra (Hopf algebras and tensor categories), and its suppliers of the same topic on main (HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists) carry the line. Without it the roadmap is passed over by workers that choose among core roadmaps. Add `core = true` after the topic.

## C03 — Scope and ownership does not say that this roadmap owns the general minimal R-pairing and the symmetric-twist coboundary theorem, and another open roadmap states both again

IsocategoricalFiniteGroups (pull request #7021), §1.1 and its Scope section, states the R-matrix isomorphism of a minimal triangular Hopf algebra with its opposite dual and the theorem that a symmetric twist of `k[G]` is a coboundary, says they "are also specified in `TriangularHopfClassification` §§2.1 and 2.3", and leaves the owner to whichever is implemented first; its needs lines do not cite this roadmap. This roadmap states them in the general form and stands in the merge order, so it is the owner; the change of citation belongs to the other roadmap. A sentence in Scope and ownership here ("§2.1 owns the minimal triangular part and its R-pairing, §2.3 the symmetric-twist coboundary theorem and the classification of minimal group twists") would give that roadmap something definite to cite.

## Verified sound

Previous findings at this head. R01 (two owners of the supergroup algebra): repaired. §0.2 now reads "Consume the Hopf superalgebra k[G⋉W] = k[G]⋉ΛW and its parity-restricted superrepresentation category … no second carrier is constructed here", and ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras at its head says "Section 0.2 below owns the supergroup carrier `k[G] ⋉ ΛW` and its superrepresentation category over `char(k) ≠ 2`" and does not cite this roadmap. R02 (uncited steps): repaired; §3.0 needs "QuasiHopfAlgebrasAndTwists §§2.1–2.3; NonsymmetricTannakaReconstruction §4.2", §§3.3 and 4.1 need "CoalgebraFiltrationsAndChevalley §§… 2.1–2.2", and §4.1 no longer restates the radical criterion. R03 (Larson–Radford planned twice): repaired; §3.0 keeps "semisimple … is cosemisimple" and cites FusionArithmeticAndLifting §4.1 and DistinguishedObjectsAndQuasiHopfIntegrals §4.2 for the rest. R04 (Chevalley headline absent): repaired; `chevalley` is declared and named in §4.1. C01 repaired (Example 2.3.2 and Remark 2.3.3; §2.2 for the minimal part; proof of Proposition 5.3.6 for the pairing, all read). C02 repaired (five names placed in §§1.3, 4.1, 4.3; the unused structure is gone). C03 repaired ("Add the roadmap … (20 sections)"; 20 numbered sections counted). N01: [EG-S] is now v2; [LR] is C01 above.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 super ambient, Check | one odd x | super: `(x⊗1)(1⊗x) + (1⊗x)(x⊗1) = x⊗x − x⊗x = 0`; ordinary: `2x⊗x` | true; AEG (4) | none |
| 0.2 supergroup algebra | G=1, W=0; C₂ with sign line | dim 1; dim 2·2¹ = 4; `S(x) = −x`, `S² = id` (AEG Ex. 2.3.2) | true; carrier consumed | none |
| 0.3 finite super Kostant | AEG Cor. 2.3.5, Thm 5.2.1; W = 0 | `H = k[G(H)]⋉ΛV`; local ⇒ exterior; purely even case gives `k[G]` | matches | none |
| 1.1 parity correspondence | AEG Thm 3.1.1 | `Δ₀h ∈ H⊗H₀`; `Δ̃h = Δ₀h − (−1)^p(h)(u⊗1)Δ₁h`; `S̃h = u^p(h)Sh` | matches | none |
| 1.2 R and twist transport | AEG Prop. 3.2.1, Thm 3.3.1, Cor. 3.3.2–3 | `𝓡 = (R₀+(1⊗u)R₁)R_u`; `J = 𝓙₀ − (g⊗1)𝓙₁`; `R = R_u` ⇒ `𝓡 = R_uR_u = 1` | matches | none |
| 1.3 comparisons, Check | Sweedler; G=1; u=1 | dim 2·2 = 4 (AEG Ex. 3.4.2); k of dim 1; `w = −w ⇒ 2w = 0 ⇒ w = 0` | true | none |
| 2.1 minimal parts | R = R_u, u ≠ 1; R = 1⊗1 | span{1,u}, dim 2; k, dim 1; rank = dim of minimal part (AEG §2.2) | true | none |
| 2.2 central type | C₂×C₂ Pauli; A = 1 | `ZX = −XZ`, 2² = 4 = order, algebra M₂(k); V = k, 1² = 1 | true; EGNO Cor. 7.12.24, EG-S §4 read | none |
| 2.3 minimal group twists | EG-S Thm 3.1, Lemma 3.2, Cor. 3.3 | symmetric twist `= Δ(x)(x⁻¹⊗x⁻¹)`; finite torsor over closed k has a point | matches | C03 |
| 2.4 odd exponential | Y=k, B=λx⊗x; A=1, B=0; Y=0 | `(x⊗x)² = −x²⊗x² = 0`; `B₂₁ = −B`, `J₂₁⁻¹J = e^(B/2)e^(B/2) = e^B`; B=0: minimal part dim 1 < 2 | true; AEG Prop. 3.4.1, EG-C Prop. 2.5 | none |
| 3.0 semisimple input | EG-U Thm 4.1; EGNO Prop. 9.9.28 | `(H,RR_u) ≅ (k[G]^J, J₂₁⁻¹J)`; u central ⇒ `R ↦ J₂₁⁻¹R_uJ` | matches; steps cited | none |
| 3.0 semisimple ⇒ cosemisimple | k[G]; Sweedler; EGNO Cor. 8.9.11 | `Tr(S²) = |G| ≠ 0`; Sweedler not semisimple, `Tr(S²) = 1+1−1−1 = 0` | true; locator missing | C01 |
| 3.1 septuples | EG-C Def. 2.1 (as EG-U p. 4); Y = 0 | seven conditions agree; `0* → 0` bijective, W=0 gives quadruples | matches | none |
| 3.2 construction | EG-C §2, Prop. 2.5 | twist `e^(B/2)J_V`; dim `|G|·2^dimW`; Drinfeld element u | matches | none |
| 3.3 inverse | EG-C Props 2.4, 2.6; AEG Prop. 4.2 | Chevalley ⇔ Rad(H) Hopf ideal ⇔ Corad(H*) sub-Hopf; supplier §2.2 cited | matches | none |
| 3.4 bijection | EG-C Thm 2.2, Prop. 2.7 | `f(u₁) = u₂`; `f⊗f(e^B₁) = e^B₂ ⇒ f⊗f(B₁) = B₂` | matches | none |
| 4.1 Deligne, `chevalley` | EG-U Thm 3.1, Cor. 3.2, Thms 4.3, 5.1, Rem. 5.3; Sweedler | `length(X^⊗n) ≤ (dim X)^n`; Sweedler: two 1-dim simples, products 1-dim; Rep(G_a) excluded | true; no one-tactic proof | none |
| 4.2 classification, realization | EG-U Thms 4.4, 5.2 | bijection without Chevalley; rank ≤ 2 model via AEG Cor. 3.3.3 | matches | none |
| 4.3 `drinfeld_sq`, `antipode_pow_four`, `semisimple_of_odd` | H = k; Sweedler | u = 1; u = g, `S²x = −x`, `S⁴ = id`, dim 4 even; `|G|2^m` odd ⇒ m = 0 | true (EG-U Thm 4.6); no one-tactic proof | none |
| `TriangularStructure`, `drinfeld` | legs on a⊗b | `(Δ⊗id)R = R₁₃R₂₃`, `(id⊗Δ)R = R₁₃R₁₂`, `Δᵒᵖ(h)R = RΔ(h)`, `R₂₁R = 1`; `u = ΣS(b)a` | agrees with HopfBraidingAndDoubles §§1.1, 2.1 | none |
| 4.4 minimal, pointed | EG-C Prop. 3.1, §3; G = 1; Sweedler | `Y = W`, `G = ⟨A,u⟩`; k minimal; `(H,R_λ)` minimal iff λ ≠ 0; `n_g = n_(g⁻¹)`, `φ(g,g) = −1` | matches | none |
| 4.5 finiteness | EG-C Rem. 3.2 | invariant forms on `⊕V_i⊗M_i`: one `GL(M_i)`-orbit in the orthogonal, symplectic and paired cases | true | none |
| scope remark, sVec in char 3 | — | global dimension 2 ≠ 0 mod 3; odd line braiding −1 | true | none |
| `metadata.toml` | — | `topic = "math.QA"` only | key missing | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ExteriorBosonizationTensorCategories §0.1 | open, #6871 | yes | exterior basis, parity, 2^n |
| 0.1 | HopfologicalAlgebra §7.3 | main | yes | super case of the bicharacter category |
| 0.2 | ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras §0.2 | open, #7016 | yes | carrier and Rep(G⋉W,u), char ≠ 2 |
| 0.2 | ExteriorBosonizationTensorCategories §0.2 | open, #6871 | yes | E(n), dim 2^(n+1) |
| 0.2 | HopfologicalAlgebra §3.1 | main | yes | smash-product universal property |
| 0.3 | CoalgebraFiltrationsAndChevalley §§0.2, 1.2 | open, #6418 | yes | coradical filtration, first-layer injectivity |
| 1.2 | HopfBraidingAndDoubles §§1.1, 2.1 | main | yes | R-matrix, `S² = Ad(u)` |
| 1.2 | QuasiHopfAlgebrasAndTwists §§2.1–2.2 | main | yes | twist identity |
| 1.3 | HopfBraidingAndDoubles §0.1 | main | yes | |
| 1.3 | ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras §0.2 | open, #7016 | yes | |
| 2.1 | HopfBraidingAndDoubles §§0.2, 1.1 | main | yes | finite-dual pairings |
| 2.2 | InductionRestriction §§7.2–7.4 | main | yes | projective representations, twisted group algebra |
| 2.3 | QuasiHopfAlgebrasAndTwists §2.2 | main | yes | |
| 2.3 | TannakianCategories §§1.3, 3.2 | main | yes | torsors, gerbe of fibre functors |
| 3.0 | TannakianCategories §4.4 | main | yes | super fibre functor, characteristic zero |
| 3.0 | HopfBraidingAndDoubles §0.1 | main | yes | |
| 3.0 | QuasiHopfAlgebrasAndTwists §§2.1–2.3 | main | yes | §2.3: cocycles against tensor twists |
| 3.0 | NonsymmetricTannakaReconstruction §4.2 | main | yes | every fibre functor is a twisted forgetful one, H finite-dimensional |
| 3.0 | FusionArithmeticAndLifting §4.1 | open, #6418 | yes | `S² = id`, both hypotheses |
| 3.0 | DistinguishedObjectsAndQuasiHopfIntegrals §4.2 | open, #6418 | yes | `Tr(S²) ≠ 0` criterion |
| 3.2 | CoalgebraFiltrationsAndChevalley §2.1 | open, #6418 | yes | the property |
| 3.3 | CoalgebraFiltrationsAndChevalley §§0.2, 2.1–2.2 | open, #6418 | yes | §2.2: coradical sub-Hopf criterion |
| 3.3 | HopfBraidingAndDoubles §2.1 | main | yes | |
| 4.1 | TannakianCategories §4.4 | main | yes | moderate growth |
| 4.1 | FiniteTensorAndExactModuleCategories §0.1 | main | yes | finite-algebra model |
| 4.1 | CoalgebraFiltrationsAndChevalley §§2.1–2.2 | open, #6418 | yes | |
| 4.2 | HopfBraidingAndDoubles §§0.1, 1.1 | main | yes | |
| 4.3 | HopfBraidingAndDoubles §2.1 | main | yes | |
| 4.5 | InductionRestriction §§7.2–7.4 | main | yes | |

- Downstream use: classification (EG-U Theorem 4.4), 6 clauses: triangular Hopf algebra and isomorphism → HopfBraidingAndDoubles §1.1; septuple and isomorphism → §3.1; H(S) → §3.2; injectivity → §3.4; surjectivity under Chevalley → §3.3 with §3.0; Chevalley → §4.1. Not statable in Lean (no carrier H(S)); the docstring says so.
- Downstream use: Chevalley, u² = 1, S⁴ = id, odd ⇒ semisimple (EG-U Theorems 4.3, 4.6), 5 clauses: triangular structure → `TriangularStructure`; tensor product of modules → `TauCeti.HopfModuleCat` (file `TauCeti/Algebra/Category/HopfModuleCat/Monoidal.lean`); Drinfeld element → `TriangularStructure.drinfeld`; dimension `|G|·2^dimW` → §3.2; semisimple ⇔ W = 0 → §4.3. Stated in Lean.
- Downstream use: realization (EG-U Theorem 5.2), 3 clauses: finite symmetric tensor category → FiniteTensorAndExactModuleCategories §0.1; finite supergroup → §4.1 with TannakianCategories §4.4; rank ≤ 2 model → §§1.2–1.3. Not statable; the docstring says so.
- Source locators checked against the text: 33, in four arXiv texts (AEG v2, EG-C v1, EG-U v3, EG-S v2) and EGNO (authors' copy: Corollaries 7.12.24, 7.18.10, 8.9.11, 9.6.7 and Proposition 9.9.28).
- Library declarations opened at the pin: `IsNilpotent.exp`, `exp_eq_sum`, `exp_add_of_commute`, `exp_mul_exp_neg_self`, `isUnit_exp` (`Mathlib/RingTheory/Nilpotent/Exp.lean`); `TauCeti.HopfModuleCat` (`Basic.lean`) and its `tensorObj` and `MonoidalCategory` instance (`Monoidal.lean`); no R-matrix or Drinfeld-element declaration exists in the pinned libraries.
- Cross-roadmap citations resolved: 29 (table), 19 on main, 10 at open heads.
- Dependency check: `depcheck: 101 roadmaps, 440 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. The automatic checks all passed. Nothing changes outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (four). The ten elaborated signatures were compared with the README; none lost a binder. One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`) closes none of the four admitted theorems.
- Overlap check: read ExteriorBosonizationTensorCategories, ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras, IsocategoricalFiniteGroups, CoalgebraFiltrationsAndChevalley, HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, TensorFibreFunctorsAndReconstruction (scope), FusionArithmeticAndLifting, DistinguishedObjectsAndQuasiHopfIntegrals; the supergroup carrier and Rep(G⋉W,u): owner ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras §0.2, cited here (the Scope section of ExteriorBosonizationTensorCategories still names this roadmap as owner of `k[G]⋉ΛW`, a sentence of that folder); the exterior object: owner ExteriorBosonizationTensorCategories §0.1, cited; `S² = id` and the trace criterion: owners FusionArithmeticAndLifting §4.1 and DistinguishedObjectsAndQuasiHopfIntegrals §4.2, cited; the minimal R-pairing and symmetric-twist coboundary: owner this roadmap §§2.1, 2.3, restated in IsocategoricalFiniteGroups §1.1 (C03).
- Ownership against open pull requests was checked through the search over all open heads. Filed text: none found.

Source independence: 15 passages compared with 5 sources, none shared beyond formulas and the list of septuple conditions; largest share AEG, 13 of 33 citations in the layers; contents compared with AEG (§§2–5): independent (Layer 1 follows the order of its §3, which the dependencies 1.1 → 1.2 → 1.3 force; Layers 0 and 2 mix its §§2, 3.4, 5.2 with the semisimple paper).
Research link: The headline targets are Theorems 4.3, 4.4, 4.6 and 5.2 of Etingof–Gelaki (2003), built on Andruskiewitsch–Etingof–Gelaki (2001), Etingof–Gelaki (2000, 2001) and Deligne (2002); EGNO (2015), Remark 9.11.7, records the classification. Rests on the sources read.
Scope: mainstream mathematics — Michigan Math. J. 49 (2001) 277–298; Math. Res. Lett. 8 (2001) 249–255; Int. Math. Res. Not. 5 (2000) 223–234; Moscow Math. J. 3 (2003) 37–43; EGNO, AMS 2015. Venues read in the bibliographies of the 2003 paper and of EGNO; no author is the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- Movshev 1994, Proposition 5 (§2.2): no legal copy read; checked through EG-S §4, which reproduces the construction, and EGNO Corollary 7.12.24.
- Larson–Radford, both 1988 papers (§3.0): paywalled; the statement was checked in EGNO Corollary 8.9.11 and as AEG, EG-S §2 and EG-U Remark 4.2 use it.
- Deligne 2002: read only as TannakianCategories §4.4 and EG-U §3 report it.

## Source issues

- **Error** in Etingof–Gelaki, arXiv:math/0202258v3 at Theorem 5.4, p. 7: the source says a symmetric fusion category of nonzero global dimension in characteristic p is symmetrically equivalent to representations of a finite group; it should be of a finite group with the symmetry possibly modified by a central involution, as in its Corollary 3.2 (super vector spaces, p odd); affects a stated result.
- **Misprint** in Etingof–Gelaki, arXiv:math/0101049v1 at §3, data of Type 1, p. 6: the source says u is an element of G of order 2; it should be of order at most 2, as in its Definition 2.1 (the trivial group gives k); affects nothing.
- **Misprint** in EGNO at the bibliography entry [LaR1], p. 332: the source says the Larson–Radford paper on semisimple cosemisimple Hopf algebras is Amer. J. Math. 109 (1987); it should be 110 (1988), as three Etingof–Gelaki bibliographies give it; affects nothing.

## For the human reviewers

- none
