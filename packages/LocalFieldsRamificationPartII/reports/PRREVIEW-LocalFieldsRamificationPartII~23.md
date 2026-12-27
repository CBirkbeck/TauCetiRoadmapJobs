# Review of LocalFieldsRamificationPartII (pull request #9181 at 2a39658)
**Verdict:** accepted

**Summary.** An incremental re-review of the 37 lines changed since `7699a7e`, with the title and description read against this head. The change repairs three small corrections of the previous review: §5.7(b) now names Tau Ceti's `AddMonoidAlgebra.gaussNorm_mul` as its real-valued, weight-zero case, the README's lists record §5.7, and the route of (c) applies Teissier's Proposition 3.5 over the residue field. Each added sentence was checked against the pinned libraries, the source and the citing roadmaps, and all hold. Accepted, with three small corrections (one on the description) and two format notes, none blocking; one question for the author; nothing for a human to decide.

## C01 — The description says nothing else changes in the supplier folders, but this folder now also records §5.7 in its own lists

The description lists, for DefectOfValuedFields and SaturationAndQuantifierElimination, the list lines the pull request adds beside the new sections, and ends "Nothing else in those folders changes." For LocalFieldsRamificationPartII it names only the new section and the one theorem appended to `Suggested.lean`. At this head the folder also gains: one sentence in the Dependencies of Layer 5 naming what §5.7 uses; two entries under `## Downstream consumers` (ResolutionInPositiveCharacteristicPartII and DefectOfValuedFields §2.7); an entry under `### From Mathlib` (`AddMonoidAlgebra`, `UniqueSums`) and one under `### From Tau Ceti` (`Valuation.gauss`, `Valuation.le_gauss_iff`, `AddMonoidAlgebra.gaussNorm_mul`); and the reference **Tei03**. A sentence beside the two on the other folders would make the paragraph true, for instance: "LocalFieldsRamificationPartII also names what §5.7 uses in the Dependencies of its Layer 5 and in its supplier contracts, names this roadmap and DefectOfValuedFields §2.7 among its downstream consumers, and adds Teissier 2003 to its references."

## C02 — Two other open pull requests also add a §5.7 at the end of Layer 5

#8690 adds §5.7 *Overrings and convex subgroups* and #9170 adds §5.7 *The graded ring of a valuation and Gauss valuations*. The second to merge renumbers its addition and its citations; for this pull request those now include the new mentions of §5.7 in this README's Layer 5 Dependencies, downstream consumers and supplier contracts, besides the citations in DefectOfValuedFields and ResolutionInPositiveCharacteristicPartII. The description says so already for the two other folders.

## C03 — Untouched text: README, §2.1, §§3.4–3.5 and the supplier contracts (lines 593, 1035, 1039, 1067, 1965, 1969, 2034) keep three supplier gaps inherited from main

They are `gap:source-side-fpqc-descent` and `gap:source-side-etale-descent` under "What SchemeAndStackFoundations must provide" (EGA IV 17.7.5(iv) and 17.7.7), and `gap:char-p-galois-h2-vanishing` under "What ProfiniteCohomology must provide". Both suppliers are on main. A separate pull request would state each as a new section at the end of SchemeAndStackFoundations Layer 1 and of ProfiniteCohomology Layer 9 and cite it, or state it in this roadmap. This does not block.

## N01 — In (b), `χ` and `γ` each name two objects

`χ` is the basis `χ^m` of `A[M]` (line 1415) and the injective map `χ : M → Γ` of the graded-domain sentence (line 1431); `γ` is a degree in `in_γ` and the weight `γ : M → Γ`. Other letters for the map and the weight would avoid the clash.

## N02 — The README does not name `exists_gaussValuation_addMonoidAlgebra`

The declaration this pull request adds to `Suggested.lean` appears nowhere in the README; (b) could name it.

## Questions for the author

