# Review of PadicallyClosedFields (pull request #7234 at d21e07f)
**Verdict:** accepted

**Summary.** Accepted: the changed consumer statements agree with the Galois-characterization roadmap and preserve this roadmap's targets. No blocking finding remains. There are three small corrections and one format note, including the inherited remarks; the source-text limitations remain for human review.

## C01 — The Eisenstein step should specify the valuation of the coefficient field

In `TauCetiRoadmap/PadicallyClosedFields/README.md`, §1.3, line 186, “an Eisenstein polynomial for `L` with coefficients in `K`” leaves the valuation ambiguous. For `K = ℚ_p` and `L = ℚ_p(√p)`, `X² − p` is Eisenstein over `K`, whereas every nonzero element of `K` has even valuation when `v_L(√p) = 1`. Write “an Eisenstein polynomial over `K`, for the valuation of `K`”. This is the inherited correction on untouched text.

## C02 — The second Check of §1.5 shows non-applicability, not necessity

In `TauCetiRoadmap/PadicallyClosedFields/README.md`, line 222, the pair of quadratic extensions does not demonstrate failure of the equivalence without the p-rank hypothesis: for odd `p` and nonsquare residue `u`, they are non-isomorphic and their power intersections already differ at `n = 2`, `a = p`. Replace “The hypothesis on the p-rank is needed” with “The corollary does not apply to this pair”. This is the inherited correction on untouched text.

## C03 — The pull request description still calls the Galois-characterization roadmap planned

The description says “GaloisCharacterizationOfPadicallyClosedFields is still called planned there.” The overview and consumer entry now name it without that qualification (`TauCetiRoadmap/PadicallyClosedFields/README.md`, lines 32 and 501), and its roadmap is on main. Replace that sentence and the prospective merge-order paragraph with a statement that the Galois-characterization roadmap is already on main and this revision preserves its consumer entry.

## N01 — The remark on the embedding theorem should say that the target is p-adically closed

In `TauCetiRoadmap/PadicallyClosedFields/README.md`, line 250, replace “the p-adic closure of `L'`” with “the p-adic closedness of `L'`”: `L'` is already the p-adically closed target. This inherited format note concerns untouched text.

## Previous findings

The previous review of `82a9a7b` had no blocking findings.

- C01 — not repaired: §1.3 still says “an Eisenstein polynomial for `L` with coefficients in `K`”; carried above as C01.
- C02 — not repaired: §1.5 still introduces its quadratic pair with “The hypothesis on the p-rank is needed”; carried above as C02.
- N01 — not repaired: Layer 2 still says “the p-adic closure of `L'`”; carried above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Overview and consumer: `K ≡ ℚ_p ⇔ G_K ≅ G_{ℚ_p}` | `K = ℚ₂`, `ℚ₃` | Elementary equivalence is reflexive; group isomorphism is identity; degree and subgroup index both equal 1. | Agrees with consumer §§6.1–6.2 | No repair |
| Consumer: p-rank one and relative algebraic closure | `K = ℚ_p`, `K = ℚʰ` at `p` | `e = f = d = 1`; algebraic part in both is `ℚʰ`; completion degree equals 1. | Agrees with §§1.1–1.3, 3.3 | No repair |
| Boundary: the general open-subgroup converse is outside both plans | `F = ℚ₃(√3)` | `[F : ℚ₃] = 2`, `e = 2`, `f = 1`; `[G_{ℚ₃} : G_F] = 2`, beyond the stated index-one converse. | Both ownership sections exclude that target | No repair |
| §1.3 Eisenstein step, C01 | `ℚ_p ⊂ ℚ_p(√p)` | `v_K(p) = 1`; `v_L(p) = 2`; `v_L(√p) = 1`; `v_L(Kˣ) = 2ℤ`. | Distinguishes the two valuations | C01 |
| §1.5 second Check, C02 | `p = 3`, `u = 2`, `a = 3`, `n = 2` | `3 ∈ ℚ₃(√3)²`; `3 ∉ ℚ₃(√6)²`; residue `2` is nonsquare. Isomorphism and equality of power intersections are both false. | Does not demonstrate necessity | C02 |
| Layer 2 wording, N01 | `L' = ℚ_p` | p-rank is 1, value group is `ℤ`, coarse group is 0; its p-adic closure has extension degree 1. | Closedness and closure are different notions | N01 |

