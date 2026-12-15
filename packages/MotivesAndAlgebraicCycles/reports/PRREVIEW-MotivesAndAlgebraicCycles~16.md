# Review of MotivesAndAlgebraicCycles (pull request #6510 at 2461105)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 48 changed lines since `d31cf75`. I checked every changed passage (the new §2.9, the new paragraph and needs line of §2.7, and the conventions, dependencies, ownership, downstream-consumer, supplier-contract and reference lines) against the suppliers it cites, Gros's memoir and computed instances, and confirmed that this head repairs the previous review's finding: the crystalline zeta formula is no longer stated in §2.9 and is left to PadicDifferentialEquationsAndRigidCohomology §§RD.7.2–RD.7.3. No finding remains. There is one small correction and two format notes, none blocking (the correction and one note are on untouched text), and nothing is left for the human reviewers.

## C01 — Untouched text: the Mathlib and Tau Ceti commits named in the supplier contracts and in `Suggested.lean` are older than the pins

`README.md`, `### From Mathlib and Tau Ceti`, line 1976: "The library contracts use Mathlib `6b7abb3` and Tau Ceti `a91d3aa`". The module docstring of `Suggested.lean`, line 21, names the same two commits. The lake manifest pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`. A reader who checks a contract at the named commits reads an older library than the one the file is built against. For a separate pull request: name the pinned commits, or drop the commit names. The two previous reviews raised this.

## N01 — The Gros locator "II, §4.1 and Proposition 4.2.1, p.51" gives the page of the proposition only

In §2.9's opening paragraph (line 513) and in the References entry for Gros (line 2050). Proposition 4.2.1 is on the page printed 51; §4.1 begins on the page printed 50. "pp.50–51" would cover both.

## N02 — Untouched text: §6.3 (`README.md`, line 1224) could name the Tau Ceti declaration for its closed-immersion criterion

The pinned Tau Ceti proves that criterion as `CoalgHom.surjective_iff_forall_exists_mono_epi` (`Algebra/Coalgebra/Comodule/Finite/Corestrict/Surjective.lean`). An *In Tau Ceti:* line in §6.3 would record it. For a separate pull request; the two previous reviews raised this.

## Questions for the author

- §2.7's new paragraph asks to prove, with no locator, that the Chern-character cycle class of a smooth closed subvariety is the regular-immersion class `i_*(1)`. Gros (IV, §3) builds his version on Gillet, *Riemann–Roch theorems for higher algebraic K-theory* (Adv. Math. 40, 1981), which as far as I know proves Riemann–Roch without denominators for any cohomology theory satisfying his axioms, étale cohomology included. Would it supply a locator? I could not open Gillet's paper to check.

## Previous findings

- R01 (P2: the point-count and zeta-function formula of §2.9 (c) duplicated PadicDifferentialEquationsAndRigidCohomology §§RD.7.2–RD.7.3): repaired. (c) now ends at "for smooth `Z` it is `F(i_*(1))=p^r i_*(1)` of §CR.3:duality.1."; the zeta clauses of the Checks, the Tau Ceti point-count names and SchemeAndStackFoundations §0.29 are gone from §2.9's needs line, from the Layer 2 Dependencies and from the contracts; the Katz–Messing reference keeps only its §7.4 use; Scope and ownership (line 1957) says the formulas "are stated by **PadicDifferentialEquationsAndRigidCohomology** §§RD.7.2–RD.7.3", which that roadmap on main does, for smooth proper `X/𝔽_q`.
- C01 (ownership sentence gave the crystalline Gysin formulas to CrystallineCohomology): repaired. Line 1957 now reads "Section 2.9 owns, in crystalline cohomology, the identity `c₁(O(D))=i_*(1)` for a smooth divisor and the blow-up, self-intersection and Riemann–Roch formulas of its target (a)."
- C02 (old commits on the contracts line): not repaired; untouched text, carried as C01 above.
- N01 (the two Tau Ceti point-count declarations missing from the contracts): no longer applies; §2.9 no longer uses them.
- N02 (§6.3's *In Tau Ceti* line): not repaired; untouched text, carried as N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| Conventions: `T_crys=K₀(1)`, Frobenius `p⁻¹σ` | `𝔽_q`, `q=p^a`, `a=1,2` | `(p⁻¹σ)^a=p^{−a}σ^a=q⁻¹` on `W(𝔽_q)[1/p]`; étale `ℚ_ℓ(1)`: geometric Frobenius `q⁻¹` | Agree; true |
| §2.9: trace Frobenius-equivariant on `H^{2d}(d)` | `ℙ¹`, `x=h`; general `d` | `Tr(p⁻¹Fh)=p⁻¹·p·σ(1)=1`; `p^{−d}·p^dσ(Tr x)=σ(Tr x)` | True |
| §2.9: smooth-divisor support `c₁(O(D))=i_*(1)` | hyperplane in `ℙ^d`; point of `ℙ¹` | `i_*(1)=h=c₁(O(1))`; `x_*(1)=h`, trace 1 | True |
| (a) ⇔ Riemann–Roch without denominators, via §2.4's leading term | `r=1`; point in `ℙ²` (`r=2`); point in `ℙ³` (`r=3`) | `c₁(O_D)=c₁(O(D))`; `c(O_x)=1−h²`, `c₂=−h²=(−1)¹1!h²`; `c₃=2h³=(−1)²2!h³` | True; matches Gros IV (3.1.2) with `r+1` for `r` |
| (a): blow-up decomposition | `Bl_pt ℙ²`; `Bl_line ℙ³` | `b₂=1+1=2`; `b₂=1+1`, `b₄=1+1`; degree `m−2l+2(l−1)+2=m` | True; index range `1…r−1` matches Gros IV 1.1.11 |
| (a): self-intersection | line in `ℙ²`; point in `ℙ²` | `i^*i_*(1)=i^*h` of degree 1 `=c₁(O_L(1))=c₁(N)`; conormal would give −1; `i^*(h²)=0∈H⁴(pt)` | True with `N=(J/J²)^∨` |
| (b): degree axiom | point of `ℙ¹`, `k=k̄` | `x_*(1)=h`; `Tr_X(x_*(1))=(a∘x)_*(1)=1` | True |
| (b′): projection case | `n=1`, `Y=pt` | `pr_*(1)∈H^{−2}=0`; `pr_*(h)=Tr(h)=1`; Chow side `pr_*[ℙ¹]=0`, `pr_*[pt]=[pt]` | True |
| (b′): reduction by alteration | nodal cubic `V⊂ℙ²`, `f:ℙ²→pt`; `α=[pt]` | `e=1`: `(ιg)_*(1)=3h=cl(3·line)`; `f_*(3h)=0=cl(f_*[V])`; `f_*(h²)=1` | True; division by `e` in ℚ |
| (c): `F(cl α)=p^r cl α` | `ℙ¹`; point in `ℙ²` | `F(h)=ph`; `F(h²)=p²h²`; twisted class: `p^{−r}·p^r=1` | True |
| §2.9 Checks | `ℙ¹`; hyperplane; `ℙ¹×ℙ¹` | dims `1,0,1`; `[Δ]=h₁+h₂`, `(h₁+h₂)²=2h₁h₂`, trace 2; §2.2's Check gives 2 | True |
| §2.8 statements via (a), (b) | `D=2P−Q` on `E`; `[2]:E→E`, `p≠2` | `Tr(cl D)=1=deg D`; `f_*f^*=4` | True |
| §2.7: Chern cycle class equals `i_*(1)` | point in `ℙ²`; Cartier divisor | Chern route `−c₂(O_x)=h²`; Gysin `x_*(1)=h²`, trace 1 | True; no locator (question) |
| Scope sentence on §§RD.7.2–RD.7.3 | `ℙ¹/𝔽_q` | RD.7.2 Check: `P₀=1−t`, `P₂=1−qt`; RD.7.3 hypotheses "smooth proper over `𝔽_q`" | True; one owner |
| Contracts: smoothness of the alteration | integral `V` in smooth projective `X/k̄` | `X_1` proper ⇒ open and closed in regular projective `X̄_1`; regular over perfect field ⇒ smooth | True |
| Layers 3 and 7 Dependencies narrowed to §§2.1–2.8 | citations of §2.9 or crystalline objects in Layers 3, 7 | none found | True |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.7 | EtaleCohomologyFoundations §0.9 | yes, main | yes: Kummer `c₁`, projective-bundle formula, `cl_Z` of a regular immersion | none |
| §2.7 | EtaleCohomologyFoundations §0.10 | yes, main | yes: relative purity | none |
| §2.7 | EtaleCohomologyFoundations §0.11 | yes, main | yes: smooth trace, `c₁(O(1))` of trace `+1` on `ℙ¹` | none |
| §2.7 | EtaleCohomologyFoundations §F.4.2 | yes, main | yes: finite-level limits | none |
| §2.7 | EtaleCohomologyFoundations §F.4.5 | yes, main | yes: rationalization, finite dimension | none |
| §2.7 | EtaleCohomologyFoundations §F.4.6 | yes, main | yes: continuous actions | none |
| §2.7 | EtaleCohomologyFoundations §F.6 | yes, main | yes: smooth purity, Gysin maps, cycle classes | none |
| §2.7 | ComplexComparisonPartII §§C6.3–C6.6 | yes, main | yes (citation unchanged) | none |
| §2.9 | CrystallineCohomology §CR.3.2 | yes | yes: base change, perfectness | none |
| §2.9 | CrystallineCohomology §CR.3.3 | yes | yes: cup product, `c₁`, `h` | none |
| §2.9 | CrystallineCohomology §CR.3.4 | yes | yes: semilinear `F`, `F(c₁(L))=p·c₁(L)`, proper smooth Künneth | none |
| §2.9 | CrystallineCohomology §CR.3.6 | yes, added by this pull request | yes: projective-bundle formula | none |
| §2.9 | CrystallineCohomology §CR.3:duality.1 | yes | yes: `Tr(h^d)=1`, `Tr(Fx)=p^dσTr(x)`, `Tr_{X×Y}=Tr_X⊗Tr_Y`, Gysin maps, `cl_Y(X)=f_*(1)`, `F(f_*x)=p^c f_*(Fx)`, diagonal | none |
| §2.9 | CrystallineCohomology §CR.4.7 | yes | yes: crystalline de Rham–Witt comparison | none |
| §2.9 | SchemeAndStackFoundations §4.19 | yes, main | yes: `alteration_theorem`, regular projective `X̄_1` | smoothness derived in the contracts |
| §2.9 | SchemeAndStackFoundations §5.4 | yes, main | yes: projective bundles and Chern classes | none |

- Source locators checked against the text: 6 in Gros (I, Théorème 5.1.5, p.24, Gros line 703; II, §4.1, p.50, line 1457, and Proposition 4.2.1, p.51, line 1504; IV, Corollaire 1.1.11, p.72, line 2148; Théorème 2.1.1, p.78, line 2317; Proposition 3.1.1 and Théorème 3.1.3 for quasi-projective `X`, p.84, lines 2497–2509); printed pages read from the page feet. The README flags no locator as unverified. Seeded sample: none of the fifteen targets lies in changed or affected text; §2.4, which the change cites, was read as context and its leading-term formula computed (row 4), its own locators not reopened.
- Library declarations opened at the pin: 1 (`CoalgHom.surjective_iff_forall_exists_mono_epi`, `TauCeti/Algebra/Coalgebra/Comodule/Finite/Corestrict/Surjective.lean`). The change names no new library declaration.
- Cross-roadmap citations resolved: 16 (table above), plus PadicDifferentialEquationsAndRigidCohomology §§RD.7.2–RD.7.3 on main and the consumers of the downstream paragraph (EtaleDualityAndPerverseSheaves §1.4, CrystallineCohomologyPartII §4.7, CohomologyComparisons §§6.4a and 6.16a at this head).
- Record and pull-request text: the merge-base README has 8 layers and this head keeps all; no heading removed or retitled, one added (§2.9); no Lean line changed. The description's paragraphs on §§2.7 and 2.9 (zeta formula not restated, ownership of target (a)), on the order of supply and on the bookkeeping agree with this head. No file changes outside the six folders of the pull request.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 134 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `TauCetiRoadmap/MotivesAndAlgebraicCycles/Suggested.lean`: four `sorry` warnings (lines 88, 102, 118, 141), nothing else. No signature changed, so none was rechecked.
- Overlap check: read MotivicEtaleKTheory, SchemeKTheoryOperations, EtaleDualityAndPerverseSheaves; EtaleDualityAndPerverseSheaves §1.4 cites §2.7's cycle map, owner this roadmap; nothing else shared. The other open pull request that changes this roadmap merges cleanly with this one.
- Downstream use: a full-review step; for the change, each consumer clause citing a new section was matched: CrystallineCohomologyPartII §4.7 needs the crystalline realization with cycle map `cycleClassFromChern` → §2.9 opening and (a); EtaleDualityAndPerverseSheaves §1.4 needs §2.7's cycle map → §2.7's new paragraph; CohomologyComparisons §6.16a needs §2.7 with `ℓ=p` in characteristic zero → §2.7.
- Source independence: changed passages only; 6 passages compared with 1 source (Gros), none shared beyond formulas (the source is in French; the roadmap states formulas and hypotheses only); largest share Gros, 6 of 6 locators in changed passages; no layer added, removed or reordered, so contents not compared.
- Research link: §2.9 makes rational crystalline cohomology a Weil cohomology whose Frobenius scales cycle classes by `p^r`, the setting of Katz–Messing (1974) and of Gros's logarithmic cycle classes (1985), feeding the standard-conjecture and Tate-type statements of Layer 7; rests on README §2.9, its References and Gros as read.

## Not verifiable

- §2.8's locators (Scholl, *Classical motives*; Milne, *Lectures on Étale Cohomology*, §§19 and 24) and §2.4's (Grothendieck 1958): the texts are not in the cache and this review edits no manifest; both sections are untouched.
- Whether Gros's `N` in IV, Théorème 2.1.1 is the conormal sheaf or its dual: the scan's text loses the accents there. The README's formula with `N=(J/J²)^∨` was checked on a line in `ℙ²` instead.
- Gillet (1981), named in the question for the author: not read.

Automatic checks set aside as false positives: the listing of elaborated signatures reads the words "structure has" in the docstring of `jannsen_category_criterion` as a declaration named `has` and reports it as unknown.

## Source issues

- none

## For the human reviewers

- none
