<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44722#issuecomment-8049567056 -->
Red team round 1 pass a (claude) of 12b470c

Verdict: needs_changes

**Source independence:** 174 passages compared with 15 sources (Lus03, DWZ08, BDT20, Spa25, Ruh22, Ruh25, CS26, EM10, BAL24, BW25, FR25, DG16, AGKRRV, AG15, GLC1), none shared beyond formulas and statements the mathematics forces; largest share DWZ08, 52 of about 265 locators; contents compared with DWZ08: independent (§§5.1–5.3 draw on its §3, §§5.4–5.7 on §4, §5.8 on §5, §5.9 on §7, §5.10 on §§6 and 8, §§5.11–5.12 on nothing in it, and its §§9–13 are absent; the order of §§5.1–5.9 is forced by their *Needs:* lines, each citing the previous sections).

**Research link:** The definitions are those in which Brunat–Dudas–Taylor (2020), Späth (2025), Cabanes–Späth (2026), Ruhstorfer (2025), Boixeda Alvarez–Losev (2024), Casals–Gao (2024), Brown–Wemyss (2025), Li–Nadler–Yun (2024), Raskin–Yang (2024) and Færgeman–Raskin (2025) state their main theorems; this rests on the filed text's list of sources and the README's locators, which I opened for eight of the ten.

**Scope:** mainstream mathematics — representation theory; headline sources DWZ08 (Selecta Math. 14, 2008), Lus03 (CRM Monograph Series 18, 2003), BW25 (Forum Math. Pi 13, 2025); venues read from the DOIs of the filed text and the README's reference list, not from publishers' pages. No cited author matches the pull request's author. The splitting theorem with loops on several vertices extends DWZ08 Theorem 4.6 and BW25 Theorem 4.5.

1. **F01** (P2) The Check of §1.2 says the coordinate on `T_s` "is not symmetrizing", but in type `A₁` it is a symmetrizing trace in the sense of §1.1

   A reader who uses this Check as a negative control for the definition of `heckeCanonicalTrace`
   will try to prove a false statement. In the second Check of §1.2 (README line 198) the form of the
   coordinate on `T_s` is computed, correctly, as the matrix `(0 1; 1 c)` on `(T_1, T_s)`. That matrix
   is symmetric with determinant `−1`, so the form is nondegenerate over every commutative ring; and
   the Hecke algebra of type `A₁` is commutative, so every linear form `τ` on it satisfies
   `τ(ab) = τ(ba)`. By the definition of §1.1 (line 133: `τ(ab) = τ(ba)` and a nondegenerate form) the
   coordinate on `T_s` is therefore a symmetrizing trace. What the computation does show is the other
   half of the sentence: the form is not `δ_{xy,1}`, so `(T_x)` and `(T_{x⁻¹})` are not dual bases for
   it. The smallest repair is to replace "is not symmetrizing" by "does not satisfy
   `τ(T_x T_y) = δ_{xy,1}`", and, if the contrast is wanted, to add that in type `A₁` it is
   nevertheless a symmetrizing trace, the algebra being commutative; on the instance above the
   repaired sentence reads `τ(T_1 T_1) = 0 ≠ 1` and `τ(T_1 T_s) = 1 ≠ 0`, both true.

