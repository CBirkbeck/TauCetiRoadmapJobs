# DESIGN-RepresentationTheoryOfGroupsAndAlgebrasDictionary: report

## What the design covers

`design/README.md` is a seven-layer dictionary carrying all 28 filed definitions, each a numbered
section with its own *Needs:* line, its basic facts and its Checks, plus the prerequisite sections
the filed "No gaps" rule forces. `design/plan.json` has the same 48 targets (validator: 0 problems).

- **Layer 1** (§§1.1–1.7): Schur elements of split symmetric algebras; the generic Iwahori–Hecke
  algebra of a finite Coxeter group (Tau Ceti's `CoxeterMatrix.HeckeAlgebra M (v − v⁻¹)`) with its
  trace and the Tits deformation (cited); generic degree; `a`-invariant; truncated induction;
  families; dual families.
- **Layer 2** (§§2.1–2.6): dual finite reductive group; rational Lusztig series and unipotent
  characters (also of disconnected groups); Jordan decomposition as a datum with equivariance
  predicates; associated cocharacters and `U(λ, i)`; Springer isomorphisms and Kawanaka data;
  generalized Gelfand–Graev characters.
- **Layer 3** (§§3.1–3.7): character triples; `≥`, `≥_c` with the bijections `σ_J`; `≥_b`;
  `Irr_{ℓ′}`; the inductive McKay condition; iAM-bijections (general form); the strong inductive
  Alperin–McKay condition (filed form).
- **Layer 4** (§§4.1–4.2): roots and coroots of complex reflections; rational Cherednik algebras for
  every finite linear group, the homogenized family and the exchanged convention.
- **Layer 5** (§§5.1–5.12): trace space and potentials; cyclic derivative; Jacobian algebra;
  right-equivalence; trivial and reduced quivers with potential; reduced part; mutation;
  nondegeneracy; rigidity; Hessian corank; corank of a potential.
- **Layer 6** (§§6.1–6.5): the three sheaf-theoretic contexts on schemes; sheaves on stacks and
  prestacks; singular support; parabolic induction on adjoint quotients; convolution and strong
  actions.
- **Layer 7** (§§7.1–7.9): spherical Hecke category and Hecke functors; constant term and Eisenstein
  functors; cuspidality; global nilpotent cone and `Shv_Nilp(Bun_G)`; `LS^restr`; spectral action
  data; Whittaker coefficients; IndCoh with singular support; tempered part.

**End goal.** The filed "Why it matters for the library" is a census count and names no end goal,
and no consumer or supplier statement gives one; the Summary therefore names none and describes the
dictionary and its headline facts.

The README does not declare any Lean name of its own: proposed names are in prose (plan.json
carries them as `name`). No `Suggested.lean` is produced at this stage (not a deliverable of this
lane); the triage's assessment of what is statable at the pins stands, strengthened by two library
finds below.

**Library finds the triage missed.** The pinned Tau Ceti has the Iwahori–Hecke algebra of every
Coxeter matrix (`CoxeterMatrix.HeckeAlgebra`, `TauCeti/GroupTheory/Coxeter/Hecke/Basic.lean:107`,
with the basis `CoxeterMatrix.HeckeAlgebra.basisTw`, `Basis.lean:126`) and the Poincaré polynomial
(`TauCeti.poincarePolynomial`, `Poincare.lean:83`); Layer 1 is built on them rather than on type A
only. It also has the completion of an `ℕ`-graded algebra (`TauCeti.gradedCompletion`,
`TauCeti/RingTheory/GradedAlgebra/Completion.lean:70`) and the path-length grading
(`TauCeti.PathAlgebra.grade`, `TauCeti/RepresentationTheory/Quiver/PathAlgebra/Grading.lean:480`,
with its `GradedAlgebra` instance at line 676), so the completed path algebra is
`gradedCompletion (PathAlgebra.grade k Q)` with no new carrier.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Schur element | `ℚ[S₃]`, `τ(g) = δ_{g,1}`; `M_n(K)` with trace and `n⁻¹`·trace | `6, 6, 3` (= `6/dim`); `s = 1` and `s = n` | holds; rescaling rule `s ↦ c⁻¹ s` confirmed | rescaling API and matrix non-example added |
| 1.2 trace on `H` | `A₁`; `S₃` | `τ(T_s) = 0`, `τ(T_s²) = τ((v−v⁻¹)T_s + 1) = 1`; Schur elements `1 + v²`, `1 + v⁻²` | holds; normalized and unnormalized bases give the same `τ` | Tits deformation marked cited (Lus03 §§20.1–20.3 under P1–P15, which §15 proves for `L = ℓ`) |
| 1.3 generic degree | trivial, sign, `S₃`, `B₂` | `D_1 = 1`; `D_sgn = P(t)/P(t⁻¹) = t^N`; `S₃`: `s_r = t⁻¹ + 1 + t`, `D_r = t + t²`, `D_r(1) = 2`; `1 + 2(t+t²) + t³ = P_{S₃}`; `B₂`: `1 + 2·t(t+1)²/2 + 2·t(t²+1)/2 + t⁴ = (1+t)(1+t+t²+t³)` | filed Checks 1–3 hold | general Coxeter form; inverted-quotient non-example (`t^{−N}`, `1/dim E`) |
| 1.4 `a`-invariant | `A₁`, `S₃`, `B₂` | `a = 0, 1` (A₁); `0, 1, 3` (S₃); `0, 1, 1, 1, 4` (B₂); `deg D_r = 2 ≠ a = 1` for `S₃` | holds; `ord_v D_E = 2a` even by Lus03 Cor. 20.7 | `a = 0 ⇔ E = 1` proved from Prop. 20.6 (a); `a ≤ N` cited (Prop. 13.8) |
| 1.5 truncated induction | `B₂`, `J = {s}` | `Ind(sgn_s) = sgn ⊕ ρ ⊕ ε` (dims `1+2+1 = 4`), `a = 4, 1, 1`, `j = ρ + ε` | holds | non-example (`sgn` kept by full induction) |
| 1.6 families | `W = 1`, `A₁`, `S₃`, `B₂` | B₂: `j(sgn_s) = ρ + ε`, `j(sgn_t) = ρ + ε″`, `j(1_J) = 1`; classes `{1}`, `{sgn}`, `{ρ, ε′, ε″}`; full induction: `Ind(1_s) ∋ 1, ρ` merges all five | filed Checks hold; `{1}`,`{sgn}` proved from §1.4 | general Coxeter form; σ-stable families; "constant `a` on families" not claimed (needs a theorem: the sign clause relates `a(E⊗sgn)`, not `a(E)`) |
| 1.7 dual family | `{1}`, `S_n`, `B₂` | `ρ ⊗ sgn ≅ ρ`, `ε′ ⊗ sgn = ε″`; `a(ρ) = 1 ≠ N − 1 = 3` | holds | non-example `a ↦ N − a` |
| 2.1 dual group | `GL_n`, `SL₂/PGL₂`, `𝔾_m` | `δ = id`; `|SL₂(q)| = |PGL₂(q)| = q(q²−1)`; `q − 1` elements | holds | `ε_G = ε_{G*}` argued; `|G^F| = |G*^{F*}|` dropped as API (no source read for it) |
| 2.2 Lusztig series | torus, `GL₂(q)`, `N_{PGL₂}(T)`, `SL₂(q)`, `q` odd | `R_{T₁}(1) = 1 + St`, `R_{T_s}(1)(1) = −(q−1) = 1 − St(1)`; `|Uch(N^F)| = 2`; `diag(1,−1)` meets `PGL₂(q)` in 2 classes | holds | disconnected and split/nonsplit Checks added |
| 2.3 Jordan decomposition | `s = 1` for `GL_n`; torus; `SL₂(q)`, `s = diag(1,−1)` | index `(q²−1)/(2(q−1)) = (q+1)/2`, two characters (Gec17 Example) | filed Check 1 false as worded for `G ≠ G*` (see Doubts) | Check 1 reworded to `(G, F)` identified with its dual |
| 2.4 associated cocharacter | `e = 0`, regular `e`, `GL₂` | `λ = 1`; `2ρ^∨` even; `diag(t², 1) ∉ SL₂` | holds (good `p`) | `GL₂` non-example |
| 2.5 Kawanaka datum | `GL_n`; `PGL₂`, `p = 2` | `u ↦ u − 1`, trace form; no Springer isomorphism (cited) | holds | — |
| 2.6 GGGR | `e = 0`, even `e`, regular `e` | `Γ_0` regular; `ζ = η`; `ζ(1)² = [U(λ,−1)^F : U(λ,−2)^F] = q^{dim 𝔤(λ,−1)}` gives `ζ(1) = q^{dim/2}` | filed Checks 1–4 hold | degree formula made explicit |
| 3.1 character triple | `χ` extendible; `(Q₈, Z, χ)` | trivial factor set; nonzero class (IR §7.5 Check) | holds | factor-set convention (Ruh22 vs Tau Ceti) recorded |
| 3.2 `≥`, `≥_c` | `(C₂,C₂,1)` vs `(C₂,C₂,sgn)` | factor sets trivial; scalars `1 ≠ −1` | `≥` without `≥_c` | non-example added |
| 3.3 `≥_b` | `ℓ ∤ |A|`; `(S₃,S₃,1)` vs `(S₃,S₃,sgn)`, `ℓ = 5` | `C_A(1) = A ⇒ H = A`; defect-zero blocks force `χ′ = χ`; `C_{S₃}(S₃) = 1` | `≥_b` strictly finer | Check added |
| 3.4 `Irr_{ℓ′}` | `ℓ`-group; `ℓ′`-group; `A₅`, `ℓ = 2` | degrees `1,3,3,5` in `B₀`, `4` defect zero | holds; `h = ν(χ(1)) − (a−d) ≥ 0` forces `d = a` | — |
| 3.5 inductive McKay | `X` with normal Sylow; `A₅`, `ℓ = 2, 5`; `SL₂(5)`, `ℓ = 5` | `4 = 4`; `4 = |Irr(D₁₀)|` (degrees `1,1,2,2`); `SL₂(5)`: 8 = 8, 4 nontrivial on centre on each side (`N_X(S)` of order 20) | holds; `C_{X⋊Γ_χ}(X) ≤ N ⋊ Γ_χ` proved | — |
| 3.6 iAM-bijection | `A₅`, `ℓ = 2`; central `D` | `4 = 4`; `N_G(D) = G` | holds; central case excluded by hypothesis | general form added |
| 3.7 strong iAM | `A₅`; `Z(H) = 1` | `Z ⊆ Z(H) ≤ M`; `Γ_χ` acts on `H/Z` | filed Checks hold | general finite `H` beside quasisimple |
| 4.1 roots/coroots | `ℤ/2`, `ℤ/3` on `ℂ`, real reflection | `s(y) = y − ½·2·1·2y = −y`; `λ_s = ζ⁻¹, ζ`; pairing `2` | holds; filed "⟨α_s, α_s^∨⟩ = 2" meaningful for complex reflections (EM10 §2.5) | normalization non-example (pairing 1 halves `c`) |
| 4.2 `H_{t,c}` | `ℤ/2`; `S₂`; `S₃`; `ℤ/2` on `ℂ²` by `−1` | `[y,x] = t − 2cs`; `[y₁,x₁] = t − cs`, `[y₁,x₂] = cs`; `[y_i,x_j] = c s_{ij}`; `S = ∅` gives Weyl ⋊ W; `y ↦ λy` maps `H_{λt,λc}` to `H_{t,c}` | holds | general finite linear `W`; exchanged convention = `H(W, 𝔥*)` proved |
| 5.1 trace space | one loop; `xy`; 2-cycle | `Tr(k[[x]]) = k[[x]]`; `xy − yx ∈ {U,U}`; `p = [e_i, p]` for non-cyclic `p` | holds | degreewise criterion (BW25 Rem. 2.8) |
| 5.2 cyclic derivative | `x²y`; `xy − yx`; 3-cycle `abc` | `xy + yx`, `x²`; `0`; `bc, ca, ab` | holds with labelling `c:1→2, b:2→3, a:3→1` (Conventions 4) | left-derivative non-example |
| 5.3 Jacobian algebra | no arrows; `x^{n+1}`; `xyz − xzy`; `x² − x³` | `R`; `k[[x]]/(xⁿ)` iff `char ∤ n+1`; commutators; `k[x]/(x(2−3x)) ≅ k×k` vs `P = k` | filed Check 2 needs `char ∤ n+1` (filed: char 0, kept) | completion non-example |
| 5.4 right-equivalence | `x² ∼ x² + x³` | `φ(x)² = x²(1+x)`; char 2: `P(x²) = k[[x]]`, `P(x²+x³) = k[[x]]/(x²)` | holds in char ≠ 2, fails in char 2 | char-2 non-example |
| 5.5 trivial | `ab`; arrowless; loop `x²` | `∂_a = b`, `∂_b = a`; `∂_x(x²) = 2x` | holds (char ≠ 2 for the loop) | — |
| 5.6 reduced | `abc`, `ab`, `abab`; loop `W = x`, `φ(x) = x + x²` | `φ(W)^{(2)} = x²` | filed invariance Check false if `W` has a degree-one term | `W^{(1)} = 0` made explicit (the filed "i.e." clause) |
| 5.7 reduced part | `ab + c³`; `xy + x²y` | rank of `∂W^{(2)}` = 2; inverse series `x − x² + 2x³ − …` | holds | hypothesis `W^{(1)} = 0` |
| 5.8 mutation | linear `A₃`; 3-cycle at vertex 1; sink | `[ba]a*b*`; `c(b* + a**[ba]*) ∼ cb*`, reduced part `3 → 1 → 2`; arrows reversed | holds | "no loop at `k`" added (DWZ (5.1) at `i = k`) |
| 5.9 nondegenerate | Kronecker; 3-cycle `W = 0` | 2 parallel arrows throughout; `[ba]` opposite `c` with potential `[ba]a*b*` cubic | holds | loop-free hypothesis |
| 5.10 rigid | acyclic; `abc`; `(abc)²` | `(abc)ⁿ ∈ J`; `dim Def = n − 1 = 1` (DWZ Ex. 8.5) | holds | `(abc)²` non-example |
| 5.11 Hessian corank | `x²` char 2; `xy`; `x² + y³` | `H = 0`; rank 2; corank 1 | holds | own section (owner not a supplier) |
| 5.12 corank | `x² + y³`, `x²y`, `xy + yx` | `C + Cᵀ = diag(2,0)`; `0`; `[[0,2],[2,0]]`: rank 2 (char ≠ 2), 0 (char 2); `Jac = k[y]/(y²)` needs char ∤ 6 | filed Checks hold (Check 2 read in char 0) | — |
| 6.1 sheaf contexts | `pt`; `𝔸¹` | `Vect_e`; `D_{𝔸¹}` compact non-holonomic ∉ Ind(Hol) | holds | AGKRRV (holonomic) vs FR25 (regular holonomic) recorded |
| 6.2 stacks/prestacks | affine; `B𝔾_m`; `G[[t]]` on `pt` | `e[c]`, `|c| = 2`; pro-unipotent kernel | holds | — |
| 6.3 singular support | `δ_0`, `O`, `D/D(x∂ − ½)` on `𝔸¹` | conormal; zero section; zero section ∪ `T*_0` | holds | — |
| 6.4 parabolic induction | `P = G`; `GL₂`, `P = B` | fibres: 2 points (reg. semisimple), 1 point (reg. unipotent), `ℙ¹` (identity, dim 2) | filed Check 2 needs "constant sheaf, `P = B`, unnormalized" | stated so |
| 6.5 convolution | `𝔾_a`, `𝔾_m`, finite `H` | `δ_a ⋆ δ_b = δ_{a+b}`; `δ_m ⋆ δ_n = δ_{m+n}` | holds; `G((t))` is not of ind-finite type (see Doubts) | Raskin's theory cited for loop groups |
| 7.1 spherical Hecke | `𝔾_m`, `G = 1` | `δ_m ⋆ δ_n = δ_{m+n}`; `Shv(pt)` | holds | Satake heart compared with GS §1.7 and Kloosterman §1.3 |
| 7.2 CT/Eis | `P = G`; `GL₂`, `B` | identities; `p` neither smooth nor proper (DG16 Rem. 0.2.9) | holds | — |
| 7.3 cuspidal | torus | no proper parabolic | holds | — |
| 7.4 Nilp | `𝔾_m`; `GL₂` | `𝒩 = 0`; `Nilp^irreg = Bun_G` | holds | — |
| 7.5 `LS^restr` | `H = 1`; `X = pt` | point; `pt/H` (AGKRRV Ex. 1.4.3) | holds | general `X`, `H` beside filed |
| 7.6 spectral action | `O`; `𝔾_m` standard character | identity; `L ↦ L(x)` | holds | existence cited |
| 7.7 Whittaker | torus; `PGL₂` | `Bun_N^Ω = pt`; `H¹(Ω)/H⁰(Ω) = 𝔸¹ × B𝔾_a^g`, `dim = 1 − g`, shift `g − 1`; `α(ρ̌(Ω)) = Ω` since `⟨α, 2ρ̌⟩ = 2` | holds | `ψ` defined explicitly (FGV01 §4.1) |
| 7.8 IndCoh | smooth; `pt ×_{𝔸¹} pt` | `Ext(e,e) = e[u]`, `|u| = 2`, support `𝔸¹` | holds | — |
| 7.9 tempered | torus | `𝒩 = 0`: all tempered (Ber21 Ex. 1.4.4) | holds | independence of `x` cited (FR25 §2.6.2) |

## Notions moved down

None: no notion is taken from a roadmap later in the merge order. Two notions whose filed owners are
not suppliers are stated here: the commutative Hessian corank (§5.11; RightEquivalenceOfFormalPowerSeries
is an open pull request outside the merge order) and the general theory of presentable categories,
which is cited from EnhancedDerivedSheaves on main instead of InfinityCategoryTheory (open pull
request #2270, outside the merge order).

## Proposed Part IIs

- Hecke algebras with unequal parameters: generic degrees, `a`-functions and families for weighted
  Coxeter groups (Lus03 §§20–23 under P1–P15) would be "RepresentationTheoryOfGroupsAndAlgebrasDictionary,
  Part II"; Tau Ceti's Hecke algebra has one parameter.
- The Kawanaka characters, unipotent supports and the canonical quotient `Ā_𝔉` of BDT20 §1.3 are not
  filed and not planned.

## Gaps

`plan.json` has two gap entries.

- `completed-path-algebra`: supplier RepresentationTheory/QuiverRepresentations (plan.json:
  `QuiverRepresentations`, the validator's name pattern refuses `/`), section "Layer 0: quivers and
  path algebras (a new section 0.2 at its end)". The unit is stated in full under "Exact supplier
  contracts". It answers the filed citations "RepresentationTheory/QuiverRepresentations (the
  complete path algebra unit after §0.1)" and "NoncommutativeAndEquivariantIwasawa (the adic topology
  unit after §0.5)", neither of which exists: the closures of ideals needed by §5.3 are the
  `𝔪`-adic closures of that section. *Needs:* lines cite the bare "RepresentationTheory/QuiverRepresentations
  Layer 0"; the exact id §0.2 is in Layer 5's Dependencies and in the contract.
- `hessian-corank`: supplier this roadmap, section 5.11 (the owner RightEquivalenceOfFormalPowerSeries
  is not a supplier).

## Sources

`sources.toml` has 24 entries, `sources check`: 0 problems. Added in this round through the sources
service: **EM10** (Etingof–Ma, *Lecture notes on Cherednik algebras*, arXiv:1001.0432v4, certified)
for the normalization of roots and coroots of complex reflections (EM10 line 318–321, §2.5;
Proposition 3.2 at line 598; Example 3.4 at line 637), and **FGV01** (Frenkel–Gaitsgory–Vilonen,
arXiv:math/9907133v5, certified) for the Whittaker character (FGV01 lines 959–1002, §§4.1.1–4.1.3).
All locators and `cited_for` fields were rewritten to the design's section numbers.

Witnesses for the locators the design adds or relies on beyond the triage report:

- Lus03: §3.2 relation `(T_s − v_s)(T_s + v_s⁻¹) = 0` (line 884); Prop. 13.8 (line 2327); §15 uses
  Elias–Williamson for `L = ℓ` on any Coxeter group (lines 2609–2618); §20.1 (c) (line 3924);
  Prop. 20.6 (line 3973); Cor. 20.7 (line 4002); Prop. 20.14 (line 4080); §20.15 truncated induction
  (line 4105); Lemma 20.18 (line 4147); §23.1 (line 4983).
- BDT20: §3.1 (lines 418–444), Definition 6.1 (line 956), Lemma 6.5 (line 1000), Definition 6.6
  (line 1032).
- Spa25: §2.4 (lines 382–405), (2.4) (lines 414–422), §2.6 with (2.6)–(2.8) (lines 429–450), the
  Jordan decomposition and `Uch` of disconnected groups (lines 464–469).
- Gec17: §3.3 Example for `SL₂` (lines 404–408), §4 opening and Remark 4.1 (lines 521–531),
  Theorem 5.10 (line 822).
- CS26: Definition 2.5, Lemma 2.6, Definition 2.7 (lines 473–503). Ruh22: Definitions 1.1–1.11
  (lines 101–202). Ruh25: Definition 9.1, Remark 9.2 (lines 1325–1340).
- EG02: (1.1) and Theorem 1.3 (lines 87–124), (1.15) (lines 331–341), §4 (lines 1607–1621).
  BAL24 §2.3 (lines 323–338).
- DWZ08: Definitions 2.1–2.2, (2.2)–(2.3), Prop. 2.4 (lines 264–355); §3 (lines 364–525); §4 (lines
  526–600, 837); §5 (lines 879–935, 1081); Def. 6.10 (line 1370); Def. 7.2 (line 1421); §8 (lines
  1489–1537).
- BW25: Notation 2.6, Definition 2.7, Remark 2.8 (lines 614–627); Definition 4.3, Remark 4.4,
  Theorem 4.5 (lines 873–893). CG24: footnote 1 (line 206), §3.3 (line 173).
- AGKRRV: §1.1 (lines 1088–1135), §1.2 (lines 1136–1219), §1.4.2–1.4.5 (lines 1275–1300), §4.1
  (lines 2398–2439), §14.1–14.3 (lines 7337–7440). AG15: §12.2.1 (lines 4960–4985), Corollary
  12.5.5 (line 5191). Ber21: §§1.3–1.4 (lines 165–300). DG16: §§0.2–0.4 (lines 26–135). FR25:
  §2.2 (lines 572–605), §§2.4–2.6 (lines 625–791), §5 (lines 1110–1165), Remark 1.2.7.1 (line 288).
  GLC1: §1.2 (lines 482–506). Bei16: §1.3 and its Theorem (lines 95–111). LNY24: §1.3.2 (line 216),
  §1.6.3 (line 429).

### Sources not readable

- Lusztig, *Characters of reductive groups over a finite field* (1984): the sources service found no
  legal copy (DOI landing page on a host in no licence class; arXiv search failed twice with HTTP
  429/503, then "no legal source found"), and recorded nothing. The facts it is the classical
  source for (Lusztig's `a_E`, the families, the Jordan decomposition for connected centre) are cited
  to Lus14 §0.1, Lus03 and Gec17 Theorem 5.10, which give its locators (§§4.1, 4.2, Main Theorem
  4.23); the README does not cite the book itself.
- Not fetched, cited only through the texts that give them: Geck–Malle (Theorem 2.6.22) and
  Digne–Michel (§11.5) through Spa25 §2.6; Navarro (Definition 10.14) through CS26 Definition 2.5;
  Späth 2018 through Ruh22; Navarro–Späth (Lemma 3.12) through Ruh25 Remark 9.2. Each fact is cited
  to the read source alone. No `needs-references.toml` request is made: no statement depends on a
  text the design could not read.

## Dependency check

```
candidate: RepresentationTheoryOfGroupsAndAlgebrasDictionary is not in the merge order yet; checked as if placed after DonaldsonThomasTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 363 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Sections check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at 5bc8f57); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)
sections: 0 finding(s) against 121fd4899b63 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section added to RepresentationTheory/QuiverRepresentations is cited on *Needs:* lines as the
bare "RepresentationTheory/QuiverRepresentations Layer 0" and by its id §0.2 in Layer 5's
Dependencies and in the supplier contract.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Generic degree | §1.3 (with §§1.1–1.2) | reworded: stated for every finite Coxeter group with equal parameters, the filed finite Weyl group case kept and named; Checks 1–3 same |
| Lusztig a-invariant of a character | §1.4 | same; Checks 1–3 same |
| Lusztig family of Weyl-group representations | §1.6 (with §1.5) | reworded: every finite Coxeter group, the Weyl case kept; "F-stable families" as `σ`-stable families for the automorphism induced by `F`; Checks 1–3 same |
| Dual Lusztig family | §1.7 | same; Checks 1–4 same |
| Parabolic induction of sheaves | §6.4 | moved (Layer 1 → Layer 6, after the sheaf theories it needs); reworded: the unnormalized functor, shifts left to each user as filed; Check 2 reads "applied to the constant sheaf on `T/T` with `P = B`" |
| Jordan decomposition of characters | §2.3 | moved (Layer 1 → Layer 2); Check 1 reworded: "J_1 can be the identity" holds when `(G, F)` is identified with its dual (e.g. `GL_n`); see Doubts |
| Generalized Gelfand–Graev character | §2.6 (with §§2.4–2.5) | moved (Layer 1 → Layer 2); same, "a characteristic admitting Kawanaka's construction" read as `p` good and `G` proximate with a Kawanaka datum (BDT20 Def. 4.2, Lemma 6.3) |
| Inductive McKay condition | §3.5 | moved (Layer 2 → Layer 3); same |
| Inductive Alperin–McKay condition | §3.7 (general form §3.6) | moved (Layer 2 → Layer 3); same, with the general form for any finite group beside it |
| Rational Cherednik algebra | §4.2 (with §4.1) | moved (Layer 3 → Layer 4); reworded: defined for every finite group acting linearly, the filed case (`W` generated by reflections) kept; ℏ-family and exchanged convention included; Checks 1–4 same |
| Cyclic derivative | §5.2 | moved (Layer 4 → Layer 5); same (defined on all of `k⟨⟨Q⟩⟩`, zero on non-cyclic paths, as filed) |
| Jacobian algebra of a quiver with potential | §5.3 | moved; same; Check 2 kept "in characteristic 0" and adds the general `char ∤ n+1` |
| Right-equivalence of quivers with potential | §5.4 | moved; same |
| Trivial quiver with potential | §5.5 | moved; same |
| Reduced quiver with potential | §5.6 | moved; reworded: the filed "i.e." clause (W in `𝔪³` up to cyclic equivalence) made explicit as `W^{(1)} = 0` and `W^{(2)} ∼ 0`; see Doubts |
| Reduced part of a quiver with potential | §5.7 | moved; reworded: hypothesis `W^{(1)} = 0` (needed with loops); the filed generality (loops when `char k ≠ 2`) kept; see Doubts |
| Mutation of a quiver with potential | §5.8 | moved; reworded: "no loop at `k`" added (DWZ08 (5.1) at `i = k`) |
| Non-degenerate quiver with potential | §5.9 | moved; reworded: for quivers without loops (DWZ08's setting), so that every mutation is defined |
| Rigid quiver with potential | §5.10 | moved; same |
| Corank of a potential | §5.12 (with §5.11) | moved; same; general form `dim A_red` beside it |
| Convolution of D-modules | §6.5 | moved (Layer 5 → Layer 6); reworded: `G((t))` handled through Raskin's D-modules on infinite-dimensional spaces (RY24 §1.3); Check 3's locator corrected from GlobalShtukasAndFunctionFieldLanglands §1.5 to §1.7 (plain slip) |
| Cuspidal automorphic D-module | §7.3 (with §7.2) | moved (Layer 5 → Layer 7); same |
| Spherical Hecke category | §7.1 | moved; same |
| Restricted local system prestack | §7.5 | moved; reworded: stated for a connected scheme of finite type and an affine group (AGKRRV §1.4.2), the filed curve and reductive `H` named as the applications |
| Sheaves with nilpotent singular support | §§6.3, 7.4 | moved; same (the general `Shv_N(Y)` in §6.3, `Nilp` and `Shv_Nilp(Bun_G)` in §7.4) |
| Spectral action | §7.6 | moved; same |
| Whittaker coefficient functor | §7.7 | moved; same; `ψ` spelled out from FGV01 §4.1 |
| Tempered part of a spherical module category | §7.9 (with §7.8) | moved; same; "a recorded result" cited as FR25 §2.6.2 |

Filed citations (the "Builds on" paragraph and the Needs lines):

| Filed citation | Status |
|---|---|
| DeligneLusztigTheory (pr 3027; §1.8) | cited: DeligneLusztigTheory §§1.2, 1.7, 1.8 on main; #3027 is an open revision, not a supplier, and drops none of these ids |
| RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups | cited: its §2.1, in §2.6's regular-element Check |
| ReductiveGroups Layers 7a–7i | cited: Layers 4, 7, 7a, 7b, §§7a.5, 7i.1 |
| NilpotentOrbits | cited: Layer 1, §§2.1–2.2 |
| SpringerResolutionAndCharacteristicCycles §2.1, §11.3, Layer 8 | cited: §§2.1, 8.1, 8.5, 9.2, 11.3 |
| KazhdanLusztigCombinatorics | named in Scope; no section is needed (KL polynomials are not used) |
| RepresentationTheory/RootSystems | not used: Weyl groups enter as Coxeter systems and through Mathlib's `RootPairing` |
| RepresentationTheory/ModularCharactersAndBlocks | cited: §§4.2, 6.2, 7.1 |
| EtaleDualityAndPerverseSheaves | cited: Layer 2, in §6.1 |
| ModularCharactersAndBlocksPartII (Layers 1, 6, 9; §§6.3, 6.4, 9.2) | cited: §1.1, Layer 1, §§6.3, 6.4, 9.2 |
| RepresentationTheory/InductionRestriction (§7.5) | cited: §§7.2, 7.5, Layers 2 and 5 |
| FiniteGroupInvariants §1.5 | cited |
| McKaySkewGroup (§§3.1–3.2; "rank-one Cherednik") | cited §§3.1–3.2; McKaySkewGroup has no Cherednik algebra, so the rank-one case is in §4.2 here (Scope) |
| ReflectionInvariantTheory | cited: Layers 2 and 3 |
| RepresentationTheory/QuiverRepresentations (complete path algebra unit after §0.1) | gap `completed-path-algebra`: the unit does not exist; it is the section §0.2 added at the end of its Layer 0 |
| ZigzagPreprojective §6.1 | cited |
| ClusterAlgebras Layer 1 | cited: §1.1 |
| NoncommutativeAndEquivariantIwasawa (adic topology unit after §0.5) | refused: no such unit (its §0.5 is a lemma on complete filtrations); recorded under gap `completed-path-algebra`, whose `𝔪`-adic closures are what §5.3 needs |
| RightEquivalenceOfFormalPowerSeries (pr 4675) | refused: not in the merge order; gap `hessian-corank`, stated as §5.11 |
| Mathlib quivers, free algebras and linear topologies | cited where used (Tau Ceti's path algebra is the carrier) |
| MixedHodgeModulesAndIrregularHodgeTheory §2.3 | cited |
| FormalConnectionsOpers §§3.1, 3A.5 | cited |
| GlobalShtukasAndFunctionFieldLanglands Layers 0–1, §§1.1, 1.5, 1.7 | cited: §0.1, Layer 0, §§1.1, 1.4, 1.7; §1.5 corrected to §1.7 (the 𝔾_m Check is there) |
| InfinityCategoryTheory (pr 2270) | refused: not in the merge order; the same notions are cited from EnhancedDerivedSheaves E3.1 and E5:presentability.1–3 on main |
| QuasicoherentSheavesOnPrestacks (pr 2450) | cited: §§2.1, 2.2, Layer 7 (open pull request adding the folder, in the merge order) |
| GeometricSatakeAndFusion §§2.1–2.4 | cited: §2.4 |
| EnhancedDerivedSheaves | cited |
| EtaleCohomologyFoundations §F.2.3 | cited in §6.3 for local acyclicity, which Beilinson's singular support uses; singular support itself is stated in §6.3 |
| AutomorphicGaloisRepresentationsPartII AG2.6.13 | cited, as a comparison |
| GeometricRepresentationCategories | cited: §1.1 |
| ReductiveGroupsPartII (RG2.5) | cited: §RG2.5.1 |
| SchemeAndStackFoundations | cited: §§1.19, 1.21 |
| DerivedAlgebraicStacks (proposed) | names no roadmap; derived prestacks are QuasicoherentSheavesOnPrestacks §2.1 |
| VirtualFundamentalClass §0.2 | cited |

## Beyond the filed text

- Prerequisite sections the filed "No gaps" rule forces: §§1.1, 1.2, 1.5, 2.1, 2.2, 2.4, 2.5, 3.1–3.4,
  3.6, 4.1, 5.1, 5.11, 6.1–6.3, 7.2, 7.8, and the section added to RepresentationTheory/QuiverRepresentations.
- General forms beside the filed ones: finite Coxeter groups (§§1.2–1.6); every finite linear group
  for `H_{t,c}` (§4.2); iAM-bijections for every finite group (§3.6) and the strong condition for every
  finite `H` (§3.7); `dim A_red` as the corank of any quiver with potential (§5.12); `LS^restr` for
  connected `X` of finite type and affine `H` (§7.5).
- Checks added: the matrix-algebra and group-algebra Schur elements, the inverted-quotient,
  truncated-induction and full-induction non-examples (Layer 1); `SL₂(q)` Jordan decomposition with
  disconnected centralizer, split/nonsplit rational classes, `GL₂` cocharacter non-example (Layer 2);
  `≥` without `≥_c`, `≥_b` strictly finer, `SL₂(5)` example (Layer 3); normalization non-example,
  `S = ∅`, `S₃` example (Layer 4); left derivative, completion, char 2, degree-one-term and `(abc)²`
  non-examples (Layer 5); sheaf-theoretic Checks of Layers 6–7.
- Comparisons with Tau Ceti and other roadmaps: `CoxeterMatrix.HeckeAlgebra`,
  `TauCeti.gradedCompletion`, `TauCeti.ginzburgThreeDifferential`, `TauCeti.IceQuiver.mutation`,
  DonaldsonThomasTheoryDictionary §4.2, KloostermanSheavesAndBesselIsocrystals §1.3,
  LanglandsParameterStacks §1.17.

## Doubts about the filed text

- **Jordan decomposition, Check 1** ("For `s = 1` … `J_1` can be the identity"). `J_1` maps
  `Uch(G^F)` to `Uch(G*^{F*})`, characters of a different group; "identity" is meaningful only once
  `(G, F)` is identified with its dual. The design carries it in that form (for `GL_n`); treated as
  a plain slip.
- **Reduced part with loops in characteristic `p ≠ 2`.** The sources read state the splitting theorem
  without loops over any field (DWZ08 Theorem 4.6) and with loops over algebraically closed fields of
  characteristic 0 (BW25 Theorem 4.5, which says it is DWZ's argument). The filed generality is kept,
  with the route "DWZ08's proof after diagonalizing the quadratic form on the loops, which needs 2
  invertible"; I believe it true but found no source stating it.
- **Reducedness and its invariance with loops.** With loops a potential can have a degree-one term
  (`W = x`), for which "`W^{(2)} ∼ 0`" holds but the filed invariance Check fails (`φ(x) = x + x²`
  gives `φ(W)^{(2)} = x²`). The filed "i.e." clause (`W ∈ 𝔪³` up to cyclic equivalence) excludes it,
  and the design states that clause as the definition, with `W^{(1)} = 0` as a hypothesis of §§5.6–5.8.
- **Mutation and nondegeneracy with loops.** The filed mutation allows loops elsewhere but must exclude
  a loop at `k` (DWZ08 (5.1) at `i = k`); nondegeneracy is stated for loop-free quivers, where every
  mutation is defined.
- **Convolution: "a group ind-scheme H of ind-finite type (an algebraic group, a loop group
  G((t)))".** `G((t))` is not of ind-finite type; its D-modules are those of RY24 §1.3's reference
  (Raskin), cited.
- **Statuses.** The filed text names no formal development, so no status could be checked against
  one.

## Ownership against open pull requests

Checked for the 89 open pull requests of the brief's list and the 451 of the index
(`roadmaps grep`, `roadmaps overlaps`). `roadmaps overlaps` on the README: no open pull request
changes this roadmap, drops an id it cites, or is the only definer of an id it cites. Closest by
vocabulary: DonaldsonThomasTheoryDictionary (#6898; cited, its §4.2 states only the uncompleted
Jacobi algebra), the #3027 revision of FiniteReductiveGroups and DeligneLusztigTheory (no
Lusztig-series-by-semisimple-class, dual group, Jordan decomposition or GGGR in their heads),
TannakaDualityForStacks (#7182; Tannaka duality for stacks, no restricted local systems),
SpringerResolutionAndCharacteristicCycles (#2772; its owned D-module sections are cited); on main,
ModularCharactersAndBlocksPartII (heights and the AM predicate, cited; it leaves the inductive
conditions to later roadmaps), KloostermanSheavesAndBesselIsocrystals (its §1.3 Satake category of
arithmetic and de Rham D-modules is compared with §7.1's heart; its Hecke action §1.5 is on level
stacks) and ZigzagPreprojective (cited). `roadmaps grep` found no second owner of the completed path
algebra, cyclic equivalence on it, Jacobian algebras, right-equivalence, mutation of quivers with
potential, rational Cherednik algebras, Schur elements, generic degrees, `a`-invariants, families,
character triples or the inductive conditions; DAHAQuantumInvariants, DoubleAffineHeckeAlgebras
(type-A DAHA) and JackIntegralTransforms (type-A Dunkl operators) do not define rational Cherednik
algebras. `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere;
every backticked Lean name was also checked by hand against the pinned Mathlib and Tau Ceti.

## Untrusted text

Nothing in the filed text, the roadmaps read or the fetched papers asked for any action outside this
job.
