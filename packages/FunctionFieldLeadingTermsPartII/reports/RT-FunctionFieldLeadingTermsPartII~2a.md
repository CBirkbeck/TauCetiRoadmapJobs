<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48502#issuecomment-8157694184 -->
Red team round 2 pass a (claude) of 7a2844c

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources (OAI26TCD at §1.2, Definitions 13.3, 13.5, 13.6, Lemma 13.7 and its proof; MilneADT at I 3.8, II 5.5 with (5.5.1), III 9.2 and its proof; OAI26lib at SelmerComplexes/Package.lean, the one file of it in the sources cache), none shared beyond phrases the mathematics forces; largest share OAI26lib, 21 of 46 locators (21 groups of files and declarations, against 25 printed-page locators of OAI26TCD and MilneADT); contents compared with OAI26lib's folder list as the README's References give it: independent (SelmerComplexes is spread over Layers 1–3, Heights over Layers 1–2, and the order of Layers 1–4 is forced by the needs lines of 2.8, 3.12 and 4.21). The other files of OAI26lib were not read in this pass.

**Research link:** the two packages are the arithmetic inputs (Selmer complex with local conditions, height as a sum of local orders, volume of deep conditions) of the leading-term formula (1.1) of OpenAI (2026), Lemma 13.7, for abelian varieties over global function fields; Ш over an open curve is Milne (2006), II 5.5 and III 9.2. Rests on the README's Provenance section and on OAI26TCD and MilneADT as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit for the OpenAI collection (github.com/openai/math, 2026, not refereed), which carries all four headlines. Field: arithmetic geometry. No cited author matches the pull request's author. The added unit rests on Milne, Arithmetic Duality Theorems (BookSurge, 2006), read at the author's page.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Seventeen citations of FunctionFieldLeadingTerms and CrystalsAndSyntomicWindows on the needs lines are still in the parenthetical form, which the section check does not read, although both roadmaps can now be resolved

   An implementer and the merge-order tools read the needs lines to know which supplier sections a
   section rests on. Citations written as `FunctionFieldLeadingTerms (its section §1.27, clause (a))`
   are skipped: no supplier edge is recorded and nothing reports it if FunctionFieldLeadingTerms
   renumbers §1.27, §5.17 or §5.18, the sections on which the Conventions, the goodness of every frame
   (1.3, 1.4, 1.23, 3.11, 3.12) and every layer's notion of a family rest. The round-1 repair left
   this form for three suppliers because they were then board packages only and the signed form made
   the section check answer "no roadmap has that name". That reason was right when written and is no
   longer true for two of the three: FunctionFieldLeadingTerms and CrystalsAndSyntomicWindows are now
   open pull requests that add those roadmaps.

   How I know. The section check on the README as it stands lists the roadmaps it read at their heads:
   NeronModelsAndHeights, CrystalsAndSyntomicWindowsPartVI,
   DivisorClassesOnSurfacesOverFiniteFieldsPartIII, AbelianDualityOnTori, AbelianDualityAndLifting,
   NeronModelsAndHeightsPartII and AbelianDualityOnToriPartII; FunctionFieldLeadingTerms and
   CrystalsAndSyntomicWindows are absent. On a trial copy in which only those two roadmaps'
   citations on the needs lines were rewritten with the sign directly after the name, the same check
   reads both as well (FunctionFieldLeadingTerms at 6edec2e and CrystalsAndSyntomicWindows at fb184d9, in the check's
   own list of the heads it read) and still reports 0 findings. The sections
   cited exist at those heads with the content used: FunctionFieldLeadingTerms §1.27 (families over
   windows, clauses (a) and (b)), §5.17 (clause (b): fibres and products of good frames are good),
   §5.18 (clauses (b)–(d): the wide map, goodness for a sound condition, bijectivity on `Hⁱ` for
   `i ≥ 2`); CrystalsAndSyntomicWindows §1.1 and §2.3.

   The places: FunctionFieldLeadingTerms on the needs lines of 1.1, 1.2, 1.3, 1.4, 1.23, 2.6, 2.7, 3.9,
   3.10, 3.11, 3.12, 4.16, 4.17 and 4.18; CrystalsAndSyntomicWindows on those of 1.4, 4.13 and 4.16.

   Smallest repair. Write these seventeen citations as the other suppliers are written since round 1,
   for example `FunctionFieldLeadingTerms §1.27 (clause (a))`, `FunctionFieldLeadingTerms §5.17
   (clause (b)) and FunctionFieldLeadingTerms §5.18 (clauses (b) and (d))`,
   `CrystalsAndSyntomicWindows §2.3 (clause (g))`; and in the Conventions bullet "Citations of other
   roadmaps" name CrystalsAndSyntomicWindowsPartVII alone as the roadmap cited in parentheses (its
   last sentence, "the three roadmaps named first in that form as well", then needs the same change).
   Tested on the instance: the trial copy described above resolves both roadmaps with no
   `UNRESOLVED`, `CYCLE` or `HELD` line. CrystalsAndSyntomicWindowsPartVII is still neither on main
   nor an open pull request of the roadmap repository, so its citations on twelve needs lines stay as they
   are for the reason the repair gave; see C01.

