# Review of GroupSchemesOverABase (pull request #9810 at 323d26a)
**Verdict:** accepted

**Summary.** An incremental re-review of the 26 lines changed since `0da11d3`. The one finding of the previous review is repaired: §5.6 now has its Lean statement over an arbitrary base, at the README's generality, and the README names it; the compatibility clause and the bookkeeping lists asked for are there as well. No finding remains. There are three small corrections, none blocking (one on the pull request's description, two on text this pull request did not write), and nothing is left for a human to decide.

## C01 — The description still announces an addition to SchemeAndStackFoundations that this head no longer makes

The description says the general statements are added to their owners, among them “tangent modules of a group scheme over a base in SchemeAndStackFoundations”, and its list of supplier additions names `TauCetiRoadmap/SchemeAndStackFoundations`. At this head the pull request changes no file of that folder: its diff against `main` touches AbelianDualityAndLifting, AbelianSchemesAndArithmeticModuli, GroupSchemesOverABase, ShimuraCompactifications and the fingerprint record only, and `TauCetiRoadmap/SchemeAndStackFoundations/README.md` has no §3.15 (Layer 3 ends its additions at what `main` has). A reader of the description expects four supplier folders and finds three. Drop that clause and that folder from the two sentences, and say instead where tangent modules are cited from. (`TauCetiRoadmap/AbelianDualityAndLifting/README.md`, lines 239, 250 and 253, still cites SchemeAndStackFoundations §3.15; that folder has its own review.) What the description says of this folder is right: the theorem for §5.6 appended to `Suggested.lean`, and the supplier sections and consumer recorded.

## C02 — Untouched text: the README's layer guide and the Lean headline list stop before §4.10

In `TauCetiRoadmap/GroupSchemesOverABase/README.md`, line 54, the guide says Layer 4 “ends with Perrin's approximation”, although §4.10 follows it; the headline list of the module docstring of `TauCetiRoadmap/GroupSchemesOverABase/Suggested.lean` (lines 17–33) ends at §4.9, although the file states the three §4.10 theorems and now `etale_zsmul_id_of_isUnit` of §5.6. A separate pull request would extend the guide and the list by multiplication by an invertible integer (§§4.10 and 5.6). These lines are not this pull request's, and an addition to a supplier changes no existing line.

## C03 — Untouched text: supplier citations in Layer 6 and §7.4 list ids with no sign of their own

In `TauCetiRoadmap/GroupSchemesOverABase/README.md`, lines 1167–1168 and 1238, the lists read “ReductiveGroups §8.1, 9B and Layer 9D”, “SchubertGeometry S3 and S7”, “EquivariantIntersectionTheory 1.1 and 1.3” and “ReductiveGroups §8.2, 9B”. This roadmap has sections 1.1 and 1.3 of its own, so the unsigned ids can be read as its own and the supplier edge lost. A separate pull request would write `ReductiveGroups §§8.1, 9B and ReductiveGroups Layer 9D`, `SchubertGeometry §§S3 and S7`, `EquivariantIntersectionTheory §§1.1 and 1.3` and `ReductiveGroups §§8.2, 9B`. None of these lines is changed or affected here.

## Previous findings

- R01 — repaired: `Suggested.lean` line 431 states `etale_zsmul_id_of_isUnit` for any scheme `S`, `CommGrp (Over S)`, `Smooth G.X.hom`, `IsUnit` of `n` in the global functions; README §5.6 line 1065 names it.
- C01 (compatibility with `[n]`) — repaired: “This identification commutes with `[n]` because `[n]` preserves the multiplication and unit used in its construction.”
- C02 (guide and headline list stop before §4.10) — not repaired, text that is not the pull request's: C02 above.
- C03 (unsigned section lists in Layer 6 and §7.4) — not repaired, text that is not the pull request's: C03 above.
- N01 (bookkeeping lists) — repaired: Layer 5 Dependencies, the SchemeAndStackFoundations contract and the downstream consumers each name §5.6 with §§3.8 and 4.1, respectively AbelianDualityAndLifting §2.3.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.6 Lean signature against the README | elaborated type by `#check @` | `∀ S G [Smooth G.X.hom] (n : ℤ), IsUnit ↑n → Etale ((n • 𝟙 G).hom.hom.hom.left)`; README: any `S`, smooth commutative `G`, `n` invertible in `Γ(S, O_S)` | same generality; no Noetherian, connectedness or quasi-compactness binder | none |
| §5.6 against §4.10 (“for `S` the spectrum of a field this is `etale_zsmul_id`”) | scratch derivation of the field statement from the new one | `(n : k) ≠ 0` gives `IsUnit` in `Γ(Spec k, ⊤)` through `ΓSpecIso`; the derivation elaborates with no error | the field case is the instance claimed | none |
| §5.6 signature, one-tactic probe | `infer_instance`; `simp` | no `Etale` instance found; `simp` leaves `Etale ((𝟙 G.X ^ n).left)` | not padding, not closed by the library | none |
| §5.6 signature, degenerate inputs | `S = ∅`; `n = 0` over a nonzero ring; `n = p` over `𝔽_p`; `n = ±1` | zero ring: every `n` a unit, `G = ∅`, map étale; `0`, `p` not units, hypothesis fails as it must (`[p] = 0` on `𝔾_a` not étale); `[±1]` isomorphisms | hypothesis is exactly invertibility | none |
| Added compatibility sentence of the route | `𝔾_m`, `η = dt/t`, `n = 2`; a general homomorphism `h` | `[2]^*η = 2η`; `(h × h)` commutes with `(g, g′) ↦ (gg′, g′)` and `h ∘ e = e`, the two maps the isomorphism is built from | the identification is natural for homomorphisms | none |
| Layer 5 Dependencies and contract lines | SchemeAndStackFoundations §§3.8, 4.1 at this head and on main | §3.8 states `Ω¹_{G/S} ≅ f^*e^*Ω¹_{G/S}` for a group scheme; §4.1 states the torsor of lifts and étale iff formally étale for locally finitely presented maps | the added lines say what the sections give | none |
| Consumer line | AbelianDualityAndLifting §2.3 at this head (README lines 428, 439, 1228) | cites §5.6 for (étale multiplication), any base, and §4.10 for the field case | the consumer entry is true | none |

