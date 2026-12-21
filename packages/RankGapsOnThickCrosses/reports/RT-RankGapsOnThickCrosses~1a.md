<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41289#issuecomment-7920746343 -->
Red team round 1 pass a (claude) of 6d1758b

Verdict: needs_changes

**Source independence:** 14 passages compared with 4 sources (LIE08, StacksEtale, OAI26TCD, OAI26lib), none shared beyond statements the mathematics forces; largest share OAI26lib, 59 of 82 source mentions; contents compared with OAI26lib's folders and with the sections of OAI26TCD: independent (only Layer 1 matches one folder; Layers 4–7 take the manuscript's Lemmas 5.3, 5.5, 5.4, 5.3(ii) in another order, forced by the needs of §§5.2, 6.3 and 7.2).

**Research link:** The threshold, the alphabets and the comparisons are steps of the formal route to the Tate conjecture for divisors over finite fields in OpenAI (2026), OAI26TCD §§3–5 with OAI26lib; the bridge ties its cochain model to twisted sheaves on gerbes, Lieblich (2008). Rests on the README and on both sources as read.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics and importance tests for the threshold and alphabets, carried by the Lean development of openai/math, built on arithmetic tensor geometry by its manuscript's account. Field: algebraic geometry. The bridge rests on Lieblich (Compos. Math. 144, 2008; arXiv copy read). No source author is the pull request's.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The twisted line `L_M = d₁(e)/d₀(e)` of §2.2, formed from generators `e` of the stalks of an invertible sheaf `M`, presents `M^∨`, not `M`; the Check of §2.3 states the two the wrong way round

   Every later layer writes `H^t` for the class of `L_{H^t}` (Convention (ii), §2.4) and treats its
   vector bundle as `H^t` (the twists `A(t)`, readiness in §2.6, the inequality of §7.2(iii)). With the
   definition as written the vector bundle is `H^{−t}`, so those statements would be about the wrong
   bundle.

   How I know. A section of a twisted bundle is `s ∈ C⁰(X)^I` with `d₁(s) = A·d₀(s)` (§2.3). For
   `A = d₁(e)/d₀(e)` with `e_p ∈ M_p` this reads `d₁(s/e) = d₀(s/e)`, and `s/e` is a family of germs of
   `M^∨`; so the sheaf of sections is `M^∨`, by `s ↦ s/e`. In Čech form: with generators `m_i` of `M`
   on `U_i`, the cochain is `m_j/m_i`, a "section" is `(s_i)` with `s_j/m_j = s_i/m_i`, a section of
   `M^{−1}`; the coordinates `f_i` of a section `f_i m_i = f_j m_j` of `M` satisfy instead
   `f_j = (m_i/m_j) f_i`, the condition for the inverse ratio. The README's own dictionary agrees:
   §1.5(i) embeds `M` in the families of germs by `s ↦ (s_p/e_p)_p`, whose image is `u·O` with
   `u = m/e` for a local generator `m`, and the route of §2.3(i) shows that the cochain presenting
   `u·O` is `d₁(u)/d₀(u) = d₀(e)/d₁(e)`. The source has the formula for a unit of the cochain ring, not
   for stalk generators of a sheaf: OAI26lib, Gerbes/Gerb.lean, `prTL`, maps a unit of `R0` to
   `v1/v0`. The Check of §2.3 ("the sections are the `s` with `s/e` in the equaliser, so
   `V(L_M) = M`; the inverse ratio would present `M^∨`") is therefore reversed, and the class-sign
   Check of §2.7 uses `V(L_{O(1)}) = O(1)` when it calls `S·T^{−1}` an `n`-th root of `O(1)`.

   Smallest repair: in §2.2 define `L_M = d₀(e)/d₁(e)` for generators `e` of the stalks (or keep the
   formula and say that `e` is the family of units with `M = e·O` inside `G(O_X)`, the frame of
   §1.5(i) inverted); in its Check, replacing `e` by `ue` then changes `L_M` by `(∂u)^{−1}`; in the
   Check of §2.3 write "the `s` with `s·e` in the equaliser, so `V(L_M) = M` by `s ↦ s·e`; the inverse
   ratio `d₁(e)/d₀(e)` would present `M^∨`". Tested on the Čech instance above: `d₀(e)/d₁(e)` is
   `m_i/m_j`, the transition of coordinates of sections of `M`.

2. **F02** (P2) §1.4(ii) cites SchemeAndStackFoundations §0.9 for the descent of line bundles, their sections and the marks to a finite field, and §0.9 states descent of schemes, morphisms and eight properties of morphisms only

   An implementer of §1.4(ii) needs models over `𝔽_{p^{n₀}}` of `H_x`, `H`, of the sections `x`, `y`,
   `w` and of the marks `m_{b,i}`, `i < d`, since the tilt condition `Q^*x = x^q` is about the
   descended sections; the route gives "(SchemeAndStackFoundations §0.9)" for all of it.

   How I know. §0.9 on main (`finite_presentation_limits`) says that a scheme of finite presentation
   over the limit descends to a finite stage, that morphisms between descended schemes descend, and
   that flat, smooth, étale, proper, finite, closed immersion, open immersion and isomorphism are
   inherited. It has no clause on modules of finite presentation or invertible sheaves, and I found
   none elsewhere in SchemeAndStackFoundations on main (no statement of descent of finitely presented
   modules along limits). `X`, `D`, the sections `σ` and the smoothness are covered; the line bundles
   with their sections are not.

   Smallest repair: one sentence in the route of (ii) reducing to what §0.9 states (a line bundle as
   its total space over `X`, of finite presentation, with its local trivialisations as isomorphisms
   over a finite open cover, and a section as a morphism from `X`, or from `U_z` for a mark, to that
   total space), or a clause "modules of finite presentation, invertible sheaves and their sections
   descend to a finite stage" stated with the additions of this package (for instance in the new unit
   on Frobenius on line bundles, which already rests on §0.29) and cited from §1.4.