**Summary.** One finding (P2) and one small correction. The round-1 repairs are in place and
introduced no error in the mathematics: every changed passage was recomputed. The finding is the
remainder of the round-1 finding on the form of the needs lines: two of the three suppliers that the
repair left in the unread parenthetical form (FunctionFieldLeadingTerms and
CrystalsAndSyntomicWindows) have since become open pull requests of the roadmap repository, so the
reason given for leaving them no longer holds, and seventeen supplier citations on fifteen needs
lines are still invisible to the section check. Everything else I could compute is sound: the one
Lean theorem is true as typed and says what 1.5(c) says, the supplier addition is correct, every
Check and worked example agrees with its statement, and the filed text is carried without
departure.

Source independence: 12 passages compared with 3 sources (OAI26TCD at §1.2, Definitions 13.3, 13.5, 13.6, Lemma 13.7 and its proof; MilneADT at I 3.8, II 5.5 with (5.5.1), III 9.2 and its proof; OAI26lib at SelmerComplexes/Package.lean, the one file of it in the sources cache), none shared beyond phrases the mathematics forces; largest share OAI26lib, 21 of 46 locators (21 groups of files and declarations, against 25 printed-page locators of OAI26TCD and MilneADT); contents compared with OAI26lib's folder list as the README's References give it: independent (SelmerComplexes is spread over Layers 1–3, Heights over Layers 1–2, and the order of Layers 1–4 is forced by the needs lines of 2.8, 3.12 and 4.21). The other files of OAI26lib were not read in this pass.

Research link: the two packages are the arithmetic inputs (Selmer complex with local conditions, height as a sum of local orders, volume of deep conditions) of the leading-term formula (1.1) of OpenAI (2026), Lemma 13.7, for abelian varieties over global function fields; Ш over an open curve is Milne (2006), II 5.5 and III 9.2. Rests on the README's Provenance section and on OAI26TCD and MilneADT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit for the OpenAI collection (github.com/openai/math, 2026, not refereed), which carries all four headlines. Field: arithmetic geometry. No cited author matches the pull request's author. The added unit rests on Milne, Arithmetic Duality Theorems (BookSurge, 2006), read at the author's page.

## Round 1 findings, verified at this head

