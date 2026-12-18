# Review of DeligneInterpolationCategories (pull request #6419 at 03e119c)

**Verdict:** needs changes

**Summary.** Changes are needed, both in the one new target of the change: §4.1 now asks for the kernel of `Rep(S_n) → Rep_k(S_n)` to be the negligible ideal and for the quotient to be `Rep_k(S_n)`, but nothing in the roadmap or its cited suppliers defines that ideal or the quotient category for `Rep(S_n)`, and the same theorem is a target of §0.3 of the open roadmap DeligneAbelianEnvelopesAndTensorIdeals, which consumes this §4.1. The Deligne locators the change adds were read in the author's copy and are right (Theorem 6.2, Proposition 8.3, equations (8.3.1)–(8.3.3), Lemmas 8.4 and 8.8), except that the partition basis is not in §8.9. There are four small corrections and two format notes, none blocking; one point for a human is carried.

## R01 (P2) — The new target of §4.1 uses the negligible ideal of Rep(S_n) and the quotient by it, and no section, supplier or library declaration named there provides either

An implementer of "Identify its kernel with the negligible ideal and prove that the induced quotient is equivalent to Rep_k(S_n)" (§4.1, line 152) has no object to state the theorem about. The word "negligible" occurs nowhere else in the README. The Needs line of §4.1 (line 158) lists §§2.1–2.2, 3.1–3.2, HopfologicalAlgebra §7.3, TannakianCategories §4.4 and SchurWeyl §§9.2–9.3; none of them defines a negligible morphism or a quotient by a tensor ideal. What exists is narrower: TemperleyLieb §6.5 defines the negligible ideal of `TL(R, δ)` only, and TemperleyLieb §7.2 records the general quotient `TauCeti.MonoidalQuotient` of a `TauCeti.MonoidalIdeal` (`TauCeti/CategoryTheory/Monoidal/Envelope/Quotient/Basic.lean`), which §4.1 does not cite.

The mathematics is right: Deligne's Theorem 6.2 states exactly this for a field of characteristic 0, and I checked it at n = 0 (the identity of X has trace 0, so X dies and the quotient is `Vect = Rep(S_0)`) and n = 1 (`id − η∘ε` pairs to 0 with both basis endomorphisms and maps to 0). The smallest repair is to make the sentence a target with its inputs: define here the negligible morphisms of `Rep(S_n)` as those f with `tr(f∘u) = 0` for all u, with the trace of §1.2 (Deligne §6.1); prove they form a `TauCeti.MonoidalIdeal`; take the quotient of TemperleyLieb §7.2; and say that the quotient stays idempotent-complete because Hom spaces are finite-dimensional (Deligne §6.1). Add §1.2, TemperleyLieb §7.2 and `TauCeti.MonoidalIdeal` to the Needs line.

## R02 (P2) — The negligible-kernel quotient theorem for the symmetric group now has two owners

With the new sentence, §4.1 states Deligne's Theorem 6.2. The open roadmap DeligneAbelianEnvelopesAndTensorIdeals (pull request #6828) states the same theorem as its own target in §0.3 of its README (line 41 at its head: the specialization to `Rep_k(S_d)`, "with kernel the negligible ideal", and the tensor-ideal quotient equivalent to `Rep_k(S_d)`), while its Needs line cites this roadmap's §4.1 and its scope paragraph leaves "basic specializations" to this roadmap. Two implementers would prove the same equivalence.

This roadmap is the earlier of the two (the other consumes it), so the theorem stays here; that is also where Deligne's paper has it. What is needed here is that the ownership be stated: one sentence in "Scope and ownership" saying that the negligible ideal of `Rep(S_n)` and the equivalence of the quotient with `Rep_k(S_n)` are owned by §4.1. The other roadmap's §0.3 then cites §4.1 for the equivalence and keeps what it adds (the surviving labels, the idempotent-splitting descent); that change belongs to its pull request.

## C01 — The partition basis is cited to Deligne §8.9, which is the proof of Lemma 8.4 and states no basis

