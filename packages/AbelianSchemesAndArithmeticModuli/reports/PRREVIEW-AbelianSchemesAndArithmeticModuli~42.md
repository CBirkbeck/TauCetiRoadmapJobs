# Review of AbelianSchemesAndArithmeticModuli (pull request #9810 at 71c17c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 203 changed lines since `8c4420f`. The reviewer checked the five supplier sections that the change adds (A1.10, A2.11, A2.12, A3.14, A7.10) and the new Lean theorem for A1.10. The checks covered their statements, Checks and routes, the supplier sections they cite, the library declarations they name and the source locators they give. The mathematics holds: every statement, Check and convention was recomputed, including the sign that identifies the push-out boundary map of A7.10 with the inverse of β from A3.5. No finding remains. There are two small corrections: this README's References lack the three sources the new sections cite, and the description overlooks the new Lean declaration. There are also two format notes. Nothing is left for a human to decide.

## C01 — The References list lacks the three sources the new sections cite

A reader who looks up a locator given in A1.10 or A2.12 finds no entry for it in this README. A1.10 cites EGA IV₄, Corollaires 18.12.6 and 17.9.5 (lines 870 and 876), and Stacks Tag 054F (line 878). A2.12 cites SGA 7 I, Exposé VII (line 1270). `## References` (line 5601) has no EGA or SGA entry, and its Stacks entry (line 5675) lists other tags but not 054F. Today the entries stand only in AbelianDualityAndLifting's references, labelled "for AbelianSchemesAndArithmeticModuli §A1.10" and "§A2.12".

The fix is to add, in this list's own form:
- EGA IV₄, *Publ. Math. IHÉS* 32 (1967), Corollaires 17.9.5 (p. 80) and 18.12.6 (p. 182);
- SGA 7 I, Exposé VII, Lecture Notes in Mathematics 288 (1972);
- `054F (Lemma 28.5.10)`, appended to the existing Stacks entry.

## C02 — The description says the supplier folders gain nothing but README sections, but this folder's `Suggested.lean` also gains a theorem

The description says of the supplier additions "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". The head also adds `AbelianScheme.isClopen_setOf_isIso_baseChange` to `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean`; this is the signature of §A1.10. The sentence would be right as: "new sections at the end of a layer, cited from this roadmap, and the Lean signature of AbelianSchemesAndArithmeticModuli §A1.10 at the end of its `Suggested.lean`; nothing else in those folders changes".

## N01 — The bookkeeping lists are not extended for the new sections

The `*Needs:*` lines of the new sections are complete, but the lists that summarise them were not extended. Where each list lacks the new entries:
- Layer A7's `### Dependencies` (line 4897): A0.3, A3.2, A3.5, A6.43 and SchemeAndStackFoundations §§2.9 and 2.9a (A7.10).
- Layer A1's `### Dependencies` (line 911): SchemeAndStackFoundations §0.9 (A1.10).
- The SchemeAndStackFoundations entry of the ownership list (line 5135): §§0.9, 2.9 and 2.9a.
- The AlgebraicModuliForArithmeticGeometry entry (line 5124): §3.1 `finiteLocallyFreeDescent` (A3.14).
- `## Downstream consumers` (line 4923): an entry for AbelianDualityAndLifting, which uses A1.10, A2.11, A2.12, A3.14 and A7.10.

## N02 — "Biadditive class" in A2.11 is not defined in this README

A2.11 (line 1246, "for instance one whose class is biadditive") and its third Check (line 1261) use the term, but this README never defines it. The condition is spelled out only in A2.12, as trivial additivity bundles. Suggested wording: "for instance one whose additivity bundles (A2.12) are trivial".

## Verified sound

