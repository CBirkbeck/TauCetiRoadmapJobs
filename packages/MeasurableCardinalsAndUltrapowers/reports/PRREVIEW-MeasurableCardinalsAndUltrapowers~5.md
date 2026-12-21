# Review of MeasurableCardinalsAndUltrapowers (pull request #7280 at e36dd50)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 63 lines changed since `70d7067`, and of the pull request's title and description as they now stand. The route added to §4.2 for the non-normal representation is correct step by step, the ultrapower embedding of §2.2 is now a theorem (`exists_embedding`) instead of a definition with a `sorry` body, and the file imports no other roadmap's module; the description states all of this accurately. There are no findings and no small corrections; two format notes remain, neither blocking. The cited sources could not be read legally, which is left to the human reviewers.

## N01 — Two items the text uses are missing from the lists of what the sections use

- The Check of §2.2 (lines 316–318) uses the map of §1.1; the `*Needs:*` line of §2.2 (lines 310–311) does not list §1.1. Adding it creates no cycle.
- §6.3 (lines 806–807) names Mathlib's `Filter.cardinalGenerate` and `Filter.NeBot`; neither its `*Needs:*` line nor the Mathlib contracts list them.

## N02 — §2.2 still introduces `U.embedding` as a defined object, which `Suggested.lean` no longer declares

In the list of definitions of §2.2 (line 290) the name `U.embedding` stands in code font beside `U.mk` and `U.ultrapowerClass`, which are declared; a reader who searches `Suggested.lean` for it now finds only the theorem `exists_embedding`. Writing the item as "the elementary embedding `j_U` (`exists_embedding`) sending `x` to `U.mk fun _ => x`" would match the file.

## Previous findings

- none: the previous report (at `70d7067`) had no findings. Of its other remarks: C01 (description) repaired, the sentence "Also: 4.2 states the representation for a non-normal `U`, with its route; …" is in the description; C02 repaired by the route at README lines 562–568; C03 repaired (`exists_embedding`, `Suggested.lean` line 184); N02 repaired (imports at lines 3–6); N01 not repaired, written again above.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §4.2 route, successor step | `β = 0`; general `β` | `[g] = (j_{β,β+1} g)(d_β)` by Łoś; `j_{β,β+1}` fixes `d_{α_i} < κ_{α_i+1} ≤ κ_β`; new `f'(ξ⃗, ξ) = f(ξ⃗)(ξ)` lies in `M`; tuple increasing as `d_{α_n} < κ_β ≤ d_β` | true |
| §4.2 route, limit step | `λ = ω` | element is `j_{βλ} y`, `y = (j_{0β} f)(d⃗)`; `j_{βλ}` has critical point `κ_β > d_{α_i}`, giving `(j_{0λ} f)(d⃗)` | true |
| §4.2 route, `κ_α ≤ d_α < κ_{α+1}` | `γ < κ_α`; `κ = ω` at `θ = 1` | `s ξ = κ_α \ {ξ}` on `γ + 1` lies in `M_α`, so `κ_α \ (γ+1) ∈ U_α`, `d_α > γ`; `id ξ < κ_α` everywhere gives `d_α < j κ_α`. At `θ = 1` no `d_α` occurs | true |
| `exists_embedding` | `U = pure a`; nonprincipal countably complete `U`; `I` empty | principal: `mk U f = f a`, `M_U = univ`, `e x = x`; otherwise Łoś on constants; no ultrafilter on empty `I`. The value condition determines `e`, so nothing is lost against the former definition | true, not vacuous |
| `exists_embedding_ne_iff` (restated through `mk`) | `U = pure a`; completeness `κ` | principal: both sides false; nonprincipal: `mk U (fun _ ↦ κ.ord) > κ.ord`, both true | true in both directions |
| `embedding_measure` (restated through `mk`) | `κ = 0`, finite, `ℵ₀`, measurable | `0`, finite: no nonprincipal ultrafilter; `ℵ₀`: excluded by the countable completeness in scope; measurable: `j κ > κ`, identity on `V_κ` | true |
| four repeated definitions | bodies against TransitiveModelsAndAbsoluteness `Suggested.lean` at this head | `ZFClass.IsTransitive`, `instStructureClass`, `IsInnerModel`, `collapse`: bodies identical; namespaces differ, so no fully qualified name is shared | same objects |

