<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41289#issuecomment-7921037579 -->
Red team round 1 pass b (claude) of 6d1758b

Verdict: needs_changes

**Source independence:** 14 passages compared with 4 sources (OAI26TCD Definitions 3.2–3.5 and Lemmas 5.3–5.5; StacksEtale 03PO, 04C2, 03QP, 04FZ; LIE08 2.2.1.6, 3.1.1.1; the module docstrings of OAI26lib RankOne, Barrier and Approx), none shared beyond formulas and standard names; largest share OAI26lib, 60 of 83 source mentions (all 28 Locator lines); contents compared with OAI26lib's folders and with the sections of OAI26TCD: independent (the cochain model, the suppliers' rules and the comparisons are split by what §§4.2, 5.1 and 7.2 need; no layer maps onto one folder or one section).

**Research link:** Layers 3–7 are the estimates behind the uniform rank gap that OpenAI (2026), The Tate conjecture for divisors in positive characteristic, uses (its Theorem 5.1 and Lemmas 5.3–5.5); §2.7 ties the cochain model to twisted sheaves on `μ_n`-gerbes as in Lieblich (2008). Rests on the README's Summary and on both texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the threshold, regular alphabets and the cochain model are carried by github.com/openai/math (declarations read), which meets the published, personal and importance tests; field: algebraic geometry; §2.7(ii) is the roadmap's own comparison with Lieblich, Compos. Math. 144 (2008), venue from the manifest's DOI.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second Example of Layer 1 says that a smooth projective surface with a smooth ample curve is a board "by §1.4(ii)", which §1.4(ii) does not give and which the Check of §1.2 refutes for the curve named

   A reader takes the bullet "A smooth projective surface over `𝔽̄_p` with a smooth ample curve, by
   §1.4(ii)" (Layer 1, Examples, line 435) as saying that such a pair carries boards. §1.4(ii) starts
   from a panel with `X` and `D` smooth: it needs `H_x = H`, two further sections `y`, `w` of `H` with
   `[y : w] : D → ℙ¹` finite flat of rank `d ≥ 2`, and `2d` rational marked points separated by marks.
   Nothing in the roadmap produces these from a surface and an ample curve, and for the curve itself
   the claim is false: on `ℙ²` with `D` a line, `H = O(1)`, the rank of `[y : w]` is `1·1 = 1 < 2`,
   which is the roadmap's own Check in §1.2 ("lines give no panel", line 193). The smallest repair is
   to say what §1.4(ii) gives: "A panel over `𝔽̄_p` whose surface and curve are smooth carries boards
   of scale `p^n` for all `n` divisible by some `n₀`, by §1.4(ii); the panel is a hypothesis (on `ℙ²` a
   line gives none, §1.2)." Tested on the refuting instance: `ℙ²` with a line is no panel, so the
   reworded bullet says nothing about it, and the conic flag of the first bullet (`d = 4`) is covered.

2. **F02** (P2) §2.8(ii) states the transport of levels "with the same `N`", which is stronger than the filed statement, and its status line records that the cited declaration proves existence only

   The filed text (board issue 40650, §2(h), statement (ii)) reads: a tilt synchronised with `Q`
   transports `L` to some level `L′`, with the remark that the formal proof keeps `N` and its statement
   is existence only. The README (§2.8, "Prove" (ii), line 812) makes "with the same `N`" part of the
   statement, and the Status line of §2.8 (lines 845–847) says OAI26lib "states the existence of `L′`;
   its proof keeps `N`", so the status "proved in OAI26lib … at the declarations named" covers the
   filed form only. The stronger clause is true: (L2) applied to `T` with `n = N`, `g = 1` on the
   target and `h = g_L` gives `g′` with `g′^N = 1` and `T^*g′ = g_L`, and likewise `c′`; uniqueness on
   `D` (where `T|_D` is again integral, universally injective and surjective) gives `g′|_D = 1`. No
   later section uses it (§§3.3(iv), 4.1 and 4.2 use transport and badness only). Smallest repair:
   state (ii) as filed ("transports every level `L` to some level `L′`") and keep the clause as its own
   sentence beside it, "`L′` can be taken with the same `N`: the route below lifts roots of order `N`",
   with the status sentence already there.

Two findings (both P2), six small corrections and two format notes. The README (all 1858 lines),
`Suggested.lean` (35 lines, no declaration), the eleven units under `additions/` and the one Lean
file there were read whole. No mathematical statement of Layers 1–7 or of the additions was found
false; the two findings are an example that claims more than §1.4(ii) gives, and one filed statement
carried in a stronger form.

