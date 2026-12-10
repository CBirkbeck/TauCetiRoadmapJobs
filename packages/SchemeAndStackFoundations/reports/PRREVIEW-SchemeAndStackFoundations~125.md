# Review of SchemeAndStackFoundations (pull request #2450 at ca60629)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 169 changed lines since `8767275`. The two added sections, the reworded scope sentence, the consumer line, the new supplier-contract entries and the SGA1 reference were checked in full: §1.26 against SGA1, Exposé VIII, Proposition 7.8 (p. 174), §1.27 in its new form over any base scheme step by step along its route, every Tau Ceti and Mathlib declaration cited at the pins, all six Checks recomputed, and the three roadmaps the scope sentence names read on main. The previous review's one finding and its three small corrections and two format notes are repaired. Accepted, with no finding and no small correction; one format note, not blocking, and nothing left for a human to decide.

## N01 — Two Checks use sections their targets' *Needs:* lines do not list

The conic Check of §1.26 (line 4355) uses Riemann–Roch in genus zero from §3.3, a later layer, and the `GLₙ` Check of §1.27 (line 4447) uses the relative Proj of §0.3. Neither *Needs:* line (lines 4341, 4424) nor the Dependencies of Layer 1 lists them. Adding "§3.3 (by the Check only)" and "§0.3 (by the Check only)" would tell an implementer that the forward reference creates no cycle.

## Previous findings