Previous review: it read another pull request's head and left no open finding, so nothing is due here.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A1.10 | SchemeAndStackFoundations §0.9 | yes, main | yes | `noetherian_approximation`; `finite_presentation_limits` descends schemes, morphisms, properness, smoothness, isomorphisms. Geometric connectedness at a finite stage is standard, not listed. |
| A2.12 | SchemeAndStackFoundations §1.15 | yes, main | yes | Torsors under flat lfp groups, `Torsor.trivial_iff_section`, `Gm S`, frame torsors (`picEquiv`). |
| A3.14 | SchemeAndStackFoundations §1.1 | yes, main | yes | `qcoh_fpqc_descent`: fpqc descent data effective, morphisms descend. |
| A3.14 | SchemeAndStackFoundations §1.15 | yes, main | yes | `f` is an fppf `H`-torsor; `H` finite locally free, so flat and lfp as the standing hypothesis needs. |
| A3.14 | AlgebraicModuliForArithmeticGeometry §3.1 | yes, main | yes | `finiteLocallyFreeDescent`: rank-r local freeness descends; invertibility descends. |
| A7.10 | SchemeAndStackFoundations §2.9 | yes, main | yes | `Gm S` on the big site. |
| A7.10 | SchemeAndStackFoundations §2.9a | yes, main | yes | Abelian fppf sheaves in `AddCommGrpCat.{u+1}`, Grothendieck abelian, `HasExt.{u+1}`. |

| statement | instances tried | values computed | result; change |
|---|---|---|---|
| A1.10 (1), openness, `U′ = U_f` | `x ↦ (x,0)`, `E → E×E` over `k`; `[p]` on `E/ℤ_p` | first: kernel rank 1, so `s ∈ U`, but dims 1≠2, so `U′ = ∅ = U_f`; second: kernel rank `p²` on both fibres, `U = ∅` | holds; none |
| A1.10 (2), closedness | `S = Spec k ⊔ Spec k`, `E` ⊔ identity, `[2]`; `𝔾_a`, `x↦px` over `ℤ_(p)` | kernel ranks 4 and 1, so `U_f` = second copy, clopen; `𝔾_a`: locus `{η}`, open, not closed | Checks 3–4 true; none |
| A1.10 Lean theorem | `f = id`; `S = Spec k` | id: set = univ, `U = ⊤` base change iso; field: locus ∅ or univ, both clopen; binders `S, A, B, f` kept | agrees with README; not padding (`simp`, `infer_instance` fail) |
| A1.10, isoLocus comparison | `V = isoLocus(f)` (largest open over which `f` is iso) | `B_s ⊆ V` ⇒ `f_s` is the base change of `f|_V`, iso; `s ∈ U_f` ⇒ `π_B⁻¹(U_f) ⊆ V` | true; none |
| A1.8 (2), as used by A1.10 | Spec of a DVR, `X = B`, `u_η = f_η⁻¹` | unique extension `g`; `g∘f`, `f∘g` restrict to id on η, so equal id | supplies the step; none |
| A2.11 | `E/ℤ_(p)`, `P` pulled back along `1×(λ∘[p])`; Poincaré on `A×A^∨`; `A = S` | `c_P = λ∘[p]`, degree `p²` on both fibres, locus ∅; `c_P = id`, locus `S`; `A^∨ = S`, iso iff `g_B = 0` | Checks true; N02 |
| A2.12 (1), uniqueness | abelian `X, Y`; constant `X = Y = ℤ` over `ℚ`, `u = 2` | bilinear `X×Y → 𝔾_m` vanish (`Hom(Y,𝔾_m)=0`, A0.3), so Aut = 1; `(m,n)↦2^{mn}`: 1 at origin, 2 at `(1,1)` | holds; Check 3 true |
| A2.12 (2), splitting at 0 | `Y = 𝔾_m`, trivial biextension, connected `S`; `Y` abelian | splittings `y↦(y^a,y)`, a = 0, 1 distinct; abelian: difference in `Hom(Y,𝔾_m) = 0` | holds; none |
| A2.12 (3), lifting | `y : T → Y` | lift ⇔ `y^*` of frame torsor has a section ⇔ `L_(x,y)` trivial (SchemeAndStackFoundations §1.15) | holds; none |
| A3.14 | `[2]` on `E/k̄`, char ≠ 2 | 4 characters = `|E^∨[2]|`; `[2]^*O([t]−[0])`: degree 4−4 = 0, point sum `4u₀ = 2t = 0` | Check 2 true; none |
| A3.14, nilpotents | `F : E → E^(p)` supersingular, `H = α_p` | `Hom(α_p,𝔾_m)(k) = α_p(k) = 0`; over `k[t]/(t²)`: `(1+th)(1+th′) = 1+t(h+h′)`, nontrivial | Check 3 true; none |
| A3.14, `M ∈ ker f^∨` | β of A3.5 bijective on `S`-points | `χ = β(N)`, `N ∈ ker f^∨(S)`; same character ⇒ `M ≅ N`; independently `φ_M∘f = 0` | holds; none |
| A3.5 convention, as used | `F(v+x) = β([M])(x)F(v)` | A3.14 and A7.10 both use this direction | consistent; none |
| A7.10 (1), `∂ = β⁻¹` | push-out `(𝔾_m×A)/(c(h),−h)`; `n = ±1` | weight one: `Φ = zF(a)`, so `F(v+h) = c(h)F(v)`, `β(∂c) = c`; `n = ±1`: both sides 0 | holds; none |
| A7.10 (2) | `n = −1`; exactness at `A^∨(S)` | kernel of restriction to `A[n]` = image of `[n]`; `y = (−1)(−y)` | holds; none |
| A7.10 (3), sign Check | `c` of order 3 | `s(h) = [(1,h)] = [(c(h),0)]`; `2∂c ≠ 0`, so `∂c ≠ −∂c`; `s` unique as `Hom(A,𝔾_m) = 0` | Check 3 true; none |

