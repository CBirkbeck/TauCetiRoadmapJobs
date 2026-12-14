<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34373#issuecomment-7713815989 -->
Red team round 2 pass b (claude) of c7040da

Verdict: needs_changes

**Source independence:** 11 passages compared with 7 sources, none shared (longest common run about 11 words, in the formula-bound definition of `H¹_sc`); largest share kaletha-rigid, about 33 of about 140 citations; contents compared with kaletha-rigid: independent (its §3.1, §§3.2–3.3 with §5.1, and §3.4 with §4 and §5.3 underlie §§1.6, 1.7, 1.8 in the order the *Needs* lines of §1.7 and §1.8 force; the eight layers map onto no run of its sections).

**Research link:** The vocabulary is that of Kaletha (2016) on rigid inner forms and the refined local Langlands conjecture, Hansen–Kaletha–Weinstein (2022) on the Kottwitz conjecture, Gan–Gross–Prasad (2012), and the classifications of Arthur (2013) and Mok (2015); it rests on the README's summary and downstream section and on these sources as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sixth bullet of §1.3 and the `SL₂` Check under it take "`Z(G)` connected" as the condition under which every inner twist is extended pure, and in characteristic p a connected centre need not be a torus

   §1.3 is declared to hold over every nonarchimedean local field ("How to read the build", lines
   44–46; the Characteristic paragraph, lines 100–102), so an implementer must prove the bullet "If
   `Z(G)` is connected, every inner twist underlies an extended pure one" (line 306) in equal
   characteristic, where it is false. Take `F = 𝔽₂((t))` and `G = SL₂`. The centre is `μ₂`, whose
   coordinate ring `F[x]/(x² − 1) = F[x]/(x − 1)²` has one point: it is connected. The inner twists
   of `SL₂` are classified by `H¹(F, PGL₂)`, which has two elements (the split algebra and the
   quaternion division algebra, `Br(F)[2] = ℤ/2`). The extended pure inner twists are classified by
   `B(SL₂)_basic ≅ π₁(SL₂)_Γ = 0` (the fourth bullet of §1.3 with BunGAndNewtonStrata §1.11, which is
   stated there over every nonarchimedean local field), so there is one class and `SL₁(D)` underlies
   none, although the centre is connected. The same happens for `SL_p` over `𝔽_p((t))`. The Check at
   lines 316–317 reaches the right conclusion for the wrong reason: "the centre of `SL₂` is not
   connected" is false in this case. The supplier does not make the mistake: BunGAndNewtonStrata
   §1.44 assumes "`Z(G)` is a connected torus", and the package's own addition to ReductiveGroups
   uses `SL_p` in characteristic p as a test for exactly this phenomenon.

   Smallest repair: in the bullet write "If `Z(G)` is a torus" (connected and smooth), and in the
   Check "the centre of `SL₂` is not a torus". On the witness, `μ₂` over `𝔽₂((t))` is not a torus, so
   the repaired bullet does not apply and the repaired reason is true in every characteristic. The
   label "(connected-centre surjectivity)" for §1.44 in the supplier contracts (line 1270) would
   follow. `SL₂` over `𝔽₂((t))` would serve as a negative-control Check.

One finding (P2), one small correction and two format notes. Read in full this round: the README
(30 sections, Conventions, scope, supplier contracts, references), `Suggested.lean` (a module
docstring and an empty namespace), both supplier additions and `additions.json`.

## Earlier findings at this head

Every remark of round 1 was checked against the text at this head.

- Round 1, pass b, F01 (P2), §1.1 "independent of ψ within its class": **repaired**. The statement
  now reads "unchanged when ψ is replaced by `ψ ∘ Ad(g)` with `g ∈ G_ad(F^sep)`" and adds
  "`Ψ₀(ψ') = Ψ₀(f) ∘ Ψ₀(ψ)`" for an equivalence f (lines 225–229); the first bullet gives the
  reason (lines 231–234) and the last Check carries the witnesses (lines 248–254). Recomputed:
  for `G_m`, `ψ = id`, `f = ψ' = inv`, `ψ' = f ∘ ψ ∘ Ad(1)⁻¹` and `−1 = (−1)·(+1)`; for `GL₃` with
  transpose-inverse, `diag(t₁,t₂,t₃) ↦ diag(t₁⁻¹,t₂⁻¹,t₃⁻¹)` moves B to the opposite Borel, and
  after the longest Weyl element the map on `ℤ³` is `(a,b,c) ↦ (−c,−b,−a)`. §2.3's "depends only on
  … the class of ψ" (lines 600–602) is consistent with the new formula.
