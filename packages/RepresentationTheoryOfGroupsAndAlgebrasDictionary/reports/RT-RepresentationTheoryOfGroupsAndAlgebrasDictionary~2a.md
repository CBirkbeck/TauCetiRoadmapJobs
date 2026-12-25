<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44722#issuecomment-8052671110 -->
Red team round 2 pass a (claude) of 3746e25

Verdict: needs_changes

**Source independence:** 34 passages compared with 8 sources (AG15, Ber17, Ber21, FR25, DWZ08, BDT20, AGKRRV, Gec17), none shared beyond formulas and one-way definitions; largest share DWZ08, 52 of about 270 locators; contents compared with DWZ08: independent (§§5.1–5.3 draw on its §3, §§5.4–5.7 on §4, §5.8 on §5, §5.9 on §7, §5.10 on §§6 and 8, in that order, §§5.11–5.12 on nothing in it, its §§9–13 are absent; the order of §§5.1–5.9 is forced by their *Needs:* lines).

**Research link:** The definitions are those in which Brunat–Dudas–Taylor (2020), Späth (2025), Cabanes–Späth (2026), Ruhstorfer (2025), Boixeda Alvarez–Losev (2024), Casals–Gao (2024), Brown–Wemyss (2025), Li–Nadler–Yun (2024), Raskin–Yang (2024) and Færgeman–Raskin (2025) state their main theorems; rests on the filed text's source list and the README's locators (BDT20 and FR25 opened this round).

