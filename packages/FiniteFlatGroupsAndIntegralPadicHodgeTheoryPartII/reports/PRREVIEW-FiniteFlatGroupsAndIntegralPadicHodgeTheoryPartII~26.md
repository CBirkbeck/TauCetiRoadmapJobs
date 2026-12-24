# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `70f8b4d`. The route of §5.1 is rewritten in the three steps of KP18 Lemma 3.3.5, and its *Needs:* line now names §4.1, the Hartogs section and the purity contract; this repairs the previous review's remark on §5.1, and each step was checked against the source and the cited sections and is sound. There is no finding, so the folder is accepted with three small corrections and one format note, none blocking: two on the new route (a residue-field range and one uncited input), two carried on untouched text. Nothing is left for the human reviewers to decide.

## C01 — The route of §5.1 uses §4.1 for every perfect k, while §4.1 stands under Layer 4's convention k = 𝔽̄_p

An implementer who proves §4.1 as the Conventions scope it (“Layers 2–4 and 6 take k=F̄_p”) has not proved what §5.1's first step uses: §5.1 allows a finite k in its second case and any separably closed perfect k in its first. The route says so itself (“this is §4.1, whose argument uses only that k is perfect”), and that sentence is true: the proof of KP18 Theorem 3.3.2 (p. 178; KP18 lines 2379–2384) uses the rational comparisons, the Frobenius isomorphism away from E(u) and the localisation at (p), none of which uses that k is algebraically closed, although KP18 §3.3.1 assumes it. But the statement cited is then narrower than its use.

The smallest change: one clause in §4.1 saying that its statement holds for every perfect k, as an exception to the convention for Layers 2–4 (the Conventions already allow that “residue hypotheses are part of the individual theorem”).

## C02 — The route of §5.1 uses that a crystalline representation with finite image is unramified, and no section on its *Needs:* line states this

The step is needed only when the integral group has disconnected fibres and k is algebraically closed, to see that Γ_K maps into G°(Z_p). The fact is true and has an owner: PadicHodgeTheory §3.5 (Crystalline and semistable classification) states that for representations with finite inertia image, semistable, crystalline and unramified are equivalent. PadicHodgeTheory is already a supplier of this roadmap (§5.5) and cites nothing of this roadmap.

The smallest change: name PadicHodgeTheory §3.5 at that step and add it to §5.1's *Needs:* line.

## C03 — Untouched text: twelve supplier gaps inherited from main remain in the README

Each is a statement asked of another roadmap that no section states: `gap:scheme-local-model-representative`, `gap:scheme-local-model-hodge-immersion`, `gap:full-fixer-cutting-tensors`, `gap:parahoric-disc-purity`, `gap:full-fixer-component-reduction`, `gap:punctured-disc-torsor-patching`, `gap:tensor-isomorphism-flatness-descent`, `gap:formal-dvr-point-detection`, `gap:relative-crystalline-constants`, `gap:integral-hodge-realization-extension`, `gap:perfect-residue-period-torsor-comparison` and `gap:ordinary-levi-full-fixer`. All were on `main`; the change introduces none. §5.1's *Needs:* line now names the fourth, as §§2.4, 4.3 and 6.3 already do; that is a further use of an inherited contract, not a new one, and ReductiveGroupsPartII still has no section stating it.

The fix: state each in its supplier as a new section at the end of the layer its contract under `## Exact supplier contracts` names, and cite that section; a statement special to this roadmap is stated here instead.

## N01 — Untouched text: 197 locators of the form “<key> line N”, throughout the README (for example “KZ25 line 1183” in §2.0), point into line-numbered text extractions that readers do not have

Drop them, with the sentence of the References preamble that explains them; the theorem, section and printed-page numbers beside each already locate the claim.

## Previous findings

The previous review, of `70f8b4d`, had no finding (no R item). Its other remarks:

