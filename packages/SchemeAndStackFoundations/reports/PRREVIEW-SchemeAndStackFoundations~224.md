# Review of SchemeAndStackFoundations (pull request #9941 at f94006c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 135 changed lines since `c622521`. I checked the four sections this pull request adds as a supplier (§§1.35, 4.27, 4.28 and 5.14), the seven list lines it adds (two Dependencies sentences and the Downstream consumers entry), the two Stacks lemmas the repaired §4.27 now leans on, and the uses AbelianDualityAndLiftingPartII makes of the new sections. The previous review's finding on §4.27(b) is repaired, as are its two small corrections and its format note, and no finding remains. There are three small corrections, none blocking: one sentence of the description is contradicted by the merge order for #9840, the 46 fingerprint changes carry no classification, and "principal" in §4.27(b) should read "nonzero principal". Nothing is left for a human to decide.

## C01 — The description says all four same-id pull requests merge before this one, but #9840 merges after it

The description's paragraph on shared ids says: "Four other open pull requests add sections with the same ids at the same layer ends of SchemeAndStackFoundations, and the merge order below merges all four before this one", and later that "The merge order lists #6898, #7915, #8113 and #9840 among the revisions whose numbering this roadmap cites". The merge-order chain of the same description names #6898, #7915 and #8113 and does not name #9840, and its shared-folder line for `SchemeAndStackFoundations` reads "… → #9165 → **this pull request** → #9840 → …". The board's merge order agrees: AbelianDualityAndLiftingPartII stands before CrystalsAndSyntomicWindows. So against #9840 the renumbering of §4.27 falls on #9840, not here.