- Round 1, pass a C01 and pass b C03, §4.1 and Kaletha's remark on `S♮_φ`: **repaired**. The third
  bullet now says "This departs from the remark of Kaletha, *Rigid inner forms vs isocrystals*,
  §4, p. 13" with the reason (lines 774–777). The remark is at kaletha-rigid-isocrystals lines
  580–582; I recomputed the equality (`x ↦ x⁻¹·Ad(φ(w))(x)` is a homomorphism from the preimage of
  `S_φ ∩ Ĝ_der` to the finite central kernel, so it is trivial on the identity component).
- Round 1, pass a C02 and pass b C01, §3.2 relevance of `(ρ, N)`: **repaired**. The definition is
  at lines 682–684, the statement "φ is `G'`-relevant exactly when `(ρ, N)` is" at line 686, the
  route at lines 693–698, and the *Needs* line lists §§2.1–2.3. Recomputed on `D^×`: the Steinberg
  pair has `ρ(w) = d(w) ∈ T̂ × W_F` but `N = E₁₂ ∉ Lie T̂`, so only `ᴸG` qualifies and both sides are
  relevant; the diagonal unramified pair with `N = 0` lies in `T̂ × W_F` and both sides fail.
- Round 1, pass a C03, §1.6 Check for `F = ℂ`: **repaired** (lines 404–407: `u_{ℂ/ℂ,n} = 1`,
  `u = 1`, `W = Γ = 1`). The forward pointer to §1.7 is marked "of §1.7 below" and creates no cycle.
- Round 1, pass b C02, continuity in the essential-temperedness headline: **repaired** in the
  docstring ("a continuous homomorphism of `W_F`", line 22 of `Suggested.lean`), the Summary (line
  20) and §4.2 (line 805), with the negative-control Check at lines 833–836.
- Round 1, pass b C04, non-decent b in §1.3: **repaired** by the Check at lines 322–327. The
  locator is right (hkw-kottwitz lines 336 and 357, printed p. 9).
- Round 1, pass a N01 (Gross–Reeder page numbers): **repaired** (lines 1302–1304). Pass b N02
  ("cited by locator alone"): **repaired** (the phrase stands only in the References entry, line
  1313). Pass b N03 ("both copies"): **repaired** ("on each `SL₂(ℂ)` factor", line 956). Pass b
  N04 (a Check for §1.1): **repaired** with F01.
- Round 1, pass a N02 and pass b N01 (two adders of ReductiveGroups §9D.10): settled as not
  actionable; the reason holds (N02 below, no change asked).

No repair introduced an error that I could find. The new finding below is in text that round 1
did not change.

## C01 — In §4.2, "essentially tempered if its image in `Ĝ_ad(ℂ)` is relatively compact" does not say whose image

The sentence (lines 805–808) defines temperedness on "the `Ĝ(ℂ)`-coordinate of `φ(W_F)`" and then
essential temperedness on "its image". For an L-parameter of `W_F × SL₂(ℂ)` a reader can take
"its" to be φ, and then the theorem of the section fails: the Steinberg parameter of `GL₂`
(trivial on `W_F`, the identity on `SL₂(ℂ)`) is tempered, so `a = 1` works, but the image of
`φ(L_F)` in `PGL₂(ℂ)` is all of `PGL₂(ℂ)`. The docstring of `Suggested.lean` states the theorem for
homomorphisms of `W_F` and is unambiguous. Write "if the image of `φ(W_F)` in `Ĝ_ad(ℂ)` is
relatively compact".

## N01 — The bullet of §1.6 on `Hom(u_{E/F,n}, Z)^Γ` needs "for E splitting Z"

The right-hand side `Hom(μ_n, Z)^{N_{E/F}}` (line 393) uses the norm of `Gal(E/F)` on
`Hom(μ_n, Z)`, which is defined only when `Γ_E` acts trivially there; Kaletha's (3.3) is stated
for "suitable" `(E/F, n)` (kaletha-rigid lines 482–485). Where the norm is defined the identity
holds (Frobenius reciprocity on `X^*(Z) → ℤ/n[Gal(E/F)]₀`), and the Check under it is correct.