Rows for untouched statements stand as in the previous review, of `82a9a7b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Overview; Downstream consumers; ownership boundary | GaloisCharacterizationOfPadicallyClosedFields §§6.1–6.2 and Scope and ownership | yes, main; also checked at #7662 | yes: index-one equivalence, using PadicallyClosedFields §§1.1, 3.3 and Layer 7; general open-subgroup converse excluded | Consumer, not supplier; no new dependency |
| Downstream consumers | CiFieldsAndArtinsConjecture §2.4 | yes, this pull request | yes: p-rank-one transfer outside `A(d)` of §2.2, via the ring sentence of §2.1 | Unchanged since previous review; re-resolved |

- Source locators checked against source text: 0; the changed passages introduce none. Relevant seeded sections §§1.1–1.3 and 3.3 were checked for internal support; published locators remain uncertified below.
- Lean declarations changed: 0; the supplied elaborated signatures for characterization, elementary equivalence and absolute Galois groups retain their rank and valuation hypotheses. No new padding or binder change was introduced.
- Cross-roadmap checks: the consumer's main theorem, easy direction and boundary agree on main and at #7662; CiFieldsAndArtinsConjecture §§2.1, 2.2, 2.4 resolve at this head.
- Record and fingerprints: all eight layers and their items remain; comparison with the merge base and main shows only consumer/overview edits. The 23 editorial classifications for this folder change no required result.
- Dependency output: `depcheck: 68 roadmaps, 247 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks, including targeted build and supplier-gap check: all passed. Independent `lake env lean` elaboration: exit 0, thirteen `sorry` warnings only. Outside-folder diff, excluding the three named folders and own record: empty. Metadata has `core = true`.
- Filed text: none found.

Overlap check: read GaloisCharacterizationOfPadicallyClosedFields (main and #7662), AxKochenErshov, SaturationAndQuantifierElimination, LocalFieldsRamificationPartII and LogicAndDefinabilityInNumberTheoryPartII; no new duplicate ownership. PadicallyClosedFields owns the easy Galois direction and p-rank classification; GaloisCharacterizationOfPadicallyClosedFields owns the converse. AxKochenErshov owns valued-field language/AKE, SaturationAndQuantifierElimination the general model theory, and LocalFieldsRamificationPartII henselization/decompletion. The former #7245 conflict no longer appears; #7662 merges cleanly according to the overlap check.

Source independence: changed passages only; 3 changed README passages inspected, 0 compared with source texts; largest share Prestel–Roquette, about 66 of about 72 locators as recorded previously. No layer was added, removed or reordered; arrangement comparison was not repeated. The previous inability to read that source and its contents remains.

Research link: Layers 1–5 are Prestel–Roquette 1984 and Macintyre 1976; Layer 6 is Jarden–Roquette 1980 and Kochen 1969; Layer 7 is the direction Efrat 1995 and Jarden–Ritter 1979 study in reverse; 3.3 feeds Ax–Kochen's theorem on Artin's conjecture for p-adically closed fields. Rests on the README's references and on CiFieldsAndArtinsConjecture §2.4, not on a source read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Prestel–Roquette, *Formally p-adic fields*, Lecture Notes in Mathematics 1050, Springer 1984 (verified by its DOI record: Springer, 1984); Macintyre, J. Symbolic Logic 41 (1976), as the README gives it, not verified.

## Not verifiable

- Prestel–Roquette: the preceding review could not read the paywalled text or contents; no new locator is introduced, and this incremental review does not certify the sampled locators.
- Other published source texts, including Efrat's Remark 4.4: not rechecked; the consumer statements were resolved against the roadmaps, not independently certified from those publications.

## Source issues

- none

## For the human reviewers

- Not tested: Prestel–Roquette carries about 66 of about 72 locators and could not be read; wording, locators and arrangement were not compared with it, in this review or the earlier ones.
