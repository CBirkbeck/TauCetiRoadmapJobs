# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 58 lines changed since `1fc077c`. Two README lines changed: the *Needs:* line of §2.0 and the contract paragraph for VectorBundlesAndIsocrystals now cite that roadmap's §1.1 and §6.7 in place of its Layers 1 and 6, which repairs the one remark of the previous review that concerned the change; both sections exist at this head and state what is used. The other 54 lines are the generated progress and status files, which arrive with the merge of `main` and carry no statement of the roadmap. There is no finding, so the folder is accepted with two small corrections and one format note, none blocking, all three about untouched text and carried from the previous review. One question for the author remains; nothing is left for the human reviewers to decide.

## C01 — Untouched text: §5.1 (Hyperspecial Breuil–Kisin tensor frames), lines 1148–1152, imports an “integral reductive tensor-descent theorem” that no section on its *Needs:* line states

An implementer of §5.1 cannot tell where the reductive torsor over Spec 𝔖 that the route trivializes comes from. Of the sections §5.1 cites, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 gives a fully faithful tensor functor (not an exact one), and VectorBundlesAndIsocrystals §6.7 turns exact tensor functors into torsors. KP18 (Lemma 3.3.5 and its proof, p. 179; KP18 lines 2404–2420) obtains the frame in three steps: exactness on the punctured spectrum (KP18 Theorem 3.3.2), the torsor this gives there, and the extension of the resulting isomorphism through the closed point. §5.1's *Needs:* line cites none of the exactness statement, the extension of reductive torsors across the closed point, or §4.1.