**Scope:** mainstream mathematics — representation theory; headline sources DWZ08 (Selecta Math. 14, 2008), Lus03 (CRM Monograph Series 18, AMS, 2003), BW25 (Forum Math. Pi 13, 2025); venues read from the DOIs of the filed text and the README's reference list, not at the publishers. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) §§5.8 and 5.10 cite DWZ08, Theorem 5.2, Corollary 5.4 and Corollary 6.11 for quivers with loops, which DWZ08 excludes, so in that case nothing supports that mutation is well defined

   An implementer of §5.8 with a loop somewhere in the quiver has no proof that `μ_k(Q, W)` does not
   depend on the representative `W` chosen in its cyclic-equivalence class, and the README tells them
   none is owed. §5.8 allows loops away from `k` ("`k` a vertex with no loop and on no oriented
   2-cycle … When `Q` has loops, the reduced part is taken in characteristic `≠ 2`", lines 1256–1263)
   and then states "The right-equivalence class of `μ_k(Q, W)` depends only on that of `(Q, W)`
   (cited: DWZ08, Theorem 5.2 and Corollary 5.4)" (line 1267); §5.10, whose definition of rigidity
   has no restriction on loops, states invariance "under mutation of reduced quivers with potential
   (cited: DWZ08, Corollary 6.11)" (line 1318); the scope section lists "the well-definedness of
   mutation" among the results that are only cited. By Conventions item 8 a "cited" theorem is one
   the literature proves and is no target here. But in DWZ08 a quiver with potential has no loops by
   definition (Definition 4.1, condition (4.1), DWZ08 line 531), and Theorem 5.2, Corollary 5.4 and
   Corollary 6.11 (DWZ08 lines 928, 1076, 1373) are statements about such pairs. Example inside §5.8
   and outside the source: `a : 1 → 2`, `b : 2 → 3`, a loop `x` at `3`, `W = x³`, `k = 2`,
   `char k ≠ 2`. The README itself treats the analogous extension of Theorem 4.6 to loops as a target
   with a route (§5.7), precisely because the source does not cover it. The smallest repair is one
   of two: either restrict the second bullet of §5.8, its third bullet and the mutation clause of
   §5.10 to quivers without loops (the setting of the source, and of §5.9 already), saying that with
   loops the mutation of a chosen representative is defined by §5.7 and its independence of the
   choice is not claimed; or make the loop case a target of §5.8 with its route (the proof of DWZ08,
   Theorem 5.2, through Lemma 5.3, checked without condition (4.1), then §5.7 with loops in place of
   Theorem 4.6), as §5.7 does for the splitting theorem, and change the scope sentence to match. On
   the instance above the first wording asserts nothing about it, and for loop-free `Q` it is DWZ08's
   statement exactly.

**Summary.** Every finding of round 1 is repaired at this head and no repair introduced an error.
The full pass was run again and yields one new finding (P2): §§5.8 and 5.10 cite three theorems
of Derksen–Weyman–Zelevinsky on mutation as "cited" for quivers with loops, which that source
excludes by definition, so in the loop case the well-definedness of mutation has neither a source
nor a target. Three small corrections and one format note follow; none of them blocks. The three
theorems of `Suggested.lean` were tested again on boundary instances and are true as typed; all
supplier citations resolve at the current main and open heads; both mechanical checks are clean.

Source independence: 34 passages compared with 8 sources (AG15, Ber17, Ber21, FR25, DWZ08, BDT20, AGKRRV, Gec17), none shared beyond formulas and one-way definitions; largest share DWZ08, 52 of about 270 locators; contents compared with DWZ08: independent (§§5.1–5.3 draw on its §3, §§5.4–5.7 on §4, §5.8 on §5, §5.9 on §7, §5.10 on §§6 and 8, in that order, §§5.11–5.12 on nothing in it, its §§9–13 are absent; the order of §§5.1–5.9 is forced by their *Needs:* lines).

Research link: The definitions are those in which Brunat–Dudas–Taylor (2020), Späth (2025), Cabanes–Späth (2026), Ruhstorfer (2025), Boixeda Alvarez–Losev (2024), Casals–Gao (2024), Brown–Wemyss (2025), Li–Nadler–Yun (2024), Raskin–Yang (2024) and Færgeman–Raskin (2025) state their main theorems; rests on the filed text's source list and the README's locators (BDT20 and FR25 opened this round).

Scope: mainstream mathematics — representation theory; headline sources DWZ08 (Selecta Math. 14, 2008), Lus03 (CRM Monograph Series 18, AMS, 2003), BW25 (Forum Math. Pi 13, 2025); venues read from the DOIs of the filed text and the README's reference list, not at the publishers. No cited author matches the pull request's author.

## Earlier findings, checked at this head

- **Round 1, passes a and b, F01** (the Check of §1.2 called the coordinate on `T_s` "not
  symmetrizing"): repaired. The Check now reads "is not the canonical trace … In type `A₁` it is
  still a trace with nondegenerate form, the algebra being commutative and the matrix of
  determinant `−1`; in type `A₂` … it is not a trace: `T_t · T_{ts} = c T_{ts} + T_s` has
  coordinate `1` on `T_s`, while `T_{ts} · T_t = T_{tst}` has coordinate `0`" (README lines
  198–204). Recomputed: `T_t T_t T_s = (cT_t + 1)T_s = cT_{ts} + T_s`; `ℓ(tst) = 3`, so
  `T_tT_sT_t = T_{tst}`. True.
- **Round 1, pass a, F02** (rank-one Cherednik algebras owned twice): repaired. §4.2 has the
  bullet "Rank one: … `H_{t,c}` is the Crawley-Boevey–Holland algebra `(T(V) ⋊ W)/([x, y] − z)` of
  McKaySkewGroup §§5.1 and 5.3 for … ordered basis `(x, y)` and the central element
  `z = −t + 2 Σ_{s ∈ S} c(s) s`" (lines 933–938), the `ℤ/2` Check gives `z = −t + 2c·s` (lines
  945–948), and the *Needs:* line, the Layer 4 Dependencies, the scope section (lines 2073–2074
  and 2115–2117) and the supplier entry (lines 2257–2261) cite McKaySkewGroup §§5.1 and 5.3. I
  opened both sections on main: §5.1 pins "the quotient with relation `[x,y]−z=0` for a central
  `z`, with this sign", §5.3 defines `CBHAlgebra V b z` with `x = b 0`, `y = b 1` for a finite
  group. Recomputed: `[y, x] = t − 2Σc(s)s` gives `xy − yx = −t + 2Σc(s)s`; `z` acts by `2c − t`
  and `−2c − t` on the two characters of `ℤ/2`. True, and the filed assignment is carried.
- **Round 1, pass a, F03** (uniqueness of associated projective representations): repaired. §3.1
  now reads "two of them, `P` and `P′`, with the same restriction to `X` differ by a function
  `μ : A/X → ℂ^×` … in general `P′|_X = M P|_X M⁻¹` for an invertible `M`, and `P′` is such a
  multiple of `M P M⁻¹`" (lines 646–650). On the refuting instance (`A = X`, `χ(1) ≥ 2`,
  `P′ = MPM⁻¹`) the second clause applies with `μ = 1`. The pinned
  `TauCeti.IsProjectiveInertiaExtension` has the field `apply_inclusion` fixing the restriction,
  as the sentence says.
- **Round 1, pass a, C01** (six citations of Layer 0 of RepresentationTheory/QuiverRepresentations
  by title where the unit has the id 0.2): not changed, answered with a reason I accept (the
  citation by id resolves only once the unit is in the supplier); it is left for the port. Not
  raised again.