- Which statement uses clause (c) of §5.7? The new consumer entries (lines 1653–1657) name (a) and the graded-domain clause of (b) only, and that agrees with the Needs lines I read in ResolutionInPositiveCharacteristicPartII (2.2, 7.4, 3.3) and DefectOfValuedFields §2.7; yet ResolutionInPositiveCharacteristicPartII's summary of suppliers (its line 31) says it takes clauses (a)–(c). If a roadmap needs (c), would you name it among the downstream consumers? What stopped me: I found no citation of §5.7(c) in the roadmaps on main or at the open heads I can read.

## Previous findings

The previous review, of `7699a7e`, had no finding (no P1 or P2). Its remarks at this head:

- C01 (`AddMonoidAlgebra.gaussNorm_mul` uncited) — repaired: "`v_0` is minus the logarithm of the Gauss norm `max_m |a_m|`, and its multiplicativity is Tau Ceti's `AddMonoidAlgebra.gaussNorm_mul`"; the Needs line lists it.
- C02 (lists do not record §5.7) — repaired: two consumer entries, `AddMonoidAlgebra` and `UniqueSums` under Mathlib, the three Tau Ceti declarations, **Tei03** in the references, a sentence in the Layer 5 Dependencies.
- C03 (Teissier Proposition 3.5 over the residue field) — repaired: "gives `trdeg_(κ_v) gr_v K = rr(Γ_v)` over its residue field `κ_v`; additivity of transcendence degree over `k ⊆ κ_v` adds `trdeg_k κ_v`".
- C04 (two adders of §5.7) — still holds: C02 here.
- C05 (inherited gaps, untouched text) — not repaired, and not this pull request's to repair: C03 here.
- N01, N02 — not repaired; repeated.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| (b), new sentence: `v_0 = −log` of the Gauss norm, multiplicative by `AddMonoidAlgebra.gaussNorm_mul` | `ℚ` 3-adic, `M = ℕ`, `f = 3 + X`, `g = 3 − X`; trivial absolute value, `M = ℤ/2` | norms `1`, `1`; `fg = 9 − X²`, `max(1/9, 1) = 1 = 1·1`; `v_0`: `0 = 0 + 0`. `ℤ/2`: `(1+χ)(1−χ) = 0`, norm `0 ≠ 1`, no unique sums | holds; declaration has `[Add M] [UniqueSums M]`, `IsNonarchimedean v`, `v : AbsoluteValue R ℝ` | none |
| (b), "so that `v` has zero support" | absolute value on a ring | `|a| = 0` only for `a = 0`, so `−log|a| = ∞` only at `0` | holds | none |
| route of (c), Teissier Proposition 3.5 over `κ_v`, then additivity | `k(t)` `t`-adic; `k(s,t)`, `t`-adic over `k(s)` | `κ_v = k`: `1 = rr(ℤ)`, plus `0`, total `1 = trdeg_k K`; `κ_v = k(s)`: `gr = k(s)[τ^±1]`, `1` over `κ_v`, plus `1`, total `2` | holds; proposition is over the residue field of the ring | none |
| `### From Tau Ceti`: `Valuation.le_gauss_iff` as stated | declaration at the pin | `(∀ p, w p ≤ v.gauss r p) ↔ (∀ a, w (C a) ≤ v a) ∧ w X ≤ r` | README sentence matches | none |
| `### From Mathlib`: `UniqueSums` as stated | class at the pin; `ℤ/2`, `S = T = {0, 1}` | every nonempty finite `A`, `B` have `a0`, `b0` with `UniqueAdd`; in `ℤ/2` sums `0, 1, 1, 0`, none unique | README sentence matches | none |
| consumer entries for §5.7 | ResolutionInPositiveCharacteristicPartII 2.2, 7.4, 3.3; DefectOfValuedFields §2.7 | 2.2 Needs cites §5.7, Dependencies the graded-domain clause of (b); 7.4 compares with its minimality; 3.3 uses DefectOfValuedFields §2.7(a), which cites §5.7(a) | entries true | none |

The rows for the untouched statements of §5.7 and for `exists_gaussValuation_addMonoidAlgebra` stand as in the previous review, of `7699a7e`.