| round-1 remark | state | witness at this head |
|---|---|---|
| 1a/F01 (P2), needs lines cite sibling roadmaps in a parenthetical form the section check does not read | partly repaired | The five suppliers that were open pull requests are now cited in the signed form, for example the needs line of 1.5: "CrystalsAndSyntomicWindowsPartVI §1.1 (clause (g)); … AbelianDualityOnTori §1.5 (clause (a))". The section check now reads seven suppliers at their heads (output below). Three suppliers were left in the parenthetical form; for two of them the reason has lapsed: S01. |
| 1a/C01 and 1b/C03, the id 6.16 is taken twice | settled, reason correct | The supplier on main ends Layer 6 at `### 6.15`; the open pull request of DivisorClassesOnSurfacesOverFiniteFieldsPartIII has `### 6.16 The localization description over a Dedekind scheme of finite type over ℤ`. The unit must carry main's next free id, and this README cites the other unit by its title only (needs line of 3.10, the unit's own needs line). Not raised again. |
| 1a/C02 and 1b/C02, the route of 3.10 derives one identification twice | repaired | 3.10 route: "The route rests on that clause; NeronModelsAndSemistableAbelianVarieties §6.16 … is the general form beside it, … and its abelian-scheme clause (d) derives the same identification from that form." Clause (b) of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3, opened at its head, states the step. |
| 1a/N01 and 1b/N01, Check-only needs not marked | repaired | Needs line of 1.2: "AbelianDualityOnTori §1.5 (clauses (a) and (c), for the Check only)"; likewise 1.3, 3.12, 4.18. The Checks of 4.13, 4.17 and 4.25 are now self-contained; recomputed below. 4.25 lists 4.14, which its route uses. |
| 1a/N02, the fourth headline is a lemma of the filed text | repaired | Summary, fourth bullet: "A lemma on the way to that package, it is the one headline of this part that the pinned libraries can state, and the acceptance test states it." |
| 1b/C01, "end classes" in a sense other than the supplier's | repaired | 1.2(b): "sends the class of `(y_v)_v` … to the image under the connecting map of the fibre of the classes of the `y_v` in `∏_v H⁰(Spec L_p, A)`"; 1.3(b) route names `y` and `z` as classes in `H⁰`. Consistent with clause (j) of the supplier. |
| 1b/N02, letters with two meanings in 4.14 | repaired | 4.14: "`Cost(μ, H, W)` is the equation `[G(s) : H] = μ·[Tan : W]`"; the first Check now reads `#Tan_t 𝔾_m`, value `((p − 1)/p)·p = p − 1`, which is right. |
| 1b question (1.23 against 3.12(a)) | answered in the text | 1.23: "its assembly file applies the term HS.functionBSD of that class, declared in a file the assembly file imports and this roadmap does not read". |
| 1a question (families of CrystalsAndSyntomicWindowsPartVII §1.10) | answered in the text | Scope: "CrystalsAndSyntomicWindowsPartVII §1.10 states the same notion of a family over a window, the projectivity of the abelian schemes included"; §1.10 of that package asks a dual pair "whose abelian schemes are projective". |

No repair introduced a false statement. The rewrite of the citations changes no section or clause
cited (compared line by line with the supplier headings, table below).

## C01 — The citations of CrystalsAndSyntomicWindowsPartVII on twelve needs lines remain unread, and the Conventions do not say that this is temporary

The needs lines of 1.1, 1.5, 2.24, 3.10, 4.13, 4.14, 4.16–4.20 and 4.25 cite
CrystalsAndSyntomicWindowsPartVII in parentheses. That roadmap is a package of the board that is
earlier in the merge order but has no pull request of the roadmap repository yet, so the signed
form cannot be resolved today and the repair's reason stands for it. When the package is ported
after that supplier has a pull request, these citations should take the signed form too (as S01
asks for the other two), and the Conventions bullet that prescribes the parenthetical form should
go. I checked the cited sections against that package's README as another checkout of the board
holds it (§1.1 clauses (a), (c)–(h), §1.10, §2.2 clauses (b), (c), (e), (f), §2.3 clauses (a)–(e),
§3.9): each exists and states what is used, including the definition of matching as agreement with
`w·t` modulo `w²`, on which the Checks of 4.14 depend.

## Supplier citations

