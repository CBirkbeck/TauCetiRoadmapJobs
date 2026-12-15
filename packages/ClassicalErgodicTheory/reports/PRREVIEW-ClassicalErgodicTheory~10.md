# Review of ClassicalErgodicTheory (pull request #6303 at 98088af)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 547 changed lines since `c5d46a6`. I checked the ten new sections (§§0.9–0.11, 2.5a, 2.5b, 3.4a, 5.7, 8.7–8.9), the amended passages of the Conventions and of §§0.1, 8.1 and 8.4, the six new source locators against the texts, every library declaration and supplier section the new text cites, and every Check by computation. The previous review's finding is repaired: a rank-one factor of §0.11 is now faithful or a Kronecker factor, which agrees with Spatzier–Vinhage's Definition 1.3 apart from the stated exemption. No finding remains. There is one small correction, not blocking, and nothing for a human to decide beyond the two bullets at the end.

## C01 — §§2.5a, 2.5b and 8.7–8.9 still name no source for the notions they take from the literature

A reader cannot check these definitions against the papers they serve. The repair gave locators to §§0.9 and 0.11, but §2.5b uses "upper Banach density" and "multiplicatively large sets" as known terms without saying where they are defined, and §§8.7–8.9 fix a convention for the integral of a potential with value `-∞` and for `⊤ + ⊥` without naming a text that uses it. The statements themselves were checked by computation and hold.

