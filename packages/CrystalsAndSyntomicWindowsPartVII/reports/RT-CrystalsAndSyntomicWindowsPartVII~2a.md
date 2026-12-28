<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48443#issuecomment-8155674953 -->
Red team round 2 pass a (claude) of 0b65900

Verdict: accepted

**Source independence:** the whole of `README.md`, `Suggested.lean` and the supplier unit compared by shared seven-word runs with 7576 cached texts of 2 sources (the files of the repository that holds OAI26lib, and the full text of OAI26TCD): 63 runs, the longest 13 words, all of them titles, bibliographic entries or `import` lines, none a sentence of mathematics; largest share OAI26lib, 41 of 45 locator groups (454 declaration names in 46 files); contents compared with the file list of OAI26lib: independent (its folder SelmerFiltrations is spread over 1.1, 2.2 and 2.3, and the order 1.1 → 2.2 → 2.3 → 3.4 → 3.5 → 3.6 → 3.7 is forced by the needs lines).

**Research link:** the deep tails (3.7(e), 3.9) are the tail hypothesis of the syntomic window comparison in the formal proof (OpenAI, 2026; OAI26lib, class `TailPackage` with its instance) that the Birch and Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; 2.3(e) and 2.8 are forms of Lang's theorem (S. Lang, 1956). Rests on the README Summary and the files read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published- and personal-mathematics tests for 1.1–3.7, carried by the OpenAI development (class, instance, closed term read). Field: arithmetic geometry. 2.8, 3.9 and §2.11 are derived here with complete routes; their antecedent is Lang, Amer. J. Math. 78 (1956), venue read from OAI26TCD's reference list. Lowest rung: pinned schemes, power series, complete filtrations.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Source independence:** the whole of `README.md`, `Suggested.lean` and the supplier unit compared by shared seven-word runs with 7576 cached texts of 2 sources (the files of the repository that holds OAI26lib, and the full text of OAI26TCD): 63 runs, the longest 13 words, all of them titles, bibliographic entries or `import` lines, none a sentence of mathematics; largest share OAI26lib, 41 of 45 locator groups (454 declaration names in 46 files); contents compared with the file list of OAI26lib: independent (its folder SelmerFiltrations is spread over 1.1, 2.2 and 2.3, and the order 1.1 → 2.2 → 2.3 → 3.4 → 3.5 → 3.6 → 3.7 is forced by the needs lines).

**Research link:** the deep tails (3.7(e), 3.9) are the tail hypothesis of the syntomic window comparison in the formal proof (OpenAI, 2026; OAI26lib, class `TailPackage` with its instance) that the Birch and Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; 2.3(e) and 2.8 are forms of Lang's theorem (S. Lang, 1956). Rests on the README Summary and the files read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published- and personal-mathematics tests for 1.1–3.7, carried by the OpenAI development (class, instance, closed term read). Field: arithmetic geometry. 2.8, 3.9 and §2.11 are derived here with complete routes; their antecedent is Lang, Amer. J. Math. 78 (1956), venue read from OAI26TCD's reference list. Lowest rung: pinned schemes, power series, complete filtrations.

**Summary.** Accepted; two small corrections and one format note, none blocking. Every finding,
correction and note of the two round-1 passes is repaired at this head or was rightly declined, with
one exception that new evidence reopens as a small correction (C01): the notion of 1.10 is now also
stated by a later roadmap of the family, and the Scope sentence does not say so. The whole README
(1485 lines), the whole `Suggested.lean` (4 declarations) and the supplier unit
`additions/congruence-filtration-smooth-group.md` (86 lines) were read line by line again. All 454
declaration names of the formal-library locators were checked by script against the 46 cited files;
every supplier section on a line of needs was opened at main, at its open head, or in its accepted
board text; the statements were recomputed on the instances of the table below.

## Earlier findings at this head