Downstream use: AbelianDualityAndLifting §3.7 (b), the duality locus of `P` on `A × D` is open and closed with dual pairs over it; 6 clauses:
- abelian schemes over any `S` → A0.1;
- `P` trivial on the axes → hypothesis of A2.11;
- classifying homomorphism `D → A^∨` → A0.3 (2), A2.2, A1.2 (1);
- open → A1.10 (1);
- closed → A1.10 (2);
- isomorphism under base change into the locus → A1.10 (1), A2.2.

Downstream use: AbelianDualityAndLifting §3.6 (c)–(e); 5 clauses:
- biextension of a class with trivial additivity bundles → A2.12 (1);
- bend exists when classes agree → A2.12 (1);
- row operations and lifting → A2.12 (2), (3);
- (divide) → A7.10 (2) with A7.2;
- (realize) → A7.10 (1), (3).

- Source locators checked against the text: three. EGA IV₄ Corollaire 17.9.5 is on printed p. 80; it needs both maps lfp and the source flat, and `A` is flat. Corollaire 18.12.6 (b), proper monomorphism ⇔ closed immersion, is on printed p. 182. Both were read in the Numdam text. Stacks Lemma 28.5.10 (Tag 054F) was read in the Properties chapter.
- Library declarations opened at the pins:
  - Mathlib: `Scheme.Hom.isOpen_quasiFiniteAt` and `IsFinite.of_isProper_of_locallyQuasiFinite` (`AlgebraicGeometry/ZariskisMainTheorem.lean`); `descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact` (`Morphisms/FlatDescent.lean`); `CategoryTheory.Abelian.Ext` (`Algebra/Homology/DerivedCategory/Ext/Basic.lean`).
  - Tau Ceti: `Scheme.Hom.flat_of_flat_pullback_fiberι` (finite, lfp, source flat over `S`); `Scheme.Hom.isoLocus`; `AbelianScheme.baseChangeFunctor`.
  - Tau Ceti's `AbelianScheme.isClopen_setOf_baseChange_eq` is the equality locus, not the iso locus, so nothing is duplicated.