## N02 — ReductiveGroups §9D.10 has a second adder

An open revision of ReductiveGroups adds another unit under the id 9D.10; the second to merge
renumbers its addition and its citations. Settled in round 1; on main Layer 9D still ends at
`### 9D.9`, so the unit carries the next free id. No change asked.

## Questions for the author

- §1.9 defines `λ_b` through κ of BunGAndNewtonStrata §1.11 (for `GL_n` the sum of the slopes, so
  `κ = 1` for the slope-`1/2` class), and §5.3 (c) is compared with Kaletha's isotypy condition
  (kaletha-rigid-isocrystals lines 583–584). I could not decide from the texts whether Kaletha's
  duality and this κ agree or differ by inversion. The `GL₂` Checks of §1.9 and §5.3 fix the
  roadmap's own convention, which is enough for the definitions.

## Headline theorems and `Suggested.lean`

Headlines (README Summary): the Weil–Deligne form (§3.2), the cohomology of Kaletha's group u
(§1.6), essential temperedness (§4.2). None is stated; the docstring names each and what it lacks.
At the pins there is no dual group, no L-group and no group u, so none is statable, and the `GLₙ`
cases on `TauCeti.WeilDeligneParameter` and `TauCeti.ClassFieldTheory.IsBoundedParameter` would be
stand-ins, as the docstring says. The file declares nothing, so there is no padding, no sorry'd
data, no `set_option`, and no elaborated signature to compare (I ran no Lean).