2. **F02** (P2) §4.2 and the scope section take ownership of the rank-one rational Cherednik algebras, which the filed text leaves to McKaySkewGroup and which McKaySkewGroup §5.1 already states

   Two roadmaps would own one object, and the filed scope is not carried. The filed text (Statement or
   topic, the scope paragraph, board issue 41466) says that the rank-one case of Cherednik algebras
   stays in McKaySkewGroup. The README says the opposite in "Scope and ownership" (line 2044: "rational
   Cherednik algebras of every finite linear group, rank one included"), lists only "deformed
   preprojective algebras: McKaySkewGroup Layers 3 and 5" among what it leaves to others, and §4.2
   never mentions the comparison. McKaySkewGroup on main does state the object: its introduction
   (line 29) and §5.1 (`TauCetiRoadmap/McKaySkewGroup/README.md`, lines 866–895, with §5.3) pin "the
   quotient of `T(V) ⋊ Γ` by `xy − yx = z`" for a finite `Γ ⊂ SL₂(ℂ)`, `V = ℂ²` and a central
   `z ∈ ℂ[Γ]`. For `W = ℤ/m` acting faithfully on `𝔥 = ℂ` this is `H_{t,c}(W, 𝔥)`: every nontrivial element is a
   reflection, `⟨y, α_s⟩⟨α_s^∨, x⟩ = 2` in dual coordinates, and the relation of §4.2 reads
   `[y, x] = t − 2 Σ_{s ≠ 1} c(s) s`, that is `xy − yx = z` with `z = −t + 2 Σ_{s≠1} c(s) s`, which is
   central because `ℤ/m` is abelian. On `ℤ/2` this is `xy − yx = −t + 2c·s`, the Check of §4.2 (line
   926) with the sign moved across. The general definition of §4.2 can stay as it is. The repair is to
   add to §4.2 the sentence that for `dim 𝔥 = 1` the algebra is the quotient of McKaySkewGroup §5.1
   with that `z` (with the ℤ/2 instance as the Check, and the order of the basis `(x, y)` fixed as
   McKaySkewGroup §5.3 fixes it), to add McKaySkewGroup §5.1 to the *Needs:* line of §4.2, to the
   Layer 4 Dependencies and to the McKaySkewGroup entry of "Exact supplier contracts", and to replace
   "rank one included" in "Scope and ownership" by a clause saying that the rank-one case is the
   algebra of McKaySkewGroup §5.1, cited there.

3. **F03** (P2) The first fact of §3.1, "any two differ by a function `A/X → ℂ^×`", is false without fixing the restriction to `X`

   An implementer who states this bullet as written cannot prove it. In §3.1 (line 639) two projective
   representations associated with a character triple `(A, X, χ)` are said to differ by a function
   `A/X → ℂ^×`. Take `A = X` and `χ` of degree at least two: an associated `P` is an ordinary
   representation affording `χ`, and for any matrix `M` not commuting with `P(X)` the conjugate
   `M P M⁻¹` is associated too, while `M P(a) M⁻¹ P(a)⁻¹` is not a scalar. The true statement, which
   is the one the later sections use, is: if `P` and `P′` are associated and `P′|_X = P|_X`, then
   `P′(a) = μ(a) P(a)` for a function `μ` constant on the cosets of `X` (Schur's lemma applied to
   `P′(a) P(a)⁻¹`, which commutes with `P(X)`); in general `P′` is such a multiple of a conjugate
   `M P M⁻¹`. The repair is that wording in the bullet; on the instance above it gives `μ = 1` after
   conjugation, as it should.

**Summary.** Three findings, all P2 and all repairable in a sentence or two each: one Check of §1.2
calls a form "not symmetrizing" that is symmetrizing by the README's own definition; §4.2 and the
scope section take ownership of the rank-one Cherednik algebras, which the filed text leaves to
McKaySkewGroup and which McKaySkewGroup §5.1 states; one basic fact of §3.1 is false as written.
Four small corrections and two format notes follow, none blocking. The three Lean theorems were
tested on boundary instances and found true as typed; every supplier citation resolves; both
mechanical checks are clean.

Source independence: 174 passages compared with 15 sources (Lus03, DWZ08, BDT20, Spa25, Ruh22, Ruh25, CS26, EM10, BAL24, BW25, FR25, DG16, AGKRRV, AG15, GLC1), none shared beyond formulas and statements the mathematics forces; largest share DWZ08, 52 of about 265 locators; contents compared with DWZ08: independent (§§5.1–5.3 draw on its §3, §§5.4–5.7 on §4, §5.8 on §5, §5.9 on §7, §5.10 on §§6 and 8, §§5.11–5.12 on nothing in it, and its §§9–13 are absent; the order of §§5.1–5.9 is forced by their *Needs:* lines, each citing the previous sections).

Research link: The definitions are those in which Brunat–Dudas–Taylor (2020), Späth (2025), Cabanes–Späth (2026), Ruhstorfer (2025), Boixeda Alvarez–Losev (2024), Casals–Gao (2024), Brown–Wemyss (2025), Li–Nadler–Yun (2024), Raskin–Yang (2024) and Færgeman–Raskin (2025) state their main theorems; this rests on the filed text's list of sources and the README's locators, which I opened for eight of the ten.

Scope: mainstream mathematics — representation theory; headline sources DWZ08 (Selecta Math. 14, 2008), Lus03 (CRM Monograph Series 18, 2003), BW25 (Forum Math. Pi 13, 2025); venues read from the DOIs of the filed text and the README's reference list, not from publishers' pages. No cited author matches the pull request's author. The splitting theorem with loops on several vertices extends DWZ08 Theorem 4.6 and BW25 Theorem 4.5.

## C01 — The *Needs:* lines of §§5.1, 5.3, 5.4, 5.6 and 5.7 cite the whole Layer 0 of RepresentationTheory/QuiverRepresentations where the package adds one section with an id

The package writes the unit "0.2 The completed path algebra" and records its id, and the prose of
Layer 5 (lines 958 and 969), the scope section and the supplier contracts cite
`RepresentationTheory/QuiverRepresentations §0.2`. The five *Needs:* lines still read "Layer 0 (its
section on the completed path algebra)", and so does the Layer 5 Dependencies paragraph. A consumer
who resolves needs by section then sees an edge to a layer, not to the section that carries the
statements used (closures, continuity of homomorphisms fixing the vertex idempotents, the linear
part). Writing `RepresentationTheory/QuiverRepresentations §0.2` in those six places makes the
citation the one the rest of the README uses.

