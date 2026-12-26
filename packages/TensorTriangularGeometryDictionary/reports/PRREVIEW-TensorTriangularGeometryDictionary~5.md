# Review of TensorTriangularGeometryDictionary (pull request #9149 at c66ed45)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `175337a`. The checks covered the corrected item 3.1(i), the stated product of R•_φ, the new Check, and the passages that use the sign function: the bimodule clause, 3.2(i), 4.2(ii) and the ±1 Check of 3.2. The corrected sign is right: naturality of the symmetry gives g·f = s(m, n)·(f·g), so the sign function 0.1 asks for is the scalar of the symmetry φ(n) ⊗ φ(m) → φ(m) ⊗ φ(n), as the head says. The new ℤ × ℤ example computes to the values stated, and the version on `main` fails on it whenever q² ≠ 1. There is no finding. One small correction concerns the wording of the new Check, and one format note concerns untouched text. Neither blocks, and there is no question for a human beyond the existing dependence on another author's open roadmap.

## C01 — The new Check says the symmetry φ(1, 0) ⊗ φ(0, 1) → φ(0, 1) ⊗ φ(1, 0) acts by q, but on k ⊗ k that symmetry is the identity

Read literally, the last sentence of the new Check is wrong. Every value of the family is k, and the symmetry of k ⊗ k in D(k) is the identity. A reader who checks the example by computing that symmetry gets 1, not q. The value q comes out only when the symmetry is read as an automorphism of φ(1, 1) through the two structure maps, as item (i) does: the result is μ_((0,1),(1,0)) ∘ β ∘ μ_((1,0),(0,1))⁻¹ = q^(1·1)/q^(0·0) = q. The Check is there to show that these two readings differ, so the sentence should say which one it means.

The Check is at line 548. The smallest repair: "while the symmetry φ(1, 0) ⊗ φ(0, 1) → φ(0, 1) ⊗ φ(1, 0), read through the structure maps as in (i), acts by q (on k ⊗ k itself it is the identity)."

## N01 — Untouched text: README 8.1(v) states the Koszul vanishing criterion for one element and uses it for an ideal

This was carried over from the earlier reviews, and the pull request does not touch this text. At line 1168, "Hom*(c//r, z) and Hom*(c, z//r) both vanish exactly when r acts invertibly on Hom*(c, z)" is stated for one element r. It is then used for z//a with a finitely generated. Adding "by induction on the generators of a" would say how. This is for a separate pull request.

## Previous findings

