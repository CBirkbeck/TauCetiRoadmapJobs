<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41289#issuecomment-7923173965 -->
Red team round 2 pass b (claude) of 6e4c098

Verdict: accepted

**Source independence:** 13 passages compared with 4 sources (StacksEtale 03PO, 04C2, 03QP, 04FZ; LIE08 2.2.1.6, 3.1.1.1 and the proof of 3.1.1.12; OAI26TCD Definition 3.5, Section 3.5.1, Lemmas 5.3, 5.4, 5.5; the docstrings of OAI26lib UniformRankGap/Master.lean), none shared beyond statements the mathematics forces; largest share OAI26lib, 60 of 83 source mentions; contents compared with OAI26lib's folders and with Sections 3–5 of OAI26TCD: independent (no layer maps onto one folder or one section; the order of Layers 5–7 is forced by the needs of §§5.2, 6.3 and 7.2).

**Research link:** Layers 3–7 are the estimates behind the uniform rank gap that OpenAI (2026), The Tate conjecture for divisors in positive characteristic, uses (its Theorem 5.1 and Lemmas 5.3–5.5); §2.7 ties the cochain model to twisted sheaves on `μ_n`-gerbes as in Lieblich (2008). Rests on the README's Summary and on both texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the threshold, regular alphabets and the cochain model are carried by github.com/openai/math (declarations read), which meets the published, personal and importance tests; field: algebraic geometry; §2.7(ii) is the roadmap's own comparison with Lieblich, Compos. Math. 144 (2008), venue from the manifest's DOI.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and two format notes, none blocking. The four
findings of round 1 are repaired at this head and no repair introduced an error. The whole README
(1909 lines, 28 numbered sections, 4 conventions), `Suggested.lean` (35 lines, no declaration), the
eleven units under `additions/` and the Lean file of the regularity unit were read line by line, and
the pass was run again in full: every statement, route and Check was recomputed (table below), the
cited supplier sections were opened on main, and the source locators were checked against the texts.

## Round 1, finding by finding

| round-1 remark | state at this head | witness |
|---|---|---|
| pass a, finding 1 (P1): `L_M = d₁(e)/d₀(e)` presents `M^∨` | repaired | §2.2 now reads "gives the twisted line `L_M = d₀(e)/d₁(e)`, of curvature 1". Recomputed: the section condition `d₁(s) = L_M·d₀(s)` is `d₁(s·e) = d₀(s·e)`, so `V(L_M) = M` by `s ↦ s·e`; on `ℙ¹`, `M = O(1)`, frames `X`, `Y`, `t = Y/X`: `L = 1/t`, `s₁ = s₀/t`, solutions `s₀ = a + bt`, `h⁰ = 2 = h⁰(O(1))`. The Checks of §§2.2, 2.3 and the class-sign Check of §2.7 agree with it (`[g] = −1 mod n` both ways). The route of §2.3(i), `d₁(e)·d₀(e)^{−1}` with `e` a matrix over `C⁰` and sections `e·O^I`, is consistent: for `u = m/e` it gives `d₁(u)/d₀(u) = d₀(e)/d₁(e)`. No other place carries the old ratio. |
| pass a, finding 2 (P2): §0.9 cited for descent of line bundles and sections | repaired | The route of §1.4(ii) now sends `X`, `D`, smoothness and the `σ` to SchemeAndStackFoundations §0.9 and "the line bundles `H_x` and `H`, the sections … the marks with `i < d` … and the equalities" to JacobianChallengePartII §0.0. Opened §0.0 on main: invertible sheaves on a cofiltered limit of qcqs schemes with affine transition maps descend, morphisms between pulled-back bundles descend, finitely many equalities hold at a common stage. JacobianChallengePartII is on main and earlier in the merge order; it stands in the *Needs:* line, the Dependencies paragraph, the scope list and the contracts. |
| pass b, finding 1 (P2): Layer 1 Example claimed boards on any smooth surface with a smooth ample curve | repaired | "A panel over `𝔽̄_p` whose surface `X` and curve `D` are smooth carries boards … The panel is a hypothesis … on `ℙ²` a line gives none". Tested on `ℙ²` with a line: `d = 1 < 2`, no panel, and the bullet claims nothing about it. |
| pass b, finding 2 (P2): §2.8(ii) stated in a stronger form than filed | repaired | "(ii) a tilt synchronised with `Q` transports every level `L` to some level `L′`; moreover `L′` can be taken with the same `N`". The added clause was recomputed: (L2), third clause, with `g := g′^q/Q^*g′`, `n = N`, `L := 1`, `T := c` gives `c′`; `T^*Q^*g′ = Q^*T^*g′ = Q^*g` by synchronisation; `T|_D : D → D` is surjective because `T^{−1}(D) = D_r` has the space of `D`, so uniqueness gives `g′|_D = c′|_D = 1`. |
| small corrections of both passes | repaired | Section-number paragraph ("§6(b)(ii), the supply, is §6.2(iii)"); "(the proof of LIE08 Lemma 3.1.1.12)" (LIE08 lines 340–342); the acyclicity route of the unit 2.27 forms no disjoint union; the shadow-bound bullet and §3.1 in the *Needs:* of §6.3; the finite-locally-free sentence of §2.5 with four Mathlib names, each found at the pin with the statement used; the relabelled Check of §6.4; "algebraically closed field with `n > 1`" in the class-sign Check; "For `(X, L)` polarised" in rule (f) of the unit 1.8. |
| format notes on *Needs:* lines naming added sections by layer and subject | not changed, for a reason that holds | The added sections are not on main, so their numbers do not resolve there; the table "Where the inputs of each section are stated", the Dependencies paragraphs and the contracts give the numbers. The port, which adds the units, is where the *Needs:* lines take the numbers (N02 below). |

