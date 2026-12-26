# Review of ReductiveGroupsPartII (pull request #9115 at a2a5ef8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 45 changed lines since `f810aee`. The change adds three targets with proofs to Layer RG2.4 (*cell-product-support*, *translation-length-absolute-roots*, *iwasawa-iwahori*); each statement and each proof step was recomputed, and the three statements are true as the layer's conventions read them. One finding asks for changes: the proof of *iwasawa-iwahori* takes the Bruhat decomposition of the reductive quotient from ReductiveGroups Layer 7, which states it only for a split maximal torus. There are two small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — The proof of *iwasawa-iwahori* cites ReductiveGroups Layer 7 for a Bruhat decomposition that Layer 7 states only for split groups

The covering step (RG2.4.4, lines 6059–6064) applies "the Bruhat decomposition of this group" to the reductive quotient `K_x/P_x^+` over `κ`, with two minimal parabolic subgroups and the centralizer of a maximal split torus, and the *Needs:* line gives "ReductiveGroups layer 7" for it. The only Bruhat decomposition of that layer is ReductiveGroups §7.4, whose hypothesis is "`T` a split maximal torus and `B ⊇ T` a Borel subgroup". The statement is made for every `K` of the Conventions, and the reductive quotient is then not split in general: for the unramified `U_3` over `E` at a hyperspecial point it is `U_3` over `𝔽_q`, of split rank one, with no split maximal torus. An implementer of that case has no cited statement to use. ReductiveGroups §7a.4 has the rational decomposition over a finite field, but it is in Layer 7a, which is not cited; for other perfect `κ` no section of either roadmap states the decomposition relative to a minimal parabolic.

Two repairs are possible. The smaller keeps the route and corrects the citation: ReductiveGroups §7.4 where the quotient is split (in particular over `L`), ReductiveGroups §7a.4 over `E`, with the statement limited to those two cases. The other keeps the generality and needs nothing from ReductiveGroups: by *parahoric-double-cosets*, `K_x = ⋃_{u ∈ W_x} Iu̇I`; let `I' = v̇Iv̇^{-1}` (`v ∈ W_x`) be the Iwahori subgroup of the alcove of `A` at `x` in the chamber where `Φ^+` is positive, so that `I' ∩ U(K) = K_x ∩ U(K)` and `I' ∩ U^-(K) ⊆ P_x^+`; then `K_x = ⋃_u I'u̇I`, and the first part of *iwahori-factorization* for `I'` gives `K_x = ⋃_u (U(K) ∩ K_x)u̇I`, since `Z(K)_0` and `P_x^+` are absorbed by `u̇I`. I checked this on `SL_2` (below).

## C01 — *iwasawa-iwahori* is false for an alcove outside the apartment of `S`; the statement should say that the alcove lies in `A`

The statement (line 6057) takes "an alcove whose closure contains the special vertex `x`". The layer's base alcoves are alcoves of the apartment `A` of `S`, and with that reading the statement is true; but the layer also speaks of alcoves of other apartments (*iwahori-factorization*: "every alcove lies in an apartment `gA`"), and that section says `C ⊂ A` explicitly. For an alcove at `x` outside `A` disjointness fails: in `SL_2`, with `U` upper unipotent, `I` the standard Iwahori, `g = [[1,0],[1,1]]` and `H = gIg^{-1}` (the Iwahori of the Check `iwahoriFactorization_conjugate_sl2`), one has `g^{-1}·x_+(2)ṡ·g = [[−1,1],[0,−1]] ∈ I` for `ṡ = [[0,1],[−1,0]]`, so `ṡ ∈ U(K)H` and `U(K)ṡH = U(K)H` although `s ≠ 1`. "an alcove of `A` whose closure contains `x`" removes the doubt; the proof uses it where it applies *iwahori-bruhat-decomposition* to `żẇ`.

## C02 — The *Needs:* lines of two of the new targets omit sections their proofs use

The proof of *translation-length-absolute-roots* uses "Lang's theorem for the parahoric subgroup `T(L)_0`" and that `G_L` is quasi-split; these are RG2.3 *lang-for-pro-algebraic-groups* and RG2.1 *steinberg-quasi-split*, and neither is on its *Needs:* line (lines 5876–5877). The proof of *iwasawa-iwahori* uses `W̃ = Z(K)/Z(K)_0 ⋊ W_0` ("the elements `zu` exhaust `W̃`"), which is *iwahori-weyl-exact-sequences*, that `P_x^+` is normal in `K_x` and contained in `I`, which is RG2.3 *pro-unipotent-radical-and-nested-facets*, and an element `z ∈ Z(K)` that contracts `u` into `I`, which is the third part of *iwahori-factorization*; none is on its line (lines 6069–6070). All five lie earlier in the build, so adding them creates no cycle.

