# Review of FiniteTypeAVOARealization (pull request #6778 at bc6a4c2)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The parameter transport of §1.2, used by §§6.1–6.2 to pass from the prime `p` back to `v`, is false for even N when `p ≡ v` only modulo `uN` (the README's own control N=2, u=5, v=7, p=17 is a counterexample; the period is `2uN`), the categorical local-module theory that §§0.2, 3.1 and 3.2 rest on is attributed to Mathlib, which has none, and §0.2 constructs again the canonical algebra that PivotalSpherical §6.5 and FullCentresAndModularInvariants §1.2 own. There are three small corrections and one format note, none blocking. One point is left for the human reviewers: the headline theorem's only source is a preprint dated 9 December 2026, in which this review and the README together found three errors.

## R01 (P1) — For even N the categories `O_(u,v)(sl_N)` and `O_(u,p)(sl_N)` with `p ≡ v (mod uN)` need not be braided equivalent, so the last step of the realization theorem fails as written

§1.2 (line 126) asks for "the braided parameter-change equivalence when positive v and p are congruent modulo uN", §6.1 (line 311) chooses the prime with `p≡v (mod uN)`, and §6.2 (lines 336–337) concludes by "parameter transport". An implementer who follows this realizes `O_(u,p)(sl_N)` and then cannot reach `O_(u,v)(sl_N)`.

Take the README's first control, N=2, u=5, v=7, p=17 (`p − v = uN`). Both categories have the four simples `L(jω₁)`, j=0..3, and a unique nontrivial invertible object `J=L(3ω₁)`, so every braided equivalence sends J to J and preserves the scalar `c_(J,J)`. The twist is `θ_J = exp(πi(v/u)(λ,λ+2ρ)) = exp(3πiv/2)` (CGY (3.3), with `(λ,λ+2ρ)=15/2`): it is `i` for v=7 and `−i` for v=17. The dimension of J is `(−1)^(v+1) = 1` in both (and CGY (3.2) gives equal dimensions for `v` and `v+2u`), so `c_(J,J) = θ_J·dim J` is `i` in one category and `−i` in the other. The same follows from CGY Proposition 3.2.1 with n=N: the transport tensors J with two semions, which multiplies `c_(J,J)` by `i² = −1`. CGY Corollary 2.5.3 gives the period `Nu` for odd N and `2Nu` for even N, and TypeAFusionReconstruction §2.2 states the same ("for even N the period is 2Nu"); the sentence of CGY §4.3 that the README follows here cites that corollary for all N and is wrong for even N (see Source issues).

The smallest change: in §1.2 state the equivalence for `p ≡ v (mod uN)` when N is odd and `p ≡ v (mod 2uN)` when N is even; in §6.1 choose `p ≡ v` modulo `uN` (N odd) or `2uN` (N even). Dirichlet still applies, since `gcd(v,uN)=1` with N even makes v odd. The first control then needs another prime or another v: for v=7 take p=47 (`t=9`, `(n₉,n₁₀)=(2,3)`), or keep p=17 and take v=17 or 37. The two-current computation above would make a good negative-control Check.

## R02 (P2) — The local-module theory used in §§0.2, 3.1 and 3.2 has no supplier: §3.1 attributes it to Mathlib, which has no local modules over a commutative algebra in a braided category

The Conventions (line 42) introduce `C_A^loc`, and §§0.2, 3.1, 3.2 and 4.2 use its braided (and ribbon) tensor structure, the induction functor with its adjunction, simplicity and exhaustion of induced objects, and the Frobenius–Perron count of local modules. The `*Needs:*` of §3.1 (line 195) lists "Mathlib algebra induction and local-module adjunctions"; those of §0.2 and §3.2 cite no owner at all. The pinned Mathlib has algebra and module objects in monoidal categories but no locality condition, no relative tensor product of local modules and no descended braiding (no file under `Mathlib/CategoryTheory` or in the pinned Tau Ceti defines them). An implementer has nothing to import.

TensorGroupActionsAndEquivariantization §0.3, on main, owns exactly this: `C_A^loc`, the relative tensor product, the descended braiding and balancing, and under the Kirillov–Ostrik hypotheses rigidity, the ribbon structure and semisimplicity. Cite it in the `*Needs:*` of §§0.2, 3.1 and 3.2 in place of the Mathlib item. What §0.3 does not state and these sections use (the induction functor `F_A` to `A`-modules with its Hom adjunction, the criterion for an induced object to be local, and the dimension formula for `C_A^loc` in a nondegenerate category) should be stated as targets of §0.2 with their hypotheses, or added to that supplier as a new section and cited.