- Source locators checked against the text: 2, both in the new reference entry, on the arXiv text math/0303200v1 of Teissier 2003: §2.3 on the page printed 11 (Tei03 line 487) and Proposition 3.5 on the page printed 19 (Tei03 line 911, with Lemmas 3.3–3.4). No target of the seeded sample lies in the changed passages, and the README flags no locator as unverified.
- Library declarations opened at the pins: 5. Tau Ceti `AddMonoidAlgebra.gaussNorm_mul` (`TauCeti/Algebra/MonoidAlgebra/GaussNorm.lean`), `Valuation.gauss` and `Valuation.le_gauss_iff` (`TauCeti/RingTheory/Polynomial/Gauss/Valuation/Basic.lean`); Mathlib `AddMonoidAlgebra` (`Mathlib/Algebra/MonoidAlgebra/Defs.lean`), `UniqueSums` (`Mathlib/Algebra/Group/UniqueProds/Basic.lean`). All five are in the files the README names.
- Cross-roadmap citations resolved: the consumer entries, in ResolutionInPositiveCharacteristicPartII (lines 169, 197, 243–245, 583) and DefectOfValuedFields (lines 607, 629, 671, 2031) at this head; the citation resolution at this head reports no citation and no Lean name found nowhere.
- Automatic checks, my runs: dependency check "158 roadmaps, 914 edges, 0 problem(s)"; section check "0 finding(s) against 2f47a83816fd". The targeted build and the supplier-gap check did not fail (three gaps inherited from main, none new).
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else; the file did not change since `7699a7e`.
- Against the merge base the folder changes by 152 insertions and no deletion; no old line is altered, no layer or item removed. The diff outside the folders the pull request names is empty.
- Fingerprints: 7 units of this folder (Layer 5 and §§5.1–5.6), all recorded `editorial` and read so; the only change to each is the sentence in the Layer 5 Dependencies naming what §5.7 uses, which asks nothing more of §§5.1–5.6. The classification is right.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | this layer, section *The graded ring of a valuation and Gauss valuations* | yes, at the head of the pull request that adds it (#9170) | yes, as the previous review read it, clauses (a)–(e) | cited by title; untouched by this change |
| 5.7 | ClassicalAdicEtaleCohomology §5.3 (comparison in (b)) | yes, on main | yes: the Gauss valuation of radius 1 | comparison only; untouched by this change |

Overlap check: read DefectOfValuedFields (this head), RamificationOfCompleteDiscretelyValuedFields and AdicCoefficientsAndComparisonsPartII as the previous review did; the graded ring of a valuation and its symbols are owned by the section #9170 adds, which §5.7 cites; the real-valued Gauss norm on monoid algebras is Tau Ceti's and is now cited; nothing else shared.

Source independence: changed passages only. 4 passages compared with 2 texts (Teissier 2003 §2.3 and Proposition 3.5 with its proof; the module text of Tau Ceti's Gauss norm on monoid algebras), none shared; largest share temkin17, as before; contents not compared: no layer added, removed or reordered.

Research link: §5.7 is the graded algebra of a valuation and its transcendence degree (Teissier 2003, §2.3 and Proposition 3.5, after Spivakovsky and Piltant), a tool of the valuative approach to local uniformization; the roadmap's tameness theorem is the input of Temkin 2017. Rests on the README and on Teissier 2003 as read.

Scope: mainstream mathematics — valuation theory. The headline tameness theorem is Temkin, Annals of Mathematics 186 (2017), 97–126, verified from the print's own header. §5.7 rests on Teissier, Fields Institute Communications (AMS, 2003), with the series named on the arXiv text's header. No cited author matches the pull request's author.

## Not verifiable

- A refereed locator for (b) and for the first two bullets of (c): the section derives them in its route and cites no source for them; the derivations were checked in the previous review, not a source.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder flagged the README and `Suggested.lean` of SaturationAndQuantifierElimination as not a supplier addition; that folder is one of the pull request's own folders and has a review of its own, so it is no change outside for this folder.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
