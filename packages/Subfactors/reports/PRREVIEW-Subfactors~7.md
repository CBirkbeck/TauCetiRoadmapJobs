# Review of Subfactors (pull request #8629 at 506f2c7)
**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `f80640e`, and of the pull request's title and description: accepted, with no finding. The three repairs are correct: the product clause of 2.7 is now stated for bounded values and for scalar values of `T_i(1)`, both of which I recomputed; the consumer entry, the V11 sentence and the Hiai reference say what the consumer roadmap, VonNeumannAlgebras §§11.2 and 11.7 and section 2.7 show. There are three small corrections and no format notes, none blocking: one sentence of the description, and two carried points about text this pull request does not change. One licence question about an existing reference is still left for the human reviewers.

## C01 — The description says nothing outside the roadmap folders changes except the supplier additions, but the pull request also adds a fingerprint-change record

The Validation paragraph ends "nothing outside this folder changes except the supplier additions named above". The pull request also adds `goals/fingerprint-changes/Subfactors-af818cc3.toml`, which classifies the change to the V11 supplier contract of Subfactors as `strengthened`. A reader of the description does not learn that a tracked unit of Subfactors now requires more. Text that would be right: "… except the supplier additions named above and the fingerprint-change record `goals/fingerprint-changes/Subfactors-af818cc3.toml` (the V11 supplier contract of Subfactors, strengthened by the two inputs of §2.7)".

## C02 — Untouched text: README, 2.5: the operator-valued-weight bullets do not say that M and N are arbitrary von Neumann algebras

In 2.5 (the Haagerup bullet and the inverse-weight bullet, from line 360) neither names its setting, and the Conventions make `N ⊆ M` an inclusion of II₁ factors "unless a statement says otherwise". Section 2.7 applies both to arbitrary inclusions, MathematicalQuantumTheoryDictionary 4.5 applies them to type III factors, and 2.5's own Checks (`ℂ ⊂ M_n(ℂ)`, `D₂ ⊂ M₂(ℂ)`) need the general reading. Adding "for a unital inclusion `N ⊆ M` of arbitrary von Neumann algebras" to 2.5's opening sentence, in a separate pull request, would make it explicit.

## C03 — Untouched text: README, 6.2: a Burns locator attributes the tangle to the wrong definition

Line 1053 reads "the annular tangle `TJ_k^(r)` defined in Burns, Definition 2.2.9 (printed p. 34)". Definition 2.2.9 defines the closure `Φ′_k` and ends on printed page 33; the tangle is introduced in the sentence after it, on page 34. "Introduced after Burns, Definition 2.2.9 (printed p. 34)" would be right, in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `f80640e`) had no finding; its five small corrections are accounted for here.

- C01 (three list lines) — repaired: the References have the Hiai entry (line 1908), the Downstream consumers name MathematicalQuantumTheoryDictionary (line 1631), and the V11 bullet ends with the two inputs of 2.7 (line 1809).
- C02 (ownership sentence) — not repaired: deferred (D01).
- C03 (tensor product of extended positive elements) — repaired: "for `a ∈ (M₁)₊` and `b ∈ (M₂)₊` whose values are bounded … where `T₁(1)` and `T₂(1)` are scalars `c₁, c₂ ∈ (0, ∞]` it takes `1` to the scalar `c₁c₂`".
- C04 (setting of 2.5) — not repaired: text this pull request does not change; C02 above.
- C05 (Burns locator) — not repaired: text this pull request does not change; C03 above.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| 2.7 product clause, bounded values | `ℂ ⊂ M₂`, `ℂ ⊂ M₃`, `T_i = Tr`, `a = E₁₁`, `b = E₁₁ + E₂₂` | `Tr_(M₆)(a ⊗ b) = 2`; `T₁(a)T₂(b) = 1·2 = 2` | Pass |
| 2.7 scalar clause, finite | same, at `1` | `Tr_(M₆)(1) = 6`; `c₁c₂ = 2·3 = 6` | Pass |
| 2.7 scalar clause, infinite | `T₁ = Tr` on `B(ℓ²)`, `c₁ = ∞`; `T₂ = Tr` on `M₂`, `c₂ = 2` | `T₁ ⊗ T₂ = Tr` on `B(ℓ² ⊗ ℂ²)`, value `∞` at 1; `∞·2 = ∞` | Pass |
| Scalar clause, range `(0, ∞]` | faithful `T_i` | `T_i(1) = 0` would force `T_i = 0`; so `c_i > 0` and no `0·∞` arises | Pass |
| Scalar clause, general argument | `T₁(a_n) ↑ ∞·1`, `T₂(b_k) ↑ c₂·1` | for a vector `ζ`, `x ↦ ⟨(x ⊗ y_k)ζ, ζ⟩` is a nonzero normal functional on `N₁` for large k, so the supremum is `∞` | Pass |
| Unbounded, non-scalar values | `L∞[0,1] ⊂ L∞ ⊗̄ B(ℓ²)`, `T = id ⊗ Tr`, `a = f ⊗ 1` | `T(a) = ∞` on `{f > 0}`: neither bounded nor scalar, so the clause no longer asserts anything there | Pass |
| V11 sentence, Pedersen–Takesaki | `M₂`, `φ = Tr`, `ψ = Tr(k·)`, `k = diag(2/3, 1/3)` | `(Dψ : Dφ)_t = k^(it)`, a group; centralizer of `Tr` is `M₂ ∋ k` | Pass |
| V11 sentence, negative control | `φ = Tr(k·)`, `ψ = Tr(h·)`, `h = [[1/2,1/6],[1/6,1/2]]` | cocycle `h^(it)k^(−it)`; a group only if `h`, `k` commute; `hk − kh` has entry `1/6·(1/3 − 2/3) ≠ 0` | Pass |
| Consumer entry | MathematicalQuantumTheoryDictionary's citations | it cites Layer 1, §1.2, §2.4, §2.5, §2.7; the entry names Layer 1, 2.4, 2.5, 2.7 | Pass |
| Hiai reference entry | against 2.7's locators | Prop. 8.6, Thm 8.7 (p. 71), Thm 8.10, Lemma 8.14, Prop. 9.6 (p. 86) on both sides | Pass |

