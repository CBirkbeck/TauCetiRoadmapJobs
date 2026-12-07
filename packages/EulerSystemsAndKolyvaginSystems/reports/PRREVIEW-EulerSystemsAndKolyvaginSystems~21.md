# Review of EulerSystemsAndKolyvaginSystems (pull request #4458 at 2f85327)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `b1a7249`, all in `README.md`: a new Conventions paragraph on alternative proof hypotheses, a Hom-vanishing branch with its Checks in §4.10, and code spans in §§8.40–8.41. The new branch of §4.10 is mathematically right: the composition-factor and Goursat argument does give a simultaneous selection at every prime, and its three Checks are true. Accepted, with no finding; one small correction (a hypothesis of the new branch that its own argument does not use) and two format notes carried from the previous review, none blocking. One licence point and one untested source are left for the human reviewers, as before.

## C01 — The Hom-vanishing branch of §4.10 asks for absolute irreducibility, which its argument does not use

The new paragraph of §4.10 (line 2875) proves the selection "under `Hyp(K,T)` … when the residual representation is absolutely irreducible and `Hom_(𝔽_p[G_K])(T/𝔭T,T^*[𝔭])=0`". An implementer, or a consumer checking hypotheses, would carry absolute irreducibility as a third condition, against the rule the new Conventions paragraph states two screens earlier, that a shared prerequisite exposes only the hypotheses of the branch used.

The irreducibility in `Hyp(K,T)(ii)` already suffices. If `T/𝔭T` is a simple `k[G_K]`-module and `S` a simple `𝔽_p[G_K]`-submodule, then `Σ_{λ∈k^×} λS` is `k[G_K]`-stable and nonzero, so it is all of `T/𝔭T`: the restriction of scalars is a sum of copies of `S`. The same holds for `T^*[𝔭]` with some simple `S′`. Every composition factor of a `ℤ_p[G_K]`-submodule of `W_M` is then `S`, every one of a submodule of `W_M^*` is `S′`, and the Hom-vanishing says exactly `S ≇ S′`; Goursat's lemma needs nothing more.

The smallest change: drop "is absolutely irreducible and" (the sentence then reads "under `Hyp(K,T)` … when `Hom_(𝔽_p[G_K])(T/𝔭T,T^*[𝔭])=0`"), or say that absolute irreducibility is kept only to match `(H.1)` of §1.12.

## N01 — Section 8.41 still sets some of its mathematics outside code spans

§8.40 is now consistent. In §8.41 "(H.0)–(H.5)" (line 5744), "H̃²(ℤ[1/S],𝐓;Δ⁺)" (line 5758) and the Checks' "T⁺=T", "χ=1" remain bare text where §1.12 and the rest of the README use backticks.

## N02 — Untouched text: §1.12 (line 989), a reference by label

"the counterexample in arbitrary-subquotient counterexample" still points at nothing a reader can find. The change does not touch it.

## Previous findings

The previous review had no finding (R-numbered); its format notes are accounted for here.

- N01 — partly repaired: §8.40 now writes `p≥5`, `(H.4a)`, `(H.4b)`, `H⁰(ℚ_p,T⁻/ϖT⁻)`, `H²(ℚ_p,𝐓⁺)[I]` in code spans; §8.41 keeps some bare formulas; written again as N01.
- N02 — not repaired (untouched text): "excluded by the counterexample in arbitrary-subquotient counterexample", now line 989; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.10 new branch: joint image of `(κ,η)|G_L` is the product of the images | `A ⊆ W_M`, `B ⊆ W_M^*` the two images; Goursat on `ℤ_p[G_K]`-submodule `J ⊆ A×B` | `J` surjects on both, so `J` is the graph of `A/A′ ≅ B/B′`; factors of `A` are all `S`, of `B` all `S′`, `S ≇ S′` ⇒ `A/A′=0`, `J=A×B` | true | none |
| §4.10 new branch: Hom-vanishing ⇔ no common simple factor | `T/𝔭T` simple over `k`, restricted to `𝔽_p` | restriction `≅ S^a`, dual side `≅ S′^b`; `Hom(S^a,S′^b)=0 ⇔ S≇S′`; absolute irreducibility not used | true | C01 |
| §4.10 new branch: independent choice "including their affine shifts at τ" | one class, any `p` | `κ(γτ)=κ(γ)+κ(τ)` mod `(τ−1)`; bad set is empty or a coset of a proper subgroup, so a good `a∈A` exists; same for `b∈B`; lift `(a,b)` | true | none |
| §4.10 Check 1: at `p=2` two cosets can cover | `G=ℤ/2`, `H=H′=0`, cosets `{0}`,`{1}`; `H≠H′` of index 2 in `(ℤ/2)²` | same subgroup, complementary cosets: union `= G`; distinct index-2 subgroups: `1/2+1/2−1/4=3/4<1`, so covering forces `H=H′` | true | none |
| §4.10 Check 2: rank one, `τ=1` | cocycle at identity | `κ(1)=0`, so both bad sets are subgroups (proper when the order is positive); no group is a union of two proper subgroups | true | none |
| §4.10 Check 3: prime-field constituents | `T̄ ≇ T̄^*` over `k=𝔽₄` but Frobenius-conjugate | restrictions to `𝔽₂` share the simple factor `S`, so `Hom_{𝔽₂[G]} ≠ 0` and the graph subgroup can occur | true | none |
| §4.10, changed sentence "where the odd-prime branch uses `p>2`" | `p=3`; `p=2` | two cosets of index `≥p`: `2/3<1` at `p=3`; `2/2=1` at `p=2`, the count fails | consistent | none |
| Conventions: "§§4.20, 8.27, 8.30 and 8.41 use the Mazur–Rubin selection … not `Hyp(K,T)` and `p>2`" | the four `*Needs:*` lines | §4.20: 4.16, 3.3, 0.6, 0.4; §8.27, §8.30: 4.20, 1.12, 8.x; §8.41: 8.40, 4.20(b); none lists §4.3 or §4.10 | true | none |
| Conventions: "does not … extend §§8.40–8.41 beyond their odd-prime domain" | §8.40 (line 5725), §4.17(a) (line 3112) | §8.40: "Let p be odd"; §4.17(a) keeps "`p > 2` and `Hyp(K,T)`"; no dyadic Selmer bound appears | true | none |
| §4.10: "§1.12's MR04 prime-field condition" | §1.12 (line 948) | `(H.4a) Hom_{𝔽_p[[G_ℚ]]}(T/mT, T^*[m]) = 0`: over the prime field, as cited | agrees | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `b1a7249`.