The rows of the untouched statements stand as in the previous review, of `0da11d3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.6 | SchemeAndStackFoundations §3.8 | yes, on main and at this head | yes: the invariant-differentials isomorphism for every group scheme | naturality is by construction, as the route now says |
| 5.6 | SchemeAndStackFoundations §4.1 | yes, on main and at this head | yes: torsor of lifts of a smooth map, étale iff formally étale under local finite presentation | both hypotheses hold in the route |

- Source locators: none added or changed by the diff; no seeded target lies in the changed passages (§5.6 cites supplier sections only).
- Library: Tau Ceti `AlgebraicGeometry/GroupScheme/Etale.lean` (`CategoryTheory.Grp.etale_kernel_hom`, `etale_iff_etale_kernel`) reopened at the pin: a kernel criterion, not §5.6; the elliptic `etale_mulBy_left_of_forall_intCast_ne_zero` is the special case the consumer names.
- Cross-roadmap citations: 2 supplier citations of §5.6 and the consumer's 3 citations of §5.6 resolved at this head.
- Automatic checks: all passed at this head (targeted build, dependency check, section check, supplier-gap check). Own runs: `depcheck: 168 roadmaps, 1156 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 29 `sorry` warnings and nothing else; the new declaration has a docstring, is a `theorem`, appended at the end of the file with no existing line changed.
- Fingerprints: 6 transitions (Layer 5 and §§5.1–5.5), all recorded `editorial` and read so by the check; each changes only through the sentence added to the shared Dependencies paragraph, which is scoped to §5.6: no hypothesis, conclusion or supporting result of §§5.1–5.5 changes. Correct.
- Record and outside changes: no layer or item removed or retitled against the merge base; `core = true` present; the diff against `main` outside the pull request's own four folders and its fingerprint record is empty.
- Filed text: none found.

Overlap check: read ReductiveGroups (main and the open revisions #2450, #3027, #4629, #5447, #6810), PurityForFlatCohomology and ReductiveGroupsPartIII (main); nothing shared with §5.6, as in the previous review. #8589 conflicts with this pull request in this folder; the description states the order (#8589 first, this one rebased on it). #6810 merges cleanly.

Source independence: changed passages only; 2 passages (the added compatibility sentence, the new docstring) compared with 2 sources (conrad-rgs, Stacks 047I), none shared; largest share: none, the changed passages carry 0 source locators; arrangement not compared again, no layer added, removed or reordered.

Research link: §5.6 extends the field multiplication theorem to the relative group-scheme theory of Demazure–Grothendieck (SGA 3, 1970). Conrad (2014), p. 269, uses its differential calculation in reductive structure theory. The README and AbelianDualityAndLifting §2.3 identify its further use in isogeny theory.

Scope: mainstream mathematics — §5.6 is the relative form of the field theorem 4.10. Its key step is in Conrad, *Reductive group schemes* (Société mathématique de France, 2014; the copyright line read on the author's copy). The roadmap rests on SGA 3 (Springer LNM 151–153, 1970, as its references give it). No cited author matches the pull request's author.

## Not verifiable

- none within the changed and affected passages; the seeded targets outside them were not reopened in this incremental re-review.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
