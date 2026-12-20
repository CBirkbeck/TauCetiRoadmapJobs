# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #7284 at 0aacbae)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 30 changed lines since `7bd4391`. The change rewrites fifteen citations of AutomorphicLFunctionsAndLocalFactors from whole layers to sections; all 22 cited sections exist at this head and were read against what each citing passage uses. Two findings, both on the `*Needs:*` line of §11.6: the repository's section reader takes only `AL.4.2.5` from it and loses the two Rankin–Selberg sections (the Layer 10 Dependencies line has two lists in the same unsigned form), and the narrowed citation no longer covers strong multiplicity one for isobaric sums, which §11.6 states. Six small corrections and no format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — The `*Needs:*` line of §11.6 loses its two Rankin–Selberg sections when read mechanically, and the Layer 10 Dependencies line lists eleven sections without a sign

The purpose of the change is that the prerequisite graph carries exactly the sections used; on the `*Needs:*` line of §11.6 (line 4695) it carries fewer. The line reads "AutomorphicLFunctionsAndLocalFactors AL.4.2.5 for the signed Asai factors, whose products over the places are the Asai functions of the sign condition, and §§AL.3.6.1 and AL.3.7.1 for …". Running the repository's reader (`.github/scripts/gen_umbrella.py`, through the tree that `check_sections.py` builds) on this README gives, for line 4695, the single edge `AutomorphicLFunctionsAndLocalFactors §AL.4.2.5`: the clause between the roadmap's name and `§§AL.3.6.1 and AL.3.7.1` detaches them, and `AL.4.2.5` itself is read only in the unsigned form. §11.6 is therefore scheduled without the pole criterion and strong multiplicity one.

The smallest change names the roadmap before each group, with a sign: "AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 for the signed Asai factors, …; AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.7.1 and … for the Rankin–Selberg pole criterion and strong multiplicity one." I ran the reader on that sentence: it returns all the listed ids.

The Layer 10 Dependencies line (line 4438) has the same form twice: "`TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors` AL.1.1.2, AL.1.3.1, AL.1.3.2, AL.1.5.1 and AL.1.6.1" and "… AL.2.1.4, AL.2.1.5 and AL.2.4.1". The reader takes all eight today, since this roadmap has no section with such an id, but an unsigned list is read as possibly this roadmap's own and is the form the house rule excludes; write `§§AL.1.1.2, AL.1.3.1, AL.1.3.2, AL.1.5.1 and AL.1.6.1` and `§§AL.2.1.4, AL.2.1.5 and AL.2.4.1`, as the other changed lines do.

## R02 (P2) — §11.6 uses strong multiplicity one for isobaric sums, and its narrowed citation gives only the cuspidal theorem

§11.6 states that a generic parameter `ψ = ⊞_i Π_i` "is determined by the isobaric sum, the constituents are unique up to order", and that strong and weak base change agree. That is the statement of AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 (equality of unramified components almost everywhere determines the multiset of cuspidal constituents of an isobaric sum). The changed `*Needs:*` line cites §§AL.3.6.1 and AL.3.7.1 "for the Rankin–Selberg pole criterion and strong multiplicity one"; §AL.3.7.1 is the theorem for two cuspidal representations of one `GL_n` and says nothing of `Π₁ ⊞ Π₂`: already for `N = 2` and two Hecke characters the parameter is not cuspidal on `GL₂`. On `main` the line cited the whole layer AL.3, which covered it; §AL.3.7.2 needs §AL.3.7.1, not the reverse, so the edge is not recovered transitively.

Add `AL.3.7.2` to the line of §11.6 (line 4695) and to the Layer 11 Dependencies line (line 4718), as the `*Needs:*` line of §11.1 already does ("strong multiplicity one, for isobaric sums too").

## C01 — Three rewritten Dependencies lines no longer agree with the `*Needs:*` lines of their own sections

A layer's Dependencies paragraph says which sections its sections need; after the rewrite the two disagree, so a reader cannot tell which list is meant. Comparing the edges read from each: Layer 5 (line 2185) lacks §AL.3.6.2, which §5.2 cites. Layer 10 (line 4438) lists §§AL.1.1.2, AL.1.5.1, AL.2.4.1 and AL.3.6.1, which no `*Needs:*` line of Layer 10 cites, and lacks §§AL.1.2.1, AL.1.2.3, AL.1.3.3–AL.1.3.5, AL.2.2.4, AL.3.3.1, AL.3.3.5 and AL.3.6.2, which §§10.1, 10.16, 10.27 and 10.29 cite. Layer 11 (line 4718) lacks §§AL.3.3.2, AL.3.6.2, AL.3.6.3, AL.3.7.2, AL.3.9.5 and AL.3.9.6, which §§11.0f, 11.0h and 11.1 cite. On `main` each of these lines cited the whole layer, which contained them all. Make each Dependencies list the union of its sections' lists, or drop from it what no section uses.

