# Review of GanGrossPrasadUnitaryGroups (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `c636189`: one paragraph of the route of §3.1, where the three remaining bare mentions of sections of AutomorphicLFunctionsAndLocalFactors ("AL.1.3.1" twice, "AL.1.4.3" once) take a `§` sign. That repairs the previous format note; no statement, locator, heading or Lean declaration changes, and both cited sections exist at this head and state what the paragraph uses. Accepted: no finding, no small correction, no format note. Nothing new is left for a human to decide.

## Questions for the author

- The two questions of the earlier reviews stand as asked; the passages are untouched: the conjugation of the additive character in the third comparison of §3.8 (xue-real Proposition 3.6, p. 1019), and the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) in §3.11a.

## Previous findings

The previous review (at `c636189`) had no finding and no small correction. Its format note:

- N01 — repaired: the route of §3.1 (line 452) now reads "at E=ℂ, §AL.1.3.1" and "§AL.1.3.1 (3.29) with §AL.1.4.3 gives factor 1"; no bare mention of a section of that roadmap remains in the README.

## Verified sound

The diff changes no statement; the row is for the statement the changed text cites.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.1 route, E=ℂ: conjugate-orthogonal characters `(z/|z|)^κ`, κ even, have factor 1 by §AL.1.3.1 (3.29) with §AL.1.4.3 | κ=0, 2, −2, 4 and the excluded κ=1; ψ_E=ψ_β, β=e=it of trace zero | §AL.1.4.3: ε=`i^|κ|`; (3.29) at s=1/2 multiplies by ω(β)=`(i·sgn t)^κ`. Products: κ=0 → 1; 2 → (−1)(−1)=1; −2 → 1; 4 → 1; κ=1 → ∓1 | agrees with identity (b); κ odd is conjugate-symplectic, not claimed | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `c636189`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | yes: the rank-one `ε(s, ω, ψ)` with the self-dual measure, and (3.29) `ε(s, ω, ψ_β) = |β|^{s−1/2}ω(β)ε(s, ω, ψ)`, the change-of-character law the route uses | sign added in the route (twice); on the section's `*Needs:*` line already |
| §3.1 | AutomorphicLFunctionsAndLocalFactors §AL.1.4.3 | yes | yes: over ℂ an angular character of weight κ has epsilon `i^|κ|` for the standard character | sign added in the route; on the `*Needs:*` line already |
| §3.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 | yes | yes: conjugate-self-dual Weil–Deligne representations of sign `b = ±1` over a quadratic E/F, characteristic zero, archimedean places included | untouched citation of the `*Needs:*` line |
| §3.1 | ArtinRepresentations §2.4 | yes | yes: the higher-rank local constant `ε(V, ψ, dx)` at nonarchimedean places with measure scaling, inductivity in dimension zero, and the duality law `W(ρ,ψ)W(ρ∨,ψ) = det ρ(Art_K(−1))` | untouched citation; nonarchimedean only, and §3.1 takes E=ℂ from §AL.1.3.1 |
| §3.1 | ArtinRepresentations §6.3 | yes | yes: `W(ρ,ψ) = W(det ρ,ψ)·exp(2πi c_K(w₂(ρ)))` for orthogonal ρ (Deligne 1976, Theorem 1.5), the orthogonal root-number formula of the even-dimensional step | untouched citation |
| §3.1 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes: tempered representations of all `U(V)` of rank n ↔ pairs `(φ, η)`, η a character of `S_φ = ⊕(ℤ/2)a_i`, with `z_φ` fixing the discriminant; F archimedean or not | untouched citation; the section's statement is not changed since `c636189` |
| §3.1 | ModularityAndLanglandsExtensions §3.13 | yes | yes: `S_ϱ = π₀(Cent(ϱ)/Z(Ĝ°)^Γ_F)` for quasi-split classical groups, the central quotient that §3.1 identifies with `A_φ/⟨z_φ⟩` | untouched citation; that section is nonarchimedean, as is the use (the quasi-split quotient of the shared carrier) |
| §3.1 | NonordinaryCMSpecialValues §1.3 | yes | yes: `ε(1/2, χ, ψ_F∘Tr_{E/F}) = χ(Δ)` for χ trivial on `F^×` and Δ of trace zero, F local of characteristic zero; the dimension-one input of identity (b) | untouched citation; value recomputed in the table above (κ even gives `χ(e)² = 1`) |

- Source locators checked against the text: 0 new; the diff changes no source locator, and no sampled target lies in the changed paragraph's changed words (§3.1 is not in the sample).
- Cross-roadmap citations resolved: 8 (the rows above: every citation of §3.1); the cited headings of ArtinRepresentations, EndoscopicTransferAndUnitaryTraceComparison, ModularityAndLanglandsExtensions and NonordinaryCMSpecialValues opened at this head and their statements read; the headings of §AL.1.3.1 and §AL.1.4.3 opened at this head and their statements read. No heading of AutomorphicLFunctionsAndLocalFactors changed since `c636189`.
- Library declarations opened: 0; `Suggested.lean` is unchanged and declares no theorem.
- Revision record: no heading, layer or Lean declaration removed, added or retitled against the merge base.
- Automatic checks rerun: `depcheck: 52 roadmaps, 187 edges, 0 problem(s)`; `sections: 0 finding(s) against 7bd439154ab7`; `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. `metadata.toml` has `core = true`.
- Pull request text: title and description agree with the head for this folder (section-level citations of AutomorphicLFunctionsAndLocalFactors; no heading or declaration changed). The other changes since `c636189` are in folders of this pull request with reviews of their own.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors; nothing shared (the change adds no object).

Source independence: changed passages only; the one changed line differs by three section signs and holds no prose taken from a source (1 passage compared, 0 sources, none shared). Largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture (Gan–Gross–Prasad 2009; Aizenbud–Gourevitch–Rallis–Schiffmann 2007; Beuzart-Plessis 2012, 2015; Xue 2023) and the global period formula (Harris 2012; Beuzart-Plessis–Liu–Zhang–Zhu 2019; Beuzart-Plessis–Chaudouard–Zydor 2020). Rests on the README's sources and the texts read.

Scope: mainstream mathematics — automorphic representation theory. Venues read from the manifest's records: Aizenbud–Gourevitch–Rallis–Schiffmann, Annals of Mathematics 172 (2010); Sun–Zhu, Annals 175 (2012); Beuzart-Plessis, Compositio 151 (2015); Xue, Duke Mathematical Journal (2023, DOI); Jiang–Sun–Zhu, GAFA 20 (2010). No cited author is the pull request's author; the diff adds no target.

## Not verifiable

- xue-real Proposition 3.6: the extraction loses overbars, so the conjugation of the additive character could not be read (first question; untouched text).
- Rodier's and Mœglin–Waldspurger's papers behind bp-arch Proposition 4.8.1(i) are not in the manifest; xue-bessel is waived.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders flagged the record of section-fingerprint changes under `goals/fingerprint-changes/`, which the repository requires of a pull request that changes roadmap sections; it is no change to another roadmap.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
