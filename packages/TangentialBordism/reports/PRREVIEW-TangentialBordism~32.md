# Review of TangentialBordism (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `66d1f26`. The five citations of LieHighestWeight Layer 8 that now point to §8.5 (§§8.4–8.5 in 9.1's *Needs:*) each land on a section that states what 9.1 and 9.2 use, checked against that roadmap's new sections, StringOrientation S1.5, the other suppliers on 9.1's and 9.2's *Needs:* lines and the pinned declarations on 9.2's, so there is no finding. Accepted with two small corrections and one format note, none blocking: the LieHighestWeight supplier-contract row still names only §8.4's title, and, in untouched text, the `Suggested.lean` docstring says the compact Albert algebra is not at the pins though the pin has `TauCeti.CompactAlbertAlgebra`, and three backticked names resolve nowhere. Nothing is left for a human to decide.

## C01 — The LieHighestWeight row of the supplier contracts names only §8.4's title, yet most of what it consumes is in §8.5

The row (line 3483) still reads "Layer 8 compact real algebra suppliers". This pull request makes that the title of LieHighestWeight §8.4. A reader who follows the row finds the division octonions there, but not the rest of what the row lists:

- the compact Albert algebra and its positive trace form;
- its Peirce decomposition;
- primitive = trace-one idempotents;
- the derivation complexification and the negative-definite Killing form.

All of these are in §8.5 ("The formally real Albert supplier"), where the re-pointed *Needs:* lines of 9.1 (line 2360) and 9.2 (line 2490) now send the reader. Writing "LieHighestWeight §§8.4–8.5 (the compact real algebra suppliers and the formally real Albert supplier)" in the first column would make the row agree with those lines.

## C02 — Untouched text: `Suggested.lean` says the compact Albert algebra is not at the pins, but the pinned Tau Ceti has it, so 9.2's frame theorem can be stated

The module docstring's last bullet says no Cayley-plane theorem (B3.6–B3.9) is stated because "the compact Albert algebra is not at the pins". As a result the acceptance test leaves out a headline it could state.

The pinned Tau Ceti has `TauCeti.CompactAlbertAlgebra` (`TauCeti/Algebra/AlbertAlgebra/Compact.lean`). It is the algebra of Hermitian 3×3 matrices over `CayleyDickson ℍ[R]`, which is `TauCeti.DivisionOctonionReal` when R = ℝ. It comes with the Jordan product (under `Invertible (2 : R)`), `trace` and the diagonal frame `diagIdempotent`. `TauCeti/Analysis/AlbertAlgebra/Compact.lean` adds the 27-coordinate inner-product topology. Against these, 9.2's transitivity of F₄ on ordered Jordan frames elaborates at the pins, with `sorry` its only warning:

```lean
import TauCeti.Algebra.AlbertAlgebra.Compact
open TauCeti
noncomputable instance : Invertible (2 : ℝ) := invertibleOfNonzero two_ne_zero
def IsJordanFrame (E : Fin 3 → CompactAlbertAlgebra ℝ) : Prop :=
  (∀ i, E i * E i = E i ∧ CompactAlbertAlgebra.trace (E i) = 1) ∧
  (∀ i j, i ≠ j → E i * E j = 0) ∧ ∑ i, E i = 1
theorem frames (E E' : Fin 3 → CompactAlbertAlgebra ℝ)
    (hE : IsJordanFrame E) (hE' : IsJordanFrame E') :
    ∃ φ : CompactAlbertAlgebra ℝ ≃ₗ[ℝ] CompactAlbertAlgebra ℝ,
      (∀ a b, φ (a * b) = φ a * φ b) ∧ ∀ i, φ (E i) = E' i := sorry
```

A separate pull request could state this theorem and give, for each remaining Cayley-plane theorem, the carrier the pins actually lack.

## N01 — Untouched text: three backticked names in Layer 9 and in the LieHighestWeight supplier row resolve nowhere

The names are:

- `compactAlbertAlgebra` (lines 2316, 2365 and 3483);
- `compactAlbertDerivation_complexification` and `compactAlbertDerivation_killing_negDef` (lines 2377–2378 and 3483).

None is declared in any `Suggested.lean`, on main or at this head, or at the pins. LieHighestWeight §8.5 calls the carrier J. Naming the pinned `TauCeti.CompactAlbertAlgebra ℝ` for the first, and describing the other two in prose as §8.5's derivation base change and negative-definite Killing form, would give the reader something they can find.