No repair introduced a new error: each changed passage was recomputed in the table of the pass.

## C01 — The first Check of §2.8 says "no class is bad anywhere", and badness is a property of a level

A reader looks for a notion of a bad class and finds none: §2.8 defines "`L` is bad at `x ∈ ℤ`" for a
level `L`, by `g^x` having no generic line (the list after the definition of a level, line 827). The
Check (line 864) means that the level `(1, 1, 1)` is bad at no integer, which is true since `1 = curv 1`.
Smallest change: "and it is bad at no `x`".

## C02 — Four ids of the units are also taken by additions of two open pull requests to SchemeAndStackFoundations

The units of this package take SchemeAndStackFoundations §§0.32–0.34 and 2.26. An open revision of
SchemeAndStackFoundations adds sections with the ids 0.32–0.34 (its head was not available to read
here), and the open pull request that adds TwistedBundlesAndHermitianPencils adds a §2.26 of another
subject (the ℓ-adic Kummer sequence and the Tate module of the Brauer group; read at its head). The
second to merge renumbers its addition and its citations. Nothing in the package changes for it now.

## N01 — In the first route bullet of §6.3 the letter `q` has two meanings in one clause

"along `ι_{qA}` with `q = 1`" (line 1469): in `ι_{qA}` it is the scale of the board, in "`q = 1`" the
exponent of §3.1(vii). Writing "with exponent 1 in §3.1(vii)" would remove the clash.

## N02 — At the port the *Needs:* lines can name the added supplier sections by number

Once the units are in their suppliers, "SchemeAndStackFoundations Layer 2 (its section on Godement
cochains on the small étale site)" and the like (24 places) can read `SchemeAndStackFoundations §2.27`
etc., as the Dependencies paragraphs already do.

## Questions for the author

- Unit 2.27, *etaleGodement_cohomology*: `P(X)` is a set one universe above that of `X`, so `G(F)`
  takes values one universe above those of `F`. Is the comparison of `H^q(X, F)` with the cohomology
  of `Γ(X, G^{•+1}(F))` meant after lifting `F` to the larger universe, and is the invariance of
  `H^q` under that lift a stated target somewhere? I did not find it stated and could not decide from
  the text whether a section of SchemeAndStackFoundations already covers it; the unit says only that
  the products lie one universe higher.
- The question of round 1, pass a, on §2.7(iii) stands: SchemeAndStackFoundations §2.15 states its
  comparison with the continuous cohomology of `galoisModule K F`, and `TauCeti.brauerCohomologyEquiv`
  lands in the continuous `H²` of `K^{s×}`; the identification of `galoisModule K 𝔾_m` with that
  module is used in the route of (iii) and I did not open the section that would state it.