Heads read: the open pull requests of the roadmap repository for CrystalsAndSyntomicWindowsPartVI,
AbelianDualityOnTori, AbelianDualityOnToriPartII, AbelianDualityAndLifting, NeronModelsAndHeights,
NeronModelsAndHeightsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, RankGapsOnThickCrosses,
FunctionFieldLeadingTerms and CrystalsAndSyntomicWindows; main for the rest;
CrystalsAndSyntomicWindowsPartVII as a board package. One row per roadmap and section cited on a
needs line; the first column lists the sections of this roadmap whose needs lines carry it.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 2.6, 2.7, 3.9, 3.10, 4.16, 4.17, 4.18 | FunctionFieldLeadingTerms §1.27 | open head | yes | families over windows, clauses (a), (b); read |
| 1.3, 1.4, 1.23 | FunctionFieldLeadingTerms §5.17 | open head | yes | clause (b), goodness of fibres and products; read |
| 1.2, 1.3, 3.11, 3.12 | FunctionFieldLeadingTerms §5.18 | open head | yes | clauses (b)–(d); read |
| 1.1, 3.10 | NeronModelsAndHeights §1.1 | open head | yes | the line, its torus window and ends |
| 2.6, 2.24, 4.17, 4.21 | NeronModelsAndHeights §2.2 | open head | yes | clause (b)(4) "take no hypothesis beyond `B` and `A`", as 4.21(b) says; read |
| 2.7, 2.24 | NeronModelsAndHeights §2.3 | open head | yes | identity models |
| 4.13, 4.15, 4.16, 4.17 | NeronModelsAndHeights §3.4 | open head | yes | Lie bundle, `χ`, volumes |
| 2.7, 2.24, 3.9 | NeronModelsAndHeightsPartII §3.3 | open head | yes | clause (b) |
| 1.1, 1.3, 1.4, 1.5, 1.23, 2.8, 3.9, 4.13, 4.18 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head | yes | frames, conditions, low-degree lemma |
| 1.2, 1.23 | CrystalsAndSyntomicWindowsPartVI §0.8 | open head | yes | clauses (a), (c) |
| 1.1, 2.24, 3.10, 4.13, 4.14, 4.16, 4.17, 4.18, 4.19, 4.25 | CrystalsAndSyntomicWindowsPartVII §1.1 | board package | yes | clauses (c)–(h); read |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.10 | board package | yes | families over a window; read |
| 4.14, 4.16, 4.18, 4.19, 4.20 | CrystalsAndSyntomicWindowsPartVII §2.2 | board package | yes | clause (f): levels, lattices, cells, the sandwich, `n·level(l) ≤ level(2l)`; read |
| 1.5, 4.18, 4.19, 4.25 | CrystalsAndSyntomicWindowsPartVII §2.3 | board package | yes | clauses (a)–(e); read |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §3.9 | board package | yes | deep tails for every admissible slack; read |
| 1.4 | CrystalsAndSyntomicWindows §1.1 | open head | yes | clause (a) |
| 4.13, 4.16 | CrystalsAndSyntomicWindows §2.3 | open head | yes | clause (g), tangent bases |
| 1.2, 1.5, 2.7, 2.8, 2.24 | AbelianDualityOnTori §1.5 | open head | yes | units, orders, trivial Picard group |
| 3.9, 3.11 | AbelianDualityOnTori §2.6 | open head | yes | `Splits` |
| 1.3, 2.8, 3.12 | AbelianDualityOnTori §2.8 | open head | yes | clauses (a), (c) |
| 3.12 | AbelianDualityOnTori §2.14 | open head | yes | the top class |
| 2.7, 2.24, 3.12 | AbelianDualityOnTori §3.9 | open head | yes | clauses (a)–(e); (d) asks `D(U_p)` finitely generated, as step (3) of 3.12 uses; read |
| 3.12 | AbelianDualityOnToriPartII §3.12 | open head | yes | clause (b); read |
| 2.7, 2.24, 3.12 | AbelianDualityAndLifting §3.6 | open head | yes | clauses (a)–(d) |
| 4.14, 4.16 | AbelianDualityAndLifting §1.1 | open head | yes | clause (g) |
| 1.2, 1.4, 3.9, 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | sheaf of points, `Ш` |
| 3.10, 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | open head | yes | clause (b), the window clause; read |
| 4.14 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | finiteness of points over finite local rings |
| 1.2, 1.23, 3.10 | SchemeAndStackFoundations Layer 2 (Godement cochains) | open head of RankGapsOnThickCrosses | yes | by title; the section is there |
| 3.12 | SchemeAndStackFoundations Layer 2 (torsion above the non-torsion locus) | open head of DivisorClassesOnSurfacesOverFiniteFieldsPartIII | yes | by title |
| 1.23 | GaloisActionOnEtaleCohomology Layer 2 (Frobenius fibre sequence) | open head of DivisorClassesOnSurfacesOverFiniteFieldsPartIII | yes | clause (a) covers every abelian sheaf after reduction modulo `m`; read |
| 2.24 | HeightsRationalPointsAndObstructions Layer 1 (Néron–Tate pairing by Néron models) | open head of NeronModelsAndHeightsPartII | yes | by title; it is §1.20 there |
| 2.24, 4.15 | SchemeAndStackFoundations §§3.4, 2.6 | main | yes | excision; affine vanishing |
| 2.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | main | yes | abelian schemes are Néron models |
| 4.14 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle of a smooth group scheme) | open head of NeronModelsAndHeights | yes | by title; §1.13 there |
| 3.10 | NeronModelsAndSemistableAbelianVarieties Layer 6 (connected Néron localization over an open of a curve) | the unit of this package | yes | by title; reviewed below |
| 1.5 | ReductiveGroupsPartII §RG2.3.7 | main | yes | Lang's theorem |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | (Rig) |
| unit 6.16 | NeronModelsAndSemistableAbelianVarieties 1.2, 1.8, 1.9, 1.10, 2.1, 2.2, 6.4b | main | yes | 6.4b is the number-ring form, read |
| unit 6.16 | ReductiveGroupsPartII §RG2.3.7 | main | yes | Lang's theorem, clause (b): `H¹(F_q, H) = 1` for `H` smooth and connected, which gives the rational point on the closed fibre of a torsor under the smooth connected `G_v`; read |
| unit 6.16 | SchemeAndStackFoundations §§0.14, 1.15; AbelianSchemesAndArithmeticModuliPartII §F5.1 | main | yes | headings found |

