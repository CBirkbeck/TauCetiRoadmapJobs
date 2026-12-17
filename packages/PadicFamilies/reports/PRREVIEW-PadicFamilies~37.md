# Review of PadicFamilies (pull request #6704 at 907b156)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `2eed295`. The change adds §1.7a, extends the ownership sentence, adds a paragraph to the supplier contracts for the declarations §1.7a uses, and removes the former anchor line before the §4.0 heading. §1.7a was read against Hida (1986) at its three locators and its identities and four Checks were recomputed; the new contract paragraph was checked against the pinned Mathlib and Tau Ceti; both hold. Accepted, with no finding, no small correction and no format note. The one earlier finding, the second owner of this module in `LengthBoundsInPadicFamilies`, is deferred to a change outside this folder and still stands; nothing is left for the human reviewers.

## Deferred findings

- D01 — stands

## Verified sound

Previous findings (the review at `8118a5d`):

- R01 — not repaired: deferred (D01)
- C01 — repaired. The description now reads "PadicFamilies §1.7a covers any commutative algebra finite and free over a discrete valuation ring", which is the section's hypothesis (README line 1145).
- N01 — repaired. `### From Mathlib and Tau Ceti` now has the paragraph "For §1.7a, Mathlib's `Module.length` and `Module.annihilator` give the length (possibly infinite) and the annihilator of a module. Tau Ceti's `Subalgebra.supportedIdeal` …" (README line 2988), naming all three Tau Ceti declarations with their modules.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.7a, `ξa ↦ (ξa, 0)` induces `ξA/𝔠_ξ ≅ C(A; ξ)` | general; `ξ = 0`, `ξ = 1` | kernel `ξA ∩ A = 𝔠_ξ`; onto since `(ξa, (1−ξ)b) = (ξ(a−b), 0) + diag(b)`; `ξ = 0, 1`: both sides `0` | holds | none |
| §1.7a, kernel of `A → Ψ_ξ(A)` is `𝔠_ξ ⊕ 𝔠_{1−ξ}`; annihilator of `C` is the conductor | `A = {(a,b): a ≡ b mod ϖⁿ}`, `ξ = (1,0)` | `{a: ξa ∈ A} = ϖⁿO × ϖⁿO`; conductor `{a: a(1,0), a(0,1) ∈ A}` the same; `Ψ = O/ϖⁿ` | holds; agrees with Hida's remark before (3.12) | none |
| §1.7a, finite length | glued algebra, `n = 0` and `n ≥ 1` | `ϖⁿξ = (ϖⁿ, 0) ∈ A` kills `Ψ`; length `n`; `n = 0`: `A = O²`, length `0` | holds | none |
| §1.7a, `Ann_A(𝔠_ξ) = 𝔠_{1−ξ}` and the raw form of §1.7 | glued algebra; `A = O/ϖ` (not free) | `Ann(ϖⁿO × 0) = 0 × ϖⁿO`; `A[𝔠_ξ] + A[𝔠_{1−ξ}] = 𝔠_{1−ξ} + 𝔠_ξ`; `O/ϖ`: `A[1/ϖ] = 0`, `Ann(A) = 0 ≠ A` | holds; freeness needed and assumed | none |
| §1.7a, split case | `A = O·1 ⊆ O²` (not separating); separating `A` | non-separating: `A[1/ϖ] = K ≠ K²`; separating: `K`-span is `K^𝒳`, `ξ_𝒴A[1/ϖ]` = functions supported on `𝒴` | hypothesis needed and stated | none |
| §1.7a Check 1 (one point) | `𝒴 = {x}` | `𝔠_{1−ξ}` = functions vanishing at `x` = `ker λ_x`; `𝔠_ξ = Ann(ker λ_x) = I_{λ_x}` | equals `Ψ_{λ_x}(A)` of §1.7 | none |
| §1.7a Checks 2 and 3 | `n ≥ 0`; `A = O × O` | `𝔠_ξ = ϖⁿO × 0`, `ξA = O × 0`, `Ψ ≅ O/ϖⁿ`; `A = O²`: `𝔠_ξ = O × 0`, `Ψ = 0`, wrong index gives `0 × O` | hold | none |
| §1.7a Check 4 (`O[t]/(t² − ϖ^{2n})`) | odd residue characteristic; `O = ℤ₂`, `n = 1` | `a + bt ↦ (a + bϖⁿ, a − bϖⁿ)`, difference `2bϖⁿ`: image `u ≡ v mod ϖⁿ`, `Ψ ≅ O/ϖⁿ`; over `ℤ₂` image `u ≡ v mod 4`, `Ψ = ℤ/4` | holds; the odd-residue hypothesis is needed and stated | none |
| Contract paragraph: `𝔠_{ξ_𝒴}` is `supportedIdeal 𝒴` | definition at the pin | `supportedIdeal A s = {f : ∀ i ∉ s, f i = 0}`; `𝔠_{ξ_𝒴}` = functions vanishing on `𝒳 ∖ 𝒴` | equal | none |
| Contract paragraph: `relCongruenceSubmodule` | definition at the pin | `torsionBySet (supportedIdeal Zᶜ) ⊔ torsionBySet (supportedIdeal Z)`: killed by elements vanishing on `Z`, and by those vanishing off `Z` | as described | none |
| Contract paragraph: `eq_top_of_separatesPoints` | statement at the pin | `[Field K] [Finite ι]`, `S : Subalgebra K (ι → K)`, separating ⇒ `S = ⊤` | as described | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7a | §1.7 (this roadmap) | yes, line 1110 | yes: `Ψ_λ(M) = M/(M[𝔭_λ] + M[I_λ])`, `I_λ = Ann_A(𝔭_λ)`, `λ` surjective | no other roadmap is cited by §1.7a or by the new contract paragraph |
| ownership sentence (line 2968) | IntegralIwasawaTheory §9.0 | yes: "Rational ordinary towers and their specialization maps" | yes | unchanged clause |
| ownership sentence (line 2968) | ModularSymbolsPadicLFunctions §3.0 | yes, on `main`: "Critical eigensymbols and local analytic families" | yes | unchanged clause |