- **Round 1, pass a, C02–C04, N01–N02; pass b, C01–C03, N01–N03**: all applied. Witnesses: the
  docstring of `IsRightEquivalent` says "For finite arrow sets, such a `φ` is automatically
  continuous"; §2.5 defines `π : 𝔤 → 𝔤(λ, −1)` (line 560); the de Rham line of §6.1 reads "`k`
  algebraically closed of characteristic `0`, `e = k`" (AGKRRV line 1099 bears it); §7.3 cites
  "DG16, §1.4.2, after Corollary 1.4.3"; the module docstring of `Suggested.lean` names the §1.1
  facts as standard facts; §5.7 and the scope section call both settings of the splitting theorem
  targets (lines 1194–1197, 2092–2094); the first Check of the added unit uses the unit `1 − x`
  with image `−x`; §4.2 says that BAL24 writes the homogenized family in the exchanged
  convention; TypeAHeckeAlgebras §§1.1 and 1.4 are on the *Needs:* line of §1.2 and in the
  supplier contracts (both sections exist on main; §1.4 states that
  `TauCeti.TypeAHeckeAlgebra.canonicalTrace` is nondegenerate; the pinned
  `canonicalTrace_Tw_mul_Tw` has the conclusion `if v * w = 1 then 1 else 0`, the same
  normalization as §1.2); the Layer 6 Dependencies list every item of the five *Needs:* lines.

## C01 — The reason given for `ε_G = ε_{G*}` in §2.1 computes the rank of `T₀`, not of `G`, unless `T₀` is maximally split

§2.1 defines duality through any `F`-stable maximal torus `T₀` and then justifies
`ε_G = ε_{G*}` by "the transpose of the finite-order part of `F` on `X(T₀) ⊗ ℝ` has a fixed space
of the same dimension" (lines 403–404). The dimension of that fixed space is the `𝔽_q`-rank of
`T₀`. For `GL₂` and `T₀` the nonsplit torus, `F` acts on `X(T₀) = ℤ²` by `q` times the swap, the
fixed space has dimension `1`, and the `𝔽_q`-rank of `GL₂` is `2`. The statement is true; the
argument is right for `T₀` contained in a rational Borel subgroup, and then `T₀*` lies in an
`F*`-stable Borel subgroup because the transpose stabilizes the dual base. Adding "taking `T₀`
maximally split, as one may" makes the sentence prove what it says.

## C02 — §1.3 and §1.4 each rest on the other for the evenness of the order of `D_E` in `v`

