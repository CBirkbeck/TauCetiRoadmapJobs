# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #7294 at 913e97b)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `1710116`. The change replaces the proof route and the `*Needs:*` line of §2.3 by a derivation from IntegralHeckeAndGaloisDeterminants §§0.2, 0.5 and 1.2; each step of the new route was checked against those sections as they are on main, against their Lean signatures and against Chenevier's Proposition 1.27 and Theorem 2.12, and it is sound, including rank zero. Accepted; three small corrections and no format note, none blocking, and nothing is left for a human to decide beyond the final approval.

## C01 — The origin paragraph of 2.3 still says the reconstruction proceeds without invariant theory, while the route now stated goes through it, and the route is not marked as different from the formal proof whose declarations follow it

A reader of 2.3 now meets three things that do not fit together: the origin paragraph (line 458) says the strong hypothesis "lets the reconstruction proceed without invariant theory"; the proof route (lines 464–475) passes through IntegralHeckeAndGaloisDeterminants §0.5, *Over ℚ-algebras determinants are pseudocharacters*, whose own route is the Procesi representation theorem, that is, invariant theory; and the closing line still lists the `[ShortProof]` declarations (`New.newtonPoly`, `New.exists_rep_of_trace_identities`), which belong to the Wedderburn argument whose description the change removes. The reader cannot tell that the listed declarations realise a different proof from the one written above them.

The origin sentence describes the formal proof, so it is out of date as commentary, not false. The smallest repair would be one of: say in the origin paragraph that it is the formal proof that avoids invariant theory, and open the route as 2.1 does ("*Proof route*, not part of the formal proof"); or keep the removed two-line method of the formal proof beside the new route, as 2.1 keeps both.

## C02 — The list of results taken from other roadmaps does not name IntegralHeckeAndGaloisDeterminants, which 2.3 now needs

Before the change 2.3 needed only 2.1 and mentioned IntegralHeckeAndGaloisDeterminants as a remark; now its `*Needs:*` line (line 477) rests on that roadmap's §§0.2, 0.5 and 1.2, and it is the only section of the README that does. `## Results taken from other roadmaps` (lines 2448–2495) has no entry for it, so a reader who takes that list as the roadmap's suppliers misses one. Add an entry there in the list's own form, for example "Pseudocharacters, their comparison with determinants over `ℚ`-algebras and the semisimple reconstruction of determinants over an algebraically closed field (2.3): `IntegralHeckeAndGaloisDeterminants §0.2`, `IntegralHeckeAndGaloisDeterminants §0.5`, `IntegralHeckeAndGaloisDeterminants §1.2`."

## C03 — The description does not say that the method of the formal proof is removed from 2.3 and that 2.3 no longer needs 2.1

The description's three bullets state what the new route uses and that the statement and its rank-zero case stay. The change also deletes the paragraph "*Method of the formal proof:*" of 2.3 (the trace-pairing quotient and Wedderburn argument) and replaces "*Needs:* 2.1." by the three sections of IntegralHeckeAndGaloisDeterminants, so that 2.3 gains a supplier roadmap and loses its edge to 2.1. A line saying so would be right, for example: "Remove the description of the formal proof's method from §2.3; §2.3 now needs IntegralHeckeAndGaloisDeterminants §§0.2, 0.5 and 1.2 instead of §2.1."

## Verified sound

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 | IntegralHeckeAndGaloisDeterminants §0.2 | yes, on main (*Pseudocharacters*, under heading 0.2) | yes | linear `T`, `T(1) = d`, `T(xy) = T(yx)`, `S_{d+1}` identity with the same sign and cycle convention as the README's polynomial; pinned `IsPseudocharacter` has the same three fields |
| 2.3 | IntegralHeckeAndGaloisDeterminants §0.5 | yes, on main (*Over ℚ-algebras determinants are pseudocharacters*) | yes | bijection `D ↦ Tr` for a `ℚ`-algebra `A`; `k` of characteristic 0 is one; any `d` |
| 2.3 | IntegralHeckeAndGaloisDeterminants §1.2 | yes, on main (*Semisimple reconstruction of field determinants*) | yes | `k` algebraically closed, `d ≥ 1`, any `k`-algebra `R`; the README treats `n = 0` apart, so `d ≥ 1` is met |

