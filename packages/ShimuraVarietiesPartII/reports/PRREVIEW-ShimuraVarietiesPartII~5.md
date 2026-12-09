# Review of ShimuraVarietiesPartII (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `6efc72c`. The change replaces the declared contract gap:rg3-cyclic-torus-and-neatness by a citation of ReductiveGroupsPartIII §3.9, which this pull request adds. It does this in §4.9's *Needs:* line, in the Layer 4 dependencies and in the supplier contracts. The restated §3.9 matches that section at this head and covers both uses, at Q_ℓ and at the finite-period crystalline field (HT §§2.1.5–2.1.7). The Checks of §4.9 and the stable-centralizer steps of §§4.12–4.13 still hold with it, and the previous review's one finding (the §1.1 locator) is repaired on `main`. Accepted with one small correction and no format notes, none blocking; nothing is left for a human to decide.

## C01 — Scope and ownership lists what ReductiveGroupsPartIII supplies but stops at §3.5, so it leaves out the newly cited §3.9

The paragraph in Scope and ownership that opens "What other roadmaps state is imported by section" is the prose account of what is imported. A reader who relies on it does not learn that the stable centralizers used in §§4.9, 4.12 and 4.13 now come from ReductiveGroupsPartIII. Its sentence on that roadmap (line 1309) ends "global tori with elliptic real fibre (§2.3) and the real cocharacter adjustment (§2.5), and cyclic torus closures (§3.5)". Meanwhile §4.9's *Needs:* line (line 867), the Layer 4 dependencies (line 941) and the supplier contracts (line 1385) all cite §3.9.

Suggested wording: "…, and cyclic torus closures (§3.5) and the centralizers of powers of a semisimple element (§3.9)."

## Previous findings

- R01 (the §1.1 locator covered only G^fix=G°): repaired on `main`, and this change does not touch it. Line 189 now reads "(KZ, Proposition 3.3.2, p.25, for a p-divisible group over O_K whose étale tensors have as stabilizer the full fixer …; … KPZ, proof of Theorem 7.1.3, p.73, in the very-good Hodge setup, where G^fix may be disconnected)".

## Verified sound

| Statement | Instances tried | Roadmap side | Source / computed side | Result |
|---|---|---|---|---|
| Contract text for ReductiveGroupsPartIII §3.9 (added), line 1385 | GL₂, γ=diag(2,−2); n=0,1,2 | for e∣n>0 the closure of ⟨γⁿ⟩ is S°, and Z_G(γⁿ)=Z_G(S°) is connected reductive | eigenvalue group {±2ᵏ}, torsion {±1}, e=2; Z(γ)=diagonal torus, dim 2; Z(γ²)=GL₂=Z(S°), dim 4; n=0: closure 1 | agrees with §3.9 at head |
| Same, connectedness clause | PGL₂, γ = image of diag(1,−1) | connected once e∣n | γ²=1, S={1,γ}, e=2; Z(γ)=torus normalizer, 2 components; Z(γ²)=PGL₂ connected | agrees; e∤n can fail |
| Same, field-extension clause | −1∈G_m over Q and Q_ℓ; Q_(q^m)⊂Q_(q^(mk)) | closure, index e and centralizer commute with F′/F | S=μ₂, e=2 over both; N_(rmk)(δ)=N_(rm)(δ)^k because σ^(rm) fixes Q_(q^m) | agrees; covers the p-adic use |
| Same, locator HT §§2.1.5–2.1.7, pp.22–24 | HT lines 1023–1032, 1066–1072 | used for Q_ℓ and the finite-period crystalline field | HT: closure a torus and centralizer a Levi for m sufficiently divisible; I_(m,δ) connected for m sufficiently divisible | agrees |
| §4.9 Check (affected): y²=x³+x over F₅ | m=0,1,2 | e=1; Z(γ_ℓ^m)= the torus Q(i)^× for m≥1; GL₂ at m=0 | affine counts 1,0,1,1,0, #E=4, trace 2; eigenvalues (1∓2i)/5 generate a free group of rank 2; dims 2 and 4 | agrees with §3.9 |
| §4.9 Check (affected): y²=x³−x over F₃ | m=1,2 | e=2, so m=1 is not yet stable | 3 affine points + ∞, trace 0, π²=−3, γ²=−1/3 scalar; dim Z(γ)=2, dim Z(γ²)=4=dim B^× | agrees |
| §4.13, HT Corollary 2.1.9 (headline, affected) | same point over F₃ | m sufficiently divisible that γ_m is neat | HT lines 1099–1101; neat ⇔ e∣m (§3.9, and §3.5 over Q); m=2 gives I_ℓ=GL₂ | agrees |
| §4.12 (affected) | split ℓ₀, GL₂ point over F₃ | a power that makes the stable centralizer connected | e∣m gives Z_G(S°)=Levi of a cocharacter (§3.9 route); at m=2 it is GL₂, split | agrees |
| §4.8 (sample) | scalars p⁻¹ and ℓ⁻¹ at p=5 | I_x fixes ℓ-adic and crystalline tensors; I_x(Z_(p))=I_x(Q)∩Aut(A_x) | HT §2.1.3 p.21 (lines 969–984); KZ §4.1.10 p.32 (lines 1403–1409); deg[n]=n^(2d)≠p^(2d)·deg f for p∤n | agrees |
| Scope and ownership, line 1309 (affected) | the list of ReductiveGroupsPartIII sections | ends at §3.5 | lines 867, 941 and 1385 cite §3.9 | C01 |
| §1.1, previous R01 | G^fix≠G° | locator for the full fixer | KZ Prop. 3.3.2 p.25 (lines 1075–1087); KPZ proof of Theorem 7.1.3 p.73 | repaired |