The last bullet of §1.3 states `D_E = c_E v^{2a} + …` "with `a = a(E)` of §1.4" (line 228), and
§1.4 defines `a(E)` as half the order of `D_E` in `v`, which is even "by §1.3" (line 249). A
reader cannot tell which of the two is the definition, and §1.3 uses a section its *Needs:* line
does not list and that needs §1.3. Stating the bullet of §1.3 without §1.4 ("the lowest term of
`D_E` in `v` has even exponent `2a` with `a ≥ 0`, Lus03, Corollary 20.7, cited") removes the
circle; §1.4 then names that `a`.

## C03 — The *Needs:* line of §5.10 omits §§5.4 and 5.8, which its second fact uses

The second bullet of §5.10 speaks of right-equivalence (§5.4) and of mutation (§5.8); the line
reads "§§5.1, 5.3, 5.6". Neither addition creates a cycle (§5.8 needs §§5.4 and 5.7).

## N01 — The Dependencies paragraph of Layer 3 lists fewer suppliers than the *Needs:* lines of its sections (for §3.5, ModularCharactersAndBlocksPartII §1.1; for §3.6, ModularCharactersAndBlocksPartII §1.1 and RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1; FiniteGroupInvariants §1.5 is needed by §3.7 only). The *Needs:* lines are right.

## Verified sound

Counts: 12 declarations of `Suggested.lean` read (3 theorems, 9 definitions and instances), every
line of the file; 49 numbered sections of the README and the added unit read in full, every line;
34 source locators opened in 8 texts this round, chosen among those round 1 had located by heading
only or not at all (list below); the Checks of Layers 1–5 and the computational Checks of Layers 6
and 7 recomputed (table below); 87 supplier citations of *Needs:* lines resolved again at the
current main and open heads (table below); 11 pinned declarations reopened.

Mechanical checks. Direction: `depcheck: 125 roadmaps, 579 edges, 0 problem(s)` (no UPWARD, CYCLE
or `moved:` line). Sections: `sections: citations of roadmaps not on main read against the head of
the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610);
QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)` and `sections: 0 finding(s) against
855a292a1c0c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
I ran no Lean. The elaborated types of the twelve declarations were compared with the README
statements: the file has no `variable` line, and `[CommRing R]`, `[DecidableEq W]`, `[Finite V]`,
`[∀ i j, Finite (A i j)]`, `hk`, `h₀`, `h₁` stand in the declarations' own signatures.

Policy: the pull request changes only the package folder (README, `Suggested.lean`,
`additions.json`, the unit, `metadata.toml`, `sources.toml`, reports); no `set_option`, no
`lemma`, no sorry'd data (`directSumPotential` has a real body), no machine path, no pull-request
number or process narrative in the README, the docstrings or the unit; no gap wording;
`additions.json` has one record for each of the two planned statements (the unit 0.2 for
RepresentationTheory/QuiverRepresentations, and §5.11 of this roadmap).

Headline theorems and padding. Headlines of the README: the canonical trace identity (§1.2), the
splitting theorem (§5.7, existence and uniqueness), the corank theorem (§5.12, two clauses), the
generic degrees and families (§§1.3–1.7). The first two and the first clause of the third are
stated; the second clause and the fourth are named in the module docstring with the missing
carriers. None is padding: the pinned library has the trace identity on the type-`A` carrier only
(`TauCeti.TypeAHeckeAlgebra.canonicalTrace_Tw_mul_Tw`), and for `CoxeterMatrix.HeckeAlgebra` it
has `basisTw`, `Tw_mul_Tw`, `T_mul_self`, `reverse` and the regular matrices, but no trace.

The adversarial pass (values computed on each side).

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| `heckeCanonicalTrace_Tw_mul_Tw` | `A₁`, `x = y = s`; `A₂`, `x = t`, `y = ts`; zero ring; infinite dihedral, `x = s`, `y = t` | `τ(cT_s + 1) = 1`, `ss = 1`; `τ(cT_{ts} + T_s) = 0`, `t·ts = s ≠ 1`; `0 = 0`; `T_sT_t = T_{st}`, `0` | true | none |
| §1.1 Schur elements | `M_n(K)` with `tr`, `tr/n`, `n·tr`; `K[S₃]` | `1`, `n`, `1/n`; `6, 6, 3` | true | none |
| §1.2 Check 2 (repaired) | `A₁`; `A₂` | form `(0 1; 1 c)`, `det = −1`; coordinates `1` and `0` | true | none |
| §1.3 generic degrees | `S₃`; `B₂` | `(1+t)(1+t+t²)/(t⁻¹+1+t) = t + t²`; `1 + t(t+1)² + t(t²+1) + t⁴ = (1+t)(1+t+t²+t³)` | true | none |
| §1.3/§1.4 definition of `a` | order of `D_E` in `v` | each section cites the other | circular wording | C02 |
| §1.5 | `B₂`, `Ind_{⟨s⟩}(sgn)`; `j_{W_∅}^W(1)` | `sgn + ρ + ε`, `a = 4, 1, 1` against `1`; regular representation, only `1` has `a = 0`, multiplicity `1` | true | none |
| §1.6 `{1}`, `{sgn}` | link through `J ⊊ S` | `1 ∈ j(E₁)` forces `E₁ = 1_{W_J}`; `a(sgn) = N > N_J` | true | none |
| §2.1 `ε_G = ε_{G*}` | `GL₂`, `T₀` nonsplit | fixed space of dimension `1`, rank of `G` is `2` | statement true, reason imprecise | C01 |
| §2.2 last Check | `PGL₂(q)`, `q` odd | involution of the split torus lies in `PSL₂(q)` iff `q ≡ 1 (4)`, of the nonsplit one iff `q ≡ 3 (4)`: two classes | true | none |
| §2.3 formula | `SL₂`, `s` of order 2 in a split torus | `⟨χ_i, R⟩ = 1`; `ε_Gε_{C°} = (−1)(−1)`; `⟨J, Ind_T^N 1⟩ = 1`; degree `(q²−1)/(2(q−1))` | true | none |
| §2.5 (KD1) | `GL_n`, `u ↦ u − 1` | `(u−1)(v−1)` of weight `≥ 2i`; `φ([u,v]) = [x, y] + (weight ≥ 3i)` | holds with `c_i = 1` | none |
| §2.6 | `GL₂(q)`; positive-weight convention | `q(q−1)²(q+1)`, `(q−1)²(q+1)`; `g ∈ G^F` with `g·λ = −λ` exists (BDT20, Corollary 3.5) | true | none |
| §3.1 (repaired) | `A = X`; `(Q₈, Z, χ)` | conjugate clause, `μ = 1`; `μ` on `Q₈/Z` | true | none |
| §3.3 | `ℓ ∤ |A|`; `(S₃, S₃, 1)`, `(S₃, S₃, sgn)`, `ℓ = 5` | `C_A(1) = A ≤ H`; `≥_c` holds, `≥_b` fails | true | none |
| §§3.5–3.7 and Examples | `A₅`, `ℓ = 2, 5`; `SL₂(5)`, `ℓ = 5` | `4 = 4` twice; `8 = 8`, four faithful on the centre on each side (`2, 2, 4, 6`; two linear, two of degree 2) | true | none |
| §4.1 | `ℤ/2`; `ℤ/3` | `s(α^∨) = λ_s⁻¹ α^∨`; `λ_s = ζ⁻¹, ζ` | true | none |
| §4.2 | `ℤ/2`; `S₂` on `ℂ²`; exchanged convention; rank one | `t − 2cs`; `t − cs`, `cs`; root `α^∨`, coroot `α` with `λ′ = λ⁻¹`; `ab = 2`, `z = −t + 2Σc(s)s` | true | none |
| §5.2 | `x²y`; `abc`; cyclic identity at `v` | `xy + yx`, `x²`; `bc, ca, ab`; both sides cycles at `v` | true | none |
| §5.6 converse | one loop `x²`, char 2; no loops | `2c_{aa} = 0` loses `c_{aa}`; pairings `A_{ij} × A_{ji}` only | true | none |
| §5.7 step (ii) | `λx² + xw` under `x ↦ x − w/(2λ)` | `λx² + xw′ − w²/(4λ) − ww′/(2λ)` using `xw ∼ wx` | formula right | none |
| `exists_isRightEquivalent_directSumPotential` | `V` empty; no arrows; char 2 without loops, `W = ab + ba` | zero algebras, all predicates hold; `B = C = ∅`; `ab + ba ∼ 2ab = 0`, reduced | true as typed | none |
| `isRightEquivalent_of_directSumPotential` | `W` with constant or loop-linear term (no `h₀`, `h₁` in the signature) | `e` forces `W^{(0)} = 0` and `W^{(1)}` without loop terms, since degree-0 and loop-degree-1 commutators vanish; trivial summands: the forms on `k^B` and `k^{B′}` are both the form of `W^{(2)}` modulo its radical | true as typed | none |
| `natCard_arrows_reduced_eq_corank` | `x² + y³`; `x²` in char 2; `d = 0` | `2 − 1 = 1 = |C|`; no decomposition, vacuous; `0 = 0`; in general `d = |B| + |C|` and `rank = |B|`, so no truncation | true as typed | none |
| §5.8 | `A₃` at `2`; 3-cycle at `1`; loop at `3`, `W = x³`, `k = 2` | `[ba]a*b*`; `c(b* + a**[ba]*)`, then `cb*`; outside DWZ08 Definition 4.1 | Checks true; citation exceeds the source | S01 |
| §5.10 | two definitions of rigidity; `abc`; `(abc)²` | `J(W) + {U, U}` is closed (linearly compact summands), so "every cycle" and "every potential" agree; `(abc)^{n−1}a·bc`; dimension `1` | true | none |
| §5.12 | `x² + y³`; `x²y`; `xy + yx` | `1`, `Jac = k[y]/(y²)`; `2`; `C + Cᵀ = (0 2; 2 0)` | true | none |
| §6.1 last Check | `D_{𝔸¹}` | compact and not holonomic, and `Ind(Hol) → D` is fully faithful | true | none |
| §6.4 | `GL₂`, `B` | `2`, `1`, `H*(ℙ¹)` | true | none |
| §6.5, §7.1 | compact objects, Satake | AG15 §12.2.1: compactly generated, convolution preserves compacts; Corollary 12.5.5: `IndCoh_Nilp(Hecke^spec) ≃ Sph` (not the renormalized category) | as cited | none |
| §7.7 | torus; `PGL₂` | `!`-fibre of `exp = O[1]` at `0` is `e` in degree `0`; `dim = 1 − g`, shift `g − 1`; `⟨α_i, 2ρ̌⟩ = 2` gives `Ω` | true | none |
| §7.8 third Check | countable union of points | `∏ e` against `⊕ e` | true | none |
| §7.9 | Ber21 §§1.3.6–1.3.8 | `Ξ` fully faithful left adjoint of the quotient `Ψ`; anti-tempered iff killed by `Ψ` | as cited | none |
| §7.10 | `d + tω` | `(t − t′)ω = d log f`, `f` constant | true | none |
| added unit 0.2 | corner argument; `𝔪ⁿ = (𝔪)ⁿ`; `x ↦ 1 + x` | `f − λe_i` a unit with non-unit image; `f = Σ_p p·g_p` over finitely many paths; `1 − x ↦ −x` | true | none |

Pinned declarations reopened: `CoxeterMatrix.HeckeAlgebra.basisTw`, `.Tw_mul_Tw`, `.T_mul_self`,
`.T_sub_algebraMap_mul_T_add_algebraMap_eq_zero`, `.reverse`
(`TauCeti/GroupTheory/Coxeter/Hecke/`); `TauCeti.TypeAHeckeAlgebra.canonicalTrace`,
`canonicalTrace_Tw_mul_Tw` (`TauCeti/Algebra/TypeAHeckeAlgebra/CanonicalTrace.lean`);
`TauCeti.PathAlgebra.cyclicDerivative` with `cyclicDerivative_ofPath_of_ne` (a path that is not a
cycle has derivative `0`, as §5.2 and `IsTrivialPotential` need) and `cyclicDerivative_mul_comm`;
`TauCeti.IsProjectiveInertiaExtension`
(`TauCeti/RepresentationTheory/Induction/Clifford/Obstruction/Basic.lean`).

The supplier addition (RepresentationTheory/QuiverRepresentations, Layer 0, unit 0.2). On main
Layer 0 ("Layer 0: quivers and path algebras") ends with `### 0.1`, before its Examples; that
README mentions no 0.2 and no completion of the path algebra; the unit is a `###` heading like
0.1, carries `*Needs:*` as 0.1 does, no record line and no gap wording; that roadmap's
`Suggested.lean` has no declaration for Layer 0, so none is owed; the unit is stated for every
finite quiver; its four source locators (DWZ08, Definition 2.2, (2.2), (2.3), §2 with Proposition
2.4) are the ones this README's supplier contract gives.

Ownership. Searched again by object: the Hessian of a power series (RightEquivalenceOfFormalPowerSeries,
an open roadmap outside the merge order, defines `hessian` in its Conventions, as §5.11 says);
the canonical trace (TypeAHeckeAlgebras §1.4, type `A` only); the Crawley-Boevey–Holland algebra
(McKaySkewGroup §§5.1, 5.3, now cited). No second owner; no declaration of `Suggested.lean` has a
fully qualified name of another roadmap.

Supplier citations of the *Needs:* lines, resolved at the current main and at the two open heads.
For the rows marked "opened" I read the section's text this round; for the others I read the
section's heading at the current main and rely for its content on the two round-1 passes, which
read it.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpringerResolutionAndCharacteristicCycles §11.3 | yes | yes | opened: constructs the Weyl Hecke algebra with `(T_s − v)(T_s + v⁻¹) = 0` |
| 1.2 | TypeAHeckeAlgebras §§1.1 and 1.4 | yes | yes | opened: carrier in §1.1, nondegenerate canonical trace in §1.4 |
| 2.1 | ReductiveGroups Layers 7 and 7a | yes | yes | |
| 2.1 | ReductiveGroups §7a.5 | yes | yes | "Rational maximal tori" |
| 2.1 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | "the dual group and its Galois action" |
| 2.1 | DeligneLusztigTheory §1.2 | yes | yes | |
| 2.2 | DeligneLusztigTheory §§1.2, 1.8 | yes | yes | |
| 2.2 | RepresentationTheory/InductionRestriction Layer 5 | yes | yes | Clifford theory over a normal subgroup |
| 2.3 | DeligneLusztigTheory §§1.2, 1.7 | yes | yes | |
| 2.4 | ReductiveGroups Layers 4, 7 and 7b | yes | yes | |
| 2.4 | NilpotentOrbits §§2.1, 2.2 | yes | yes | |
| 2.5 | ReductiveGroups Layer 4 | yes | yes | |
| 2.6 | ReductiveGroups §7i.1 | yes | yes | |
| 2.6 | RepresentationTheory/InductionRestriction Layer 2 | yes | yes | |
| 2.6 | RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §2.1 | yes | yes | comparison |
| 3.1 | RepresentationTheory/InductionRestriction §§7.2, 7.5 | yes | yes | |
| 3.2 | RepresentationTheory/InductionRestriction §7.5 | yes | yes | |
| 3.3 | RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | |
| 3.4 | ModularCharactersAndBlocksPartII §§6.3, 6.4 | yes | yes | |
| 3.5 | ModularCharactersAndBlocksPartII §1.1 | yes | yes | "Conjugate characters and invariant characters" |
| 3.5 | ModularCharactersAndBlocksPartII Layer 1 | yes | yes | |
| 3.6 | ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2 | yes | yes | |
| 3.6 | RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | |
| 3.7 | FiniteGroupInvariants §1.5 | yes | yes | |
| 3.7 | ModularCharactersAndBlocksPartII §§6.3, 6.4, 9.2 | yes | yes | |
| 4.1 | ReflectionInvariantTheory Layer 2 | yes | yes | |
| 4.2 | McKaySkewGroup §§3.1, 3.2, 5.1 and 5.3 | yes | yes | opened: §§5.1 and 5.3 as quoted above |
| 4.2 | ReflectionInvariantTheory Layers 2 and 3 | yes | yes | |
| 5.1 | RepresentationTheory/QuiverRepresentations Layer 0 | yes | yes, in the unit this package adds | opened |
| 5.2 | ZigzagPreprojective §6.1 | yes | yes | |
| 5.3 | RepresentationTheory/QuiverRepresentations Layer 0 | yes | yes, in the added unit | |
| 5.3 | DonaldsonThomasTheoryDictionary §4.2 | yes (open head) | yes | comparison |
| 5.4 | RepresentationTheory/QuiverRepresentations Layer 0 | yes | yes, in the added unit | |
| 5.6 | RepresentationTheory/QuiverRepresentations Layer 0 | yes | yes, in the added unit | |
| 5.7 | RepresentationTheory/QuiverRepresentations Layer 0 | yes | yes, in the added unit | |
| 5.8 | ClusterAlgebras §1.1 | yes | yes | |
| 6.1 | SpringerResolutionAndCharacteristicCycles §§8.1, 9.1, 9.2 and 9.4 | yes | yes | |
| 6.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes | |
| 6.1 | EnhancedDerivedSheaves §0.1 | yes | yes | "0.1 Enhanced derived sheaf categories" (not E0.1) |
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
| 6.4 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | |
| 6.5 | MixedHodgeModulesAndIrregularHodgeTheory §2.3 | yes | yes | |
| 6.5 | FormalConnectionsOpers §§3.1, 3A.5 | yes | yes | |
| 6.5 | GlobalShtukasAndFunctionFieldLanglands §1.7 | yes | yes | |
| 6.5 | GeometricRepresentationCategories §1.1 | yes | yes | comparison |
| 6.5 | ReductiveGroups §6A.4 | yes | yes | "The Levi decomposition: induction and all complements" |
| 7.1 | FormalConnectionsOpers §§3.1, 3A.5 | yes | yes | |
| 7.1 | GlobalShtukasAndFunctionFieldLanglands §§1.1, 1.7 | yes | yes | |
| 7.1 | KloostermanSheavesAndBesselIsocrystals §1.3 | yes | yes | |
| 7.1 | GeometricSatakeAndFusion §2.4 | yes | yes | |
| 7.1 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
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
| 7.6 | AutomorphicGaloisRepresentationsPartII AG2.6.13 | yes | yes | comparison |
| 7.7 | VirtualFundamentalClass §0.2 | yes | yes | |
| 7.7 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| 7.8 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes (open head) | yes | |
| 7.8 | EnhancedDerivedSheaves E5:presentability.1 | yes | yes | |
| 7.8 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |
| 7.8 | LanglandsParameterStacks §§1.16, 1.17 | yes | yes | |
| 7.9 | EnhancedDerivedSheaves E5:presentability.3 | yes | yes | |
| 7.9 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | |
| 7.10 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 and 7.4 | yes (open head) | yes | |
| 7.10 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |

No citation is a list after a singular section sign or a shorthand for another roadmap; every
list of another roadmap's sections carries `§§` or the word "Layers" after the roadmap's full name.

Source locators opened this round and found to bear the README's statement: AG15 §12.2.1 (the
spherical category, its compact generation, convolution preserving compact objects; AG15 lines
4960–4988), §12.2.2, Theorem 12.5.3 and Corollary 12.5.5 (AG15 lines 5176–5194); Ber21 Theorem
1.3.3, §§1.3.6–1.3.11 and Definition 1.3.8 (Ber21 lines 197–232), Example 1.4.4, Remark 2.5.3,
§2.5.4, §2.6; Ber17 §§3.1.1, 3.1.3, 3.3.3, Lemmas 3.4.2, 3.4.3, 3.4.5, §4.2 with Theorem 4.2.4;
FR25 §2.2.3 with its footnote on regular holonomic D-modules, §§2.6.1, 2.6.2, 2.7.1, 10.2.1–10.2.4;
DWZ08 Definitions 4.1 and 4.2, (5.1), (5.2), Theorem 5.2, Corollary 5.4, Definition 5.5,
Corollary 6.11; BDT20 Corollary 3.5 and the paragraph after Definition 6.6 (BDT20 lines
1041–1043); AGKRRV §§1.1.1, 1.1.2, 1.4.2, Example 1.4.3, Main Theorem 1.4.5; Gec17 the Example in
§3.3 (Gec17 line 404), Remark 4.1, Theorem 5.10.