## C01 — The rule "§6(b)(ii) is §6.2(ii)" sends the consumers' citation of the supply to the statement on evaluation-completeness

The paragraph "Section numbers" of the Conventions (lines 98–100) tells other roadmaps that a letter
names the position, with the example "§6(b)(ii) is §6.2(ii)". In the filed text (board issue 40650,
§6(b)) item (i) holds two statements (split evaluation of `Q^n_*M`, and split evaluation giving
evaluation-completeness) and item (ii) is the supply. §6.2 numbers these (i), (ii), (iii), so the
supply is §6.2(iii) and a citation "§6(b)(ii)" written against the filed lettering (the triage
record of this package lists exactly that citation for the continuation) lands on the wrong
statement. The same shift occurs in §3.3: the filed §3(c)(iv) holds the three clauses that are now
§3.3(v). Either say in that paragraph "§6(b)(ii) is §6.2(iii), and the last three clauses of
§3(c)(iv) are §3.3(v)", or number the second statement of §6.2 as the second half of (i).

## C02 — §6.3 does not say where the bound `C` of a shadow comes from, and its *Needs:* line omits §3.1

The vacuum statement (line 1431) asserts that a shadow on `D_{qA}` of a reservoir of bound `b` is
"bounded by `C`" for all large `C`. That is the pull-back rule §3.1(vii) with `g = ι_{qA}`, `q = 1`
(a bundle of bound `b` on `X` restricts to one of bound `b + C′` on `D_{qA}`); the filed text says
so in §3(a)(vii). The route of §6.3 (lines 1439–1453) has no bullet for it and the *Needs:* line
(line 1465) lists neither §3.1 nor the regularity section of AlgebraicModuliForArithmeticGeometry.
Add the sentence to the route and `3.1` to the *Needs:* line and the Dependencies paragraph; no
cycle arises (§6.2 already needs §3.1). Of the same kind: the API bullets of §1.2 use
AlgebraicModuliForArithmeticGeometry §1.8 (the word "polarised") and SchemeAndStackFoundations §2.28,
which its *Needs:* line does not list; mark them as used by those remarks only.

## C03 — §2.5 and §1.3 ask "finite, flat, of the same rank at every point" while the supplier unit they rest on asks "finite, flat and locally of finite presentation"

§2.5 (line 591), the tilts of §1.3 and §3.1(iii) use the rank and projection statements of the
unit added as SchemeAndStackFoundations §0.32, whose *rank_pushforward* and *finiteFlatDualizing*
assume local finite presentation. The two hypotheses agree (a finite flat module whose fibre rank
is locally constant is finite projective), but no cited section or pinned declaration says so, and
Mathlib's docstring of `AlgebraicGeometry.Scheme.Hom.finrank` promises local constancy only under
finite presentation. One sentence in §2.5 ("constant rank makes `f` finite locally free"), with the
standard reference, or the words "locally of finite presentation" in the hypotheses, closes it.

## C04 — The Check "An infinite field is needed" of §6.4 is not on a panel

