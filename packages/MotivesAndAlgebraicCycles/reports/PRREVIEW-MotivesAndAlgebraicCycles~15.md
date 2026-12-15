# Review of MotivesAndAlgebraicCycles (pull request #6510 at 39a3c85)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 51 changed lines since `d31cf75`. I checked every changed passage against the suppliers it cites, the pinned Tau Ceti, Gros's memoir and Katz–Messing: the new §2.9, the new paragraph and needs line of §2.7, and the conventions, dependencies, ownership, downstream-consumer and supplier-contract lines. The mathematics of §2.9 holds on every instance I computed, but there is one finding (P2): the crystalline point-count and zeta-function formula added in §2.9 (c) is already a target of PadicDifferentialEquationsAndRigidCohomology on main, so it now has two owners. There are two small corrections and two format notes (one of each on untouched text), none blocking, and nothing is left for the human reviewers.

## R01 (P2) — The finite-field point-count and zeta-function formula added to §2.9 (c) is already a target of PadicDifferentialEquationsAndRigidCohomology on main, so it now has two owners

When one statement is planned in two roadmaps, it gets two proofs and two sets of Checks that can drift apart, and a consumer cannot tell which one to cite. Here is the duplication. Line 523 of §2.9 (c) asks to "Prove `Z(X/𝔽_q,T)=∏_{i=0}^{2d}P_i(T)^{(-1)^{i+1}}`", with `P_i(T)=det(1-T·F^a|H^i_crys(X/W)⊗K₀)`. It reaches this through `#X(𝔽_{q^n})=Σ_i(-1)^i Tr(F^{an}|H^i)`. PadicDifferentialEquationsAndRigidCohomology on main states both formulas for every smooth proper `X/𝔽_q`:

- the point count `#X(𝔽_{q^r}) = Σ_i (−1)^i Tr(φ^{fr} | Hⁱ_crys(X/W) ⊗ K_0)` and `Z(X,t)=∏_i P_i(X,t)^{(−1)^{i+1}}`, in §RD.7.3 (`TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/README.md`, line 13464);
- the same crystalline `P_i`, in §RD.7.2 (line 13443).

Its statement is wider (proper rather than projective), and its route goes through the rigid trace formula. That roadmap comes after this one in the merge order and already uses its §§6.1–6.3, so this roadmap cannot cite it. No section of this roadmap, or of the other folders in this pull request, uses the formula in (c).

The smallest change is to give the formula one owner. Two ways to do it:

1. The smaller edit: cut the second half of (c), from "Let `k=𝔽_q`" to "gives the formula". Keep the Frobenius action on cycle classes. Add a sentence to Scope and ownership saying that PadicDifferentialEquationsAndRigidCohomology §§RD.7.2–RD.7.3 states the crystalline Lefschetz and zeta formulas over finite fields. The Check clauses that test the removed formula (the zeta count in the first Check, the point counts and `P₁` in the third) would either go with it or stay as Checks that cite §RD.7.3.
2. Keep (c) whole, with this roadmap as the earlier owner. Then, in this pull request, make §RD.7.3 cite §2.9 (c) for the smooth projective crystalline case, and add one clause saying how its smooth proper statement goes further.

## C01 — The new ownership sentence gives crystalline Gysin maps to CrystallineCohomology, but §2.9 owns three theorems about them

The sentence added to Scope and ownership (line 1958) says that crystalline cohomology "with its first Chern class, Frobenius, trace, duality and Gysin maps" belongs to CrystallineCohomology. But §2.9 makes three statements about those Gysin maps targets of this roadmap:

- the divisor identity `c₁(O(D))=i_*(1)` (opening paragraph, line 513);
- the blow-up decomposition (a, line 517);
- the self-intersection formula `i^*i_*(y)=y∪c_r(N_{Z/X})` (a, line 517).

The CrystallineCohomology README at this head states none of the three. A reader who follows the ownership sentence will look for them in the wrong roadmap. There are two ways to fix this:

