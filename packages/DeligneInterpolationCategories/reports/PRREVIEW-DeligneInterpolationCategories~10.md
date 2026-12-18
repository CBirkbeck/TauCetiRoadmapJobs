# Review of DeligneInterpolationCategories (pull request #6419 at 5b32189)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new problem. §4.1 now defines the negligible morphisms of `Rep(S_n)` by the trace of §1.2, asks for the `TauCeti.MonoidalIdeal` laws, takes the quotient of TemperleyLieb §7.2 and proves idempotent completeness from finite-dimensional Hom spaces, all as Deligne §6.1 has it; the ownership of the quotient equivalence is stated, and the consuming roadmap now cites §4.1 for it. There is one format note, not blocking; one point for a human is carried.

## N01 — In §0.1, "its iterates" has no clear antecedent

"Each block acts by its iterates followed by transposed iterated multiplication" (§0.1, line 23): "its" reads as the block's, while the multiplication of the sentence before is meant. "Each block acts by iterated multiplication followed by transposed iterated multiplication", as §2.1 has it, would be unambiguous.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | PivotalSpherical §2.1 | yes, on main | yes: `leftTrace`, `rightTrace`, `trace` of an endomorphism that is a scalar, as that scalar times the dimension | the general identities (cyclicity, biproducts, tensor) are Tau Ceti's own, as the contract now says |
| 4.1 | TemperleyLieb §7.2 | yes, on main | yes: `TauCeti.MonoidalQuotient I`, `TauCeti.toMonoidalQuotient I` strong monoidal, the factorization `TauCeti.MorphismIdeal.lift` | new citation; idempotent completeness is not claimed there and is a target here |
| 4.1 | HopfologicalAlgebra §7.3 | yes, on main | yes: the bicharacter-braided graded ambient | unchanged item |
| 4.1 | TannakianCategories §4.4 | yes, on main | yes: super fiber functors and super modules | unchanged item |
| 4.1 | SchurWeyl §§9.2–9.3 | yes, on main | yes: orthogonal and symplectic actions, invariant tensors | unchanged item |
| 4.2 | ClassicalGroups §§6.1–6.2 | yes, on main | yes: `GLₙ ↓ GLₙ₋₁`, `SOₙ ↓ SOₙ₋₁`, `Spₙ ↓ Spₙ₋₂` | unchanged item |
| 4.2 | TannakianCategories §4.4 | yes, on main | yes | unchanged item |

§§0.1 and 2.1 cite no other roadmap.

Dependency check: `depcheck: 43 roadmaps, 146 edges, 0 problem(s)`; no upward or cyclic edge.

Overlap check: read DeligneAbelianEnvelopesAndTensorIdeals, TemperleyLieb, TannakianCategories; one object shared, the negligible-kernel quotient of `Rep(S_n)`: owner this roadmap §4.1, and DeligneAbelianEnvelopesAndTensorIdeals §0.3 at its head consumes it ("that section owns the ideal and quotient-equivalence theorem"). The negligible ideal of TemperleyLieb §6.5 is that of `TL(R, δ)`, a different object.

## Previous findings

- R01 — repaired: "For f:A→B define negligibility by tr(f ≫ u)=0 for every u:B→A, using the trace of §1.2. Prove that these morphisms form a `TauCeti.MonoidalIdeal` N"; quotient by TemperleyLieb §7.2; Needs line lists all three.
- R02 — repaired: "Section 4.1 owns the negligible ideal of Rep(S_n) and the quotient equivalence with Rep_k(S_n)"; the other roadmap's §0.3 now consumes §4.1 and no longer states the theorem.
- C01 — repaired: §0.1, §4.2 and the description cite "the proof of Proposition 8.3, before (8.3.1)" for the partition basis.
- C02 — repaired: the Needs line of §2.1 names `IsCommMonObj`, `ExactPairing`, `IsMonHom`, `IsComonHom` and §1.2.
- C03 — repaired: the module docstring calls the statements "target-side sanity checks, not headline theorems", and §2.1 says the same.
- C04 — repaired: `theorem cocommutative : IsCommComonObj A`.
- N01 — repaired: the reference names the TIFR colloquium proceedings; §0.1 names the multiplication and defers composition to §2.1 (wording: N01 here).
- N02 — repaired: `pairing` and `copairing` have docstrings, §2.1 names the eight declarations, the two Frobenius equations are code spans.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 4.1 negligible morphisms form a tensor ideal (Deligne §6.1) | fields of `TauCeti.MonoidalIdeal`; `(fg)u = f(gu)`; tensor via contraction | needs additive subgroup, `comp_mem_left/right`, `whiskerLeft/Right_mem`: README lists linear closure, both compositions, both tensorings; source gives `Tr((f⊗g)u) = Tr(f ū)` | true; matches the structure at the pin | none |
| 4.1 quotient idempotent-complete for finite-dimensional Hom | `E → Ē` finite-dimensional; `k[ã] → k[ē]` | lift of ē is a polynomial in ã, 0 at 0, 1 at 1; exists since `k[ã]` is a finite product of local algebras | true; Deligne §6.1 states it under these hypotheses | none |
| 4.1 kernel = N, quotient ≃ `Rep_k(S_n)` (Deligne Theorem 6.2), k of characteristic 0 | n = 0; n = 1 | n=0: `tr(id_X) = 0`, `tr(ηε) = 0`, X ↦ 0, quotient `Vect`; n=1: `id − ηε` pairs to `1−1`, `1−1`, image 0 | true; hypothesis "characteristic zero" now in the sentence, as in the source | none |
| 0.1, 4.2 partition basis of `Hom(𝟙, X^n)` | n = 0, 1, 2, 3 | 1, 1, 2, 5 = B_n; source: free on partitions of U, in the proof of 8.3 before (8.3.1) | true; locator now right | none |
| 0.1 one-block partition 2 → 1 is multiplication | `k×k` | `eᵢ⊗eⱼ ↦ δᵢⱼeᵢ`; block with 2 lower, 1 upper vertex is μ by (8.3.1) | true | N01 |
| `cocommutative : IsCommComonObj A` | `k×k`; `infer_instance` probe | `Δ(eᵢ) = eᵢ⊗eᵢ`, swap-invariant; probe fails to synthesize, so the statement asks for a proof | true; the library's predicate | none |

