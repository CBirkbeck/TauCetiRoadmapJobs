<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41289#issuecomment-7923208557 -->
Red team round 2 pass a (claude) of 6e4c098

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources (OAI26TCD Definitions 3.2 and 3.5, Section 3.5.1, the proof of Lemma 5.3 and Lemma 5.5; LIE08 Definitions 2.2.1.6 and 3.1.1.1 and Lemma 3.1.1.12; the module docstrings and statements of OAI26lib RankOne, Barrier, Reservoir and Supply), none shared beyond formulas and standard names; largest share OAI26lib, 59 of 82 source mentions; contents compared with OAI26lib's folders and with the sections of OAI26TCD: independent (Layers 4–7 take the manuscript's Lemmas 5.3, 5.5, 5.4 and 5.3(ii) in another order, forced by the needs of §§5.2, 6.3 and 7.2; no layer maps onto one folder).

**Research link:** Layers 3–7 are the estimates behind the uniform rank gap of OpenAI (2026), The Tate conjecture for divisors in positive characteristic (its Lemmas 5.3–5.5), in the form of its formal library; §2.7 ties the cochain model to twisted sheaves on `μ_n`-gerbes, Lieblich (2008). Rests on the README and on both texts as read.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the published-mathematics, personal-mathematics and importance tests for the threshold, the alphabets and the cochain model, carried by github.com/openai/math (declarations read). Field: algebraic geometry. The bridge rests on Lieblich, Compos. Math. 144 (2008), venue from the manifest's DOI. No source author is the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and four format notes, none blocking. The four
findings of round 1 are repaired at this head, and no repair introduced an error. The whole README
(28 numbered sections), `Suggested.lean` (no declaration), the eleven supplier units and the Lean
file of the unit 1.8 were read line by line again. Every statement was recomputed on its boundary
cases; every cited supplier section was opened on main or in the unit; every library name was
looked up at the pins; and the declaration names of all 28 Locator lines were looked up in the
cached files of OAI26lib.

## Round 1 findings at this head

- **1a/F01 (P1), repaired.** §2.2 now reads "gives the twisted line `L_M = d₀(e)/d₁(e)`, of
  curvature 1" (line 502), and the Check of §2.3 reads "`d₁(s·e) = d₀(s·e)` … `V(L_M) = M` by
  `s ↦ s·e`. The inverse ratio `d₁(e)/d₀(e)` would present `M^∨`" (lines 563–566). Recomputed in
  the Čech picture: `L_M = m_i/m_j`, a section is `s_j = (m_i/m_j) s_i`, so `s_i m_i = s_j m_j` is
  a section of `M`; on `ℙ¹` with `M = O(1)` the solutions are `a + bt`, `h⁰ = 2`. The frame change
  (`(∂u)^{−1}`) and the class-sign Check of §2.7 (`[g] = [(∂S)^{−1}] = −δ[O(1)]`) agree with it.
- **1a/F02 (P2), repaired** (differently from the offer, and soundly). The route of §1.4(ii)
  (lines 320–328) now takes `X`, `D`, smoothness and the sections `σ` from
  SchemeAndStackFoundations §0.9 and the line bundles, the sections `x`, `y`, `w`, the marks with
  `i < d` and the split-condition equalities from JacobianChallengePartII §0.0. That section is on
  main and states the three things used: invertible sheaves on a cofiltered limit of quasi-compact
  quasi-separated schemes with affine transition maps descend, morphisms between pulled-back
  bundles descend, and finitely many equalities hold at a finite stage. The three systems it is
  applied to (the models of `X`, of `U_z`, of `Spec k`) meet its hypotheses. The edge is in the
  *Needs:* line, the Dependencies paragraph and the contracts; the dependency check shows no
  UPWARD line.
- **1b/F01 (P2), repaired.** The second Example of Layer 1 (lines 442–445) now starts from a panel
  and says "The panel is a hypothesis … on `ℙ²` a line gives none".
