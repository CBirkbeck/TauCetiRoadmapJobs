# Review of ArithmeticKTheoryPartII (pull request #5277 at 5a55bde)

**Verdict:** accepted

**Summary.** An incremental re-review of the 43 lines changed since `4321b8e`: the head merges `main`, which brings the generated `PROGRESS.md` and `STATUS.md` of the folder; `README.md` and `Suggested.lean` are unchanged. No finding remains, and the two deferred findings stand as recorded. There is one small correction (the pinned Tau Ceti proves the headline of §2.4, which the README does not name and `Suggested.lean` still states with `sorry`) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The pinned Tau Ceti proves the headline of §2.4, which the README does not name and `Suggested.lean` still states with `sorry`

The folder's `STATUS.md`, as this head has it, says that the CM-line headline of §2.4 is proved; the README's §2.4 names no library declaration, and `Suggested.lean` still declares `conjugateFractionalIdeal`, `IsSkewCMLine` and `exists_cm_lines_with_ideal_product` (lines 81, 91, 104), the last with `sorry`. An implementer reading the acceptance test would take a finished theorem for an open one.

At the pin, `TauCeti/NumberTheory/NumberField/Cyclotomic/SkewCMLine.lean` has `IsCyclotomicExtension.Rat.exists_isSkewCMLine_pair_mul_eq`: for `p ≠ 2`, level `p ^ (k + 1)`, a CM type Φ and `L ≠ 0`, it gives two skew CM lines of type Φ with `B₁ * B₂ = L * (conjugateFractionalIdeal K L)⁻¹`. That is the statement of line 104 with a = 1, n = k + 1, and Φ bundled as `TauCeti.CMType K` (whose one condition is the hypothesis `hΦ`). `TauCeti.NumberField.IsCMField.conjugateFractionalIdeal` (`CMField/FractionalIdeal.lean`) has the body of line 81, as a ring equivalence, and the structure `TauCeti.NumberField.IsCMField.IsSkewCMLine` (`CMField/SkewCMLine.lean`) has the three conditions of line 91 other than B ≠ 0 and δ ≠ 0, which it proves (`IsSkewCMLine.ne_zero`, `IsSkewCMLine.scalar_ne_zero`). The pin did not move between `4321b8e` and this head.

The statement of §2.4 stays as it is. After it, a line such as ``*In Tau Ceti:* `TauCeti.NumberField.IsCMField.conjugateFractionalIdeal`, `TauCeti.NumberField.IsCMField.IsSkewCMLine`, `IsCyclotomicExtension.Rat.exists_isSkewCMLine_pair_mul_eq`.`` would record it, and the three declarations would leave `Suggested.lean` (its module docstring then lists only the split-prime theorem for Layer 2, and the README's three backticked names of its own become prose or the library's names). The library's proof takes its Hermitian line at the ramified prime, so it does not pass through §2.3; the README's "One proof route" remains a true route and needs no change.

## N01 — SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests

This pull request and #4856 each add a unit numbered §SR.5.4 to SmoothRepresentationsOfLocalGroups: the second to merge renumbers its addition and its citations. This roadmap does not cite that section.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- N01 (§SR.5.4 added by this pull request and by #4856) — not repaired: both heads still add a unit of that number; written again as N01.
- R01 of the earlier report (§8.7 also stated by #5314) — not repaired: deferred (D01). #5314 is still open and its AlgebraicTopology §5.9 is still "Bocksteins of cross products and the Künneth Tor term".
- C01 of the earlier report (seven general sections) — not repaired: deferred (D02).

The previous report had no finding of its own; its small corrections C02, C03 and its note on locators were repaired at `4321b8e` and the text they concern is unchanged.

## Verified sound

| Statement | Instances | This roadmap's side | Source, supplier or computed side | Result |
|---|---|---|---|---|
| §2.4 `exists_cm_lines_with_ideal_product` (cited by the changed `STATUS.md` and `PROGRESS.md` as proved) | p=3, n=1, K=ℚ(√−3), L=(a); hypotheses side by side | needs B₁,B₂,δ₁,δ₂ and a≠0 with `B₁B₂=(a)L(bar L)⁻¹`; h=1, so B₁=O, B₂=(a/bar a) serve | library: η=ζ², δ=(ζ²−ζ⁻²)/3=1/√−3, (δ)=𝔡⁻¹, Im τ(δ)=−1/√3 or +1/√3; conclusion `B₁B₂=L(bar L)⁻¹`, a=1 | proved at the pin; C01 |
| `IsSkewCMLine` (line 91) against the library's structure | δ=0; δ=i in ℚ(i) | five conjuncts: B≠0, δ≠0, bar δ=−δ, (δ)B bar B=𝔡⁻¹, type | library: three fields; δ=0 gives 0≠𝔡⁻¹, B=0 likewise, so both nonvanishings follow; δ=i gives (1)≠(1/2) | same predicate |
| `conjugateFractionalIdeal` (line 81) | (2+i) in ℚ(i) | `ringEquivOfRingEquiv` along `ringOfIntegersComplexConj`: (2+i)↦(2−i) | library: the same expression as a `≃+*` | same map |

The rows for all other statements stand as in the previous review, of `4321b8e`: no statement of the README or of `Suggested.lean` changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 (the supplier of §2.4's route; no section changed) | ClassFieldTheory Layer 13 | yes, "norm theorems and class fields" (completed roadmap) | yes: class fields | unchanged |
| §2.3 | Chebotarev Layer 10 | yes | yes: Dirichlet-density Chebotarev | unchanged |

- The change: `git diff 4321b8e..5a55bde` on the folder touches `PROGRESS.md` (7 lines added) and `STATUS.md` (36 lines), both equal to `main`'s; `README.md` differs from `main` by the same 327 lines as before and `Suggested.lean` not at all.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `IsCyclotomicExtension.Rat.exists_isSkewCMLine_pair_mul_eq`, `IsCyclotomicExtension.Rat.exists_isSkewCMLine_one`, `IsPrimitiveRoot.isSkewCMLine_one` (`TauCeti/NumberTheory/NumberField/Cyclotomic/SkewCMLine.lean`); `TauCeti.NumberField.IsCMField.IsSkewCMLine` (`CMField/SkewCMLine.lean`); `TauCeti.NumberField.IsCMField.conjugateFractionalIdeal` (`CMField/FractionalIdeal.lean`); `TauCeti.CMType` (`NumberField/CMType/Basic.lean`). No declaration for the split-prime theorem of §2.3 was found, as `STATUS.md` says. The comparison with line 104 was made by reading; the library module's object file is not built on this host, so no Lean probe was run.
- Source locators: none added or changed; the seeded sample falls in no changed passage.
- Cross-roadmap citations: none added or changed; the citation search finds no unresolved citation or Lean name at this head.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 142 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticKTheoryPartII/Suggested.lean` gives four `sorry` warnings (lines 61, 104, 135, 158) and nothing else; 7 declarations, no binder lost.
- The pull request's text against this head: its paragraphs on this roadmap ("ArithmeticKTheoryPartII states its ten remaining declarations", "The Artin formula in ArithmeticKTheoryPartII is corrected") describe the README, which is unchanged; the merge of `main` adds nothing they should state. Against `main` the pull request changes only its 24 folders.
- Overlaps: #5417 changes this folder and merges cleanly with this head; no id cited here is dropped by an open pull request, and none this pull request drops is cited elsewhere.

Overlap check: read ArithmeticKTheory, KTheoryFiniteLocalFields, StableHomotopyKTheory (on main; the third list is empty); nothing shared with them. The Bockstein–Künneth theorem of §8.7 is shared with AlgebraicTopology §5.9 of #5314 (D01, on the record).

Source independence: changed passages only; the change adds no prose of the roadmap's own (two generated files), so 0 passages were compared; largest share FGV, 99 of 105 locators, as before; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the headline theorems are the main results of Feng–Galatius–Venkatesh, The Galois action on symplectic K-theory (2022), Theorems 7.8, 7.10 and 8.1, resting on Borel (1974), Mirzaii–van der Kallen (2002) and the Mazur–Wiles Bernoulli criterion cited from IntegralIwasawaTheory §12.7; from the README Summary and FGV §1.1.

## Not verifiable

- charney1987, Corollary 4.5 (§8.4): recorded as uncertified; untouched by this change.
- Quillen's letter to Milnor (1976), on which FGV §7.7 rests for the surjectivity of §7.10: not among the recorded sources and not read; untouched by this change.
- The prose of `PROGRESS.md` and `STATUS.md` beyond the §2.4 and §2.3 claims: generated on `main`, not this pull request's text, and not checked sentence by sentence.

## Source issues

- **Error** in FGV at Theorem 6.6(i), equation (6.3), p. 36: the source says the image of the translating line X under its arithmetic Artin map (2.11) is the class of the sum over Φ of w_(στ)⁻¹σw_τ; it should be the inverse class, since for ℚ(√−23), identity type and σ restricting to Frobenius at 𝔭 over 2, the conjugate of ℂ/O is ℂ/𝔭⁻¹; affects a stated result.
- **Error** in FGV at §7.3, the formula after (7.19), p. 42: the source says the cocycle α(σ,x) is the class of σ⊗x; it should be minus that class once (6.3) carries its inverse, by the source's own relation (7.17); affects the proof.
- **Gap** in FGV at Theorem 8.1 and its proof, p. 48: the source allows p = max n_j and says p ≥ n_i makes ch_(n_i) p-integral; it should require p > max n_j, since ch_p of a line bundle is c₁^p/p!; affects a stated result.

## For the human reviewers

- none