## N01 — Untouched text: the Check labels of RG2.5.3 are in code font

README, RG2.5.3 (for example `twistingElement_gl_n`, line 7024): the labels are declared nowhere and read as Lean declarations; the layer uses italics for such labels elsewhere. The change does not touch this text.

## Questions for the author

- *translation-length-absolute-roots* is stated only for `L = Ĕ` with `E` a local field, because the proof counts points over `E`. NearbyCyclesAndCentralSheaves R5 cites it without that restriction, and that roadmap also works over a curve over an arbitrary algebraically closed field, where `K = k((t))` is not of this form. Is the restriction intended, and is the equality `⟨λ, 2ρ_Σ⟩ = ⟨λ, 2ρ⟩` wanted for every `K` with algebraically closed residue field? What stopped me: I verified the equality for `L = Ĕ` only (the proof given, and the instances below); I did not find or check an argument for general `K`.

## Previous findings

The previous review on the board (of another pull request, #7669, at `0be2277`) raised no finding. Its small correction concerned that pull request's fingerprint record and does not apply here. Its format note on the code-font Check labels of RG2.5.3 is not repaired; the text is untouched by this change and the note is carried as N01. Its question on the pages of [Springer] 2.15 concerns untouched text and stands.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| *cell-product-support*, first inclusion | `w = w' = s`; `GL_2`: `w = s_1, w' = s_0`; `w' = τ ∈ Ω`; `W̃ = 1` | `IsI·IsI = I ⊔ IsI`, bound `{1, s}` attained; `Is_1s_0I ⊆ Is_1I ∪ Is_1s_0I`; `IwI·IτI = IwτI`, bound `{τ}`; trivial | holds | none |
| *cell-product-support*, second inclusion | `PGL_2`: `w = s, w' = τ`; inversion on `W_a ⋊ Ω` | `IsτI ⊆ IτI ∪ IsτI`; `(aτ)^{-1} = (τ^{-1}a^{-1}τ)τ^{-1}`, conjugation by `τ` permutes `S̃`, so order kept | holds | none |
| *cell-product-support*, proof | non-reduced subword | a subword product reduces to a reduced sub-subword, so `x_0 ≤ s_1⋯s_k`; `x_0τ ≤ w'` by the layer's definition | holds | none |
| *translation-length-absolute-roots* | `SL_2`, `λ = α^∨`; `GL_2`, `(1,0)`, `(1,−1)`; torus; torsion `λ` | `2 / 2`; `1 / 1`, `2 / 2` (Check `length_translation_gl2`); `0 / 0`; `0 / 0` | holds | none |
| same, ramified `SU_3` (the stated example) | `X_*(T)_I = X_*/ℤ(1,−2,1) = ℤ·[(1,−1,0)]`; walls `a(x) ∈ ¼ℤ`, `Σ = {±4a}` | `⟨λ, 2ρ⟩ = ⟨(1,−1,0),(2,0,−2)⟩ = 2`; `⟨λ̄, 4a⟩ = 4·½ = 2`; walls crossed: `¼, ½` | `2 = 2 = 2` | none |
| same, `Res_{L'/L} GL_2`, `L'/L` ramified quadratic | `λ` = class of `((1,0),(0,0))` | `⟨λ, 2ρ⟩ = 1`; length of `t^{(1,0)}` in `GL_2(L')` is `1` | holds | none |
| same, proof: index and modulus | `SL_2`, `z = diag(ϖ, ϖ^{-1})` | `[I : I ∩ zIz^{-1}] = q²`; `ω(2ρ(z)) = 2`; `δ_B(z) = q^{−2}`; `⟨2ρ, κ_T(z)⟩ = ω(2ρ(z))` by *kottwitz-homomorphism-torus* | consistent | C02 |
| *iwasawa-iwahori*, alcove in `A` | torus; `SL_2` tree; route of R01 on `SL_2` | `U = 1`, `W̃ = T/T_0`; each `U`-orbit of edges meets `A` once; `K_x = (U ∩ K_x)I ∪ (U ∩ K_x)ṡI` | holds | R01 (citation) |
| *iwasawa-iwahori*, alcove not in `A` | `SL_2`, `H = gIg^{-1}`, `g = [[1,0],[1,1]]` | `g^{-1}x_+(2)ṡg = [[−1,1],[0,−1]] ∈ I`, so `U ṡ H = U H` | fails | C01 |
| Bruhat decomposition used in *iwasawa-iwahori* | unramified `U_3` at a hyperspecial point | quotient `U_3/𝔽_q`: split rank 1, absolute rank 3; ReductiveGroups §7.4 needs a split maximal torus | not covered | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.4.4 (*iwasawa-iwahori*) | ReductiveGroups layer 7 | yes, on `main` | no: §7.4 is the Bruhat decomposition for a split maximal torus and a Borel subgroup; the use is a minimal parabolic of a possibly non-split quotient | R01 |

- Source locators: none in the changed passages (the three targets derive their statements from sections of the roadmap); no target of the seeded sample falls in the changed or affected passages. Literature opened for the scope check: Richarz, *Schubert varieties in twisted affine flag varieties and local models*, arXiv:1011.5416v1, Cor. 1.8 (length of translations with `ρ` of `Σ_0`); Zhu, *The geometric Satake correspondence for ramified groups*, arXiv:1107.5762v3, §1, p. 7 (dimension `(2ρ, μ̄)` with the positive roots of the split form).
- Sections of this README read for the proofs: 12 (*length-and-bruhat-order*, *simple-cell-multiplication*, *iwahori-bruhat-decomposition*, *parahoric-double-cosets*, *iwahori-factorization*, *double-coset-cardinalities*, *translation-length-formula*, *dominant-coinvariant-cocharacters*, *kottwitz-homomorphism-torus*, *lang-for-pro-algebraic-groups*, *reductive-quotient-of-special-fibre*, *iwasawa-decomposition*).
- Cross-roadmap citations resolved: 1 (ReductiveGroups Layer 7, §§7.2 and 7.4, and §7a.4 for comparison), on `main`. No id the README cites is dropped by an open pull request; this pull request drops no id.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 162 roadmaps, 856 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean`, untouched by the change, gives 11 `sorry` warnings and no error. No Lean declaration is added, so no one-tactic probe applies.
- Record: no layer, section or item removed, renumbered or retitled; 45 insertions, 0 deletions. Nothing outside the pull request's own folders and its fingerprint record changes.
- Fingerprints: RG2.4.2, RG2.4.3 and RG2.4.4 are recorded `strengthened`, and each gained a target; the kind is right.
- Title and description read against the head: the description names the three targets and their sections (§§RG2.4.2–RG2.4.4), "Six roadmaps change" and "110 are `editorial` and 4 are `strengthened`" agree with the head. Filed text: none found.

Overlap check: read ReductiveGroupsPartIII, AdelicAlgebraicGroups, ReductiveGroups; nothing shared (the three added statements occur in no other roadmap on `main` or at an open head; NearbyCyclesAndCentralSheaves, in this pull request, cites them).

Source independence: changed passages only; 3 added passages compared with 2 sources (Richarz arXiv:1011.5416, Zhu arXiv:1107.5762), none shared; the passages cite no source; no layer added, removed or reordered, so contents not compared.

Research link: Layer RG2.4 states the Iwahori–Weyl group, lengths and decompositions of Bruhat–Tits (1972, 1984), Haines–Rapoport (2008) and Richarz (2016), per the README's sources. The added length formula in absolute roots is the dimension formula for Schubert varieties of ramified groups in Zhu (arXiv:1107.5762, §1), which I read; NearbyCyclesAndCentralSheaves uses the three additions.

Scope: mainstream mathematics — the additions are consequences of Bruhat–Tits theory ([Bruhat–Tits I], Publ. Math. IHÉS 41, 1972, and [Richarz], Bull. SMF 144, 2016, venues as the README lists them); the absolute-root length formula is stated in Zhu, arXiv:1107.5762 (text read; journal not checked at the publisher). No cited work is by the pull request's author.

## Not verifiable

- The journal venues of the two arXiv texts opened for the scope check: read on arXiv only.
- *translation-length-absolute-roots* for `K` other than `Ĕ`: not stated by the change and not checked (see the question).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