- The previous report reviewed the pull request that added this roadmap. It had no R-numbered finding.
- Its C01 was about the description of that earlier pull request. It does not apply to this pull request's text.
- Its N01 (format note) is not repaired. README lines 1168–1170 still read "Hom*(c//r, z) and Hom*(c, z//r) both vanish exactly when r acts invertibly on Hom*(c, z), so by (ii) z is L_V-local exactly when z//a = 0". It is written again above as N01, on untouched text.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.1 product: f·g is 1 ≅ 1 ⊗ 1, then f ⊗ g, then μ_(m,n) | constant family u = 1 with unitors; the Check's ℤ × ℤ family, c(m, n) = q^(bc) | constant: tᵃ·tᵇ = t^(a+b). Cocycle: bc + (b+d)e = de + b(c+e); c(0, n) = c(m, 0) = 1 | associative and unital | none |
| 3.1(i): f·g = ε_φ(m, n)·(g·f), with ε_φ the scalar of β: φ(n)⊗φ(m) → φ(m)⊗φ(n) through μ | naturality β∘(f⊗g) = (g⊗f)∘β_(1,1), β_(1,1) = id; family m = (1,0), n = (0,1) | g·f = μ_(n,m)βμ_(m,n)⁻¹·(f·g). x·y = 1, y·x = q, ε_φ = q⁻¹, and q⁻¹·q = 1 | holds | none |
| 3.1(i) on `main`: ε_φ the scalar of β: φ(m)⊗φ(n) → φ(n)⊗φ(m) | same family, q = 2 over ℚ | gives ε = 2, so ε·(y·x) = 4 ≠ 1 = x·y | false on `main`, repaired here | none |
| (i): "the inverse of the opposite scalar; the two agree when it has square 1" | symmetric K, β_(Y,X) = β_(X,Y)⁻¹; q = 1, −1, 2 | q⁻¹ against q: 1 = 1, −1 = −1, 1/2 ≠ 2 | holds | none |
| (i): ε_φ is a sign function of 0.1 | hexagon; the Check's family | ε((a,b),(c,d)) = q^(bc−ad), bilinear; ε(m,n)ε(n,m) = q⁰ = 1; ε((2,0),(0,1)) = q⁻² = ε((1,0),(0,1))² | holds | none |
| (i): for powers of u, ε_φ(m, n) = ε_u^(mn) (Balmer2010 Prop 3.3(d)–(e)) | u = Σ1 in D(k); u = 1 | ε_u = −1: ε(1,1) = −1, ε(1,2) = 1, ε(−1,1) = −1. ε_u² = 1 (Remark 2.7), so inversion changes nothing | holds | none |
| (i) bimodule clause: left and right actions agree up to ε_φ (affected) | Balmer's right action of Prop 3.3(a), any φ; x = y = 1 | hexagon: f·h = μ_(m,n)β_(φn,φm)μ_(n,m)⁻¹·(h·f) = ε_φ(m,n)·(h·f); at x = y = 1 this is (i) | holds with the corrected ε_φ | none |
| new Check of 3.1 | q = 1, −1, 2 over ℚ; k = 𝔽₂ (forces q = 1) | x·y = q^(0·0) = 1, y·x = q^(1·1) = q; read through μ the symmetry is q/1 = q; on k ⊗ k it is 1 | values right; wording | C01 |
| 3.2(i): ρ_φ(P) homogeneous prime via ε-commutativity (affected) | any unit-valued sign; the Check's family | the argument needs only that ε_φ is a unit-valued sign function; replacing ε_φ by its inverse changes no ideal | unaffected | none |
| 4.2(ii) and the 3.2 Check: "ε_φ takes values ±1" (affected) | ε against ε⁻¹ | ±1 is fixed by inversion; s² central since ε(2m, n) = ε(m, n)² = 1 | unaffected | none |
| Description: the library's `braidingSign` agrees with the corrected item | Tau Ceti 6db2d71: the definition and module text of `braidingSign`; its example with cocycle q^(m.1·n.2) | `braidingSign` = scalar of μ_(m,n)∘β_(φm,φn)⁻¹∘μ_(n,m)⁻¹ = README ε_φ; example sign q^(m.1n.2 − m.2n.1), the transposed cocycle | agrees | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | LocalizationOfDGCategories §0.3 | yes, at the head of its open pull request | yes: the graded centre Z*(T) of a triangulated category, acting on graded Hom modules with the sign (−1)^(n·\|f\|) | used by 3.1(iii), untouched; that roadmap is not on main yet (see the human reviewers) |
| 3.1 | HopfologicalAlgebra §2.2 | yes, on main | yes: the stable category with its tensor product, symmetric monoidal for cocommutative H (k[ℤ/2] is) | for a Check, untouched |

- Downstream use: 3.2(i) for families, "ρ_φ(P) is a homogeneous prime of R•_φ". It has 4 clauses, each with a provider: the graded ring R•_φ → 3.1 (the product, now stated); its sign function → 3.1(i); the homogeneous spectrum of an ε-commutative ring → 0.1; cones and ⊗-nilpotence → 2.1 and 3.1(ii).
- Source locators checked against the text: 18, all as stated.
  - Balmer2010: Def 2.1, Prop 2.2, Remark 2.7, Prop 2.13, Thm 2.15, Prop 2.16, Notation 3.1, Def 3.2, Prop 3.3(a)–(e), Remark 3.4, pp. 7–11 (Balmer2010 lines 324–361, 434–435, 484, 500, 520–605).
  - BalmerGallauer2025: Def 12.3, Remark 12.8, Def 12.16 (lines 2235, 2326, 2459).
  - DellAmbrogioStevenson2014: Def 3.1, Examples 3.2 (lines 1443–1453).
  - BensonIyengarKrause2008 §8 and BensonIyengarKrause2011 §7 (lines 1178, 931).
