# Review of TensorTriangularGeometryDictionary (pull request #9149 at c66ed45)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `175337a`. The checks covered the stated product of R•_φ, the corrected item 3.1(i), the new Check, and the passages that use the sign function (the bimodule clause, 3.2(i), the ±1 Check of 3.2 and 4.2(ii)). The correction is right: naturality of the symmetry gives g·f = s(m, n)·(f·g), with s(m, n) the scalar of the symmetry φ(m) ⊗ φ(n) → φ(n) ⊗ φ(m), so the sign function that 0.1 asks for is the scalar of the opposite symmetry, as the head says, and the text on `main` fails on the new example whenever q² ≠ 1. There is no finding. One small correction (the wording of the new Check) and one format note on untouched text remain, neither blocking; nothing is left for a human beyond the existing dependence on another author's open roadmap.

## C01 — The new Check says the symmetry φ(1, 0) ⊗ φ(0, 1) → φ(0, 1) ⊗ φ(1, 0) acts by q, but on k ⊗ k that symmetry is the identity

A reader who verifies the example by computing the symmetry of k ⊗ k in D(k) gets 1, not q, because every value of the family is k. The value q appears only when the symmetry is read as an automorphism of φ(1, 1) through the two structure maps, as item (i) does: μ_((0,1),(1,0)) ∘ β ∘ μ_((1,0),(0,1))⁻¹ = q^(1·1)·1·q^(−0·0) = q. The Check exists to separate the two scalars, so its last sentence should say which reading it uses.

The sentence is the last one of the Check on the ℤ × ℤ-family in 3.1, line 548. The smallest change: "while the symmetry φ(1, 0) ⊗ φ(0, 1) → φ(0, 1) ⊗ φ(1, 0), read through the structure maps as in (i), acts by q."

## N01 — Untouched text: README 8.1(v) states the Koszul vanishing criterion for one element and uses it for an ideal

At lines 1168–1170, "Hom*(c//r, z) and Hom*(c, z//r) both vanish exactly when r acts invertibly on Hom*(c, z)" is stated for one element r and then used for z//a with a finitely generated. The words "by induction on the generators of a" would say how. The pull request does not touch this text; it is for a separate pull request.

## Previous findings

- The previous review of this head had no finding.
- Its C01 (the last sentence of the new Check) is not repaired: line 548 still reads "while the symmetry φ(1, 0) ⊗ φ(0, 1) → φ(0, 1) ⊗ φ(1, 0) acts by q". It is C01 above.
- Its N01 (untouched text, 8.1(v)) is not repaired: lines 1168–1170 are as quoted above. It is N01 above.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.1 product: f·g is 1 ≅ 1 ⊗ 1, then f ⊗ g, then μ_(m,n) | the Check's family, μ((a,b),(c,d)) = q^(bc), third degree (e,f) | associativity: bc + (b+d)e = de + b(c+e); units: μ(0, n) = μ(m, 0) = q⁰ = 1 | associative, unital; agrees with Balmer2010 Prop 3.3(a)–(b) at a = b = 1 | none |
| 3.1(i): f·g = ε_φ(m, n)·(g·f), ε_φ the scalar of β: φ(n)⊗φ(m) → φ(m)⊗φ(n) through μ | β(f⊗g) = (g⊗f)β_(1,1), β_(1,1) = id; m = (1,0), n = (0,1) | g·f = μ_(n,m)β_(φm,φn)μ_(m,n)⁻¹·(f·g); x·y = 1, y·x = q, ε_φ = q⁻¹, q⁻¹·q = 1 | holds | none |
| 3.1(i) as on `main`: ε_φ the scalar of β: φ(m)⊗φ(n) → φ(n)⊗φ(m) | same family, q = 2 over ℚ | ε = 2, ε·(y·x) = 4 ≠ 1 = x·y | false on `main`; repaired at the head | none |
| (i): "inverse of the opposite scalar; the two agree when it has square 1" | β_(Y,X) = β_(X,Y)⁻¹; q = 1, −1, 2 | q⁻¹ against q: 1 = 1, −1 = −1, 1/2 ≠ 2 | holds | none |
| (i): ε_φ is a sign function of 0.1 | the Check's family, general degrees | ε((a,b),(c,d)) = q^(bc − ad): bimultiplicative; ε(m,n)·ε(n,m) = q⁰ = 1; ε(m,m) = 1 | holds | none |
| (i): powers of u, ε_φ(m, n) = ε_u^(mn) (Balmer2010 Prop 3.3(d)–(e)) | u = Σ1 in D(k); u = 1 | ε_u = −1: ε(1,1) = −1, ε(1,2) = 1; ε_u² = 1 (Remark 2.7), so ε_u^(mn) equals its inverse | holds | none |
| (i) bimodule clause (affected) | x = y = 1; Balmer2010 Prop 3.3(d) | at x = y = 1 the clause is (i) itself; Prop 3.3(d) reads f·g = ε_u^(ij)·g·f, same side as 0.1 | holds with the corrected ε_φ | none |
| new Check of 3.1 | q = 1, −1, 2; k = 𝔽₂ (q = 1 forced) | x·y = q^(0·0) = 1; y·x = q^(1·1) = q; symmetry through μ: q; symmetry on k ⊗ k: 1 | values right; last sentence ambiguous | C01 |
| 3.2(i), 3.2 Check "ε_φ takes values ±1", 4.2(ii) (affected) | ε against ε⁻¹ | the homogeneous ideals are the same for ε and ε⁻¹; ±1 is fixed by inversion; ε(2m, n) = ε(m, n)² = 1 | unaffected | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | LocalizationOfDGCategories §0.3 | yes, at the head of its open pull request; not on main | yes: the graded centre Z*(T) of a triangulated category acting on graded Hom modules, with the sign (−1)^(n\|f\|) | used by 3.1(iii), untouched by this change |
| 3.1 | HopfologicalAlgebra §2.2 | yes, on main | yes: the stable category H-StMod with its descended tensor product | used by a Check, untouched |