## Tables of the pass

### Declarations

| declaration | where | context | compared with | result |
|---|---|---|---|---|
| (none) | `Suggested.lean`, namespace `TauCetiRoadmap.RankGapsOnThickCrosses` | no `variable`, no instance | the docstring names the three headlines as not statable with the missing carriers | agrees with the README |
| `ProjectiveParameterSpaces.IsRegularAt` | Lean file of the unit 1.8 | explicit binders `L`, `M`, `b`; real body | unit 1.8, definition | same: `i > 0`, `n ≥ b`, no shift |
| `ProjectiveParameterSpaces.HasBound` | same | real body, internal Hom into the unit | unit 1.8 | same |
| `exists_generatingSections_of_isRegularAt` | same | `R` Noetherian, `π` proper, `L` ample, all in the signature | 1.8(b) | same; `C : ℕ` chosen before `M`, `b`, `t` |
| `exists_isRegularAt_tensor` | same | as above | 1.8(c) | same; `M` finite locally free, `N` quasi-coherent of finite type |
| `exists_isRegularAt_pullback` | same | two Noetherian rings, two ample bundles | 1.8(d) | same; `C` before `g` and `q`; `ℙ¹`, `g` Frobenius, `M = O(a)`: `−pa − 1 ≤ p(−a − 1 + C)` for `C ≥ 1` |
| `exists_hasBound_pushforward` | same | `f` finite flat, `Y` proper over `R`, `r > 0` | 1.8(e) | same; finite presentation of `f` follows from `Y` locally Noetherian |
| `exists_hasBound_pushforward_iterate` | same | `q ≥ 2`, iterate of the push functor | 1.8(e), iterates | same; `C` before `n` |

No Lean was run in this pass (see Not verifiable).