## C02 — In §6.26 the pole count is attributed to the two strong-multiplicity-one sections

The route of §6.26 (line 2744) says "cuspidality criterion from the Rankin–Selberg pole count (AutomorphicLFunctionsAndLocalFactors §§AL.3.7.1, AL.3.7.2)". The pole criterion is §AL.3.6.1; §§AL.3.7.1–AL.3.7.2 are strong multiplicity one. The `*Needs:*` line of §6.26 has all three with the right descriptions. Write "(AutomorphicLFunctionsAndLocalFactors §AL.3.6.1)" for the pole count, and attach §§AL.3.7.1, AL.3.7.2 to "Uniqueness from strong multiplicity one".

## C03 — The supplier contract names strong multiplicity one but its ids stop before it

Under "Automorphic and harmonic analysis" (line 5828) the entry now reads "§§AL.3.3.1–AL.3.3.2 and AL.3.6.1–AL.3.6.3, …, and **Strong multiplicity one**, gives generic Rankin–Selberg theory and strong multiplicity one for isobaric sums". The ids do not include §§AL.3.7.1–AL.3.7.2, which are the sections titled Strong multiplicity one, nor §AL.3.2.3 (the local `L`-factor), which nine `*Needs:*` lines of this roadmap cite. Add them to the list.

## C04 — §11.0f defines its `GL₂×GL₂` input by §AL.3.5.3, which its `*Needs:*` line does not list

The changed sentence of §11.0f (line 4531) defines `L(s,(χ⊗π₁)×π₂)` "by the Rankin–Selberg theory of §§AL.3.2.3 and AL.3.5.3"; the `*Needs:*` line (line 4548) lists §§AL.3.2.3, AL.3.3.2, AL.3.6.1, AL.3.6.2, AL.3.9.5 and AL.3.9.6. §AL.3.6.1 needs §AL.3.5.3, so no order is wrong; add `AL.3.5.3` to the line, or cite §AL.3.6.1 in the sentence. The sentence would also read unambiguously with the roadmap's name before the sign.

## C05 — The description states no order with the other open pull request that changes this README

Pull request #3027 (RiemannHypothesisForDirichletLFunctions: published theory to the general roadmaps) also changes `TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/README.md`, and a trial merge of this head with the copy of its head I could read (14 December) conflicts in that file. The description would say which of the two is rebased on the other.

## C06 — Untouched text: `README.md`, §10.16 (lines 4063 and 4069) places "Generic finite-place newforms" in AL.2