- **1b/F02 (P2), repaired.** §2.8(ii) (lines 837–838) states transport "to some level `L′`" as
  filed, with "the same `N`" as a separate clause. I rechecked that clause through the route
  (lines 855–859): the second clause of (L2) with target `1` gives `g′`; the third, with `L = 1`
  and `T^*(g′^q/Q^*g′) = g^q/Q^*g` (from `T ∘ Q = Q ∘ T`), gives `c′`; uniqueness along
  `D ⊆ D_r → D` gives `g′|_D = c′|_D = 1`.
- **Small corrections of round 1.** The section-number paragraph (lines 98–101), the locator "the
  proof of LIE08 Lemma 3.1.1.12" (line 725), the acyclicity route of the unit 2.27 (no disjoint
  union; a product of direct images of injective resolutions, exact on sections over every étale
  `U`), the shadow bound in §6.3 (lines 1468–1470, with §3.1 in its *Needs:*), the finite locally
  free sentence of §2.5 with four Mathlib names that exist at the pin, the relabelled Check of
  §6.4, the field of the class-sign Check, and rule (f) of the unit 1.8 are all as the repair
  report says. The disputed format note (the *Needs:* lines name the added sections by layer and
  subject) is settled by its reason and is not raised again.

## C01 — Three sentences give TwistedBundlesAndHermitianPencils a subject and a use of this roadmap that its text, now an open pull request, does not have

A reader who follows the pointers finds nothing. The Summary (line 49) says that roadmap is
"intended to build on the cochain model, boards and the uniform estimates"; the Downstream
consumers (line 1664) say it is "intended to use Layer 1, §§2.1–2.2, 2.7–2.8 and the Conventions";
and "Not in this roadmap" (lines 1724–1726) says the passage from cochains of `ℤ/n` to unit
cochains, pair classes and pointings "are the subject of the proposed
TwistedBundlesAndHermitianPencils".

That roadmap is now pull request 7673 of the roadmap repository, and I read its
`TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md` at that head. Its subject is the
ℓ-adic Kummer theory of `H²(X, 𝔾_m)`, Frobenius germs and the strong property; it cites no section
of this roadmap; and its scope section puts the classes carried by cochain gerbes, pair classes and
their comparison with pointed gerbes outside itself, "planned on the cochain model of
RankGapsOnThickCrosses, in TwistedBundlesAndHermitianPencils, Part IV … the first part of it that
uses them". So each text hands the pair classes and pointings to the other or onward, and the
part named here does not use Layer 1 or §§2.1–2.8. No statement of this roadmap depends on it.
Smallest change: in the three places name the part that the open text names (Part IV for the
cochain model, pair classes and pointings), and drop or reword the consumer line for the first
part.

## C02 — The Check "A tilt of a general flag need not fix any point" of §1.3 gives a tilt that fixes two points

The Check (lines 269–273) uses the translation `t ↦ t + 1` of `𝔸¹` over `𝔽₃` and correctly says
that it moves the three rational points. It fixes the generic point, and also the closed point
`V(t³ − t − 1)`: `(t + 1)³ − (t + 1) − 1 = t³ − t − 1`, and that cubic has no root in `𝔽₃`
(values `2, 2, 2` at `0, 1, 2`), so it is irreducible. The claim of the title is true, but this
example does not show it. Either retitle it "need not fix the rational points", or take
`X = Spec 𝔽₃ ⊔ Spec 𝔽₃` with the swap (`x = 0`, `y = 1`, `w = 0`, `φ_x = φ = id`), an
automorphism of rank `1 = 1²` with no fixed point.

## C03 — The first Example of Layer 1 calls the Frobenius over a field of definition of the conics "the tilt"; on a panel it is one only when the marked points are rational over that field

The Example (lines 438–441) takes conics "defined over a finite field `𝔽`" and ends "The
`p^n`-power Frobenius over `𝔽` is the tilt". §1.3 requires a tilt of a panel to fix the marked
points, and the roadmap's own conic panel (the Check of §1.3: `x = Y² − XZ`, `y = X² − Z²`,
`w = X² + Z²`) shows what is missing. Its conics are defined over `𝔽₃`, its marked points are
`u⁴ = ±1`, that is the eight roots of `u⁸ = 1`, and the Frobenius over `𝔽₃` is `u ↦ u³`, which
fixes only `u = ±1` and moves the other six. Over `𝔽₉` all eight are rational and the
`9`-power Frobenius fixes them, which is the `n₀ = 2` of §1.4(ii). Add "with the eight marked
points `𝔽`-rational" and say that `p^n` is a power of `#𝔽`.

