# Review of GlimmEffros (pull request #5308 at 9111a78)

**Verdict:** accepted

**Summary.** Accepted: no stated result, Check or route step was found false, the Lean file elaborates with nine `sorry` warnings and nothing else, and its proved parts (the dichotomy from Theorem 5, Proposition 11 and §1.3; the exclusivity of the local dichotomy) match the README. The mathematics was recomputed independently of the main source, because Miller's Lecture III could not be read from a legal place: every page locator into it is unverified, and that is left to the human reviewers together with the status of the notes. There are four small corrections and two format notes, none blocking; the first correction (the bi-analytic Hausdorff form of the theorem is two library lemmas away from what the layers already prove) is the one worth acting on.

## C01 — The scope excludes the Glimm–Effros dichotomy for bi-analytic relations on Hausdorff spaces, although §§1.3, 2.4 and 3.1 already prove it up to two library lemmas

The scope paragraph puts "the Glimm–Effros dichotomy for bi-analytic relations on Hausdorff spaces" outside the roadmap (README line 442), which leaves it with no owner, while Layers 1–2 are stated at exactly that generality and only §4.1 narrows to Borel `E` on Polish `X`. The narrowing is not needed. For Hausdorff `X` with its Borel σ-algebra and `E` with `E` and `Eᶜ` analytic: §2.4 applies to `G = Eᶜ`; the coloring alternative gives smoothness by §1.3 as stated; in the other alternative the graph of `E.comap φ` and its complement are preimages of analytic sets under the continuous `Prod.map φ φ` from a Polish space into a Hausdorff space, hence analytic (Mathlib `MeasureTheory.AnalyticSet.preimage`), hence Borel by Souslin's theorem (Mathlib `MeasureTheory.AnalyticSet.measurableSet_of_compl`); `Setoid.isMeagre_comap_of_forall_gSGraph_adj` applied to `E.comap φ` and the identity map then gives meagreness; `{p | φ p.1 = φ p.2}` is closed because `X` is Hausdorff; Proposition 11 finishes as in §4.1. The exclusivity half (`not_isSmooth_of_continuous_reduction`) already omits the Polish hypothesis.

Would you either state §4.1 with hypotheses `AnalyticSet {p | E p.1 p.2}` and `AnalyticSet {p | ¬ E p.1 p.2}` on a Hausdorff space and keep the Polish Borel theorem as its corollary (through `MeasurableSet.analyticSet`, as `isSmooth_or_exists_continuous_embedding_eZero` already does), or keep the scope and say in that paragraph what the general form would still need beyond the layers above.

## C02 — The route of §1.2 re-derives a lemma Tau Ceti has

"Saturations of analytic sets are analytic, as projections of `E ∩ (X ×ˢ A)`" (§1.2, line 154) asks an implementer to prove what the pinned Tau Ceti states: `MeasureTheory.AnalyticSet.preimage_image_quotientMk` (the saturation of an analytic set under a relation with analytic graph, Hausdorff space) and `MeasureTheory.AnalyticSet.preimage_image_quotientMk_measurableSet` (the saturation of a Borel set, with no separation axiom), both in `TauCeti/MeasureTheory/Constructions/Polish/Analytic.lean`. The second also makes the passage through §0.3 unnecessary in this section: the alternation only saturates Borel sets after its first step. Name the two declarations in the `*Needs:*` line and in the supplier contracts in place of the derivation.

## C03 — The `*Needs:*` lines of §2.1 and §3.1 omit sections their statements use

The local approximations of §2.1 are defined with the words `sₖ` of an even/odd choice (§0.1) and the maps `φ_X`, `φ_G`, `φ_E` (§0.3), but its `*Needs:*` line (line 217) lists only `List.Vector` and `Encodable`; the layer's Dependencies paragraph says, correctly, "§2.1 uses §0.1 and §0.3". Likewise §3.1 is stated for `orientedHJ J` and dense `J` (§0.1), its `*Needs:*` line (line 360) lists only §0.2, and its Dependencies paragraph says §§0.1–0.2. In the other direction, the `*Needs:*` line of §2.2 lists §0.3 and the Dependencies paragraph of Layer 2 does not. Make each pair agree, adding §0.1 and §0.3 to §2.1 and §0.1 to §3.1.