Where a notion is taken from a text, a locator at its first use would settle it. Where a section is this roadmap's own formulation, one clause saying so would do the same.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §0.11 rank-one factor (repaired) | point with trivial `ℤ`-action; identity of `𝕋²` with `χ t = (t, √2 t)`; circle factor `χ t = t` | point: not faithful, not a torus with `d ≥ 1` ⇒ excluded; identity: `ker χ = 0` ⇒ rank-one, not Kronecker; circle: `ker χ = ℤ`, surjective ⇒ Kronecker | agrees with source up to the stated exemption |
| §0.11 item 2 | `χ` bijective, `B = ρ A` σ-compact, `B ⧸ K ≅ ℝ` or `ℤ` | open mapping onto compact Hausdorff (Baire) `Y` ⇒ homeomorphism ⇒ `B` compact; `B ⧸ K` noncompact | holds; "non-Kronecker rank-one = faithful" follows |
| §0.11 item 1 | `H = range χ` not dense | `H + U` lies in an ε-neighbourhood of `H̄`; `H̄` proper closed subgroup of a connected torus has volume 0, its Haar measure is invariant | four conditions equivalent |
| §0.11 Check 1 | `ρ' (0,1) = c ≠ 0` | `π((0,1) + (x,y)) = x` must equal `x + c α` ⇒ `c α ∈ ℤ`, impossible | holds |
| §0.9 Check 1 | null Cantor set `C` in the conull set where `g ∘ f = id` | `2^𝔠` subsets of `C`, all null-measurable, pull back injectively to Borel sets; a standard Borel σ-algebra has at most `𝔠` | holds |
| §0.9 item 3 | `μ.completion ≅` Lebesgue; standard Borel model | positive-measure set halves in `[0,1]`, half is a.e. a measurable subset; pinned `NoAtoms` is `∀ s, ¬IsAtom s` | both directions hold |
| §0.9 item 4, Check 3 | `(1/2)λ|[0,1] + (1/2)δ₂` | `x ↦ x/2` gives `λ|[0,1/2]`; `c = 1/2`, `a₀ = 1/2`, `c + ∑ a = 1` | holds |
| §0.9 item 5 | measure-preserving measurable `f` | preimage of `B ∪ N`, `N ⊆` null `N'`: `f⁻¹B ∪` subset of null `f⁻¹N'` | holds |
| §0.10 Checks 1–2 | `x + 2t`, `y + t`; `h x = x³` | `t = 1/2`: `h x = h x + 1/2`; `h(2x) = 8x³`; `2h'(0) = 8h'(0)` or `h'(0)/8` ⇒ `h'(0) = 0` | hold |
| §0.10 Check 3 | swap on `ℝ²` | `h(2x, y/2) = (y/2, 2x)` = second generator at `(y, x)`; horizontals ↔ verticals | holds |
| §0.10 Check 4, item 6 | `x|x|^θ`, `x³`; compact `{x_n, y_n, x}` | `f' = (1+θ)|x|^θ`; `(1+θ)|h|^θ ≤ C|h|^θ'` fails; `6n + 3` at distance 1; local Hölder ⇔ Hölder on compacta via convergent pairs | hold |
| §0.10 item 4 | automorphism of `ℝ^k × ℤ^ℓ` | identity component preserved: `(v,0) ↦ (Lv,0)`, `(0,n) ↦ (Bn, Cn)`; bijective iff `L`, `C` invertible | holds |
| §2.5a formulas | `s + {0..n}`; `d = 2`, `s = (1,0)`; `Φ_n` | `2(n+1) − 2(n+1−s) = 2s`; `2((2n+1)² − 2n(2n+1)) = 2(2n+1)`; `∏(n+1−a_i)/(n+1)^n → 1` | hold |
| §2.5a invariance | `s • A`, `(s * ·)⁻¹' A` | `s(A ∩ F) = sA ∩ sF`; `s⁻¹A ∩ F ≅ A ∩ sF`; each within `#(sF ∆ F)` of `#(A ∩ F)` | holds |
| §2.5a Checks | parity in `[-n,n]²`; `ℕ+`; `I_n` | `E² + O² = (n+1)² + n² = 2n² + 2n + 1` for both parities of `n`; odd part of `E_n ⊆ E_n \ 2E_n`; `2(n+1) − 2⌊(n+1)/2⌋ ≈ n+1` | hold |
| §2.5a comparison with `ArithmeticFamily` | heights `n`, `‖v‖` | `ratio S T X = count(S ∩ T) X / count T X`, inclusive; step function in `X`, limsup over reals = limsup over `n` | holds |
| §2.5b window formula, Check 2 | `A = ⋃ {k³..k³+k}` | `∑_{j<N} #(A ∩ (F+j)) ≤ #F · (M_N + 1)`; `(k+1)³ > k³ + k`; count up to `n` is `≲ n^(2/3)/2` | `d* = 1`, density 0 |
| §3.4a | least period `n ∣ p`; swap, `N = 3` | `S_p φ = (p/n) S_n φ`, orbit weight `n exp((p/n) S_n φ)`; `(2δ_a + δ_b)/3 ↦ (2δ_b + δ_a)/3`; pinned `empiricalMeasure f x n` averages `n + 1` points | holds |
| §5.7 and the §8.4 addition | forbid `01`, `11`; `A 0 0 = A 1 0 = true` | `x_n = 0` for `n ≥ 1`: `X = {0^∞, 10^∞}`, `σ '' X = {0^∞}`; no `i` with `A i 1`; pinned `Subshift` asks `MapsTo (shift g)` only | holds |
| §5.7 largest shift space, left extension | `⋂ σ^[n] '' X`; prefixes of `x` | nested compacta, `σ(⋂) = ⋂`; a letter recurring among the left extensions gives `a·x ∈ X̄ = X` | hold |
| §8.7 integral | `φ = -∞` on `B`; `φ = -1/x`; `φ x = ⊤` | `0 − ∞·ν(B)`; `∫⁻ 1/x = ∞` ⇒ `-∞`; `(M − ⊤).toENNReal = 0` so the right side is `∫ min φ M` | holds |
| §8.8 item 3 | `φ ≡ -∞`; no invariant probability; `ψ` bounded | `(⨆h) + ⊥ = ⊥ = P`; empty supremum `⊥`; `∫(ψ∘T − ψ) = 0` | holds |
| §8.8 item 2 | `h_ν = ⊤`, `∫ φ dν > -∞` | a bound `C` on free energies gives `∫⁻ h_(ν_x) ≤ C − ∫ φ dν < ∞` | holds |
| §8.8–8.9 Checks | identity on `[0,1]`, `φ = x` off 1, `φ 1 = 0`; `{a, b}`, `φ b = -∞` | `P = ⨆ φ = 1`, `∫ φ dν < 1`; `P = 0`, only `δ_a` | hold |
| §8.9 items 1, 3 | continuous `φ`; `⨆h < ⊤`, `P > ⊥` | `∫ φ` finite ⇒ definedness automatic, §8.1 has the same equality; `P` real, `f ≤ P`, `∫ f = P` ⇒ `f = P` a.e. | hold |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.8 | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes (main) | yes: `measureEntropy` valued in `[0, ∞]` | coerced to `EReal` |
| §8.8 item 2 and Check 1 | ArithmeticDynamics §2.7 | yes (this head; §2.7 itself unchanged) | yes: `h_μ(T) = ∫⁻ h_(μ_x)(T) dμ(x)` with `+∞` allowed; `h_μ ≤ coverEntropy T univ` on nonempty compact metric `X` | |
| §8.9 | ArithmeticDynamics §2.7 | yes | yes: Goodwyn's inequality and ergodic components | |
| §8.1 (pointer sentence) | ArithmeticDynamics §2.7 | yes | yes | surrounding text untouched |
| §2.5a (comparison) | ArithmeticStatisticsPartI §0.1 | yes (main) | yes: relative densities with inclusive cutoff | realised by the pinned `ArithmeticFamily` declarations |
| §5.7 (comparison) | DimerModelsAndLozengeTilings §4.4 | yes (main) | yes: closed invariant sets of `I → S` | a comparison, not a need; that roadmap names this one in its Scope only, so no cycle |
| Layer 8 Dependencies | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes | yes | |