- add a clause to that sentence: "§2.9 owns the crystalline divisor-class, blow-up and self-intersection formulas";
- or state them in CrystallineCohomology as a new section after §CR.3.6, as was done for the projective-bundle formula, and cite it from §2.9.

## C02 — Untouched text: the Mathlib and Tau Ceti commits named in the supplier contracts and in `Suggested.lean` are older than the pins

`README.md`, `### From Mathlib and Tau Ceti`, line 1977: "The library contracts use Mathlib `6b7abb3` and Tau Ceti `a91d3aa`". The module docstring of `Suggested.lean`, line 20, names the same two commits. The lake manifest pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`. Both named commits exist in the pinned histories, but they are older than the pins. Please fix this in a separate pull request: name the pinned commits, or drop the commit names. The previous review raised this as its C02.

## N01 — The two Tau Ceti declarations §2.9 uses are not listed in the supplier contracts

§2.9's needs line names Tau Ceti `AlgebraicGeometry.Scheme.Hom.pointCount` and `AlgebraicGeometry.Scheme.Hom.pointCountZetaSeries`. Both exist at the pin, in `TauCeti/AlgebraicGeometry/RationalPoint/Frobenius.lean` and `.../Zeta.lean`. Neither appears under `### From Mathlib and Tau Ceti`. If (c) keeps the zeta formula (R01), list them there.

## N02 — Untouched text: §6.3 (`README.md`, line 1229) could name the Tau Ceti declaration for its closed-immersion criterion

The pinned Tau Ceti proves that criterion as `CoalgHom.surjective_iff_forall_exists_mono_epi` (`Algebra/Coalgebra/Comodule/Finite/Corestrict/Surjective.lean`). An *In Tau Ceti:* line in §6.3 would record it. The previous review raised this as its N01.

## Questions for the author

- §2.7's new paragraph asks to prove, with no locator, that the Chern-character cycle class of a smooth closed subvariety is the regular-immersion class `i_*(1)`. §2.9 (a) asks the same for crystalline cohomology. Gros (IV §3, and III Proposition 2.5.3) builds on Gillet, *Riemann–Roch theorems for higher algebraic K-theory* (Adv. Math. 40, 1981). As far as I know, Gillet proves Riemann–Roch without denominators for any cohomology theory that satisfies his axioms, and étale cohomology does. Would a theorem of Gillet's supply a locator for the étale identification? I could not open Gillet's paper to check.

## Previous findings

The previous review of this folder reported no finding; its remarks were two small corrections and one format note.