| earlier remark | state | witness at this head |
| --- | --- | --- |
| pass b, F01 (1.10 dropped the projectivity that the formal library's families carry) | repaired | 1.10, first bullet (line 394): "a dual pair `(A, D, P)` over `U` … whose abelian schemes are projective: abelian schemes `A` and `D` over `U`, each projective over `U` in the sense of the Conventions of AbelianDualityAndLifting". Status of 1.10 (line 431): "Projectivity of `A` and `D` is the formal library's hypothesis … the existence, uniqueness and duality proved above do not use projectivity." Library read again: `Family.dual : DualPair A D P` (OAI26lib, DualAbelianFamily.lean), and the instances `Smooth f.A.alg.π := f.dual.left.smooth` there. The same wording now stands in the Summary (line 13), 1.1(g) (line 335), the Layer 1 Dependencies (line 461), Scope and the contract. The zero-family Check was recomputed: with one variable, `Proj ℤ[x₀] = Spec ℤ`, and the definition of "projective" in the Conventions of AbelianDualityAndLifting allows any finite set of variables, so the identity of `U` qualifies. No new error. |
| pass b, F02, and pass a, N01 (ids of other roadmaps without a section sign on the lines of needs) | repaired for the five roadmaps that are open; rightly kept unsigned for two | Needs of 1.1 (line 384): "NeronModelsAndHeights §1.1; AbelianDualityAndLifting §1.1; CrystalsAndSyntomicWindows 1.1; CrystalsAndSyntomicWindows 2.3; CrystalsAndSyntomicWindowsPartVI §1.1". The section check at this head reads six open heads and reports 0 findings (output below). CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII are still accepted board texts with no roadmap pull request, so the signed form cannot resolve yet; I confirmed that the unsigned form is not lost: replacing `CrystalsAndSyntomicWindows 1.1` on a trial copy by the same form naming a later roadmap makes the dependency check add an edge and move this roadmap after it. See N01. |
| pass a, N02 (cite §2.11 by id on the lines of needs) | declined, rightly | The unit is applied to the supplier only at the port, so the id does not exist yet where the section check looks; the Conventions (line 137) now say that such sections are cited "by that roadmap's layer and the title of the section". |
| pass b, C01 (name FunctionFieldLeadingTerms §1.27 as a second statement of families) | declined then; the reason no longer holds | see C01 below |
| pass a, C01, and pass b, C03 (the tangent module said to be absent) | repaired | Conventions, "Acceptance test" (lines 152–159) and the module docstring (lines 38–44) name `TauCeti.FunctorOfPoints.tangentSpace`, `…tangentSpace.baseChangeSemilinearMap`, `…IsInfinitesimallyLinear` and `…isInfinitesimallyLinear_yoneda`; all four exist at the pin (FunctorOfPoints/Infinitesimal/TangentSpace.lean, BaseChange.lean, InfinitesimallyLinear.lean), and the last is the only instance of the class there. |
| pass a, C02 (2.8 without a source locator) | repaired | 2.8, "Relation to 2.3" (line 797): "(a) is a form of Lang's theorem, which the manuscript OAI26TCD cites in its §13.2.2 as its reference [45, Theorem 1]". Checked: OAI26TCD line 3321 (printed page 67, read from the running head at line 3309), reference [45] at line 3857. |
| pass a, C03 (1.1 missing from the needs of 3.6 and 3.7) | repaired | Needs of 3.6 (line 1094) and of 3.7 (line 1199) open with "1.1". |
| pass a, C04, and pass b, C02 ("periodic series") | repaired | Conventions (line 69): "`ℓ ⊂ k̄((T))` is the field of returning series of that section … the word *periodic* being kept there for the `p`-adic notion of its §1.1(g)"; CrystalsAndSyntomicWindows §1.1(a) says the same. 2.3(b) (line 689) now states the content of the clause. |
| pass b, N01 (good test ring undefined) | repaired | Conventions (line 74): "A *good test ring* is a ring weakly complete at `p` … in which `p` is a nonzerodivisor"; it agrees with CrystalsAndSyntomicWindowsPartVI §2.2(a) and with the test rings of CrystalsAndSyntomicWindows §1.2. |
| pass b, N02 ("used by no route" in the unit) | repaired | unit, line 64: "Neighbours, each of another generality and used by no route:". I checked on a trial copy of the supplier with the unit in place that this paragraph adds no edge to the supplier (1095 edges with and without it). |

## C01 — Families over a window are now stated twice in the family, in 1.10 here and in FunctionFieldLeadingTerms §1.27, and the Scope paragraph names only TransferToTheTorus

A reader of "Scope and ownership" (line 1296) learns that 1.10 "belong[s] with TransferToTheTorus"
and is stated here for want of an earlier owner, and concludes that 1.10 is the one statement of the
notion. It is not: the accepted board text of FunctionFieldLeadingTerms has a section 1.27, "Families
over windows", whose clause (a) is the definition of 1.10 word for word in content (a dual pair of
projective abelian schemes over `U`, groups `A_η`, `D_η`, Néron models, Cartesian arrows along `j`)
and whose clause (b) is the theorem of 1.10 (the unique Cartesian arrows `a_η`, `d_η` and the
duality of the generic triple), with the same formal-library locator. FunctionFieldLeadingTermsPartII,
in its Conventions, cites that section and then adds that such a family "is in particular a family
over the torus window in the sense of CrystalsAndSyntomicWindowsPartVII §1.10". The round-1 repair
declined this point because the section could not be found; it is on the board's main branch now.