- Library declarations opened at the pin f98bd9c3:
  - `TauCeti.scalar_comm` (`TauCeti/CategoryTheory/Monoidal/Scalar.lean`) and `CategoryTheory.MonoidalCategory.tensorRightHomEquivOfIso` (`TauCeti/CategoryTheory/Monoidal/InvertibleObject.lean`).
  - Nothing named `GradedCentralRing` or `braidingSign` exists at the pin, so 3.1(i) has no declaration to name, and the module docstring's "no graded ring structure on ⨁ₘ Hom(𝟙, φ(m))" still holds.
  - Read for the description only, at Tau Ceti 6db2d71 (after the pin): `GradedCentralRing/Commutativity.lean` and the quantum-torus example file.
- Automatic checks: all pass at this head.
  - Dependency check: `depcheck: 148 roadmaps, 761 edges, 0 problem(s)`.
  - Section check: `sections: 0 finding(s) against 175337ab88ad (CYCLE, UNRESOLVED and HELD block)`.
  - `Suggested.lean`, unchanged, elaborates with four `sorry` warnings and nothing else.
- Fingerprints: the record and the check both read §3.1 as `strengthened`. That is right: ε_φ is replaced by its inverse and the product is stated, so the item asks for a different statement.
- Record and files: no layer, item or heading is removed or renumbered (the README at `175337a` against the head). Outside the folder, the only change is the pull request's own fingerprint record. `metadata.toml` has `core = true` (math.CT).
- Personal mathematics: the authors of the README's sources (Balmer, Dell'Ambrogio, Stevenson, Favi, Gallauer, Barthel, Heard, Sanders, Benson, Iyengar, Krause and others) do not include the pull request's author. The new Check is an example, not a target.
- Filed text: none found.

Overlap check: read LocalizationOfDGCategories (open), TriangulatedGenerationAndDecompositionsDictionary (open), GeneralAlgebraicKTheoryPartII and ChromaticHomotopyTheory (main). The changed object, the graded ring of a family of invertible objects and its sign function, appears in no other roadmap's README on main or at the open heads. The graded centre stays with LocalizationOfDGCategories §0.3 and is cited. The other two open pull requests that change this roadmap leave §3.1 as on main: one changes only a library file name at line 1524, the other nothing in this README. Nothing shared.
Source independence: changed passages only. 5 passages were compared with Balmer2010 (Remark 2.7, Notation 3.1, Def 3.2, Prop 3.3, Remark 3.4) and with the Tau Ceti module text the description cites. The longest shared run is 4 words ("left and right actions", in wording unchanged from `main`). Largest share: Balmer2010, 28 of about 246 locators, as in the earlier full reviews. No layer is added, removed or reordered, so the arrangement was not compared again.
Research link: §3.1's graded ring of a family of invertible objects is the twisted cohomology ring through which Balmer–Gallauer 2025 (Def 12.16, Prop 13.4) compute the spectrum of permutation modules. It also carries Balmer 2010's graded comparison map (Def 5.1, Thm 5.3). This rests on the README's Downstream consumers and on BalmerGallauer2025 and Balmer2010, both read.
Scope: mainstream mathematics — tensor-triangular geometry. The corrected §3.1 rests on Balmer, J. Reine Angew. Math. 588 (2005) and Algebr. Geom. Topol. 10 (2010), and on Dell'Ambrogio–Stevenson, Appl. Categ. Structures 22 (2014). The venues were read in the bibliographies of the cached Balmer2010, DellAmbrogioStevenson2014, BalmerFavi2011 and later papers. The change is a correction and adds no target.

## Not verifiable

- LocalizationOfDGCategories §0.3 was read at the current head of another author's open pull request and can change before it merges.
- The jobs-board triage the description cites, and its generated merge-order chain before LocalizationOfDGCategories, were not checked.

## Source issues

- none

## For the human reviewers

- 3.1(iii), and through it 8.1 and a Check of 4.1, cite LocalizationOfDGCategories §0.3. That roadmap exists only in another author's open pull request, which the description lists as merging first.
