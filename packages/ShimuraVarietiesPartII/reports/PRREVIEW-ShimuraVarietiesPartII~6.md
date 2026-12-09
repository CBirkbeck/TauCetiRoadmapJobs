# Review of ShimuraVarietiesPartII (pull request #4856 at 0bcebc6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `6efc72c`. The change replaces the declared contract gap:rg3-cyclic-torus-and-neatness by a citation of ReductiveGroupsPartIII §3.9, which this pull request adds, in §4.9's *Needs:* line, in the Layer 4 dependencies and in the supplier contracts. The restated §3.9 agrees with that section at this head and covers both uses (at Q_ℓ and at the finite-period crystalline field, HT §§2.1.5–2.1.7); the Checks of §4.9 and the stable-centralizer steps of §§4.12–4.13 hold with it, and the sampled locators of §§4.1, 4.3 and 4.11 agree with their sources. Accepted with one small correction and no format notes, none blocking; nothing is left for a human to decide.

## C01 — Scope and ownership lists what ReductiveGroupsPartIII supplies but stops at §3.5, so it leaves out the newly cited §3.9

The paragraph of Scope and ownership that opens "What other roadmaps state is imported by section" is the prose account of the imports. A reader who relies on it does not learn that the stable centralizers of §§4.9, 4.12 and 4.13 now come from ReductiveGroupsPartIII: its sentence on that roadmap (line 1309) ends "global tori with elliptic real fibre (§2.3) and the real cocharacter adjustment (§2.5), and cyclic torus closures (§3.5)", while §4.9's *Needs:* line (line 867), the Layer 4 dependencies (line 941) and the supplier contracts (line 1385) cite §3.9.

Suggested wording: "…, and cyclic torus closures (§3.5) and the centralizers of powers of a semisimple element (§3.9)."

## Previous findings

- The previous review of this change had no finding. Its one small correction (C01 above) is not repaired: the head is unchanged in this folder, and line 1309 still ends at "(§3.5)". It does not block.
- The earlier finding on the §1.1 locator is repaired on `main` and untouched by this change.

## Verified sound

| Statement | Instances tried | Roadmap side | Source / computed side | Result |
|---|---|---|---|---|
| Contract text for ReductiveGroupsPartIII §3.9 (added), line 1385 | GL₂, γ=diag(2,−2); n=0,1,2 | for e∣n>0 closure of ⟨γⁿ⟩ is S°; Z_G(γⁿ)=Z_G(S°) connected reductive | eigenvalue group {±2ᵏ}, torsion ±1, e=2; Z(γ) torus, dim 2; Z(γ²)=GL₂, dim 4; n=0: closure 1 | agrees with §3.9 at head |
| Same, connectedness | PGL₂, γ=image of diag(1,−1) | connected once e∣n | γ²=1, S={1,γ}, e=2; Z(γ)=torus normalizer, 2 components; Z(γ²)=PGL₂ | agrees; fails for e∤n |
| Same, field extension | −1∈G_m over Q and Q_ℓ | closure, e, centralizer commute with F′/F | S=μ₂, e=2 over both | agrees |
| Same, locator HT §§2.1.5–2.1.7, pp.22–24 | HT lines 1023–1032, 1066–1072 | used for Q_ℓ and the finite-period crystalline field | closure a torus, centralizer a Levi for m sufficiently divisible (pp.22–23); I_(m,δ) connected for m sufficiently divisible (p.24) | agrees |
| §4.9 Check (affected): y²=x³+x over F₅ | m=0,1 | eigenvalues (1∓2i)/5, e=1 | affine points at x=0,2,3; #E=4; trace 2; π=1±2i; rank-2 free group, no torsion | agrees |
| §4.9 Check (affected): y²=x³−x over F₃ | m=1,2 | e=2; m=1 not stable | #E=4, trace 0, π²=−3; γ²=−1/3 scalar; dim Z(γ)=2, dim Z(γ²)=4 | agrees |
| §4.13, HT Corollary 2.1.9 (headline, affected) | same F₃ point | m divisible enough that γ_m is neat | HT lines 1095–1101 (p.24); neat ⇔ e=1 for γ^m (§3.9 with §3.5) | agrees |
| §4.12 (affected) | split ℓ₀ | power making the stable centralizer connected | HT Prop. 2.1.6, p.23 (line 1036); e∣m gives a Levi (§3.9 route) | agrees |
| §4.1 (sample; cited by the changed *Needs:* line) | elliptic ordinary fibre | class [b_x] up to σ-conjugacy; slopes {0,1} on D, {0,−1} for b_x | HT §1.3.8, p.18 (lines 808–815); KZ §4.4.2, p.43 (lines 1875–1879), {μ}={μ_h⁻¹} | agrees |
| §4.3 (sample, Layer 4) | modular curve | strata locally closed, nonempty, closure in lower union | HT Theorem 1.3.14, pp.19–20 (lines 885–899) | agrees |
| §4.11 (sample, Layer 4) | g₂=−g₁ | same image in I_x(Z_(p))\G(A_f^p); one direction only | HT Lemma 2.1.4, p.22 (lines 989–991); Prop. 2.1.6, p.23 (lines 1038–1041): surjections G→orbit→quotient | agrees |
| Scope and ownership, line 1309 (affected) | list of ReductiveGroupsPartIII sections | ends at §3.5 | lines 867, 941, 1385 cite §3.9 | C01 |