The Source line of §0.1 (line 25) gives "Lemma 8.4 and §8.9 for the block action, composition and partition basis", §4.2 (line 164) says "use Deligne §8.9's partition basis of Hom(𝟙,X^n)", and the pull request's description says "§8.9 for the partition-diagram presentation and Bell-number basis". In the paper §8.9 is the contraction argument that proves the composition formula (8.4.1) in a target category. The basis is stated in the proof of Proposition 8.3, in the paragraph before (8.3.1): `Hom(X^{⊗U}, 𝟙)` is free on the partitions of U, and `Hom(X^{⊗U}, X^{⊗V})` on those of U ⊔ V by self-duality. The paper does not mention Bell numbers. Cite "the proof of Proposition 8.3, before (8.3.1)" in the three places; in this roadmap the basis of `Hom(0, n)` is in any case the definition of §0.1.

## C02 — The Needs line of §2.1 still names nothing for the trace of a dualizable object

The trace is now said to be "the symmetric-monoidal trace of left multiplication" (line 85), which settles which trace is meant, and Deligne's (8.1.1) gives the composite. The Needs line (line 110) still lists only `MonObj` and `ComonObj`; the construction also uses Mathlib `ExactPairing`, `IsCommMonObj`, `IsMonHom` and `IsComonHom`. Adding them would close the point.

## C03 — The five statements of `Suggested.lean` are short consequences of the class, not headline theorems

Unchanged since the previous review: `dimension_loop` closes in three rewrites and `triangle_left` in four lines; `isIso_of_structure_maps` holds for every Frobenius object. If they are kept as sanity checks that `SpecialFrobeniusObj` is the intended object, the module docstring could say so; nothing needs deleting.

## C04 — `cocommutative` restates Mathlib's `IsCommComonObj`

Unchanged: the conclusion is the field `comul_comm` of `CategoryTheory.IsCommComonObj` (`Mathlib/CategoryTheory/Monoidal/Comon_.lean`). Stating the target as `IsCommComonObj A` would give later users the library's predicate.

## N01 — The reference to Deligne's 2007 paper gives no venue, and two sentences stand twice

The first page of the linked copy names the Proceedings of the International Colloquium on Algebraic Groups and Homogeneous Spaces (TIFR, Mumbai, January 2004); the reference (line 198) could say so. The two sentences on the block action and on the factor of t stand in §0.1 (line 23) and again in §2.1 (lines 97–100); in §0.1 "multiplication" is used before any multiplication is named (it is the one-block partition from 2 to 1), so one clause there would help.

## N02 — Form of the Lean and of the displayed equations

Unchanged: `pairing` and `copairing` have no docstring; the README names none of the eight Lean declarations; the two displayed Frobenius equations (lines 70 and 72) would be safer as code spans.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | HopfologicalAlgebra §7.3 | yes, on main | yes: graded vector spaces with bicharacter braiding, the super case `ℤ/2` included | untouched line |
| 4.1 | TannakianCategories §4.4 | yes, on main | yes: super modules and super fiber functors | untouched line |
| 4.1 | SchurWeyl §§9.2–9.3 | yes, on main | yes: orthogonal and symplectic actions, invariant tensors | untouched line |
| 4.1 | (none) for the negligible ideal and its quotient | — | no | R01 |
| 4.2 | ClassicalGroups §§6.1–6.2 | yes, on main | yes: `GLₙ ↓ GLₙ₋₁`, `SOₙ ↓ SOₙ₋₁`, `Spₙ ↓ Spₙ₋₂` | untouched line |
| 4.2 | TannakianCategories §4.4 | yes, on main | yes: super fiber functor, super-Tannakian, moderate growth | untouched line |

§§0.1 and 2.1 cite no other roadmap.