| declaration | section | context | README target | result |
|---|---|---|---|---|
| none (empty namespace) | — | — | the three headlines, named in the docstring as not statable | agrees with README lines 48–50 |

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 norm | `ℚ₃`, `W_ℝ` | `‖Art(3)‖ = 3`, `\|3\| = 1/3`; `‖2‖ = 4`, `‖j‖ = 1`; image of 2 in `ℝˣ` is 4, `\|4\|⁻¹ = 1/4` | holds | none |
| 0.2 `d(w)` | `q = 3` | `diag(a, a⁻¹) e diag(a⁻¹, a) = a² e`, `a² = 3` | holds | none |
| 0.3 not a product | `U(1)/ℝ` | `(c, j)(z, 1) = (c z⁻¹, j) ≠ (z c, j)` | holds | none |
| 0.4 independence of K | x with unipotent part in `Gal(K'/K)` | finite order and unipotent over `ℂ` gives 1 | holds | none |
| 1.1 | round-1 witnesses | see above | holds | none |
| 1.2 automorphisms | `(f, g)`, `z = g z σ(g)⁻¹` | `σ(ψ(g)) = ψ(z σ(g) z⁻¹) = ψ(g)` | in `G'(F)` | none |
| 1.3 isomorphism from g | `f = ψ₂ Ad(g) ψ₁⁻¹` | `σ(f) = ψ₂ Ad(b₂ σ(g) b₁⁻¹) ψ₁⁻¹ = f` iff `b₂ = g b₁ σ(g)⁻¹` | holds | none |
| 1.3 `G_m`, `b = 1, 4` over `ℚ₃` | conjugator in `F_n` | `N(g σ(g)⁻¹) = 1` but `N(4) = 4ⁿ` | holds | none |
| 1.3 connected centre | `SL₂` over `𝔽₂((t))`; `SL_p` over `𝔽_p((t))` | `μ₂` connected; `\|H¹(F, PGL₂)\| = 2`; `B(SL₂)_basic = 0` | false | S01 |
| 1.3 pure to extended pure, characteristic p | `F^nr` imperfect | ReductiveGroupsPartII §RG2.1.1 covers henselian L with Borel–Springer | holds | none |
| 1.4 `B(ℝ, G_m)` | `ν(z) = z^m` | `x(j) x̄(j) = \|x(j)\|² = ν(−1) = (−1)^m`, m even; Newton image `2ℤ`, kernel `H¹ = 0` | `≅ ℤ` | none |
| 1.4 `GL₂/ℝ` | `b = (zI, J)` | `J J̄ = −I = ν(−1)`; `x(jz) = J z̄ = x(z̄ j)`; `J_b(ℝ) = ℍˣ` | holds | none |
| 1.6 `H²` level | `(E, n)`; `ℂ/ℝ` | invariants of `(ℤ/n[Gal(E/F)])₀`: constants c with `[E:F]c = 0`, order `(n, [E:F])`; for `ℝ`, Γ acts trivially on `u_{ℂ/ℝ,n}(ℂ) ≅ μ_n`, `Ĥ⁰ = μ_n/μ_n² = ℤ/(n,2)` | holds | none |
| 1.6 `H¹ = 0` over `ℝ` | level n even | `H¹(ℤ/2, μ_n) = ℤ/2`, killed by `x ↦ x^{m/n}` for `m/n` even | limit 0 | none |
| 1.6 (3.3) | Z of order 3 twisted by a quadratic character, E cubic unramified | left side 0; right side undefined (norm not defined) | defined cases agree | N01 |
| 1.7 split torus | `G_m`, `Z = μ_n` | torsion of `(1/n)ℤ / 0` is 0 | trivial | none |
| 1.7 `GL₂`, `Z = μ₂`, p-adic | sequence (3.5) | `H¹(Γ, GL₂) = 1`, `Hom(u, μ₂)^Γ = ℤ/2`, onto `H¹(PGL₂ × G_m)` of order 2 | bijective | none |
| 1.8 torus duality | `U(1)/ℝ`, `Z = μ₂` | `Ȳ/IY = ½ℤ/2ℤ = ℤ/4`; preimage of `{±1}` under squaring is `μ₄` | bijective | none |
| 1.8 image over `ℝ` | `PGL₃` split | norm on `μ₃` is squaring, onto; kernel of norm on `ℤ/3` is 0; `H¹(ℝ, PGL₃) = 1` | agrees | none |
| 1.8 left kernel | `SU(2)`, `Z = 1` | `\|H¹\| = 2`, `Z(Ĝ) = 1` | kernel is all of `H¹` | none |
| 1.9 `GL₂` slope `1/2` | `b = [[0,1],[ϖ,0]]` | `b² = ϖ`, `val det = 1`, sum of slopes 1 | `κ = 1` | none |
| 2.1 Levi surjectivity | `M° = u M̂_J u⁻¹` | `N_P(M°) ⊇ u(M̂_J ⋊ W_F)u⁻¹` | automatic, harmless | none |
| 2.2 | `U(3)` | `(1, γ)` sends `P̂_{α₁}` to `P̂_{α₂}` | holds | none |
| 2.3 cocharacter route | sum over the Galois orbit | Γ permutes simple roots and fixes J, so pairings stay 0 on J and positive elsewhere | holds | none |
| 3.1 finite values on inertia | cocycle z, open `N ⊂ I_K` with `z(N) = 1` | `z(σ τ) = z(σ) σ(z(τ)) = z(σ)` | constant on cosets | none |
| 3.2 against the pin | `GLₙ` | `conj_N : r w * N * r w⁻¹ = q ^ deg w • N`; `isOpen_ker`; `IsFrobeniusSemisimple` asks degree ≠ 0 only, and degree-0 elements have finite image | Check holds | none |
| 3.2 against siblings | `q = 3` | `ρ(Fr) = diag(√3, 1/√3)` is `r_LP(Fr)` of ExceptionalThetaCorrespondencesForG2 §0.7; for geometric σ, `q⁻¹ N` as in LanglandsParameterStacks §1.13 | agree | none |
| 4.1 `GL₂`, `Z = μ₂` | φ irreducible | `GL₂/μ₂ ≅ PGL₂ × G_m`; `(g, t) ↦ gt` has kernel `±(1,1)`; `S⁺ = μ₂ × ℂˣ` | `π₀ = μ₂` | none |
| 4.1 `S♮` for `GLₙ` | `S_φ = ∏ GL_{m_i}`, multiplicities `d_i`, `g = gcd` | `∏ det_i^{d_i/g}` has connected kernel; scalars map by `z^{n/g}` | onto `ℂˣ` | none |
| 4.2 theorem | `GL₁`: `χ‖·‖^s`; isogeny `Ĝ → Ĝ_ad × Ĝ/Ĝ_der` | `a = ‖·‖^{−s}`; positive parts lift uniquely along `X_*(Z°) ⊗ ℝ ≅ X_*(Ĝ/Ĝ_der) ⊗ ℝ` | holds | none |
| 4.2 definition | Steinberg of `GL₂` | tempered; image of `φ(L_F)` in `PGL₂(ℂ)` unbounded | ambiguous wording | C01 |
| 5.1 `SL₂` | `diag(t, t⁻¹)` | `a ↦ t² a`; `\|Fˣ/Fˣ²\| = 4, 2, 1` | holds | none |
| 5.3 `GLₙ` type (d) | any `Z = μ_k` | kernel of `Ĝ̄ → Ĝ` lies in `Z(Ĝ̄)⁺` and meets every component of `S⁺_φ` | surjective | none |
| 6.1 | principal ψ of `GLₙ` | `Sym^{n−1}(d(w))` has weights `‖w‖^{(n−1)/2−j}` | holds | none |
| 6.2 | split `SO₂` | `O₂` swaps χ and `χ⁻¹` | holds | none |
| 7.1 strings | exponents of one μ | largest e gives a string of length `2e + 1 = b` | unique | none |
| 7.2 unitary parity | Mok, Theorem 2.5.4(a) | pole of `As^η`, `η = (−1)^{N−1}κ` (mok-unitary lines 1494–1498); with `ν_b`: `δ_i = κ(−1)^{N−1−m_i−b_i}` | agrees | none |
| 7.2 Checks | `SO_{2n+1}`, `Sp_{2n}`, `SO₃` | `(+)(−1)^{2n−1} = −`; two orthogonal constituents of multiplicity 1; `ω_μ ω_μ⁻¹ = 1` | hold | none |
| AL.4.1.3 inert factor | `(diag(α), 1) ⋊ Frob` | `e_i ⊗ e_j ↦ ±α_j e_j ⊗ e_i`; blocks give `1 ∓ α_i X` and `1 − α_i α_j X²`; product of both signs `∏_{i,j}(1 − α_i α_j X²)` | holds | none |
| AL.4.1.3 twist | `χ\|_{𝔸_F} = ω` | inert: `α ↦ −α`; split: `χ_w χ_w̄(ϖ) = 1` | exchanges signs | none |
| AL.4.1.3 `m = 1` | `χ χ^c = 1` | `As⁺ = L(χ\|_F)`, `As⁻ = L(χ\|_F ω)` | orthogonal iff `χ\|_F = 1` | none |
| 9D.10 composition | `η ∘ ψ` | `(ηψ)⁻¹ σ(ηψ) = Ad(ψ⁻¹(c_η(σ))) Ad(c_ψ(σ))` | holds | none |
| 9D.10 test | `SL_p`, F separably closed, `t ∉ F^p` | image of `SL_p(F)` in `PGL_p(F)` has determinant in `(Fˣ)^p` | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ClassFieldTheory Layer 9 | yes | yes | the local Weil group |
| 0.3, 0.4 Examples | ReductiveGroupsPartII §RG2.5.1 | yes | yes | *langlands-dual-group*, *galois-action-on-dual-group*, `galoisActionOnPoints_finite`, `galoisAction_unitary` |
| 0.3 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | *l-group*, `WeilLGroup` as `Ĝ(R) ⋊ W` |
| 0.4 | ReductiveGroups §4.1 | yes | yes | Jordan decomposition |
| 1.1, 1.2, 1.7 | ReductiveGroups §9D.10 | addition of this package | yes | equivalence through f, bijection with `H¹(F, G_ad)` |
| 1.1 | ReductiveGroups §7.2 | yes | yes | root datum |
| 1.1 | ReductiveGroupsPartII §RG2.5.1, §RG2.5.2 | yes | yes | *dual-based-root-datum*, *l-group-change-of-pinning* |
| 1.2, 1.4, 1.7 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | yes | yes | nonabelian cohomology of a profinite group |
| 1.3 | BunGAndNewtonStrata §0.6, §1.11, §1.12, §1.13, §1.18 | yes | yes | `c = g b σ(g)⁻¹`; basic bijection with `π₁(G)_Γ`; decent representatives; `J_b`; basic classes |
| 1.3 | BunGAndNewtonStrata §1.44 | yes | no, as cited | the supplier assumes a connected torus (S01) |
| 1.3 | ReductiveGroupsPartII §RG2.1.1 | yes | yes | *steinberg-quasi-split*, henselian case with Borel–Springer |
| 1.4 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | yes | yes | Tate–Nakayama, characteristic 0 (archimedean use) |
| 1.4 | ReductiveGroupsPartII §RG2.1.5; ReductiveGroups §4.3 | yes | yes | `π₁(G)`; tori |
| 1.6 | ArithmeticGaloisDuality §R02.1.2 | yes | yes | Tate's inverse-limit theorem with the `lim¹` term |
| 1.6, 1.8 | ArithmeticGaloisDuality §R02.1.5 | yes | yes | factor-set extensions and their class; Schreier classification and automorphisms; unbalanced products |
| 1.6 | ArithmeticGaloisDuality §R02.4.2 | yes | yes | real and complex places included |
| 1.6 | ClassFieldTheory Layers 5 and 8; ProfiniteCohomology Layer 7 | yes | yes | local invariant and duality, local existence; Shapiro's lemma |
| 1.6, 1.9 | ReductiveGroups §9D.1 | yes | yes | groups of multiplicative type |
| 1.7, 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.9 | yes | yes | surjectivity from a fundamental torus, in its part (b) |
| 1.7, 1.8, 1.9 | EndoscopicTransferAndUnitaryTraceComparison §1.11 | yes | yes | Kottwitz's map; over `ℝ` its fibre over 0 is the image of `H¹(ℝ, G_sc)`, as §1.8 uses |
| 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | yes | yes | Tate–Nakayama for tori |
| 1.8, 1.9, 4.1, 4.2 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | *dual-centre-and-fundamental-group*, *dual-isogenies-and-products* |
| 1.9 | BunGAndNewtonStrata §1.11, §1.18 | yes | yes | κ and the unique basic class with given κ |
| 2.1, 3.2 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | *l-group-levi-subgroup*, `LLevi = M̂(R) ⋊ Γ_K` |
| 2.1, 2.2, 2.3 | ReductiveGroups §7.1, §7.2, §7.3 | yes | yes | Borel pairs; root datum; parabolic subgroups and Levi decompositions |
| 2.2 | FlagVarieties §3.1, §3.2 | yes | yes | unique standard representative; pointwise self-normalization |
| 2.2 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | Galois action on the dual group |
| 2.3 | FlagVarieties §2.2, §3.1 | yes | yes | subgroups containing B; the supplier's own inherited gap there is not this package's |
| 2.3 | ModularCurves §0.5 | yes | yes | effective descent |
| 3.1, 3.3 | LanglandsParameterStacks §0.1 | yes | yes | section equivalence; gauge is conjugation by `inl h` |
| 3.1, 3.2, 4.2 Checks | ExceptionalThetaCorrespondencesForG2 §0.7 | yes | yes | `\|w\| = q^{−deg w}`, `r_LP`, bounded Weil image |
| 3.2 | NilpotentOrbits Layer 2 | yes | yes | Jacobson–Morozov in the group |
| 3.2 Check | LanglandsParameterStacks §1.13 | yes | yes | `q^{−deg}` for the geometric degree |
| 3.3 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | *l-group*: `^LG(R) = Ĝ(R) ⋊ Γ` for every commutative coefficient ring `R`, with `LGroup` the Galois form over `Γ_K` and `WeilLGroup = Ĝ(R) ⋊ W` for a homomorphism `W → Γ_K`; the topology on `Ĝ(Λ)` is not from this section but from the pinned `TauCeti.PointTopology.isTopologicalGroup`, which 3.3 cites separately |
| 3.3 Checks | LanglandsParameterStacks §0.2 | yes | yes | finitely generated `ℤ_ℓ`-submodule; tame unipotent example |
| 4.1 | ReductiveGroups §§3.1, 3.3, 3.5 | yes | yes | closed subgroups, quotients, component group |
| 4.1, 5.3 Checks | ExceptionalThetaCorrespondencesForG2 §0.8; ModularityAndLanglandsExtensions §3.13 | yes | yes | `Sraw`, `Ssplit`; `S_ϱ = π₀(Cent(ϱ)/Z(Ĝ°)^Γ)` |
| 4.2 | ReductiveGroups §4.3 | yes | yes | tori |
| 5.1 | SmoothRepresentationsOfLocalGroups SR.2.3 | yes | yes | *whittaker-functionals*, G quasi-split |
| 5.1 | AutomorphicFormsOnReductiveGroups §§2.6–2.7; ReductiveGroupsPartII §RG2.1.2 | yes | titles and openings read | bodies not reread this round |
| 5.2 | SmoothRepresentationsOfLocalGroups SR.0.4; AutomorphicFormsOnReductiveGroups §2.4 | yes | yes | admissibility; `IrrAdmissible` |
| 6.1 Check, 7.3 | SmoothRepresentationsOfLocalGroups SR.5.2; AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | reciprocity sends a uniformizer to arithmetic Frobenius; `recGL` commutes with contragredients; trivial `GL₂(ℝ)` module check |
| 6.2 | ReductiveGroups §9B.6 | yes | yes | orthogonal groups |
| 7.1 | AutomorphicFormsOnReductiveGroups §§3.2, 4.2 | yes | titles and openings read | bodies not reread this round |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.R.4, §AL.3.7.2 | yes | yes | isobaric sums; multiset with multiplicities and norm twists |
| 7.2 | ModularityAndLanglandsExtensions §3.4 | yes | yes | type by the pole of the exterior or symmetric square |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | addition of this package | yes | the id is free on main (the group ends at AL.4.1.2) |
| 7.2 Checks | ModularityAndLanglandsExtensions §3.8; EndoscopicTransferAndUnitaryTraceComparison §11.0e | yes | yes | parity matching and `∏ ω^{b_i} = η_G` |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, 11.0g–11.0h | yes | yes | the classifications |
| addition 9D.10 | ReductiveGroups §§9D.3–9D.5, 9D.8, Layer 7 | yes | yes | §9D.8 has the automorphism sheaf with inner, outer and pinned interfaces |
| addition 9D.10 | SchemeAndStackFoundations §§1.13–1.16; ModularCurves §0.5 | yes | yes | ReductiveGroups on main already consumes both; neither cites ReductiveGroups as a supplier |
| addition AL.4.1.3 | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.1.2, AL.3.3.8, AL.3.6.1, AL.3.6.3 | yes | yes | Frobenius coset; partial products; `q^{−1/2} < \|α_i\| < q^{1/2}`; simple pole of the self-pair |
| addition AL.4.1.3 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | L-group of `Res_{E/F} GL_m` |

