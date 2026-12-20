# Review of MeasurableCardinalsAndUltrapowers (pull request #7280 at 70d7067)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 62 changed lines since `7bd4391`. The folder is unchanged since the head the previous review read, and that review had no findings; I recomputed every changed passage independently (§1.1, §1.4, §2.1, the Check of §2.2, §4.1, the new paragraph of §4.2, §4.3, §5.1, the rewritten route of §5.2, §6.3) and resolved their citations of TransitiveModelsAndAbsoluteness at this head. Each correction replaces a false statement by a true one, and the new route for `V_ (δ + 2)` is sound step by step. There are no findings; three small corrections and two format notes remain from the previous review, none blocking, two of them about untouched text. The cited sources could not be read legally, which is left to the human reviewers.

## C01 — The description names only the blocking corrections for this folder and leaves out a new statement, a rewritten route and two dropped credits

A reader of the description expects only corrections here. Its sentence for this folder is "4.1 false for an iteration of length 1 and for set-sized models past their ordinals; 6.3 missing "proper"; a false equality in 2.1". The head also adds to §4.2 the representation of the iterates when `U` is not normal (README lines 556–560), rewrites the route to the last item of §5.2 so that it rests on TransitiveModelsAndAbsoluteness §5.1 alone, rewords the last item of §1.1 so that it no longer cites §1.2, and removes the attributions to Silver (§1.4) and to Galvin and Prikry (§5.1).

One sentence would cover it: "Also: §4.2 states the representation for a non-normal `U`; the route to the last item of §5.2 is proved from TransitiveModelsAndAbsoluteness §5.1 alone; §1.1 no longer cites §1.2; the attributions to Silver (§1.4) and to Galvin and Prikry (§5.1) are removed."

## C02 — The non-normal representation added to §4.2 has no locator of its own

The section's locators are introduced under "Assume `U` is normal", so a reader cannot tell which source states the form with `d_α`, the class of the identity in the ultrapower of `M_α` by `U_α` (README lines 556–560).

The statement is true: by induction on `β`, an element of `M_{β+1}` is `(j_{β,β+1} g)(d_β)` for some `g ∈ M_β`, the induction hypothesis writes `g` as `(j_{0β} f)(d_{α₁}, …, d_{α_n})`, and `j_{β,β+1}` fixes each `d_{α_i}` because `d_{α_i} < κ_{α_i+1} ≤ κ_β`; `κ_α ≤ d_α` because `U_α` contains no bounded set. Give a locator for this form (the finite-support representation the section already cites from Kanamori–Magidor §8 may be it), or add that one-line route.

## C03 — Untouched text: `Suggested.lean`, line 160: the ultrapower embedding `embedding` is a `def` whose body is `sorry`

It is data with an unspecified value, and the theorems at lines 162–198 that mention it inherit that. A repair that keeps every statement: state as a theorem that some `e : ZFSet ↪ₑ[Language.set] ultrapowerClass U` satisfies `(e x : ZFSet) = mk U fun _ ↦ x` for all `x`, and state `exists_embedding_ne_iff` and `embedding_measure` through `mk U fun _ ↦ x`. The change does not touch this file, so this is for a separate pull request.

## N01 — Two items the changed text uses are missing from the lists of what the sections use

- The reworded Check of §2.2 (lines 316–318) uses the map of §1.1; the `*Needs:*` line of §2.2 (lines 310–311) does not list §1.1. Adding it creates no cycle.
- The corrected §6.3 (lines 797–799) names Mathlib's `Filter.cardinalGenerate` and `Filter.NeBot`; neither its `*Needs:*` line (line 807) nor the Mathlib contracts list them.

## N02 — Untouched text: `Suggested.lean`, line 5, imports `TauCetiRoadmap.TransitiveModelsAndAbsoluteness.Suggested`

That is another roadmap's module; roadmap files import only Mathlib and individual `TauCeti.*` modules. For a separate pull request.

## Questions for the author

- Do Kanamori–Magidor §6 (p. 127) and §17 (p. 201) credit Silver and Galvin–Prikry? If so, the two removed credits could stay. I could not read the text legally.

## Verified sound