The rows of the previous review for untouched statements stand as in the previous review, of `70d7067`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| `Suggested.lean` docstrings | TransitiveModelsAndAbsoluteness §0.1 | yes | yes: transitive classes and the structure on a class | bodies identical |
| `Suggested.lean` docstrings | TransitiveModelsAndAbsoluteness §2.4 | yes | yes: inner models | bodies identical |
| `Suggested.lean` docstrings | TransitiveModelsAndAbsoluteness §4.1 | yes | yes: collapse of a well-founded relation with small predecessor sets | bodies identical |

The changed README passage (§4.2) cites no other roadmap; its `*Needs:*` (§§3.1–3.2, 4.1) covers every step of the new route.

- Elaborated types of `exists_embedding`, `exists_embedding_ne_iff`, `embedding_measure` read: each keeps `[Small.{u} I]` or `κ`, `U` and `[CountableInterFilter ↑U]`; no binder lost.
- Library declarations opened at the pin: `ZFSet.instStructureSet` and `ZFSet.instStructureCoe` in `TauCeti/ModelTheory/SetTheory/ZFSet.lean` (structures on `ZFSet` and on a set `M : ZFSet`; neither is the structure on a class `Set ZFSet`, so `instStructureClass` duplicates nothing at the pin).
- Dependency check: `depcheck: 69 roadmaps, 250 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 36 `sorry` warnings, nothing else. No definition has a `sorry` body; no `set_option`. `exists_embedding` decided by reading: it asks for Łoś's theorem on the collapse, no single tactic closes it.
- Fingerprint record: §4.2 is recorded `strengthened` (a new statement with its route), which is right; the six units recorded `editorial` (§§1.1, 1.4, 2.2, 4.3, 5.1, 5.2) change no hypothesis or conclusion. No problem is reported for this folder's entries.
- Record: no layer, section or item of the README at the merge base is removed or retitled. `metadata.toml`: `topic = "math.LO"`, `core = true`.
- Title and description against this head: the sentences for this folder (the three blocking corrections, the "Also:" sentence, and the paragraph on `Suggested.lean`: `exists_embedding`, the two theorems restated through the map, imports of Mathlib and Tau Ceti only, four definitions repeated) each agree with the head; the 2 removed and 5 added declarations are all named.
- Filed text: none found.

Overlap check: read ZeroSharpAndTheCoveringLemma, ConstructibleUniverse, FineStructureOfL (open), TransitiveModelsAndAbsoluteness, HanfNumbers, Forcing (main); nothing shared: the open ones consume this roadmap, and TransitiveModelsAndAbsoluteness owns transitive classes, inner models and the collapse, which this roadmap's `Suggested.lean` repeats by citation with identical bodies and leaves ultrapowers and iterations to it.

Source independence: changed passages only; 0 passages compared, as no cited text was legally readable; largest share Kanamori–Magidor, 20 of about 54 locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layer 4 is Kunen's (1970) theory of iterated ultrapowers by ultrafilters over a model, the base of `L[U]` and of the inner-model theory the open ZeroSharpAndTheCoveringLemma roadmap consumes; Layer 5 is Kunen's (1971) bound on elementary embeddings. Rests on the README and its references.

Scope: mainstream mathematics — the headlines are in Kanamori–Magidor (Springer LNM 669, 1978), Kunen (Ann. Math. Logic 1, 1970), Kunen (J. Symbolic Logic 36, 1971), Jech (Springer, 2003) and Kanamori (Springer, 2009). The article venues were verified by DOI resolution. The change adds one statement, a repair (§4.2); the PR author is not among the sources' authors.

## Filed text

Filed text: none found.

## Not verifiable

- Kanamori–Magidor 1978 (§8, whose finite-support representation the new route of §4.2 extends): the DOI resolves only to a paywalled publisher page.
- Kunen 1970, Kunen 1971, Jech, Kanamori, Schindler: no legal copy readable, as in the previous review; the change adds no locator into them.

## Source issues

- none

## For the human reviewers

- Not tested: Kanamori–Magidor, the source with the largest share of the locators (20 of about 54), could not be read legally; wording and the locators of the changed passages were not checked against it.
