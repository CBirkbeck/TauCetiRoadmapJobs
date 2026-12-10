# Review of ModularityAndLanglandsExtensions (pull request #4856 at e19a7c0)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 18 changed lines since `cc01c42`. Checked: the new §3.34 against Mœglin–Renard's Proposition 18.3 and Remarque 18.4, its three Checks, its proof route, its supplier citation, the added consumer line, and the pull request's text. The formulas of §3.34 match the source, and their unipotent cases agree with Mœglin–Renard's Corollary 18.2. One finding blocks: §3.34 never says which of the two Whittaker classes of `Sp_{2g}(ℝ)` is `Wh_1`, and on blocks of odd length its values change sign with that choice. There are also one small correction (the proof route leaves out the global argument for the unipotent case) and two format notes, one of them on untouched text. Nothing is left for a human to decide.

## R01 (P2) — §3.34 never says which Whittaker class is `Wh_δ`, and its values on blocks of odd length change sign with that choice

Without the labelling, the statement cannot be written down. A formaliser, or the consumer LevelOneAutomorphicFormsForClassicalGroups (whose §3.11 formula carries `δ` explicitly), has to pick one of the two classes. With the other labelling, every stated value on a block of odd length is false.

The statement (line 1985) says to "Fix the Whittaker datum `Wh_δ`, `δ∈{±1}`, one of the two classes for `Sp_{2g}(ℝ)`". `Wh_δ` is defined nowhere in the README, and the Conventions (line 41) ask for Whittaker data to be specified. The section's own first Check says that for odd `a_i` the two data give opposite values. Here is an instance. Take `g=k=1` and `ψ=1⊕sgn⊕sgn`: this is case (2) of branch (ii) of §3.22, with `a=1`, `s=0` and `δ′=δ`. Then `ε₁ε₂=δ`, `ε₂ε₃=1`, and the product of all values is 1. So the character is `1` on the block `1` and `δ` on both `sgn` blocks. Exchanging the names of the classes exchanges the trivial and the nontrivial character, so exactly one labelling makes the statement true. Mœglin–Renard fix the labelling in §4.2, (4.1)–(4.2), p. 13: `Wh_δ` is the class of the datum built from the standard pinning and the additive character `x↦exp(2πiδx)`. Their Proposition 4.1 (p. 13) matches `Wh_1` with their Borel subgroup `B_+`.

The smallest change is one clause after "one of the two classes for `Sp_{2g}(ℝ)`": "namely the class of the datum given by the standard pinning and the additive character `x↦exp(2πiδx)` (Mœglin–Renard §4.2, (4.1)–(4.2), p. 13)". The example above would make a Check that pins the convention. Its character is trivial exactly for `δ=1`, so the lowest-weight limit of discrete series `π₁(1)^∗` is the `Wh_1`-generic member. This agrees with the coefficient `a₁` of a holomorphic form `Σ_{n≥1}a_n e^{2πinz}`, which picks up the factor `e^{2πix}` under translation by `x`.

## C01 — The proof route of §3.34 omits the global argument that computes the unipotent case

As written, the route (line 1987) cannot be carried out from what it names. The route takes the unipotent case "from the Howe correspondence with the compact orthogonal group". That correspondence puts `π_g(k)^∗` in the packet, but it does not compute its character. Mœglin–Renard prove the character formula of their Theorem 17.5 (p. 41) "by global arguments". They globalise to a quadratic space anisotropic at a real place, use the product formula over all places that comes from Arthur's multiplicity formula (Proposition 17.6, p. 41), and compute the unramified places (Lemma 17.1, p. 40). Proposition 18.1 and Corollary 18.2 (pp. 44–45) then specialise this to the compact case. The needs line (line 1997) names no global multiplicity formula.

Writing "the unipotent case (Mœglin–Renard, Theorem 17.5 and Corollary 18.2), computed by globalisation and the product formula of Arthur's multiplicity formula (their Proposition 17.6)", and adding ET §11.0h to the needs line, would complete the route. The statement is not affected.

## N01 — In §3.34 the letter δ stands both for signs and for representations of `W_ℝ`