- Downstream use: 3.2(i) for families, "ρ_φ(P) is a homogeneous prime of R•_φ", 4 clauses: the graded ring R•_φ → 3.1 (the product, now stated); its sign function → 3.1(i); the homogeneous spectrum of an ε-commutative ring → 0.1; cones and ⊗-nilpotence → 2.1 and 3.1(ii).
- Source locators: the seeded sample meets the change only in 3.1. Read in the text: Balmer2010 Def 2.1, Prop 2.2, Remark 2.7, Notation 3.1, Def 3.2, Prop 3.3(a)–(e), Remark 3.4 (Balmer2010 lines 324–361, 520–607), all as cited. Located at their numbers, statements not reread: Balmer2010 Prop 2.13, Thm 2.15, Prop 2.16; BalmerGallauer2025 12.3, 12.8, 12.16, 13.4; DellAmbrogioStevenson2014 Examples 3.2, Thm 3.10.
- Library at the pin (Tau Ceti f98bd9c3): no declaration named `GradedCentralRing` or `braidingSign`, so 3.1(i) has no declaration to name and `Suggested.lean` rightly does not pin ε_φ.
- Automatic checks, run again at this head: `depcheck: 144 roadmaps, 741 edges, 0 problem(s)`; `sections: 0 finding(s) against 175337ab88ad (CYCLE, UNRESOLVED and HELD block)`; `Suggested.lean` (unchanged) elaborates with four `sorry` warnings and nothing else.
- Fingerprints: the record and the check both read §3.1 as `strengthened`; right, since ε_φ is replaced by its inverse and the product is now part of the statement.
- Record: no layer, item or heading removed or renumbered; outside the folder only the pull request's own fingerprint record changes; `metadata.toml` keeps `core = true`. The description's prose agrees with the diff (one section, no Lean change, the three listed edits).
- Filed text: none found.

Overlap check: read LocalizationOfDGCategories (open), TriangulatedGenerationAndDecompositionsDictionary (open), ChromaticHomotopyTheory and GeneralAlgebraicKTheoryPartII (main); nothing shared. The graded ring of a family of invertible objects and its sign function appear in no other roadmap on main; the graded centre stays with LocalizationOfDGCategories §0.3 and is cited. The two other open pull requests that change this roadmap merge cleanly with this one.
Source independence: changed passages only; 4 passages (the product sentence, item (i), the bimodule clause, the new Check) compared with 1 source, Balmer2010 (Remark 2.7, Notation 3.1, Def 3.2, Prop 3.3, Remark 3.4), none shared beyond the phrase "left and right actions"; largest share Balmer2010, as in the full reviews; no layer added, removed or reordered, so the arrangement was not compared again.
Research link: §3.1's graded ring of a family of invertible objects is the twisted cohomology ring through which Balmer–Gallauer 2025 (Def 12.16, Prop 13.4) compute the spectrum of permutation modules, and it carries Balmer 2010's graded comparison map (Def 5.1, Thm 5.3). This rests on the README's Downstream consumers and on those two sources.
Scope: mainstream mathematics — tensor-triangular geometry. The corrected §3.1 rests on Balmer, J. Reine Angew. Math. 588 (2005) and Algebr. Geom. Topol. 10 (2010), and on Dell'Ambrogio–Stevenson, Appl. Categ. Structures 22 (2014). The venues were read in the bibliographies of the cached Balmer2010, DellAmbrogioStevenson2014, BalmerFavi2011 and later papers. The change is a correction and adds no target.

## Not verifiable

- The description's statement about the library's `braidingSign` concerns a Tau Ceti commit later than the pin; it was not opened in this round.
- LocalizationOfDGCategories §0.3 was read at the current head of another author's open pull request and can change before it merges.
- The jobs-board triage the description cites was not checked.

## Source issues

- none

## For the human reviewers

- 3.1(iii), and through it 8.1 and a Check of 4.1, cite LocalizationOfDGCategories §0.3, a roadmap that exists only in another author's open pull request; the description lists it as merging first. This is as on `main` and is not changed here.