The dependency check gives `depcheck: 24 roadmaps, 108 edges, 0 problem(s)`: no UPWARD or CYCLE
line. Every supplier is on main.

## Verified sound

- Read: 30 README sections with the Conventions, scope and supplier contracts; 0 declarations and
  the docstring of `Suggested.lean`; 2 additions and `additions.json`.
- Targets computed: 43 rows above; one fails (S01), one is ambiguous (C01).
- Locators opened this round: 24. kaletha-rigid (3.2), (3.3), Theorem 3.1, Fact 3.4, Propositions
  3.5 and 3.6, Corollary 3.8 with its Remark, §3.4, Fact 4.1, Lemma 4.2, Theorem 4.8, Fact 5.1,
  Proposition 5.3, Corollary 5.4, §5.4 with (5.7), §5.5 with Lemma 5.7, each on the page given;
  kaletha-rigid-isocrystals §4, p. 13; hkw-kottwitz §2.1–2.2, p. 9; kottwitz-bg-all-fields §1.3.3,
  §§2.3–2.7, §10.2, Definition 10.2 (p. 48), Proposition 10.4, §11.5, §13.4; gross-reeder Lemma 2.1
  and Proposition 2.2 (the group there may be disconnected, as the route of §3.2 needs); mok-unitary
  (2.5.9), the paragraph before Theorem 2.5.4 and Theorem 2.5.4(a), Definitions 2.4.3 and 2.4.5;
  flicker-twisted-tensors, the paragraph after the Theorem on p. 297; ggp section pages 7, 13, 26,
  30, 32; dillery-rigid-function-fields §3 and §7.1.
