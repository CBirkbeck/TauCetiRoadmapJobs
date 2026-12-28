# Review of LocalAnabelianGeometryPartIII (pull request #9705 at b8ef23d)
**Verdict:** accepted

**Summary.** Accepted: the previous blocking finding is repaired, and no new blocking finding was verified in the 63 changed lines. The rank-`N` valuation ring is now distinguished from the first valuation ring, and §7.2 supplies the preservation statement needed by §9.3. There is one small correction and no format notes. The source-access limitations and the earlier questions for human reviewers remain.

## C01 — Scope the zero-extension convention in §1.2 to its formulas

“Everywhere `D_{jn} = 0` for `j ∉ B`” in `TauCetiRoadmap/LocalAnabelianGeometryPartIII/README.md`, line 224, can be read as overriding the zero-index generator of §0.3. The conventions exclude `(0,0)` from `B`, whereas line 155 expressly retains `D_{(0,0),0} = α₀D_{(0,0)}`. For `k = 𝔽₃`, `M = 1`, `α₀ = 1`, this generator pairs with the constant class `1` to give `1`, not `0`. The formulas in §1.2 never use that index, so their values are unaffected. Say “In these formulas, undefined generators are zero,” or use `j ∉ B0` for a global convention.

## Questions for the author

- In §3.1, lines 387–390, which filtered automorphism witnesses the newly asserted failure of the converse? Restricting only some matrix coefficients does not by itself produce a filtered automorphism with the required failure. The cited Remark in [Abrashkin 2003, §4.1, p. 27] was unavailable; the implication used by §§4.3–4.4 is retained, so this is not a verified finding.

## Previous findings

- R01 — repaired: Conventions, lines 53–60, define both rings; §7.2, lines 804–814, targets `T = 𝔪`, derives `f⁻¹(O) ⊆ O`, and uses finite rank to obtain equality.
- C01 — repaired: §0.3, lines 154–155, uses `e_M(ω)` and `B0(ω)`, including `α₀D_{(0,0)}`.
- C02 — repaired in substance: §§1.2–1.3 make the missing leading term zero; C01 above clarifies the scope of that convention.
- C03 — repaired: §6.4, lines 723–731, defines `K^R_ū` and distinguishes its characteristic-`p` quotient from the characteristic-`0` tower quotient.
- N01 — repaired: §4.1 explicitly cites HigherLocalFieldRamification §§0.2 and 2.3; §9.3 explicitly cites §§6.4 and 8.1.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: the two valuation rings | `N=2`, `x=t₂⁻¹`; `N=1` | `v(x)=(0,−1)<0`, `v¹(x)=0`; in rank one both conditions are `v¹≥0` | Strict containment for `N≥2`; equality for `N=1` | R01 repaired |
| §0.3, the two sums for `e_M(ω)` | `j=(0,0)`; `j=(1/p,1)` | Both give `α₀D₀`; both give `τ⁻ᵖt⁻¹ΣᵣαᵣD⁽ʳ⁾_(1,p)` | Constant term restored; shifted term agrees | Previous C01 repaired |
| §1.2, leading term | `p=5`, `γ=(1/3,1)` | `m=0`, `1/3∉ℤ[1/5]`; leading term `0`; every commutator has first index in `ℤ[1/5]`, so sum `0` | `F_γ=0` | Previous C02 repaired |
| §1.2, scope of zero extension | `p=3`, `M=1`, `k=𝔽₃`, `j=0` | Global reading gives `D₀=0`; §0.3 gives `⟨D₀,1⟩=1` | No occurrence of this index in the §1.2 formulas | C01 |
| §1.3, leading term in the `Δ` basis | `p=5`, `γ=(1/3,1)` | Leading term `0`; `m=0`, hence `0≤n<m` has no solutions; `F_γ=0` | Agrees with §1.2 | Previous C02 repaired |
| §3.1, N1 implication | Identity on the first-residue Galois group | `α_(j′,j,0) mod p=δ(j′,j)`; for `F=id`, diagonal `1`, off-diagonal `0` | Implication and downstream use agree | Converse is no longer used |
| §3.1, asserted failure of converse | `F=id` | N1 holds and the identity lift exists: `1=1`, `0=0` | This instance proves no failure of converse | Question above |
| §6.4, `K^R_ū` and its parameters | `N=2`, `p=3`, `u₁=u+1` | `K^R_ū=K(τ₁^(1/3))`; extended `v_K(τ₁^(1/3))=(1/3,0)` | Agrees with the source construction | Previous C03 repaired |
| §6.4, quotient identification | `p=3`, `u=1`, `c₁*=1` | Left cutoff `3`; tower cutoff `v_𝒦≥1` equals `v_(K₁)≥3`; `pr_u(σ^(u−u₁)τ¹)=τ¹_(u₁)` | Source and target are distinct rings with matching quotients | Previous C03 repaired |
| §7.2, Fontaine map on the rank-`N` ring | `p=3`; first-valuation perturbation of `t₂⁻¹` | `γ(1+[ε]^(1/3)+[ε]^(2/3))=1+ζ₃+ζ₃²=0`; `v(t₂⁻¹+e)=(0,−1)` if `v¹(e)>0` | Kernel generator and closedness of the plus ring agree | R01 repaired |
| §7.2, `T` and the old test | `x=0,1,p,t₂,t₂⁻¹`, `N=2` | Membership in `T`: yes, no, yes, yes, no; `v¹(t₂⁻¹y)=v¹(p)/n>0` for `yⁿ=p` | Distinguishes the maximal ideal from the old first-valuation test | R01 repaired |
| §7.2, valuation-overring argument | Rank two, proper overrings | Convex subgroups of `ℚ²_lex`: `0`, `0×ℚ`, `ℚ²`; corresponding overring ranks `2`, `1`, `0` | A proper inclusion cannot preserve finite rank; `f⁻¹(O)=O` | R01 repaired |
| §9.3, use of §7.2 | `f_R=id`; `x=t₂⁻¹` | `W(f_R)=id`, hence `f=id` after quotient; `f_R(x)=x∉R(2)` | The identity respects the specified rank-two ring and gives the required uniqueness step | Dependency repaired |