This roadmap is earlier in the merge order (562 against 564), so it cannot cite the other and 1.10
stays; the later text is the one that should become a citation of 1.10. What this package can do is
say so: in the Scope paragraph on 1.10, add that FunctionFieldLeadingTerms §1.27 states the same
notion and the same theorem, later in the merge order, and is to cite 1.10. The two definitions were
compared clause by clause and agree, so nothing in 1.1(g), 1.1(h) or 3.7(e) changes.

## C02 — The consumer entry for FunctionFieldLeadingTermsPartII lists fewer sections than that roadmap takes

"Downstream consumers" (line 1269) says that FunctionFieldLeadingTermsPartII uses 1.1 (clauses
(c)–(h)), 2.2 (clauses (b), (c), (e), (f)), 2.3 (clauses (a)–(d)) and 3.9. Its contract for this
roadmap, at the head of its board submission, lists §1.1 clauses (a), (c)–(h), §1.10, §2.2 clauses
(b), (c), (e), (f), §2.3 clauses (a)–(e) ("Frobenius descent and Lang on disks", used in its 4.18)
and §3.9. So the entry omits 1.1(a), 1.10 and 2.3(e), and a reader would think Lang on disks has no
consumer outside 3.7(e). Bring the entry to that list.

## N01 — The ids of CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII take their section sign at the port