### Adversarial pass (values computed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 flag | `ℙ²`, coordinates; `(x, y, y)` | common zero `(0:0:1)` for the triple | Check true | none |
| §1.2 rank of `[y : w]` | `ℙ²`, `O(a)`, `a = 1, 2` | `a² = 1, 4`; `a = 1 < 2` no panel; marks exist on the affine `U_z`, the eight points lie in it | true | none |
| §1.3 identity | panel; `Spec k` | rank `1 = 1²`; `𝔪 ≠ 𝔪²` at a closed point of a surface; `0 = 0²` on `Spec k` | true | none |
| §1.3 scale 2 in characteristic 3 | `yw ≠ 0`; point flag `y = 1`, `w = 0` | `(y + w)² − y² − w² = 2yw ≠ 0`; on the point `1 = 1²`, `0 = 0²`, `1 = 1²`, rank 1 ≠ 4 | true | none |
| §1.3 uniqueness of `φ_x` | `Spec 𝔽₃`, `x = 0` | `φ_x = 1` and `2` both send `0 ↦ 0` | true | none |
| §1.3 marked points on a panel | `x = Y² − XZ`, `y = X² − Z²`, `w = X² + Z²`, `p` odd | no common zero (`2X² = 0 ⇒ X = Z = 0 ⇒ Y = 0`); on `D`: `y = s⁴ − t⁴`, `w = s⁴ + t⁴`; points `u⁴ = ±1`, eight, all with `s ≠ 0`; `u ↦ −u` fixes none | true | none |
| §1.3 thickening map | `𝔸²`, char 2, `D = V(u)` | `k[u,v]/(u²)` over `k[v²]`-image: basis `1, u, v, uv`, rank 4; `D → D` rank 2 | true | none |
| §1.4(i) | `e = 0`; `e ≥ 1`; `k = 𝔽_p`, `𝔽̄_p` | identity, not contractive; `𝔪^{[p^e]} ⊆ 𝔪²`; over `k` iff `a^{p^e} = a` on `k` (uses `X` nonempty); rank `p^{2e}` | true | none |
| §1.4(ii) | conic panel over `𝔽̄₃` | `u⁸ = 1` in `𝔽₉`, coefficients in `𝔽₃`: `n₀ = 2`; marks `i ≥ d` not used by a tilt | true | none |
| §1.5(i)–(iii) | `Spec ℚ`, `x = y = w = 1`; `𝔸²` over `𝔽₃`, `t ↦ 2t³` | normalised families `1/2, 1/2, 1/2`, `z = 1`; `φ_x(T^*x) = 2·2t³ = t³` but `T^♮x = 2t³ ≠ t³` | true | none |
| §2.1 identities | Čech picture | `d₀₂d₀ = d₀₁d₀` (factor 0), `d₁₂d₀ = d₀₁d₁` (factor 1), `d₀₂d₁ = d₁₂d₁` (factor 2); opposite naming gives factor 2 against factor 0 | true | none |
| §2.1 `n`-th roots | unit of a stalk of `G(O)` | a unit of a filtered colimit of products of strictly henselian rings has an `n`-th root componentwise | true | none |
| §2.2 `Gerb` and coboundary | `U → X` étale | `Γ(U, G_X(F)) = ∏_{q ∈ P(U)} F_q`, so "locally 1" in `C³` is 1 | true | none |
| §2.3 dual, transpose, vec | charge `g` | `d₀₂(A^{−T}) = g^{−1}d₁₂(A)^{−T}d₀₁(A)^{−T}`; `A^T` reverses the factors; `vec(BXA^{−1}) = (A^{−T} ⊗ B)vec(X)` | true | none |
| §2.4 | `X = ∅` | zero ring; classes equal iff `#I = #J` | true | none |
| §2.5 | `r = 0` (`X = ∅`, `Y ≠ ∅`); identity; two points | rank `0·rank A`, every charge both sides; `f_*A = A`; block sum of rank `2·#I` | true | none |
| §2.6 | `ℙ¹`, `O(−1)`; elliptic curve, `L = O(P)` | ready at `t` iff `t ≥ −1`; regular at 0, not at −1 (`H¹(O(−2)) ≠ 0`), dual at −2; twist: `max(b − t, b + t) = b + \|t\|`; `O(P)` not generated | true | none |
| §2.7(i) | `μ_n`-cochains; `ℙ¹`, `n = 3` | `G^k(μ_n) = μ_n(G^k(O))`; `T ↦ S·T^{−1}` sends the automorphism `u` to `u^{−1}`; root gerbe 1, so `𝒢_g` has `−1 = 2`; `[g] = −[∂S] = 2` | consistent | none |
| §2.7(ii) | `u : T → T′`; `n = 3`, `a = 1`; `Spec k ⊔ Spec k` | `T′ = T·∂u`, `d₁(u^a s) = A·T^{−a}·d₀(u^a s)`; `ζ` acts by `ζ`; ranks `(1, 2)` not represented | true | none |
| §2.7(iii) | `K = ℝ` | `H²(ℤ/2, ℂ^×) = ℝ^×/ℝ_{>0}`, two classes | true | none |
| §2.8 (L1), (L2) | `D → D_2`, `n = 2` | `(1 + ε/2)² = 1 + ε`; `μ_n(O^sh_{Y,f(x)}) → μ_n(O^sh_{X,x})` bijective, residue fields separably closed | true | none |
| §2.8 levels | `N = 1` | only `(1, 1, 1)`; bad at no `x` | true | C01 |
| §2.9 | `q = 2`, `a = (2, −1, −1)`, `(1, −1, −1)` | sums `2`, `0`; charge `(Q^*g)^a(g^q/Q^*g)^a = g^{qa}`; full warp weight `q + q = 2q` | true | none |
| §2.10 | `Spec k`, `P′ = {k^sep}` | projections surjective on sections and quasi-isomorphisms, so cocycles lift | true | none |
| §3.1(ii) | `#α = 1`; empty `α`; curve of genus 1 | `b ≤ b + c`; `#α·b + (#α − 1)C ≤ #α(b + c)`; `O` not regular at 0 when `H¹(O) ≠ 0` | true | none |
| §3.2 | identity; Frobenius of `𝔸¹`, `S` a point | cost 0, bonus 1; `P = Spec k[t]/(t^p)`, bonus of rank `p`; `j^*N₁ = j^*N₂ = U·i^*A` | true | none |
| §3.3(ii), (iii) | recursion `e ↦ x + ⌈e/r⌉`, `r ≥ 2` | `x + ⌈(2x + 2)/2⌉ = 2x + 1 ≤ 2x + 2`; the same one step at a time at the shore | true | none |
| §3.3(iv), (v) | balanced `a` | `f^*Q^*g′ = g^q·curv(c)^{−1} = Q^*g`; spindle charge `g^{a(j₀)}·g^{qΣ_{tw}a}·∏(Q^*g)^{−a} = ` the required one by balance; rank `r^{2#J}` | true | none |
| §4.1 | `n = 0`; `N`-periodic `G_z` | `J` empty, row the unit; finitely many values compatible with charge `g^z` | sound | none |
| §4.2 | `q = 2`, `x = 3`, `c = 0` | `1 + 12n²` against `n³`: `1729 > 1728` at 12, `2029 ≤ 2197` at 13; the absolute Frobenius commutes with `Q`, needs no `k`-linearity for the bounds | true | none |
| §5.1 | `I` or `J` empty; `g = 1`; orders `j, j′` | vacuous; trivial; `j, j′ < b + c_D`, so `j + j′ < d`; `H¹(P(−dD)) = 0` for `d ≥ b + c_X`; `H⁰((P ⊗ P)(−dD)) = 0` for `d ≥ 2b + c_⊗ + c_X`; all implied by `d ≥ 2b + C` | true | none |
| §5.2 | `g = 1`, `A = A′ = O` | sections on every `D_n`; layers `j ≥ b + c` have no sections | true | none |
| Layer 5 Example | `k = 𝔽₃((t))` | `2` a non-square in `𝔽₃`; `v(t) = 1` odd, norms from `𝔽₉((t))` have even valuation; a rational point splits the pull-back | true | none |
| §6.1 | `ℙ¹`, `O(1)` | `O² → O(1)` not injective on fibres; `Hom(O(1), O) = 0` | true | none |
| §6.2(i) | `ℙ¹_{𝔽_{p²}}` over `𝔽_p`; `Spec k` | kernel `(ω^{p^n}, −1)`: `ω^{p^{2n}} − ω = 0`; on a point `Q = id` is contractive and the statement holds | true | none |
| §6.2(ii) | conic `xy = 0`; two points | `H⁰(O) = k`; `(V, W)` split only when zero | true | none |
| §6.3 | `x^{3T}, y^{3T}, z^{3T}`; rank 0 | common zero would force `x = y = w = 0`; `nh^i = 0`; `C` chosen after `A` | true | N01 |
| §6.4 | `ℙ¹_{𝔽₂}` | `X`, `Y`, `X + Y` each vanish at one rational point | true | none |
| §7.1 | pair warp, `s = (0, i)` | `1 − 1 = 0` | true | none |
| §7.2(ii)–(iv), (vi) | `ℙ²`, line, `n = 2`; `A = H^{t−1}` | `1 + 0 = 1`; difference `n·δ`; `h¹_n(A(t)) = h²(A(t − n)) = χ`; `χ(W)/(R² rank A) ≤ χ(V)/R²` | true | none |
| unit 0.32 | `ℤ[t]/ℤ`, `G = ℤ/2`; `𝔸² ∖ 0`; `k[s,t]/(s,t)²` | both sides `𝔽₂[t]`; `k[y] → k[y, y^{−1}]`; dual needs 2 generators | true | none |
| unit 0.33 | `t ↦ t^p`; two points | ideal `(u − t)`, order `p`; diagonal not surjective | true | none |
| unit 0.34 | `𝔸¹`, `k = 𝔽₂(s)` | fibre of dimension 4, basis `1, s, t, st` | true | none |
| unit 1.8 | `ℙ¹`, `O(a)`; iterates | regular at `b` iff `b ≥ −a − 1`; tensor `a + b + 1`; `qd + 2c ≤ q(d + c)` | true | none |
| unit 1.9 | `ℙ²`, `O`; `ℙ¹`, `O(a)` | dual regular at −2; `n ≤ 2 − C`; `n ≤ −(b + 2)` | true | none |
| unit 1.10 | `ℙ²`, `m = 4`; `i = 0`; empty cover | `h²(O(−4)) = 3`, `h²(O(−3)) = 1`; injective by local splitting; kills `H¹` | true | none |
| unit 2.26 | `Spec ℂ → Spec ℝ`; `𝔽₃(t)^sep` | two lifts, `ℤ²`; no lift with the field `k` | true | none |
| unit 2.27 | `Spec k`, one point, `ℤ` | cofaces all the identity: differentials `0, id, 0, …` | true | none |
| units 2.28, 2.29, 2.30 | `ℙ²`, line; `O(−2) → O` on `ℙ¹`; `n = 3`, `i = 2` | `1 + 0 = 1`; `h¹ = 1 ≥ 0`, `χ` difference 2; weight `2`, not `4 = 1` | true | none |

### Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SchemeAndStackFoundations §§0.9 and 0.29 | main | yes | schemes, morphisms and smoothness descend; Frobenius, its rank for smooth morphisms, universal homeomorphism |
| 1.4, 4.1, 4.2, 6.2, 6.3 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles and thickenings) | unit 0.34 | yes | (a) for the isomorphisms, (b) for the cartesian squares, (c)–(e) for fibres and rank |
| 1.4 | JacobianChallengePartII §0.0 | main | yes | line bundles, their morphisms, finitely many equalities |
| 1.5 | SchemeAndStackFoundations §2.5 | main | yes | `G⁰(F) = ∏_x (i_x)_*F_x` |
| 2.1, 2.2, 2.3, 2.7, 2.10 | SchemeAndStackFoundations Layer 2 (Godement cochains on the small étale site) | unit 2.27 | yes | resolution, cohomology, 1-cocycles of sheaves of groups, strict functoriality, point systems, values on `O_X` |
| 2.5, 6.2, 6.3 | SchemeAndStackFoundations Layer 0 (direct images along finite locally free morphisms) | unit 0.32 | yes | base change is Tau Ceti's, cited there; ranks; fibres |
| 2.5, 2.8 | SchemeAndStackFoundations Layer 2 (étale direct images along integral morphisms) | unit 2.26 | yes | lifts of geometric points, finite stalk formula |
| 2.6, 3.1, 5.1, 6.2 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle) | unit 1.8 | yes | (a)–(f) cover §3.1(i)–(vii) |
| 2.7 | AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20 | main | yes | `IsGerbe`, `AbelianBanding`, `gerbeClass` with the root-gerbe Check over an algebraically closed field |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | main | yes | weight by the character `ζ ↦ ζ^i`, noetherian `X`, fppf gerbe; the side is fixed in §2.7 from LIE08 |
| 2.7 | HeightsRationalPointsAndObstructions Layer 2 (direct images of twisted modules) | unit 2.30 | yes | |
| 2.7 | SchemeAndStackFoundations §§2.3 and 2.15 | main | yes | torsors; `etale_galois_comparison` (see the second question) |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | main | yes | equivalence of small étale sites and invariance of `Sheaf.H` |
| 3.2 | SchemeAndStackFoundations Layer 0 (diagonal of a universally injective morphism) | unit 0.33 | yes | sections of such morphisms |
| 3.2, 5.1, 5.2, 6.3, 7.2 | SchemeAndStackFoundations Layer 2 (divisor sequences) | unit 2.28 | yes | both statements |
| 5.1, 5.2, 6.3, 7.2 | AlgebraicModuliForArithmeticGeometry Layer 1 (negative vanishing) | unit 1.9 | yes | rests on SchemeAndStackFoundations §2.20 `cm_serre_duality`, on main |
| 6.3 | AlgebraicModuliForArithmeticGeometry Layer 1 (detection of cohomology on thickenings) | unit 1.10 | yes | (b) and (c) |
| 6.2 | SchemeAndStackFoundations §2.6 | main | yes | `ample_serre_vanishing`, finiteness |
| 7.2 | SchemeAndStackFoundations §2.5 | main | yes | `noetherianSpace_vanishing` |
| 7.2 | SchemeAndStackFoundations Layer 2 (top cohomology) | unit 2.29 | yes | (c) for both inequalities |
| unit 1.8 | AlgebraicModuliForArithmeticGeometry §1.5 | main | yes | `cmRegularity`, for the comparison (g) |
| unit 1.8 | SchemeAndStackFoundations §2.6 | main | yes | finiteness of `H⁰` over the base ring |
| unit 1.8 | SchemeAndStackFoundations Layer 0 (direct images along finite locally free morphisms) | unit 0.32 | yes | cohomology along the affine `f`, the projection formula and `(f_*M)^∨ = f_*(M^∨ ⊗ ω_f)`, used in rule (e) |
| unit 1.9 | SchemeAndStackFoundations §2.20 | main | yes | `cm_serre_duality`: `X` proper over a field, Cohen–Macaulay of pure dimension `d`, and for `F` locally free `H^i(X, F) ≅ H^{d−i}(X, F^∨ ⊗ ω_X)^∨`, the form the unit's proof uses with `e − i > 0`; `ω_X` is coherent there, so it has a regularity by unit 1.8 |
| unit 1.10 | SchemeAndStackFoundations Layer 0 (direct images along finite locally free morphisms) | unit 0.32 | yes | fibre of `g_*O_Y` at `x` is the ring of `Y_x`; base change and the projection formula; cohomology along the affine `g_m`, used in (c) |
| unit 1.10 | SchemeAndStackFoundations Layer 2 (divisor sequences) | unit 2.28 | yes | `0 → M(−nD) → M → M|_{nD} → 0` for a vector bundle `M` and the effective Cartier divisor `{t = 0}`, used in (a) |
| 2.30 | HeightsRationalPointsAndObstructions §2.6a | main | yes | the unit 2.30 added to HeightsRationalPointsAndObstructions: twisted modules of weight `i` on a `μ_n`-banded fppf gerbe over noetherian `X` |
| 2.30 | AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2 | main | yes | `IsGerbe`, `AbelianBanding` |
| 2.30 | SchemeAndStackFoundations Layer 0 (direct images along finite locally free morphisms; §0.32 in its route) | unit 0.32 | yes | *rank_pushforward* (constant rank `r·m` for `f` finite, flat, locally of finite presentation of constant rank `r`) and the projection formula for finite locally free `E`, the two facts the route checks on a flat presentation; base change of `f_*` along cartesian squares is stated there too |