- Checks tested: about 40 of the README (those of every section with Checks, recomputed or
  compared with the supplier they name) and the 3 of AL.4.1.3; none false apart from the reason
  given in the `SL₂` Check of §1.3.
- Sibling citations: 52 rows above; all resolve on main or to an addition of this package.
- Pinned declarations: every backticked library name resolves at the pins; I opened
  `TauCeti.WeilDeligneParameter` (`isOpen_ker`, `conj_N`), `IsFrobeniusSemisimple` and `special`,
  and the three imported modules exist.
- Ownership, by object on main: inner twists are stated only in characteristic 0
  (EndoscopicTransferAndUnitaryTraceComparison §1.6, cited as the special case); that roadmap,
  GanGrossPrasadUnitaryGroups and ExcursionOperatorsAndSpectralActionPartII use pure, extended pure
  and rigid inner twists and Whittaker data without a section that defines them;
  ModularityAndLanglandsExtensions §5.3 states the conjecture for quasi-split groups and is listed
  in the scope; the signed Asai dichotomy is stated nowhere on main (TwistedAutomorphicDescents
  asks AutomorphicLFunctionsAndLocalFactors for it). Of the open pull requests only the revision of
  ReductiveGroups in N02 bears on this package; ownership against the other open pull requests was
  not checked beyond the overlap list, which names no second plan.
