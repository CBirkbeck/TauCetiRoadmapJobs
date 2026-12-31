# Review of TweedieDistributions (pull request #9954 at 2a06a33)
**Verdict:** accepted

**Summary.** Accepted: the change moves precision-weighted averaging and infinite divisibility from the Tweedie family to every reproductive model, and the new identities, the three new Lean statements and the new supplier citation are all correct. There are no findings, one small correction (the description does not name the new supplier) and two format notes, none blocking. The earlier source-access and licence questions remain for the human reviewers.

## C01 — The description names StandardDistributions as the only roadmap built on, but this head also takes a supplier section from InfinitelyDivisibleLawsAndTriangularArrays

A reader of the description cannot tell that the roadmap now depends on a second roadmap. The description says the roadmap is "building on StandardDistributions"; at this head §0.2 (`TauCetiRoadmap/TweedieDistributions/README.md`, line 115) needs InfinitelyDivisibleLawsAndTriangularArrays §2.1, the supplier contracts have a subsection for it (line 381), and `Suggested.lean` imports `TauCeti.Probability.InfinitelyDivisible.Basic` and states three further theorems. A sentence such as "It also uses the definition of infinite divisibility from InfinitelyDivisibleLawsAndTriangularArrays §2.1, and states precision-weighted averaging and infinite divisibility for every reproductive model" would make the description match.

## N01 — The Jørgensen (1999) locators still count pages of the file rather than use the source's own numbering

Lines 188, 233, 256 and 307 cite "PDF p. 91", and the reference entry (lines 413–414) says the count is from the first page of the full file. For the unnumbered contribution, its title with the paragraph or display is a locator a reader of any copy can follow. Carried from the previous review; form only.

## N02 — The general identities added to §0.2 carry a derivation but no literature locator

The Source paragraph of §0.2 cites Dunn and Smyth only for the model transform; the precision-weighted average and infinite divisibility of a general reproductive model are derived in the text. Jørgensen (1987), already in the references, is where the convolution property of these models is published (its abstract announces general convolution results); a locator into it at §0.2 would be the natural addition. I could not read its text, so this is a suggestion, not a required change.

## Previous findings

- N01 — not repaired: "Jørgensen (1999), PDF p. 91" stands at lines 188, 233, 256 and 307; written again as N01 above. The previous report had no finding and no small correction.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 law of wX at precision w, and its convolution identity | Gamma model κ(θ)=−log(−θ), θ=−1; general w,u,v | CGF: K_{θ,1/w}(wt)=w(κ(θ+t)−κ(θ)). Gamma: Qθ(w)=Gamma(w,1); Gamma(u,1)∗Gamma(v,1)=Gamma(u+v,1). | consistent | none |
| §0.2 precision-weighted average; `ReproductiveModel.hasLaw_precisionWeightedAverage` | Gamma, θ=−1, φ=(1,3); one-element family | 3X₁/4∼Gamma(1,4/3), X₂/4∼Gamma(1/3,4/3); sum Gamma(4/3,4/3)=P(−1,3/4). One index: (φ⁻¹X)/φ⁻¹=X, law P(θ,φ). | consistent; Lean matches prose | none |
| §0.2 displayed CGF sum | general | Each term (κ(θ+φᵢwᵢt/W)−κ(θ))/φᵢ=wᵢ(κ(θ+t/W)−κ(θ)); sum W(κ(θ+t/W)−κ(θ))=K_{θ,1/W}(t). | identity holds | none |
| §0.2 average of n draws | all φᵢ=φ | wᵢ=1/φ, W=n/φ, weights 1/n, dispersion 1/W=φ/n. | consistent | none |
| §0.2 convolution root; `ReproductiveModel.convolutionPower_div` | Gamma θ=−1, φ=1, n=2; Poisson θ=0, φ=1, n=2; n=1 | P(−1,2)=Gamma(1/2,1/2); halved Gamma(1/2,1); square Gamma(1,1)=P(−1,1). 2·Poisson(1/2) halved, squared: Poisson(1). n=1: identity map, first power. | consistent; n=0 excluded by hypothesis | none |
| §0.2 infinite divisibility; `ReproductiveModel.isInfinitelyDivisible` | derived from the root theorem in a separate copy of the file | Root is a probability (image of one); `TauCeti.iidSumLaw_eq_convolutionPower` turns the pinned definition into the root identity; derivation elaborates. | definition and target fit | none |
| §0.2 Check | φ=(1,3) | w=(1,1/3), W=4/3; (X₁+X₂/3)/(4/3)=(3X₁+X₂)/4; 1/W=3/4. Equal φ: variance φκ″/2. | true | none |
| §4.2 explicit root | p=1, μ=1, φ=1, n=2; p=2 general n | Dispersion (1/n)^(2−p)·nφ=n^(p−1)φ. p=1: Tw(1,1/2,1)=Poisson(1/2), square Poisson(1). p=2: Gamma(1/(nφ),1/(φμ)), n-th power Gamma(1/φ,1/(φμ)). | consistent | none |
| §4.2 Check | p=2; p=1 | c^(2−p)=1 at p=2. At p=1 root dispersion n⁰φ=φ, the lattice spacing. | true | none |