Dependency check: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`; no upward or cyclic edge.

Overlap check: read DeligneAbelianEnvelopesAndTensorIdeals, DeligneSkeinRecognitionAndDeformations, TriangularHopfClassification, TemperleyLieb, TannakianCategories, NonsymmetricTannakaReconstruction; one object shared: the negligible-kernel quotient of `Rep(S_n)` (this roadmap §4.1 and DeligneAbelianEnvelopesAndTensorIdeals §0.3), owner this roadmap as the earlier of the two (R02). The negligible ideal of TemperleyLieb §6.5 is that of `TL(R, δ)`, a different object.

## Previous findings

The previous review, of `5e20447`, had no finding. Its other remarks, for the record:

- C01 (trace of §2.1 without a provider) — partly repaired: "define Tr_A(a) as the symmetric-monoidal trace of left multiplication by a"; the Needs line is unchanged (C02 here).
- C02 (Lean statements are short consequences) — not repaired: `Suggested.lean` is unchanged (C03 here).
- C03 (`cocommutative` restates `IsCommComonObj`) — not repaired (C04 here).
- N01 (sentences on the provenance of a citation) — repaired: the three sentences are gone, and the Source line cites Deligne directly.
- N02 (form of the Lean and of the displays) — not repaired (N02 here).

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.1 composition, factor t per middle component; Deligne (8.3.2) | U=W=∅, V={v}, P=Q={{v}}; U={u}, V={v₁,v₂}, W={w} with blocks {u}, {v₁v₂}, {w} | first: `t·[∅]`, and in `k×k`: `ε∘η = 2 = t`; second: one part inside V, `t·[{u},{w}]`, as `ev∘δ = dim` | true; agrees with Deligne line 1533–1537 | none |
| 0.1 block action; Deligne (8.3.1), (8.3.3) | block with 2 lower, 1 upper vertex; block with 0 lower, 2 upper | `μ` then identity; unit then transposed `μ`, i.e. `δ = Δ∘η` | agrees with Deligne line 1525–1532, 1550–1555 | none |
| 0.1, 4.2 partition basis of `Hom(𝟙, X^n)` | n = 0, 1, 2, 3 | 1, 1, 2, 5 partitions = B_n; source has the basis in the proof of 8.3 (line 1521–1523), not in 8.9 (line 1654–1675) | true; locator wrong | C01 |
| 2.1 Deligne Proposition 8.3 as restated | hypotheses of 8.2 against lines 84–88 | dual exists; `dim = t` in `End(𝟙)`; commutative algebra; `Tr(xy)` a self-duality; target pseudo-abelian A-linear; morphisms isomorphisms | agrees with Deligne line 1501–1513 | none |
| 2.1 `μ∘c = η` (Deligne Lemma 8.8) | `k×k` with trace form; `A = 𝟙`; `A = 0`; dual numbers | `c = Σ eᵢ⊗eᵢ`, `μc = 1`; `1⊗1 ↦ 1`; `0 = 0`; dual numbers: trace pairing degenerate, hypothesis fails | true | none |
| 2.1 "the Frobenius identity then gives μ∘Δ = id" | general; `k×k` | `Δ(a) = a·c₁⊗c₂`, so `μΔ(a) = a·μ(c) = a`; `eᵢ ↦ eᵢ⊗eᵢ ↦ eᵢ` | true | none |
| 2.1 converse, `Tr_A = ε` for special Frobenius data | `k×k`; dual numbers with ε(1)=0, ε(x)=1 | `Tr(a) = ε(a·μ(c))`; `k×k`: `μc = 1`, `Tr(eᵢ) = 1 = ε(eᵢ)`; dual numbers: `μc = 2x`, `Tr(1) = 2 ≠ 0 = ε(1)` | true; the non-special model is excluded, as the Check says | C02 |
| 2.1 `ε∘η = t` under the trace formulation | `k×k`; `A = 𝟙` | `Tr(1) = dim A`: 2 and 1 | true | none |
| 4.1 kernel = negligible ideal, quotient ≃ `Rep_k(S_n)` (Deligne Theorem 6.2) | n = 0; n = 1; characteristic | n=0: `tr(id_X) = 0`, `tr(η∘ε) = 0`, X ↦ 0; n=1: `id − ηε` has traces `1−1`, `1−1`, image 0; source assumes characteristic 0 | true for the README's k; no provider | R01, R02 |

The rows for the untouched statements stand as in the previous review, of `5e20447`.

- Source locators checked against the text: 9, all in Deligne 2007 as read from the author's page (Theorem 6.2 at Deligne2007 line 1081; §8.1 and (8.1.1) at 1488–1498; §8.2 at 1501; Proposition 8.3 at 1511; (8.3.1)–(8.3.3) at 1525–1555; Lemma 8.4 at 1558; §§8.6–8.7 at 1579–1623; Lemma 8.8 at 1624; §8.9 at 1654). Eight agree; the partition basis is not at §8.9 (C01). The seeded sample falls in the change at §§0.1, 2.1, 4.1 and 4.2.
- Library declarations opened at the pin: `TauCeti.MonoidalIdeal`, `TauCeti.MonoidalQuotient`, `TauCeti.toMonoidalQuotient` (`TauCeti/CategoryTheory/Monoidal/Envelope/Quotient/Basic.lean`), `TauCeti.MorphismIdeal` (`TauCeti/CategoryTheory/Preadditive/MorphismIdeal/Basic.lean`); no general negligible ideal in Mathlib's category theory or in Tau Ceti outside the Temperley–Lieb files.
- Cross-roadmap citations resolved: 5 (table above), all on main; TemperleyLieb §§6.5 and 7.2 and DeligneAbelianEnvelopesAndTensorIdeals §0.3 read for R01 and R02.
- Automatic checks: all passed on this head; the dependency check is clean; nothing changed outside the folder.
- Elaboration: `Suggested.lean` is unchanged and elaborates with five `sorry` warnings and no other message; the comparison of elaborated types with the README stands as in the previous review.
- Headlines: unchanged; none is statable at the pins and the module docstring says so.
- Pull request text: the title fits; the description states this change (the Deligne locators, `Suggested.lean` and `metadata.toml` unchanged); its one wrong sentence is the §8.9 attribution (C01).

Source independence: changed passages only; 5 passages compared with 1 source (Deligne 2007 at (8.3.1), (8.3.2), §§8.1–8.2, Lemma 8.8, Theorem 6.2; the source is in French), none shared beyond a description of about eight words that the mathematics forces; largest share EGNO, 24 of about 48 locators; the diff adds, removes and reorders no layer, so the contents comparison stands: independent. Deligne 2002 was not read.

Research link: The four categories are those of Deligne–Milne 1982 and Deligne 2007; Layer 3 states results of Comes–Ostrik 2011 and Comes–Wilson 2012, Layer 4 the specializations to supergroups, and §4.2 the failure of the growth condition of Deligne 2002. Rests on the README's references and on EGNO §9.12, Comes–Ostrik, Comes–Wilson and Deligne 2007 as read.

Scope: mainstream mathematics — EGNO, Tensor Categories (AMS, 2015; Crossref); Comes–Ostrik, Advances in Math. 226 (2011) (arXiv record); Comes–Wilson, Representation Theory 16 (2012) (Crossref); Deligne, Moscow Math. J. 2 (2002) (Crossref); Deligne 2007, TIFR colloquium proceedings (its first page). No source is the pull request author's.

Scope check in full (no earlier report carries the line). Field: tensor categories and representation theory, mathematics. Published mathematics: the venues above, each verified as stated. Personal mathematics: the cited works are by Etingof, Gelaki, Nikshych, Ostrik, Deligne, Comes and Wilson; none matches the pull request's author, `jcguu95`, and the roadmap cites no manuscript or repository of the author's. Importance and fit: the interpolation categories are used by the literature on abelian envelopes and tensor ideals (Comes–Ostrik 2011 and its sequels); the lowest rung rests on Mathlib's `Mat_`, `Karoubi`, `MonObj` and Tau Ceti's `BrauerAlgebra`, trace and envelope files, which exist at the pins.

## Not verifiable

- Deligne, Catégories tensorielles (2002), Proposition 0.5 and the proof of 4.5: not opened; untouched by this change.
- The volume and page range of the published proceedings containing Deligne 2007: only the first page of the author's copy was read, which names the colloquium and not the publisher.

## Source issues

- **Misprint** in Deligne2007 at §8.9, printed page 42: the source says the displayed tensor product of the two codes carries the number (8.4.1), already used for the composition formula of Lemma 8.4; it should be a number of its own, such as (8.9.1); affects nothing.

## For the human reviewers

- **Licence / authorship.** The pull request's description states the text was written "aided by Muse Spark and Codex", that no Lean ran locally, and gives the contributor's e-mail address; the README does not carry that line.
