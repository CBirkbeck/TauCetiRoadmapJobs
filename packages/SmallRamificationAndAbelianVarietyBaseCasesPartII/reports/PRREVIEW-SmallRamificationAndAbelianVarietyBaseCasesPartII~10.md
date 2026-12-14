# Review of SmallRamificationAndAbelianVarietyBaseCasesPartII (pull request #5289 at 97d1f97)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `59bc19d`, together with the pull request's title and description. The change replaces the declared contract against LocalFieldsRamification for the inertia of Frac W(F̄ₚ) by a citation of RamificationOfCompleteDiscretelyValuedFields §4a.3, which is on `main` and proves the isomorphism G(K′)≅I_K on the general perfect-residue domain, and it adds the kernel-field section §1.16 to the ownership paragraph; both are correct, and the title and description agree with this head. No finding. Accepted with two small corrections and one format note, none blocking; one bookkeeping fact is left for the human reviewers.

## C01 — One supplier gap inherited from `main` remains declared

`gap:fl-acris-truncation` (the route and needs line of §1.4, lines 178 and 188; the Layer 1 dependencies, line 270; the contract under "From TauCetiRoadmap.FiniteFlatGroupsAndIntegralPadicHodgeTheory", line 628) is on `main` already; this change does not introduce it and it does not block. Would state the killed-p `A_cris` realization in FiniteFlatGroupsAndIntegralPadicHodgeTheory as a new section at the end of Layer R07.3 (after §R07.3.22), with the locator Fontaine93 §3.1, and cite it; or state it in this roadmap if the identification with `U_S` on objects killed by p is special to §1.4.

## C02 — The equality K′ = Frac W(F̄ₚ) is a Check of §4a.3, not one of its targets

The new contract (line 662) says that for K=ℚₚ "the field K′ is Frac W(F̄ₚ)=W(F̄ₚ)[1/p], as that section’s agreement with Breve ℚₚ records". What §4a.3 proves is that K′ is complete, discretely valued, with e(K′/K)=1 and algebraically closed residue field, and that K′ is ReductiveGroupsPartII §RG2.0.4's `Breve E` as a completion; the Witt-vector description appears there only as the first Check of the agreement paragraph (and in §RG2.0.4 as a source citation). An implementer of §0.2, whose model lives over W(F̄_q), therefore finds the isomorphism K′≅Frac W(F̄_q) proved nowhere it is cited. It follows in a line from what §4a.3 does prove: the integer ring of K′ is p-adically complete with uniformizer p and perfect residue field F̄_q, so the universal property of Witt vectors (Tau Ceti `WittVector.adicLiftEquiv`, in `TauCeti.RingTheory.WittVector.AdicLift`) gives W(F̄_q)→O_K′, an isomorphism of complete discrete valuation rings with the same uniformizer and residue field. Would add that sentence to the contract, with the declaration, in place of "as that section’s agreement … records".

## N01 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by this pull request, by #4856 and by #3027

The second and third to merge renumber their addition and its citations. The description says so in its note on other open pull requests; this roadmap's README does not cite that section.

## Previous findings

The review of `59bc19d` had no finding (R01, …). Its small corrections and format note, one by one:

- C01 — partly repaired: `gap:completed-unramified-inertia` is gone; lines 83, 91 and 662 cite "RamificationOfCompleteDiscretelyValuedFields §4a.3". `gap:fl-acris-truncation` stands at line 628 (inherited, not blocking). Written again as C01.
- C02 — repaired: line 586 now ends "ArithmeticGaloisRepresentations §§1.1–1.3, 1.6, 1.9 and 2.2, and kernel fields of finite torsion representations to its §1.16".
- N01 — unchanged: the shared id stands with three adders. Written again as N01.