Adversarial table:

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.3 statement (unchanged) | `n = 0`; `n = 1`, `G = ℤ/2`; `n = 2`, `G = 1` | `n = 0`: `X_g` vanishes on rank-0 traces, so `T = 0 = tr` of rank 0. `n = 1`: `X_gX_h − X_{gh}`, `X_1 − 1` force a character with values `±1`. `n = 2`: `T(1) = 2`, `r` trivial | holds | none |
| Route: the three families of polynomials vanish on traces | `S_3` identity at `x_i = 1`, `n = 2`; wrong value `T(1) = 3` | `8 − 12 + 4 = 0` for `T(1) = 2`; `27 − 27 + 6 = 6 ≠ 0` for `T(1) = 3` | identity and normalisation both needed, both listed | none |
| Route: multilinearity gives a pseudocharacter on `k[G]` | each monomial of the `S_{n+1}` sum | every `x_i` occurs once per term (one cycle each); `T(xy) − T(yx)` bilinear; `T(1) = n` | linear extension obeys §0.2's three conditions | none |
| Route: `T = Tr D` via §0.5 | characteristic `p` control | §0.5 needs a `ℚ`-algebra; `𝔽_p`: two `p`-dimensional determinants with trace 0 (supplier's own Check), so the step fails there; README assumes characteristic 0 | hypothesis in scope | none |
| Route: `D = det ∘ ρ`, `tr ρ = T` via §1.2 | `d = 0`; `IsRealizedBy` at `S = k[t]` | `d = 0` excluded by §1.2 and handled apart; `χ_D(x, t) = det(t − ρ(x))`, coefficient of `t^{d−1}` is `−tr ρ(x)` on both sides | traces agree; `ρ(g)` invertible since `g` is | none |
| `*Needs:*` of 2.3 without 2.1 | semisimplicity notion of the Conventions against §1.2's | Conventions: semisimple representation, related to the module over the group algebra by the Mathlib lemma 2.1 names; §1.2: `IsSemisimpleModule R (matrixModule ρ)` with `R = k[G]` | same notion; 2.1 not used by the new route | none |

- Source locators checked against the text: 2 (Chenevier, arXiv:0809.0415v2, Proposition 1.27, `Chenevier line 804`; Theorem 2.12, `Chenevier line 1165`, on the page before printed p. 29), both as the supplier sections cite them.
- Library declarations opened: `IsPseudocharacter` (pinned Tau Ceti, `RingTheory/Pseudocharacter/Basic.lean`); supplier signatures `Determinant.exists_unique_trace_eq_of_isUnit`, `Determinant.IsRealizedBy`, `Determinant.exists_semisimple_realization`, `Determinant.trace` (`TauCetiRoadmap/IntegralHeckeAndGaloisDeterminants/Suggested.lean`).
- Cross-roadmap citations resolved: 3 of 3 (table above); the supplier's folder is identical at this head and on main.
- Seeded sample: 2.3 is the only sampled target in changed or affected text; the other fourteen lie in untouched, unaffected text and were not re-read.
- Record: no layer, section, statement or Check removed; the 2.3 statement is word for word the merge base's; only a proof-route paragraph is replaced. `Suggested.lean` unchanged (no declaration; its docstring's mention of 2.3 still holds).
- Dependency check: `depcheck: 52 roadmaps, 187 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1710116a25b0 (CYCLE, UNRESOLVED and HELD block)`. IntegralHeckeAndGaloisDeterminants is on main and cites nothing of this roadmap, so the new edge creates no cycle.
- Automatic checks: all passed at this head, the targeted build included; not re-elaborated here, the Lean file being unchanged and without declarations.
- The downstream-use check belongs to a full review and was not repeated; no file changed outside the folder.

Overlap check: read CongruencesOfTwistedThetaLifts, SelmerBoundsForAnticyclotomicTwists, IdelicReciprocityCountsAndCyclotomicClassGroups, BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared with the changed section. The reconstruction of a representation from a determinant is owned by IntegralHeckeAndGaloisDeterminants §1.2, which 2.3 now cites; 2.3's own statement (all trace identities) is stated nowhere else. The other open revision of this roadmap by the same author (*Reuse standard automorphic Galois reps in ShortGRH*) merges cleanly with this head.

Source independence: 2 passages compared with 1 source (changed passages only: the new route against Chenevier, Proposition 1.27 and Theorem 2.12), none shared; the largest share of locators was not recounted and the contents were not compared, the diff adding, removing and reordering no layer.

Research link: The roadmap constructs `ℓ`-adic Galois representations of eigenforms on definite unitary groups over CM fields, in a weak form, and compares them in Layer 10 with the standard ones (Chenevier–Harris, Caraiani, Labesse as the README cites them); 2.3 is the Taylor (1991) and Rouquier (1996) pseudocharacter theorem in a weak form. Rests on the README.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more; the route it adopts is Chenevier's determinants (Proposition 1.27, Theorem 2.12), read in arXiv:0809.0415v2; its published venue was not verified from a publisher's page.

## Not verifiable

- Taylor (1991), Theorem 1, and Rouquier (1996), named in the untouched origin paragraph of 2.3: not opened; the change does not rest on them.

## Source issues

- none

## For the human reviewers

- none