- Source locators checked against the text: 8, all in agreement (HT §1.3.8, Theorem 1.3.14, Lemma 2.1.4, §§2.1.5–2.1.7, Proposition 2.1.6, Corollary 2.1.9; KZ §4.4.2; printed pages read from the running heads).
- Seeded sample: §§4.1, 4.3 and 4.11 lie in Layer 4, whose dependencies line changed, and were checked; the other twelve targets lie in untouched text the change does not affect.
- Cross-roadmap citations resolved: ReductiveGroupsPartIII §3.5 and §3.9 at this head (§3.9 added by this pull request to a roadmap on `main`, position 256 against 397 in the merge order).
- Library declarations: the change names none; `Suggested.lean` is unchanged and declares nothing (no headline statable, each named in the docstring with what it lacks), so there is nothing to `#check` or probe.
- Declared gaps: the README carries 21 slugs (22 at the merge base); the board's design plan still lists gap:rg3-cyclic-torus-and-neatness, which the README no longer declares.
- Automatic checks: all passed; `lake env lean` on `Suggested.lean`: exit 0, no output.
- Dependency check: `depcheck: 36 roadmaps, 181 edges, 0 problem(s)`. The pull request changes 37 README files, all in its own folders; none elsewhere.
- Description against the head: one gap dropped here among the 53; ReductiveGroupsPartIII §3.9 is in the new-units table; README files only. Agrees.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII, ReductiveGroupsPartIII; the only object the change touches, centralizers of powers of a semisimple element, is owned by ReductiveGroupsPartIII §3.9 and cited here. The other open pull request changing this roadmap (the pin bump) merges cleanly with this one.

Source independence: changed passages only; 1 prose passage (the §3.9 paragraph of the supplier contracts) and 2 *Needs:* lines compared with 1 source (HT §§2.1.5–2.1.7), none shared beyond the forced phrase for the closure of the group generated by an element; largest share KZ, 69 of 224 locators; contents not compared, no layer added, removed or reordered.

Research link: §4.13 is the Tate comparison of Kisin–Madapusi Pera–Shin (HT Corollary 2.1.9, 2021), whose stable centralizers §3.9 now supplies; it feeds the ℓ-independence theorem of Kisin–Zhou (KZ Theorem 5.1.4, 2024), §7.6 here. Rests on the README Summary and HT §2.1.

## Not verifiable

- none: every locator in changed or affected text was read.

## Source issues

- none

## For the human reviewers

- none