- C01 (§5.1's unstated tensor-descent input) — repaired: the route reads “First, restricted to `U=Spec𝔖\{(p,u)}` the imported functor is exact and faithful: this is §4.1 … Second … the dictionary of VectorBundlesAndIsocrystals §6.7 … Third … parahoric purity”; two residual points are C01 and C02 above.
- C02 (twelve inherited supplier gaps) — not repaired, untouched text: C03 above.
- N01 (197 extraction line locators) — not repaired, untouched text: N01 above.
- Question (may the integral group have disconnected fibres when k is separably closed) — answered by the new route: it works with the identity component G° and shows that Γ_K maps into G°(Z_p) in that case.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 | yes, “Kisin's functor on crystalline lattices of all weights” | yes: fully faithful tensor functor T ↦ 𝔐(T), stated as not exact, in the Kummer frame over perfect k | untouched citation |
| §5.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.25 | yes, “Integral comparisons of the Breuil–Kisin module … with its Dieudonné crystal” | yes: φ*M(H)/u onto D(H)(W), for the route's last sentence | untouched citation |
| §5.1 | ReductiveGroupsPartII §RG2.3.3 | yes, “Bruhat–Tits and parahoric group schemes” | yes: parahoric group schemes, of which the hyperspecial G°⊗W is one | untouched citation |
| §5.1 | ReductiveGroupsPartII §RG2.3.5 | yes, “integral models of stabilizers for classical and Hodge-type groups” | yes, for the fixer of the tensors; the general cutting statement is the inherited contract | untouched citation |
| §5.1 | ReductiveGroupsPartII §RG2.3.7 | yes, “Lang's theorem and lifting” | yes: H¹(𝔽_q, H) = 1 for H smooth connected, used on the closed fibre when k is finite | untouched citation, now used by name |
| §5.1 | SchemeAndStackFoundations §0.6 | yes, “Reflexive sheaves, reflexive hulls and Hartogs” | yes: `coherent_hartogs`, sections extend over a closed set of depth ≥ 2 | added by the change |
| §5.1 | SchemeAndStackFoundations §§1.15 and 2.3 | yes, torsors and `NonabelianH1` | yes: torsors, triviality iff a section, pushforward along G° → G | untouched citation |
| §5.1 | VectorBundlesAndIsocrystals §6.7, “Integral group torsors and Frobenius” | yes, the unit of that title in `### 6.7` | yes: G-torsors on a ℤ_p-scheme ↔ exact tensor functors on `Rep_{ℤ_p}(G)`, G smooth affine with connected fibres; applied to G° on U | untouched citation |

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.1, second case needs connectedness | p odd, K = ℚ_p, G = μ₂ ⊂ GL₁, L the unramified quadratic character, s = l⊗l | 𝔐(L) = 𝔖e with φ(e) = −e, e = b⊗l, b² = v a nonsquare unit; s̃ = v⁻¹e⊗e; a frame l ↦ fe needs f² = v⁻¹ in ℤ_p[[u]]^×: none (reduce mod u) | statement true; hypothesis needed | none |
| §5.1 route, Γ_K maps into G°(Z_p) when k is algebraically closed | same G = μ₂, k = 𝔽̄_p | Γ_K → μ₂ crystalline with finite image, so unramified, so trivial as Γ_K is inertia; G° = 1, frame = identity, s̃ = s | route's claim true | C02 |
| §5.1 route, step 2 | G° = 1; G° = 𝔾_m with L = ℤ_p(1) | G° = 1: one exact tensor functor, one torsor. 𝔾_m: 𝔐(ℤ_p(1)) = 𝔖{1}, free of rank 1; Pic(U) = Pic(𝔖) = 0 | dictionary and purity consistent | none |
| §5.1 route, step 3 | 𝔖 = W[[u]], closed point (p,u) | (p,u) regular sequence, depth 2: Γ(U,𝒪) = 𝔖, Hom of finite free modules extends; k finite: closed fibre trivial by Lang, lifts as 𝔖 is (p,u)-complete | sound | none |
| §5.1 route against KP18 Lemma 3.3.5 | KP18 p. 179 (lines 2404–2420) | source: exact faithful functor on D× → G°-torsor → push out to G = scheme of tensor isomorphisms → section extends; same three steps, hypothesis “ρ factors through G°(Z_p)” matched | agrees | none |
| §4.1 as used by §5.1 | k finite; k = 𝔽̄_p | KP18 3.3.2 proof: supports off E(u), φ-isomorphism, localisation at (p): no use of algebraic closedness; Conventions give Layer 4 k = 𝔽̄_p | true, cited range narrower | C01 |
| purity contract as used by §5.1 | O_E = W(k), k finite or algebraically closed | Anschuetz22 Prop. 10.3, p. 33 (line 1388): complete discretely valued E with perfect residue field (line 132), every parahoric; covers W(k)[[u]] for both cases | covers the use | none |
| Headline theorems | `Suggested.lean` | no declaration, 0 `sorry`; file unchanged against the merge base | consistent | none |

The rows of the previous review for untouched statements stand as in the previous review, of `70f8b4d`.

- Diff since `70f8b4d`: `README.md` 3 lines changed (§5.1 route, §5.1 *Needs:*, Layer 5 Dependencies); `metadata.toml` gains `core = true`, which arrives with the merge of `main` and is right for a number-theory roadmap. Against the merge base the folder differs in 8 README lines only; no heading, id, layer or Lean declaration added or removed.
- Seeded sample: none of the fifteen targets lies in changed text. §4.3, which the new route refers to, had its three locators read: KP18 Lemma 3.3.5 and Corollary 3.3.6, p. 179 (KP18 lines 2404–2424); KZ25 Proposition 3.3.2, p. 25 (KZ25 line 1083); Anschuetz22 Proposition 10.3, p. 33 (line 1388). All match. §5.1's own locator, Kisin17 Theorem 1.1.4, p. 7 (Kisin17 lines 295–302), matches the statement, both cases.
- Cross-roadmap citations resolved: 8 rows above, each section opened at this head; PadicHodgeTheory §3.5 opened for C02.
- Dependency check: `depcheck: 114 roadmaps, 521 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/Suggested.lean` exits 0 with no message. Automatic checks: all passed; the note on the bare `import Mathlib` is form only and not raised.
- Pull request text: the description's entry for this roadmap (“the route of §5.1 is rewritten in three steps, citing §4.1, VectorBundlesAndIsocrystals §6.7 and the purity contract”) is true of this head; the shared-folder line for this folder names the one other open pull request that changes it. No correction. Outside the folders the pull request owns, it changes only its fingerprint-change record.
- Filed text: none found.
- Downstream use: not rerun (an incremental re-review; no statement changed).

Overlap check: read ShimuraVarietiesPartII (main), GeometricSatakeAndFusionPartII (main) and PadicHodgeTheory (main, and its folder at this head); very-goodness, adapted deformations and the tensor frames of §§4.3–4.4 and 5.1 are owned here and cited by ShimuraVarietiesPartII; scheme local models are owned by GeometricSatakeAndFusionPartII and cited here; G-isocrystals, B(G) and the finite-inertia criterion are owned by PadicHodgeTheory and cited here. The change alters none of these. The other open pull request that changes this folder conflicts with this one only in another roadmap's README, and the description states that the two have no fixed order.

Source independence: changed passages only; 1 passage (the route of §5.1) compared with 2 sources (KP18 Lemma 3.3.5 and its proof; Kisin17 Theorem 1.1.4): own words, same three steps as the mathematics forces, no run of shared words; largest share KPZ26; arrangement not compared, no layer added, removed or reordered.

Research link: Layers 2–6 are the local tensor-display deformation theory (very-good embeddings, versal adapted deformations, ordinary lifts) behind the integral models of abelian-type Shimura varieties of Kisin–Pappas–Zhou (KPZ26, 2026) and the independence of ℓ of Kisin–Zhou (KZ25, 2025); rests on the README's summary and references and on KP18 §3.3 and KZ25 §3.3 as read here.

Scope: mainstream mathematics — arithmetic geometry; headline targets in Kisin–Pappas–Zhou, Forum of Mathematics, Pi 14 (2026), Kisin–Pappas, Publ. Math. IHÉS 128 (2018), Lau, Algebra & Number Theory 8 (2014), each read from the article's own first page; Kisin, J. Amer. Math. Soc. 30 (2017), from the README only. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds the pull request's fingerprint-change record gives for this roadmap's units: the fingerprint report could not be made at this head, so the record's entries for §5.1 and Layer 5 were not compared with the change.
- The venue of Kisin17 (J. Amer. Math. Soc. 30 (2017), 819–914): the copy read is the author's version, which does not print it.

## Source issues

- none

## For the human reviewers

- none