Previous review (at `dea87c1`): no findings; its remarks C01–C03, N01, N02 are not repaired at this head (the folder and the description's sentence for it are unchanged) and are written again above.

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §1.1 last item (reworded) | nonprincipal `U` on `ℕ`; countably complete nonprincipal `U` | On `ℕ`: completeness `ℵ₀`, excluded by hypothesis. Otherwise completeness `> ℵ₀`; second item gives the complete nonprincipal image | true; no forward citation of §1.2 |
| §2.1 set-like item, old equality | `g i = {{∅}}`, `f ≡ ∅` | `f i ∈ insert ∅ (g i)` everywhere, yet `[f] ∈ [g]` needs `∅ ∈ {{∅}}`: false | old false; correction needed |
| §2.1 set-like item, new form | `[f] ∈ [g]`; `g ≡ ∅` | Reset `f` to `∅` off `{i \| f i ∈ g i}`: same class; `Π i, insert ∅ (g i)` is `u`-small; singleton when `g ≡ ∅` | true |
| §2.2 Check (reworded) | completeness `κ`, arbitrary `I`, `W = map f U` | `g : I → α`, `α < κ.ord`, constant on a `U`-set: `j_U α = α`. `j_U κ = k (j_W κ) ≥ j_W κ > κ` | true |
| §4.1 inaccessibility at `θ = 1` | `(Set.univ, ω, U)`, `U` nonprincipal on `ω` | All clauses of a measured model hold (`γ < ω` finite); `IsInaccessibleIn univ ω` false | old false; `1 < θ` needed |
| §4.1 inaccessibility at `θ ≥ 2` | `κ = ω` | Well-founded ultrapower gives `[id] = n`, so `U` principal: excluded. §3.1 at `M_0`, then elementarity of `j_{0α}` | true |
| §4.1 `M_β ⊆ M_α` | countable transitive iterable `M`, `U ∈ M`, `β = o(M)` | `κ_β ≥ β`, so `κ_β ∈ M_β \ M_0` | old false; with all ordinals in `M`, `M_β` is the iterate computed in `M_α` |
| §4.1 `M_β ≠ M_α`, `U_α ∉ M_β` | set-sized `M`, `β = α+1` and `β > α+1` | `U_α = j_{0α} U ∈ M_α`; `U_α` has rank `< κ_{α+1}`, so `U_α ∈ M_β ↔ U_α ∈ M_{α+1}`, false by the `j κ` cardinality argument in `M_α` | true without the ordinal hypothesis |
| §4.2 non-normal representation (new) | `β = 0`, `β = 1`, successor step | `β = 0`: `n = 0`. `β = 1`: `[f] = (j f)(d_0)`. Step: `j_{β,β+1}` fixes `d_α < κ_{α+1} ≤ κ_β`; tuples increasing as `d_α < κ_{α+1} ≤ d_{α+1}` | true; equals first item when `d_α = κ_α` |
| §4.3 Gaifman (`c` bound) | `U₀` a measure on `c` | Statement unchanged; `c` now quantified | true |
| §5.1 Erdős–Hajnal (attribution only) | finite `A`; `A = ℕ`, `F = sInf`, `B` even | `[A]^ω` empty: conclusion fails. `sInf` on evens never odd | statement and Checks unchanged, true |
| §5.2 route: Pairing fails | `x = V_ (δ+1)`; `δ = 0` | `rank {x} = δ+2`, not in `V_ (δ+2)`; `{{∅}} ∉ V_2` | true |
| §5.2 route: chain characterization | `rank x = ν+m` and `rank x < ν`; `ν = 0` | Chain of length `n−k` exists iff `m + (n−k) < n` iff `m < k`; always for rank `< ν` | true for all `k ≤ n` |
| §5.2 route: rank and fixed points | `x ∈ V_ ν`, `ν` limit; `ν = 0` | Rank function on `trcl {x}` lies in `V_ ν` (pairs add 2 to rank); `ν = 0`: `V_n` finite, induction on `k` alone gives identity | true |
| §5.2 route: critical sequence | `j 0`, `j (β+1)`, `j ω`, `j (δ+1)`, `j δ`, `λ = δ` | `0`, `j β + 1`, `ω`, `δ+1`, `δ`; `κ_n < δ` limit; sequence `⊆ V_ λ`, `j` shifts it, `j λ = λ`. At `λ = δ`: `F ∈ V_ (λ+2) = V_ (δ+2)` | true; `δ+2` is exactly what is needed |
| §6.3 fourth condition | `g = {∅}`; `I` empty | Old: generated filter `⊥` lies in no ultrafilter, false for all `κ, μ`. New: excluded by `NeBot` | corrected |
| §6.3 consequence, Check at `ℵ₀` | improper filter; `κ = ℵ₀` | `⊥` is `κ`-complete and extends to nothing; with "proper", ultrafilter lemma | true; agrees with `[F.NeBot]` in the Lean statement |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | TransitiveModelsAndAbsoluteness §4.1 | yes | yes: collapse of a set-like well-founded relation | — |
| 2.2 | TransitiveModelsAndAbsoluteness §§2.4, 4.1, 5.1 | yes | yes: inner models, collapse, `α ≤ j α` | — |
| 4.1 | TransitiveModelsAndAbsoluteness §§5.2–5.3, 5.5 | yes | yes: critical point with ZFC in the domain, behaviour at it, direct limits | — |
| 4.3 | TransitiveModelsAndAbsoluteness §§3.3, 4.2, 5.5 | yes | yes: substructures of `H_θ`, collapses, limits | — |
| 5.2 | TransitiveModelsAndAbsoluteness §5.1 | yes | yes: for `Σ₀`-elementary maps of transitive classes, no ZF: `j ∅`, pairs, unions, ordinals increasing, `j ω = ω`, `(j f)(j x) = j (f x)` | covers every use of the new route |
| 5.2 | TransitiveModelsAndAbsoluteness §§5.2–5.4 | yes | yes, for the first three items | §5.2 there assumes ZF or ZFC; the route says so correctly |
| 6.3 | TransitiveModelsAndAbsoluteness §§5.2–5.4 | yes | yes: critical point of an embedding of the universe | — |

- Record: no layer, section, heading or item of the README at the merge base is removed or retitled; `Suggested.lean` is unchanged.
- Source locators checked against the text: 0 (none readable; see below).
- Library declarations opened at the pin: `Filter.cardinalGenerate` in `Mathlib/Order/Filter/CardinalInter.lean` (takes `2 < c`, met since `κ` is uncountable).
- Cross-roadmap citations resolved: 7 rows above, at this head of TransitiveModelsAndAbsoluteness. No other roadmap, on main or open, cites §4.1 or §4.2 of this roadmap.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 37 `sorry` warnings, nothing else.
- Headline theorems and `Suggested.lean` are unchanged by the change; the downstream-use check is not part of a review of a change.
- `metadata.toml`: `topic = "math.LO"`, `core = true`.

Overlap check: read ZeroSharpAndTheCoveringLemma, ConstructibleUniverse, FineStructureOfL (open), TransitiveModelsAndAbsoluteness, HanfNumbers, Forcing (main); nothing shared: the open ones consume this roadmap, and TransitiveModelsAndAbsoluteness leaves ultrapowers and iterations to it.

Source independence: changed passages only; 0 passages compared, as no cited text was legally readable; largest share Kanamori–Magidor, 20 of about 54 locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layer 4 is Kunen's (1970) theory of iterated ultrapowers by ultrafilters over a model, the base of `L[U]` and of the inner-model theory the open ZeroSharpAndTheCoveringLemma roadmap consumes; Layer 5 is Kunen's (1971) bound on elementary embeddings. Rests on the README and its references.

Scope: mainstream mathematics — the headlines are in Kanamori–Magidor (Springer LNM 669, 1978), Kunen (Ann. Math. Logic 1, 1970), Kunen (J. Symbolic Logic 36, 1971), Jech (Springer, 2003) and Kanamori (Springer, 2009). The article venues were verified by DOI resolution. The change adds one statement, a repair (§4.2); the PR author is not among the sources' authors.

## Not verifiable

- Kanamori–Magidor 1978 (the locators of §§1.4, 4.1–4.3, 5.1–5.2, 6.3): the DOI resolves only to a paywalled publisher page.
- Kunen 1970 (§§4.1–4.3): paywalled publisher.
- Kunen 1971 (§5.2): the DOI's landing page is on a host in no licence class.
- Jech, Kanamori, Schindler (chapter and section locators): books with no legal copy found.

## Source issues

- none

## For the human reviewers

- Not tested: Kanamori–Magidor, the source with the largest share of the locators (20 of about 54), could not be read legally; wording and the locators of the changed passages were not checked against it.