### The two mechanical checks

- Direction of supply: `depcheck: 67 roadmaps, 243 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Needs of the sections: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- Declarations read: 0 in `Suggested.lean`; 7 in the Lean file of the unit 1.8 (2 definitions with
  real bodies, 5 theorems), each compared with its README statement.
- Targets read: 28 numbered sections, 4 conventions, 11 units.
- Headline theorems: the bridge (§2.7), the rank-one threshold (§5.1), regular alphabets (§4.2).
  None is statable at the pins, and the module docstring names each with what it lacks: neither
  library has a Godement construction on the étale site (the pinned Tau Ceti has it for topological
  spaces only; Mathlib has the points of the small étale site and the skyscraper adjunction, no
  Godement functor) nor twisted modules on a gerbe. Nothing stands in their place and nothing is
  padding.
- Locators verified: 5 Stacks tags against the chapter (03PO is Definition 29.1 of the chapter with
  algebraically closed fields, 04C2 Lemma 43.5, 03QP Proposition 55.2, 04FZ Proposition 47.1, 04HX
  Lemma 33.1); 6 in LIE08 (Definition 2.2.1.6 with the paragraph before it, where the inertial
  action is `(f, σ) ↦ σ^*f`; Definition 3.1.1.1; Remark 3.1.1.2; Lemma 3.1.1.12 and its proof;
  Lemma 3.1.3.5; Proposition 4.1.1.1); 13 statement locators of OAI26TCD with their printed pages
  (Definitions 3.2–3.5 p. 19, 3.7–3.10 pp. 20–21, Section 3.5.1 and Definition 4.1 p. 22, Lemmas
  4.2–4.3 p. 23, 4.4 p. 24, 5.3 p. 26, display (5.2) and Lemma 5.4 p. 27, Lemma 5.5 p. 28); in
  OAI26lib, UniformRankGap/Master.lean (the definition of correctability, on `D_h`, with a matrix
  invertible at the geometric points centred at the marks, as §6.4 has it).
- Pinned declarations: the 8 Mathlib and 6 Tau Ceti names of the contracts, and the names the units
  cite that I grepped (24), exist at the pins; `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant`,
  `AlgebraicGeometry.Scheme.Hom.finrank_of_isPullback` and `finrank_SpecMap_algebraMap` were read
  with their hypotheses (finite, flat; constant rank at the maximal ideals).
- Checks tested: all Checks of the README and of the units were recomputed (table above); none false.
- Sibling citations checked: 28 rows above, every section opened. Ownership: the open pull request
  that adds TwistedBundlesAndHermitianPencils names the cochain model as this roadmap's and does not
  state it; no roadmap on main states the étale Godement cochains, regularity at a twist with uniform
  constants, negative vanishing, detection on thickenings or direct images of twisted modules.
  DivisorClassesOnSurfacesOverFiniteFields, RankGapsOnThickCrossesPartII and
  RankTestsAndBlockApproximation are named without being cited as suppliers; the continuations are
  named as proposed and own nothing used here.
- Units as additions: ids 0.32–0.34, 2.26–2.29 (SchemeAndStackFoundations ends its Layers 0 and 2
  on main at 0.31 and 2.25), 1.8–1.10 (after 1.7a), 2.30 (after 2.29) are the next free ones; no
  record line, no gap; each needs line cites what the route uses.
- Policy: no machine path, no pull-request number, no `lemma`, no `set_option`, no process narrative
  in the README, the Lean files or the units.
- Wording and arrangement: see the line `Source independence:` below.
- Filed text: 7 sections compared (24 lettered items, the scope paragraph, the four conventions and the closing paragraph of board issue 40650); departures: none. The general flags and tilts of §§1.1–1.3 stand beside the filed presentation (§1.5); the sign of the weight in §2.7 is the filed conditional with its condition read in LIE08; the universe convention states the filed statements without the restriction.

## Not verifiable

- Elaboration of `Suggested.lean` and of the Lean file of the unit 1.8: no Lean command may be run
  in this pass. The signatures were read, and every constant they use was found at the pins.
- The statuses "proved in OAI26lib" and the declaration names of the Locator lines: only
  UniformRankGap/Master.lean was among the texts available in this pass; the other files were not
  opened. Round 1 records them as found.
- The head of the open revision of SchemeAndStackFoundations named in C02 (not among the checkouts).
- The published numbering of LIE08: read in arXiv v4, as the README says it cites.

## Source issues

- none

Source independence: 13 passages compared with 4 sources (StacksEtale 03PO, 04C2, 03QP, 04FZ; LIE08 2.2.1.6, 3.1.1.1 and the proof of 3.1.1.12; OAI26TCD Definition 3.5, Section 3.5.1, Lemmas 5.3, 5.4, 5.5; the docstrings of OAI26lib UniformRankGap/Master.lean), none shared beyond statements the mathematics forces; largest share OAI26lib, 60 of 83 source mentions; contents compared with OAI26lib's folders and with Sections 3–5 of OAI26TCD: independent (no layer maps onto one folder or one section; the order of Layers 5–7 is forced by the needs of §§5.2, 6.3 and 7.2).

Research link: Layers 3–7 are the estimates behind the uniform rank gap that OpenAI (2026), The Tate conjecture for divisors in positive characteristic, uses (its Theorem 5.1 and Lemmas 5.3–5.5); §2.7 ties the cochain model to twisted sheaves on `μ_n`-gerbes as in Lieblich (2008). Rests on the README's Summary and on both texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the threshold, regular alphabets and the cochain model are carried by github.com/openai/math (declarations read), which meets the published, personal and importance tests; field: algebraic geometry; §2.7(ii) is the roadmap's own comparison with Lieblich, Compos. Math. 144 (2008), venue from the manifest's DOI.

## For the human reviewers

- **Licence.** OAI26TCD and OAI26lib come from github.com/openai/math, Apache-2.0 with the copyright
  placeholder unfilled (recorded in `sources.toml`, which classes both as `author-page`); the README
  restates the library's definitions in prose and `Suggested.lean` declares nothing.
- **Licence.** `IsRegularAt` and `HasBound` of the unit 1.8 share the notion, and `HasBound` the name,
  with OAI26lib CoherentSheaves/Bound.lean as round 1 recorded it; carriers and binders differ.
- **Not tested.** OAI26lib has the largest share of the locators; in this pass only
  UniformRankGap/Master.lean of it was read. The venue of LIE08 is taken from the manifest.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6e4c0986a97dde1d2aff6ea663f5d54013472003", "job": "RT-RankGapsOnThickCrosses~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