Untouched adversarial rows stand as in the previous review of `d85e53f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LocalAnabelianGeometryPartII §7.3 | yes | yes | One-dimensional class-two ramification ideals; main, lines 881–909. |
| 1.2 | HigherLocalFieldRamification §§2.3–2.4 | yes | yes | Filtration and constants; this pull request, lines 426–516. |
| 3.1 | HigherLocalFieldRamification §2.4 | yes | yes | First-residue filtered quotient, lines 504–511. |
| 4.1 | HigherLocalFieldRamification §§0.2, 0.4, 2.2–2.4 | yes | yes | P-topology, morphisms, standardization and filtration; separable standardization remains available for `N=2`. |
| 7.2 | PerfectoidSpaces §§P1.16–P1.19 | yes | yes | Arbitrary rings of integral elements, primitive kernel and untilt; main, lines 3891–4125. |
| 7.2 | HigherLocalClassFieldTheoryFesenko §1.1 | yes | topology supplied; criterion derived here | Prose citation: explicit higher topology and finite-extension compatibility; completion extension is explicitly a target of §7.2. |
| 9.3 | HigherLocalFieldRamification §§1.3, 2.1, 2.4 | yes | yes | Characteristic-zero separable standardization survives the supplier repair; F-structure, fixed fields and functoriality supplied. |
| 9.3 | LocalAnabelianGeometryPartII §6.5 | yes | yes | Absolute one-dimensional theorem, including characteristic zero; main, lines 786–819. |

- Sources: changed passages compared with [Abrashkin 2004, §§1.4, 4.1–4.2, pp. 298, 315–316] and arXiv math/0503200v1, §§5.1, 5.4, 7.3; limits below.
- Libraries: opened `WittVector.fontaineTheta` and `surjective_fontaineTheta`, Mathlib/RingTheory/Perfectoid/FontaineTheta.lean, lines 169 and 199; completeness and Frobenius hypotheses agree with the cited supplier.
- Suppliers: eight citation rows resolved; the correction of HigherLocalFieldRamification §§1.3 and 2.2 retains precisely the `N=2` and characteristic-zero cases used here.
- Automatic checks: the targeted build and supplier-gap check passed at this head; the only reported failure is the multiline-code-span false positive below. No fingerprint entries are required for this new folder.
- Dependency output: `depcheck: 158 roadmaps, 1032 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 539f589b7ccd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `Suggested.lean` and a scratch copy with `#check @name` for all five declarations passed with only the existing `sorry` warning; no binder changed or disappeared. Untouched one-tactic checks stand from `d85e53f`.
- PR text agrees with this head, including the rank-`N` qualification in point 6; no changes outside its three named roadmap folders; `metadata.toml` has `core = true`. Filed text: none found.