Rows for untouched statements stand as in the previous review, of 369b26b.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | StandardDistributions §§7.1 and 7.5 | yes | yes | Affine images of laws; convolution powers through `MeasureTheory.Measure.convolutionPower`. |
| 0.2 | InfinitelyDivisibleLawsAndTriangularArrays §2.1 | yes | yes | On main: defines the n-fold independent sum law and infinite divisibility for a probability law, every n ≥ 1; no extra hypothesis. |
| 4.2 | StandardDistributions §7.1 | yes | yes | Affine transport for the scaling law; convolution now reaches §4.2 through §0.2. |

- Source locators: none added by the change; the Dunn–Smyth preprint was reread for §0.2 (it gives the scaling law, not reproduction); the Jørgensen (1987) record and abstract were read on the publisher's page (JRSS B 49(2), 1987, pp. 127–145; general convolution results announced).
- Pinned library declarations opened: `TauCeti.iidSumLaw`, `TauCeti.iidSumLaw_eq_convolutionPower`, `TauCeti.IsInfinitelyDivisible` and `TauCeti.isInfinitelyDivisible_of_forall_iidSumLaw_eq` in `TauCeti/Probability/InfinitelyDivisible/Basic.lean`; `MeasureTheory.Measure.isProbabilityMeasure_map_iff` in Mathlib. No pinned declaration states the new targets.
- Cross-roadmap citations: three in changed sections resolved on main (table above). The new supplier is on main; no upward edge.
- Automatic checks: all passed at this head, none set aside. Reruns: `depcheck: 156 roadmaps, 1074 edges, 0 problem(s)`; `sections: 0 finding(s) against 5299a2953d96 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No change outside the folder; no fingerprint transition; `core = true` present.
- Elaboration: `lake env lean` on `Suggested.lean` succeeds with seven `sorry` warnings only. The eleven elaborated signatures were compared with the README; none lost a binder. One-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the three new theorems.
- Duplication: no other roadmap, open or on main, states reproduction or infinite divisibility of dispersion models (search for "dispersion model" and "reproductive" over all heads and main).
- Filed text: none found.

Overlap check: read CharacterizationsOfTheNormalLaw, InfinitelyDivisibleLawsAndTriangularArrays, LevyProcesses, IdentifiabilityOfFiniteMixtures; the definition of infinite divisibility is owned by InfinitelyDivisibleLawsAndTriangularArrays §2.1 and cited here; nothing else shared.

Source independence: changed passages only; three passages (§0.2 additions, §4.2 rewrite, the new contract) compared with two sources (Dunn–Smyth preprint, InfinitelyDivisibleLawsAndTriangularArrays §2.1), none shared. Largest share remains Dunn–Smyth 2005. No layer added, removed or reordered, so the arrangement comparison stands. Jørgensen 1999 and the Nisa paper remain unread.

Research link: The Tweedie exponential dispersion models of Jørgensen (1987), with the compound Poisson and stable representations used by Dunn and Smyth (2005) for response laws of generalized linear models and aggregate loss models; rests on the Dunn–Smyth preprint §§1–3, read.

Scope: mainstream mathematics — Dunn–Smyth, Statistics and Computing 15 (2005) 267–280 (authors' preprint read), attributing the classification to Jørgensen, J. R. Stat. Soc. B 49 (1987) 127–145 (publisher's page read; its abstract announces the convolution results the added §0.2 targets generalise to); Nolan, Springer 2020. Field: probability. No statement rests on the author's own repository.

## Filed text

Filed text: none found.

## Not verifiable

- Jørgensen (1999), the four locators in §§2.1, 3.1, 3.2 and 4.2: the linked host is not one the sources service reads; no other copy was sought.
- Jørgensen (1987), full text: behind the publisher's paywall; only the bibliographic record and abstract were read, so the exact place of the reproduction property in it is not confirmed.
- Nisa et al., Table 1: the linked institutional host is not one the sources service reads.

## Source issues

- none

## For the human reviewers

- Licence: the linked Jørgensen (1999) and Nisa PDFs are on hosts the permitted sources service does not classify (`TauCetiRoadmap/TweedieDistributions/README.md`, lines 411–418). Their text was not read; Nisa's institutional catalogue metadata was verified in an earlier round.
- Licence: an earlier review found no licence in `bjoernkjoshanssen/actlib`, cited as background. The three theorems added at this head were not compared with that repository; the earlier comparison found no shared declaration name.