The rows for the untouched statements stand as in the previous review, of `03e119c`.

- Source locators checked against the text: 4, in Deligne 2007 from the author's page (§6.1 at Deligne2007 line 1062–1080: negligible morphisms, ideal, tensor, pseudo-abelian quotient; Theorem 6.2 at 1081; proof of Proposition 8.3 before (8.3.1) at 1521–1523; venue at lines 5–7). All agree. The seeded sample falls in the change at §§0.1, 1.2, 2.1, 4.1 and 4.2.
- Library declarations opened at the pin: `TauCeti.MonoidalIdeal`, `TauCeti.MonoidalQuotient`, `TauCeti.toMonoidalQuotient` (`TauCeti/CategoryTheory/Monoidal/Envelope/Quotient/Basic.lean`); `TauCeti.MorphismIdeal` (`TauCeti/CategoryTheory/Preadditive/MorphismIdeal/Basic.lean`); `trace`, `trace_comm` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Spherical.lean`); `leftTrace_biproduct`, `leftTrace_tensorHom`; Mathlib `IsCommComonObj`, `IsComonHom` (`Mathlib/CategoryTheory/Monoidal/Comon_.lean`), `IsMonHom`, `IsCommMonObj` (`Mathlib/CategoryTheory/Monoidal/Mon.lean`), `ExactPairing` (`Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`).
- Cross-roadmap citations resolved: 7 (table above), all on main; DeligneAbelianEnvelopesAndTensorIdeals §0.3 read at its open head.
- Automatic checks: all passed on this head; dependency check clean; nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and no other message. Elaborated types compared with §2.1: `cocommutative` is now `IsCommComonObj A` under `[SymmetricCategory C]`, `[IsCommMonObj A]`, `[SpecialFrobeniusObj A]`; `pairing` and `copairing` keep only `MonObj`, `ComonObj`, which is all their bodies use. One-tactic probe on `cocommutative`: `infer_instance` fails.
- Headlines: unchanged; none is statable at the pins and the module docstring says so.
- Pull request text: title and description agree with this head (ownership of the negligible quotient in §4.1, the locators, five admitted targets, `IsCommComonObj`); no sentence is contradicted.

Source independence: changed passages only; 3 passages compared with 1 source (Deligne 2007 at §6.1, Theorem 6.2 and the proof of Proposition 8.3; the source is in French), none shared; largest share EGNO, 24 of about 50 locators; the diff adds, removes and reorders no layer, so the contents comparison stands: independent. Deligne 2002 was not read.

Research link: The four categories are those of Deligne–Milne 1982 and Deligne 2007; Layer 3 states results of Comes–Ostrik 2011 and Comes–Wilson 2012, Layer 4 the specializations to supergroups, and §4.2 the failure of the growth condition of Deligne 2002. Rests on the README's references and on EGNO §9.12, Comes–Ostrik, Comes–Wilson and Deligne 2007 as read.

Scope: mainstream mathematics — EGNO, Tensor Categories (AMS, 2015; Crossref); Comes–Ostrik, Advances in Math. 226 (2011) (arXiv record); Comes–Wilson, Representation Theory 16 (2012) (Crossref); Deligne, Moscow Math. J. 2 (2002) (Crossref); Deligne 2007, TIFR colloquium proceedings (its first page). No source is the pull request author's.

## Not verifiable

- Deligne, Catégories tensorielles (2002), Proposition 0.5 and the proof of 4.5: not opened; untouched by this change.
- The volume and page range of the published proceedings containing Deligne 2007: only the first page of the author's copy was read, which names the colloquium and not the publisher.

## Source issues

- none

## For the human reviewers

- **Licence / authorship.** The pull request's description states the text was written "aided by Muse Spark and Codex" and gives the contributor's e-mail address; the README does not carry that line.