Overlap check: read LocalAnabelianGeometryPartII and FieldOfNorms on main and in #6810, and HigherLocalClassFieldTheoryKato on main; ownership remains separated. Part II owns the one-dimensional anabelian theorem and class-two input; FieldOfNorms owns the classical field of norms; Kato owns higher reciprocity; this roadmap owns the higher-dimensional reconstruction. The changed Fontaine argument imports PerfectoidSpaces rather than rebuilding its general theory.

Source independence: changed passages only; five readable prose passages compared with two sources, no copied expression or reused material found. Abrashkin 2003 has the largest share, 41 of 91 dated Abrashkin citations before References; its text remains unavailable. No layer was added, removed or reordered, so the previous arrangement comparison stands.

Research link: Layers 0–4 are the theorem of Abrashkin (2003) with its input from Abrashkin (2004); Layers 5–9 are the field-of-norms functor and Theorems 2–6 of Abrashkin (2007), continuing Abrashkin (2000) and Mochizuki in dimension one; README Summary and the two papers read.

Scope: mainstream mathematics — headline targets are in V. Abrashkin, J. Algebraic Geom. 16 (2007), 671–730 (publisher DOI record), J. Théor. Nombres Bordeaux 16 (2004), 293–333 (Numdam copy), and Trudy Mat. Inst. Steklova 241 (2003), 8–42 (Math-Net record); none by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Abrashkin 2003], especially the changed Remark in §3.1: the sources-service lookup returned HTTP 429; the previous Math-Net access failure remains unresolved. Its wording and source assertion about the converse were not certified.
- Published [Abrashkin 2007], pp. 702, 708 and 718: AMS returned HTTP 403. The legal cached arXiv version supports the rank-`N` ring, corrected quotient construction and Fontaine map, but not the published-only wording or numbering.
- [Abrashkin 2004, §4.2, p. 316]: the extraction omits displayed formulas and corrupts the membership symbol in its zero-extension convention; rendering tools were unavailable. The changed example was checked directly from the README's index sets.

Automatic checks set aside as false positives: the scan for TeX syntax outside code spans flagged twelve occurrences in §§0.3 and 2.4, all inside code spans continuing over line breaks (lines 152–153 and 357–358).

## Source issues

- **Error** in ab2007 at §7.3, Lemma 7.4 of arXiv math/0503200v1, printed p. 32: the source says all field automorphisms induce automorphisms of the tilt; it should restrict to automorphisms preserving the valuation rings; affects a stated result.

## For the human reviewers

- §4.5's isomorphism form and uniqueness, inverse continuity in §8.2, the converse of Prop. 7.4(b), and uniqueness in §9.3 use author-supplied proof routes for statements from [Abrashkin 2007], rather than proofs located in a source.
- Not tested: [Abrashkin 2003], the most-cited source, remains unavailable for wording and arrangement. The previous comparison of §§5.1–5.5 and §§7.1–7.3 with [Abrashkin 2007, §§4, 7] stands; their order is forced by dependencies.