## C04 — "`E`-discrete pair" is used but never defined, and one notion carries two names

§1.2 (line 156) and §2.2 (Lemma 8 and the derivative step) speak of an `E`-discrete pair `(A₀, A₁)` without saying what it is; the reader has to infer from the hypothesis of `Setoid.exists_invariant_measurableSet_separating` that it means no `E`-class meets both sets. Separately, the heading of §1.2 and the docstring of `exists_invariant_isIndependent_superset` say "discrete for `F ∖ E`" where the statements say "independent", Tau Ceti's word (`SetRel.IsIndependent`). Define the discrete pair where it first appears, and say once that Miller's "discrete" is `SetRel.IsIndependent`.

## N01 — Layer titles and a heading

The section comments of `Suggested.lean` title Layers 1, 3 and 5 "smoothness bookkeeping", "Proposition 11" and "corollaries", where the README has "smoothness and invariant separation", "the Mycielski-style proposition" and "Borel reducibility". The heading of §3.1 is a source's number ("Proposition 11") and not the mathematics; the layer title already has the right name. The docstring of `borelReducible_eZero_of_not_isSmooth` says "handed off by", a process word; "the form in which BorelEquivalenceRelations §5.4 states the converse" says the same timelessly.

## N02 — `pₙ` names two different sequences

§2.1 enumerates all global approximations as `pₙ`; §2.4 writes `pₙ = (uₙ, vₙ)` for the chain of one-step extensions. Another letter for one of them would avoid the clash.

## Questions for the author

- Does Miller's Proposition 11 itself carry the closed set `C ⊆ R` with the conclusion `(ψ x, ψ y) ∉ C`, or is that this roadmap's strengthening of an injectivity clause? §3.1 attributes the statement with `C` to "Miller's Proposition 11 (p. 6)". I could not read Lecture III; the statement as written is correct either way (the route of §3.1 proves it), so only the attribution is in question.
- Is `glimmeffros.github.io` B. D. Miller's own page? The References give it as the only location of Lectures I and III, and the address does not name its owner.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.1 | BorelEquivalenceRelations §5.4 | yes, on main | yes | §5.4 there states the easy half as `eZero.BorelReducible E → ¬ E.IsSmooth` and names the converse `¬ IsSmooth E → BorelReducible eZero E` as not its target; its out-of-scope list repeats it |