- Additions: §9D.10 follows `### 9D.9` in form and id; §AL.4.1.3 follows `#### AL.4.1.2` in form
  and id; neither has a record line or a gap; every source they cite has its locator in this
  README (§7.2 and the supplier contracts).
- Policy: no pull-request number, no process narrative, no machine path, no `lemma`, every section
  has a locator.

## Not verifiable

- Borel's sections (§3, §8, §10): the source is waived and cited by section.
- Arthur's outline pages and monograph §1.4, Haines §4, Fargues–Scholze Definition VIII.1.1, Mok
  §2.1 and §2.3, Hansen–Kaletha–Weinstein §2.3, p. 12, Kaletha §5.6: not reopened this round;
  round 1 verified most of them and no remark here rests on them.
- Shahidi's theorems behind Flicker's paragraph: text not read. Mok §2.5 (mok-unitary lines
  1475–1490) attributes the nonvanishing of both Asai functions to Shahidi and Goldberg, which is
  what the addition cites.

Source independence: 11 passages compared with 7 sources, none shared (longest common run about 11 words, in the formula-bound definition of `H¹_sc`); largest share kaletha-rigid, about 33 of about 140 citations; contents compared with kaletha-rigid: independent (its §3.1, §§3.2–3.3 with §5.1, and §3.4 with §4 and §5.3 underlie §§1.6, 1.7, 1.8 in the order the *Needs* lines of §1.7 and §1.8 force; the eight layers map onto no run of its sections).

