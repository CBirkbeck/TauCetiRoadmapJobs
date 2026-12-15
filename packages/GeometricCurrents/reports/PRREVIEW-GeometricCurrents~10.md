# Review of GeometricCurrents (pull request #6212 at d311ad4)

**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `93fe9e5`, together with the pull request's title and description. Accepted with no finding: the eleven new comparison sentences of G4c–G4k, G6.5a and G6.7 and the five new References entries were read against the cited texts at their locators and each holds, the two PositiveMass sentences now name exactly the sections they named before, and the Ambrosio–Kirchheim entry carries the right preprint number and date. Four of the earlier small corrections are repaired; five small corrections and three format notes remain, none blocking: one on the description, the others on text this pull request does not touch. Nothing is left for a human to decide.

## C01 — The description lists the changes to existing GeometricCurrents text as G1, G2, G6.2 and the two PositiveMass sentences, and says "Everything else is new text"; the head changes more, and the description does not say where the new sections stand in the literature

A reader who relies on the "Notes for review" bullet will not look at the other places this folder's old text changes: the opening paragraph (the sentence listing G3b–G6.7 as owned), the paragraph on carriers under "Carriers, conventions and suppliers", the GeometricMeasureTheory row of the supplier table (it now names §7.1–§7.3), the item graph (seven new lines) and the Ambrosio–Kirchheim entry of the References (new locators and the preprint's number and date). The bullets for Varifolds, MinimalSurfaces and GeometricMeasureTheory name the sources of their new sections and the References entries added; the GeometricCurrents bullet names none, although G4c–G4k, G6.5a and G6.7 now each cite one.

Text that would be right, added to the GeometricCurrents bullet: "The opening paragraph, the paragraph on carriers, the GeometricMeasureTheory row of the supplier table and the item graph name the new sections. Each new section says where its notion stands in the literature: Ambrosio and Kirchheim for G3b–G3c, Marchese and Stuvard for G4c and G4e–G4g, White for G4d, Marques and Neves for G4h, De Lellis, Hirsch, Marchese and Stuvard for G4i, G4k and G6.7, and Simon's Liouville-type theorem for G4j and G6.5a. The References gain these five sources, and the Ambrosio–Kirchheim entry names the results cited."

## C02 — Untouched text: `Suggested.lean`, module docstring, says neither library has integral currents; the pinned Tau Ceti has them in Euclidean space

The docstring says each other headline "needs integral currents … which neither library has" and that Tau Ceti has "no integer-rectifiable currents". At the pin, `Distribution.IsIntegerRectifiable` (`TauCeti/Analysis/Distribution/Rectifiable/IntegerRectifiable.lean`) and `Distribution.IsLocallyIntegral`, `Distribution.IsIntegralCurrent`, `Distribution.IsCompactlySupportedIntegralCurrent` (`TauCeti/Analysis/Distribution/Rectifiable/Integral.lean`) are declared on open subsets of a finite-dimensional real inner-product space, and with them G5's existence of mass-minimizing integral fillings in Euclidean space is statable (the statement is in the review of `93fe9e5`). A separate pull request would correct the docstring, state that headline, and name these declarations on *In Tau Ceti:* lines in G2 and G3.

## C03 — Untouched text: the *Needs:* line of G6.5 omits RiemannianGeometry R5

G6.5's first target, Simons' identity, uses the Gauss and Codazzi equations, and the item graph says so ("`{G6.1–G6.4, Riem R5 Gauss/Codazzi} → G6.5`"); the *Needs:* line lists G6.1, G6.2 and G6.3–G6.4 only. For a separate pull request.

## C04 — Untouched text: the perimeter-layer paragraph of G6.2 states no hypotheses on the current

"construct the local integer BV height" (line 1449) needs `∂T = 0` in the chart ball, and the finiteness of the family of layers needs minimality. A clause such as "for a locally minimizing locally integral (n−1)-current with ∂T = 0 in the ball" would do. For a separate pull request.

## C05 — Untouched text: the acceptance theorem of G6.3 and the product splitting of G6.5 carry no locator

Both state a theorem of the literature (an ε-regularity theorem; the splitting of a tangent cone at a nonzero point of a minimizing cone) without a source. For a separate pull request.

## N01 — In G4d the norm axioms omit `|0| = 0`

"(|g| = 0 only for g = 0, …)" (line 886) does not say that |0| = 0; the constant |g| = 1 satisfies the three listed conditions. The section now cites White §1.1, whose third axiom is "|g| ≥ 0 with equality if and only if g = 0" (White1999 line 125); "|g| = 0 exactly when g = 0" would agree with it.

## N02 — Untouched text: two names in code font are declared nowhere

`integralCurrentHomologySingularIso` (line 463) and `locallyMinimizingIntegralHypersurface_regular` (line 1672) are declared in no file, so a reader cannot tell a proposed name from an existing one. "A theorem we call …" at each would mark them as proposals.

## N03 — Untouched text: line 153 cites a Mathlib pull request by its number

