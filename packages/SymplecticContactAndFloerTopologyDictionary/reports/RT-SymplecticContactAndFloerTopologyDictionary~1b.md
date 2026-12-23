<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43469#issuecomment-7976264051 -->
Red team round 1 pass b (claude) of b42f57c

Verdict: needs_changes

**Source independence:** 16 passages compared with 13 sources, none shared (the closest are §6.1 beside EHK16 Definition 1.1 and §10.1 beside Man03 §5, definitions with the same conditions in the same order, longest common run seven words); largest share KMOS07, 31 of 246 citations; contents compared with KMOS07 §4: independent (§§8.1, 8.2, 9.4 have no counterpart there, its §§4.3, 4.4, 4.6 have none here, the functional precedes the blow-up here, and the order configuration, functional, gradient, trajectories, complexes is forced by the Needs lines of §§8.4, 9.1, 9.2, 9.3).

**Research link:** Layers 1–3 state the notions of Abbondandolo–Benedetti–Edtmair 2025, Haim-Kislev–Ostrover 2026 and McDuff–Siegel 2025; Layers 5–6 those of Casals–Gao 2024; Layers 8–10 those of Konno–Lin–Mukherjee–Muñoz-Echániz 2026 and Kang–Park–Taniguchi 2026. Rests on the README's references and the sources read.

**Scope:** mainstream mathematics — ellipsoid values: Ekeland–Hofer (Math. Z. 203, 1990) and Artstein-Avidan–Ostrover (IMRN 2014); the functional and the boundary-stable exclusion: Kronheimer–Mrowka–Ozsváth–Szabó (Ann. of Math. 165, 2007). Venues as the README lists them, not checked at publishers; no cited author is the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) §6.2 asserts that surgery data exist for every `L`-compressing disk, on a neighbourhood theorem that neither CotangentLagrangian §4.7 nor PT20 Lemma 4.11 states

   The paragraph "Surgery data exist for every `L`-compressing disk" (README lines 1025–1032) is a
   flat assertion: it is not in the list of cited facts that follows it, and it is not introduced by
   "The section states, to be proved". An implementer therefore reads it as supplied, and the whole
   definition of `µ_D(L)` is empty without it (surgery data are an input of the definition). Its first
   step is a normal form for a pair: a neighbourhood of `D` together with a collar of `∂D` in `L` is
   symplectomorphic to the model, by a map taking `D` to the thimble and `L` to the annulus. The two
   supports given do not state this. CotangentLagrangian §4.7, as it is on main, is Weinstein's theorem
   for one compact Lagrangian embedding `i : Q → M` (a neighbourhood of `i(Q)` is a neighbourhood of
   the zero section of `T*Q`); it says nothing of a second Lagrangian meeting the first cleanly, and
   `D`, a disk with boundary, with a collar of an annulus in a possibly noncompact `L`, is not such a
   `Q`. PT20 Lemma 4.11 (PT20 line 1105) is stated for two mutation configurations of a Lagrangian
   *torus* and a disk; its proof starts from a diffeomorphism of the tori carrying one disk boundary to
   the other, extends it by a symplectic bundle map, moves `D` by a Hamiltonian isotopy and finishes by
   the relative Moser theorem, and the README itself says "stated there for tori". So the step is
   taken from inside a source's proof at another generality and is owned by nothing. I believe the
   statement true (the Lagrangian planes containing `T_pγ` other than `T_pL` form a contractible set,
   so the linear data along `γ` are unique up to homotopy, and the Moser argument is local), but it is
   a theorem with a proof, not a citation. The smallest repair: open the paragraph with "The section
   states, to be proved:" and give the two steps as its statements, (a) the normal form for the pair
   `(D, collar of ∂D in L)`, with its route (linear normal form along `γ`, the tubular extension of
   CotangentLagrangian §4.7 on the collar, a Hamiltonian adjustment of `D`, relative Moser), and (b)
   that a balanced `ℓ₋` with `δ₋` exists inside the neighbourhood `N`; and say of CotangentLagrangian
   §4.7 that it supplies the extension on the collar only. Tested on the instance that shows the gap:
   for `L` a genus-one filling and `D` a compressing disk, `L` is not a torus and not compact, so
   neither cited statement applies as it stands, and (a) is exactly what is then used.