§6.4 is stated on a panel (a surface), and its Check (lines 1485–1487) uses `ℙ¹_{𝔽₂}` with three
marked points. It shows that the route's choice of sections fails over `𝔽₂`, not that the statement
fails on a panel over a finite field. Label it so ("the route's choice of a common basis needs an
infinite field: on `ℙ¹_{𝔽₂}` …"), or give a panel.

## C05 — The Check "Class sign" of §2.7 cites AlgebraicModuliForArithmeticGeometry §4.20 over "a field"; that Check there is over an algebraically closed field

Line 739 works on `ℙ¹` "over a field with `n` invertible" and says §4.20 gives the root gerbe the
class `1 mod n`. The Check of §4.20 on main is for `k` algebraically closed and `n > 1`; over a
general field the statement that covers the use is `rootGerbeClass` of §4.3 (the class is the
Kummer boundary of `[O(1)]`). Write "over an algebraically closed field", or cite §4.3 for the
class. The computation itself is consistent: `[g] = [(∂S)^{−1}] = −δ[O(1)]` and the band is
inverted by `T ↦ S·T^{−1}`.

## C06 — Two changes add SchemeAndStackFoundations §§0.32–0.34

An open revision of SchemeAndStackFoundations (pull request 4629 of the roadmap repository) adds
its own §§0.32–0.34 at the end of Layer 0, the ids this package's three units carry. The second to
merge renumbers its addition and its citations.

## N01 — *Needs:* lines name the added supplier sections by layer and subject

Thirty-odd *Needs:* items read "SchemeAndStackFoundations Layer 2 (its section on …)" while the
Dependencies paragraphs and the table of the Conventions give §ids. Once the units are in their
suppliers, the *Needs:* lines can cite `SchemeAndStackFoundations §2.27` and the like, as the
contracts already do; the same holds for the *Needs:* lines of the units 1.8, 1.10 and 2.30.

## N02 — Rule (f) of the unit 1.8 does not repeat that `(X, L)` is polarised

"For a surjective closed immersion `i : Z → X` there is `C ≥ 0` …" relies on the sentence before
the list; rules (b)–(e) each name their polarised schemes. Add "for `(X, L)` polarised".

## Citations of other roadmaps

All sections are new; one row per cited section. "added" means the section is a unit of this
package (`additions/`), read there; the others were opened on main of the roadmap repository.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SchemeAndStackFoundations §0.9 | main | yes: descent of finitely presented data, `spreading_out_models` | |
| 1.4 | SchemeAndStackFoundations §0.29 | main | yes: `finrank_relativeFrobenius_of_smoothOfRelativeDimension`, `isUniversalHomeomorphism_frobenius` | |
| 1.4 | SchemeAndStackFoundations §0.34 | added | yes: (a) `F^*L ≅ L^{p^e}`, (d), (e) rank `p^{ne}` | cited by layer and subject |
| 1.5 | SchemeAndStackFoundations §2.5 | main | yes: `G⁰(F) = ∏_x (i_x)_*F_x` on a space | |
| 2.1, 2.2, 2.3, 2.10 | SchemeAndStackFoundations §2.27 | added | yes: functor `G`, exactness, local triviality of 1-cocycles of sheaves of groups, strict functoriality, point systems, `Γ(X, G(O)) = ∏ O^sh` | |
| 2.5 | SchemeAndStackFoundations §0.32 | added | yes, under local finite presentation | C03 |
| 2.5 | SchemeAndStackFoundations §2.26 | added | yes: lifts with the same field, finite stalk formula | |
| 2.6, 3.1 | AlgebraicModuliForArithmeticGeometry §1.8 | added | yes: (a)–(f); 3.1(i)–(vii) each match a rule | |
| 2.7 | AlgebraicModuliForArithmeticGeometry §§4.1–4.3 | main | yes: gerbes, bandings, neutralisations, `rootGerbeClass` | |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | main | yes: `gerbeClass`, `gerbeClassification`, class zero iff neutral | C05 |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | main | yes: `TwistedModule(𝒢, i)` by the character `ζ ↦ ζ^i`, noetherian `X`, fppf `μ_n`-gerbe | the side of the action is read from Lieblich, as §2.7 says |
| 2.7 | HeightsRationalPointsAndObstructions §2.30 | added | yes: weight kept, rank `d·r`, projection formula, base change | |
| 2.7 | SchemeAndStackFoundations §2.3 | main | yes: torsors and classes | |
| 2.7 | SchemeAndStackFoundations §2.15 | main | yes: `etale_galois_comparison` | |
| 2.8 | SchemeAndStackFoundations §2.26 | added | yes: unique lift for integral universally injective maps | |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | main | yes: equivalence of small étale sites and invariance of `Sheaf.H` | it consumes SchemeAndStackFoundations §0.23a; citation as filed |
| 3.2 | SchemeAndStackFoundations §0.33 | added | yes: a section of a universally injective map is a nilpotent thickening | |
| 3.2, 5.1, 5.2, 6.3, 7.2 | SchemeAndStackFoundations §2.28 | added | yes: filtration of a bundle on `nD`, `χ` along a nilpotent ideal | |
| 4.1, 4.2 | SchemeAndStackFoundations §0.34 | added | yes: (b) cartesian Frobenius square of zero schemes | |
| 5.1, 5.2, 6.3, 7.2 | AlgebraicModuliForArithmeticGeometry §1.9 | added | yes: vanishing for `i < e`, `n ≤ −(b + C)` | |
| 5.1 | AlgebraicModuliForArithmeticGeometry §1.8 | added | yes: (c) tensor rule | |
| 6.2 | AlgebraicModuliForArithmeticGeometry §1.8; SchemeAndStackFoundations §§2.6, 0.32, 0.34 | added; main; added; added | yes: iterates rule; `ample_serre_vanishing`; projection formula; (c), (d) | |
| 6.3 | AlgebraicModuliForArithmeticGeometry §1.10 | added | yes: (b) with `x^{3T}, y^{3T}, z^{3T}`; (c) with `Q` | |
| 6.3 | SchemeAndStackFoundations §§0.32, 0.34 | added | yes | C02 for the missing §3.1 |
| 7.2 | SchemeAndStackFoundations §2.5 | main | yes: `noetherianSpace_vanishing` | |
| 7.2 | SchemeAndStackFoundations §2.29 | added | yes: (c) both inequalities | |
| unit 0.32 | SchemeAndStackFoundations §§0.2, 0.4 | main | yes: `relativeSpec_modulesEquiv`; quasi-coherent direct images | |
| unit 0.33 | SchemeAndStackFoundations §§0.23, 0.32 | main; added | yes | |
| unit 0.34 | SchemeAndStackFoundations §§0.29, 0.32 | main; added | yes: `iterateFrobenius_appTop_apply` | |
| unit 2.26 | SchemeAndStackFoundations §§2.1, 2.2, 2.11 | main | yes: `finite_pushforward_exact`, base change for integral `f` | |
| unit 2.27 | SchemeAndStackFoundations §§0.12, 2.1, 2.2, 2.5, 2.15, 2.26 | main; 2.26 added | yes: *Scheme.isHenselization_strictLocalRing*, Leray | |
| units 2.28, 2.29 | SchemeAndStackFoundations §§2.5, 2.6 | main | yes | |
| unit 1.8 | AlgebraicModuliForArithmeticGeometry §1.5; SchemeAndStackFoundations §§2.6, 0.32 | main; main; added | yes: `cmRegularity`; finiteness of `H⁰`; `ω_f` | |
| unit 1.9 | AlgebraicModuliForArithmeticGeometry §1.8; SchemeAndStackFoundations §2.20 | added; main | yes: `cm_serre_duality` | |
| unit 1.10 | AlgebraicModuliForArithmeticGeometry §§1.8, 1.9; SchemeAndStackFoundations §§0.32, 2.28 | added | yes | |
| unit 2.30 | HeightsRationalPointsAndObstructions §2.6a; AlgebraicModuliForArithmeticGeometry §§4.1, 4.2; SchemeAndStackFoundations §0.32 | main; main; added | yes | |

No citation of a later roadmap: the four suppliers are on main, none of them cites this roadmap,
and SchemeAndStackFoundations names AlgebraicModuliForArithmeticGeometry only in boundary remarks
(no supplier edge back), so the units added to AlgebraicModuliForArithmeticGeometry and
HeightsRationalPointsAndObstructions create no cycle.

Dependency check, output: `depcheck: 66 roadmaps, 235 edges, 0 problem(s)` (no UPWARD, CYCLE or
`moved:` line). Section check, output: `sections: 0 finding(s) against 73c82ecef7e1 (CYCLE,
UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Headline theorems and `Suggested.lean`

Headlines of the README: the bridge (§2.7), the rank-one threshold (§5.1, with the barrier §5.2),
regular alphabets (§4.2). `Suggested.lean` declares nothing and its docstring names all three with
the missing carriers. Checked at the pins: neither library has Godement cochains on the étale site
(Tau Ceti's `TauCeti.Topology.godementResolution` is on topological spaces), twisted modules on a
banded gerbe, or boards; so none is statable and no stand-in is written. No padding: there is no
declaration. The uniform regularity rules are stated in the Lean file of the unit 1.8 (two
definitions with bodies, five theorems, no `set_option`, `theorem` throughout, every hypothesis in
the signature: properness over a Noetherian ring, ampleness, `[IsFinite f] [Flat f]`, `0 < q`,
`2 ≤ q`, the isomorphisms `f^*K ≅ L^r`).

| declaration (unit 1.8) | README statement | compared | result |
|---|---|---|---|
| `IsRegularAt L M b` | `H^i(M ⊗ L^n) = 0`, `i > 0`, `n ≥ b` | `ℙ¹`, `O(−1)`: regular at 0 (`H¹(O(−1)) = 0`), not at −1 (`H¹(O(−2)) = k`) | agrees |
| `HasBound L M b` | `M` and `Hom(M, O)` regular at `b` | `ℙ¹`, `O(5)`: `O(5)` at −6, `O(−5)` at 4, least bound 4 | agrees |
| `exists_generatingSections_of_isRegularAt` | (b) | `C : ℕ` before `M`, `b`, `t`; coherent as quasi-coherent of finite type | agrees |
| `exists_isRegularAt_tensor` | (c) | `ℙ¹`: `O(α) ⊗ O(β)` regular at `(−α−1) + (−β−1) + 1`, so `C ≥ 1` is needed and suffices | agrees |
| `exists_isRegularAt_pullback` | (d), locally free case | `ℙ¹`, degree `q`: `O(qa)` regular at `−qa − 1 ≤ q(−a − 1 + C)` iff `q(C − 1) ≥ −1` | agrees; the coherent flat clause is README only |
| `exists_hasBound_pushforward` | (e) | `ℙ¹`, char 2, `F_*O(1) = O ⊕ O`: `O(1)` at `−2 = 2·(−1)`, image regular at −1 | agrees |
| `exists_hasBound_pushforward_iterate` | (e) iterates | induction: bound `q^{n+1}d` ↦ `qd + 2c ≤ q(d + c)` ↦ `d + 2c`; `2c ≤ qc` needs `q ≥ 2` | agrees |

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 flag; `y, w` generate `H` on `D_m` | `ℙ²`, `(x, y, w)`; `(x, y, y)` | common zero of `(x, y, y)` at `(0:0:1)`; on `D_m`, `x` nilpotent so a common zero of `y, w` would be one of all three | sound | none |
| 1.2 panel; rank of `[y : w]` | `ℙ²`, `O(a)`, `a = 1, 2` | `a² = 1, 4`; `σ^*m` defined since `z = ` the other axis `≠ 0` at a marked point | sound | none |
| 1.3 tilt, API | identity; point flags; `𝔸¹` translation; conic involution; char 2 Frobenius on `D_2` | `∂`: `2·2t³ = t³` in `𝔽₃`; `y² + w² − z² = −2yw`; `x = Y² − XZ` on `(s² : st : t²)` gives 0, `y = s⁴ − t⁴`, `u⁴ = ±1` has 4 roots each for `p` odd, `u ↦ −u` fixes none; basis `1, u, v, uv` gives rank 4 | all Checks true | none |
| 1.4(i) | `e = 0`; `X = ∅`; `k ⊄ 𝔽_{p^e}` | `π∘F = F_k∘π`, equal to `π` iff `a^{p^e} = a` on `k`; identity contractive on `∅`, so "nonempty" is needed | sound | none |
| 1.4(ii) | `ℙ²` coordinate flag; marks of unbounded degree | rank 1 so no panel; `Q = F ∘ (id × F_k^{−n})` | sound | none |
| Layer 1 Examples, second bullet | `ℙ²`, `D` a line | rank `1 < 2`, no panel | overclaim | R01 |
| 1.5(i)–(iii) | `Spec ℚ`, `x = y = w = 1`; `𝔽₃[t, v]`, `t ↦ 2t³` | frame `z = 2` gives `x = 1/2`, `z = 1`; `ε_p = 1` from the frame equation; `T^♮x = 2t³ ≠ t³` | sound | none |
| 2.1 coface identities | Čech picture on `f(x₀)` | `d₀₂d₀ = d₀₁d₀ = f(x₀)`, `d₁₂d₀ = d₀₁d₁ = f(x₁)`, `d₀₂d₁ = d₁₂d₁ = f(x₂)`; `∂∂u = 1` after three cancellations | sound | none |
| 2.2 curvature, `L_M` | frame `e ↦ ue` | `L_M ↦ L_M·∂u`; `curv(∂u) = 1` | sound | none |
| 2.3 charge, dual, vec | `A = d₁(e)d₀(e)^{−1}`; `A^T`; empty index | `d₁₂A·d₀₁A = d₀₂A` by `d₁₂d₀ = d₀₁d₁`; `d₀₂(A^{−T}) = g^{−1}d₁₂(A^{−T})d₀₁(A^{−T})`; `vec(BXA^{−1}) = (A^{−T} ⊗ B)vec X` | sound | none |
| 2.4 classes | `X = ∅`, sizes 1, 1 and 1, 2 | zero ring: all isomorphic; equal iff sizes equal | sound | none |
| 2.5 direct image | `r = 0` (`X = ∅`, `Y ≠ ∅`); identity; `Spec k ⊔ Spec k` | `J = ∅` forced as `C⁰(Y) ≠ 0`; rank `0·rank A`; rank `2·#I` | sound | C03 |
| 2.6 bounds, readiness | `ℙ¹`, `O(−1)`; elliptic curve, `O(P)` | bound 0 (`O(−1)` at 0, `O(1)` at −2); ready at `t` iff `t ≥ −1`; `O(P)` not generated | sound | none |
| 2.7(i)–(iii) | `n = 3`, `a = 1`; `ℙ¹` root gerbe; `Spec k ⊔ Spec k`; `K = ℝ` | `d₁(u^a s) = A T^{−a} d₀(u^a s)` when `T′ = T·∂u`; `[g] = −δ[O(1)]` both ways; ranks `(1, 2)` not represented; `ℝ^×/N(ℂ^×) = {±1}` | sound | C05 |
| 2.8 (L1), (L2), levels | `D → D_2`, `n = 2`; `N = 1`; lift along `T` with `n = N` | `(1 + ε/2)² = 1 + ε`; `μ_n` of both strict henselisations has `n` elements; `g′^N = 1`, `T^*g′ = g`, `g′\|_D = 1` | sound; (ii) stronger than filed | R02 |
| 2.9 loom | `q = 2`, `a = (2, −1, −1)`, `(1, −1, −1)` | sums 2 and 0; charge `(Q^*g)^a (g^q/Q^*g)^a = g^{qa}`; full warp weight `q + q = 2q` | sound | none |
| 2.10 point systems | `Spec k`, `P′ = {k^sep}` | `C⁰_{P′} = k^sep`; `G_{P ∪ P′}` contains `G_P` as a factor, so the projection is split onto | sound | none |
| 3.1(i)–(vii) | `α = ∅`; `m` factors | `mb + (m − 1)C ≤ m(b + c)` for `c ≥ C ≥ 0`; unit class not of bound 0 on a curve of genus ≥ 1 | sound | none |
| 3.2 radicial trade | identity; Frobenius of `𝔸¹` at a point | `P = S`, cost 0; `P = Spec k[t]/(t − b)^p`, bonus of rank `p`, `χ` multiplied by `p` | sound | none |
| 3.3 motions | `#J = 2`; iterates | rank `r^{2·#J} = r⁴`; `e ↦ x + ⌈e/r⌉` maps `[0, 2x + 2]` to `[0, 2x + 1]` for `r ≥ 2`; `f^*(g′^q curv(c′)^{−1}) = Q^*g` | sound | none |
| 4.1, 4.2 | `q = 2`, `x = 3`, `c = 0` | `1 + 12n²`: 1729 > 1728 at `n = 12`, 2029 ≤ 2197 at `n = 13`; weight of a row `Σ_j f(j)`; `F_*G_z` of charge `g′^z` | sound | none |
| 5.1 threshold | `I = ∅`; `g = 1`; `e = 1`; `2 × 2` minors | no nonzero section, vacuous; `1 = curv 1`; `H¹(O(−dD))` grows on a curve; `(1, c/a)^T(a, b)` has entry `cb/a = d` | sound; definition equals the formal `Slab.Threshold` field by field | none |
| 5.2 barrier | `g = 1`, `A = A′ = O`; `n ≥ max(1, 2b + C, b + c)` | both have sections; tails `A\|_D ⊗ H^{−j}`, `j ≥ b + c`, have no sections | sound | none |
| Layer 5 Example | `k = 𝔽₃((t))`, `(2, t)` | 2 a non-square mod 3; `t` of odd valuation is no norm from `𝔽₉((t))` | sound | none |
| 6.1 | `ℙ¹`, `O(1)` | `O² → O(1)` not injective on fibres; `Hom(O(1), O) = 0` | sound | none |
| 6.2(i)–(iii) | `ℙ¹_{𝔽_{p²}}` over `𝔽_p`; two lines; two points | `ω^{p^{2n}} = ω` kills `(ω^{p^n}, −1)`; `H⁰(O) = k`; kernels `W`, `V`; `h⁰/rank ≥ q^{−2m}` | sound | none |
| 6.3 vacuum | `x^{3T}, y^{3T}, z^{3T}`; shadow of bound `b` | common zero would give `w = z − y = 0`; `H⁰(E) ≅ H⁰(E\|_{D_m})` once `H^i(E(−m)) = 0`, `i = 0, 1`; bound on `D_{qA}` from §3.1(vii) | sound; one input unlisted | C02 |
| 6.4 | `ℙ¹_{𝔽₂}`, three points | `X`, `Y`, `X + Y` each vanish at one point | true, not a panel | C04 |
| 7.1 | pair warp; empty indices | `1 − 1 = 0`; all normalised dimensions 0 | sound | none |
| 7.2(i)–(vi) | `ℙ²`, line, `n = 2`; `A = H^{t−1}` | `χ(O_{2D}) = 1 + 0`; difference `n·δ`; (iv): `t − n ≤ −(b + C)`, `h² = χ`; (vi): ranks `R²·rank A`, `R²` | sound | none |
| unit 0.32 | `ℤ[t]/ℤ`, `G = ℤ/2`; `𝔸² ∖ 0`; `k[s, t]/(s, t)²` | `𝔽₂[t]` both sides; `k[y] ⊂ k[y, y^{−1}]`; socle of dimension 2, so `ω_f ≇ O` | sound | none |
| unit 0.33 | `t ↦ t^p`; two points; `k[ε]` | `(u − t)^p = 0`, order exactly `p`; diagonal not surjective; `(ε)² = 0` | sound | none |
| unit 0.34 | `𝔸¹`, `k` perfect and `k = 𝔽₂(s)` | fibre `k[t]/(t^p)` of dimension `p`; dimension `2·2 = 4` over `𝔽₂(s)` | sound | none |
| unit 2.26 | `ℂ/ℝ`; `k = 𝔽₃(t)^sep` | two lifts, stalk `ℤ²`; no lift with field `k`, one with `k̄` | sound; matches Stacks 04C2, 03QP, 04FZ | none |
| unit 2.27 | `Spec k`, one point; `P(X)` with separably closed fields | differentials `0, id, 0, …`; `−1` at `id` pulls back to 1 | sound | none |
| unit 2.28 | `ℙ²`, line; dual numbers | `1 + 0 = 1 = 1 − χ(O(−2))`; `2 = 1 + 1` | sound | none |
| unit 2.29 | `O(−2) → O` on `ℙ¹`; `O → O(1)` | `h¹`: `0 ≤ 1`; `χ`: `1 − (−1) = 2`; `1 ≤ 2` | sound | none |
| unit 1.8 | Checks 1–5 | `c ∈ {4, 5}`; span in degree 6 misses `x³y³` (6 of 7); `F_*O(1) = O ⊕ O` from `χ = 2` and `H¹(O(−1)) = 0` | sound | N02 |
| unit 1.9 | `ℙ²`, `O`; `ℙ¹`, `O(a)` | `b = −2`, vanishing for `n ≤ −1` needs `C ≥ 3`; `n ≤ −a − 1 = −(b + 2)` | sound | none |
| unit 1.10 | `ℙ²`, `X_4`, `i = 1`; empty cover | `h¹(O_{X_4}) = h²(O(−4)) = 3`, target of dimension 1, three maps dual to `k³ ↠ H⁰(O(1))`; connecting map zero from two surjections | sound | none |
| unit 2.30 | `Bμ₃`, `i = 2`, two-point cover; empty cover | rank `1 ↦ 2`, weight stays 2 (not `2·2 = 1`); rank `0 = 0·r` | sound | none |

## Verified sound

- Declarations read: 0 in `Suggested.lean`; 7 in the Lean file of the unit 1.8 (2 definitions, 5
  theorems), compared with the README as tabled. Targets read: 28 numbered sections, 4 conventions,
  11 added units.
- Checks tested: every Check of the README (52) and of the units (32) recomputed; none false, one
  mislabelled (C04).
- Locators verified: OAI26TCD, all 13 statement numbers with their printed pages (Definitions
  3.2–3.5 p. 19, 3.7–3.10 pp. 20–21, Section 3.5.1 and Definition 4.1 p. 22, Lemmas 4.2–4.3 p. 23,
  4.4 p. 24, 5.3 with its item (ii) p. 26, display (5.2) and Lemma 5.4 p. 27, Lemma 5.5 p. 28);
  StacksEtale tags 03PO, 04C2, 03QP, 04FZ, 04HX with the numbers the units give; LIE08 Definitions
  2.2.1.6 and 3.1.1.1, Remark 3.1.1.2, Lemmas 3.1.1.12 and 3.1.3.5, Proposition 4.1.1.1; OAI26lib,
  138 declaration names in 43 files, each found in the file the Locator line names, and the
  statements of `Slab.Threshold`, `Slab.RankOne` with its instance, `Barrier`, `barrier`, `Batch`,
  `Approx`, `eventually_approx`, `Reservoir`, `VacuumBase`, `ChargedData` and `Ahead` compared
  clause by clause with §§5.1, 5.2, 2.9, 4.1, 4.2, 6.1, 6.3 and 7.1.
- Pinned declarations: all 8 Mathlib and 6 Tau Ceti names of the supplier contracts, and all 34
  library names the units cite, exist at the pins under the names given.
- Sibling citations checked: 35 rows above. Ownership: the roadmaps on main and the open roadmaps
  were searched for the étale Godement cochains, regularity at a twist for an ample bundle,
  negative vanishing, detection on thickenings and the direct image of twisted modules; no second
  owner. HeightsRationalPointsAndObstructions §2.6a uses the finite locally free direct image in a
  proof without stating it; the unit 2.30 states it.
- Units as supplier additions: ids `0.32–0.34`, `2.26–2.29` (SchemeAndStackFoundations ends its
  Layers 0 and 2 at 0.31 and 2.25), `1.8–1.10` (AlgebraicModuliForArithmeticGeometry Layer 1 ends
  at 1.7a), `2.30` (HeightsRationalPointsAndObstructions Layer 2 ends at 2.29) are the next free
  ones; no unit carries a record line or a gap; each cited source locator is one the consumer's or
  the supplier's README gives (Nitsure Lemma 2.1; Stacks 59.33.1; Lieblich 3.1.3.5 and 4.1.1.1).
- Policy: no machine path, no pull-request number, no `lemma`, no `set_option`, no process words
  in the README, the Lean file or the units.
- Filed text: 7 sections compared (24 lettered items, the four conventions and the closing
  paragraph); departures: R02.

## Beyond the filed text

Read and found true: §1.5 as a section of its own with (i)–(iii); the general flags and tilts of
§§1.1–1.3 with specified isomorphisms; §2.3(i) essential surjectivity; the decided sign and the
class `[g]` in §2.7, and (iii) for every `g`; §2.10; all Checks and Examples (R01 excepted); the
unit 1.10 (the filed route names the detection, its *Needs:* does not); base change in the unit
2.30; *finiteFlatDualizing* in the unit 0.32.

## Not verifiable

- The elaboration of the Lean file of the unit 1.8: no Lean command may be run in this pass. The
  names it uses exist at the pins; the earlier reports record a clean elaboration.
- `EtIntegralBC.functionBSD` in OAI26lib `SharedResults.lean` (Scope, "Provenance and status"): the
  file was not among the texts available.
- The filed citation of DivisorClassesOnSurfacesOverFiniteFields §§8 and 11 (board issue 40650,
  "Owned elsewhere" and the closing paragraph): that roadmap is a package on another branch whose
  README could not be read here; the README names it without section numbers, in the Summary and
  under "Not in this roadmap", and claims no discharge, as the filed closing paragraph says.
- The published numbering of LIE08: read in arXiv v4, as the README says it cites.

## Questions for the author

- §2.8(ii): is "the same `N`" wanted by the continuation? If so R02's separate sentence should say
  which section uses it.

Source independence: 14 passages compared with 4 sources (OAI26TCD Definitions 3.2–3.5 and Lemmas
5.3–5.5; StacksEtale 03PO, 04C2, 03QP, 04FZ; LIE08 2.2.1.6, 3.1.1.1; the module docstrings of
OAI26lib RankOne, Barrier and Approx), none shared beyond formulas and standard names; largest
share OAI26lib, 60 of 83 source mentions (all 28 Locator lines); contents compared with OAI26lib's
folders and with the sections of OAI26TCD: independent (the cochain model, the suppliers' rules and
the comparisons are split by what §§4.2, 5.1 and 7.2 need; no layer maps onto one folder or one
section).

Research link: Layers 3–7 are the estimates behind the uniform rank gap that OpenAI (2026), The
Tate conjecture for divisors in positive characteristic, uses (its Theorem 5.1 and Lemmas 5.3–5.5);
§2.7 ties the cochain model to twisted sheaves on `μ_n`-gerbes as in Lieblich (2008). Rests on the
README's Summary and on both texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the threshold, regular alphabets and the cochain model are carried by github.com/openai/math (declarations read), which meets the published, personal and importance tests; field: algebraic geometry; §2.7(ii) is the roadmap's own comparison with Lieblich, Compos. Math. 144 (2008), venue from the manifest's DOI.

## Source issues

- none

## For the human reviewers

- **Licence.** OAI26TCD and OAI26lib come from github.com/openai/math; the filed text reports its
  LICENSE as Apache-2.0 with the copyright placeholder unfilled. The manifest classes both as
  `author-page`. The README restates the library's definitions in prose.
- **Licence.** The two definitions of the unit 1.8 (`IsRegularAt`, `HasBound`) share the notion,
  and `HasBound` the name, with OAI26lib `CoherentSheaves/Bound.lean` (`ModSh.Regular`,
  `ModSh.HasBound`); carriers and binders differ.
- **Not tested.** The venue of LIE08 (Compos. Math. 144 (2008)) is taken from the manifest; the
  publisher's page was not opened. §2.7(ii) has no counterpart in OAI26lib (README, Status of §2.7).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6d1758bcda4b8a411cd4943866fb3558a7af4947", "job": "RT-RankGapsOnThickCrosses~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