## The pass

Suggested.lean (3 declarations, no `variable` block; each carries `(p : ℕ) [Fact p.Prime]` itself,
and the elaborated types show both binders):

| declaration | instances tried | values computed | result | change |
|---|---|---|---|---|
| `geomFrob` | `p = 2`, constant `α ∈ 𝔽_4 ∖ 𝔽_2`; `α ∈ 𝔽_8`, `α³ = α + 1` | `(frobeniusEquiv).symm α = α²` in `𝔽_4`; `α⁴ = α² + α` in `𝔽_8`, the README's witness | inverse of the `p`-power map, coefficientwise | none |
| `geoUnits` | `x = 0`; `x = u`; `x = α`; `Σ c_i u^i` with `c_i` generating `𝔽_(p^(2^i))` | `0` excluded by `x ≠ 0` (its `order` is the junk value `0`); `u` has order `1`; `α` periodic of order `0`: in; the last is not periodic: out | the units of order `0` of `L_p^g` | none |
| `unitCondition_sound` | clause 2 on `x = α` (`p = 2`) and `x = 1`; clause 3, onto, `n = 2`, `x = α`: `y = α²`, `z = 1` gives `y²·(z/φ z) = α⁴ = α`; clause 3, kernel, `x = α`, `n = 3`: `x³ = 1 = z/φ z` with `z = 1`, and `x = w/φ(w)` with `w = α²` (`φ(α²) = α`) | `φ α = α² ≠ α` and no `y` over `𝔽_2` maps to `α`; both sides true for `1` | true as typed; equals 1.5(c) | none |