The text that would be right: three of the four (#6898, #7915, #8113) merge before this pull request, and this pull request's §§4.27, 4.28 and 5.14 take the first ids those leave free; #9840 merges after it and renumbers its own §4.27.

## C02 — The 46 units of Layers 4 and 5 whose fingerprints move are classified nowhere

The two sentences added to the Dependencies of Layers 4 and 5 change the fingerprint of the two layers and of each of their 44 sections on `main` (§§4.1–4.26 and 5.1–5.13 with the labelled 5.5.1–5.5.5). The description says so ("move the fingerprints of the 46 units … without changing what any of them asks"), but the pull request has no file under `goals/fingerprint-changes/`, so each of the 46 stands unclassified. Reading the change: each sentence only records that a new section (§4.28, §5.14) uses an earlier layer's section, and no hypothesis or conclusion of an existing unit moves. `tauceti-roadmap fingerprints --pr 9941 --kinds FILE` writes the record file to fill in.

## C03 — In §4.27(b), a principal kernel gives a small extension only when it is nonzero

At line 9423 the text reads "when `J` is principal, so that `B → A` is a small extension (§4.2)". §4.2 (line 7568) asks the kernel to be a *nonzero* principal ideal, so `J = 0` (`B = A`) is principal and gives no small extension; both obstruction groups are then zero and nothing stated is affected. "when `J` is nonzero and principal" makes the clause exact.

## Verified sound

Previous findings, checked at this head:

- R01 (§4.27(b) used §4.6's class beyond small extensions): **repaired.** Line 9419: "That obstruction is the class of Stacks, Lemma 92.23.1 (08V5), part (1), for `U → Spec A ⊂ Spec B` and `G = O_Z ⊗_k J`", with §4.6 named only "when `J` is principal"; the route (line 9438) runs §4.6's Čech argument "with `J` in place of the kernel there". Both locators are ones §4.6 already gives (lines 7770 and 7776).
- C01 (same-id adders not described): **repaired** in the description, up to the slip about #9840 (C01 above).
- C02 (§4.28(a) flat locus): **repaired.** Line 9458: "some open `V ⊆ Y` flat over `S` contains the image of `Z`", and §4.27(a) is applied to `V_B`.
- N01 (lists): **repaired.** Lines 9502–9503, 10455 and 10499–10504.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.27(b) obstruction for any `J` | `B = k[x,y]/(x,y)² → k`, `J = k²`; `J = (ε)`; `J = 0` | `G = O_Z ⊗ k²`, `Ext²(Ω[0], G) = H²(Z,T_Z)²`, class defined by 08V5(1); principal: §4.6's class; `J = 0`: groups `0`, not a small extension | holds | C03 |
| §4.27(b) route, Stacks 0D14 for every first-order thickening | `Spec A ⊂ Spec B` with `J² = 0`, `J` of any dimension | 0D14 assumes only a first-order thickening and flat lifts: torsor under `Ext¹(NL, f^*C)`, automorphisms `Ext⁰`; on affines `Ext¹ = 0` | holds | none |
| §4.27(c), second clause | `h = id`, `U₂ = U`; `J = k²` | both sides the 08V5 class in `H²(Z,T_Z) ⊗ J`; equality is a tautology; defined for `J = k²` now | holds | none |
| §4.27(a) | `k[ε] → k`, origin of `𝔸¹`; `U = Y_A` | `N = k`, `H¹ = 0`, lifts `(x − aε)` a `k`-torsor; `N = 0`, unique lift `Y` | holds | none |
| §4.28(a) lifting condition through a flat open `V` | `Y = V(tX₁) ⊂ ℙ¹_{k[[t]]}`, `Z` a closed point of the special fibre; `Y = ℙ¹_S`, `Z` a point | local ring `k[[t]][x]/(tx)` or `k[x]`, `t`-torsion, no flat open contains `Z`, nothing claimed; `V = Y`, `N = k`, `H¹ = 0`, lifts exist, `H = ℙ¹_S` smooth | holds | none |
| §4.28(a) closedness step | `U′ ⊆ V_B` closed with `|U′| = |Z|` | `|Y_B| = |Y_k|`, `|Z|` closed there, so the immersion `U′ → Y_B` has closed image and is a closed immersion | holds | none |
| §4.28(b) | `X₀ = Y_{R/I}`; `X₀ = ∅`; `I = 0` | `X = Y`; `X = ∅`; `X = X₀` | holds | none |
| §1.35 | trivial `μ_p`-torsor in characteristic `p`; trivial `G`-torsor | `k[s]/(s−1)ᵖ` nonreduced, excluded by the hypothesis; smooth iff `G` is | holds | none |
| §5.14(a), (b) | `[1 : x]` on `ℙ¹`; `|ι| = 1`; `a = 0` | `(x + εs₁)/(1 + εs₀) = x + ε(s₁ − xs₀)`, kernel `(1, x)`; `T_ℙ = 0`, `O_X ≅ L`; `f′ = f` | holds | none |
| Layer 4 Dependencies sentence (lines 9502–9503) | §4.28's *Needs:* | `§0.14, §1.31, §4.2, §4.14, §4.27`: the two cross-layer items are §0.14 and §1.31 | true | none |
| Layer 5 Dependencies sentence (line 10455) | §5.14's *Needs:* | `§0.3, §4.1, §5.4`; §4.1 is Layer 4's | true | none |
| Downstream consumers entry (lines 10499–10504) | the consumer's citations | §1.35 in its 1.2 and 1.6; §§4.27, 4.28 in its 2.3 and 2.4; §5.14 in its 2.4; §§0.14, 1.15, 1.31, 2.3, 2.6, 2.9, 2.10, 4.2, 4.14 in its supplier entry | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.35 | SchemeAndStackFoundations §1.15 | yes | yes: `IsTorsor`, fppf-local sections | internal; no other roadmap cited |
| 4.27 | SchemeAndStackFoundations §§2.6, 4.1, 4.2, 4.6 | yes | yes: Čech comparison; torsor of lifts; small extensions (nonzero principal kernel); the class for principal `J` and the Čech route | internal |
| 4.28 | SchemeAndStackFoundations §§0.14, 1.31, 4.2, 4.14, 4.27 | yes | yes | internal |
| 5.14 | SchemeAndStackFoundations §§0.3, 4.1, 5.4 | yes | yes | internal |

- Source locators checked against the text this round: 2. Stacks, Lemma 91.8.1 (0D14), Deformation Theory: a first-order thickening `S ⊂ S′` and flat lifts, part (1) a torsor under `Ext¹(NL_{X/S}, f^*C_{S/S′})`, part (2) automorphisms `Ext⁰`. Stacks, Lemma 92.23.1 (08V5), The Cotangent Complex: part (1) a class in `Ext²(L_f, G)` whose vanishing is equivalent to a solution. The locators 02VL, 02HX and 0CZU stand in text unchanged since the previous review read them. The seeded sample falls outside the changed and affected text, and no locator is flagged unverified.
- Cross-roadmap citations resolved: the consumer's citations of §§1.35, 4.27, 4.28 and 5.14 (its §§1.2, 1.6, 2.3, 2.4, its Layer 1 and 2 Dependencies and its supplier entry) all resolve to the new sections, and its §2.3(c) reads §4.28(a)'s lifting condition as stated. The new sections cite no other roadmap.
- Record: the README at the merge base against the head: 0 lines removed, no layer or item removed, retitled or renumbered; the four new sections end Layers 1, 4, 4 and 5 with the next free ids; no record line on a new section.
- Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII; nothing shared. Two adders of one id: §4.27 is also added by #7915 and #9840, §5.14 by #6898 and #8113; the second to merge renumbers its addition and its citations (C01 for the order).
- Automatic checks: the dependency check reports "169 roadmaps, 1199 edges, 0 problem(s)", with no UPWARD or CYCLE line; the section check reports "0 finding(s) against c6225219a4ac". No file outside the five roadmap folders of the pull request changes. Fingerprints: 46 transitions, all unclassified (C02).
- Elaboration: `lake env lean` of `Suggested.lean` (unchanged by the pull request) exits 0 with 66 `sorry` warnings and nothing else.
- Downstream use: AbelianDualityAndLiftingPartII §2.3(c), 6 clauses: henselian pair → §0.14; projective `Y` with very ample sheaf → §4.14; Hilbert scheme → §4.14; lifting condition at each point → §4.28(a); lift of the `R/I`-point → §1.31; `X′` → §4.28(b). Its §2.4(a), 4 clauses: small extension → §4.2; boundary of `ob(U)` → §4.27(b); the class `o` → §4.6; a lift from `ob(U) = 0` → §4.27(a).
- Filed text: none found.

Source independence: changed passages only: 5 passages compared (the two Stacks locators above, and the repaired sentences of §4.27(b), of its route and of §4.28(a)) with 1 source (Stacks, Deformation Theory §91.8 and The Cotangent Complex §92.23); none shared beyond forced phrases; largest share stacks-project, 5 of 5 locators in the diff. The arrangement was not compared: the diff adds, removes and reorders no layer.

Research link: §§4.27–4.28 and 5.14 are the embedded-deformation, Hilbert-scheme and Euler-sequence inputs with which AbelianDualityAndLiftingPartII lifts projectively embedded abelian schemes along henselian pairs, on the way to the function-field Birch–Swinnerton-Dyer theorem stated in DivisorClassesOnSurfacesOverFiniteFields. Rests on the README's Downstream consumers and the consumer's README.

Scope: mainstream mathematics — scheme and stack foundations resting on Grothendieck's EGA IV₃ and IV₄ (Publ. Math. IHÉS 28, 1966; 32, 1967; verified on the Numdam copies) and the Stacks project; the added sections are standard deformation theory (Stacks 02HX, 0CZU, 02VL).

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