## R03 (P2) — §0.2 constructs the diagonal algebra and proves its algebra axioms again, although PivotalSpherical §6.5 and FullCentresAndModularInvariants §1.2 own them

§0.2 (lines 81–85) asks to "construct" `D_C=⊕_i X_i*⊠X_i` "with multiplication from the actual evaluation, coevaluation, fusion decomposition and dual bases" and to prove independence of dual bases, associativity, unit and commutativity. PivotalSpherical §6.5 (on main) constructs this algebra as the internal end in `C ⊠ Cᴹᵒᵖ`, with associativity, unit laws, the dual-basis description and the comparison under changes of representatives and dual bases. FullCentresAndModularInvariants §1.2, which §0.2 already cites, transports it to `C ⊠ C^rev`, proves commutativity there and says that no second construction of the dual-basis multiplication is made. Two roadmaps would then own one object, with two constructions to be compared.

Replace the construction and those four proofs by a citation of PivotalSpherical §6.5 and FullCentresAndModularInvariants §1.2 (adding §6.5 to the `*Needs:*` line, and saying how `C^rev⊠C` is matched with their `C ⊠ C^rev`). What is this roadmap's own stays as it is: separability, trivial twist, the invariant pairing, `(C^rev⊠C)^loc_(D_C) ≃ Vec`, the cancellation equivalence and the dimension comparison.

## C01 — Four locators do not lead a reader of the cited texts to the statement

- §2.1 (line 151) cites the "principal-W factor discussion in §4.2" of the primary source; the statement is Theorem 4.1.1 in §4.1, with (4.2)–(4.9). The Summary's "§§3.1 and 4.2–4.3" (line 17) likewise omits §3.3 and §4.1, which §§2.1 and 3.2 use.
- §3.1, §3.2 and the References (lines 190, 220, 383) cite theorems by the labels `gluetwowalgebra` and `lrduality`, which appear in no rendered version. They are Theorem 4.2.1 and Theorem 3.3.1.
- §5.1 (line 289) cites Laber–Mason "§§4–5"; arXiv:1308.0557v1 has no §5. The statements used are Proposition 4.1 with equation (19) (the shifted Virasoro modes and central charge) and Theorems 4.10 and 4.12 in §§4.1–4.2.

## C02 — §1.1 names no source for the tensor structure it asks to construct

§1.1 (line 112) gives "Arakawa's admissible affine category-O rationality and the ordinary tensor correspondence" as source. The primary source's Theorem 3.1.1, on which its Theorem 3.1.2 rests, attributes the braided tensor structure on ordinary modules at admissible level to Creutzig–Huang–Yang (Comm. Math. Phys. 362 (2018)) and rigidity, fusion rules and the categorical S-matrix to Creutzig (Selecta Math. 25 (2019)); neither is in the References. Name them, with the theorem numbers used.

## C03 — The two statements of `Suggested.lean` are identities in `ZMod p` on free variables, and the docstring does not say which headline is not statable

`signed_adjacent_pair_sums` closes by `push_cast; ring`, and `signed_endpoint_residues` by the same normalisation followed by rewriting with its hypothesis (both tried on a copy; they hold for every modulus, p=0 included). Neither mentions a prime, a representative in `1..p−1` or any object of the roadmap, so as acceptance tests they ask an implementer for nothing. The smallest repair: mark them as sanity checks of the sign convention of §6.1, or state what §6.1 actually asks (for `u>N≥2` and `gcd(v,uN)=1`, a prime `p` in the right progression and a sequence `n : ℕ → ℕ` with `1 ≤ n i ≤ p−1`, `n t = N`, `n (t+1) = u − N` as natural numbers, and the congruences), which is statable in Mathlib. The module docstring should also name the realization theorem of §6.2 as not statable at the pins and say what is missing: the pinned Tau Ceti has formal vertex algebras and weak modules, but no ordinary-module category with a braided tensor structure and no affine or lattice VOA carrier.

## N01 — Wording

The title of Layer 6 ("repaired arithmetic") and §6.2's "explicitly specified signed sequence above" describe a correction rather than the mathematics; "Layer 6: the signed rank sequence and full finite realization" would be timeless. §0.2 says "finite ribbon category" where the sum over simples needs a ribbon fusion category, and uses D both for the algebra `D_C` and for the second category.