"Mathlib's area-formula design #39120" would outlast the number if it named the statement meant.

## Previous findings

The review of `93fe9e5` had no finding (no R-numbered point). Its small corrections and format notes, by their numbers there:

- C01 — repaired: each of G4c–G4k, G6.5a and G6.7 ends its statement with a sentence citing a source at a locator (Marchese–Stuvard, White, Marques–Neves, De Lellis–Hirsch–Marchese–Stuvard, Simon); all eleven read in the texts.
- C02 — repaired: "numbered as in MPI MiS preprint 21/2000 (8 March 2000)".
- C03 — repaired: "using G3, G3a, G4–G4b, G5, G6.1–G6.5, G6.6 and G7", in both sentences; G6.5a and G6.7 are outside the ranges.
- C04 — repaired: the description now says G4d defines "polyhedral and flat chains in ℝⁿ with coefficients in any complete normed abelian group", and that the two identifications are not targets.
- C05 — not repaired (untouched text): C02 above.
- C06 — not repaired (untouched text): C03 above.
- C07 — not repaired (untouched text): C04 above.
- C08 — not repaired (untouched text): C05 above.
- N01 — not repaired: "(|g| = 0 only for g = 0, |−g| = |g| and |g + h| ≤ |g| + |h|)"; N01 above.
- N02 — not repaired (untouched text): N02 above.
- N03 — not repaired (untouched text): N03 above.

No repair introduced a new problem.

## Verified sound

| Statement | Instances tried | Values computed (README side / source side) | Result | Change |
|---|---|---|---|---|
| G4c, F_K is Marchese–Stuvard's (2.3) | 2δ_x, x ∈ K | both: inf M(A) + M(B) over T = A + ∂B in K; augmentation of A is 2, so F_K = 2 | same norm | none |
| G4d, White §1.1 | \|g\| ≡ 1 on ℤ/2; completion over ℝⁿ | White's axiom (3) excludes it, README's three do not; White line 138 records Fleming's completion for K = ℝᴺ | sentence true | N01 |
| G4e, congruence and F_K^p against (3.1) | inf_Q F_K(T − pQ) | (3.1): inf M(R) + M(S) over T = R + ∂S + pQ, Q ∈ 𝐅_(k,K): the same infimum; "for some compact K" is the source's (line 171) | same | none |
| G4e, mass modulo p against (3.3) (seeded) | K fixed against K depending on ε; mδ_x, (p,m) = (3,2) | projection onto a closed ball B ⊇ K ∪ spt T₀ keeps T₀, lowers M(R) and F^p: values agree; both give 1 | same | none |
| G4e, reduced multiplicities against §3.3, (3.7) | p = 2, 3, 4 | (−p/2, p/2] ∩ ℤ = {0,1}, {−1,0,1}, {−1,0,1,2}; source: unique integer in (−p/2, p/2] | same | none |
| G4f against (3.5) and the definition after Theorem 3.2 | class with ∂ not rectifiable mod p | both: class of a rectifiable current; integral when ∂ of the class is rectifiable mod p | same | none |
| G4g against (3.4), (3.7) | 2[[σ]] mod 2 | R₀ = 0, so spt² = ∅ = spt R₀ on both sides | same | none |
| G4h against Marques–Neves §2.1 | M ⊆ ℝᴸ, G = ℤ/2 | source: mod 2 flat chains supported in M, cycles ∂T = 0, flat metric and mass norm | "compare" is accurate | none |
| G4i against Definition 7.2, Corollary 7.3 | unit k-disc, r = 1/2 | η_(q,r) = ι_(q,r) = (x − q)/r; pushforward has mass ω_k r^(−k) = 2ᵏω_k, no further factor on either side | same normalisation | none |
| G4j against Simon 1.9, Lemma 2.9 | plane; catenoid | 1.9 bounds R^(−n−ℓ) μ(M ∩ B_R); proof of 2.9 takes a varifold cone, multiplicity q; README's current limit of the catenoid is 0 | "varifold limits" is accurate | none |
| G4k against Definition 1.3, Conjecture 1.5, Corollary 7.3(v) (seeded) | p = 2, 3, 4 | README 1 ≤ Q ≤ p/2: {1}, {1}, {1,2}; source Q ∈ ℤ ∩ [−p/2, p/2], −Q[[π]] = Q[[−π]], Q ≠ 0 at a support point | consistent | none |
| G6.5a against Simon 1.12 | ε₀ = 1/2 | README: c εⁿ, ε ∈ (0,1); Simon: c ρⁿ, ρ ∈ (0, 1/2]; README's first Check gives c 2^(−n) for all ε | same range up to c; competitors differ as the sentence says | none |
| G6.7 against v(T) of §3 and (4.1) | m = 2, p = 3 | θ₀ = −1, multiplicity \|θ₀\| = 1; source v(M, \|θ\|) with \|θ\| ≤ p/2 | same | none |
| PositiveMass sentences | ids between G5 and G7 | G6.1–G6.5, G6.6 named; G6.5a, G6.7 not; PositiveMass's seven citations use the same list | as before the new sections | none |
| Headline: Bombieri–De Giorgi–Giusti (unchanged) | elaboration | `sorry` at line 58 the only warning | stands | none |