Research link: The vocabulary is that of Kaletha (2016) on rigid inner forms and the refined local Langlands conjecture, Hansen–Kaletha–Weinstein (2022) on the Kottwitz conjecture, Gan–Gross–Prasad (2012), and the classifications of Arthur (2013) and Mok (2015); it rests on the README's summary and downstream section and on these sources as read.

## Source issues

- **Error** in kaletha-rigid at Corollary 5.4, p. 34: the source says the pairing of `H¹(u → W, Z → G)` with `π₀(Z(Ĝ̄)⁺)` has trivial left kernel for every F; it should be trivial on `H¹_sc`, the left kernel on `H¹` being the image of `H¹(F, G_sc)`, nontrivial for `SU(2)` over ℝ; affects a stated result.
- **Error** in kaletha-rigid-isocrystals at §4, p. 13: the source says the quotient of `S_φ` by the image of `[S_φ ∩ Ĝ_sc]°` differs slightly from `S_φ/[S_φ ∩ Ĝ_der]°` when `Z(G)` is disconnected; it should say they coincide as defined there, the two identity components having the same image; affects nothing.

## For the human reviewers

- Scope: the subject is the standard vocabulary of the local and global Langlands programme, with refereed sources (kaletha-rigid, mok-unitary, ggp, gross-reeder, hkw-kottwitz); nothing to flag.
- Licence: gross-reeder and arthur-endoscopic-classification are read from their authors' pages (`sources.toml`); Arthur's pages are those of his outline, and monograph §1.4 is cited without its text.
- Not tested: borel-corvallis is waived and cited by section in eight statements (§§0.4, 2.1–2.4, 3.1, 4.2); they were checked mathematically, not against the text.
- The README departs from two published statements of Kaletha (§1.8, lines 469–473; §4.1, lines 774–777). I recomputed both; a specialist may wish to confirm before they are published as corrections.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c7040dae97afad59b9db58a487c87435a04feea4", "job": "RT-LanglandsParametersAndPacketsDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