## Questions for the author

- §2.2 asks for nondegeneracy of the degree-zero subcategory on `P⁺_(v−N)∩Q` under `gcd(v,N)=1` alone. I could derive it only by shifting the other parameter (CGY Corollary 3.2.2) to a value coprime to N. Is that the intended route? If so it should be named in §2.2, since §2.1 alone gives modularity of `O_(v,u)` only when `gcd(u,N)=1`.
- TypeAFusionReconstruction states its recognition theorems for level `k ≥ 2` and treats levels 0 and 1 separately. §§1.2 and 6.3 cite §§1.1–2.2 for all `u ≥ N`. Are the cases `u = N` and `u = N+1` meant to go through its level-0 and level-1 statements? I did not check that those cover the parameter transport.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 bases and closure | unit VOA; W with u=N | `O_(n,p)(sl_n)`: `P⁺_0={0}`, one simple; VOA §10.6 hypotheses listed match | consistent | none |
| 0.2 diagonal algebra | C=Vec; C pointed ℤ/3 | D_C=𝟙; FPdim D_C = 3 = FPdim C, local modules FPdim 9/9=1 | true; duplicated | R02, R03 |
| 1.1 affine category | (N,u,v)=(2,5,7) | k=−2+5/7; 4 simples; s=exp(7πi/10), s²=q=exp(7πi/5) | matches CGY Thm 3.1.2, (3.1) | C02 |
| 1.2 parameter transport | N=2,u=5: v=7 vs 17; N odd | θ_J = i vs −i, dim J = 1 both; N odd period Nu | false mod uN for even N | R01 |
| 2.1 W factors | CGY Thm 4.1.1, (4.5)–(4.9) | even N: sign (−1)^deg on dims and twists, ribbon only for odd N | matches | C01 |
| 2.2 free orbits | N=2: v=3; v=4 | v=3: J swaps 0↔ω₁, free; v=4: λ=ω₁ fixed | free iff gcd(v,N)=1 | question |
| 3.1 two-W gluing | Hom between induced objects | μ=J_v^i·0=(v−N)ω_i ∈ Q iff iv≡0 (N) iff i=0; Hom=ℂ iff (λ,ν)=(λ′,ν′); count \|P⁺_(u−N)\|·\|P⁺_(w−N)\| | true; source's gcd is a misprint | R02 |
| 3.2 level-rank | q_v on ℤ/MN; twist of summand i | q_v(a+MN)/q_v(a)=exp(−2πiva)=1; b(a,b)=exp(−2πivab/MN); θ(L(Nω_i))=exp(πivNi(M−i)/M)=q_v(Ni) | well defined, nondegenerate iff gcd(v,MN)=1, trivial twist | R02 |
| 4.1 lattice models | trivial group; rank bound | rank 0 lattice; Cor 1.10.2 needs rank > l(G), ≡ sign q mod 8 | matches IntegralLattices §5B | none |
| 4.2 cancellation | C=Vec | D_C=𝟙, extension is the same VOA, output D | consistent | none |
| 5.1 conformal flow | L=√(2m)ℤ, h=√(2m)/2 | c=1−6m; weight of e^(k√(2m)) is mk²−mk ∈ ℤ, ≥ −m/4; twist character (−1)^j; dual charge 2h−α | all formulas hold; self-dual iff 2h∈L | C01 |
| 5.2 base | (a,p,n)=(22,17,12) | 22 ≡ −12 (17), gcd(22,17)=1, 17>12 | hypotheses of 3.1 met | none |
| 6.1 signed sequence | (2,5,·,17); (3,7,·,19); (4,9,·,29) | t=3, n=(12,10,2,3); t=5, last (3,4); t=6, last (4,5); 2n₁+n₂≡0; unsigned t=14 gives 2+10=12 | README's sequence correct; source's is not | R01 (choice of p) |
| 6.2 induction (headline) | step i with (a_i,p,a_(i+1)), N=n_(i+1) | a_i≡(−1)^(t+i)u≠0, a_i≥n_(i+1), a_i≡−a_(i+1); final a_t=u exactly | route sound up to the last transport | R01 |
| 6.3 recognition consumer | level k=u−N ∈ {0,1} | TypeAFusionReconstruction §2.1 treats k=0,1 separately | not checked further | question |
| `signed_endpoint_residues` | p=0, p=1, p=17 | −(tu)=N; tu+u=u−N | true for all p | C03 |
| `signed_adjacent_pair_sums` | closed by `push_cast; ring` | s·u·(i−(i+1)−(i+1)+(i+2))=0 | true for all p | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | VertexOperatorAlgebrasAndTensorCategories §§10.4, 0.3c, 10.5, 10.6 | yes (this pull request) | yes | read in full |
| 0.1 | AffineLieAlgebras §A6.6 | yes (this pull request) | yes | rationality, C₂, labels |
| 0.2 | PivotalSpherical §§6.2, 6.4, 10.1, 11.1 | yes (main) | yes | §6.5 owns the algebra and is not cited (R03) |
| 0.2 | FiniteTensorAndExactModuleCategories §§0.1–0.5, 2.1–2.2 | yes (main) | yes | Deligne product, FP theory |
| 0.2 | FullCentresAndModularInvariants §1.2 | yes (open, new roadmap) | yes | owns commutativity (R03) |
| 0.2 | BraidedFusionAndModularData §§0.2, 1.2 | yes (main) | yes | factorizability |
| 1.1 | AffineLieAlgebras §A6.2 | yes (main) | yes | vacuum algebra |
| 1.1 | VertexOperatorAlgebrasAndTensorCategories §§0.3a, 1.1, 1.2b, 3.0, 8.1, 9.2a, 9.2b | yes | yes | headings and opening statements read |
| 1.1 | QuantumGroupModularData §§1.1, 1.2, 3.1 | yes (main) | yes | twist `s^(L(λ,λ+2ρ))` |
| 1.2 | QuantumGroupModularData §§1.2, 1.3, 2.2, 4.1 | yes (main) | yes | |
| 1.2 | TypeAFusionReconstruction §§1.1, 1.2, 2.1, 2.2 | yes (open, new roadmap) | yes, with period 2Nu for even N | contradicts §1.2's modulus (R01) |
| 2.1 | AffineLieAlgebras §A6.6 | yes | yes | |
| 2.1 | VertexOperatorAlgebrasAndTensorCategories §§6.3a, 10.1, 10.2, 10.3 | yes | yes | |
| 3.1 | VertexOperatorAlgebrasAndTensorCategories §§10.5, 10.6 | yes | yes | local modules themselves uncited (R02) |
| 3.2 | TypeAFusionReconstruction §§1.1, 1.2, 2.1, 2.2 | yes | yes | |
| 3.2 | ConcreteFusionCategories §§2.1, 2.2 | yes (main) | yes | quadratic forms, ribbon data |
| 4.1 | IntegralLattices §§1G, 1H, 5B | yes (main) | yes | §5B gives Theorem 1.10.1 and Corollary 1.10.2 |
| 4.1 | VertexOperatorAlgebrasAndTensorCategories §§0.3c, 6.3a, 10.2, 10.3 | yes | yes | |
| 4.1 | ConcreteFusionCategories §§2.1, 2.2 | yes | yes | |
| 4.2 | VertexOperatorAlgebrasAndTensorCategories §§10.5, 10.6 | yes | yes | |
| 5.1 | VertexOperatorAlgebrasAndTensorCategories §§0.2a, 10.4, 0.3c, 1.1, 1.2b, 6.3a, 10.2 | yes | yes | |
| 6.3 | TypeAFusionReconstruction §§1.1, 1.2, 2.1, 2.2 | yes | yes for k ≥ 2 | question on k = 0, 1 |