Dependency check output: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read BorelEquivalenceRelations, CountableStructureSpacesPartII, CantorSetAndCompactMetricSpaces (main) and searched the open heads, CountableStructureSpaces included, by object (Glimm–Effros, `E₀`, `orientedGS`, local G₀ dichotomy); nothing shared. BorelEquivalenceRelations owns `E₀`, smoothness, `G_S`, the G₀ dichotomy and the easy half, and disclaims the converse in every form; CountableStructureSpaces and its Part II exclude the dichotomy; this roadmap is the single owner of the converse.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 `orientedHJ`, `eJ`, `IsEvenOdd` | `J={([],[])}`; `J={(s,s)}`; `J={([],[false])}`, `x` constant `true` and alternating | edges `(0x,1x)`; equals `orientedGS S` by the two set-builders; ends coincide / differ at every coordinate ≥ 1 | Checks true | none |
| 0.1 disjointness, `eJ J ≤ eZero` | pair of length `n` | ends differ at coordinate `n`, agree from `n+1`; `G_I` edge differs only at even `|s|`, `H_J` edge at odd `|s.1|` | true | none |
| 0.1 existence of an even/odd choice | enumeration with `n`-th pair of lengths ≤ `2n+1` | extend both words to length `2n+1`; one pair per odd length, dense | satisfiable, not vacuous | none |
| 0.2 odometer generation | classes of `0^∞`, `1^∞`, generic; `n=0`; tails equal beyond `m` | `(1^∞,0^∞)` is not a pair; naturals and negatives each connected by successor; path ≤ `2^m − 1` | `eZero = EqvGen` both directions | none |
| 0.3 parametrization | `X` empty; `Y` non-second-countable | no map into empty type; Lean proofs elaborate without `T2Space` | true; Check true | none |
| 1.1 `isSmooth_iInf` | `ι` empty; `ι = ℕ`; no topology on `X` | `⨅ = ⊤`, constant reduction; pair the reductions through `ℕ × ℕ ≃ ℕ` | true on any measurable space | none |
| 1.2 Proposition 2 | `E=F`; saturation step | `F∖E=∅`, `B=univ`; `x E a`, `y E b`, `x F y`, `¬x E y` ⇒ `(a,b) ∈ F∖E` | saturation keeps independence; union of the chain is invariant Borel independent | C02 |
| 1.3 smoothness from a local coloring | `F=E`; both inclusions of `E = F ⊓ ker ψ` | `⊆` by invariance of `Bₙ`; `⊇`: `x,y ∈ B_{c x}`, `x F y` ⇒ `x E y` | true; `c⁻¹{n}` and `F` analytic need §0.3 | none |
| 2.1 approximations | `n=0`; index count | one global 0-approximation (`v` has empty domain); `|sₖ ++ i :: t| = k+1+(n−k−1) = n`; each `|t|<n` has one `k` | well formed; Check true | C03 |
| 2.2 Lemmas 6, 8, 10, derivative | amalgamation `f''(w0)=f(w)`, `f''(w1)=f'(w)`; `G=∅`; even and odd `q` | new `g''[]` exists by surjectivity of `φ_G` or `φ_E`; `F`-class joined since `E ≤ F`; terminal `q` has `L(q,F',Y')=∅` | lemmas hold as stated | C04 |
| 2.3 recursion | stage 0; `E=⊤`; limit stages | `A(p₀)=Y` by surjectivity of `φ_X`; invariant sets are `∅`, `univ`, so `F α = ⊤`; countable unions of covers | stabilises below `ω₁`; coloring alternative follows | none |
| 2.4 `local_g0_dichotomy` | `X` empty; `G` empty; `E=⊤`; `E` equality; index of `πₖ` | first alternative with `F=⊤`; `|xₙ| = n = (k+n+1)−k−1`; closedness uses `T2Space X × X` | README statement equals the Lean signature | none |
| 2.5 Lemma 4, Proposition 3, exclusivity | `B` comeagre in `N_r`, complement in `N_{r'}`; coordinatewise fibres | `s ∈ J` above `(r,r')` gives a homeomorphism `N_{s.1 0} → N_{s.2 1}` inside `eJ J`; fibre is a countable intersection of comeagre sets | true; exclusivity proved in Lean | none |
| 3.1 Proposition 11 | `C` diagonal; `R=⊤`; `C` not symmetric; gluing lengths | `Uₙ = Cᶜ ∩ ⋂_{i≤n} Fᵢᶜ` symmetrised; `t₀=a0`, `t₁=b1`, `|a|=|b|` by equal lengths; images of odometer pairs are `H_J` edges | true; both Checks true | none |
| 4.1 `glimm_effros` | `X` empty; `E` equality; `E=eZero` | smooth and no map exists; smooth and no embedding; identity embeds | iff true in both directions; proved in Lean from the targets | C01 |
| 5.1 reducibility form | `E=eZero` | identity reduces; continuous implies measurable | proved in Lean from 4.1 | none |

Downstream use: the Glimm–Effros dichotomy (README summary and §4.1; BorelEquivalenceRelations §5.4), 5 clauses: Polish `X` with Borel σ-algebra → Mathlib `PolishSpace`, `BorelSpace`; Borel `E` → `MeasurableSet` of the graph; smooth → Tau Ceti `Setoid.IsSmooth`; `E₀` → Tau Ceti `eZero`; continuous injective reduction → §4.1 through §§1.3, 2.4, 3.1. Stated and elaborated as `glimm_effros`.
Downstream use: the reducibility form, 3 clauses: Borel `E` on Polish `X` → as above; not smooth → `Setoid.IsSmooth`; `eZero.BorelReducible E` → Tau Ceti `Setoid.BorelReducible`. Stated and elaborated as `borelReducible_eZero_of_not_isSmooth`.