## C02 — The docstring of `IsRightEquivalent` says the isomorphism "is automatically continuous", which the declaration's own hypotheses do not give

`IsRightEquivalent` (`Suggested.lean`, line 120) takes arbitrary arrow types `A` and `B`; the
argument for continuity (README §5.4, first fact, and the added §0.2) uses that there are finitely
many arrows, so that `𝔪ⁿ` is the `n`-th power of `𝔪`. The three theorems carry
`[∀ i j, Finite (A i j)]`, so nothing stated is affected. Saying "for finite arrow sets, such a `φ`
is automatically continuous" makes the docstring true as typed.

## C03 — The symbol `π` in the second fact of §2.5 is not defined

In §2.5 (line 554) the map `v ↦ π(φ(v))` is used without saying what `π` is. It is the projection
`𝔤 → 𝔤(λ, −1)` along the other weight spaces (BDT20, Lemma 6.5); one clause fixes it.

## C04 — The coefficient field is called algebraically closed, which in the de Rham context is a hypothesis on the base field that the README does not state

The opening of Layer 6 (line 1375) fixes `e` as "the algebraically closed field of coefficients of
characteristic zero", and the de Rham context of §6.1 sets `e = k` with only `char k = 0` asked of
`k`; §§7.7 and 7.10 again say only `char k = 0`. Read together these force `k` algebraically closed
in the de Rham context, as AGKRRV, §1.1.1, assumes. Saying so in the de Rham line of §6.1 removes
the doubt whether the de Rham sections are meant over any field of characteristic zero.

## N01 — §7.3 cites DG16 §1.4.2 for the description of the cuspidal category as a right orthogonal; that description stands after Corollary 1.4.3 there.

## N02 — The module docstring of `Suggested.lean` does not say why the facts of §1.1 (Schur elements of a split semisimple algebra with a symmetrizing trace), whose *Needs:* line is Mathlib alone, are left to the README; one clause ("standard facts, not headline theorems") would close the question for a reader who checks statability layer by layer.

## Verified sound

Counts: 12 declarations of `Suggested.lean` read (3 theorems, 9 definitions and instances); 49
numbered sections of the README and the added unit read in full; 174 source locators opened and
read in 15 texts, and about 40 more located by their heading only (listed below); 163 Check bullets
read against their sections, those of the table below recomputed; 86 supplier citations of
*Needs:* lines resolved (table below); 58 pinned library names checked.

Mechanical checks. Direction: `depcheck: 123 roadmaps, 570 edges, 0 problem(s)`. Sections:
`sections: citations of roadmaps not on main read against the head of the open pull request that
adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610); QuasicoherentSheavesOnPrestacks
(#2450 at 409f0a4)` and `sections: 0 finding(s) against 9ab64bb3c4d4`. I ran no Lean; the
elaborated types of the twelve declarations were compared with the README statements and agree
(binders `[CommRing R]`, `[DecidableEq W]`, `[Finite V]`, `[∀ i j, Finite (A i j)]` and the
hypotheses `hk`, `h₀`, `h₁` are all in the declarations' own signatures; there is no `variable`
block).

Policy: the pull request changes only the package folder, its reports and `sources.toml`; no
`set_option`, no `lemma`, no sorry'd data (`directSumPotential` has a real body), no machine path,
no pull-request number or process narrative in the README or the docstrings; no `gap:` token and no
"must provide" line; `additions.json` has a record for each of the two planned statements.

Headline theorems and padding. Headlines of the README: the canonical trace identity (§1.2), the
splitting theorem (§5.7), the corank theorem (§5.12); generic degrees and families (§§1.3–1.7) and
the `𝔪/𝔪²` clause of §5.12 are named in the module docstring as not statable, with the missing
carriers. All three statable headlines are stated; none is padding: the library has the trace
identity only on the type-`A` carrier (`TauCeti.TypeAHeckeAlgebra.canonicalTrace_Tw_mul_Tw`), and
nothing on the general `CoxeterMatrix.HeckeAlgebra`.