**Summary.** Two findings (one P1, one P2), four small corrections and two format notes. The whole
README (28 numbered sections), `Suggested.lean` (no declaration) and the eleven supplier additions
were read line by line; the supplier sections, the pinned declarations and the source locators
named below were opened.

## C01 — The example "§6(b)(ii) is §6.2(ii)" in the paragraph on section numbers points a reader of the filed lettering at the wrong statement

The paragraph invites other roadmaps to cite by layer and letter. In the filed text (§6 of board
issue 40650) item (b)(ii) is the supply of reservoirs; here the supply is §6.2(iii), because the
filed (b)(i) was split into §6.2(i) and (ii). No package on the board that I could read cites
§6(b)(ii), so nothing is broken today. Would another example do (§2(g) is §2.7 already stands), or
a clause saying that the positions are those of this README?

## C02 — §2.7(iii) cites LIE08 Lemma 3.1.1.12 for the image of the class under `μ_n → 𝔾_m`; the lemma states an equivalence of categories of twisted sheaves, and the cocycle sentence is in its proof

LIE08 Lemma 3.1.1.12 (LIE08 line 333) is the equivalence of twisted sheaves on the two gerbes; the
remark that the `μ_n`-cocycle maps to the `𝔾_m`-cocycle is the last paragraph of its proof (LIE08
lines 340–342). Write "the proof of Lemma 3.1.1.12", as the Locator line already does for Lemma
3.1.3.5 and Proposition 4.1.1.1.

## C03 — The route of the new SchemeAndStackFoundations unit on Godement cochains writes `G^n(F)` as a direct image from `∐_p Spec Ω_p`, which is not a scheme of the universe of `X`

The unit says that `P(X)` is one universe higher, so the disjoint union over `P(X)` is not an
object to which §2.2's Leray sequence applies as written. The acyclicity is true and has a route
inside the unit's own tools: each `p_*` is exact with exact left adjoint `p^{−1}`, so `p_*` of an
injective resolution is an injective resolution, and a product of such resolutions stays exact
because sections over `U` are products of products of abelian groups. One sentence replaces the
coproduct.

## C04 — §6.3 does not say why a shadow is bounded by `C`, and its *Needs:* line omits §3.1