- Source locators checked against the text: 1 (Miller, Lecture I, p. 3, the graph convention); the locators into Lecture III: 0 of all.
- Library declarations opened at the pin: 21 (Tau Ceti: `exists_measurableSet_isIndependent_superset`, `exists_invariant_measurableSet_separating`, `isSmooth_iff_countablySeparated`, `isMeagre_comap_of_forall_gSGraph_adj`, `exists_continuous_orientedGS_hom`, `hasCountableBorelColoring_iff_exists_cover`, `Set.Countable.exists_lt_omega_one_forall_lt`, `orientedGS`, `gSGraph`, `gSGraph_adj_iff`, `DenseWords`, `exists_gSGraph_adj_of_not_isMeagre`, `eZero`, the three `EZero.lean` theorems, `prependWord`, `IsSmooth`, `borelReducible_iff`, `IsIndependent`, the two saturation lemmas of C02); 10 Mathlib names located in their files.
- Cross-roadmap citations resolved: 1 (BorelEquivalenceRelations §5.4).
- Elaboration: `Suggested.lean` elaborates; the only warnings are 9 `declaration uses sorry`. No `set_option`, `lemma`, `axiom` or sorried data.
- One-tactic probe: each of the 9 admitted theorems tried with `rfl` and `simp` on a copy; none closed. `#check` of the 22 declarations compared with the README: the two that drop a section binder (`not_local_g0_both`, `not_isSmooth_of_continuous_reduction`) do so through an explicit `omit`, and their proofs do not need it.
- Automatic checks: all passed at this head; dependency check 0 problems.
- Pull request text: six layers, nine admitted targets and the pins (Lean v4.37.0-rc1, Mathlib 9a422c5b4, Tau Ceti f98bd9c3c) agree with the head; no sentence contradicted.

Source independence: 3 passages compared with 1 source (Miller, Lecture I, p. 3: the graph convention, `G_I` and density, the discrete-superset proposition, against the Conventions, §0.1 and §1.2), none shared; largest share Miller, Lecture III, all 9 sourced rows of the reference table and every page locator; its text and contents could not be read, so wording and arrangement were not compared with it.

Research link: Layer 4 is the dichotomy of Harrington, Kechris and Louveau (1990), the base of the theory of Borel reducibility; the route is Miller's derivation from the G₀ dichotomy of Kechris, Solecki and Todorcevic (1999), surveyed in Miller (2012). Rests on the README's references; none of the three was read.

## Not verifiable

- Miller, Lecture III (2009): every locator of the sample (p. 2 for §0.1 and Theorem 5; p. 7 for §0.2 and §1.3; Propositions 1–2, p. 1; Lemmas 6–10, pp. 3–6; Lemma 4 and Proposition 3, p. 2; Proposition 11 and Lemma 12, pp. 6–7; Theorem 13, pp. 7–8). The sources service refused the address in the References (the host is in no licence class and the address names no author), the author's university page resolved to a host it could not classify, and no text is cached or held locally.
- Harrington–Kechris–Louveau 1990: the publisher's page returned HTTP 403.
- Miller 2012 (Bulletin of Symbolic Logic): the publisher's page is in no licence class.

## Source issues

- none

## For the human reviewers

- Scope: every locator points to unpublished 2009 lecture notes (the companion Lecture I is headed "DRAFT"); the published sources in the References (Harrington–Kechris–Louveau 1990, Miller 2012) carry no locator.
- Licence: `glimmeffros.github.io`, the only location given for Miller's Lectures I and III (README lines 495, 498), could not be classified as an author's page.
- Not tested: Miller's Lecture III, the source of all page locators, could not be read; the wording and arrangement checks were not run against it.