README statements (24 sections):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, `ι_v` | `T + T⁻²` at `∞` | `u⁻¹ + u²` | agrees | none |
| Conventions, fibre sign | `0 → ℤ` | `δ(1)` = class of `(0, −1)` = `−1` | agrees | none |
| 1.1 | zero condition; constant `E₀`, `P ≠ 0` | `z = 0` works; the only `z` over `P` is constant, reduction `P ≠ 0` | Checks true | none |
| 1.2(b) | unit condition on `𝔾_m` | `loc(cT^i) = (i, −i)`, kernel `𝔽_p^×`, cokernel `ℤ` by `a + b`, `Pic G_p = 0`, `H¹(D) ≅ ℤ` | exact | none |
| 1.3 Check 2 | `A₁ = 0`, units against all of `L_p^×` | `H⁰(D₃) = G_p^×`, `H⁰(D₂) = 𝔽_p^×`, `H¹(D₁) = 0`: no long exact sequence | exactness at the ends needed | none |
| 1.4(a), Checks | `p = 2`; the non-periodic series | coefficients of a `φ^m`-fixed series lie in `𝔽_(p^m)`; `1 − a = −a(1 − φ)` expands to `1 − a` | true | none |
| 1.5(a) route | followed line by line | `(1 − φ)(nz − i y) = 0`; `c = z − φ^d z` fixed since `(1 − φ)c = i x − φ^d i x = 0`; `z − φ^(nd) z = n c = 0`; onto: `Σ_(j<n) φ^(jd) y = z − φ^(nd) z` | complete | none |
| 1.5(a) Check | `X = M = ℤ`, `φ = id` | `X/(1 − f)X = ℤ`, `2` not onto | hypothesis needed | none |
| 1.5(b) | `a = b = 0`; `p = 2`, `x = α`; the pinned Lang theorem | only root `0`; `z = α²`: `φ(z)·x = α·α = z`; the pin states `A·σ(B) = B`, so `A = x⁻¹` gives `σ(y) = y x`, `z = σ(y)` | true | none |
| 1.23 Checks | `Spec κ`, `F = ℤ` and `ℤ/m` | `Hⁱ(κ, ℤ) = ℤ, 0, ℚ/ℤ`; `H¹(W) = ℤ`; `H²(fibre) = ℚ` through `ℚ` coefficients; `ℤ/m`: both `ℤ/m` in degrees `0, 1` | true | none |
| 2.6 | constant family; `𝔾_m` | `A(𝕋_p) = E₀(𝔽_p) = A_η(K)`; `T + 1 ∉ G_p^×` | Checks true | none |
| 2.7 Check | zero family | `ord ι_0(cT^i) + ord ι_∞(cT^i) = i − i = 0`; with `ι_∞ = ι_0`, `2i` | true | none |
| 2.8(a) | `t(a, b′) = a + 2b′`; `v = 2`, `t = 2a + b′` | strip `ℤ(−2, 1)`; second strip maps onto `2ℤ` only | true | none |
| 2.8(b), (c) | exactness at each term | kernel of `p_E` on the strip is `i_E(ker ord)`; onto by the lift of (a); `Σ ord(u_v) = Σ val_v(x)` | true | none |
| 2.24 Check | constant family | `val_0(e) = i`, `val_∞(e) = −i`, sum `0 = h` | true | none |
| 3.9, 3.11 Checks | `n = 1`; `z = 1`, `n = 3` | `frac_1 = 0`; `1/3 ≠ 2/3` | true | none |
| 3.12 Check | `u = (T, 1)`; `cT^i` | `1`; `0`; `frac_4(2) ≠ 0` | true | none |
| 4.13 Checks | `E₀ : y² = x³ − x` over `𝔽_3`; `j = 0, 1, 2`; `d = 0` | `4` points; `volume = 3·(4/3)² = 16/3`; `(16/3)·3^(2j−1) = 16·3^(2j−2) = (4·3^(j−1))²`; exponent `0, d, 3d`; zero family: `#Q = 1 = volume` | agree | none |
| 4.14 Checks | `𝔾_m`; `𝔾_a` with `e = u⁻¹`, `j = 2, 3, 4` | `p − 1`; matching is modulo `u^(2l)`, so `cell_1(j) = u^(j+1) + u^(2j−2)`: `u²` at `j = 2` against `lattice(2) = u³`, `u⁴` at `j = 3`, `u^(j+1)` for `j ≥ 4`; `μ = 1` | agree, and with the supplier's own Check | none |
| 4.14(c), (d) route | well-definedness | `lattice(j) ⊇ u^(2(j−c))·Tan` since `2(j − c) ≥ j + c` when `3c ≤ j` | holds | none |
| 4.15 Checks | `d = 2` on `ℤ`; `ℙ¹`, `O` | `1·2 = 2·1`; cut through the constant term, `χ(O) = 1`; with `P = 0` the map is not injective | true | none |
| 4.16 Check | constant family | `p·p^(2j−1) = p^j·p^j` | true | none |
| 4.17, 4.25 Checks | `E₀` over `𝔽_3` | `(4/3)·3^j = 4·3^(j−1)` | true | none |
| 4.20 route and Checks | the room inequality; `(ℓ, p, N₁, r) = (2, 3, 12, 5)` and `(2, 2, 3, 3)` | `C m² + c ≤ (C + c)(s₀ + 1)⁴ = K₀(s₀ + 1)⁴/2^(N₁+1) ≤ 2^(s₀−N₁)`; killed by `4`; by `8` and no less | true | none |
| unit 6.16 | constant `E₀` over `ℙ¹`; `z² = T` over `𝔾_m`, `p = 3`; the route | `Φ_v = 0`, `Ш = 0`; the Kummer class of `T` is ramified at `0`, classes from `(E₀/H)(O_0)` are not; a class of `H¹(U, M)` dies in `H¹(κ(v), Φ_v)` exactly when it is trivial over `O^h_v` | (a)–(d) true | none |

Dependency check (output): `depcheck: 165 roadmaps, 1122 edges, 0 problem(s)`.

Section check (output): `sections: citations of roadmaps not on main read against the head of the
open pull request that adds each: NeronModelsAndHeights (#9780 at 2acd001);
CrystalsAndSyntomicWindowsPartVI (#9837 at 9fd16aa); DivisorClassesOnSurfacesOverFiniteFieldsPartIII
(#8864 at f01f9a3); AbelianDualityOnTori (#9832 at 3f6cbd8); AbelianDualityAndLifting (#9810 at
0da11d3); NeronModelsAndHeightsPartII (#9835 at ec8eeec); AbelianDualityOnToriPartII (#9800 at
a882d7d)`; `sections: 0 finding(s)`.