- Source locators checked against the text: 3, all in Hida (1986), printed pages read from the running heads. §0, p. 232: the module `C(f)` as the sum of the two projected images modulo the Hecke algebra (hida lines 59–62). (3.11a)–(3.11b), p. 254 (hida lines 899–909). The conductor remark before (3.12), p. 254 (hida lines 925–927).
- Seeded sample: none of the fifteen targets lies in a changed or affected passage; §1.7 and §1.10, which §1.7a names, were read for agreement with it (§1.10 cites Hida's (3.9), line 1263).
- Library declarations opened at the pins: 7. Mathlib `IsIdempotentElem` (`Algebra/Group/Idempotent.lean`), `Module.length` (`RingTheory/Length.lean`, valued in `ℕ∞`), `Module.annihilator` (`RingTheory/Ideal/Maps.lean`), `Submodule.torsionBySet` (`Algebra/Module/Torsion/Basic.lean`); Tau Ceti `Subalgebra.supportedIdeal`, `Subalgebra.eq_top_of_separatesPoints` (`Algebra/Algebra/Subalgebra/Pi.lean`), `Subalgebra.relCongruenceSubmodule` (`RingTheory/CongruenceModule/RelativeLength.lean`). The pin has the split-case quotient, not the decomposition by an idempotent, so §1.7a restates nothing the pin proves.
- Cross-roadmap citations resolved: 3 (IntegralIwasawaTheory §9.0, ModularSymbolsPadicLFunctions §3.0, §2.7a of this roadmap).
- The record: no layer or item of the README at `2eed295` is removed, retitled or renumbered; one unit is added. The removed line is the former anchor of the retitled §4.0 heading, not a section tag: a search of `main` and of every open roadmap pull request finds no link to it, the id 4.0 and its subject stay, and the description states the removal. `Suggested.lean` is unchanged.
- The pull request's text: the title's count (19 sections, twelve roadmaps) matches its list; the sentences on PadicFamilies (§1.7a, its generality, the contract paragraph, the anchor, the overlap with `LengthBoundsInPadicFamilies` "until that change merges") agree with the head.
- Dependency check: `depcheck: 40 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120) and nothing else.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations, and for the new object LengthBoundsInPadicFamilies; the congruence module along an idempotent is shared with LengthBoundsInPadicFamilies on `main`, owner PadicFamilies (D01, deferred); nothing else shared. #3027 and #5417 also change this folder; neither conflicts in it.

Source independence: 7 passages compared with 1 source (changed passages only): §1.7a's definition, conductor sentence, hypothesis paragraph, route and Checks, the ownership sentence and the contract paragraph, against Hida §0 p. 232 and §3 p. 254; none shared beyond standard terms; largest share Hida; contents not compared, since no layer is added, removed or reordered.

Research link: §1.7a is Hida's module of congruences of a decomposition of a Hecke algebra (Hida 1986, §0 and (3.11)), which measures congruences between eigensystems and underlies the Λ-adic congruence modules of §1.10 and the comparison with Iyengar–Khare–Manning in §1.7. Rests on the README's sources, with Hida read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