Two sentences of §10.16 cite "AutomorphicLFunctionsAndLocalFactors AL.2, **Generic finite-place newforms**". That unit is §AL.3.3.5; AL.2.2 is **GL₂ newvectors**. The `*Needs:*` line of §10.16 has both correctly (§AL.3.3.5 and §AL.2.2.4), but the two sentences are read as edges to the whole layer AL.2, which is what this pull request sets out to remove. For a separate change: write `§AL.3.3.5` there.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §11.6 `*Needs:*` line as read mechanically | reader run on line 4695; on the repaired sentence | written: AL.4.2.5, AL.3.6.1, AL.3.7.1; read: AL.4.2.5 only. Repaired sentence: all four ids read | edge lost | R01 |
| §11.6 uniqueness of constituents | `N=2`, `ψ=χ₁⊞χ₂` | AL.3.7.1 hypothesis: both cuspidal on one `GL_n`; `ψ` on `GL₂` is not cuspidal. AL.3.7.2: multiset `{χ₁,χ₂}` determined | AL.3.7.1 does not cover | R02 |
| Layer 10 Dependencies, unsigned lists | reader run on line 4438 | 12 edges read, 8 from the two unsigned lists; own ids of form `AL.*`: none | read today; form | R01 |
| §11.0f `m=1` input via AL.3.2.3 | roots `(a,b)`, `(c,d)`, twist `z` | AL.3.2.3 unramified formula: `2·2=4` roots `zac,zad,zbc,zbd`; §11.0f Check: the same four | agree | none |
| AL.3.2.3 Check used by §§5.2, 10.28 | Satake `(2,3)`, `β=5` | products `2·5=10`, `3·5=15`; denominator `(1−10T)(1−15T)` | agree | none |
| AL.3.6.1 pole criterion (§§6.26, 11.6) | `n=m=1`, `π₁=1`, `π₂=|·|^(2i)` | `π₁∨≅π₂⊗|·|^(iσ)` gives `σ=−2`; poles `iσ=−2i`, `1+iσ=1−2i`; `Γ_ℝ(s+2i)ζ(s+2i)` poles at `−2i`, `1−2i` | agree | none |
| §6.26 route parenthesis | titles of AL.3.6.1, AL.3.7.1, AL.3.7.2 | pole criterion is AL.3.6.1; cited AL.3.7.1–2 are strong multiplicity one | mislabel | C02 |
| §11.1 "no zero at 1 by §AL.3.6.3" | unitary cuspidal pair, `s=1` | AL.3.6.3: no zeros on `Re(s)≥1`; `1` lies on the boundary; factor used is a unitary isobaric standard factor | covered | none |
| §11.5 with AL.4.2.5 | `n=1`, `μ(z)=χ(z/c(z))` | `μ|F^×=1`: conjugate-orthogonal, sign `+1=(−1)^(n−1)`; AL.4.2.5 Check gives `As⁻(μ)=η`, adjoint sign `(−1)^1` | agree | none |
| §11.15 with AL.3.1.2, AL.3.8.1 | ranks `n`, `n+1` | AL.3.8.1 is the adjacent-rank period `GL_m×GL_{m+1}`; Jacquet–Rallis `H₁`-period is on `GL_n(E)×GL_{n+1}(E)` | covered | none |
| Layer 5/10/11 Dependencies against sections | edge sets read per layer | Layer 5: 1 missing; Layer 10: 4 extra, 10 missing; Layer 11: 6 missing | disagree | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | local pair `L`-factor |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes | yes | local functional equation; §AL.3.6.2 of §5.2 absent (C01) |
| §6.26 (route) | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | no, for the pole count | C02; `*Needs:*` line correct |
| §6.26 (route) | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | no, for the pole count | C02 |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | pole criterion |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | yes | strong multiplicity one |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | isobaric sums |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.1.2 | yes | exists; no section of Layer 10 cites it | C01 |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | yes | Tate `ε`, `γ` (§§10.1, 10.27) |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes | rank-one functional equation |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.5.1 | yes | exists; no section of Layer 10 cites it | C01 |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.6.1 | yes | yes | epsilon comparison (§10.27) |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | §§10.27–10.29 |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes | yes | §§10.27–10.29 |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | exists; no section of Layer 10 cites it | C01 |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | yes | §10.27 |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.2.1.4 | yes | yes | §10.29 |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.2.1.5 | yes | yes | §10.29 |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes | exists; no section of Layer 10 cites it | C01 |
| §11.0f | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | local factors of `GL₂×GL₂`, `GL₂×GL₄` |
| §11.0f | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes | yes | local `γ` |
| §11.0f | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | continuation |
| §11.0f | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | global functional equation |
| §11.0f | AutomorphicLFunctionsAndLocalFactors §AL.3.9.5 | yes | yes | twisting family of the converse theorem |
| §11.0f | AutomorphicLFunctionsAndLocalFactors §AL.3.9.6 | yes | yes | `T^S(m)` family |
| §11.0f (statement) | AutomorphicLFunctionsAndLocalFactors §AL.3.5.3 | yes | yes | not on the `*Needs:*` line (C04) |
| §11.0f | AutomorphicSpectralTheory §§1.2–1.15a | yes, both ends and §§1.4, 1.5 | yes | chamber Eisenstein series, intertwining integrals, constant terms, Fredholm continuation over a number field; untouched by the change |
| §11.0f | AutomorphicSpectralTheory Layer 4 | yes | yes | automorphic spectrum; a whole layer is cited, untouched by the change |
| §11.0f | SmoothRepresentationsOfLocalGroups §SR.2.2 | yes | yes | modulus character and normalized parabolic induction, locally profinite groups; untouched by the change |
| §11.0h | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | |
| §11.0h | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | |
| §11.0h | AutomorphicLFunctionsAndLocalFactors §AL.3.9.5 | yes | yes | weak tensor transfer |
| §11.0h | AutomorphicLFunctionsAndLocalFactors §AL.3.9.6 | yes | yes | rank `n−2` at `n=6`, twists `1≤m≤4` |
| §11.0h | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes | yes | adjoint lift, isobaric on `GL₃`; citation untouched by the change |
| §11.0h | AutomorphicSpectralTheory Layer 4 | yes | yes | spectral decomposition, §§4.3–4.5; a whole layer is cited, untouched by the change |
| §11.0h | AutomorphicSpectralTheory Layer 6 | yes | yes | invariant trace formula, §6.16; a whole layer is cited, untouched by the change |
| §11.1 (route) | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | nonvanishing on `Re(s)≥1` |
| §11.1 | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes | yes | Gelbart–Jacquet adjoint lift of a unitary cuspidal `GL₂` representation, cuspidality criterion; citation untouched by the change |
| §11.5 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 | yes | yes | conjugate-self-dual parameters of sign `b` |
| §11.6 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 | yes | yes | signed Asai factors; unsigned (R01) |
| §11.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | not read mechanically (R01) |
| §11.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | in part | cuspidal case only; §AL.3.7.2 is used (R02); not read mechanically (R01) |
| §11.15 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.2 | yes | yes | Whittaker model |
| §11.15 | AutomorphicLFunctionsAndLocalFactors §AL.3.8.1 | yes | yes | adjacent-rank period |
| §11.15 | AutomorphicSpectralTheory §2.27 | yes | yes | Harish-Chandra Plancherel formula, local field of characteristic zero, tempered dual; citation untouched by the change |
| Layer 11 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2, AL.3.2.3, AL.3.6.1, AL.3.7.1, AL.3.8.1 | yes, each | yes, each | six cited by sections are absent (C01); §AL.3.7.2 (R02) |
| Layer 11 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 | yes | yes | |
| Scope and contracts (lines 5758, 5828, 5861) | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.1–AL.3.3.2, AL.3.6.1–AL.3.6.3 | yes, each | yes, except strong multiplicity one | C03 |