## Verified sound

The previous review of this folder raised no findings, and nothing has changed since the head it read.

### Adversarial table

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 9.1 chart transition (x,y)↦(x⁻¹,yx⁻¹) | (0,0); (1,0); (i,j) | (0,0): diag(1,0,0), trace 1. (1,0): P=[[1,1,0],[1,1,0],0]/2, P²=P. (i,j): chart1 (−i,k); order x⁻¹y gives (−i,−k). | pass |
| 9.1 and S1.5: trace-one idempotents bounded (§8.5's positive trace form) | compact vs split carrier | Compact: ‖A‖²=T(A∘A)=T(A)=1 (pinned `norm_sq_eq_trace_of_isIdempotentElem`). Split: x with N(x)=0 gives idempotents A_t, trace 1, unbounded in t. | pass |
| §8.5 primitive = trace-one; complete primitive frames have three members (cited at line 2444) | E₀; E₀+E₁; 1 | Traces 1, 2, 3. E₀+E₁ splits orthogonally, so is not primitive. Primitive traces sum to T(1)=3: three members. Baez p.32: rank = trace. | pass |
| §8.5 trace(L_A)=9·trace(A) | A=1; A=E₀ | L₁=id on 27 dimensions: 27=9·3. L_{E₀}: Peirce dimensions 1, 16, 10, eigenvalues 1, ½, 0: 1+8=9. | pass |
| §8.5 derivations [L_A,L_B] (cited at line 2490) | A=E₀₀, B=E₀₁+E₁₀ | B∘A=B/2, A∘(B/2)=B/4, so D(A)=B/4−B/2=−B/4≠0; the zero map is excluded. | pass |
| 9.2 tangent witness 4[L_x,L_E](E)=x | x∈J_{1/2}(E) | x∘E=x/2, E∘(x/2)=x/4; [L_x,L_E](E)=x/2−x/4=x/4; times 4 gives x. | pass |
| 9.2 Clifford relation on 𝕆² | (t,a) applied twice; (1,0) and (0,1) | First entry t²x+a(āx)=(t²+N(a))x by left alternativity. (1,0)∘(0,1): (y,−x); reversed: (−y,x); they anticommute. | pass |
| 9.2 ordered-frame transitivity (the changed line 2444 is inside it) | X with t²+N(a)=1; X=[[1,1],[1,−1]]; frame swap | X²=(t²+N(a))(1−E₀). For [[1,1],[1,−1]]: square ¼(3(1−E₀)+2X)≠½(1−E₀+X). Rotation by π in (t, Re a): det +1, swaps t=±1. | pass |
| 9.2 dimension counts | Spin(9), OP², frames | C(9,2)=36; 52−36=16; frame orbit 16+8=24; stabilizer 52−24=28=dim Spin(8). | pass |
| C01: contract row, line 3483 | row's objects vs §8.4 and §8.5 | §8.4 has octonions and two-generator associativity. §8.5 has the Albert algebra, trace form, Peirce, primitive = trace-one, complexification, Killing form. Row names §8.4's title. | C01 |
| C02: docstring "compact Albert algebra not at the pins" | pinned Tau Ceti | `TauCeti.CompactAlbertAlgebra` with Mul under `Invertible (2 : R)`, `trace`, `diagIdempotent`; the frame theorem of C02 elaborates with one `sorry`. | C02 |
| N01: three backticked names | case-insensitive search: roadmaps (main, head), pinned Tau Ceti | Found only in this README. LieHighestWeight writes J. The pin has `CompactAlbertAlgebra` and no derivation names. | N01 |
| `exists_contMDiff_homotopicRel` | C=M; S¹ with D={\|p−q\|<1} | C=M: g=f with the constant homotopy. g=−z has \|g(z)−z\|=2∉D, so it is excluded. | pass |
| `isNullSet_image_criticalPoints_halfSpace` | t² on [0,∞); (t,s)↦s on [0,∞)×ℝ | t²: critical at 0, image {0}, null. Projection: derivative (0 1) is onto everywhere, no critical point, image ℝ. | pass |
| `orientedThreeManifold_parallelization` | ℝ³; RP²×ℝ | det(e₁,e₂,e₃)=1 and det(−e₁,e₂,e₃)=−1. RP²×ℝ has no oriented atlas, so it is excluded. | pass |
| `closedOrientedManifold_isOrientedBoundary` (1≤n≤3) | n=0; n=4 | +pt has signed count 1≠0; CP² has signature 1≠0; the range excludes both. | pass |
| `closedManifold_isBoundary` (n=1,3) | n=2 | RP²: χ=1 odd, so w₂[RP²]≠0; n=2 is rightly excluded. | pass |
| `exists_mapFundamentalClass_eq` (n≤6) | n=0 | k∈H₀(pt;ℤ)=ℤ is realized by \|k\| points with the sign of k. | pass |
| `exists_pos_forall_mapFundamentalClass_eq_nsmul` | N=0 | 0•z=0=f_*[∅] would make it vacuous; 0<N is in the statement. | pass |
| `exists_not_mapFundamentalClass_eq_seven` | L×L, L=S⁷/C₃ | P¹β(v₁v₂)=u₁³v₂−v₁u₂³≠0 in H⁷(;F₃). On closed oriented M⁷, P¹βy=β(v₁y) pairs to 0 with the integral class [M]. | pass |
| `exists_modTwoFundamentalClass_map_eq` | RP² | H₂(RP²;F₂)=F₂ is realized by the identity, while H₂(RP²;ℤ)=0. | pass |
| `exists_relFundamentalClass_map_eq` (1≤n≤6) | ([0,1],{0,1}); 2μ | H₁=ℤ is realized by the identity, local image ±1; 2μ spans 2ℤ≠⊤ and is excluded. | pass |
| `exists_pos_forall_relFundamentalClass_map_eq_nsmul` | N=0 | As in the absolute case: 0<N is needed and present. | pass |
| `exists_modTwoRelFundamentalClass_map_eq` | Möbius band B | H₁(∂B)→H₁(B) is multiplication by 2: H₂(B,∂B;ℤ)=0 but H₂(B,∂B;F₂)=F₂, realized by the identity. | pass |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.1 | StringOrientation S1.5 (this head) | `StringOrientation/README.md` §1.5 | yes: OP² as trace-one idempotents of J₃(𝕆), F₄, Spin(9) isotropy, cells S⁸∪e¹⁶, H*(OP²;ℤ)=ℤ[u]/(u³) | S1.5 takes J₃(𝕆) from LieHighestWeight's two supplier sections by title |
| 9.1 | LieHighestWeight §§8.4–8.5 (this head) | `RepresentationTheory/LieHighestWeight/README.md` §8.4, §8.5 | yes: §8.4 division octonions and two-generator associativity; §8.5 compact Albert algebra, fixed 27-coordinate topology | the changed citation |
| 9.1 | AlgebraicTopology Layers 4 and 6 (main) | yes | yes: cellular homology, cup products | unchanged |
| 9.2 | B3.6 | 9.1 | yes: charts, embedded 16-dimensional submanifold | own section |
| 9.2 | StringOrientation S1.5 (this head) | yes | yes: compact connected F₄ of dimension 52, smooth transitive action, Spin(9) isotropy at diag(1,0,0) acting by the real spin representation | |
| 9.2 | SmoothBundlesConnections B1.4 (main) | `### B1.4 Slices, quotients and homogeneous spaces` | yes: free proper quotient theorem, homogeneous spaces | |
| 9.2 | LieGroups Layers 2 and 4 (main) | yes | yes: closed-subgroup theorem; integration equivalence for simply connected groups | |
| 9.2 | LieHighestWeight §8.5 (this head) | yes | yes: commutator derivations, primitive = trace-one, frames of three, complexification to split F₄, negative Killing form | the changed citation; octonion identities come through B3.6 and the pinned alternative laws |
| 9.2 | SpinRepresentations Layer 7 (main) | yes | yes: the Cliff(p,q) table | |
| Supplier contracts, StringOrientation row | LieHighestWeight §8.5 (this head) | yes | yes: the compact Albert algebra whose trace-one idempotents form OP² | the changed citation |

- **Record.** The merge base and this head have the same 10 layers, with no heading removed, added or retitled. The diff re-points five citations and removes no item.
- **Locators read.** Baez §3.4 (printed p. 30; baezOctonions lines 1297–1536) and §4.2 (p. 39; lines 1768–1810) support 9.1's idempotent and projective geometry. Baez pp. 31–32 (lines 1414–1420), trace = (1/9)·tr(L_a) and rank = trace, supports the §8.5 statements cited at line 2444.
- **Library at the pins.** Opened `TauCeti.CompactAlbertAlgebra`, its `trace`, `diagIdempotent` and its Mul instance (`TauCeti/Algebra/AlbertAlgebra/Compact.lean`), and `norm_sq_eq_trace_of_isIdempotentElem` (`TauCeti/Analysis/AlbertAlgebra/Compact.lean`). All ten Tau Ceti names on 9.2's *Needs:* line, and Mathlib's `exteriorPower.finrank_eq`, resolve. `CliffordAlgebra.spinToSpecialOrthogonal_surjective_of_posDef` assumes exactly `Q.PosDef`.
- **Citations.** 10 cross-roadmap citations of the changed sections resolved (table above). The untouched layer citations at lines 2377, 2575, 3105 and 3112 still reach §8.5. Line 3112's "Layer 8 leaves this theorem to this roadmap's B3" matches §8.5's pointer to §§9.1–9.2, whose anchors exist.
- **Automatic checks and build.** The worker's checks passed. My rerun of the gate is clean apart from the out-of-folder check (set aside below). Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean` exits 0 with twelve `declaration uses sorry` warnings (lines 88, 111, 127, 156, 174, 192, 207, 223, 242, 268, 290, 316) and nothing else.
- **Padding probe.** On a copy of the file, all twelve `sorry`s were replaced by `first | rfl | trivial | infer_instance | simp | aesop`. All twelve fail, eleven with unsolved goals and the half-space Sard theorem because aesop made no progress. The file is untouched by the diff and has no section `variable`s.
- **Overlaps.** #2772 and #5417 also change this folder; both merge cleanly and the description's merge-order block lists them. #5317 keeps LieHighestWeight Layer 8 unsectioned, and the description says whichever merges second rebases. No id this README cites is dropped by an open head.

Downstream use: 9.2's transitivity of F₄ on ordered Jordan frames, 5 clauses: carrier J → LieHighestWeight §8.5 (pinned `TauCeti.CompactAlbertAlgebra ℝ`); trace-one, orthogonal, summing to 1 → §8.5; F₄=Aut(J) acting transitively on OP² → StringOrientation S1.5; isotropy = native Spin(9) → 9.2's Peirce Clifford comparison and S1.5; SO(9) transitive on S⁸ → pinned `CliffordAlgebra.spinToSpecialOrthogonal_surjective_of_posDef` with `TauCeti.posDef_realCliffordForm_zero`.

Overlap check: read HomotopySpheres, StringOrientation, CharacteristicClasses. OP², F₄ and its Spin(9) isotropy are StringOrientation S1.5's, consumed here. Pontryagin and Stiefel–Whitney classes are CharacteristicClasses' (C3, C7), consumed here. HomotopySpheres consumes this roadmap (B1.1–B1.2, B3.2, B5.2, B5.5) and is not cited by it. The compact Albert algebra is LieHighestWeight §§8.4–8.5's target, and its carrier is at the pin. The change moves no ownership. Ownership against the open new-roadmap pull requests was not reopened, since the change states no new object.

Source independence: changed passages only; 6 passages compared (the five re-pointed lines and 9.1's sentence on Baez) with 1 source (Baez), none shared. Largest share is milnorStasheff, about 10 of roughly 50 locators by an approximate count. Contents not compared: the diff adds, removes and reorders no layer.

Research link: The roadmap's headlines are Thom's realization and unoriented-ring theorems (Thom 1954), Wall's oriented calculation (Wall 1960), the Atiyah–Bott–Shapiro orientation (1964) and the Spin-to-KO kernel that Rosenberg–Stolz use for positive scalar curvature (README summary and References).

## Not verifiable

- Nothing in the changed passages. The other thirteen targets of the seeded sample lie in untouched text the change does not affect, so they were not reopened. The README flags no locator as unverified.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the reviewed roadmap's folder (so that edits to other roadmaps cannot pass unseen), rerun without this pull request's list of the folders it owns, reported its 86 other changed READMEs as changes outside the folder. Each of them is a folder this pull request owns, with a review of its own, and the run that knew the list passed.

## Source issues

- none

## For the human reviewers

- none