They are written plainly today because neither roadmap is in a pull request, as the Conventions
say; the dependency check does read them (trial above). Once both are open, sign them and drop the
exception clause of the Conventions (lines 135–137).

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (open head f01f9a3) | yes | (a) places, `O_v` a discrete valuation ring; (b) `Ô_v` complete, `loc_v`; (c) windows |
| 1.1 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes (main) | yes | `ω_M` locally free of rank `g`, finite projective on affines |
| 1.1 | NeronModelsAndHeights §1.1 | yes (open head 2acd001) | yes | (a) `ι_e`, with the same witness `ι_∞(T + T⁻²)`; (b) `Line_p`, torus inclusion in the chart of index 1, ends of degree one |
| 1.1 | AbelianDualityAndLifting §1.1 | yes (open head 71c17c1) | yes | (a) groups over a base; (g) tangent modules |
| 1.1 | CrystalsAndSyntomicWindows 1.1 | yes (accepted board text) | yes | (a) returning series `ℓ`, described by coefficients in one finite subfield; `φ = a⁻¹` |
| 1.1 | CrystalsAndSyntomicWindows 2.3 | yes (accepted board text) | yes | (g) tangent bases |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes (open head 9fd16aa) | yes | (g) a condition: `ar_v ⊆ A(tip_v)`, `geo_v ⊆ A(tipᵍ_v)`, base change into, `φ`-stable |
| 1.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | (a), (c) |
| 1.10 | AbelianDualityAndLifting §1.1 | yes | yes | (a3), (b): "A dual pair of projective abelian schemes is a dual pair in the formal library's sense" |
| 1.10 | NeronModelsAndHeights §1.1 | yes | yes | (b) the window of the line |
| 1.10 | NeronModelsAndHeights §2.2 | yes | yes | (a) Néron model of a commutative group over `Spec K`, with its Cartesian arrow along `η` |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 2 (congruence filtration) | the unit this package adds, id 2.11 | yes | (ii) for the completeness clause of (d); main's Layer 2 ends at 2.9 and NeronModelsAndHeights adds 2.10, so 2.11 is the next id |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle) | yes (§1.13 added at the open head of NeronModelsAndHeights) | yes | finite locally free, formation commutes with every base change |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §2.2 | yes (open head a0af173) | yes | (c) congruence subgroups: "equivalently, `x` dies in `G(R/aR)`" |
| 2.2 | AbelianDualityAndLifting §1.1 | yes | yes | (g) |
| 2.3 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (a); (f)(ii): `x ↦ x − φ^d(x)` onto `k` |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 2 (congruence filtration) | the unit, 2.11 | yes | (ii), (iii), (v) |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle) | yes | yes | base change of `Lie` |
| 2.8 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (f)(ii), for `k = k̄` only |
| 3.4 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (c) `GW`; (h) `G_c`, `L_f`, `σ`, `δ_v`, `ι_v`; (j) order bound in the form used (`A`, a subring `S`, `f : A → R((T))`); (l) `D` and `E` |
| 3.4 | CrystalsAndSyntomicWindows 1.2 | yes | yes | (a) finite projective algebras over weakly complete (test) rings |
| 3.4 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes (open head 50f0c0d) | yes | (e) packages, (L4), (L5), first-order law (N) for a good test ring `T` and a Frobenius lift of `T[ε]` killing `ε` |
| 3.4 | CrystalsAndSyntomicWindowsPartVI §2.2 | yes | yes | (a) probes; (f) local lifts `L_c` |
| 3.4 | CrystalsAndSyntomicWindowsPartVI §2.3 | yes | yes | (a) `Q̄`, `ins̄`, `point̄`, `liftP`, `point̄∘liftP = pⁿ` |
| 3.4 | AbelianDualityAndLiftingPartII 1.1 | yes (head of its board submission) | yes | (a) weak completion relative to a subring |
| 3.4 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | (c) universal vector extensions |
| 3.4 | AbelianDualityAndLiftingPartII 3.5 | yes | yes | (e) models over a reduction |
| 3.5 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (f)(ii) on `W_n`; (h); (j) supports |
| 3.5 | CrystalsAndSyntomicWindowsPartVI §2.3 | yes | yes | (c) `d̄`, `θ̄`, `bot̄ : x ↦ x − V·σ(x)`, `top x = Dx − P·σ(x)` |
| 3.6 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (h) |
| 3.6 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | (e) |
| 3.6 | CrystalsAndSyntomicWindowsPartVI §2.3 | yes | yes | the maps modulo `pⁿ` |
| 3.7 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (i) returning elements of `L_f/pⁿ`; (k) tail of order `j` |
| 3.7 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | (e) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §2.2 | yes | yes | (f) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §2.3 | yes | yes | `Q̄` and its maps |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | `tail(n, j)`, at its opening |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | tail vectors (there "of depth `j`", as the contract here notes); (a) tail side, clause for clause the list of 3.7(e) here; `Tail(c, d, n, j)` |
| 3.7 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | (c) |
| 3.7 | AbelianDualityAndLiftingPartII 3.5 | yes | yes | (e) |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g) |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | (a): "Only the geometric half of `d` enters" |
| §2.11 (the unit) | SchemeAndStackFoundations §3.8 | yes (main) | yes | `Ω¹_{G/S} ≅ f^*e^*Ω¹_{G/S}` for a group scheme over a base; the supplier's 1.11 already cites it for `ω_M` |

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, direction of `φ` | `p = 2`, `α³ = α + 1` in `𝔽_8` | `α⁴ = α² + α`; `a(α² + α) = α⁴ + α² = α` | `φ(α) = α² + α` | none |
| 1.1(a) charts | `v = ∞` | `toLaur_∞(X) = T⁻¹`, `ι_∞(T⁻¹) = T`; at the pin the torus inclusion is `Spec(toLaurent)` followed by the chart of index 1, whose coordinate is `X₀/X₁` | chart of the end `∞` has coordinate `T⁻¹` | none |
| 1.1(b) criterion | `t ↦ X²`; `𝔞 = 0`; the hypothesis `f(𝔪) ⊂ (X)` | image `k[[X²]]`; `AdicCompletion 0 R = R`; a uniformiser `π` with `a = unit·πⁿ`, `f(a) = X` irreducible forces `n = 1` | Checks hold; that hypothesis follows from the others (harmless) | none |
| 1.1(c) uniqueness and `ι_v` | `v = 0`, `∞` | `T ↦ X` and `T ↦ X⁻¹` | equals `ι_v(T)` | none |
| 1.1(d) joint families | `(start, stop)` over `ℤ/4`, `w = 2`; empty family | `2ω ↦ (0, 4 = 0)`; empty family joint only for `R = 0` | joint iff `w` regular; (i) holds through `⋂ ker f_i = 0` | none |
| 1.1(e) matching | `𝔾_a`, `𝔾_m`; `w = 0`; `w` a unit | `x − wt ∈ w²R`; `x ≡ 1 + wt`, with `1 + wβ = x` a unit; `Pair(0) = R[ε]`, `x = 0`; `Pair(w) ≅ R × R` | Checks hold | none |
| 1.1(f) grid `e = u⁻¹` of `𝔾_a` | `j = 0, 1, 2, 3` | `t` at depth `j` with vector `a` iff `t = u^(j+1)a`; gap 1, not 0; `cell_1(j) = u^(j+1)O + u^(2j−2)O`: all of `O` for `j ≤ 1`, `u²O` at `j = 2`, `u⁴O` at `j = 3` | as stated | none |
| 1.10 | zero family; `a_U = 0` | `a_η = η_w`; the zero composite cannot be the Cartesian arrow of a nonzero `A_η` | Checks hold | none |
| 2.2(a) | `3ⁿℤ`; multiplication by 3 on `ℤ_3`; the non-additive bijection | `2a + 1 ∈ 3ⁿℤ` for all `n` impossible; `3ⁿ − 3x ∉ 3^(n+1)ℤ_3`; `f(F(n)) = G(n)` with `G` not complete | Checks hold; `TauCeti.IsCompleteFiltration.surjOn` at the pin asks only separatedness of the target, as the text says | none |
| 2.2(b) refinement | `𝔾_a` over a local domain; `k[s,t]_(s,t)/(st)`, `w = a = s` | `x = wt + w²c ∈ waR` iff `t ∈ aR`; `0` matches `t`, lies in `U(s²)`, `t ≠ 0` in `k[t]_(t)` | domain needed | none |
| 2.2(c) | `x² = 1 + t` over `𝔽_p[t]_(t)`, `p` odd | `1 + t` not a square | completeness needed | none |
| 2.2(d) | `w = 0` | `U(0ⁿ) = 0`, `Pair(0) = R[ε]`, `x = 0` matches every `t` | holds | none |
| 2.2(f) inequalities | `γ`, `j` with `3γ < j` | `j − γ ≥ 2γ`; `2(j − γ) ≥ j + γ + 1` iff `j ≥ 3γ + 1`; `γ + 1 + γ ≤ j − γ` iff `j ≥ 3γ + 1` | each step of the route closes | none |
| 2.2(f) levels | `𝔾_m`, `(n : k) = 0` | `(1 + u^l y)^p = 1 + u^(pl)y^p` | in `level(2l)` | none |
| 2.3(a), (b) | `α ∈ 𝔽_4 ∖ 𝔽_2`; coefficients generating `𝔽_(p^(2^i))` | `φ(α) = α + 1`; no common finite field | Checks hold | none |
| 2.3(e) | arithmetic path, `I` nonempty; zero family | `x − φ^d(x) = 0` on `𝔽_p((T))`, nonzero disk | false there, as the Check says | none |
| 2.8(a) | `𝔾_m`; `ℤ/2` at `j = 0`; `d = 0`; `K = 𝔽_4`, `d = 1` | `1 + u^j(z − φ^d z)`; `level_0 = ℤ/2`, map `0`; identity; `φ(α) = α² ≠ α` | hypotheses `j ≥ 1`, `d ≥ 1`, `e ∣ d` needed | none |
| 2.8(a), last Check | `𝔾_a` over `𝔽_2[[u]]`, twist by `α` | `α·φ(α⁻¹z) = α²φ(z)`, value `α² ≠ 1` at `z = 1` | naturality of (v) is what fixes the action | none |
| `level_lang` | the hypothesis `hτ` | Frobenius is injective on `k`, so `hτ` determines `τ`; coefficientwise `φ^d` satisfies it and is `K[[u]]`-linear when `e ∣ d` | not vacuous; `hed` follows from the existence of `τ` (harmless) | none |
| §2.11 (iii) | `𝔾_m` over `ℤ_p`; `w = 0`; `R = k[w]/w²`; `j = 1`, `i = 2` | `(1 + p^j)/(1 + p^(j+i)) ≅ p^j/p^(j+i)` for `i ≤ j`; both sides `0`; `G_1 ≅ Lie ⊗ (w)`; `p²ab ≢ 0` mod `p³` | as stated; the ideal form needs no noetherian hypothesis because Mathlib's lifting lemma has none | none |
| §2.11 (iv) | `𝔾_m` over `ℤ_2`, `n = 2` | `(−1)² = 1` | invertibility needed | none |
| 3.4(c) | `2ⁿ ≤ j` | `j = Cn`, `2ⁿ > Cn` for large `n` | not eventual | none |
| 3.4(d) | `σ(ω)`, `δ(ω)`, `δσ = pσδ` on `ω` | `w^(2p−1)ω` both sides; `2λwω` both sides; `p w^(p−1)λω` against `p σ(λ) w^(p−1)ω`, and `σ(λ) = λ` follows from `δσ(w) = pσδ(w)` with `w`, `p` regular | consistent | none |
| 3.4(d) fibre | `p x ∈ (w, pⁿ)` for all `n` | `w a_n ≡ 0` mod `p`, `w̄` regular, so `x ∈ (w, p^(n−1))` | `p` regular on `F` | none |
| 3.5(b) | `j = 16…19`; `p = 3`, `n = 1` | `2⌊3j/4⌋ = 24, 24, 26, 28 ≥ 21, 22, 23, 24`; `3r = 0` in `W/9` gives `r ∈ 3W/9` | as stated | none |
| 3.6(c) | the two thresholds | `j − b′ − Cn ≥ 3j/4` iff `j ≥ 4(Cn + b′)`; `2j − 2b′ − Cn ≥ j + 1` iff `j ≥ 2b′ + Cn + 1` | as stated | none |
| 3.7(d) Extension | `ℤ²`, `f(x, y) = (x, x + y)` | `f^d(1, 0) = (1, d)`; with `N`: `f^(deN)(x) = x + N·Σ_{i<e} f^(id)(z) = x` | `N` needed; route closes | none |
| 3.7(e) | zero family | `Q̄ = 0`, `B = 0`, every clause of a tail side holds | any `C` | none |
| 3.9 Check | a lattice `M·𝔽_p[[u]]^I` | `M⁻¹v ∈ k̄[[u]]^I ∩ 𝔽_p((u))^I = 𝔽_p[[u]]^I` | the two grids have the same gaps | none |

