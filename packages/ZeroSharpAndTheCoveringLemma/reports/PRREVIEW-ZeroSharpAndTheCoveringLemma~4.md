# Review of ZeroSharpAndTheCoveringLemma (pull request #7262 at 0b303e2)
**Verdict:** accepted

**Summary.** Accepted: the one passage changed since the previous review, the contract entry for ConstructibleUniverse §0.2, now says what that section supplies, and the title and description contain no sentence that this head contradicts. There are two small corrections (the description does not say that this roadmap consumes FineStructureOfL; one route names a surjection that FineStructureOfL now states as a partial map with parameters) and one format note, none blocking. Left for a human: no cited source could be read, so locators and wording were not compared with the texts.

## C01 — The description lists this roadmap's suppliers and leaves out FineStructureOfL, on which its whole proof of the covering lemma rests.

The fifth paragraph of the description names what ZeroSharpAndTheCoveringLemma takes: the levels `L_α` from ConstructibleUniverse, and "All three also consume the `TransitiveModelsAndAbsoluteness` roadmap; `ConstructibleUniverse` and `ZeroSharpAndTheCoveringLemma` also consume `MeasurableCardinalsAndUltrapowers`, and `ZeroSharpAndTheCoveringLemma` also consumes `HanfNumbers`". A reader concludes that the fine structure is independent of the covering lemma here. In the README, §§3.1–3.4 cite FineStructureOfL on their *Needs:* lines (§§1.3–1.4, 2.1, 2.3–2.5, 3.2, 4.2, 4.4, 5.1).

The sentence "`ZeroSharpAndTheCoveringLemma` takes the levels `L_α` from `ConstructibleUniverse`" would be complete as "`ZeroSharpAndTheCoveringLemma` takes `L` and its levels `L_α` from `ConstructibleUniverse`, and the hierarchy `J_α`, its projecta, reducts and soundness, and the fine ultrapowers from `FineStructureOfL`".

## C02 — The route of Corollary 3.13 uses "the `Σ₁` surjection of `κ` onto `J_κ`", which FineStructureOfL's Lemma 1.17 now gives for general `κ` only as a partial map, with parameters allowed.

An implementer who opens the citation (line 429) finds a `Σ₁^M` partial map of `α` onto `J_α` for every limit `α`, and a total surjection of `α` only when `α` is closed under Gödel pairing; the lemma was reworded after the previous review. Partiality is harmless, but `Σ₁^M` in FineStructureOfL's Conventions allows parameters from `M`, and a parameter of the map need not be known to lie in `X`, so `κ ⊆ X ≺₁ J_κ` does not give `X = J_κ` from the lemma as stated.

The conclusion is true, by a route without parameters: if `S_ξ ⊆ X`, then `S_ξ ∈ X`, because `ξ ∈ X` and "`x = S_ξ`" is uniformly `Σ₁` (FineStructureOfL Lemma 1.10), so `X` contains every `F_i(a, b)` with `a, b ∈ S_ξ ∪ {S_ξ}`, that is, all of `S_{ξ+1}`. Either put this clause in place of the surjection, with FineStructureOfL §§0.3 and 1.2 on the Needs line, or have Lemma 1.17 say that its map of `[α]^{<ω}` onto `J_α` needs no parameter and cite that map.

## N01 — The last clause of the route of Lemma 3.12 (lines 424–425) still compresses two steps.

`ρ̄` is the first projectum of the `n`-th reduct, hence a cardinal of that reduct (FineStructureOfL Lemma 2.2), whose domain contains `J_κ̄`; and `π(ρ̄)` is a cardinal of `J_κ` because `π` is `Σ₁`-elementary. Naming the reduct and the elementarity of `π` would spare the reader the reconstruction.

## Questions for the author