The rows for the untouched statements stand as in the previous review, of `93fe9e5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| G4j, third Check | Varifolds §8.3 | yes, at this head | yes: blow-down limits of varifolds; the catenoid with multiplicity two | a contrast in a Check, not a need |
| Consumer paragraph (PositiveMass sentences) | PositiveMass §3.1, §3.3 | yes, at this head | yes: both sections cite G3, G3a, G4–G4b, G5, G6.1–G6.5, G6.6 and G7 | a consumer mention, not a need |

- Source locators checked against the text: 21 in 5 sources. Marchese–Stuvard §2.3, (2.2), (2.3), §3.1, (3.1), §3.2, (3.3), (3.4), §3.3, (3.5), (3.7), the definition after Theorem 3.2 (MarcheseStuvard2018 lines 106–112, 155–171, 198–241); White §1.1, p. 168 (White1999 lines 116–142); De Lellis–Hirsch–Marchese–Stuvard Definitions 1.3 and 7.2, Conjecture 1.5, Corollary 7.3, §3, (4.1) (lines 73–82, 121–123, 380–381, 401–405, 726–746); Marques–Neves §2.1 (lines 190–213); Simon 1.9, 1.12, Lemma 2.9, pp. 3, 4, 6 (lines 99–102, 123–129, 225–281). The preprint's number and date: AmbrosioKirchheim2000 lines 13 and 26.
- Bibliographic data of the five new entries: the arXiv versions named (v1, v2, v3, v2, v2) are the ones read; the journal data of White and Simon are printed in the texts; the volumes and pages of the other three were not checked against the journals.
- Cross-roadmap citations of the changed text resolved: 2 (table above); the three HeegaardFloer range citations (G1–G3a and G4a) and the seven PositiveMass ones exclude the new sections.
- Outside the folder: the pull request changes only the folders it is said to own.
- Automatic checks: all passed on this head. A run of the checks on this folder alone lists the seven sibling folders as changes outside it; they are the pull request's own.
- Dependency check: `depcheck: 28 roadmaps, 114 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` prints only the `sorry` warning at line 58; the file is unchanged, and the two elaborated signatures match the README statement.
- Title and description: 34 sections counted (13 + 6 + 5 + 5 + 5); eight READMEs changed; no heading or declaration removed; the sentences on G1, G2, G6.2, the PositiveMass ranges, G4d and Ambrosio–Kirchheim agree with the head; C01 lists what is left out.

Overlap check: read Varifolds, CalibratedGeometry, RiemannianGeometry, GeometricMeasureTheory and PositiveMass in the previous review, and Varifolds §8.3 and PositiveMass §3.1 and §3.3 again at this head; the change adds comparison sentences and References entries only, so ownership is unchanged: tangent cones, blow-down limits and flat singular points are GeometricCurrents' for currents (G4i–G4k) and Varifolds' for varifolds (§8.3, §9.1a); perimeter on Riemannian manifolds is GeometricMeasureTheory's (Layer 7). Nothing else is shared. The other open pull request that touches this roadmap (marking core roadmaps) merges cleanly with this one.

Source independence: changed passages only; 16 passages (eleven comparison sentences, five References entries) compared with 5 sources (MarcheseStuvard2018, White1999, DeLellisHirschMarcheseStuvard2020, MarquesNeves2017, Simon2021), none shared beyond standard names of at most 5 words ("flat chains modulo p", "representative modulo p"); largest share of locators Ambrosio–Kirchheim, as in the previous review (not recounted). No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the headline is interior regularity of mass-minimizing hypersurfaces through ambient dimension 7, with Bombieri–De Giorgi–Giusti (1969) minimality of the Simons cones as sharpness (G7), used by the minimal-hypersurface route to positive mass (PositiveMass Layer 3); G3b–G3c are Ambrosio–Kirchheim's (2000) metric currents. Rests on the README, AmbrosioKirchheim2000 and BombieriDeGiorgiGiusti1969.

## Not verifiable

- Federer, *Geometric Measure Theory* 4.2.26, and Hardt–Simon on strictly minimizing cones, which the cited papers refer to for the notions of G4e and G6.5a: not in the sources cache and not cited by the README at a locator.
- The journal volumes and page ranges of the Marchese–Stuvard, De Lellis–Hirsch–Marchese–Stuvard and Marques–Neves entries: the cached texts are the arXiv versions and do not print them.
- That the numbering of the Ambrosio–Kirchheim preprint agrees with the published version: the README cites the preprint's numbering explicitly.

## Source issues

- **Misprint** in LeuzingerYoung2017 at §2.4, equation (11), p. 16: the source says the integrand of the i-th summand is f composed with the whole chain α; it should be f composed with the i-th simplex αᵢ; affects nothing.

## For the human reviewers

- none