## Verified sound

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.2, needs line (line 83) | RamificationOfCompleteDiscretelyValuedFields §4a.3 | yes, on `main` (the folder at this head equals `main`'s) | yes | K complete, discrete valuation, perfect residue field; restriction is a topological isomorphism G(K′)≅I_K; both characteristics |
| Layer 0 Dependencies (line 91) | RamificationOfCompleteDiscretelyValuedFields §4a.3 | yes | yes | same section as the needs line of §0.2 |
| Scope and ownership (line 586) | RamificationOfCompleteDiscretelyValuedFields §4a.3 | yes | yes | that roadmap's own scope lists "completed maximal unramified comparison, §4a.3" |
| Scope and ownership (line 586) | ArithmeticGaloisRepresentations §1.16 | yes, "Kernel fields of finite torsion representations" | yes | cited already by §§1.5, 2.1, 2.4 and the contract |
| Supplier contract (line 662) | RamificationOfCompleteDiscretelyValuedFields §4a.3 | yes | yes for G(K′)≅I_K; the Witt description only as a Check | see C02 |

Adversarial pass (rows for the statements the diff touches):

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §0.2 through §4a.3: unramified at q≠7 | X=ℙ¹, m=2, q=2 | H²=ℚ₇(−1); ζ_(7ⁿ)∈W(F̄₂) (order prime to 2), so χ₇ trivial on G(K′); I_ℚ₂ acts trivially: both sides agree | holds | none |
| §0.2 through §4a.3 at q=7 | χ₇ mod 7 on K′=Frac W(F̄₇) | K′(ζ₇)/K′ Eisenstein of degree 6; image of I_ℚ₇ under χ₇ mod 7 has order 6: equal | holds; inertia not killed at 7 | none |
| §4a.3, hypotheses cover the use | K=ℚ_q, every prime q | complete, discrete valuation, residue field 𝔽_q perfect; e(K′/K)=1; residue field F̄_q | covered, also q=2,3 | none |
| §4a.3, finite versus completed field | L/ℚ_q unramified of degree n; ℚ₃(ζ₉) | L·K′=K′, G₀=1; e=6, #G₀=6, #G₁=#G₂=3 kept: Gal(L′/K′)=G₀(L/K) in both | iff "trivial on G(K′) ⇔ trivial on I_K" holds both ways | none |
| Contract: "compatible with restricting finite and rational representations" | ρ of G_ℚ_q on a finite module or ℚ₇-space | the isomorphism is restriction G(K′)→G_ℚ_q with image I: ρ restricted to G(K′) equals ρ restricted to I composed with it | holds | none |
| LocalFieldsRamification contract after the edit | Layer 2 use in Layer 1 | sentence now reads "it is not used for the arbitrary perfect residue fields of Layer 1"; no other use of Layer 2 over W(F̄) found (lines 362, 382, 444 cite Layer 3 over ℚ₇) | true | none |

The rows for untouched statements stand as in the previous review, of `59bc19d`.

- Changed passages: 4 lines changed and one contract replaced by a new subsection; 5 citations resolved (4 of RamificationOfCompleteDiscretelyValuedFields §4a.3, 1 of ArithmeticGaloisRepresentations §1.16), both roadmaps on `main` and earlier in the merge order; §4a.3 read in full with its agreement paragraph and Checks; ReductiveGroupsPartII §RG2.0.4 read.
- Library declarations opened: `WittVector.adicLiftEquiv` in `TauCeti/RingTheory/WittVector/AdicLift.lean` at the pin (for C02).
- Seeded sample: of the fifteen targets only §0.2 falls in the change, in its needs line; its statement and its locator (Fontaine93, §2.1, printed pp. 4–5) are untouched and stand as checked in the earlier reviews.
- Pull request text against this head: title count 55 = 35+2+4+6+4+1+2+1 as the bullets give, and 35 = 26+9 with the nine citations of statements on `main` counted (3+1+2+1+2); the table of declarations not closed has 17 tokens, as its lead says, with `fl-acris-truncation` for this roadmap and no row for the inertia contract; 24 README files and 6 `Suggested.lean` files changed, as stated; the sentence on this roadmap ("cites RamificationOfCompleteDiscretelyValuedFields §4a.3, in place of a contract against LocalFieldsRamification") and the table row "§§R07.3.20–R07.3.22, R07.6.11" agree with the README. No sentence about this folder is contradicted and no change of the folder is left unstated.
- Record kept: 0 layers, headings or Lean declarations removed or retitled against the merge base; one heading added ("From TauCetiRoadmap.RamificationOfCompleteDiscretelyValuedFields"). Nothing outside `TauCetiRoadmap/` changes.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration with `lake env lean`: two `declaration uses sorry` warnings (lines 62 and 76) and nothing else; no `set_option`, no sorry'd data; the Lean file is unchanged since `59bc19d`.
- Overlap check: read SmallRamificationAndAbelianVarietyBaseCases, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PadicHodgeTheory; the completed maximal unramified comparison is owned by RamificationOfCompleteDiscretelyValuedFields §4a.3 and cited here, the local Fontaine–Laffaille and refined-break statements by FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20–R07.3.22 and R07.6.11; nothing else shared. #5417 also changes this roadmap; the two heads merge cleanly.
- Source independence: changed passages only; 3 changed passages (a needs item, an ownership clause, the new contract paragraph) compared with 2 texts (Fontaine93; the supplier's §4a.3, a roadmap text), none shared; largest share Fontaine93, 32 of 37 source mentions; arrangement not compared, since no layer is added, removed or reordered.
- Research link: Layer 3 is Fontaine's 1993 vanishing of hⁱʲ for i≠j, i+j≤3 on smooth proper schemes over ℤ; Layer 4 is its K3 consequence, which Schröer (2023) uses to show that no Enriques surface exists over ℤ. Rests on the README and on Fontaine93, which was read.

## Not verifiable

- none: every changed passage was checked against its supplier at this head. The count "13 consumer roadmaps" of the description was not recounted; it does not concern this folder alone.

## Source issues

- none

## For the human reviewers

- **Declared gap bookkeeping.** The design plan for this roadmap still lists `gap:fl-weight-zero-unramified`, `gap:fl-rank-one-inertia`, `gap:fl-oriented-mod-p-splitting` and `gap:pm-remove-inverse-e`; at this head the README cites FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20, R07.3.21, R07.3.22 and R07.6.11 instead.