- Its C01 (§7.27's last step had no locator) is repaired on main. §7.27, line 1915, now reads "(Delfs, *Homology of Locally Semialgebraic Spaces*, Chapter II, Lemma 9.1, as Benoist–Wittenberg I use it at this step, §1.1.3, p.12 …)".
- Its C02 (old commits on the contracts line) is not repaired. The text is untouched, so it is carried as C02 above.
- Its N01 (§6.3's *In Tau Ceti* line) is not repaired. The text is untouched, so it is carried as N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| Conventions: `T_crys=K₀(1)`, Frobenius `p⁻¹σ` | `𝔽_q`, `q=p^a`, `a=1,2` | `(p⁻¹σ)^a=p^{−a}σ^a=q⁻¹`, since `σ^a=id` on `W(𝔽_q)`; étale `ℚ_ℓ(1)`: geometric Frobenius `q⁻¹` | Agree; true |
| §2.9: trace is Frobenius-equivariant on `H^{2d}(d)` | `ℙ¹`, `x=h` | `Tr(p⁻¹·Fh)=p⁻¹·p·σ(1)=1=σ(Tr h)` | True |
| §2.9: smooth-divisor support `c₁(O(D))=i_*(1)` | hyperplane in `ℙ^d`; point of `ℙ¹` | `i_*(1)=h=c₁(O(1))` (CR.3:duality.1 Check); `x_*(1)=h`, `Tr=1` | True |
| (a) is equivalent to RR without denominators | divisor (r=1); point in `ℙ²` (r=2); point in `ℙ³` (r=3) | `c₁(O_D)=c₁(O(D))`; `c(O_x)=1−h²`, `c₂=−h²=(−1)¹1!h²`; `c(O_x)=1+2h³`, `c₃=2h³=(−1)²2!h³` | True |
| (a): blow-up decomposition | `Bl_pt ℙ²`; `Bl_pt ℙ³`; `Bl_line ℙ³` | `b₂=1+1=2`; `b₄=1+0+1=2=b₂`; `b₂=1+1`, `b₄=1+1` | True; degrees `m−2l+2(l−1)+2=m` |
| (a): self-intersection | line in `ℙ²`; point in `ℙ²` | `i^*h=c₁(O_L(1))=c₁(N)`, degree 1; `i^*(h²)=0=c₂(N)∈H⁴(pt)` | True, with `N=(J/J²)^∨` |
| (b): degree axiom from (a) | point of `ℙ¹`, `k=k̄` | `x_*(1)=h`; `Tr(h)=1=(a∘x)_*(1)` | True |
| (b′): projection case | `n=1`, `Y=pt` | `pr_*(1)∈H^{−2}=0`; `pr_*(h)=Tr(h)=1` | True |
| (b′): reduction by alteration | nodal cubic `V⊂ℙ²`; `f:ℙ²→pt`; `α=[pt]` | normalization, `e=1`: `ν_*(1)=3h=cl(3·line)`; `f_*(3h)∈H^{−2}=0=cl(f_*[V])`; `f_*(h²)=1=cl(f_*[pt])` | True; argument complete |
| (c): `F(cl α)=p^r cl α` | `ℙ¹`; point in `ℙ²` | `F(h)=ph`; `F(h²)=p²h²`; on the twisted class `p^{−r}F` gives the identity | True |
| (c): zeta formula | `ℙ¹/𝔽_q`; `Spec 𝔽_{q²}` over `𝔽_q` | `1/((1−T)(1−qT))`, counts `q^n+1`; `P₀=1−T²`, `Z=1/(1−T²)`, counts `0,2,0,2,…` | True; duplicated (R01) |
| PadicDifferentialEquationsAndRigidCohomology §§RD.7.2–7.3 against (c) | `ℙ¹` | RD.7.2 Check `P₀=1−t`, `P₂=1−qt`; §2.9 Check gives the same; same crystalline `P_i` | Same statement (R01) |
| §2.9 Check 3 | `y²=x³+1` over `𝔽₅` | `x=0`: 2, `x=2`: 2, `x=4`: 1, plus `∞`: 6 points; `a=0`; `det F=5`; roots `±√−5`, `v₅=1/2`; `26+10=36` | True |
| §2.8 statements via (a), (b) | `D=2P−Q` on `E`; `[2]:E→E`, `p≠2` | `Tr(cl D)=1=deg D`; `f_*(1)=4`, since `Tr(f^*cl Q)=deg f^*Q=4` | True |
| §2.7: Chern cycle class equals `i_*(1)` | point in `ℙ²`; Cartier divisor | Chern route `−c₂(O_x)=h²`; Gysin `x_*(1)=h²`, `Tr=1`; Cartier agreement of ECF §0.9 | True; no locator (question) |
| Contracts, line 1991: smoothness of the alteration | integral `V` in smooth projective `X/k̄`, `Z=∅` | `φ` proper ⇒ `X_1` proper ⇒ `j(X_1)` open and closed in regular projective `X̄_1`; regular over a perfect field ⇒ smooth | True |
| Layers 3 and 7 Dependencies narrowed to §§2.1–2.8 | citations of §2.9 or of crystalline objects in Layers 3 and 7 | none found | True |
| Ownership sentence against (a) | crystalline Gysin-map formulas | sentence: CrystallineCohomology; (a): owned here | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.7 | EtaleCohomologyFoundations §0.9 | yes, main | yes: Kummer `c₁`, cup product, projective-bundle formula, `cl_Z` of a regular immersion, Cartier agreement | none |
| §2.7 | EtaleCohomologyFoundations §0.10 | yes, main | yes: smooth-boundary purity | none |
| §2.7 | EtaleCohomologyFoundations §0.11 | yes, main | yes: smooth trace, `c₁(O(1))↦1` on `ℙ¹` | none |
| §2.7 | EtaleCohomologyFoundations §F.4.2 | yes, main | yes: derived limit `Rlim` | none |
| §2.7 | EtaleCohomologyFoundations §F.4.5 | yes, main | yes: rationalization, finite-dimensional cohomology | none |
| §2.7 | EtaleCohomologyFoundations §F.4.6 | yes, main | yes: continuous `G_k` action, Künneth | none |
| §2.7 | EtaleCohomologyFoundations §F.6 | yes, main | yes: `f^!Λ≅Λ(d)[2d]`, smooth-pair Gysin, projection and self-intersection formulas | none |
| §2.7 | ComplexComparisonPartII §§C6.3–C6.6 | yes, main | yes (citation unchanged) | none |
| §2.9 | CrystallineCohomology §CR.3.2 | yes | yes: perfectness, degrees `[0,2d]`, base change (4) along `W(k)→W(k̄)` | none |
| §2.9 | CrystallineCohomology §CR.3.3 | yes | yes: cup product, `c₁`, `h` | none |
| §2.9 | CrystallineCohomology §CR.3.4 | yes | yes: semilinear `F`, `F(c₁(L))=p·c₁(L)`, `F^f` linear over `𝔽_{p^f}`, Künneth | none |
| §2.9 | CrystallineCohomology §CR.3.6 | yes, added by this pull request | yes: projective-bundle formula over `W_n`, `W`, `W[1/p]` | none |
| §2.9 | CrystallineCohomology §CR.3:duality.1 | yes | yes: `Tr(h^d)=1`, `Tr(Fx)=p^dσTr(x)`, duality, Gysin maps, `cl=f_*(1)`, `F(f_*x)=p^c f_*(Fx)`, diagonal | none |
| §2.9 | CrystallineCohomology §CR.4.7 | yes | yes: crystalline de Rham–Witt comparison | none |
| §2.9 | SchemeAndStackFoundations §0.29 | yes, main | yes: `qPowerFrobenius`, `qPowerFrobenius_baseChange` | none |
| §2.9 | SchemeAndStackFoundations §4.19 | yes, main | yes: `alteration_theorem` with regular projective `X̄_1` | smoothness derived on line 1991 |
| §2.9 | SchemeAndStackFoundations §5.4 | yes, main | yes: `chow_basis` | none |
| §2.9 | Tau Ceti `Scheme.Hom.pointCount`, `pointCountZetaSeries` | yes, at the pin | yes: `ℚ⟦X⟧`, exponential of `pointCount n / n` | not in contracts (N01) |

- Source locators checked against the text: 8. Gros: I, Théorème 5.1.5, p.24 (Gros line 703); II, §4.1 and Proposition 4.2.1, p.51 (lines 1456–1508); IV, Corollaire 1.1.11, p.72 (line 2148); Théorème 2.1.1, p.78 (line 2317); Proposition 3.1.1 and Théorème 3.1.3 for quasi-projective `X`, p.84 (lines 2497–2509). Katz–Messing: §II, p.74, the zeta-function formula for projective smooth absolutely irreducible `X` (lines 68–89). Printed page numbers were read from the page feet and headers. The README flags no locator as unverified. Seeded sample: §§2.8 and 2.9 lie in changed or affected text and were checked; the other thirteen sample targets lie in untouched, unaffected text and were not reread.
- Library declarations and citations: 5 Tau Ceti files opened at `f98bd9c`, namely `RationalPoint/Frobenius.lean` (`pointCount`), `RationalPoint/Zeta.lean` (`pointCountZetaSeries`), `Frobenius/Iterate.lean` (`qPowerFrobenius`), `Frobenius/FiniteField.lean` (`qPowerFrobenius_baseChange`) and `Coalgebra/Comodule/Finite/Corestrict/Surjective.lean`. 19 cross-roadmap citations resolved (table above), plus the consumers named in the new downstream paragraph: EtaleDualityAndPerverseSheaves §1.4, CrystallineCohomologyPartII §4.7 and CohomologyComparisons §§6.4a and 6.16a, all at this head and all stating what the paragraph says.
- Record and pull-request text: the merge-base README has 8 layers and this head keeps all of them; no heading is removed or retitled; one heading is added (§2.9); the numbering of old units is untouched. The description's paragraphs on §§2.7 and 2.9, on the order of supply and on the bookkeeping agree with this head. It says that CrystallineCohomology and EtaleCohomologyFoundations are cited by this roadmap, which covers the new supplier.
- Automatic checks: all passed. Dependency check: `depcheck: 33 roadmaps, 134 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Elaboration of `TauCetiRoadmap/MotivesAndAlgebraicCycles/Suggested.lean`: four `sorry` warnings (lines 88, 102, 118, 141) and nothing else. No Lean line changed, so no signature was rechecked.
- Overlap check: read MotivicEtaleKTheory, SchemeKTheoryOperations and EtaleDualityAndPerverseSheaves. EtaleDualityAndPerverseSheaves §1.4 identifies its rationalized cycle class with §2.7's cycle map; the owner is this roadmap, and the other cites it. Nothing else is shared with those three. Beyond the three lists, the crystalline zeta formula is shared with PadicDifferentialEquationsAndRigidCohomology §RD.7.3 (R01). The other open pull request that changes this roadmap merges cleanly with this one.
- Downstream use: a full-review step. Here each consumer clause that cites a new or changed section was matched. CrystallineCohomologyPartII §4.7 needs a crystalline realization whose cycle map is `cycleClassFromChern` for the crystalline `c₁`: the opening of §2.9 provides it. EtaleDualityAndPerverseSheaves §1.4 needs §2.7's cycle map: the new paragraph of §2.7 provides it. CohomologyComparisons §6.16a needs the étale realization with `ℓ=p` over a characteristic-zero field: §2.7 allows "any `k` and `ℓ≠char k`".
- Source independence: changed passages only. 7 passages compared with 2 sources: Gros's I 5.1.5, II 4.2.1, IV 1.1.11, IV 2.1.1 and IV 3.1.1/3.1.3, and Katz–Messing §II. Nothing is shared beyond formulas: Gros writes in French and the roadmap states formulas only. Largest share: Gros, with 7 of the 8 locators in changed passages. No layer is added, removed or reordered, so the arrangement was not compared.
- Research link: §2.9 makes crystalline cohomology a Weil cohomology whose Frobenius scales cycle classes. That is the setting in which Katz–Messing (Invent. Math. 1974) transfer Deligne's Riemann hypothesis to crystalline cohomology, and Gros (Mém. SMF 1985) supplies its logarithmic cycle classes. This rests on README §2.9 and its References, and on those two texts as read.

## Not verifiable

- §2.8's locators (Scholl, *Classical motives*, §§1.4–1.13; Milne, *Lectures on Étale Cohomology*, §§19 and 24): the texts are not in the cache, and this review edits no manifest. §2.8 itself is untouched; its statements were checked against §2.9's use of them.
- The sign convention in Gros IV, Théorème 2.1.1 (whether his formula uses the conormal sheaf or its dual): the cached scan's OCR drops the accents. The README's formula, with `N=(J/J²)^∨`, was checked against the standard convention instead.
- Gillet (1981), named in the question for the author: not read.

Automatic checks set aside as false positives: the elaborated-signature listing reads the words "structure has" in the docstring of `jannsen_category_criterion` as a declaration named `has`, and reports that declaration as unknown.

## Source issues

- none

## For the human reviewers

- none