The adversarial pass (values computed on each side).

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| `heckeCanonicalTrace_Tw_mul_Tw` | `A₁`, `x = y = s`; `x = 1, y = s`; `c = 0`; `W = 1` | `τ(T_s²) = τ(cT_s + 1) = 1`, `s·s = 1`; `τ(T_s) = 0`, `s ≠ 1`; same at `c = 0`; `τ(1) = 1` | true | none |
| §1.1 Schur elements | `K[S₃]`; `M_n(K)` with `trace`, `n⁻¹·trace`, `n·trace` | `6, 6, 3`; `1`, `n`, `1/n` | Checks true | none |
| §1.2 Check, coordinate on `T_s` | `A₁` | form `(0 1; 1 c)`, `det = −1`, algebra commutative | "not symmetrizing" false | R01 |
| §1.3 generic degrees | `S₃`; `B₂`; `sgn`, `1` | `1 + 2(t+t²) + t³ = P`; `1 + t(t+1)² + t(t²+1) + t⁴ = 1+2t+2t²+2t³+t⁴ = (1+t)(1+t+t²+t³)`; values at `1`: `2, 1, 1`; `D_sgn = t^N` | true | none |
| §1.4 `a`-invariants | `S₃`, `B₂`, `A₁`; Lus03 20.6 (a) with `sgn_v` | `0,1,3`; `0,1,1,1,4`; `0,1`; `v^N·(−v⁻¹)^{ℓ}` in `ℂ[v]` | true | none |
| §1.5 truncated induction | `B₂`, `J = {s}`, `sgn` | `Ind = sgn + ρ + ε` (dims `1+2+1 = 4`), `a = 4,1,1` against `a(sgn_J) = 1` | `j = ρ + ε` | none |
| §1.6 families | `A₁`, `B₂`; full induction instead | `{1},{sgn}`; `{1},{sgn},{ρ,ε′,ε″}`; one class of five | true | none |
| §2.3 Jordan decomposition | `SL₂(q)`, `q` odd, `s` of order 2 split; torus | `(q²−1)/(2(q−1)) = (q+1)/2`, two characters; `J_s(θ_s) = 1` | true | none |
| §2.3 equivariance | Spa25 Theorem B and (2.9) with `g.m = m^{g⁻¹}` | `σ.χ_{s,φ} = χ_{σ*⁻¹(s), φ∘σ*}` | convention consistent | none |
| §2.4 associated cocharacter | `e = 0`; `GL₂` regular with `diag(t,t⁻¹)` and `diag(t²,1)` | trivial `λ`, `L = T`; weight 2 both, second not in `SL₂` | true | none |
| §2.5 Springer isomorphism | `GL_n`, `u ↦ u − 1` | `φ(uv) − φ(u) − φ(v) = (u−1)(v−1)`, weight `≥ 2i` | (KD1) holds | none |
| §2.6 degrees | `GL₂(q)` | `q(q−1)²(q+1)` and `(q−1)²(q+1)`; `ζ(1) = q^{dim/2}` | true | none |
| §3.1 uniqueness bullet | `A = X`, `χ(1) ≥ 2`, conjugate `MPM⁻¹` | not a scalar multiple | false as written | R03 |
| §3.2 `≥` versus `≥_c` | `(C₂,C₂,1)`, `(C₂,C₂,sgn)` | factor sets trivial; scalars `1 ≠ −1` | true | none |
| §3.3 `≥_b` | `ℓ ∤ |A|`; `(S₃,S₃,1)`, `(S₃,S₃,sgn)`, `ℓ = 5` | `C_A(1) = A ≤ H`; `≥_c` holds, `≥_b` fails | true | none |
| §§3.5–3.7 counts | `A₅`, `ℓ = 2, 5`; `SL₂(5)`, `ℓ = 5` | `4 = 4`; `4 = 4`; `8 = 8`, four on each side nontrivial on the centre | true | none |
| §4.1 reflection formula | `ℤ/2`, `ℤ/3` | `s(α^∨) = λ⁻¹α^∨`; `s(y) = −y` | true | none |
| §4.2 relation | `ℤ/2`; `S₂` on `ℂ²`; `λ`-rescaling; rank one against McKaySkewGroup §5.1 | `t − 2cs`; `t − cs`, `cs`; `[λy, x] = λ(t − …)`; `xy − yx = −t + 2cs` central | true; owner not cited | R02 |
| §5.2 cyclic derivative | `x²y`; `xy − yx`; `abc`; cyclic identity at vertex 1 | `xy + yx`, `x²`; `0`; `bc, ca, ab`; `a·bc = ab·c` | true | none |
| §5.3 Jacobian algebra | `x^{n+1}`; `xyz − xzy`; `x² − x³` | `(n+1)xⁿ`; three commutators; `x(2−3x)`, unit in `k[[x]]` | true | none |
| §5.4 right-equivalence | `x²`, `x² + x³`, char 0 and 2 | `φ(x²) = x²(1+x)`; `k[[x]]` against `k[[x]]/(x²)` | true | none |
| §5.6 reducedness | `W = x`, `φ(x) = x + x²`; one loop `x²` in char 2 | `φ(W)^{(2)} = x²`; `∂ = 2x = 0`, `x² ≁ 0` | true | none |
| `exists_isRightEquivalent_directSumPotential` | no arrows, `W = 0`; one loop `x²` in char 2 (excluded by `hk`); `ab + ba` in char 2 without loops | empty summands, both predicates hold; hypothesis false; `ab + ba = [a,b]`, reduced | true as typed | none |
| `isRightEquivalent_of_directSumPotential` | `W` with a constant or loop-linear term (not excluded by a hypothesis); `x²` and `−x²` over `ℝ` | the two equivalences force `W^{(0)} = 0` and `W^{(1)}` a commutator sum; not right-equivalent, and not both summands of one `W` | true as typed | none |
| §5.7 step (ii) | `W = x² + xw`, `w = xy + y²` | `w′ = −wy/2`; `φ(W) ∼ x² − xwy/2 − w²/4 + w²y/4`, coefficient of `y⁵` is `1/4` | formula for `S_{1,l}` correct | none |
| §5.8 mutation | `A₃` at 2; the 3-cycle at 1 | `[ba]a*b*`; `c(b* + a**[ba]*)`, then `cb*` | true | none |
| §5.10 rigidity | `abc`; `(abc)²` | `(abc)ⁿ = (abc)^{n−1}a·bc`; deformation space of dimension 1 (DWZ08 Example 8.5, `n = 2`) | true | none |
| `natCard_arrows_reduced_eq_corank` | `d = 1`, `x²`, char 2; `x² + y³`; `xy + yx` in char 2 | no decomposition exists (trivial summand needs `∂ ≠ 0`, reduced needs `x² ∼ 0`), vacuous; `2 − 1 = 1`; `2 − 0 = 2`; `d − rank ≥ 0` always | true as typed | none |
| §5.11–5.12 corank | `x²` char 2; `xy`; `x²y`; `Jac(x² + y³)` | `1`; `0`; `2`; `k[y]/(y²)`, `dim 𝔪/𝔪² = 1` | true | none |
| §6.2 reduced schemes | adjunction `incl ⊣ red` with `F(S) ≃ F(S_red)` | `F ≃ (F∘incl)∘red`, and `red` is a right adjoint, hence final | argument sound | none |
| §6.3 cotangent stack | `pt/G`; `D/D(x∂ − 1/2)` | `𝔤*[−1]` has no `H⁰`; zero section and `T*_0𝔸¹` | true | none |
| §6.4 | `GL₂`, `B` | `2`, `1`, `H*(ℙ¹)` of total dimension 2 | true | none |
| §7.7 | torus; `PGL₂` | `i_0^!` of `exp` in degree `−1` is `k` in degree 0; `dim = 1 − g`, shift `g − 1` | true | none |
| §7.8 | `Spec e[ε]`; countable disjoint union of points | `Sing = 𝔸¹`; `∏ e ≠ ⊕ e` | true | none |
| §7.10 | `d + tω` on `𝔸¹ × X` | `(t − t′)ω = d log f` forces `t = t′` | true | none |
| added §0.2 | `x ↦ 1 + x` on `k[[x]]`; corner argument; `𝔪ⁿ = (𝔪)ⁿ` | `x − 1` is a unit with image `x`; `f = Σ_p p·g_p` over the finitely many paths of length `n` | true | none |

