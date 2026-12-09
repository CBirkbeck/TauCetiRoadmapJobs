# Review of SelmerIwasawaCohomologyPartII (pull request #4867 at 0274a6a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `a0d9a08`. It checked the rewritten auxiliary-place paragraph of §7.2, the two dependency lines and the new IntegralHeckeAndGaloisDeterminants contract against that roadmap's §3b.3 and its consumer row at this head, against Conventions, §5.1 and §7.3, and against ltxzz's conditions PI6, PI8 and PII8 (pp. 121, 136, 141). Both findings of the previous review are repaired and no finding remains: the folder is accepted. Two small corrections (the pull request's description still says this gap stays declared; the PI6 set at p₂ depends on p₁) and one format note do not block; one point of board bookkeeping is left for the human reviewers.

## C01 — The description still says that `gap:hecke-finite-support` stays declared, but this head closes it

A reader of the description expects a remaining contract on IntegralHeckeAndGaloisDeterminants in this README and finds none. Under "Gaps that stay declared" the description has the bullet "`SelmerIwasawaCohomologyPartII`: `gap:hecke-finite-support`. IntegralHeckeAndGaloisDeterminants §3b.3 compares congruence quotients only when the omitted places avoid a finite set", and counts "9 contracts stay declared". At this head the slug occurs nowhere in the README: the *Needs:* line of §7.2 (line 669), the Dependencies of Layer 7 (line 726) and the supplier contract (line 966) cite §3b.3 as an ordinary section, and the "What IntegralHeckeAndGaloisDeterminants must provide" paragraph is gone.

The text that would be right: drop the bullet, lower the count of contracts that stay declared by one and raise the count of closed declarations by one (together with whatever the same repairs changed in the other folders), and say in one clause that §7.2 now states the hypothesis under which §3b.3 gives PI8 and PII8 (every omitted place outside Σ⁺min lies over a chosen auxiliary prime).

## C02 — The contract speaks of "these finite sets" as if all were fixed before any prime is chosen, but the PI6 set at p₂ exists only after p₁

An implementer who fixes every finite set first and then chooses the detecting pair cannot form the set for PI6 at p₂. The contract (line 966) applies §3b.3 "to T_O^(Σ⁺I) of rank nα acting on Oλ[Sh°_nα] with φΠα,O for PI6" and then "chooses each auxiliary prime … outside these finite sets". At the p₂ edge the definite Shimura sets are those of the uniformization datum at p₁ and Σ⁺I = Σ⁺min ∪ Σ⁺p₁ (§7.3: "apply first reciprocity at p₂ with Σ⁺lr,I={p₁}"; ltxzz p. 141, the definite datum chosen after PII8 and used as V°_n in the second step; ltxzz line 6859, line 6879). So that module, its Hecke algebra and its finite set depend on p₁. The sets for PI8 and PII8 do not: both concern the one fixed Sh₁.

The statement stays true with the choices made in order. A clause would say so, for example: "p₂ is chosen after p₁, outside the finite set of the definite module attached to p₁ as well".

## N01 — The changed paragraph of §7.2 keeps two locators into a text extraction

"ltxzz line 6617; ltxzz line 6856" (line 665) name places in a file a reader does not have; the pages given beside them (pp. 136, 141) and the condition names already locate both. The new contract paragraph cites pages only, which is the right form. The rest of the README has about a hundred further lines with such locators in untouched text (Untouched text: README.md, throughout), for a separate pull request.

## Previous findings