## Suggested.lean

| declaration | context | compared with | result |
| --- | --- | --- | --- |
| `pointOver` (abbrev) | `O R : Type u`, `CommRing`, `Algebra O R` | README 2.8, "the morphisms `pointOver O R ⟶ G`" | a real body; needed to state `level_lang` |
| `transport` (def) | `f : R →ₐ[O] R'`, `G` implicit | README 2.8, transport along an `O`-algebra map | real body; keeps every binder its type mentions |
| `congruenceLevel` (def) | `[GrpObj G]`, `I : Ideal R` | README 2.8, points whose transport to `R/I` is the identity | real body; the unit `1` is that of `Hom.group`, in scope through `open scoped MonObj` |
| `level_lang` (theorem) | `Fact p.Prime`, `Finite K`, `CharP K p`, `IsAlgClosed k`, `Algebra K k`, `Nat.card K = p ^ e`, `0 < d`, `e ∣ d`, `τ`, `hτ`, `GrpObj`, `IsCommMonObj`, `Smooth`, `IsSeparated`, `QuasiCompact`, `1 ≤ j` | README 2.8(a) | same generality; the algebra structure of `k[[u]]` over `K[[u]]` is Mathlib's `PowerSeries.algebraPowerSeries`; true by the route of 2.8 |