- Source locators checked against the text: 6, all in agreement: HT §§2.1.3–2.1.5 (pp.21–22), §§2.1.5–2.1.7 (pp.22–24) and Corollary 2.1.9 (p.24); KZ §4.1.10 (p.32), §4.1.5 (p.30) and Theorem 5.1.4 (p.48).
- Seeded sample: only §4.8 falls inside the changed or affected passages, through the Layer 4 dependencies. The locators of §0.3 and §7.6 were spot-checked as well.
- Cross-roadmap citations resolved: ReductiveGroupsPartIII §3.5 and §3.9 at this head. §3.9 is added by this pull request to a roadmap that is on `main` and earlier in the merge order (256 against 397). Its Checks were recomputed: μ₂; diag(2,−2); PGL₂; diag(2,4); finite order; unipotent.
- Library declarations: the change names none. `Suggested.lean` is unchanged and declares nothing, so there is nothing to `#check` and nothing to probe with one tactic.
- Declared gaps: the README carries 21 slugs (22 at the merge base). The board's design plan still lists gap:rg3-cyclic-torus-and-neatness (plan.json gaps entry), so the plan no longer matches the README.
- Automatic checks: the worker's gate passed every check. A hand-run gate passed every check except the one for changes outside the folder, which flagged only the pull request's own folders. `lake env lean` on `Suggested.lean`: exit 0, no output.
- Dependency check: `depcheck: 48 roadmaps, 203 edges, 0 problem(s)`. `git diff --stat` against the merge base shows no change outside the pull request's 37 folders.
- Description against the head: 53 gap slugs are dropped across the 37 READMEs, one of them here. ReductiveGroupsPartIII §3.9 appears in the new-units table, and every cited roadmap is on `main`. These agree.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII and ReductiveGroupsPartIII. The only object the change touches is the centralizers of powers of a semisimple element, owned by ReductiveGroupsPartIII §3.9 and cited here. The "stable centralizer" I_δ of EndoscopicTransferAndUnitaryTraceComparison is a different object. #4770, the one other open pull request changing this roadmap, merges cleanly with this one.

Source independence: changed passages only. One prose passage (the §3.9 paragraph of the supplier contracts) and two *Needs:* lines were compared with 1 source (HT §§2.1.5–2.1.7). Nothing is shared beyond the forced phrase for the closure of the group generated by an element. The largest share of locators is KZ, 69 of 224. Contents were not compared, because no layer is added, removed or reordered.

Research link: §4.13 is Kisin–Madapusi Pera–Shin's Tate comparison (HT Corollary 2.1.9, 2021), whose stable centralizers §3.9 now supplies. It feeds Kisin–Zhou's ℓ-independence theorem (KZ Theorem 5.1.4, 2024), §7.6 here. This rests on the README Summary and HT §2.1.

## Not verifiable

- none: the one source locator the changed text cites, HT §§2.1.5–2.1.7, was read.

Automatic checks set aside as false positives: a hand-run gate flagged the 36 other roadmap folders of this pull request as changes outside the folder. The pull request names them as its own, and `git diff --stat` against the merge base shows nothing else changed.

## Source issues

- none

## For the human reviewers

- none