`δ_i` is a sign, but `δ_{t_i}` is a two-dimensional representation of `W_ℝ`. Check 2 (line 1992) writes `δ₁⊠R[2]` for the representation with `t=1`, but in the statement's notation `δ₁` is also the sign `δ` of the first block. Using another letter for the signs would remove the clash, which comes from the source's notation.

## N02 — Untouched text: the supplier contracts do not name LocalGaloisDeformationRings §3.4

The needs line of §2.53 (line 1261) cites LocalGaloisDeformationRings §3.4. The supplier contracts name only that roadmap's §F.2.5 (line 3014), and its Hodge-type loci in prose (line 2890). A line naming §3.4 would match. This text is on `main` and the change does not touch it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.34, case (2) products vs MR Cor. 18.2, first parameter | `s=0`, `a=m=k`, `η₂=sgn^k` | README: `ε₁ε₂=(−1)^{⌊δk/2⌋}`, `ε₂ε₃=1`; MR for `π^∗`: `(1,(−1)^{⌊δm/2⌋},(−1)^{⌊δm/2⌋})`, same products | agree | none |
| §3.34, case (2), `η₂=sgn^{k+1}` vs Cor. 18.2, second parameter | `δ=1`, `δ=−1` | README `δ(−1)^{k+1}`: `(−1)^{k+1}`, `(−1)^k`; MR `(−1)^{(1+δ)/2+k}`: `(−1)^{k+1}`, `(−1)^k` | agree | none |
| §3.34 discrete-block formula | `g=k=3`, `ψ=sgn⊕δ₄⊠R[1]⊕δ₁⊠R[2]` (det 1, intervals [2,2], [0,1]) | values `δ`, `−1`; `ψ_u` gets `−δ` | consistent with product one | none |
| §3.34, `a=1` remark | `δ′=±1` | `(−1)^{⌊δ′/2⌋}`: `1`, `−1`, i.e. `δ′` | matches Rem. 18.4(i) | none |
| §3.34, `Wh_δ` labelling | `g=k=1`, `ψ=1⊕sgn⊕sgn` | character `(1,δ,δ)`; swapped labels give `(1,−δ,−δ)` | true under one labelling only | R01 |
| Check 1 | `a=1,2,3` | `⌊a/2⌋+⌊−a/2⌋`: `−1`, `0`, `−1`; even: `(−1)^{±1}=−1` | true | none |
| Check 2 | `g=k=2`, `ψ=1⊕δ₁⊠R[2]` | dim 5; inf. char. `{1,0,0,0,−1}`; `⌊2δ/2⌋=δ`, value `−1`; block `1`: `−1` | true | none |
| Check 3 | dimension count | case (2): `2g+1=2g−2k+2a+1+2Σ`, `Σ=k−a`; case (3): `Σ=k−a−1` | matches Rem. 18.4(ii) | none |
| Proof route of §3.34 | MR Thm. 17.5, Prop. 17.6 | character obtained from global product formula, not from local Howe correspondence | incomplete | C01 |
| Consumer line 2826 | LevelOne §§3.9, 3.11, 3.12 needs lines | each cites "ModularityAndLanglandsExtensions §§3.22 and 3.34" (consumer lines 1043, 1076, 1091) | true | none |
| Headline §4.34 `satoTate_elliptic` (unchanged) | elaboration at this head | `sorry` at line 65 is the only warning | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.34 | ModularityAndLanglandsExtensions §3.22 | yes, line 1731 | yes: membership of `π_g(k)`, branches (i)–(ii), `a(ψ_u)∈{2(g−k)+1, 2(g−k)+3}` | same roadmap |
| §3.34 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes, at this head | yes: local Arthur packets of split symplectic groups over characteristic-zero local fields, with pairings with `S_ψ` | names no Whittaker datum; ET's Whittaker-normalised transfer factors (its §2 normalisations) fix one |