The fix: name the three steps in the route and cite where each is stated: the exactness (§4.1 states it, under Layer 4's k = 𝔽̄_p, while §5.1 also allows finite k), the dictionary of VectorBundlesAndIsocrystals §6.7, and the purity statement §4.3 cites.

## C02 — Untouched text: twelve supplier gaps inherited from main remain in the README

Each is a statement asked of another roadmap that no section states: `gap:scheme-local-model-representative`, `gap:scheme-local-model-hodge-immersion`, `gap:full-fixer-cutting-tensors`, `gap:parahoric-disc-purity`, `gap:full-fixer-component-reduction`, `gap:punctured-disc-torsor-patching`, `gap:tensor-isomorphism-flatness-descent`, `gap:formal-dvr-point-detection`, `gap:relative-crystalline-constants`, `gap:integral-hodge-realization-extension`, `gap:perfect-residue-period-torsor-comparison` and `gap:ordinary-levi-full-fixer`. All were on `main`; the change introduces none.

The fix: state each in its supplier as a new section at the end of the layer its contract under `## Exact supplier contracts` names, and cite that section; a statement special to this roadmap is stated here instead.

## N01 — Untouched text: 197 locators of the form “<key> line N”, throughout the README (for example “KZ25 line 1183” in §2.0), point into line-numbered text extractions that readers do not have

Drop them, with the sentence of the References preamble that explains them; the theorem, section and printed-page numbers beside each already locate the claim.

## Questions for the author

- In §5.1 the first case (k separably closed) does not require the integral group to be connected, while the second (k finite) does. Is a reductive ℤ_p-group with disconnected fibres meant in the first case? If so the Tannakian step needs the dictionary for that group, whereas VectorBundlesAndIsocrystals §6.7 states it for a smooth affine group with connected fibres. What stopped me: the README does not say whether “reductive group over Z_p” allows disconnected fibres.

## Previous findings

The previous review, of `1fc077c`, had no finding (no R item). Its other remarks:

- C01 (three VectorBundlesAndIsocrystals citations left as layer citations) — repaired: line 492 reads “VectorBundlesAndIsocrystals §1.1, “Finite isocrystals over the completed maximal unramified coefficient field””; line 1657 reads “§1.1 … its §6.7, “Integral group torsors and Frobenius””. No layer citation by a unit's title remains for that roadmap.
- C02 (§5.1's unstated tensor-descent input) — not repaired, untouched text: C01 above.
- C03 (twelve inherited supplier gaps) — not repaired, untouched text: C02 above.
- N01 (197 extraction line locators) — not repaired, untouched text: N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.0 | VectorBundlesAndIsocrystals §1.1, “Finite isocrystals over the completed maximal unramified coefficient field” | yes: `### 1.1 Coefficient category and rational blocks`, the unit its first `####` | yes: finite L-spaces with bijective σ-semilinear Φ, E = ℚ_p, L = ℚ̆_p, with tensor products and intertwiner algebras | rewritten citation |
| §2.0 | PadicHodgeTheory §5.5 | yes, “General residue fields and the tensor torsor” | yes: σ-conjugacy on G(ℚ̆_p), B(G), the Newton cocharacter ν_b | untouched |
| §2.0 | ReductiveGroupsPartII §RG2.3.3 | yes, “Bruhat–Tits and parahoric group schemes” | yes: the parahoric models §6.1's Newton Levi refers to | untouched |
| Contract paragraph (line 1657) | VectorBundlesAndIsocrystals §1.1 | yes, as above | yes: “supplies finite tensor isocrystals” is true of the unit | rewritten citation |
| Contract paragraph (line 1657) | VectorBundlesAndIsocrystals §6.7, “Integral group torsors and Frobenius” | yes: `### 6.7 The integral boundary and group torsors`, the unit a `####` in it | yes: G-torsors on a ℤ_p-scheme ↔ exact tensor functors on `Rep_{ℤ_p}(G)`, G smooth affine with connected fibres | rewritten citation; applied to the connected parahoric |

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.0 J_b (sampled; *Needs:* line changed), G = 𝔾_m, b = p | equation g⁻¹pσ(g) = p | σ(g) = g, so J_b(ℚ_p) = ℚ_p×, strictly larger than ℤ_p× | Check true | none |
| §2.0, G = GL₂, b = diag(p,1) | bσ(g) = gb entrywise, g = [[a,x],[y,d]] | σ(a) = a, σ(d) = d, pσ(x) = x, σ(y) = py; valuations force x = y = 0; J_b = (ℚ_p×)², slopes (1,0), M_b diagonal | Check true | none |
| §2.0, b = [[0,1],[p,0]] | b² = p, slope 1/2 | ν_b central, M_b = GL₂; End of the simple slope-1/2 isocrystal is the quaternion division algebra, J_b(ℚ_p) = D× ≠ ℚ_p(√p)× | Check true | none |
| §2.0 against its two sources | KZ25 §3.4.4; Kisin17 (1.2.12) | KZ25: g⁻¹bσ(g) = b, reductive over ℚ_p, J_b(ℚ_p) ⊂ M(ℚ̆_p) for b = σ(ṫ); Kisin17: σ(g) = b⁻¹gb, the same equation; J_b ≅ M_b over L, inner form | agree | none |
| VectorBundlesAndIsocrystals §1.1 unit as cited | E = ℚ_p; rank 0; rank 1 with Φ = pσ | E = ℚ_p gives L = W(𝔽̄_p)[1/p] = K₀ of Layer 2; zero object allowed; rank 1: slope 1, End = ℚ_p | the cited unit is the category §2.0's G-isocrystal takes values in | none |
| citation keeps its object | VectorBundlesAndIsocrystals README at `1fc077c` and at this head | unit titles identical; `### 1.1` and `### 6.7` hold them at both | resolves | none |
| Headline theorems | `Suggested.lean` | no declaration, 0 `sorry`; file unchanged since `1fc077c` and against the merge base | consistent | none |

The rows of the previous review for untouched statements stand as in the previous review, of `1fc077c`.

- Diff since `1fc077c`: `README.md` 2 lines changed (4 of the 58 counted lines); `PROGRESS.md` +9 and `STATUS.md` 45 lines, both generated and identical to `main`'s. Against the merge base the folder differs in 6 README lines only; no heading, id, layer or Lean declaration added or removed.
- Seeded sample: of the fifteen targets only §2.0 lies in changed text. Its two source locators read at their places: KZ25 §3.4.4, printed p. 27 (KZ25 lines 1177–1188); Kisin17 (1.2.12), printed p. 14 (Kisin17 lines 643–648). Both match.
- Cross-roadmap citations resolved: 5 rows above, each heading opened at this head.
- Dependency check: `depcheck: 38 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/Suggested.lean` exits 0 with no message.
- Automatic checks: all passed; the note on the bare `import Mathlib` is form only and not raised.
- Pull request text: the description has no entry for this README; its general sentence, that citations naming a single section's title now name that section, is now true of every changed line here. The title describes the pull request as a whole. No correction.
- Downstream use: not rerun (an incremental re-review; no statement changed).

Overlap check: read ShimuraVarietiesPartII (main), GeometricSatakeAndFusionPartII (main) and PadicHodgeTheory (main, and its folder at this head); very-goodness, adapted deformations and the tensor frames of §§4.3–4.4 are owned here and cited by ShimuraVarietiesPartII; scheme local models are owned by GeometricSatakeAndFusionPartII and cited here; G-isocrystals and B(G) are owned by PadicHodgeTheory §5.5 and cited here. The change alters none of these. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; the two changed lines cite roadmap sections and carry no source wording, so 0 passages compared with 0 sources (§2.0's untouched statement was set beside KZ25 §3.4.4 and Kisin17 (1.2.12): own words, nothing shared beyond the defining formula); largest share KPZ26; arrangement not compared, no layer added, removed or reordered.

Research link: Layers 2–6 are the local tensor-display deformation theory (very-good embeddings, versal adapted deformations, ordinary lifts) behind the integral models of abelian-type Shimura varieties of Kisin–Pappas–Zhou (KPZ26, 2026) and the independence of ℓ of Kisin–Zhou (KZ25, 2025); rests on the README's summary and references and on KP18 §3.3 and KZ25 §3.3 as read here.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