- Source locators checked against the text: 0. None of the fifteen seeded targets (1.8, 2.1, 4.9a, 4.10b, 6.11, 6.30, 8.10, 8.15, 10.2, 10.5, 10.11, 12.4, 12.20, 13.3, 15.6) lies in a passage the change touches or affects; the change adds no locator.
- Cross-roadmap citations resolved: 22 sections of AutomorphicLFunctionsAndLocalFactors at this head (AL.1.1.2, 1.3.1, 1.3.2, 1.5.1, 1.6.1, 2.1.4, 2.1.5, 2.4.1, 3.1.2, 3.2.3, 3.3.1, 3.3.2, 3.5.3, 3.6.1, 3.6.2, 3.6.3, 3.7.1, 3.7.2, 3.8.1, 3.9.5, 3.9.6, 4.2.5), each heading found and its statement read; and, for the changed sections of Layer 11, AutomorphicSpectralTheory §§1.2–1.15a and 2.27 and Layers 4 and 6, GL2AutomorphicRepresentationsAndTransfer §R17.4.13 and SmoothRepresentationsOfLocalGroups §SR.2.2 at this head.
- Library declarations opened: 0; the change names none.
- Record kept: 15 layers at the merge base, 15 at the head; no heading, layer, item or Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 52 roadmaps, 202 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/Suggested.lean` exits 0 with no output; the file declares nothing (its docstring names every headline as not statable), so there is no `#check` comparison and no one-tactic probe to make.
- Changes outside the folder: none outside the roadmap folders the pull request owns. `metadata.toml` has `core = true`.
- Overlap check: read IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII, AutomorphicGaloisRepresentationsPartII; nothing shared (each consumes this roadmap's sections by id, §§7.2–7.10, 12.3–12.9, 6.30, 11.0g–11.0h; the change adds no object and drops no id).

Source independence: changed passages only; 15 changed lines compared, all of them citations of another roadmap's sections, no source prose added and none shared; the arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: the roadmap states the fundamental lemma by Ngô's method (Ngô 2010; Laumon–Ngô 2008), smooth transfer (Waldspurger 2006), stable trace formulas for unitary groups and Igusa varieties (Shin 2010, 2011) and unitary packets (Kaletha–Mínguez–Shin–White 2014); from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's reference list gives them, not opened again here: Ngô, Publ. Math. IHÉS 111 (2010); Laumon–Ngô, Ann. of Math. 168 (2008); Shin, Ann. of Math. 173 (2011); Arthur–Clozel, Princeton University Press 1989.

## Not verifiable

- The head of pull request #3027 as it is today: the trial merge of C05 used the copy of its head dated 14 December.
- Ownership against open pull requests was checked only for the three roadmaps named in the overlap line; the change states no new object.

## Source issues

- none

## For the human reviewers

- none