- Previous review's remarks: C01 (balance of the twists in §2.53) was repaired on `main`. The route now says the powers are "chosen so that the product of the two determinants stays ψ". N01 (supplier contracts lack LocalGaloisDeformationRings §3.4) is not repaired and lies in untouched text: N02.
- Source locators checked against the text: 8 in moeglin-renard-2018. Prop. 18.3 and Rem. 18.4, p. 46 (lines 2440–2449); §4.2 (4.1)–(4.2) and Prop. 4.1, p. 13 (lines 682–736); Lemma 17.1, p. 40; Thm. 17.5 and Prop. 17.6, p. 41 (lines 2199–2214); Prop. 18.1 and Cor. 18.2, pp. 44–45 (lines 2393–2417).
- Cross-roadmap citations resolved: ET §11.0g at this head. LevelOneAutomorphicFormsForClassicalGroups §§3.9, 3.11, 3.12 and its supplier contract (lines 3126–3128) at this head. AutomorphicFormsOnReductiveGroups §6.9 states the modules, not their packet characters.
- Elaboration of `Suggested.lean`: the only warning is the `sorry` at line 65. The dependency check printed `depcheck: 31 roadmaps, 183 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Merge order: EndoscopicTransferAndUnitaryTraceComparison (161) < this roadmap (270) < LevelOneAutomorphicFormsForClassicalGroups (404).
- Record: the 6 layers at the merge base are all kept with their titles. One heading is added: §3.34, the next free id after §3.33, which the merge-base README never mentions. `Suggested.lean` is unchanged. Nothing outside the pull request's own roadmap folders changes.
- Seeded sample: none of the 15 sampled targets lies in changed or affected text, so they stand as accepted on `main`. The README flags no locator as unverified.
- Pull request's text: its sentences about this folder agree with the head. They name §3.34 with MR18 Proposition 18.3 and give the consumer's citation. The locator was already in the consumer's README (line 3128).
- Duplication: among roadmaps on `main` and open heads, only this README and LevelOneAutomorphicFormsForClassicalGroups cite Mœglin–Renard's Proposition 18.3. §3.22 says that packet character is "separate". So §3.34 is its single owner, and it sits in Layer 3, which owns the Mœglin–Renard targets (line 2836).

Downstream use: LevelOneAutomorphicFormsForClassicalGroups §§3.9 and 3.11–3.12 (packet characters in cases (I) and (H)), 5 clauses: `ψ` and `π_g(k)∈Π_ψ` → §3.22; `π_g(k)^∗∈Π_ψ` → §3.34; the Whittaker class `Wh_δ` → no provider (R01); values on discrete blocks and products on the unipotent pairs → §3.34; packets and pairings → ET §11.0g.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII; nothing shared (none mentions Mœglin–Renard, packet characters or lowest-weight modules of `Sp_{2g}(ℝ)`).

Source independence: changed passages only. 6 passages were compared with 1 source: the normalisation sentence, the discrete-block formula, the unipotent products with the `a=1` remark, the proof route, and Checks 1 and 3 of §3.34, all against moeglin-renard-2018 pp. 44–46. Nothing is shared beyond formulas and conventions with one natural wording (the function on blocks, equal on equal blocks, with product 1). The source's locator is the only one in the changed text. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: §3.34 is Mœglin–Renard's Proposition 18.3 (2018, arXiv v4 2019), the archimedean packet characters that Chenevier–Taïbi (2020, §5.2.2) combine with Arthur's multiplicity formula to count level-one Siegel cusp forms of small weight. This rests on README §§3.22 and 3.34 and on moeglin-renard-2018, which I read.

## Not verifiable

- The case (3) formulas of §3.34 were checked against Mœglin–Renard's statement only. They could not be recomputed from Corollary 18.2, whose unipotent parameters all fall in case (2).
- The pull request's description was read only as far as the quoted copy available to this review runs. That copy stops inside the notes for review, so the rest of the description was not compared with the head.

Automatic checks set aside as false positives: a rerun of the checks on this head, made without the pull request's list of its own folders, reports the changes to the pull request's other roadmap folders as changes outside this folder. Each of those folders belongs to the pull request and has its own review.

## Source issues

- **Misprint** in moeglin-renard-2018 at the paragraph before Proposition 18.3, printed p. 45: the source says ε₁ and ε₂ are values of the character of `π_n(m)`; it should be the character of `π_n(m)^∗`, as for ε₃, since Corollary 18.2 gives `ε₁ε₂=(−1)^{⌊δm/2⌋}` only for `π_n(m)^∗`; affects nothing.

## For the human reviewers

- none