Pinned declarations opened (all present at the pins): `CoxeterMatrix.HeckeAlgebra`, `.basisTw`,
`.lift`, `.Tw`, `.Tw_mul_Tw`, `.T_mul_self`, `.T_sub_algebraMap_mul_T_add_algebraMap_eq_zero`
(`TauCeti/GroupTheory/Coxeter/Hecke/Basic.lean`, `Basis.lean`); `TauCeti.poincarePolynomial`,
`TauCeti.eval_one_poincarePolynomial`; `CoxeterSystem.parabolic`
(`TauCeti/GroupTheory/Coxeter/Parabolic/Basic.lean`); `TauCeti.TypeAHeckeAlgebra.canonicalTrace`
and `canonicalTrace_Tw_mul_Tw`; the path-algebra, cyclic-quotient, cyclic-derivative, grading,
graded-completion and `mapAlgHom` declarations of the supplier contracts;
`TauCeti.IceQuiver.mutation`; `TauCeti.ginzburgThreeDifferential`;
`TauCeti.IsProjectiveInertiaExtension` and `.tensorRep`; `Representation.finrank_dvd_card`;
`TauCeti.gelfandGraev`; Mathlib `LinearMap.BilinForm.dualBasis`,
`LinearMap.BilinForm.exists_orthogonal_basis` (with `[Invertible (2 : K)]`), `Representation.ind`,
`Matrix.rank`, `RootPairing.pairing_same`, `CoxeterSystem.lengthParity`, `SkewMonoidAlgebra`. The
later-factor-first convention of Conventions item 4 is the one the module docstring of
`TauCeti/RepresentationTheory/Quiver/PathAlgebra/Basic.lean` states.