A vacuum base is by definition bounded by `C` for `H|_{D_{qA}}`. The route of §6.3 treats sections,
the dual sections and the two `H¹` conditions, and not this clause. The filed text (§3(a)(vii) of
board issue 40650) says that the pull-back rule is used here with `g = ι_m`, `q = 1`; the README
keeps rule (vii) in §3.1 without that remark. Add to the route "a shadow of a reservoir of bound
`b` is bounded by `C` by §3.1(vii) along `ι_{qA}` with `q = 1`", and `3.1` to the *Needs:* line and
to the Dependencies paragraph of Layer 6.

## N01 — The ids 0.32–0.34 are taken by two additions to SchemeAndStackFoundations

An open revision of SchemeAndStackFoundations (pull request 4629 of the roadmap repository) adds
§§0.32–0.34 with other subjects (G-rings under strict henselization, universal injectivity at
closed points, weakly normal rings). The second to merge renumbers its addition and its citations.

## N02 — *Needs:* lines name the new supplier sections by layer and subject, the Dependencies paragraphs by number

For example §2.5 needs "SchemeAndStackFoundations Layer 0 (its section on direct images along
finite locally free morphisms)" and the Layer 2 Dependencies say §0.32. A reader matches the two
through the table in the Conventions; one form in both places would spare the step.

## Questions for the author