- R01 (second owner of effective polarized descent), repaired. `## Scope and ownership` now lists "effective descent along faithfully flat quasi-compact morphisms of schemes carrying a compatibly descended relatively ample invertible module (§1.26; …" and names StableReduction §2.8 (étale), ModularCurves 0E (projective relative curves) and AlgebraicModuliForArithmeticGeometry §3.5 as cases along quasi-compact morphisms; the old line giving quasi-projective descent to StableReduction Layer 2 and ModularCurves 0E is gone. Each of the three was read on main and states what the sentence says. AlgebraicModuliForArithmeticGeometry §3.5 itself still says "this general-base descent is proved here"; that sentence is in another roadmap and is for a revision of it, not of this pull request.
- C01 (§1.27 over a field only), repaired: §1.27 is now stated for a scheme `S`, `G` flat and locally of finite presentation, `L` relatively ample, with the field case as "In particular, over a field".
- C02 (description silent on this revision), repaired: the description's paragraph "SchemeAndStackFoundations gains, at the end of its Layer 1, §1.26 … and §1.27 …" states the additions, the scope change and the references.
- C03 (order against #5133), repaired: the description gives `SchemeAndStackFoundations`: this pull request → #4787 → #5133 → #4172.
- N01 (code font for undeclared names), repaired: *contractedProduct_baseChange*, *contractedProduct_trivial*, *sheaf_stack* and *qcoh_fpqc_descent* are in italics in §1.27.
- N02 (declarations missing from the supplier contracts), repaired: the paragraph "for §§1.26–1.27, …" of `## Exact supplier contracts` lists each with its file.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.26 against SGA1 VIII Prop. 7.8 | hypotheses and conclusion clause by clause (SGA1 line 6972) | source: `g` fpqc quasi-compact, `L′` ample relative to `S′` with transitive datum, `L` ample over `S`; README: same, quasi-compactness from `IsRelativelyAmple` | agrees | none |
| §1.26 Check 1, `p` an isomorphism | `S′ ×_S X′ ≅ X′` | act is forced to be `pr₂`; module datum `ψ∘ψ = ψ` gives `ψ = id`; `X = X′`, `L = L′` | true | none |
| §1.26 Check 2, affine `X′` | `isRelativelyAmple_of_isAffineHom`; `exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact` | library: only `[IsAffineHom f]`; affine descent needs surjective flat quasi-compact `p`, as §1.26 has | consistent | none |
| §1.26 Check 3, conic over `ℝ` | `x²+y²+z²=0`, module of degree 1 | `O_{ℙ²}(1)` restricts to degree 2 = `O(2)` on `ℙ¹_ℂ`; degree 1 gives `h⁰ ≥ 1+1 = 2`, a zero of degree 1, a real point; `C(ℝ) = ∅` | true | none |
| §1.27 linearization cocycle | points `(g,h,x)` | left: `L_{ghx} → L_x`; right: `L_{g(hx)} → L_{hx} → L_x`; at `(e,e,x)`: `φ_e² = φ_e`, so `φ_e = id` | consistent | none |
| §1.27 over general `S`, route | affine open `U`, cover `U′` | fppf members are open maps (`UniversallyOpen.of_flat` needs flat and locally finitely presented); finitely many affines cover quasi-compact `U`; disjoint union affine, flat, finitely presented | holds | none |
| §1.27, gluing over `S` | `OpenCover.exists_hom_mem_nonempty_representableBy` | library: Zariski sheaf on schemes over `S`, represented over each member of an open cover, is represented; README uses exactly this for the affine opens | holds | none |
| §1.27, relative ampleness local on base | `isRelativelyAmple_iff_of_iSup_eq_top` | library: iff over opens `U i` with supremum `⊤`; README: `L_{P,U}` relatively ample over each affine `U` | holds | none |
| §1.27, flat and finite presentation | `Flat.descendsAlong_…_quasicompact`; Mathlib instance for `LocallyOfFinitePresentation` | both descend along surjective flat quasi-compact; `U′ → U` is such; quasi-compact and quasi-separated from `IsRelativelyAmple.quasiCompact`, `.quasiSeparated` | holds | none |
| §1.27 field case | `k` field, `G₀`, `X₀` finite type, `R` a `k`-algebra | finite type over a field: flat, Noetherian so quasi-separated, finitely presented; base change keeps both; `isRelativelyAmple_iff_isAmple` needs `[IsAffine S]`, `Spec R` affine | holds | none |
| §1.27 Check, trivial torsor | `P = G` | `[g,x] ↦ g⁻¹x`: `Y = X`, `L_P = L` | true | none |
| §1.27 Check, `ℤ/2` over `ℚ` | `P = Spec ℚ(i)`, `X = G` | `(hp,hg) ↦ (hg)⁻¹hp = g⁻¹p`, invariant; `#Y(ℚ) = 0`, `#X(ℚ) = 2` | true | none |
| §1.27 Check, `GLₙ` on lines of `Rⁿ` | `g·ψ = ψ∘g⁻¹` | `(ψ∘g⁻¹, gv) ↦ ψ(v)`, invariant; agrees with §1.15's `g·φ := φ∘g⁻¹`; lines of `E` = `relativeProj (Sym E^∨)` | true | none |
| scope sentence (former R01) | the three named roadmaps on main | AlgebraicModuli… §3.5: fppf cover, proper finitely presented, comparisons; StableReduction §2.8: étale; ModularCurves 0E: projective relative curves; each fpqc-quasi-compact case lies in §1.26 | true | none |
| consumer line | QuasicoherentSheavesOnPrestacks §8.4 and its contract for §1.27 at this head | consumer: field, affine `G` of finite type, quasi-projective `X`, torsor over `Spec R`; §1.27's field case: `G₀` finite type, covers it | matches | none |

- Source locators checked against the text: 1 (SGA1, Exposé VIII, Proposition 7.8, printed p. 174, PDF page 190, offset 16 as the reference entry says). The 15 targets of the seeded sample lie in untouched text the change neither cites nor affects.
- Library declarations opened at the pins: 15 in Tau Ceti (`Descent/Ample.lean`, `Descent/Fpqc.lean`, `LineBundle/RelativelyAmple.lean`, `LineBundle/Ample.lean`, `Sites/Big/Representability.lean`, `GroupScheme/ContractedProduct.lean`, `CategoryTheory/Sites/NonabelianCohomology/ContractedProduct.lean`, `Morphisms/Flat/Descent.lean`) and 3 in Mathlib (`Morphisms/UniversallyOpen.lean`, `Morphisms/LocalFlatDescent.lean`); every name and file in the new contract paragraph exists as cited.
- Cross-roadmap citations resolved: 4 (StableReduction §2.8, ModularCurves 0E through its numbering table, AlgebraicModuliForArithmeticGeometry §3.5 on main; QuasicoherentSheavesOnPrestacks §8.4 at this head). Internal references resolved: Conventions 3 and 5, §§0.3, 1.1, 1.13, 1.15, 1.16, 3.3.
- Record: no layer or item removed, renumbered or retitled; the 4 deleted lines are the reworded scope and contract sentences.
- Changes outside the folder: none beyond the pull request's own QuasicoherentSheavesOnPrestacks and ReductiveGroups.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 153 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0 with 66 warnings, all `declaration uses sorry`. The change touches no Lean file, so no signature comparison or padding probe applies; §§1.26–1.27 are not headline theorems.
- Downstream use: QuasicoherentSheavesOnPrestacks §8.4's fibre of `[X/G] → BG`, 5 clauses: field and group → §1.27's field case; linearized ample `L` → §1.27; torsor over `Spec R` → §1.15; `P ×^G X` → §1.16; flat quasi-projective scheme with ample twisted module → §1.27 through §1.26.

Overlap check: read ModularCurves, FunctorOfPoints and PurityForFlatCohomology (main) and StackPointsAndResidualGerbes and PurityForFlatCohomology (open), and searched every open head and main by object. Ample-sheaf descent: §1.26 owns the general statement; StableReduction §2.8, ModularCurves 0E and AlgebraicModuliForArithmeticGeometry §3.5 state special cases, as the scope now records. Twists of schemes with a linearized relatively ample module by torsors: this roadmap alone. Nothing else shared.

Source independence: changed passages only; 6 passages compared with 1 source and 3 Tau Ceti docstrings (§1.26's statement against SGA1 VIII 7.8, its local-step sentence, §1.27's statement, route and affine-case sentence, the contract paragraph), none shared beyond forced lists of hypotheses; largest share of the added locators SGA1, 1 of 1; contents not compared, since no layer is added, removed or reordered.

Research link: §1.26 is Grothendieck–Raynaud's effective descent theorem (SGA1, 1971, Exposé VIII, 7.8); §1.27 is the input QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of quotient stacks `[X/G]` in characteristic zero. Rests on README §§1.26–1.27, its consumer line and the SGA1 text.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