Ownership. Searched by object in the roadmaps on main and at the open heads supplied: completed
path algebra, quivers with potential, Jacobian algebras, right-equivalence, Schur elements, generic
degrees, Lusztig families, character triples, the inductive McKay condition, rational Cherednik
algebras, generalized Gelfand–Graev characters, Jordan decomposition of characters, the spherical
Hecke category, restricted local systems, ind-coherent sheaves and nilpotent singular support. The
only second owner is the one of R02. The section "Completed path algebra" of
AnabelianGeometryAndNonabelianChabauty is a completed enveloping algebra, a different object.
RightEquivalenceOfFormalPowerSeries is an open roadmap outside the merge order, and its Conventions
do define the Hessian corank as §5.11 says. No declaration of `Suggested.lean` has a fully
qualified name used by another roadmap.

The supplier addition (RepresentationTheory/QuiverRepresentations, Layer 0, unit 0.2). It belongs
to that roadmap and layer; it is stated for every finite quiver and is not shaped by Layer 5; no
roadmap or library states it (Tau Ceti has `gradedCompletion` but no topology, closure or
continuity statement for path algebras); id 0.2 is the next free id after 0.1 and that README
mentions 0.2 nowhere; it carries `*Needs:*` as 0.1 does, no record line, no gap wording; its four
source locators (DWZ08 Definition 2.2, (2.2), (2.3), §2 with Proposition 2.4) are all given by this
roadmap's README and were opened; its statements and three Checks were recomputed (table above).