- Cross-roadmap citations: the 7 supplier citations above resolve on `main`. AbelianDualityAndLifting cites the five sections at §§2.4, 3.5, 3.6 and 3.7; each was read and matches what the sections state. The five new ids are unused on `main` and cited nowhere else with another meaning.
- Ownership: no roadmap on `main`, no open head, nothing in Mathlib and nothing in Tau Ceti defines biextensions by `𝔾_m` or states the iso locus, the duality locus, A3.14 or A7.10. The open revision that adds A4.15 to this roadmap cites A2.12; it does not define biextensions again.
- Automatic checks: every check passed at this head, including the targeted build and the supplier-gap check.
  - Dependency check: `depcheck: 163 roadmaps, 1088 edges, 0 problem(s)`.
  - Section check: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 22 warnings, all `sorry`. The elaborated type of the new theorem matches the README's A1.10 (1)–(2): opens inside the locus are equivalent to every `T → S` with image in it, because the locus is open. The one dropped-binder lead (`[StarModule ℝ E]` on `IsRosatiPositive`) is in untouched text and is harmless for a predicate.
- Record: 203 insertions and 0 deletions; no layer, item or declaration is removed or retitled. The new sections sit at the ends of their layers with the next free ids. `metadata.toml` keeps `core = true`. No unit of this folder changes fingerprint.
- Overlaps:
  - #6719's reported conflict comes from its older base, since it also conflicts in a folder this pull request does not touch. Its differences from `main` lie away from this pull request's four insertion points.
  - #5447 merges cleanly with this pull request.
- Filed text: none found.

Overlap check: read the scope of NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory. The first two consume the dual and the Poincaré biextension from Layer A2 here, and the third shares nothing with the change. The added objects (iso locus, duality locus, biextensions by `𝔾_m`, isogeny-pullback characters, the boundary map on `A[n]`) have one owner, this roadmap.

Source independence: changed passages only; 6 passages compared with 3 sources: EGA IV₄ 17.9.5 and 18.12.6, Stacks Tag 054F, and Conrad, *Polarizations* §1, which was set beside A2.11's classifying map and A3.14's descent. Nothing is shared beyond forced formulae and standard names ("discrete valuation ring", "proper monomorphism"). The largest share of the new locators is EGA IV₄, 2 of 4. No layer is added, removed or reordered, so the contents were not compared. SGA 7 I, Exposé VII could not be read.

Research link: the roadmap develops abelian schemes over general bases (duality, the Poincaré biextension, isogenies, degenerations) as in Faltings–Chai 1990 and Deligne 1974. The added sections are the duality and biextension inputs that AbelianDualityAndLifting takes on its route to the Birch–Swinnerton-Dyer formula over global function fields. This rests on the README's Summary and references and on that roadmap's README.

Scope: mainstream mathematics — the added sections rest on EGA IV₄ (*Publ. Math. IHÉS* 32, 1967; read on Numdam, Corollaires 17.9.5 and 18.12.6), the Stacks project (Tag 054F) and SGA 7 I, Exposé VII (Springer LNM 288, 1972; not opened). The roadmap's subject is carried by Faltings–Chai (Springer Ergebnisse 22, 1990).

Scope tests:
- Field: algebraic geometry.
- Published: refereed sources as above.
- Personal: no cited author or owner matches the pull request's author.
- Fit: the theorem is stated on Tau Ceti's `AbelianScheme`, `baseChangeFunctor` and `isoLocus` at the pin.
- A maintainer has ruled the pull request in scope.

## Filed text

Filed text: none found.

## Not verifiable

- SGA 7 I, Exposé VII (Springer LNM 288, 1972), cited in A2.12 for the definition of biextensions: there is no open legal copy, so it was cited by locator only. A2.12's definition matches the standard one.

## Source issues

- none

## For the human reviewers

- none