- Source locators checked against the text: 9 in the primary source (Theorems 3.1.1, 3.1.2, 3.3.1, 4.1.1, 4.2.1, 4.3.2, Corollary 2.5.3, Proposition 3.2.1, the closing discussion), 3 in Laber–Mason (Proposition 4.1, Theorems 4.11, 4.12), Arakawa's Main Theorem, Ostrik–Sun Remark 5.3.
- Library declarations opened at the pin: `TauCeti.IntegralLattice.DiscriminantGroup` (`LinearAlgebra/IntegralLattice/Discriminant/Group.lean`), `discriminantQuadraticModule` (`Discriminant/Quadratic.lean`), Mathlib `Nat.forall_exists_prime_gt_and_eq_mod` (`NumberTheory/LSeries/PrimesInAP.lean`); no local-module file in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 22 rows above, in 10 roadmaps (8 on main or in this pull request, 2 open new roadmaps).
- Dependency check: `depcheck: 39 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line. The two open suppliers add new roadmap folders and are named in the description's dependency block.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else. Both elaborated types compared with §6.1; no section variables are in play.
- Downstream use: realization theorem (§6.2; Summary), 5 clauses: moderately rational VOA → VertexOperatorAlgebrasAndTensorCategories §10.4; braided tensor structure on its ordinary modules → §0.1 with §§10.5–10.6; `O_(u,v)(sl_N)` → §1.1; equivalence for the prime p → §§5.2, 6.1, 6.2; transport from p to v → §1.2 (fails for even N: R01).
- Downstream use: recognition consumer (§6.3), 2 clauses: recognition hypotheses → TypeAFusionReconstruction §§1.1–2.2; realization → §6.2.
- Overlap check: read TypeAFusionReconstruction, TensorGroupActionsAndEquivariantization, BraidedFusionAndModularData, VertexOperatorAlgebrasAndTensorCategories, FullCentresAndModularInvariants; local modules: TensorGroupActionsAndEquivariantization §0.3 (R02); the canonical diagonal algebra: PivotalSpherical §6.5 and FullCentresAndModularInvariants §1.2 (R03); finite extensions: VertexOperatorAlgebrasAndTensorCategories §§10.5–10.6, cited. Ownership against open pull requests was checked for the two named suppliers and by a search of the open heads for local modules and étale algebras.

Source independence: 14 passages compared with 4 sources (primary source, Laber–Mason, Arakawa, Ostrik–Sun), none shared; largest share the primary source, 9 of 16 locators; contents compared with it (its §§2–4 against Layers 0–6): independent, the README places level-rank after the W-factors and has layers of its own for extensions, lattices and conformal flow.

Research link: the headline is Theorem 4.3.2 of Creutzig–Gannon–Yang (preprint, 2026), reconstruction of type-A modular categories by VOAs; it rests on Arakawa (2015) for W-algebra rationality, Creutzig–Kanade–McRae (2022, 2024) and Huang–Kirillov–Lepowsky (2015) for extensions, Ostrik–Sun (2014) for level-rank duality. Rests on the README's references and the primary source's introduction.

## Not verifiable

- Nikulin, Theorem 1.10.1 and Corollary 1.10.2: no legal copy found (the journal's landing page offers no file); checked only against the restatement in IntegralLattices §5B.
- Creutzig–Kanade–McRae (both papers), Huang–Kirillov–Lepowsky Theorems 3.2/3.4, Arakawa–van Ekeren and Arakawa's Duke paper are in the References without a locator at a target of this folder; they were not opened.
- The author's description reports text and static checks run on the author's side; they cannot be reproduced here.

## Source issues

- **Error** in Creutzig–Gannon–Yang arXiv:2611.41450v2 at §4.3, p. 17: the source says the categories for v and v+ℓNu are braided equivalent for every integer ℓ, citing a "Proposition 2.5.3"; it should be: for odd N, and for even N only when ℓ is even (Corollary 2.5.3(ii) has period 2Nu; N=2, u=5 separates v=7 from v=17); affects the proof.
- **Error** in Creutzig–Gannon–Yang arXiv:2611.41450v2 at §4.3, pp. 17–18: the source says t is u⁻¹N mod p, the ranks have signs (−1)^(t+i) for i up to t, and the t-th category has numerator u; it should be t ≡ −u⁻¹N, signs (−1)^(t+i+1), and i up to t+1, since otherwise the last numerator is p−u; affects the proof.
- **Misprint** in Creutzig–Gannon–Yang arXiv:2611.41450v2 at the proof of Theorem 4.2.1, p. 17: the source says the Hom space is one-dimensional when two greatest common divisors of weight labels agree; it should be when the label pairs are equal; affects nothing.
- **Misprint** in Laber–Mason arXiv:1308.0557v1 at §4.2, before Theorem 4.12: the source says the shifted conformal vector is ω minus the translate of h; it should be plus, as in Proposition 4.1; affects nothing.

## For the human reviewers

- Scope: the headline theorem's only source is arXiv:2611.41450v2, a preprint dated 9 December 2026 and not refereed; the README corrects two of its statements (§§3.1, 6.1) and this review found a third error (R01).
- Not tested: Nikulin's paper could not be read; §4.1's existence claim was compared with IntegralLattices §5B only.