## N01 — Two of this package's ids are also taken by open revisions of SchemeAndStackFoundations

Pull request 4629 of the roadmap repository adds §§0.32–0.34 with other subjects (known from round
1), and pull request 7673 now adds a §2.26 on the ℓ-adic Kummer sequence. The second to merge
renumbers its addition and its citations.

## N02 — The data `T` of a reservoir has no stated type

§6.1 and §6.3 use `t^T`, `H^{3mT}` and "for all large `T`", which need `T ∈ ℕ` (OAI26lib's
`Reservoir` takes `T : ℕ`); "for every `b` and `T`" in the vacuum statement would read better with
`T ∈ ℕ` said once in §6.1. The same holds for `m ≤ 4` in §6.3 (`m ∈ ℕ`).

## N03 — "no class is bad anywhere" in the first Check of §2.8

Badness is defined for levels (`L` is bad at `x`). "The level is bad nowhere" says what is meant.

## N04 — The remark "Through §2.7, this is a `μ_N`-gerbe trivialised along `D`" in §2.8 uses a section its *Needs:* line does not list

§2.7 is earlier and no statement of §2.8 rests on the remark, so no cycle arises; mark the remark
as an interpretation, or list 2.7.

## Tables of the pass

### Declarations

| declaration | file | context | compared with | result |
|---|---|---|---|---|
| (none) | `Suggested.lean` | namespace only; the docstring names the bridge, the threshold with the barrier, and regular alphabets as not statable | README §§2.7, 5.1, 5.2, 4.2 | consistent: every headline needs the étale Godement cochain rings; the pinned Tau Ceti has a functorial resolution of a natural monomorphism and the Godement resolution on spaces only (`TauCeti/CategoryTheory/Abelian/FunctorialResolution.lean`) |
| `IsRegularAt`, `HasBound` | `additions/ample-line-bundle-regularity.lean` | explicit binders, no section variables | unit 1.8, definitions | same: `0 < i`, `b ≤ n` over `ℤ`; the dual is the internal Hom into the unit |
| `exists_generatingSections_of_isRegularAt` | same | `R` Noetherian, `π` proper, `L` ample | 1.8(b) | `C : ℕ` before `M`, `b`, `t`; same generality |
| `exists_isRegularAt_tensor` | same | as above | 1.8(c) | same |
| `exists_isRegularAt_pullback` | same | two base rings; `C` before `g`, `q`, `M`, `b` | 1.8(d) | same; needs `C ≥ 1` on `ℙ¹` (below), which the existential allows |
| `exists_hasBound_pushforward` | same | `f` finite flat, `Y` proper over `R` | 1.8(e) | same |
| `exists_hasBound_pushforward_iterate` | same | `2 ≤ q`; `C` before `n` | 1.8(e), iterates | same; `n = 0` gives `d ≤ d + C` |

No Lean was elaborated in this pass (none may be run here).