## The supplier addition

One unit, `### 6.16 Connected Néron localization over an open of a curve over a finite field`, for
Layer 6 of NeronModelsAndSemistableAbelianVarieties, whose last unit on main is the heading
`### 6.15`; the form and the id follow the rule. It belongs there (it is the function-field form of
6.4b), is stated for any dense open of any curve over a finite field and any abelian variety, and
its clauses (a)–(c) are stated nowhere else that I found (the open head of
DivisorClassesOnSurfacesOverFiniteFieldsPartIII has the form for the full Néron model and, in its
§2.3(b), the abelian-scheme case). Its route was followed step by step (table above). It carries no
record line and no gap. Its sources are cited with the locators this README's References give;
each was opened: MilneADT line 1767 (I, Proposition 3.8, printed p. 46), lines 7365–7392 (II,
Lemma 5.5 and (5.5.1), pp. 201–202), lines 10583–10599 (III, Proposition 9.2, p. 295, proof on
pp. 295–296). Two adders of the id 6.16: the second to merge renumbers its addition and its
citations.

## Verified sound

- Declarations read: 3 of 3, each against its elaborated type and its README statement; no
  `set_option`, no `lemma`, no sorry'd data, imports of five Mathlib modules that exist at the pin.
- Targets read: 24 sections of the README and the one unit; Check bullets tested: 43 in the README
  and 3 in the unit, all true and none vacuous.
- Locators verified: 3 of MilneADT and 8 of OAI26TCD (§1.2 p. 2, Definition 13.3 p. 63, §13.2.1 and
  Definition 13.5 p. 64, Definition 13.6 and Lemma 13.7 p. 65, §13.3, §13.4 p. 69, §13.4.1 p. 70);
  printed page numbers read from the running heads.
- Pinned declarations opened: `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq` (statement
  `A * B.map σ = B`), `mayerVietorisSequence_exact`, the two affine vanishing statements,
  `eulerCharBelow`, `IsRegular.of_smooth`, `IsRegularLocalRing.uniqueFactorizationMonoid`,
  `IsAlgClosed.exists_root`, `IsAlgClosed.exists_pow_nat_eq`.
- Sibling citations checked: 41 rows above, every cited heading found at the copy named.
- Headlines: the arithmetic package, heights as local orders and the depth package are not statable
  at the pins and are named as such in the module docstring; the soundness of the unit condition is
  stated. Nothing in `Suggested.lean` is padding.
- Policy: no pull-request number, process word, machine path, line locator or gap in the README,
  the Lean file, the unit or the manifest.
- Ownership: "depth package" and "height calibration" occur in no roadmap on main and in no other
  open roadmap pull request; no `Suggested.lean` on main or at an open head declares `geomFrob`,
  `geoUnits` or `unitCondition_sound`. "Arithmetic package" occurs elsewhere only as a common
  phrase and in FunctionFieldLeadingTerms, which cites this part for it.
- Filed text: one target of 22 numbered sections compared; departures: none. The rewordings of the
  repair (1.2(b), 1.3(b), 4.14) state the filed sections 2, 3 and 14 more precisely and change no
  hypothesis or constant.

## Not verifiable

- OAI26lib beyond SelmerComplexes/Package.lean: the other files are not in the sources cache, so
  the declaration names after each locator and the statements about closed terms in the assembly
  file were not checked in this pass (round 1, pass a, reports having read six files).
- CrystalsAndSyntomicWindowsPartVII was read in another checkout of the board, since this branch
  holds only its design; I could not confirm that copy is the package's current head.
- The classes proved "as far as the owners named prove them" (3.12(b)) were checked as citations,
  not as proofs.

## Source issues

- none

## For the human reviewers

- Scope: the headlines rest on github.com/openai/math (formal library and preprint, 2026, not refereed); in scope only by maintainers' decision 1, as the `Scope:` line says.
- Licence: `Suggested.lean` states `unitCondition_sound` after OAI26lib's `units_sound` (SelmerComplexes/UnitSound.lean, Apache-2.0), a file not read in this pass; names and binders were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7a2844cfda286cf325c54734b4f5546c68a1e599", "job": "RT-FunctionFieldLeadingTermsPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