Filed text: 28 sections compared; departures: none. The rows `corrected: F02`, `corrected: F03` and `corrected: F01` of the earlier reports (reduced part with loops, sheaves with nilpotent singular support, convolution of D-modules on the loop group) stand, and so does the row of round 1 that carries the scope paragraph's assignment of the rank-one Cherednik algebras as a citation of McKaySkewGroup §§5.1 and 5.3. The scope paragraph of the filed text (Statement or topic, board issue 41466) lists the splitting theorem among the results "cited or left out"; the package makes it a target in both settings, which the earlier reports record under `corrected: F02` and under the round-1 repair, and which the rule on headline theorems asks for. The filed citations of RightEquivalenceOfFormalPowerSeries and InfinityCategoryTheory are still of roadmaps that are neither on main nor in the merge order, as the package's report records.

## Not verifiable

- The uniqueness half of the splitting theorem with loops (§5.7, step (iii);
  `isRightEquivalent_of_directSumPotential` when the quiver has loops). I checked the trivial
  summand in full (the form of `W^{(2)}` modulo its radical) and, for the reduced summand, that the
  Taylor step `T(c + δ) ∼ T(c) + Σ δ_c ∂_c T + T(δ)` for a quadratic `T` needs no division by `2`;
  I did not rework DWZ08, Propositions 4.9 and 4.10 and Lemmas 4.11 and 4.12, line by line with
  loops. No cited source proves it for several vertices.