### Adversarial pass (values computed)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §1.2 panel Check | `ℙ²`, `O(a)`, `a = 1, 2` | `deg O(a)|_D = a²`: `1 < 2`, no panel; `4`, with `2d = 8` marked points | true | none |
| §1.3 conic panel | `p` odd | common zero forces `X = Z = 0`, then `x = Y² ≠ 0`; on `D`, `y = s⁴ − t⁴`, `w = s⁴ + t⁴`; `z = 2X²`; `u ↦ −u` fixes no root of `u⁸ = 1` | true | none |
| §1.3 translation Check | `t ↦ t + 1` on `𝔽₃[t]` | moves `0, 1, 2`; fixes `(0)` and `(t³ − t − 1)` | title not shown | C02 |
| §1.3 composites | `S ∘ T` | `𝔪 → 𝔪 → 𝔪²` and `𝔪 → 𝔪² → 𝔪²`; identity contractive iff `𝔪 = 𝔪²` | true | none |
| §1.3 characteristic 3, scale 2 | `z² − (y² + w²)` | `2yw ≠ 0`; point flag: `1 = 1²`, `0 = 0²`, rank `1 ≠ 4` | true | none |
| §1.4(i) | `e = 0`; `e ≥ 1` | identity, not contractive in dimension 2; over `k` iff `a^{p^e} = a` on `k` | true | none |
| §1.4(ii), Layer 1 Example | conic panel over `𝔽̄₃` | Frobenius over `𝔽₃`: `u ↦ u³` fixes `±1` only; over `𝔽₉`: `u⁹ = u` on `μ₈` | Example unclear | C03 |
| §1.5 Checks | `Spec ℚ`; `t ↦ 2t³` over `𝔽₃` | families `1/2, 1/2, 1/2`, `z = 1`; `2·2t³ = t³` but `T^♮x = 2t³ ≠ t³` | true | none |
| §2.1 identities | cosimplicial `δ^jδ^i = δ^iδ^{j−1}`, `i < j` | `δ¹δ¹ = δ²δ¹`, `δ⁰δ¹ = δ²δ⁰`, `δ¹δ⁰ = δ⁰δ⁰` | true | none |
| §2.2 `L_M`, curvature | `L = e₀/e₁` | `d₀₂L = e₀/e₂ = d₁₂L·d₀₁L`; sections `s₁e₁ = s₀e₀` | curvature 1, presents `M` | none |
| §2.2 cocycle criterion | `Y → X` arbitrary | cocycle condition is kept by `f^*`; sections of `G_X` over étale `U` are those of `G_U` | true | none |
| §2.3 charge, dual, morphisms | `A` of charge `g` | `(XY)^{−T} = X^{−T}Y^{−T}` gives charge `g^{−1}`; `vec(BXA^{−1}) = (A^{−T} ⊗ B)vec X` | true | none |
| §2.4 charge of a class | `B = d₁(F) A d₀(F)^{−1}` | the three identities cancel `d₁₂d₀(F)^{−1} d₀₁d₁(F)` | true | none |
| §2.5 | `X = ∅` (`r = 0`), `Y ≠ ∅` | `C⁰(X) = 0`, so `J = ∅`, rank `0 = 0·rank A`; uniqueness of `#J` from `G = F′^{−1}F` invertible over `C⁰(Y) ≠ 0` | true | none |
| §2.6 API | `t ∈ ℤ` | `M(t)` regular at `b − t`, dual at `b + t`: bound `b + |t|` | true | none |
| §2.7(ii) | `u : T → T′` | `u₁^a s₁ = A T^{−a} u₀^a s₀`; `T′ = T`: `ζ^a` | weight `a` | none |
| §2.8 (ii) | `g_Y = g′^q/Q^*g′`, `L = 1`, `T_X = c` | `curv 1 = 1 = g_Y^N`; `c^N = 1`; `T^*g_Y = g^q/Q^*g = curv c` | true | none |
| §2.9 | `q = 2`, full warp | `(2, −1, −1)`: `2`; `(1, −1, −1)`: `0`; weights `2` and `2q` | true | none |
| §2.10 | projection of point systems | surjective in each degree (extension by `1`), kernel acyclic: a cocycle lifts to a cocycle | "onto" holds | none |
| §3.1(ii), §3.3(ii) | `m = #α`; `e ↦ x + ⌈e/r⌉` | `mb + (m − 1)C ≤ m(b + c)`; `x + ⌈(2x + 2)/2⌉ = 2x + 1` | true | none |
| §3.2 | `f = id`; Frobenius of `𝔸¹` | cost 0, bonus 1; `P = Spec k[t]/(t^p)`, bonus of rank `p` | true | none |
| §3.3(iv) | balanced `a`, spindle `j₀` | charge of `H₀`: `∏_{plain ≠ j₀} g^{−a(j)} ∏_{tw} (Q^*g)^{−a(j)}`, equal to the required one because `f^*Q^*g′ = g^q/curv c = Q^*g` | true | none |
| §3.3(v) | `g_j = 1`, `E_j = 1`, `H₀ = A` | `D = T_*A·residual(T_*1) = T_*(A·bonus)` | true | none |
| §4.2 | `q = 2`, `x = 3`, `c = 0` | `1 + 12n²` against `n³`: `1729 > 1728`, `2029 ≤ 2197` | true | none |
| §5.1 | `b ≥ 0`; `b < 0`; `I = ∅`; `g = 1` | orders `< b + c_D` each, sum `< 2b + 2c_D ≤ d`; minors need `d ≥ 2b + c_⊗ + c_X`; extension needs `d ≥ b + c_X`, automatic for `b ≥ 0` and for `b ≥ −(2c_D + c_X + c_⊗)` | a threshold exists (question below on the route's constant) | none |
| §5.1 generic step | `S = uv^T` at a geometric point of `Spec K` | `[d₀₂(T) g − d₁₂(T) d₀₁(T)]·w = 0` with `w` unimodular: `curv T = g^{−1}` | `T^{−1}` is a generic line | none |
| Layer 5 Example | `(2, t)` over `𝔽₃((t))` | `2` is a non-square; norms from `𝔽₉((t))` have even valuation | true | none |
| §6.2 Checks | `ℙ¹_{𝔽_{p²}}` over `𝔽_p`; nodal conic; two points | `ω^{p^{2n}} − ω = 0`; `H⁰(O) = k`; kernels `W` and `V` | true | none |
| §6.2(iii) | `ρ = q^{−2m}` | `h⁰ ≥ q^{2n}`, rank `q^{2(n+m)}` | true | none |
| §6.3 | `x^{3T}, y^{3T}, z^{3T}` | a common zero gives `w = z − y = 0`, excluded | no common zero | none |
| §7.2(iii), (iv), (vi) | `A = H^{t−1}`; `n ≥ t + b + C` | difference `n·δ`; `t − n ≤ −(b + C)` gives `h² = χ`; `χ(W)/(R² rank A) ≤ χ(V)/R²` | true | none |
| §7.2(v) | `A_i → T_*(A_i·bonus)` | itself a motion (§3.3(v)), so bound `≤ d′ + #J·c ≤ b`; `χ` equal after the twist `H^{r(t−n)}` | true | none |
| unit 0.33 | section `j` of `p` | equaliser of `jp` and `id` is `S` (`pj = id`), so `j` is a base change of the diagonal | true | none |
| unit 1.8(d) | `ℙ¹`, `M = O(a)`, degree `q` map | `−qa − q + qC ≥ −qa − 1` iff `q(C − 1) ≥ −1` | true for `C ≥ 1` | none |
| unit 1.8, iterates | `c = C(Q)`, `q ≥ 2` | `qd + 2c ≤ q(d + c)`; then `d + 2c`; `n = 0`: `d ≤ d + 2c` | true | none |
| unit 1.8 Checks | `ℙ¹`, `d = 2`, `C₀ = 4` | `h⁰(O(4)) = 5`, `h⁰(O(5)) = 6`; sheaf generators miss `x³y³` in degree 6 (6 of 7) | true | none |
| unit 1.9 Checks | `ℙ²`, `ℙ¹` | `n ≤ 2 − C ≤ −1` iff `C ≥ 3`; `n ≤ −a − 1 = −(b + 2)` | true | none |
| unit 1.10 | `i`, `m` | surjectivity of `H^{i−1}(P ⊗ M) → H^{i−1}((R ⊗ M)|_{X_m})`; `h²(O(−4)) = 3`, `h²(O(−3)) = 1` | true | none |
| unit 2.27 Checks | `Spec k`, one point | differentials `0, id, 0`: `H⁰ = ℤ`, `H¹ = H² = 0` | true | none |
| unit 2.29 Checks | `O(−2) → O` on `ℙ¹` | `h¹`: `1 ≥ 0`; `χ`: `1 − (−1) = 2` | true | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | AlgebraicModuliForArithmeticGeometry §1.8 | addition of this package | yes | "polarised"; an API remark |
| 1.2 | SchemeAndStackFoundations §2.28 | addition | yes | an API remark |
| 1.3 | SchemeAndStackFoundations §0.34 | addition | yes | (e), in a remark and a Check |
| 1.4 | SchemeAndStackFoundations §0.9 | main | yes | schemes, morphisms, smoothness |
| 1.4 | SchemeAndStackFoundations §0.29 | main | yes | both named declarations are in the section |
| 1.4 | SchemeAndStackFoundations §0.34 | addition | yes | (a), (d), (e) |
| 1.4 | JacobianChallengePartII §0.0 | main | yes | bundles, morphisms, finitely many equalities |
| 1.5 | SchemeAndStackFoundations §2.5 | main | yes | Godement resolution on spaces |
| 2.1 | SchemeAndStackFoundations §2.27 | addition | yes | functoriality, structure sheaf |
| 2.2 | SchemeAndStackFoundations §2.27 | addition | yes | exactness |
| 2.3 | SchemeAndStackFoundations §2.27 | addition | yes | local triviality of 1-cocycles of groups |
| 2.5 | SchemeAndStackFoundations §0.32 | addition | yes | *rank_pushforward*, base change |
| 2.5 | SchemeAndStackFoundations §2.26 | addition | yes | lifts and the finite stalk formula |
| 2.6 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | definitions, (b) |
| 2.7 | AlgebraicModuliForArithmeticGeometry §§4.1–4.3 | main | yes | headings and §4.3 (`rootGerbeClass`) read |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | main | yes | `gerbeClass` |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | main | yes | noetherian base, weights in `ℤ/n`, local freeness |
| 2.7 | HeightsRationalPointsAndObstructions §2.30 | addition | yes | |
| 2.7 | SchemeAndStackFoundations §2.3 | main | yes | |
| 2.7 | SchemeAndStackFoundations §2.15 | main | yes | `etale_galois_comparison`; carrier question below |
| 2.7 | SchemeAndStackFoundations §2.27 | addition | yes | δ-functor isomorphism |
| 2.8 | SchemeAndStackFoundations §2.26 | addition | yes | |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | main | yes | universal homeomorphisms |
| 2.10 | SchemeAndStackFoundations §2.27 | addition | yes | *etaleGodement_pointSystem* |
| 3.1 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | (a)–(f) |
| 3.2 | SchemeAndStackFoundations §0.33 | addition | yes | section of a universally injective map |
| 3.2 | SchemeAndStackFoundations §2.28 | addition | yes | *eulerChar_nilpotentIdeal* |
| 4.1 | SchemeAndStackFoundations §0.34 | addition | yes | (b) |
| 4.2 | SchemeAndStackFoundations §0.34 | addition | yes | (b) |
| 5.1 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | (c) |
| 5.1 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | |
| 5.1 | SchemeAndStackFoundations §2.28 | addition | yes | |
| 5.2 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | |
| 5.2 | SchemeAndStackFoundations §2.28 | addition | yes | |
| 6.2 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | |
| 6.2 | SchemeAndStackFoundations §2.6 | main | yes | `ample_serre_vanishing` |
| 6.2 | SchemeAndStackFoundations §0.32 | addition | yes | |
| 6.2 | SchemeAndStackFoundations §0.34 | addition | yes | (c), (d) |
| 6.3 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | |
| 6.3 | AlgebraicModuliForArithmeticGeometry §1.10 | addition | yes | (b), (c) |
| 6.3 | SchemeAndStackFoundations §0.32 | addition | yes | |
| 6.3 | SchemeAndStackFoundations §0.34 | addition | yes | listed; the route does not name it |
| 6.3 | SchemeAndStackFoundations §2.28 | addition | yes | |
| 7.2 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | |
| 7.2 | SchemeAndStackFoundations §2.5 | main | yes | `noetherianSpace_vanishing` |
| 7.2 | SchemeAndStackFoundations §2.28 | addition | yes | |
| 7.2 | SchemeAndStackFoundations §2.29 | addition | yes | (c) |
| Conventions (iii) | SchemeAndStackFoundations §2.11 | main | yes | `finite_pushforward_exact` |
| unit 0.32 | SchemeAndStackFoundations §§0.2 and 0.4 | main | yes | `relativeSpec_modulesEquiv` in §0.2; §0.4 by heading |
| unit 0.33 | SchemeAndStackFoundations §0.23 | main | by heading | |
| unit 0.33 | SchemeAndStackFoundations §0.32 | addition | yes | |
| unit 0.34 | SchemeAndStackFoundations §0.29 | main | yes | |
| unit 0.34 | SchemeAndStackFoundations §0.32 | addition | yes | *pushforward_fibre* |
| unit 2.26 | SchemeAndStackFoundations §§2.1, 2.2 and 2.11 | main | yes | §§2.1, 2.2 by heading |
| unit 2.27 | SchemeAndStackFoundations §§0.12, 2.1, 2.5 and 2.15 | main | yes | *isHenselization_strictLocalRing* is in §0.12 |
| unit 2.27 | SchemeAndStackFoundations §2.26 | addition | yes | |
| unit 2.28 | SchemeAndStackFoundations §§2.5 and 2.6 | main | yes | |
| unit 2.29 | SchemeAndStackFoundations §§2.5 and 2.6 | main | yes | |
| unit 1.8 | AlgebraicModuliForArithmeticGeometry §1.5 | main | yes | `cmRegularity`, with Nitsure's Lemma 2.1 cited there |
| unit 1.8 | SchemeAndStackFoundations §2.6 | main | yes | |
| unit 1.8 | SchemeAndStackFoundations §0.32 | addition | yes | |
| unit 1.9 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | |
| unit 1.9 | SchemeAndStackFoundations §2.20 | main | yes | `cm_serre_duality` |
| unit 1.10 | AlgebraicModuliForArithmeticGeometry §§1.8 and 1.9 | additions | yes | |
| unit 1.10 | SchemeAndStackFoundations §0.32 | addition | yes | |
| unit 1.10 | SchemeAndStackFoundations §2.28 | addition | yes | |
| 2.30 | HeightsRationalPointsAndObstructions §2.6a | main | yes | the unit's own roadmap |
| 2.30 | AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2 | main | by heading | |
| 2.30 | SchemeAndStackFoundations §0.32 | addition | yes | |

### The two mechanical checks

Dependency direction: `depcheck: 67 roadmaps, 243 edges, 0 problem(s)`; no UPWARD, CYCLE or
`moved:` line.

Needs of the sections: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD,
NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- Declarations read: 0 in `Suggested.lean`; 7 in the Lean file of the unit 1.8 (2 definitions, 5
  theorems), each compared with its rule.
- Targets read: 28 numbered sections of the README and 11 supplier units, with every Check and
  Example.
- Headlines: the bridge (§2.7), the rank-one threshold (§5.1, with the barrier §5.2) and regular
  alphabets (§4.2); each is named in the module docstring as not statable with the carrier it
  lacks. Nothing is padding: the file declares nothing.
- Locators verified: 11 statement and page locators of OAI26TCD against the running heads
  (Definitions 3.2 and 3.5, p. 19; Section 3.5.1, p. 22; Lemmas 4.2–4.3, p. 23; Lemma 4.4, p. 24;
  Lemma 5.3, p. 26; display (5.2) and Lemma 5.4, p. 27; Lemma 5.5, p. 28); 6 of LIE08
  (Definitions 2.2.1.6 and 3.1.1.1, Remark 3.1.1.2, Lemmas 3.1.1.12 and 3.1.3.5, Proposition
  4.1.1.1); 57 files of OAI26lib at commit 25d68c0 named in the Locator lines, all present, with
  the about 150 declaration names the README gives in them each found declared there by name. Four statements
  were read against the README's: `Slab.Threshold` and `Slab.RankOne` (same hypotheses and
  quantifiers as §5.1), `Reservoir` (§6.1) and `supply` (algebraically closed field, §6.2(iii)).
