# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #5289 at cc87d72)

**Verdict:** accepted

**Summary.** An incremental re-review of the 26 lines changed since `06d96a8`, and a check of the title and description against this head. The change repairs the two carried corrections: the overview and the statements of §§RD.2.31–RD.2.33 now give the domain of NoncommutativeAndEquivariantIwasawa §F.6.2 as perfect `k` with an overconvergent lift, which is what that section states, and the eight citations quote the headings of §§F.6.1–F.6.2 as they are. The description now reports both, and the Berthelot–Breen–Messing citation of §RD.7.23. No finding; one small correction and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The overview says the roadmap extends the supplier's theorem to "general Frobenius lifts", but its Frobenius lifts are exactly the supplier's overconvergent ones

A reader of the rewritten overview sentence (lines 51–52: "this roadmap extends that theorem to imperfect residue fields and general Frobenius lifts") expects a class of lifts that NoncommutativeAndEquivariantIwasawa §F.6.2 does not cover, and finds none. §RD.0.5 defines a Frobenius lift by `σ(t) ∈ R^int` and `σ(t) − t^q ∈ π·R^int`, over a `σ_K` reducing to the `q`-power map, `q = p^a`; §F.6.2 takes a lift with `b = φ(u) ∈ R_C^int`, `b − u^q ∈ ϖ_C R_C^int`, over a valuation-preserving `σ_C` reducing to the `q`-power map, `q = p^a`, and `σ_K` preserves the valuation (`σ_K(π)^e = σ_K(p·unit) = p·unit`). The two classes coincide: for perfect `k` the supplier's theorem is already the full statement, and the extension is in the residue field alone. The restriction to powers of a `p`-power lift is that of Kedlaya's 2004 paper, not of the supplier, which rests on *Slope filtrations revisited*.

The same wording stands in untouched text that the changed sentences sit beside: "extends it to arbitrary `k` and arbitrary lifts" at the end of the statement of §RD.2.31 (line 4503), and "or general Frobenius lifts" in its proof sketch (line 4513); the clause "and `σ` is overconvergent" in the three changed sentences is then always satisfied. The overview would be exact as "this roadmap extends that theorem to imperfect residue fields"; alternatively, say which lifts are meant.

## N01 — Step 3 of the proof sketch of §RD.7.23 is not a step of the proof

Carried over (line 14016). It records what Katz–Messing's Theorem 2 does not give; it would read better as a remark after the sketch, so that the route has two steps.

## Questions for the author

- §RD.5.118 rests on de Jong's Proposition 6.4, which I could not read (behind a paywall; no cached text quotes it). Does it assume a perfect or an algebraically closed residue field, and does it allow any Frobenius lift preserving `O_K[[t]]`, as the unit does? Unchanged since the previous two reviews.

## Previous findings

The previous review (of `06d96a8`) had no finding; its other remarks, one by one:

- C01 — repaired: the description now says of Berthelot–Breen–Messing's Théorème 2.5.6 and Proposition 3.3.7 that they are cited by locator alone and that "Panny–Robert–Sferlazza, Appendix B, quotes that chain of isomorphisms with these two locators".
- C02 — repaired: line 53 reads "for perfect `k` and an overconvergent lift"; §§RD.2.31–RD.2.33 read "When `k` is perfect and `φ` is overconvergent" (lines 4503, 4536, 4556). The repair's wording on lifts is C01 above.
- C03 — repaired: the eight lines (191, 3843, 4184, 4341, 4523, 4545, 4568, 14739) quote "*Field Robba and étale realization*" and "*Field slopes and local monodromy*", the supplier's headings on main.
- N01 — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| §RD.2.31, closing sentence: supplier's domain is perfect `k`, overconvergent `φ` | `K = W(𝔽̄_p)[1/p]`, `φ(u) = u^p`, `φ(e₁)=e₁`, `φ(e₂)=pe₂`, `∇e₂ = e₁ du/u` | Old clause (`K` finite over `ℚ_p`) excludes it; §F.6.2 covers it (perfect `k_C`); filtration `⟨e₁⟩ ⊂ M`, quotients horizontal, `L = k((t))` | New clause agrees with §F.6.2; none |
| §RD.2.31, the part left to this roadmap | `k = 𝔽_p(s)`, imperfect | §F.6.2 proves horizontality and quasi-unipotence "for perfect residue fields" only; its own Check says the imperfect case needs nearly finite separable covers | Extension via §RD.2.30 is this roadmap's own; none |
| §RD.2.32, closing sentence: `m = 0` for perfect `k` | `k` perfect | `k₀ = k^{q^{−m}} = k` for every `m`; Kedlaya-LMT Theorem 6.12(f): cover separable when `k` is perfect; `K₀ = K` | `m = 0`, as the sentence says; none |
| §RD.2.33, closing sentence: logarithmic horizontal basis | the module of row 1 | `∇(e₂ − log(u)e₁) = e₁ du/u − (du/u)e₁ = 0`; basis `e₁, e₂ − log(u)e₁` over `R_log`; §F.6.2's Check has the same basis | Agree; none |
| Overview, lines 51–52: "general Frobenius lifts" | §RD.0.5's lifts against §F.6.2's; `b = u^p + Σ pⁿu^{−pⁿ}` | Same two conditions on `σ(t)`; `v(σ_K(π)) = v(π)`; for `b`, `p^{−n}ρ^{−pⁿ} → ∞`, so `b ∉ R^int`: excluded on both sides | Classes coincide; C01 |
| Eight quoted headings of §§F.6.1–F.6.2 | supplier README on main and at this head | "F.6.1 Field Robba and étale realization", "F.6.2 Field slopes and local monodromy" in both | Match; none |