- **Previous review's remarks.** R01 (rank-one factors need not be faithful): repaired, "A *rank-one factor* is such a `π` that is faithful or a Kronecker factor", with the third Check and item 2 rewritten to match. C01 (no sources): partly repaired, locators added in §§0.9 and 0.11; the rest is C01 above. C02 (deprecated `measurable_subtype_coe`): repaired, three occurrences replaced. N01 (twelve undeclared names in code font): repaired, none of the twelve remains in the README.
- **Source locators checked against the text: 6.** SpatzierVinhage2019 Definition 1.3, p. 3 (lines 91–98: locally free, faithful action; Kronecker = torus, translations, transitive) and Theorem 1.9, p. 5 (lines 214–218), arXiv v5; Sarig2023 Definition A.2, p. 134 (line 6519), Theorem A.2, p. 136 (line 6620), the atomic case, p. 139 (lines 6703–6721), Definition A.5, p. 139 (line 6722). Printed page numbers read from the running heads.
- **Library declarations opened at the pins: 24.** Mathlib: `Subshift` (field `mapsTo`), `shift`, `MulSubshift.ofForbidden`, `LanguageOn`, `empiricalMeasure`, `NoAtoms`, `NullSingletonClass`, `Flow.IsSemiconjugacy`, `Flow.IsFactorOf`, `Flow.restrict`, `Flow.toAddAction`, `Flow.fromIter`, `MonoidHom.isOpenMap_of_sigmaCompact`, `MulAction.IsTopologicallyTransitive`, `EReal.add_bot`, `EReal.toENNReal`, `Subadditive.tendsto_lim`. Tau Ceti: `Mod0MeasureIso`, `exists_mpModNull_equiv_unitInterval`, `CkHolderLocSpace`, `Flow.minimalPeriod`, `Homeomorph.conjFlow`, `amenable_iff_exists_seq`, `ArithmeticFamily.upperDensity`/`lowerDensity`/`HasDensity`/`ofNat`, `wordsOf`, `instIsManifoldPi`.
- **Elaboration.** `lake env lean` on `Suggested.lean`: 39 `sorry` warnings, no other warning, no error. The only change to the file is inside the proof of `naturalExtensionEquiv`; no statement changed, so the elaborated signatures were not compared again.
- **Automatic checks.** All passed. Dependency check: `depcheck: 27 roadmaps, 118 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the folders the pull request owns.
- **Record.** No layer or item of the README at the merge base is removed or retitled; ten headings are added, none removed; no Lean declaration is added, removed or restated.
- **Pull request text.** The title and description match the head for this folder: the ten sections, the §8.4 item, the Convention on potentials, the Spatzier–Vinhage reference, the `Suggested.lean` proof change and the departure of §0.11 from Definition 1.3 are all stated.
- **Seeded sample.** §§2.5a, 3.4a, 5.7 and 8.9 and the pointer sentences of §§0.1 and 8.1 lie in the change and are in the table; §§0.6, 4.6, 4.9, 6.3, 7.1, 7.4, 8.3, 8.5 and 8.6 are untouched and unaffected.
- Downstream use: FactorRigidity's measured actions on standard probability spaces, 4 clauses: probability on a measurable space → §0.9; standard Borel model → Mathlib `StandardBorelSpace`; isomorphism modulo null sets → Tau Ceti `Mod0MeasureIso`; completion → Mathlib `Measure.completion`.
- Overlap check: read HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards, DimerModelsAndLozengeTilings; nothing shared. The first consumes this roadmap's pressure and equilibrium states and defines none of the new objects; the third owns subshifts over general index sets, which §5.7 compares with and does not restate. The one other open pull request that changes this folder merges cleanly with this one.
- Source independence: changed passages only: 6 passages compared with 2 sources (§0.9 and its items 1, 3, 4 with Sarig2023 lines 6519–6521, 6620–6621, 6703–6728; §0.11 and its item 2 with SpatzierVinhage2019 lines 91–98, 214–218), none shared beyond standard terms ("locally free", "compact extension of ℝ or ℤ", "Lebesgue space"); largest share Sarig2023; the diff adds, removes and reorders no layer, so the contents were not compared again.
- Research link: §0.11 states the rank-one and Kronecker factors in which Spatzier–Vinhage (2019) phrase their classification of totally Cartan actions (Theorem 1.9); §0.9 is the setting of FactorRigidity's measured actions; Layers 7–8 carry the variational principle and uniqueness of equilibrium states. Rests on the README and on SpatzierVinhage2019.

## Not verifiable

- The literature behind "upper Banach density" and "multiplicatively large sets" (§2.5b) and behind the conventions of §§8.7–8.9 is not named in the README, so no text could be opened; the statements were checked by computation.
- The published (journal) numbering of Spatzier–Vinhage was not compared with arXiv version 5; the README cites the arXiv version by its own numbering.

## Source issues

- **Gap** in SpatzierVinhage2019 at Definition 1.3, p. 3 (arXiv version 5): the source says every rank-one factor has a faithful action and then counts transitive torus translations as Kronecker rank-one factors; it should exempt Kronecker factors from faithfulness, since a noncompact group cannot act faithfully and transitively by translations on a torus; affects nothing.

## For the human reviewers

- **Scope.** Sarig2023, Hochman2012 and Creutz, the lecture notes with the largest share of the README's locators, are unpublished notes on their authors' pages; §§2.5a, 2.5b, 3.4a, 5.7 and 8.7–8.9 cite no source.
- **Licence.** SpatzierVinhage2019 was read from the arXiv text (version 5) held in the sources cache; the README cites that version, not the journal one.