- R01 (the choice of the detecting places was handed to the supplier, which handed it back): repaired. The contract now reads "It chooses each auxiliary prime by Chebotarev Layers 1–2 and 10 with every place of F⁺ above its rational prime outside these finite sets", which agrees with the supplier's consumer row ("The consumer supplies … the Chebotarev choice of the auxiliary places and Frobenius classes outside that finite set").
- R02 (a comparison at a prescribed omitted place, false without a hypothesis): repaired. The item is gone, and §7.2 states the hypothesis: the comparison is retained "when every place of A outside Σ⁺min lies over the rational prime of an auxiliary prime chosen by this target, as at the edges of §7.3: A=Σ⁺min at p and at p₁, and A=Σ⁺min∪Σ⁺p₁ at p₂".
- N01 (line-number locators): not repaired in the changed line, kept as N01.
- The question on "finite support of localized Hecke modules" and "distinction of residual systems by Frobenius": settled, the head no longer asks the supplier for either.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.2: PI8/PII8 retained when every place of A outside Σ⁺min lies over a chosen auxiliary prime | H=T_O^(Σ⁺min), M=⊕ᵢMⁱ, W = places off A∪Σ⁺p; auxiliary primes off V₀ | W⊇V₀, so J_{0,W}M=J₀M and M/J₁^(A∪Σ⁺p)M→M/J₁M bijective, each i | true | none |
| Same, hypothesis dropped (negative control) | A=B=ℤ_p, M=ℤ_p², T₁=diag(0,1), other T_v=0, φ=0 | V₀={1}; omit 2: J_WM=ℤ_p e₂=JM; omit 1: J_WM=0, M/JM=ℤ_p≠M | hypothesis needed, and stated | none |
| §7.2: A at the three edges | ltxzz Thm 8.2.2 proof p. 136; Thm 8.3.2 proof pp. 140–141 | Σ⁺I=Σ⁺min at p; Σ⁺II=Σ⁺min at p₁; Σ⁺I=Σ⁺min∪Σ⁺p₁ at p₂ | as written | none |
| §7.2: one set for ⊕ᵢMⁱ, every exponent | I=0, I=λᵃOλ; ramified Oλ=ℤ_ℓ[√ℓ] | φ_O⁻¹(λᵃOλ)=ker(T_O→A_a)=n_(Π,a); J_{λᵃ}M=J₀M+λᵃM; §3b.3 set independent of I | true | none |
| §7.2: same Sh₁ for PII8 at p₁ and PI8 at p₂ | ltxzz line 6857, line 6885 | both Sh(V_{n₁},K_{n₁}); Mⁱ nonzero only for 0≤i≤2dim, finite over Oλ | one V₀ serves both | none |
| Contract: restatement of §3b.3 | supplier text at this head | A noetherian, H generated by T_v, M finite, B module-finite, V₀ independent of I, reductions included | agrees | none |
| Contract: PI6 by §3b.3 | H=T_O^(Σ⁺I), M=Oλ[Sh°_nα] finite free, I=λᵐOλ | (M/λᵐ)/n^(Σ⁺I∪Σ⁺p) → (M/λᵐ)/n^(Σ⁺I) bijective for Σ⁺p∩V₀=∅; at p₂ module depends on p₁ | true; order implicit | C02 |
| Contract: Chebotarev supplies the choice | F⁺=ℚ, complex conjugation in Gal(ℚ(i)/ℚ), excluded {3,7} | class primes 3,7,11,19,…; 11 remains | Chebotarev Layer 10 (completed) | none |
| Check "Detection Hecke support" against new text | T=Oλ[U], U=diag(0,1), φ(U)=0, drop U | Oλ²→Oλ, kernel Oλ·(0,1); here V₀∋U, so no conflict with §3b.3 | consistent | none |
| Headlines §§8.1, 8.2, 8.4 | merge base against head | statements identical; Suggested.lean identical | unaffected | none |
| Record | 8 layers at merge base, 8 at head | 0 removed, 0 retitled, 0 added; no heading changed | kept | none |

- Source locators read against the text: ltxzz p. 121 (PI1–PI7, PI6 at line 5880), p. 136 (Theorem 8.2.2 proof, PI8 at line 6617), pp. 140–141 (Theorem 8.3.2 proof, PII8 at line 6856, PI8 at p₂ at line 6884, Σ⁺I at line 6880). The seeded targets lie in untouched, unaffected text; §5.1 was read for PI6.
- Library declarations opened: none; the change names none and Suggested.lean declares none.
- Cross-roadmap citations resolved: IntegralHeckeAndGaloisDeterminants §3b.3 and its Downstream consumers row at this head (added by this pull request, unchanged since the previous round); Chebotarev Layers 2 and 10 (completed, on `main`); Conventions of this README for n_(Π,m).
- Dependency check output: `depcheck: 37 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass (a note on the bare `import Mathlib`, never a finding). No file outside the pull request's own roadmap folders changed.
- Elaboration: `lake env lean` on Suggested.lean, exit 0, no output. The file declares nothing, so the `#check` comparison and the one-tactic probe have no subject.
- Downstream use: not rerun (review of a change). Clause touched, PI6/PI8/PII8 at the auxiliary places: comparison → IntegralHeckeAndGaloisDeterminants §3b.3; places outside the finite sets → Chebotarev Layers 1–2 and 10; assembly → §7.2.

Overlap check: read IgusaVarietiesAndTorsionConcentrationPartII, PotentialAutomorphyInfrastructurePartII and PELModuliPartII (the third list is empty); the one object the change touches, the Hecke-quotient comparison after omitting operators outside a finite set, is owned by IntegralHeckeAndGaloisDeterminants §3b.3 and cited here; nothing else shared. Another open revision of this folder (#4856, the hermitian local–global contract) changes other lines; the description states that whichever merges later takes `main` in.

Source independence: changed passages only; 2 passages (the rewritten sentences of §7.2 and the contract paragraph) compared with 2 texts (ltxzz at pp. 121, 136, 141; IntegralHeckeAndGaloisDeterminants §3b.3), none shared beyond the notation; largest share ltxzz; no layer added, removed or reordered, so contents not compared.

Research link: Layers 5–8 state the two explicit reciprocity laws and the rank-zero and rank-one Selmer theorems of Liu–Tian–Xiao–Zhang–Zhu (arXiv 2019; published 2022) toward Beilinson–Bloch–Kato for Rankin–Selberg motives; the change concerns the auxiliary-place conditions PI6, PI8, PII8 of their rank theorems. Rests on the README's references and ltxzz as read.

## Not verifiable

- The numbering of PI6, PI8 and PII8 in the published version was not compared; the arXiv text was read.

## Source issues

- none

## For the human reviewers

- README.md still declares `gap:hermitian-local-global` on AdelicAlgebraicGroups (lines 988, 992), 18 gap slugs in all; the package's plan lists 17. That gap is closed only by the other open revision, #4856.