- Source locators checked against the text: 0 new. The changed sentences cite Rubin, Chapter V, proof of Lemma 2.1, which could not be read (below); the code-span edits of §§8.40–8.41 change no locator.
- Seeded sample: of the fifteen targets only §1.12 is cited by a changed passage; its `(H.4a)` was read at line 948 and agrees. None lies in a changed passage.
- Sections of this README resolved for the changed sentences: §§1.10, 1.12, 1.21, 4.3, 4.10, 4.17, 4.20, 8.27, 8.30, 8.40, 8.41, present with the subjects assumed.
- Cross-roadmap citations: the change adds none. BeilinsonFlach §6 (this pull request) cites §1.12's `(H.4a)` at `p=3` and §§8.40–8.41, consistently with the head. No other roadmap, on `main` or open, states Rubin's selection lemma or a Goursat form of it.
- Record: no layer or item removed, retitled or renumbered against the merge base (`a0b608e`); headings added by the pull request: 8.40, 8.41 and the `klz17` reference entry, as before.
- Dependency check: `depcheck: 52 roadmaps, 231 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Automatic checks at this head: all pass. No file changed outside the four folders the pull request owns.
- Elaboration of `Suggested.lean` (unchanged): two warnings, both `declaration uses sorry` (102:8, 120:8). No Lean statement is changed; the selection lemma is not statable at the pins (no Euler-system or derivative-class carrier) and nothing is stated in its place.
- Title and description against the head: the closing paragraph "Prime-selection contract (2f85327)" states the Conventions paragraph, the §4.10 branch with the rank-one `τ=1` case, and that the Greenberg bounds are not extended to `p=2`; "No dyadic Euler-system Selmer bound is asserted" still holds (§4.17(a) keeps `p>2`). No correction.

Overlap check: read HeegnerPointEulerSystems, SelmerIwasawaCohomology, EulerSystemsCyclotomicMainConjecture (and ModularIwasawaMainConjecturesPartII by search); nothing shared. No id this README cites is dropped by an open pull request and none is defined only by an open revision. Four open pull requests conflict with this one in other roadmaps' folders only, not in this one.

Source independence: changed passages only; 2 new passages (the Conventions paragraph, the §4.10 branch and Checks) have no source counterpart that could be read: Rubin, Euler Systems, the source with the largest share of locators, is not legally readable here; the argument of the new branch is the roadmap's own and replaces the source's count. The §§8.40–8.41 edits add code spans only. Arrangement not compared (no layer added, removed or reordered).

Research link: Sections 8.40–8.41 are the Greenberg-condition refinement of Mazur–Rubin (2004) proved in Kings–Loeffler–Zerbes (2017), §12, which those authors use for their Rankin–Selberg Iwasawa divisibility and Bloch–Kato vanishing (their Theorems 11.4.3, 11.6.4). Rests on klz17, read, and the README's References.

## Not verifiable

- Rubin, Euler Systems, Chapter V, Lemmas 2.1 and 2.3: the sources service finds no legal copy (the host the README links is in no licence class). That the source's proof uses `p>2` exactly at the two-coset count was checked by redoing the count, not against the text.
- Mazur–Rubin 2004 (the memoir), §3.5 and Proposition 3.6.1: paywalled, and the copy the README links is on a third party's page; `(H.4a)` was checked against §1.12 of this README only.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md`, §§1.12, 4.20, 8.5, 8.18, 8.19 (text already on `main`): the Mazur–Rubin "Kolyvagin systems" links point to a copy on a third party's institutional page, not an author's page or the publisher.
- **Not tested.** Rubin's "Euler Systems", the source with the largest share of locators and the one §4.10 cites, could not be read legally (its linked host is unclassified); the new §4.10 branch was verified by computation, not against the text.