- §2.7(iii) composes SchemeAndStackFoundations §2.15 with `TauCeti.brauerCohomologyEquiv`. §2.15
  states its comparison with "ProfiniteCohomology's continuous cohomology" of `galoisModule K F`;
  the pinned equivalence lands in Mathlib's `continuousCohomology 2 (ofDiscreteModule ℤ
  (AbsoluteGaloisGroup K) (UnitsCoeff K))`. Are the two carriers the same object, and is the
  identification of `galoisModule K 𝔾_m` with `UnitsCoeff K` (with the same side of the Galois
  action) a stated target? I did not open ProfiniteCohomology, so this is a question.

## Tables of the pass

### Declarations

| declaration | file | context | compared with | result |
|---|---|---|---|---|
| (none) | `Suggested.lean` | namespace only; module docstring names the three headlines as not statable | README §§2.7, 5.1, 4.2 | consistent: every headline needs the étale Godement cochain rings, which neither pin has (Tau Ceti's Godement resolution is on topological spaces) |
| `IsRegularAt`, `HasBound` | `additions/ample-line-bundle-regularity.lean` | explicit binders, no section variables | unit 1.8, definitions | same: `i : ℕ`, `0 < i`, `n : ℤ`, `b ≤ n`; dual as internal Hom into the unit |
| `exists_generatingSections_of_isRegularAt` | same | `R` Noetherian, `π` proper, `L` ample; `M` quasi-coherent of finite type | 1.8(b) | same generality; `C : ℕ` chosen before `M`, `b`, `t` |
| `exists_isRegularAt_tensor` | same | as above; `M` finite locally free, `N` coherent | 1.8(c) | same |
| `exists_isRegularAt_pullback` | same | two bases `R`, `S`; `C` before `g`, `q`, `M`, `b` | 1.8(d) | same quantifier order as the prose ("no constant depends on `f` or `q`") |
| `exists_hasBound_pushforward` | same | `f` finite flat, `Y` proper over `R`, `r > 0` | 1.8(e) | same |
| `exists_hasBound_pushforward_iterate` | same | `q ≥ 2`, `C` before `n` | 1.8(e), iterates | same; `C = 2c` computed below |

No Lean was elaborated in this pass.

### Adversarial pass (values computed)

| statement | instance | values | result |
|---|---|---|---|
| §2.1 coface identities | Čech picture, `f` on `U` | `d₀₂d₀f = f(u₀) = d₀₁d₀f`; `d₁₂d₀f = f(u₁) = d₀₁d₁f`; `d₀₂d₁f = f(u₂) = d₁₂d₁f`; opposite naming gives `f(u₀)` against `f(u₂)` | true; Check true |
| §2.2 `curv(∂u) = 1` | `u` on `U` | `[u₂/u₁]·[u₁/u₀]/[u₂/u₀] = 1` | true |
| §2.2 `L_M`, §2.3 Check | `M` with generators `m_i` | sections of `d₁(e)/d₀(e)`: `s_j/m_j = s_i/m_i`, a section of `M^{−1}` | false as written: R01 |
| §2.3 dual | `A` of charge `g` | `d₀₂(A^T) = g·d₀₁(A)^T d₁₂(A)^T` (reversed); `d₀₂(A^{−T}) = g^{−1} d₁₂(A^{−T}) d₀₁(A^{−T})` | true |
| §2.3(ii) | `vec(BXA^{−1}) = (A^{−T} ⊗ B) vec X` | standard identity | true |
| §2.4, §2.5 | `X = ∅`; rank `r = 0` | `C⁰ = 0`; `f_*A` has `J = ∅`, rank `0 = 0·rank A`, every charge | true |
| §2.1 roots of units | stalk of `G(O)` | filtered colimit of products of strictly henselian rings: a unit and its inverse live at one stage | true |
| §2.7 Check on `ℝ` | `K = ℝ` | `H²(ℤ/2, ℂ^×) = ℝ^×/N(ℂ^×) = {±1}` | true |
| §2.7 class-sign Check | root gerbe of `O(1)` | AlgebraicModuliForArithmeticGeometry §4.20 gives class `1 mod n`; band inversion gives `−1`; `[g] = [(∂S)^{−1}]` | consistent once R01 is repaired |
| §2.8 (L1), (L2) | `D → D₂`, `n = 2` | `(1 + ε/2)² = 1 + ε`; `μ_n` of a strictly henselian ring is `μ_n` of its residue field | true |
| §2.8(ii) | tilt `T`, `g′` with `g′^N = 1`, `T^*g′ = g` | `(T|_D)^*(g′|_D) = 1` and `T|_D` a universal homeomorphism give `g′|_D = 1` | true |
| §2.9 Check | `q = 2`, scales `(2, 1, 1)` | `a = (2, −1, −1)`: `4 − 2 = 2`; `a = (1, −1, −1)`: `0`; charge `g^{2−1−1}` | true |
| §1.1, §1.2 Checks | `ℙ²` | `(x, y, y)` vanishes at `(0:0:1)`; `deg O(a)|_D = a²` | true |
| §1.3 Check, conic panel | `x = Y² − XZ`, `y = X² − Z²`, `w = X² + Z²`, `p` odd | common zero forces `X = Z = 0`, then `x = Y² ≠ 0`; on `D`, `y = s⁴ − t⁴`, `w = s⁴ + t⁴`; `z = 2X²`; `u ↦ −u` fixes no root of `u⁴ = ±1` | true |
| §1.3 Checks, characteristic 3 | `z² − (y² + w²) = 2yw`; `φ_x = 2·id` on `x = 0` | `2yw ≠ 0`; `0 ↦ 0` for both | true |
| §1.3 rank of `T_1` | `k[v] → k[u, v]/(u²)`, `v ↦ v²` | basis `1, u, v, uv`: rank 4 | true |
| §1.4(i) "over `k`" | `F_k^e = id` | iff `a^{p^e} = a` on `k`, iff `k ⊆ 𝔽_{p^e}`; `e = 0`: identity, `𝔪 ≠ 𝔪²` in dimension 2 | true |
| §1.5 Checks | `Spec ℚ`; `t ↦ 2t³` over `𝔽₃` | frame `z = 2`: families `1/2, 1/2, 1/2, 1`; `2·2t³ = t³`, `T^♮x = 2t³ ≠ t³` | true |
| §3.1(ii), §3.3(ii) | induction; `e ↦ x + ⌈e/r⌉` | `#α·b + (#α − 1)C ≤ #α(b + c)`; `x + ⌈(2x + 2)/2⌉ = 2x + 1 ≤ 2x + 2` | true |
| §3.2 Check | Frobenius of `𝔸¹`, `S` a point | `P = Spec k[t]/(t^p)`, bonus of rank `p` | true |
| §4.2 Check | `q = 2`, `x = 3`, `c = 0` | `n = 12`: `1729 > 1728`; `n = 13`: `2029 ≤ 2197` | true |
| §5.1 route | orders of leading terms | each `< b + c_D`; sum `< 2b + 2c_D ≤ d`; extension needs `d ≥ b + c_X`; minors need `d ≥ 2b + c_⊗ + c_X` | `C = 2c_D + 2c_X + c_⊗` suffices |
| §5.1 with `I = ∅` or `g = 1` | empty index; trivial charge | no nonzero section, vacuous; `1 = curv 1` | true |
| Layer 5 example | `(2, t)` over `𝔽₃((t))` | 2 is a non-square mod 3; norms from `𝔽₉((t))` have even valuation | true |
| §6.1, §6.2 Checks | `O(1)` on `ℙ¹`; `ℙ¹_{𝔽_{p²}}` over `𝔽_p`; `Spec k ⊔ Spec k` | `Hom(O(1), O) = 0`; `(ω^{p^n})^{p^n} − ω = 0`; kernels `W` and `V` | true |
| §6.2(iii) | `ρ = q^{−2m}` | `h⁰ ≥ q^{2n}`, rank `q^{2(n+m)}` | true |
| §6.4 Check | `ℙ¹_{𝔽₂}` | `X`, `Y`, `X + Y` each vanish at one rational point | true |
| §7.2(ii)–(iv), (vi) | `O` on `ℙ²`, `n = 2`; `A = H^{t−1}` | `1 + 0 = 1`; difference `n·δ`; `t − n ≤ −(b + C)` gives `h² = χ`; `χ(W)/(R² rank A) ≤ χ(V)/R²` | true |
| unit 0.32 Checks | `ℤ/2` over `ℤ[t]`; punctured plane; `k[s,t]/(s,t)²` | `𝔽₂[t]` both sides; `k[y] ⊂ k[y, y^{−1}]`; socle of dimension 2 | true |
| unit 0.33 | section `j` of `P → S` | `j p x = x` by injectivity of `p`; pull-back of the diagonal along `(jp, id)` | true |
| unit 0.34 Checks | `k = 𝔽₂(s)` | `k[t]/(t²)` over `k²`: dimension `2·2 = 4` | true |
| unit 2.26 Checks | `ℂ/ℝ`; `k(t^{1/3})/k` | two lifts, stalk `ℤ²`; no lift with field `k` | true |
| unit 2.29 Checks | `O(−2) → O` on `ℙ¹` | `h¹`: `1 ≥ 0`; `χ` difference `1 − (−1) = 2` | true |
| unit 1.8, iterates | `c = C(Q)` | `qd + 2c ≤ q(d + c)` iff `2 ≤ q`; then `d + 2c` | true |
| unit 1.8 Checks | `ℙ¹`, `O(a)`; Frobenius in characteristic 2 | regular at `b` iff `b ≥ −a − 1`; `F_*O(1) ⊗ O(−1) = F_*O(−1)` acyclic, so `F_*O(1) ≅ O²` | true |
| unit 1.9 Check | `ℙ²`, `M = O` | dual regular at `−2`; `H⁰, H¹(O(n)) = 0` for `n ≤ −1` | true for `C ≥ 3` |
| unit 1.10 Check | `ℙ²`, `m = 4` | `h²(O(−4)) = 3`, `h²(O(−3)) = 1` | true |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (iii) | SchemeAndStackFoundations §2.11 | yes, on main | yes | `finite_pushforward_exact`: finite exactness, integral base change |
| Conventions (iii), 2.5, 2.8 | SchemeAndStackFoundations §2.26 | addition of this package | yes | five targets read; Stacks 04C2, 03QP, 04FZ opened |
| Conventions (iii), 2.8 | EtaleCohomologyFoundations §F.0.4 | yes, on main | yes | equivalence of small étale sites, cohomology through §2.1 of the supplier |
| 1.2, 2.6, 3.1, 5.1, 6.2 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | rules (a)–(g) read |
| 1.2, 3.2, 5.1, 5.2, 6.3, 7.2 | SchemeAndStackFoundations §2.28 | addition | yes | |
| 1.3, 1.4, 4.1, 4.2, 6.2, 6.3 | SchemeAndStackFoundations §0.34 | addition | yes | id shared with an open revision: N01 |
| 1.4 | SchemeAndStackFoundations §0.9 | yes, on main | no, for line bundles and sections | R02 |
| 1.4 | SchemeAndStackFoundations §0.29 | yes, on main | yes | both named declarations are in the section |
| 1.5, 7.2 | SchemeAndStackFoundations §2.5 | yes, on main | yes | Godement resolution on spaces; `noetherianSpace_vanishing` |
| 2.1, 2.2, 2.3, 2.7, 2.10 | SchemeAndStackFoundations §2.27 | addition | yes | C03 on its route |
| 2.5, 6.2, 6.3 | SchemeAndStackFoundations §0.32 | addition | yes | every pinned name in it exists |
| 2.7 | AlgebraicModuliForArithmeticGeometry §§4.1–4.3 | yes, on main | yes | §4.3 read; §§4.1, 4.2 by heading |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, on main | yes | `gerbeClass`, `rootGerbeClass`, Check "class 1 modulo n" |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | yes, on main | yes | weights in `ℤ/n`; noetherian base |
| 2.7 | HeightsRationalPointsAndObstructions §2.30 | addition | yes | LIE08 locators opened |
| 2.7 | SchemeAndStackFoundations §2.3 | yes, on main | yes | |
| 2.7 | SchemeAndStackFoundations §2.15 | yes, on main | yes | carrier question above |
| 3.2 | SchemeAndStackFoundations §0.33 | addition | yes | |
| 5.1, 5.2, 6.3, 7.2 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | rests on the supplier's `cm_serre_duality`, present in §2.20 |
| 6.2 | SchemeAndStackFoundations §2.6 | yes, on main | yes | `ample_serre_vanishing` |
| 6.3 | AlgebraicModuliForArithmeticGeometry §1.10 | addition | yes | |
| 7.2 | SchemeAndStackFoundations §2.29 | addition | yes | |
| unit 0.32 | SchemeAndStackFoundations §§0.2, 0.4 | yes | yes | `relativeSpec_modulesEquiv` in §0.2; §0.4 by heading |
| unit 0.33 | SchemeAndStackFoundations §0.23 | yes | by heading | |
| unit 2.26, 2.27 | SchemeAndStackFoundations §§0.12, 2.1, 2.2, 2.5, 2.11, 2.15 | yes | yes | §§2.1, 2.2 by heading |
| unit 1.8 | AlgebraicModuliForArithmeticGeometry §1.5 | yes | yes | `cmRegularity` |
| unit 1.8 | SchemeAndStackFoundations §2.6 | yes, on main | yes | finiteness of `H^q(X, F)` over the base ring for `X` proper over a Noetherian ring, and `ample_serre_vanishing`; the unit uses the first for `H⁰(X, M ⊗ L^c)` |
| unit 1.8 | SchemeAndStackFoundations §0.32 (cited on the needs line as Layer 0, its section on direct images along finite locally free morphisms) | addition of this package | yes | the comparison of cohomology along an affine map and the duality `(f_*M)^∨ = f_*(M^∨ ⊗ ω_f)`, both used in (e) |
| unit 1.10 | SchemeAndStackFoundations §0.32 (cited on the needs line as Layer 0, its section on direct images along finite locally free morphisms) | addition of this package | yes | the fibre of `g_*O_Y` at a point, the projection formula and cohomology along the affine `g_m`, used in (c) |
| unit 1.10 | SchemeAndStackFoundations §2.28 (cited on the needs line as Layer 2, its section on divisor sequences) | addition of this package | yes | the sequence `0 → F ⊗ L^{−m} → F → F|_{X_m} → 0` of multiplication by `t^m`, used in (a) |
| unit 1.9 | SchemeAndStackFoundations §2.20 | yes | yes | |
| unit 2.30 | AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2 | yes, on main | by heading | gerbes and bandings |
| 2.30 | SchemeAndStackFoundations §0.32 (cited on the needs line of the new HeightsRationalPointsAndObstructions unit 2.30 as Layer 0, its section on direct images along finite locally free morphisms) | addition of this package | yes | *rank_pushforward* (constant rank `r·m`) and *affineProjectionFormula*, the two statements the unit's route checks on a flat presentation of the gerbe |
| 2.30 | AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2 | yes, on main | by heading | the same citation as the row above, under the unit's bare id |