No padding: the three definitions serve the one theorem, which no pinned declaration proves (the
library near-matches name only lemmas on the ideal `(X)` of a power series ring). The headlines
that are not stated are named in the module docstring with the missing carriers.

## Checks run

```text
depcheck: 163 roadmaps, 1092 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); AbelianDualityAndLifting (#9810 at 71c17c1); NeronModelsAndHeights (#9780 at 2acd001); CrystalsAndSyntomicWindowsPartVI (#9837 at 9fd16aa); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d)
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or moved line. I ran no Lean; the elaborated types the worker recorded for the four
declarations were compared with the README (table above).

## Verified sound

- Declarations read: 4 of 4. Bold targets read: all clauses of 1.1 (a)–(h), 1.10, 2.2 (a)–(f), 2.3
  (a)–(e), 2.8 (a), (b), 3.4 (a)–(f), 3.5 (a), (b), 3.6 (a)–(e), 3.7 (a)–(e), 3.9, and the five
  clauses of the supplier unit.
- Locators verified: 454 declaration names in 46 files of OAI26lib, each found as a declaration of
  its file (script), with the signatures of Disk.lean, Depth.lean, Finer.lean, Realize.lean,
  Cauchy.lean, Hensel.lean, Defs.lean, DualAbelianFamily.lean, Package.lean and the instance in
  ExactResolution.lean read against the README statements (hypotheses `3γ < j`, `0 < d`, the gap,
  `Smooth`, `IsSeparated`, local domain, nonunit: all carried); OAI26TCD §13.2.2 and reference [45].
  The class `TailPackage` reads `∃ C, ∀ n, 0 < n → ∀ j, C·n ≤ j → Tail c (deep …) n j`, the
  quantifier order of 3.7(e).
- Pinned declarations opened: the 18 Mathlib names and 13 Tau Ceti names of the needs lines and
  contracts, among them `surjective_of_mk_map_comp_surjective` (precomplete source, Hausdorff
  target), `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` (no noetherian hypothesis),
  `QuadraticAlgebra` (`ω² = a + bω`), `TauCeti.IsCompleteFiltration` with `comp_add_right` and
  `surjOn`, `TauCeti.isCompleteFiltration_pow_smul_top`, and Tau Ceti's weak completion, which is
  indeed defined under `Algebra.FiniteType` only, as 3.4(b) says.
- Checks tested: 48, every Check of the README (43) and of the unit (5); the table above shows the
  values for those with a computation, and none is false, vacuous or a restatement.
- Sibling citations checked: 44 rows (table above), and the comparisons ReductiveGroupsPartII
  §§RG2.0.3, RG2.3.7 (Lang's theorem and its form for directed inverse limits are both there),
  HeightsRationalPointsAndObstructions §§1.15a, 1.15b, AlgebraicCurves §5.7,
  NeronModelsAndSemistableAbelianVarieties §2.6 and NeronModelsAndSemistableAbelianVarietiesPartII §1.1.
- Ownership against open work: the 165 open heads listed were searched for families over a window,
  the congruence filtration of a smooth group scheme and Lang's theorem on levels: no other owner.
  The roadmaps on main that say "congruence filtration" (seven) mean filtrations of loop groups,
  Galois groups or arithmetic groups. The board's accepted texts gave C01. No other open package
  adds a section 2.11 to NeronModelsAndSemistableAbelianVarieties.
- The supplier unit: placed after 2.9 at the end of Layer 2, in the form of that layer's units (a
  `###` heading, the needs inline at the end of the route); no record line, no gap, no source line;
  each clause follows from the cited section and the Mathlib lemmas of its route.