2. **F02** (P2) Two citations of the filed text, SymplecticFieldTheory §6.1 and CombinatorialHeegaardFloer, are not carried

   The filed text (board issue 41461, "Builds on" and the Needs line of "Legendrian contact
   differential graded algebra") cites SymplecticFieldTheory §6.1 (augmentations) and
   CombinatorialHeegaardFloer (grid Legendrian invariants). Neither appears anywhere in the README:
   §5.5 defines augmentations of the Chekanov–Eliashberg algebra with no reference to
   SymplecticFieldTheory §6.1, and Layer 5 defines the Thurston–Bennequin and rotation numbers with no
   reference to CombinatorialHeegaardFloer. Both sections exist on main and concern the same objects:
   SymplecticFieldTheory §6.1 ("Augmentations and the linearized complex") treats an augmentation
   `ε : A → ℚ` of a chain algebra, and CombinatorialHeegaardFloer §3.11 ("Legendrian and transverse
   invariants") records the bidegrees of the grid classes in terms of the Thurston–Bennequin and
   rotation numbers of the grid. A reader of the dictionary is thus not told that a second notion of
   augmentation, and a second use of `tb` and `rot`, live in roadmaps on main, and the filed citations
   are dropped where the filed text is to be followed. The design report lists the first under its
   doubts ("not needed by the definition"); a doubt is reported, and the citation stays. The smallest
   repair, in two sentences. In §5.5, after the sentence on `TauCeti.DGAlgAugmentation`: for `k = ℚ`
   and every `|t_i| = 0`, an augmentation factors through the graded-commutative quotient of §5.4
   (it kills `xy − (−1)^{|x||y|} yx`: both terms have the same degree, and when that degree is `0`
   either `|x| = |y| = 0` and the target is commutative, or `|x| = −|y| ≠ 0` and
   `ε(xy) = ε(x)ε(y) = 0 = ε(yx)`), and after `t_i ↦ ε(t_i)` it is an augmentation of a chain algebra
   over `ℚ` in the sense of SymplecticFieldTheory §6.1; add that section to the Needs line of §5.5 and
   to the contract list. In §5.2 or in "Neighbouring notions": CombinatorialHeegaardFloer §3.11 uses
   the Thurston–Bennequin and rotation numbers of a grid diagram; §5.2 states them for Legendrian
   links. I checked the factorisation above on the unknot over `ℚ` with `ε(t) = −1`, `ε(a) = 0`:
   `a` is odd, `2a² ↦ 0`, and `ε(∂a) = 1 + (−1) = 0`.

**Summary.** Two findings (both P2), four small corrections and five format notes. Every Check of
the README was recomputed and none was found false; the two Lean theorems are true as typed; all 24
library declarations and every supplier citation (81 rows below) resolve. The findings are one existence claim in
§6.2 that no cited section or source supports at the generality stated, and two citations of the
filed text that the package does not carry.

## C01 — The gloss of `TauCeti.IsHZNormalized` in §1.5 drops "of `U`", and read literally it defines a different number

The first bullet of §1.5 (line 207) describes the predicate as "`F ≥ 0`, its support is compact and
lies in the interior of `U`, and `F` vanishes on a nonempty open set". At the pin the last field is
`exists_isOpen_eqOn_zero : ∃ O, IsOpen O ∧ O.Nonempty ∧ O ⊆ W ∧ EqOn F 0 O`
(`TauCeti/Geometry/Symplectic/Capacity/HoferZehnder.lean`): the open set lies in the set for which
`F` is normalized, and the docstring says this is what excludes positive constants. The difference
shows on `M = S² ⊔ S²` with `U` the first sphere: the function equal to a constant `c` on `U` and to
`0` on the other sphere is smooth, nonnegative, supported in `U`, vanishes on a nonempty open set of
`M`, attains its maximum on an open set and has `X_F = 0`, so the gloss admits it for every `c` and
gives `c_HZ(U) = ∞`, while the predicate rejects it and `c_HZ(U)` is the finite value of the sphere.
Write "vanishes on a nonempty open subset of `U`".

## C02 — §2.5 cites GH18 Theorem 1.1 and (1.3) for the agreement of the two families on ellipsoids; the Gutt–Hutchings value is in Example 1.8

In the "Cited facts" paragraph of §2.5 (line 447), "(GH18 Theorem 1.1 and §1 (1.3))" supports "the
`c_k` agree on ellipsoids with the Gutt–Hutchings capacities". GH18 (1.3) is the Ekeland–Hofer
value, quoted from EH90 Proposition 4 (GH18 line 129), and Theorem 1.1 lists the four axioms of the
new capacities with no ellipsoid in it (GH18 lines 181–194). The Gutt–Hutchings value
`c_k(E(a)) = M_k(a)` is Example 1.8, equation (1.12) (GH18 lines 260–287). Cite "GH18 §1, (1.3)
and Example 1.8 (1.12)"; `sources.toml` carries the same locator.

## C03 — "Staircase-shaped" is this roadmap's word, and §3.3 gives the filed name to another notion

§3.3 attributes "staircase-shaped" to MSi25 §1.2. MSi25 §1.2b (MSi25 lines 201–216) describes the
graph for the ball in those terms and calls such graphs infinite staircases; it has no such term.
The filed text (board issue 41461, "Infinite staircase") gives the name "infinite staircase" to the
notion with alternating pieces and an accumulation point; the README keeps that notion whole, under
the new word, and gives the filed name to the weaker notion of CGHMP Definition 1.2 (which I
confirmed at CGHMP line 105). Both notions are stated and the Checks separating them are correct, so
nothing is lost; but a later roadmap that cites "infinite staircase" from this dictionary for a
statement about outer corners gets the notion without corners. It would help to say in §3.3 that
"staircase-shaped" is this roadmap's name, that MSi25 and the literature on the ball use "infinite
staircase" for staircase-shaped functions, and which of the two a consumer should cite.

## C04 — The check "the trivialization twisted by `z` gives `1`" in §4.3 does not say which way the twist goes

In the sixth Check of §4.3 (line 693) the value `1` is right when the section `s_{τ′}` is `z s_τ`,
the form of the Check before it, and is `−1` when the trivialization itself is multiplied by `z`
(then `s_{τ′} = z^{−1} s_τ`). Write "the trivialization whose section is `z` times the product one".

## N01 — In §5.5 the letter `a` in "`ε(a) = 0` whenever `|a| ≠ 0`" must mean every homogeneous element, not only a chord: the next sentences apply it to the `t_i`. Say "every homogeneous element `x`".

## N02 — `P̄(a)` and `B̄(r)` are used from §2.1 on, while §1.1 defines only `Ē(a)` as the closed form; one clause in §1.1 would cover them.

## N03 — The Dependencies paragraph of Layer 10 lists "Layers 8–9", but no section of Layer 10 needs Layer 9 (§10.3 needs §§8.1–8.4 and 10.1–10.2).

## N04 — §§4.1, 8.1 and 10.2 say they belong in CharacteristicClasses, AlgebraicTopology and GeneralizedCohomology, which are on main; the filed rule "the roadmap states that notion too" is followed, and the maintainers may still prefer supplier additions when the text is ported.

## N05 — §6.3 writes `Φ` for the local system and §6.2 writes `Φ` for the symplectic embedding of the surgery data; §6.3 needs §6.2, so the two meet.

## Verified sound

**Counts.** 6 declarations of `Suggested.lean` read (4 definitions, 2 theorems); 39 targets of the
README read, every line; 198 Check bullets read, each one with computable content recomputed (the
table below gives the values) and the others matched to their citation where the source could be
opened: none false, none vacuous for the wrong object; 58 locators opened in 25 sources; 24 pinned
declarations opened (21 Tau Ceti, 3 Mathlib) and 8 Mathlib files confirmed; 81 rows of supplier
citations resolved (table below).

**Declarations of `Suggested.lean`** (context: `{ι : Type*} [Fintype ι]` only; no declaration needs
a further standing hypothesis, and the two theorems carry `ha` and `[Nonempty ι]` in their own
signatures).

| declaration | README | instances and values | result |
|---|---|---|---|
| `closedEllipsoid a` | §1.1 | `n = 1`, `a = 1`: disc of area `1`; `a = (πr², πr²)`: `|z| ≤ r` | areas, as Convention 3 |
| `IsGeneralizedClosedCharacteristic K γ T` | §2.1 | circle `r e^{2πit/T}` on the disc: `γ̇ = i (2π/T)γ`, `Re⟨γ, y − γ⟩ ≤ r|y| − r² ≤ 0`; reversed circle: pairing at `y = 0` is `+(2π/T) r²`, excluded; constant loop excluded by `exists_ne`; `ι` empty: frontier empty, no loop | orientation `J N_K` pinned |
| `closedCharacteristicAction γ T` | §2.1 | circle once: `½ ∫₀ᵀ (2π/T) r² = πr²`; `T` doubled: `2πr²` | as §2.1 |
| `ehzCapacity K` | §2.2 | `Ē(1, 2)`: infimum of `{1, 2, 2, 3, …}` is `1`; no loop: `sInf ∅ = 0` (outside convex bodies) | as §2.2 |
| `exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid` | §2.1 | normal cone is the ray of `∇q`, `Re⟨∇q(z), z⟩ = 2`, so the action is `σ(T) = ∫₀ᵀ s`; `σ(T) = 0` forces `γ` constant on `[0, T]`, hence everywhere by periodicity; closing gives `σ(T)/a_j ∈ ℤ` for some `j` with `z_j(0) ≠ 0`; `Ē(1, √2)`: `ℤ ∩ √2 ℤ = {0}`, only coordinate iterates | true as typed |
| `ehzCapacity_closedEllipsoid` | §2.2 | coordinate circle of index `j₀`: `|z|² = a/π`, period `a`, action `½ · (2π/a)(a/π) · a = a`; lower bound from the theorem above; `ι` empty: both sides `0`, so `[Nonempty ι]` is harmless | true as typed |

Neither theorem follows in one tactic or from one library lemma; nothing in the file mirrors a
Check. The two headline facts not stated are named in the module docstring with the missing carrier,
and the claim there was checked at the pin: `TauCeti.SpinCStructure.halfSpinorBundle` takes
`SpinCStructure F E 4`. No `set_option`, no sorry'd data, no `lemma`.

**Adversarial pass** (one row per statement; "ok" means both sides computed and equal).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Convention 1 | `ω₀(1, i)` on `ℂ` | `Im(1̄ · i) = 1`; `⟨J1, i⟩ = 1` | ok | none |
| Convention 2 | `H = π|z|²` | `∇H = 2πz`, `X_H = −2πi z`, period `1` | ok | none |
| Convention 5 | `∂_x` at `(0, 1, 0)` | `dz − y dx`: `−1`; `dz − x dy`: `0`; pinned `innerProductContactForm`: `c − ⟨p, a⟩ = −1` | ok | none |
| §1.1 `N_k` | `(1, 2)`; ball; cylinder | `1,2,2,3,4,4,5,6,6`; `⌈k/n⌉πr²`; `kπr²` | ok | none |
| §1.2 normalized ⇒ 1-normalized | `E(a)`, `m = min a_j` | `B ⊂ E(a) ⊂` permuted `Z`, so `m ≤ c ≤ m` | ok | none |
| §1.2/§1.4 the capacity `d` | bounded→bounded, bounded→unbounded, unbounded→unbounded, unbounded→bounded | `c_Z ≤ c_Z`, `c_Z ≤ 2c_Z`, `2c_Z ≤ 2c_Z`, impossible (a homeomorphism keeps boundedness); `d(B) = π`, `d(Z) = 2π`, `d(E(a)) = min a_j` | 1-normalized, not normalized | none |
| §1.2 inscribed-ball function | `S(x₁ + iy₁) = 2x₁ + iy₁/2` | `ρ(S(B)) = ½`, so `π ≤ π/4` would follow | not a relative capacity | none |
| §1.3 conformality | `z ↦ √s z` | `B(r) ↪ (M, sω)` iff `B(r/√s) ↪ (M, ω)` | ok | none |
| §1.5 radial Check | `F = f(π|z|²)` | `X_F = 2πf′(y∂_x − x∂_y)`, period `1/|f′| > 1`; `f` exists iff `m < πr²` | ok | none |
| §1.5 definition | `S² ⊔ S²`, `U` one sphere | gloss: `∞`; predicate: finite | gloss imprecise | C01 |
| §1.5 annulus | `a = 1`, `b = 4` in the pinned theorem | `{1 < |w|² < 4}` is `{1 < |z| < 2}`; `c_HZ ≤ 4π` | ok | none |
| §2.1 support-function Check | `γ̇ = Jn` | `⟨−Jγ̇, γ⟩ = ⟨n, γ⟩ = h_K(n) > 0` | ok | none |
| §2.1 ellipsoid, polydisc, invariance | `z_j = e^{2πit/a_j} z_j(0)`; `(e^{2πit}, z₂)`; translation; linear symplectic `A`; scaling | action `T Σπ|z_j|²/a_j = T`; action `π`; added term `½⟨−J∮γ̇, v⟩ = 0`; `J A^{−T} = AJ`; `s²` | ok | none |
| §2.2 sandwich | `K_s ⊂ K′ ⊂ int K`, `K ⊂ int K″ ⊂ K_t` | `s² c ≤ c(int K) ≤ t² c` | ok, given the cited smooth case | none |
| §2.2 Viterbo Check | Gromov width | `(πr²)ⁿ/n! ≤ vol K` | ok | none |
| §2.3 index | free orbit; sphere of `ℂᵏ`; `S¹/(ℤ/2)` | `1`; `k` (`u^{k−1} ≠ 0 = u^k` in `H*(ℂP^{k−1}; ℚ)`); `1` over `ℚ`, `∞` over `ℤ` (`H^{2j}(ℝP^∞; ℤ) = ℤ/2`) | ok | none |
| §2.4 single mode | `x = e^{2πkJt} x_k` | `−Jẋ = 2πk x`, `½∫ = πk|x_k|²`, equal to `½‖x⁺‖² − ½‖x⁻‖²`; stabilizer `ℤ/|k|` | ok | none |
| §2.5 scaling | `H_s(z) = s² H(z/s)` | slope `a` kept; `A_{H_s}(sx) = s² A_H(x)` | ok | none |
| §2.5 ball | `c_k(B)` | `⌈k/n⌉ = ⌊(k + n − 1)/n⌋`, CHLS07 line 294 | ok | none |
| §3.1 | rescaling; `x = 1`; ball | `E(a)/√λ = E(a/λ)`; `c_X(1) = 1/w(X)`; `√x ≤ c ≤ x`; MS12: `Ē(π, πa)`, `Ē(πµ, πµ)` | ok | none |
| §3.2 | `E(1, x)`; `P(1, 1)` | `sup x/(2λ²) = x/(2c_X²)`; balls of area `≤ 1`, volume `≤ ½ < 1` | ok | none |
| §3.3 model | `[2 − 2^{−k}, 2 − 2^{−k−1}]` | `Σ_{k even} 2^{−k−1} = ⅔`, limit `5/3` | ok | C03 (naming) |
| §3.4 | `λω ⊕ ω₀` | `(ℂ^N, λω₀) ≅ (ℂ^N, ω₀)`; monotone in `N` | ok | none |
| §4.1 | disc, `s_∂ = z^d`; conjugate | `d` zeros of index `+1`; `z̄`: index `−1` | ok | none |
| §4.2 | unknot in `S³`; `S¹ × {p} ⊂ S¹ × S²` | one class (`H₂(S³) = 0`); empty (`[α] ≠ 0`) | ok | none |
| §4.3 change of trivialization | `τ′ = ρ^{−1} ∘ τ` on one orbit | `s_{τ′} = ρ s_τ`, so `+1`: agrees with the Check `1 + 1 = 2` of EmbeddedContactHomologyDictionary §3.1 | ok | C04 (wording) |
| §5.1 unknot | `z = ±(1 − x²)^{3/2}` | `y = ∓3x(1 − x²)^{1/2}`; double point at `x = 0`; `(f₊ − f₋)″(0) = −6` | ok | none |
| §5.1 triple point | `0`, `1 + x²`, `2 + 2x²` | second derivatives `2, 4, 2`; chords `1, 1, 2` over `(0, 0)` | ok | none |
| §5.2 | unknot; zigzag | `tb = 0 − 1`, `rot = ½(1 − 1)`; `tb − 1`, `rot ± 1` | ok | none |
| §5.3 degree formula | unknot; front crossing | `1 − 0 + 1 − 1 = 1` (EN18 Example 3.5); upper end on the strand of more negative slope, `I = 1`: `m(a₋) − m(a₊)` (EN18 Remark 3.4) | two independent witnesses | none |
| §5.3 base point | one point, rotation number `ρ` | cusps give `U − D = −2ρ`, so `|t| = −2ρ`: EN18 §3.1 and its own list of corrections | ok | none |
| §5.3 negative controls | two base points; `(x₀ + t³, y₀ − t)` | jumps `−2, 2`, degree `3`; `z = z₀ + y₀(x − x₀) − ¾|x − x₀|^{4/3}` | ok | none |
| §5.4 ideals | `|t|` even; `|t| = 1`; odd `a` | `∂[t, x] = [t, ∂x]`; `−t∂a − (∂a)t`; `[a, a] = 2a²` | ok | none |
| §5.5 unknot | `𝔽₂`; characteristic `≠ 2`; `t = 1` over `ℚ` | `ε(t) = 1`; `ε(t) = −1`; `∂a = 2` a unit | ok | N01 |
| §6.2 model | `X = (−ix, iy)`; `|x| = |y| = a` | `ι_X ω₀ = Re(x̄v₁ − ȳv₂) = dµ`; `λ₀ = ½a² d(φ₁ + φ₂)`; `d(½|w| dθ) = ½|w|^{−1} dA`; period `πε`; `(|x|² + |y|²)² = 4µ² + 4|π|²` | ok | none |
| §6.2 balanced model | `ℓ_±` of the Check | winding `−1` on `Ω₁`, `+1` on `Ω₂(s)`; `∫_{Ω₂(s)}` from `0` to `∞` | ok | none |
| §6.2 existence of surgery data | genus-one filling | neither cited statement applies | unsupported | R01 |
| §6.3 | disc with two marked points; triple `(L, ∂L, P)` | `A_η = v₁/v₂`; `H₀(∂L, P) = 0`, so onto; rank `b + t − 1` | ok | none |
| §7.1 | `ℂⁿ`; `T*M`; symplectization; open disc | `ι_Z ω₀ = λ₀`, flow `e^{t/2}z`; `ι_{p∂_p}(dp ∧ dq) = p dq`; minimum of `s` on a domain contradicts `∂_s` outward; exit in finite time | ok | none |
| §7.2 | energy; dimension | `Σ_i (f_i(x_{i+1}) − f_i(x_i)) = Σ_j (f_{j−1} − f_j)(x_j)`; `k − 2` | ok | none |
| §8.2 | `ω = e₁e₂e₃` | `ω² = (e₁e₂)² e₃² = (−1)(−1) = 1` | ok | none |
| §8.3 | Coulomb projection | `d*(a − dGd*a) = 0`; stabilizer on `S³ ⊔ S³` a circle | ok | none |
| §8.4 gauge change | `h = u^{−1}du` | `¼∫h ∧ (2F + dβ) = ½∫h ∧ F`; `½ (2πi)(−2πi) = 2π²` | ok | none |
| §8.4 gradient | variation `c` | `−½∫c ∧ F_{B^t} = ½⟨c, ∗F_{B^t}⟩`; `β = 2a`: `−½∫a ∧ da` | ok | none |
| §9.2 boundary flow | `λ₁ > λ₂` | `ψ → φ₁` at `−∞`, `φ₂` at `+∞`; normal operator: kernel `0`, cokernel `1` when `λ₁ > 0 > λ₂`, invertible when both positive | ok | none |
| §9.3–9.4 matrices | KMOS07 Definition 4.12 and the maps `i, j, p` | entry by entry at KMOS07 lines 1165–1215 | ok | none |
| §9.4 `S³` | gradings | `ȞM` from `[ξ₋]` up, `ĤM` up to `[ξ₋] − 1`: `j = 0` | ok | none |
| §10.1 | attracting disc; hyperbolic linear flow; fixed points | `S⁰`; `(V⁻)⁺`; `(N/L)^G = N^G/L^G` with the convention for `L^G = ∅` | ok | none |
| §10.2 | `(V_i⁺ ∧ X, q + e_i)`; `(S⁰, 0, ½)` | identity in the colimit; no morphisms | ok | none |
| §10.3 sign | `V = ℝ`, `l = −1` | `ẋ = x`, index `S¹`, desuspended `S⁰` | ok | none |
| §10.3 flat ball | `z^m v` | `D⁺(z^m v) = m z^{m−1}(ρ̂(e₁) + iρ̂(e₂))v = 0` | ok | none |
| §10.3 splitting | `g̃^p = c` | `(z g̃)^p = z^p c = 1`; KPT26 line 408 | ok | none |

**Suppliers.** Every cited roadmap is on main except EmbeddedContactHomologyDictionary, which is
an open pull request placed directly before this roadmap in the merge order and was read at its head
(ad50762). No roadmap of the never-cite list is cited. Dependency check:

```text
depcheck: 86 roadmaps, 346 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against cfe58ee08268 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HeegaardFloer §4.6f | yes | yes | ball, cylinder and `Im⟨v, w⟩ = Σ dx_j ∧ dy_j` |
| 1.2 | HeegaardFloer §4.1 | yes | yes | symplectic foundations |
| 1.3 | HeegaardFloer §4.6f | yes | yes | nonsqueezing, for every `n ≥ 1` |
| 1.4 | HeegaardFloer §4.6f | yes | yes | same |
| 1.5 | DGFloer §6.0 | yes | yes | `ι_X ω = df` |
| 1.5 | DGFloer §6.1 | yes | yes | periodic orbits |
| 1.5 | DGFloer §6.5 | yes | yes | names `contractibleHZCapacity σ W`; its Check gives `c_HZ(B²ⁿ(r)) = πr²` |
| 1.5 | HamiltonianReduction §R1a.4 | yes | yes | common compact support |
| 2.1 | ConvexAnalysisAndDuality §3.7 | yes | yes | normal cone as polar of the tangent cone |
| 2.1 | DGFloer §6.1 | yes | yes | action functional |
| 2.1 | DGFloer §6.4 | yes | yes | closed characteristics of a regular level |
| 2.2 | DGFloer §7.4 | yes | yes | `FC^{<b}(H)` and `c = 0` when `∂_s H_s ≥ 0` |
| 2.2 | DGFloer §7.5 | yes | yes | direct limit over slopes; `SH^{=0}_* ≅ H_{*+n}(W, ∂W)`; ball Check |
| 2.3 | GeneralizedCohomology §5.7 | yes | yes | Borel construction of a torus action; coefficients there are `Hℤ` and `MU`, the rational ones come from AlgebraicTopology |
| 2.3 | CharacteristicClasses §3.0 | yes | yes | first Chern class |
| 2.3 | AlgebraicTopology §2.1 | yes | yes | singular chains |
| 2.4 | DGFloer §6.1 | yes | yes | action functional |
| 4.1 | CharacteristicClasses §2.2 | yes | yes | Euler class and vanishing with a nowhere-zero section (absolute; §4.1 states the relative form) |
| 4.1 | CharacteristicClasses §2.3 | yes | yes | local indices, closed case |
| 4.1 | CharacteristicClasses §3.0 | yes | yes | complex orientation |
| 4.1 | AlgebraicTopology §6.4 | yes | yes | fundamental class of `(S, ∂S)` |
| 4.2 | AlgebraicTopology §2.1 | yes | yes | relative chains |
| 4.2 | ContactGeometry §2.1 | yes | yes | Reeb field |
| 4.2 | EmbeddedContactHomologyDictionary §1.3 | yes (open head) | yes | orbit sets |
| 4.2 | EmbeddedContactHomologyDictionary §1.4 | yes (open head) | yes | weighted links, `H₂(Y, α, β)`, nonemptiness, affine structure, concatenation, in three-manifolds |
| 4.3 | CharacteristicClasses §3.0 | yes | yes | `c₁` |
| 4.3 | EmbeddedContactHomologyDictionary §3.1 | yes (open head) | yes | `c_τ(Z)` for positively transverse weighted links; change of `τ` agrees in sign |
| 5.1 | ContactGeometry §5.3 | yes | yes | Legendrian submanifolds of `J¹Q` |
| 5.4 | DGAInfinity §1.1 | yes | yes | degree `+1`, `TauCeti.IsDGAlgebra` |
| 5.4 | SymplecticFieldTheory §0.3 | yes | yes | over `ℚ` |
| 5.4 | SymplecticFieldTheory §0.5 | yes | yes | signed Leibniz rule, degree `+1` |
| 6.1 | ContactGeometry §4.1 | yes | yes | symplectization; its sign `ω = −dλ` is the one Convention 7 names |
| 6.1 | CotangentLagrangian §2.2 | yes | yes | exact Lagrangians |
| 6.2 | CotangentLagrangian §2.2 | yes | yes | exact Lagrangians |
| 6.2 | CotangentLagrangian §4.7 | yes | no | one compact Lagrangian embedding; the pair normal form is not there (R01) |
| 6.2 | HamiltonianReduction §R1a.1 | yes | yes | Hamiltonian paths, compact case |
| 6.2 | HamiltonianReduction §R1a.4 | yes | yes | common compact support |
| 6.2 | AlgebraicTopology §2.1 | yes | yes | `H₁(L; ℤ)` |
| 6.2 | AlgebraicTopology §6.4 | yes | yes | intersection form |
| 6.3 | SmoothBundlesConnections §B5.2 | yes | yes | holonomy |
| 6.3 | AlgebraicTopology §2.1 | yes | yes | exact sequences of pairs and triples |
| 6.3 | AlgebraicTopology §2.6 | yes | yes | local systems |
| 6.3 | AlgebraicTopology §6.4 | yes | yes | Lefschetz duality |
| 6.3 | ClusterAlgebras §1.1 | yes | yes | exchange matrix with a symmetrizer |
| 6.3 | ClusterAlgebras §1.2 | yes | yes | seeds |
| 7.1 | WrappedFukayaCategoriesDictionary §1.1 | yes | yes | finite type; Checks on `T*ℝ` and the symplectization |
| 7.1 | WrappedFukayaCategoriesDictionary §3.1 | yes | yes | Liouville sectors |
| 7.1 | ContactGeometry §4.1 | yes | yes | symplectization |
| 7.1 | ContactGeometry §4.3 | yes | yes | Liouville collars |
| 7.1 | DGFloer §6.2 | yes | yes | Liouville domains and completions |
| 7.2 | FukayaTheory §2.1 | yes | yes | universal domains (heading read) |
| 7.2 | FukayaTheory §2.2 | yes | yes | the Cauchy–Riemann section (heading read) |
| 7.2 | WrappedFukayaCategoriesDictionary §3.1 | yes | yes | sectors |
| 7.2 | WrappedFukayaCategoriesDictionary §4.1 | yes | yes | stops |
| 7.2 | WrappedFukayaCategoriesDictionary §6.2 | yes | yes | Floer data (heading read) |
| 7.2 | HamiltonianFloerOperations §2.2 | yes | yes | the one-form `K` and `J_z` |
| 7.2 | PseudoholomorphicCurveAnalysis §2.2 | yes | yes | totally real embeddings |
| 7.2 | HeegaardFloer §5.2 | yes | yes | strip complex (heading read) |
| 8.1 | AlgebraicTopology §2.1 | yes | yes | homology |
| 8.1 | AlgebraicTopology §6.4 | yes | yes | Poincaré duality |
| 8.1 | AlgebraicTopology §6.5 | yes | yes | linking forms |
| 8.2 | SpinGeometry §§3.1–3.3 | yes | yes | headings and titles read |
| 8.2 | SpinGeometry §6.1 | yes | yes | Dirac operators |
| 8.2 | FourManifolds §4.1 | yes | yes | Spinᶜ structures (heading read) |
| 8.2 | SeibergWittenTheory §§1.2–1.4 | yes | yes | `c₁(L)_ℝ = [iF_A/(2π)]`, as Convention 8 |
| 8.2 | CharacteristicClasses §3.0 | yes | yes | `c₁(det S)` |
| 8.3 | SmoothBundlesConnections §B4.2 | yes | yes | gauge group |
| 8.3 | SeibergWittenTheory §1.2 | yes | yes | spinor bundles |
| 8.3 | SeibergWittenTheory §4.1 | yes | yes | Sobolev completions |
| 8.3 | SeibergWittenTheory §4.3 | yes | yes | four-dimensional Coulomb gauge |
| 8.4 | SpinGeometry §6.1 | yes | yes | Dirac operators |
| 8.4 | SeibergWittenTheory §1.4 | yes | yes | curvature normalization |
| 8.5 | SeibergWittenTheory §10.1 | yes | yes | real blowup (heading read) |
| 9.2 | HeegaardFloer §2.4 | yes | yes | trajectory charts and Fredholm theory (heading read) |
| 9.2 | SeibergWittenTheory §1.2 | yes | yes | spinor bundles on the cylinder |
| 9.2 | SpinGeometry §6.3 | yes | yes | positive scalar curvature gives zero kernel |
| 9.3 | HeegaardFloer §2.2 | yes | yes | determinant lines (heading read) |
| 10.2 | GeneralizedCohomology §2.4 | yes | yes | stable category |
| 10.2 | GeneralizedCohomology §5.1 | yes | yes | finite spectra and Spanier–Whitehead duality |
| 10.3 | FourManifolds §4.1 | yes | yes | Spinᶜ structures |
| 10.3 | SpinGeometry §§3.3, 6.1, 6.3 | yes | yes | as above |

**Own sections planned as gaps.** §§4.1, 4.2, 8.1, 10.1 and 10.2 are written, each with a Needs
line and a sentence saying where it belongs; `additions.json` has the five records with this roadmap
as supplier; the README holds no gap wording. §4.2 is general (any dimension) and agrees with
EmbeddedContactHomologyDictionary §1.4 in dimension three; §4.1 differs from the relative Euler
number of GraphManifolds §2.4, which is the rational invariant of a Seifert fibration.

**Ownership and duplication.** Searched main and the open heads by object for the Conley index,
Gromov width, Chekanov–Eliashberg algebra, monopole Floer homology, Fadell–Rabinowitz index,
Ekeland–Hofer capacities, Seiberg–Witten Floer homotopy type, Chern–Simons–Dirac functional,
ellipsoid embedding function, Maslov potential, merodromy, relative Euler number and blown-up
configuration space. No second owner. The open BauerFurutaInvariants treats closed four-manifolds
and the representation ring of `Pin(2)`; it does not state the three-dimensional homotopy type.
No name of `Suggested.lean` occurs in another roadmap's Lean file or in the pinned libraries.

**Policy.** The pull request changes only the package folder. No pull-request number, process
narrative, machine path, extraction line number, `lemma` or `set_option` in the README, the Lean
file or the manifest.

**Sources.** Opened and matched: HKO26 Definition 1.1, Theorem 1.3; ABE25 §1 (axioms,
`k`-normalized, "normalized are 1-normalized"); CHLS07 §§2.1, 2.2, 2.3.1, 2.3.2, 3.2; AAO14 §2.3,
Lemma 2.4, Definition 2.6, Proposition 2.7; AAO08 (1.3.1), Theorem 1.3, §2; HK19 Definition 2.1,
§2.3; AK22 Introduction (3), (4), the definition of `c_SH`, the Corollary; GR24 §§1.1, 1.2, 2.2,
Theorem 1.2; GH18 (1.1)–(1.4), Theorem 1.1, Example 1.8; MS12 (1.1); CGHMP (1.1), Definition 1.2;
MSi25 (1.2.3), (1.3.1), Theorem A; CGHM18 §1; Hut14 §§3.1, 3.2, Exercise 3.2; EN18 §§2.1, 2.2, 3.1,
Remarks 3.3, 3.4, Example 3.5, Theorems 3.8, 3.10, §4.1, Remark 4.1; ENS02 §§3.1–3.2 (headings);
Ng03 §§2.2, 2.5 (headings); EHK16 Definition 1.1; PT20 Definitions 4.7, 4.10, 4.18, Lemmas
4.11–4.15, §4.5; CG24 Definition 4.1, §4.4, Remark 4.5; CW Theorem 1.1 (printed pp. 3–4), §1.2
(pp. 3, 5), §3.5 (p. 27), Definition 3.30, Proposition 3.31 (p. 35), §3.9 (p. 36); GPS20 §2.2,
Examples 2.2, 2.3; KMOS07 §§2.4, 4.1, 4.2, Propositions 2.6, 3.1, Definitions 4.4–4.6, 4.12,
Remark 4.5.1, Lemmas 4.10–4.11; LM18 §§3.1–3.5, 4.3–4.7, Definitions 4.3.1, 4.3.3, 4.5.1, 4.5.7,
4.5.8, Proposition 4.5.2, Theorems 3.5.1, 4.5.9, 4.7.1, 1.2.1, (49), (50), (54); Lin18 Chapter 2,
Definitions 1.1–1.2; KLMM26 Definitions 3.6, 3.8, §6.1, Remark 6.1; Man03 §§5, 6, Theorems 1, 4,
Proposition 4, printed pp. 891, 908, 917; Man16 §2.1, Definition 2.7, Lemma 3.6, §§3.2, 3.4; KPT26
§4.1, Definitions 5.1, 5.2. One locator is imprecise (C02).

Filed text: 25 sections compared; departures: R02

On the filed text (board issue 41461), beyond R02: "Infinite staircase" is carried whole under another name (C03); "Lagrangian brane" and
"Lagrangian Floer cochain complex" are carried as citations of WrappedFukayaCategoriesDictionary
§§5.1–5.3, 6.1–6.5, whose Checks cover the filed ones; the rows marked corrected in the package
report were checked against the mathematics (the stabilizer on `S³ ⊔ S³`, the `∂^u_s` term, the
symplectization, which contains no Liouville domain) and stand. The filed Check 4 of "Liouville
manifold" and the filed citation of CotangentLagrangian §2.3 for symplectic embeddings are not
carried for a reason I confirmed: `T*U` over an open `U` is not a sector, and that section states
tangent-image predicates and Lagrangian embeddings, not embeddings of equal dimension.

Source independence: 16 passages compared with 13 sources, none shared (the closest are §6.1 beside EHK16 Definition 1.1 and §10.1 beside Man03 §5, definitions with the same conditions in the same order, longest common run seven words); largest share KMOS07, 31 of 246 citations; contents compared with KMOS07 §4: independent (§§8.1, 8.2, 9.4 have no counterpart there, its §§4.3, 4.4, 4.6 have none here, the functional precedes the blow-up here, and the order configuration, functional, gradient, trajectories, complexes is forced by the Needs lines of §§8.4, 9.1, 9.2, 9.3).

Research link: Layers 1–3 state the notions of Abbondandolo–Benedetti–Edtmair 2025, Haim-Kislev–Ostrover 2026 and McDuff–Siegel 2025; Layers 5–6 those of Casals–Gao 2024; Layers 8–10 those of Konno–Lin–Mukherjee–Muñoz-Echániz 2026 and Kang–Park–Taniguchi 2026. Rests on the README's references and the sources read.

Scope: mainstream mathematics — ellipsoid values: Ekeland–Hofer (Math. Z. 203, 1990) and Artstein-Avidan–Ostrover (IMRN 2014); the functional and the boundary-stable exclusion: Kronheimer–Mrowka–Ozsváth–Szabó (Ann. of Math. 165, 2007). Venues as the README lists them, not checked at publishers; no cited author is the pull request's author.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean was run in this pass; the statements were read, not
  elaborated.
- EH90, FR78, Che02, HZ94 and KM07 are uncertified: Propositions 4 and 5 of EH90 were checked only
  through GH18 (1.3)–(1.4) and ABE25 §1, the rational coefficients of the index and the group
  property of `Γ_H` not at all, and the integral signs of KM07 Definition 22.1.3 not at all.
- STZ19 §§2–3 (comparison only) was not opened; of ENS02, Ng03, Lin18 Chapter 3 §2 and CW §4.5–4.6
  only the headings and the numbered items listed above were read.
- In MSi25 the "full packing" by balls was not found at §1.2; Theorem A carries "full filling".
- The statement of CG24 §1 that the pairs whose merodromies are cluster coordinates are singled out
  as a condition was read at CG24 lines 67–69 only.
- Whether the venues in the reference list are as printed was not checked at the publishers.

## Questions for the author

- §6.2: is the existence of surgery data meant as a target or as a citation? If a source proves the
  normal form for a disk attached cleanly to an arbitrary Lagrangian surface (CG24 §4.4 points to
  Yau's construction, which the manifest does not hold), citing it would settle R01 without a new
  target. I could not open such a source.

## Source issues

- **Misprint** in EN18 at Remark 3.4, printed p. 114: the source says the base-point variable of a component has grading twice its rotation number; it should be minus twice the rotation number, as its §3.1 has for knots; affects nothing; corrected in print at the list of corrections that closes the arXiv version.
- **Error** in EN18 at §3.1, printed p. 112: the source says a nonempty disk space forces the degree of the positive chord minus the degrees of the negative ones to be one; it should add twice the rotation number times the signed number of base-point crossings; affects nothing; corrected in print at the list of corrections that closes the arXiv version.
- **Misprint** in GR24 at §1.2 and §2.2: the source says the Fadell–Rabinowitz index is the largest exponent with nonzero power of the Euler class; it should be one more than that exponent, so that the unit sphere of a k-dimensional complex space has index k; affects nothing.

## For the human reviewers

- **Licence.** The filed text gives the licence class of the sources as unknown; every text read here is the arXiv copy recorded in `sources.toml`, and five works (EH90, FR78, Che02, HZ94, KM07) are cited by locator only.
- **Not tested.** GR24 and CW are cited from arXiv with no journal in the reference list; they carry cited remarks (agreement of two capacity families, the cluster structure), not a headline fact.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b42f57ca364f288d836eb2c94c3dd3af929ad767", "job": "RT-SymplecticContactAndFloerTopologyDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