The rows for the untouched statements stand as in the previous review, of `f80640e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.7 | VonNeumannAlgebras §11.2 | yes, on main | yes: n.s.f. tensor weights, `σ_t^(φ⊗ψ)=σ_t^φ⊗σ_t^ψ`, `0·∞=0` | read again this round |
| 2.7 | VonNeumannAlgebras §11.3 | yes | yes: `(M⊗̄N)′=M′⊗̄N′` | |
| 2.7 | VonNeumannAlgebras §11.4 | yes | yes: extended positive cone, operator-valued weights, composition with weights, `dφ/dΨ` as a closed form on bounded vectors | |
| 2.7 | VonNeumannAlgebras §11.6 | yes | yes: balanced weight, cocycle, chain rule, spatial ratio theorem | |
| 2.7 | VonNeumannAlgebras §11.7 | yes | yes: `(Dφ_h:Dφ)_t=h^(it)`; Pedersen–Takesaki with the one-parameter-group clause and unique nonsingular h | read again this round |

Overlap check: read CategoricalOperatorAlgebras, FactorRigidity and TemperleyLiebOperatorAlgebras; nothing shared, as in the previous review (the change adds no object). The other open pull request that changes this folder merges cleanly with this one.

- Changed passages: 4 (the product clause of 2.7, the consumer entry, the V11 sentence, the Hiai reference); each is a line the rule on supplier additions allows, with no gap wording, HTML comment, record line or statement in a list line beyond what 2.7 uses.
- Cross-roadmap citations resolved: 5 of 5 on main (table above); the consumer entry checked against 9 citing lines of MathematicalQuantumTheoryDictionary at this head.
- Source locators: none new; the reference entry repeats the five Hiai locators read at the text in the previous review. Of the seeded sample only 2.7 falls in the change.
- Automatic checks: dependency check `depcheck: 159 roadmaps, 828 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 2c7145c1eba5 (CYCLE, UNRESOLVED and HELD block)`; `Suggested.lean` (unchanged) elaborates with exactly two `declaration uses sorry` warnings, lines 67 and 82. No change outside the pull request's four folders and its fingerprint record.
- Fingerprints: one unit changes, the V11 supplier contract, recorded `strengthened`; right, since the contract now assumes two more statements of VonNeumannAlgebras. `metadata.toml` has `core = true`.
- Pull request's text: the title names the new roadmap; the description's sentence on Subfactors (§2.7, the consumer entry, the V11 sentence, the reference) matches the head; C01 is the one sentence the head contradicts.
- Filed text: none found.

Source independence: changed passages only. 3 passages compared (the product clause, the V11 sentence, the reference entry) with VonNeumannAlgebras §§11.2 and 11.7 and with 2.7's own locators; they cite no new source passage and share no wording. Hiai has 5 of the 5 locators of the pull request's change; the diff adds no layer, so the arrangement was not compared.

Research link: Layer 2's index of expectations serves Jones's index theorem (Jones, Invent. Math. 72, 1983) and Pimsner–Popa's entropy (Ann. Sci. ÉNS 19, 1986). 2.7 supplies the index multiplicativity that MathematicalQuantumTheoryDictionary 4.5 uses for μ-indices of tensor products of conformal nets (Kawahigashi–Longo–Müger). Based on the README and that roadmap's README.

Scope: mainstream mathematics — subfactor theory: Pimsner–Popa, Ann. Sci. ÉNS (4) 19 (1986), read at Numdam; Jones, Invent. Math. 72 (1983), and Popa, Acta Math. 172 (1994), by DOI (paywalled). Added §2.7 rests on Haagerup's composite-weight theorem, J. Funct. Anal. 32 (1979) per Hiai's bibliography; its tensor laws are derived, unsourced.

## Not verifiable

- Kosaki's *Type III factors and index theory* (2.5's locators): the README links a copy on another author's page, which is not a legal place to read it. Not read.
- The published (EMS) numbering of Hiai's notes: only arXiv v1 was read, in the previous review.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder reported two files of WienerChaosAndMalliavinCalculus (an old line of its README changed); that folder is one of this pull request's own, with a review of its own, and is no change outside the folders of this review.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- Licence: the README's References link Kosaki's lecture notes at a page of another author (`pages.uoregon.edu/njp/lec-f.pdf`, the Kosaki entry). Whether that copy is a legal source is unsettled, so 2.5's Kosaki locators were not checked.