- DM20, GM20, Car85 and Lus84 are cited by locator without text (recorded as uncertified); the
  locators into Lus14, CG24, EG02, LNY24, RY24, FGV01 and Bei16 were not opened in this pass.
- Whether RightEquivalenceOfFormalPowerSeries states its Hessian over every field: I read only the
  two lines of it that the search printed.
- No Lean was run; elaboration rests on the recorded elaborated types at this head.

## Source issues

- none

Source independence: 34 passages compared with 8 sources (AG15, Ber17, Ber21, FR25, DWZ08, BDT20, AGKRRV, Gec17), none shared beyond formulas and one-way definitions; largest share DWZ08, 52 of about 270 locators; contents compared with DWZ08: independent (§§5.1–5.3 draw on its §3, §§5.4–5.7 on §4, §5.8 on §5, §5.9 on §7, §5.10 on §§6 and 8, in that order, §§5.11–5.12 on nothing in it, its §§9–13 are absent; the order of §§5.1–5.9 is forced by their *Needs:* lines).

Research link: The definitions are those in which Brunat–Dudas–Taylor (2020), Späth (2025), Cabanes–Späth (2026), Ruhstorfer (2025), Boixeda Alvarez–Losev (2024), Casals–Gao (2024), Brown–Wemyss (2025), Li–Nadler–Yun (2024), Raskin–Yang (2024) and Færgeman–Raskin (2025) state their main theorems; rests on the filed text's source list and the README's locators (BDT20 and FR25 opened this round).

Scope: mainstream mathematics — representation theory; headline sources DWZ08 (Selecta Math. 14, 2008), Lus03 (CRM Monograph Series 18, AMS, 2003), BW25 (Forum Math. Pi 13, 2025); venues read from the DOIs of the filed text and the README's reference list, not at the publishers. No cited author matches the pull request's author.

## For the human reviewers

- The splitting theorem with loops over a field of characteristic other than `2` (§5.7, two theorems of `Suggested.lean`) is in no cited source at that generality: DWZ08, Definition 4.1, excludes loops; BW25, Theorem 4.5, is one vertex over `ℂ`.
- Licence: DM20, GM20, Car85 and Lus84 are cited by locator only (`sources.toml` records them as uncertified); no text was read.
- Not tested: journal venues were taken from the DOIs of the filed text and the reference list; the texts read are arXiv versions.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3746e25be6a833fcece1ded00395bf0ae6813c81", "job": "RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