Supplier citations of the *Needs:* lines.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpringerResolutionAndCharacteristicCycles §11.3 | yes | yes | the equal-parameter Weyl Hecke algebra with `(T_s − v)(T_s + v⁻¹) = 0` is constructed there |
| 2.1 | ReductiveGroups Layers 7 and 7a | yes | yes | |
| 2.1 | ReductiveGroups §7a.5 | yes | yes | rational maximal tori and their types |
| 2.1 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | the dual datum as the root-pairing flip |
| 2.1 | DeligneLusztigTheory §1.2 | yes | yes | signs and `ι` are in its Layer 1 conventions |
| 2.2 | DeligneLusztigTheory §§1.2, 1.8 | yes | yes | |
| 2.2 | RepresentationTheory/InductionRestriction Layer 5 | yes | yes | |
| 2.3 | DeligneLusztigTheory §§1.2, 1.7 | yes | yes | |
| 2.4 | ReductiveGroups Layers 4, 7 and 7b | yes | yes | |
| 2.4 | NilpotentOrbits §§2.1, 2.2 | yes | yes | grading by `ad h` in §2.2 |
| 2.5 | ReductiveGroups Layer 4 | yes | yes | |
| 2.6 | ReductiveGroups §7i.1 | yes | yes | regular characters |
| 2.6 | RepresentationTheory/InductionRestriction Layer 2 | yes | yes | |
| 2.6 | RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §2.1 | yes | yes | comparison only |
| 3.1 | RepresentationTheory/InductionRestriction §§7.2, 7.5 | yes | yes | factor-set convention and the `Q₈` Check are there |
| 3.2 | RepresentationTheory/InductionRestriction §7.5 | yes | yes | tensor factorization |
| 3.3 | RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | |
| 3.4 | ModularCharactersAndBlocksPartII §§6.3, 6.4 | yes | yes | |
| 3.5 | ModularCharactersAndBlocksPartII §1.1 | yes | yes | `(s·χ)(g) = χ(s⁻¹•g)`, the action of Conventions item 1 |
| 3.5 | ModularCharactersAndBlocksPartII Layer 1 | yes | yes | |
| 3.6 | ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2 | yes | yes | the `A₅` Check of §9.2 reads `4 = 4` |
| 3.6 | RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | |
| 3.7 | FiniteGroupInvariants §1.5 | yes | yes | quasisimple groups |
| 3.7 | ModularCharactersAndBlocksPartII §§6.3, 6.4, 9.2 | yes | yes | |
| 4.1 | ReflectionInvariantTheory Layer 2 | yes | yes | |
| 4.2 | McKaySkewGroup §§3.1, 3.2 | yes | yes | the action on the tensor algebra is in §3.2; §5.1 is not cited (R02) |
| 4.2 | ReflectionInvariantTheory Layers 2 and 3 | yes | yes | |
| 5.1 | RepresentationTheory/QuiverRepresentations Layer 0 | yes | yes, in the unit this package adds | C01 |
| 5.2 | ZigzagPreprojective §6.1 | yes | yes | `d(a*) = ∂_a W` |
| 5.3 | RepresentationTheory/QuiverRepresentations Layer 0 | yes | yes, in the added unit | C01 |
| 5.3 | DonaldsonThomasTheoryDictionary §4.2 | yes (open head) | yes | `kQ/(∂_a W)` at its line 754 |
| 5.4 | RepresentationTheory/QuiverRepresentations Layer 0 | yes | yes, in the added unit | C01 |
| 5.6 | RepresentationTheory/QuiverRepresentations Layer 0 | yes | yes, in the added unit | C01 |
| 5.7 | RepresentationTheory/QuiverRepresentations Layer 0 | yes | yes, in the added unit | C01 |
| 5.8 | ClusterAlgebras §1.1 | yes | yes | matrix mutation |
| 6.1 | SpringerResolutionAndCharacteristicCycles §§8.1, 9.1, 9.2 and 9.4 | yes | yes | for smooth separated varieties, as §6.1 uses them |
| 6.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes | `Λ ∈ {ℚ, ℂ}`; §6.1 says so |
| 6.1 | EnhancedDerivedSheaves §0.1 | yes | yes | |
| 6.1 | EnhancedDerivedSheaves E5:presentability.1 | yes | yes | |
| 6.1 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | |
| 6.1 | EtaleDualityAndPerverseSheaves Layer 2 | yes | yes | |
| 6.2 | QuasicoherentSheavesOnPrestacks §2.1 | yes (open head) | yes | |
| 6.2 | QuasicoherentSheavesOnPrestacks Layer 7 | yes (open head) | yes | |
| 6.2 | SchemeAndStackFoundations §§1.19, 1.21 | yes | yes | |
| 6.2 | EnhancedDerivedSheaves E3.1 | yes | yes | |
| 6.2 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |
| 6.2 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | |
| 6.3 | SpringerResolutionAndCharacteristicCycles §8.5 | yes | yes | |
| 6.3 | EtaleCohomologyFoundations §F.2.3 | yes | yes | |
| 6.3 | SchemeAndStackFoundations §§1.19 and 1.22 | yes | yes | |
| 6.4 | ReductiveGroups Layers 7 and 7b | yes | yes | |
| 6.4 | SchemeAndStackFoundations §1.21 | yes | yes | |
| 6.4 | SpringerResolutionAndCharacteristicCycles §2.1 | yes | yes | |
| 6.4 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | `Rf_!` on stacks of finite type |
| 6.5 | MixedHodgeModulesAndIrregularHodgeTheory §2.3 | yes | yes | unit `δ_0` |
| 6.5 | FormalConnectionsOpers §§3.1, 3A.5 | yes | yes | |
| 6.5 | GlobalShtukasAndFunctionFieldLanglands §1.7 | yes | yes | the `𝔾_m` Check is in §1.7, not §1.5 as filed |
| 6.5 | GeometricRepresentationCategories §1.1 | yes | yes | comparison only |
| 6.5 | ReductiveGroups §6A.4 | yes | yes | |
| 7.1 | FormalConnectionsOpers §§3.1, 3A.5 | yes | yes | |
| 7.1 | GlobalShtukasAndFunctionFieldLanglands §§1.1, 1.7 | yes | yes | |
| 7.1 | KloostermanSheavesAndBesselIsocrystals §1.3 | yes | yes | |
| 7.1 | GeometricSatakeAndFusion §2.4 | yes | yes | |
| 7.1 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | `Bun_G` for a quasi-split reductive group over the curve |
| 7.2 | ReductiveGroups Layer 7b | yes | yes | |
| 7.2 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| 7.3 | GlobalShtukasAndFunctionFieldLanglands Layer 0 | yes | yes | |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| 7.4 | NilpotentOrbits Layer 1 | yes | yes | |
| 7.4 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| 7.4 | GlobalShtukasAndFunctionFieldLanglands §0.1 | yes | yes | |
| 7.5 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes (open head) | yes | |
| 7.5 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |
| 7.6 | QuasicoherentSheavesOnPrestacks §2.2 | yes (open head) | yes | |
| 7.6 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |
| 7.6 | AutomorphicGaloisRepresentationsPartII AG2.6.13 | yes | yes | comparison only |
| 7.7 | VirtualFundamentalClass §0.2 | yes | yes | |
| 7.7 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| 7.8 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes (open head) | yes | |
| 7.8 | EnhancedDerivedSheaves E5:presentability.1 | yes | yes | |
| 7.8 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |
| 7.8 | LanglandsParameterStacks §§1.16, 1.17 | yes | yes | the operators `H¹(L^∨) → Ext²` are in §1.17 |
| 7.9 | EnhancedDerivedSheaves E5:presentability.3 | yes | yes | |
| 7.9 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | |
| 7.10 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 and 7.4 | yes (open head) | yes | |
| 7.10 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |

Source locators opened and found to bear the README's statement: Lus03 §3.2, §10.3, Lemma 10.4,
Proposition 13.8, §15.1, §19.1, Proposition 19.2 (b)–(e), §20.1 (c), §§20.2–20.4, Proposition 20.6,
Corollary 20.7, Proposition 20.14 (a), §20.15 with (a), Lemma 20.18; DWZ08 Definitions 2.1, 2.2,
2.5, (2.4), Proposition 2.4 and the paragraph before it, Definitions 3.1, 3.2, 3.4, Propositions
3.3, 3.5, 3.7, Example 3.6, (4.1), Definitions 4.2, 4.3, Propositions 4.4, 4.5, (4.4), Theorem 4.6,
Lemmas 4.7, 4.8, Propositions 4.9, 4.10, Lemmas 4.11, 4.12, Definition 4.13, (5.1)–(5.9), Theorem
5.2, Corollary 5.4, Definition 5.5, Definition 6.10, Corollary 6.11, Definition 7.2, Proposition
8.1, (8.1), Example 8.5 (DWZ08 fixes an arbitrary field in §2, so Theorem 4.6 is cited at the right
generality); BDT20 §3 (Dynkin cocharacters), Lemma 3.6, §4.1, Definition 4.2, Definition 6.1, Lemma
6.3, Remark 6.4, Lemma 6.5, (6.4), Definition 6.6 and the paragraph after it; Spa25 Theorem B,
§§2.1, 2.2, 2.4, 2.6, (2.1), (2.4), (2.6)–(2.10), Definitions 3.1 and 3.10, Proposition 3.11;
Ruh22 §1.1, Definitions 1.1, 1.2, 1.6, 1.8, 1.9, 1.11, Theorem 1.3, Lemma 1.4, Remark 1.7; Ruh25
Definition 9.1, Remark 9.2; CS26 the statement of the inductive condition in its introduction; EM10
§§2.2, 2.5, Proposition 3.2, Remark 3.3, Example 3.4, Proposition 3.5; BAL24 §2.3; BW25 Notation
2.6, Definition 2.7, Remark 2.8, Definition 3.1, Definition 4.3, Remark 4.4, Theorem 4.5; FR25
§§2.2.1–2.2.4, 2.4.1, 2.4.2, 2.5.1, Example 2.5.1.1, §§2.6.1, 2.6.2, 2.7.1, 5.1.1, 5.2.1, Remark
1.2.7.1; DG16 §0.2.3, Remark 0.2.9, §0.3.1, Theorem 0.3.4, §0.4.1, §1.4.1; AGKRRV §§1.1.1, 1.2.3,
1.2.4, 1.2.8, 1.2.9, 1.4.2, Example 1.4.3, Main Theorem 1.4.5, Lemma 4.1.4, Example 4.1.5,
Proposition 4.1.8, §8.4.9, §§14.1.2, 14.1.3, 14.3.3, Main Theorem 14.3.2, §E.2.6, §§E.5.4–E.5.6,
§F.6.1, §F.6.3, §F.8.1, §H.1.2; AG15 §8.2.11, Corollaries 8.2.8, 8.2.12, Remark 8.2.13, Corollary
9.2.7, §§10.1.1, 12.2.1 and the headings of the other fifteen locators; GLC1 (1.1), Remark 1.1.6,
Theorem 1.2.4, §1.2.5; Ber17, Ber21, Bei16 and Gec17 by the headings of their locators only.

Filed text: 28 sections compared; departures: R02 (the scope paragraph's assignment of the rank-one Cherednik algebras to McKaySkewGroup). The rows `corrected: F02`, `corrected: F03` and `corrected: F01` of the earlier reports (reduced part with loops, sheaves with nilpotent singular support, convolution of D-modules) were checked against the README and stand; the locator `GlobalShtukasAndFunctionFieldLanglands §1.5` of the filed convolution Check is carried as §1.7, where the Check is.

## Not verifiable

- The uniqueness half of the splitting theorem with loops (§5.7, step (iii)): I checked the
  statement on instances and the reduction of the trivial summand to the isometry class of the
  nondegenerate part of `W^{(2)}`, but did not rework DWZ08 Propositions 4.9 and 4.10 with loops
  line by line. I found no published proof for several vertices; BW25, Theorem 4.5, treats one
  vertex over `ℂ` by reference to DWZ08.
- DM20, GM20, Car85 and Lus84 are cited by locator without text (recorded as uncertified); their
  locators, and those of Lus14, CG24, EG02, LNY24, RY24 and FGV01, were not opened.
- The statements of Ber17 and Ber21 behind §6.5 and §7.9 (Theorem 4.2.4 of Ber17 on coinvariants,
  the tempered projector) were located by heading and not read in detail.
- No Lean was run in this pass, so elaboration rests on the elaborated types recorded for the
  twelve declarations at this head.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "12b470cfc50d91c530c26606811995dac0ebf20b", "job": "RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