- The route of 2.1 says "Iterating gives decreasing classes `M_α` with fixed points `ρ_α`". If ultrapowers by `U` are iterated, MeasurableCardinalsAndUltrapowers §§3.2 and 4.3 are missing from the Needs line; if the `M_α` are Skolem hulls in `L`, a clause saying so would settle it. I could not open Kanamori–Magidor §10.
- Is the fifth item of 0.2 Kanamori–Magidor's Theorem 7.0, and is it there credited to Ehrenfeucht and Mostowski? I could not open the text.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: "§0.2 (the basic properties of the levels `L_α` of its Conventions, and `|L_α| = |α|` for infinite `α`)".
- N01 — not repaired: "`ρ` is a cardinal of `J_κ` because the projectum `ρ̄` is a cardinal of `J_α ⊇ J_κ̄`"; written again as N01.
- D01 (the `core = true` key) — not repaired: deferred (D01)

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Contract entry: `\|L_α\| = \|α\|` for infinite `α` | `α = 3`; `α = ω`; `α = ω+1`; `α = ω₁` | `\|L_3\| = \|V_3\| = 4 ≠ 3`; `\|V_ω\| = ℵ₀`; `\|Def(V_ω)\| = ℵ₀`; union of `ℵ₁` countable levels, `ℵ₁` | true; "infinite" is needed | none |
| 0.3, which cites that entry | `κ` inaccessible, `γ < κ`; `γ = 2` | `\|L_γ\| = \|γ\| < κ` for `γ ≥ ω`; `\|L_2\| = 2 < κ` | bound used by Replacement holds | none |
| 3.2 Corollary 3.13, case `κ ⊆ X` | `κ = ω`; `κ = ω·2` | `S_n ⊆ X` by induction, so `X = V_ω`; `S_ω ∈ X`, then `S_{ω+n} ⊆ X`, so `X = J_{ω·2}` | conclusion true without parameters | C02 |
| 3.3 Proposition 3.16, with Lemma 8.14 as now stated (`λ < κ`) | completeness `ℵ₀`; `H̄` the collapse of `Y` | `Y` closed under `ω`-sequences, so `ω₁ ⊆ Y` and `crit π > ω`; the new hypothesis reads `ℵ₀ < crit π` | hypothesis met | none |

The rows for the untouched statements stand as in the previous review, of `8ee223a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts | ConstructibleUniverse §0.2 | yes | yes: five properties of the levels, `\|L_α\| = \|α\|` among them | definition in its Conventions, as the entry says |
| 0.2 | ConstructibleUniverse §0.2 | yes | yes | levels of its Conventions |
| 0.3 | ConstructibleUniverse §§0.2, 1.2, 2.2 | yes | yes | cardinality of `L_γ` |
| 3.2 | FineStructureOfL §1.3 | yes | partial map, parameters allowed | reworded since `8ee223a`: C02 |
| 3.3 | FineStructureOfL §4.4 | yes | yes | Lemma 8.14 now assumes `λ < κ`; satisfied |

- Source locators checked against a text: 0; the changed passage cites no source (see Not verifiable).
- Supplier passages opened: ConstructibleUniverse Conventions, §§0.1–0.3, 1.5; FineStructureOfL Conventions and Layers 0–5, as changed since `8ee223a`.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 72 roadmaps, 261 edges, 0 problem(s)`, no UPWARD and no CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` gives 15 `sorry` warnings and nothing else; it is unchanged since `8ee223a`.
- Title and description read sentence by sentence against the head: three roadmaps added, universes, the prototypes' restated definitions and imports, and the suppliers named all agree; one omission (C01). No file outside the three roadmap folders is changed.
- Filed text: none found.
- Overlap check: read MeasurableCardinalsAndUltrapowers, TransitiveModelsAndAbsoluteness, HanfNumbers, AdmissibleSets, Forcing (scopes as read in the previous review; the change adds no object). Shared: the Ehrenfeucht–Mostowski term model (owner HanfNumbers §§2.3–2.4, cited); `L_α` (AdmissibleSets §2.1 through ConstructibleUniverse, cited); model ultrafilters and Ramsey cardinals (MeasurableCardinalsAndUltrapowers §§3.1, 1.4, cited).

Source independence: changed passages only; 0 passages compared with 0 sources, the changed entry citing none; largest share Kanamori–Magidor 1978, about 30 of 59 numbered locators (Mitchell about 25), as counted in the previous review; no layer is added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 3–4 are Jensen's covering lemma and its consequences for singular cardinals (Devlin–Jensen 1975; Mitchell 2010), the model for the core-model covering lemmas the Scope section names; Layers 1–2 are Silver (1971) and Kunen's theorem as in Kanamori–Magidor (1978). Rests on the README.

Scope: mainstream mathematics — Silver, Ann. Math. Logic 3 (1971); Kanamori–Magidor, Springer LNM 669 (1978); Mitchell and Schindler–Zeman, Handbook of Set Theory, Springer (2010); Jech, Springer (2003). Publishers confirmed by DOI through the sources service; field set theory; no cited author is the pull request's author; rests on roadmaps on main.

## Not verifiable

- The locators of the fifteen sampled targets: none falls in the changed passage, and they remain unverified as in the previous review. Kanamori–Magidor 1978 and Mitchell 2010 are paywalled at Springer, and the sources service refused the preprint URL of the References; not searched again.

## Source issues

- none

## For the human reviewers

- Not tested: no text of any cited source was readable, Kanamori–Magidor (about 30 of 59 locators) and Mitchell (about 25) included; locators, wording and the comparison of the layers with their tables of contents were not checked.
- Licence: the References give Mitchell's preprint at people.clas.ufl.edu/wjm/files/covering.pdf; the sources service could not confirm that this is the author's own page.