The rows for untouched statements stand as in the previous review, of `06d96a8`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.0.1 | NoncommutativeAndEquivariantIwasawa §F.6.1 *Field Robba and étale realization* | yes, on main | yes: Robba, bounded, integral and Amice carriers over every complete discretely valued field of characteristic 0, any residue field | title corrected |
| §RD.2.20 | NoncommutativeAndEquivariantIwasawa §F.6.1 | yes | yes: Cohen-ring étale equivalence for every field of characteristic `p`; Frobenius-fixed bases and finite-level descent for finite coefficient fields | title corrected |
| §RD.2.25 | NoncommutativeAndEquivariantIwasawa §F.6.1 | yes | yes: completed-Amice equivalence with the fixed field of residue field `𝔽_q` and equal value group; Cohen-ring equivalence | title corrected |
| §RD.2.7 | NoncommutativeAndEquivariantIwasawa §F.6.2 *Field slopes and local monodromy* | yes | yes: unique slope filtration and descent of pure modules, arbitrary residue field, overconvergent lift | title corrected |
| §RD.2.31 | NoncommutativeAndEquivariantIwasawa §F.6.2 | yes | yes: horizontality of the filtration and of the pure models, quasi-unipotence, for perfect residue fields | statement now gives this domain |
| §RD.2.32 | NoncommutativeAndEquivariantIwasawa §F.6.2 | yes | yes: a finite separable residue cover lifted to an integral finite étale Robba extension makes the module unipotent | statement now gives this domain |
| §RD.2.33 | NoncommutativeAndEquivariantIwasawa §F.6.2 | yes | yes: adjoining the logarithm gives a full horizontal basis | statement now gives this domain |

- Source locators checked against a text: 4, all beside changed sentences (Kedlaya-LMT line 127, Theorem 1.1; line 3277, Theorem 6.12; line 3362, Theorem 6.13; Kedlaya-Finiteness line 1075, Theorem 5.1.2 and its proof). The seeded sample names only kinds of statement; the three theorems the change touches were checked.
- Library declarations opened at the pin: none (the change names no declaration; `Suggested.lean` is unchanged).
- Cross-roadmap citations resolved: 7 (table), against NoncommutativeAndEquivariantIwasawa on main, which this pull request does not change; 3 consumer citations in KloostermanSheavesAndBesselIsocrystals named by the description (§§RD.3.54, RD.6.99).
- Record: 8 layers at the merge base and at the head; 0 headings removed, 6 added; this change adds or removes no heading.
- Title and description against the head: 35 new units in 12 suppliers (the table sums to 35; this folder's six are the six headings added); 24 README files and 4 `Suggested.lean` files changed, as stated; the sentence on this folder's overview, §§RD.2.31–RD.2.33 and the eight citations is true of the head; §RD.6.97 step 3 and §RD.5.40(a) are as the note on statements made twice says; AbelianSchemesAndArithmeticModuliPartII is first cited here by §RD.7.23 (0 occurrences at the merge base).
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error.
- Dependency check output: "depcheck: 36 roadmaps, 169 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Files changed outside the folder: only the roadmap folders the pull request names as its own; none outside `TauCetiRoadmap/`. Two other open pull requests conflict with this one in other folders (AdicCoefficientsAndComparisonsPartII, AutomorphicCongruences, CstConjectureForDaggerVarieties), not in this one; two other open pull requests also add AlgebraicModuliForArithmeticGeometry §7.10.3, and the second to merge renumbers its addition and its citations, as the description says.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main); nothing shared.

Source independence: changed passages only; 4 passages (the overview sentence and the closing sentences of §§RD.2.31–RD.2.33) compared with 2 sources (Kedlaya-LMT, Kedlaya-Finiteness), none shared; the other changed lines are section titles of another roadmap; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (2001–2005); the new units supply results of Drinfeld–Kedlaya (2017), Abe–Esnault (2019), André (2002) and de Jong (1998) to the Bessel-isocrystal, potential-automorphy and pro-étale roadmaps that cite them. Rests on the README and the three sources read.

## Not verifiable

- Berthelot–Breen–Messing, Théorème 2.5.6 and Proposition 3.3.7 (step 1 of §RD.7.23): behind the publisher's paywall; unchanged since the previous review.
- de Jong, *Homomorphisms of Barsotti–Tate groups and crystals in positive characteristic*, Proposition 6.4 (§RD.5.118): behind the publisher's paywall, cited by locator alone; not read.
- The description was read in full on the pull request's page; the part beyond the quoted cut was checked only where it speaks of this folder.

## Source issues

- none

## For the human reviewers

- none