- Pinned declarations: 36 names looked up, all present; `TauCeti.brauerCohomologyEquiv`,
  `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` and
  `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant` read with their statements.
- Checks tested: 39 rows of computed values above; none false, two unclear (C02, C03).
- Sibling citations checked: 68 rows above; 5 rest on a heading only.
- Supplier units: each is placed after the last unit of its layer on main with the next free id
  (0.31 → 0.32–0.34; 2.25 → 2.26–2.29; 1.7a → 1.8–1.10; 2.29 → 2.30), carries no record line, no
  gap, and cites sources only by locators a README already gives.
- Ownership: searched by object on main and in the open pull requests listed for this pass; no
  other text states the étale Godement cochains, twisted bundles as cochain matrices, boards or
  the uniform regularity rules. The open TwistedBundlesAndHermitianPencils owns none of them (C01).
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option`, gap wording or
  hidden text in the README, the units or the Lean files.
- Filed text: 7 sections compared (with its scope, conventions and closing paragraph); departures:
  none.

## Not verifiable

- Elaboration of `Suggested.lean` and of the Lean file of the unit 1.8: no Lean command may be run
  in this pass. The library names of the unit's file that I looked up (invertible sheaves, their
  powers and pull-back, ampleness, cohomology, generating sections) exist at the pins.
- The statuses "proved in OAI26lib": the declarations exist in the files named; nothing was built,
  and only four statements were read against the README's.
- The filed citation of DivisorClassesOnSurfacesOverFiniteFields: that roadmap is a board package
  whose README could not be read here. The README names it without section numbers and claims no
  discharge.
- The journal reference of LIE08: the arXiv version v4 was read; the publisher's page was not
  opened.
- The bodies of SchemeAndStackFoundations §§0.4, 0.23, 2.1, 2.2 and of
  AlgebraicModuliForArithmeticGeometry §§4.1, 4.2: checked by heading.

## Questions for the author

- §5.1, route: with `C = 2c_D + 2c_X + c_⊗`, the extension step needs `d ≥ b + c_X`, which follows
  from `d ≥ 2b + C` only when `b ≥ −(2c_D + c_X + c_⊗)`. A nonzero bundle of bound `b` has `b`
  bounded below by a constant of `(X, L)` (generation at `b + C′` against negative vanishing at
  `−(b + C″)`), so a threshold exists; is the route's `C` meant to absorb that constant? I did not
  open the proof file for the constant it takes.
- §2.7(iii) (carried from round 1): SchemeAndStackFoundations §2.15 states its comparison with
  ProfiniteCohomology's continuous cohomology of `galoisModule K F`, and
  `TauCeti.brauerCohomologyEquiv` lands in Mathlib's `continuousCohomology` of `UnitsCoeff K`. Is
  the identification of the two carriers a stated target somewhere? I did not open
  ProfiniteCohomology.

## Source issues

- none

Source independence: 12 passages compared with 3 sources (OAI26TCD Definitions 3.2 and 3.5, Section 3.5.1, the proof of Lemma 5.3 and Lemma 5.5; LIE08 Definitions 2.2.1.6 and 3.1.1.1 and Lemma 3.1.1.12; the module docstrings and statements of OAI26lib RankOne, Barrier, Reservoir and Supply), none shared beyond formulas and standard names; largest share OAI26lib, 59 of 82 source mentions; contents compared with OAI26lib's folders and with the sections of OAI26TCD: independent (Layers 4–7 take the manuscript's Lemmas 5.3, 5.5, 5.4 and 5.3(ii) in another order, forced by the needs of §§5.2, 6.3 and 7.2; no layer maps onto one folder).

Research link: Layers 3–7 are the estimates behind the uniform rank gap of OpenAI (2026), The Tate conjecture for divisors in positive characteristic (its Lemmas 5.3–5.5), in the form of its formal library; §2.7 ties the cochain model to twisted sheaves on `μ_n`-gerbes, Lieblich (2008). Rests on the README and on both texts as read.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the published-mathematics, personal-mathematics and importance tests for the threshold, the alphabets and the cochain model, carried by github.com/openai/math (declarations read). Field: algebraic geometry. The bridge rests on Lieblich, Compos. Math. 144 (2008), venue from the manifest's DOI. No source author is the pull request's author.

## For the human reviewers

- **Licence.** OAI26TCD and OAI26lib come from a repository under Apache-2.0 whose copyright placeholder is not filled in (the filed text and `sources.toml` record it); the README restates the library's definitions in prose.
- **Licence.** The definitions `IsRegularAt` and `HasBound` of the unit 1.8 share their notion, and `HasBound` its name, with OAI26lib `CoherentSheaves/Bound.lean` (`ModSh.Regular`, `ModSh.HasBound`); carriers and binders differ.
- **Not tested.** The venue of LIE08 was taken from the manifest; the publisher's page was not opened.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6e4c0986a97dde1d2aff6ea663f5d54013472003", "job": "RT-RankGapsOnThickCrosses~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