- Filed text: 7 sections compared; departures: none (the family of §1(g) is carried as corrected:
  RT-CrystalsAndSyntomicWindowsPartVII~1b/F01; the citation of TransferToTheTorus §1(a) of the filed
  text of board issue 45407 follows the notion to 1.10, where the Scope paragraph says it belongs).

## Beyond the filed text

1.10 (stated here), the uniqueness clause of 1.1(c), 2.8, 3.9, clause (v) of the supplier unit, the
Checks, the comparisons, and `Suggested.lean`.

## Not verifiable

- S. Lang, Amer. J. Math. 78 (1956), Theorem 1: not opened; cited through the reference list of
  OAI26TCD, and no stated result rests on it (2.8 is proved from the additive case).
- That the formal library's proofs compile: nothing was built, as the README says. The routes marked
  T2 were compared with the library's statements, not replayed.
- Elaboration of `Suggested.lean`: not run in this pass.

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- 2.8(a), the only theorem `Suggested.lean` states, is not in the formal library (README Conventions, "written here"); it is derived from Lang's theorem for the additive group, and Lang's 1956 article was not opened.
- README 1.1–3.7 restate in prose statements of OAI26lib (Apache License 2.0 by its LICENSE file, as `sources.toml` records); `Suggested.lean` shares no declaration with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0b65900c2cb8e9919b8804a8e2178259357a8fcb", "job": "RT-CrystalsAndSyntomicWindowsPartVII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