### The two mechanical checks

Dependency direction: `depcheck: 66 roadmaps, 235 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Needs of the sections: `sections: 0 finding(s)` against main at 73c82ec.

## Verified sound

- Declarations read: 0 in `Suggested.lean`, 7 in the Lean file of the regularity addition.
- Targets read: 28 numbered sections of the README and 11 supplier units.
- Headlines: the bridge (§2.7), the rank-one threshold (§5.1) and regular alphabets (§4.2); each
  is named in the module docstring as not statable, with the missing carrier. No padding: the file
  declares nothing.
- Locators verified: 5 Stacks tags (03PO, 04C2, 03QP, 04FZ, 04HX); 6 in LIE08 (Definitions 2.2.1.6
  and 3.1.1.1, Remark 3.1.1.2, Lemmas 3.1.1.12 and 3.1.3.5, Proposition 4.1.1.1); 13 statement and
  page locators of OAI26TCD (the printed page numbers equal the positions in the file, read from
  the running heads); 3 files of OAI26lib at commit 25d68c0 (Gerbes/TB.lean, Gerbes/Gerb.lean,
  BrauerRestriction/RankOne.lean) with the 12 declarations the README names in them.
- Pinned declarations: 36 names grepped at the pins, all present, with the namespaces the README
  and the units give; `TauCeti.brauerCohomologyEquiv` and
  `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` read with their statements.
- Checks tested: 37 rows of computed values above; one false (R01).
- Sibling citations checked: 33 rows above; 6 of them rest on a heading only, for the sections named under Not verifiable.
- The weight sign of §2.7 is the filed conditional with its condition checked: LIE08 Definition
  2.2.1.6 makes the inertial action pull-back along automorphisms and Definition 3.1.1.1 equates it
  with the module action, so the weight is `a`.
- Ownership: no other roadmap on main or open states the étale Godement cochains, the regularity
  rules with uniform constants, negative vanishing or direct images of twisted modules (searched by
  object); the proposed continuations are named as proposed, not as owners of anything used here.
- Filed text: 7 sections compared (with its scope, conventions and relation paragraphs);
  departures: none.

## Not verifiable

- Elaboration of `Suggested.lean` and of the Lean file of the regularity addition: no Lean was run
  in this pass.
- The statuses "proved in OAI26lib": the library was read as text in three files only and nothing
  was built; the other files and declaration names of the Locator lines were not opened.
- The journal reference of LIE08 (Compos. Math. 144): the arXiv version v4 was read; the
  publisher's page was not opened.
- The bodies of SchemeAndStackFoundations §§0.4, 0.23, 2.1, 2.2 and of
  AlgebraicModuliForArithmeticGeometry §§4.1, 4.2 were checked by heading only.
- The open revision named in N01 was read for its three headings only.

## Source issues

- none

Source independence: 14 passages compared with 4 sources (LIE08, StacksEtale, OAI26TCD, OAI26lib), none shared beyond statements the mathematics forces; largest share OAI26lib, 59 of 82 source mentions; contents compared with OAI26lib's folders and with the sections of OAI26TCD: independent (only Layer 1 matches one folder; Layers 4–7 take the manuscript's Lemmas 5.3, 5.5, 5.4, 5.3(ii) in another order, forced by the needs of §§5.2, 6.3 and 7.2).

Research link: The threshold, the alphabets and the comparisons are steps of the formal route to the Tate conjecture for divisors over finite fields in OpenAI (2026), OAI26TCD §§3–5 with OAI26lib; the bridge ties its cochain model to twisted sheaves on gerbes, Lieblich (2008). Rests on the README and on both sources as read.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics and importance tests for the threshold and alphabets, carried by the Lean development of openai/math, built on arithmetic tensor geometry by its manuscript's account. Field: algebraic geometry. The bridge rests on Lieblich (Compos. Math. 144, 2008; arXiv copy read). No source author is the pull request's.

## For the human reviewers

- Licence: OAI26lib and OAI26TCD are in a repository under Apache-2.0 whose copyright placeholder is not filled in (recorded in `sources.toml`); the README restates definitions of that library in prose and `Suggested.lean` declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6d1758bcda4b8a411cd4943866fb3558a7af4947", "job": "RT-RankGapsOnThickCrosses~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
