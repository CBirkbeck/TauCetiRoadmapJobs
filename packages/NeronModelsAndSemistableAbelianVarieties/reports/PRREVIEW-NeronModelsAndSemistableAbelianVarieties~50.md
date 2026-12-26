# Review of NeronModelsAndSemistableAbelianVarieties (pull request #8864 at f679ba1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `9b8bfb4`. The change is one supplier addition, §6.16 at the end of Layer 6 (the localization description over a Dedekind scheme of finite type over `ℤ`); its statement, route, three Checks, Milne locators and seven SchemeAndStackFoundations citations were checked and hold, and the previous review's remark on the sources sentence is repaired. There is no finding; four small corrections and one format note do not block. Nothing is left for a human to decide.

## C01 — The number SchemeAndStackFoundations §2.27, which §6.16 cites twice, is also claimed by two pull requests that the description says merge first

Once those merge, both citations would send a reader to an unrelated section. At this head §2.27 is "Cohomology of henselian local rings with arbitrary coefficients", added by this pull request; at the head of #7685 it is "Godement cochains on the small étale site", and at the head of #8268 "Generation along thickenings". `main` stops at §2.25. The second to merge renumbers its addition and its citations: when the henselian section takes its new number, "(SchemeAndStackFoundations §2.27)" in the route (line 4151) and "2.27" on the *Needs:* line (line 4164) follow it.

## C02 — Layer 6's Dependencies, the SchemeAndStackFoundations contract and the consumers list do not record §6.16

A reader who learns Layer 6's suppliers and users from these lists misses the new section. The `### Dependencies` paragraph (line 4189) has a sentence for 6.15 and none for 6.16. "From `SchemeAndStackFoundations`" (line 4756) names §§0.12–0.14 and others, but not §§0.15, 0.31, 2.2, 2.15 or 2.27. `## Downstream consumers` does not name DivisorClassesOnSurfacesOverFiniteFieldsPartIII, which cites §6.16 in its 2.1(d) and 2.3(b). §6.16's own *Needs:* line is complete, so no statement and no scheduling is affected.

A repair would append "Section 6.16 also uses SchemeAndStackFoundations §§0.13–0.15, 0.31, 2.2, 2.15 and 2.27." to the Dependencies paragraph, a sentence naming those sections to the contract, and a consumer entry naming §6.16.

## C03 — "Neither smoothness nor separatedness of `A` enters" (line 4145) suggests a case that cannot occur

Every group scheme over a field is separated (Stacks, Lemma 39.7.3 (047L)), so the clause suggests that `A` might fail to be. A repair would be: "Smoothness of `A` does not enter."

## C04 — The hypothesis "of finite type over `ℤ`" is used only to make `O^h_v → Ô_v` regular, which the cited section gives for every G-ring

An implementer with an excellent Dedekind base that is not of finite type over `ℤ` (a complete discrete valuation ring, a curve over a local field) cannot cite §6.16, although its route applies word for word. The one use of the hypothesis is "`O^h_v → Ô_v` is regular (SchemeAndStackFoundations §0.31, with §0.13)" (line 4153). §0.31 states that the henselization of a G-ring along any ideal is a G-ring and that the completion map of a G-ring along any ideal is regular; its finite-type statement is derived from these two. Milne, I, Remark 3.10 is likewise stated for an excellent henselian discrete valuation ring.

The statement as written is true and covers both consumers' cases. It would be more general as "an integral regular scheme of dimension one whose local rings are G-rings", with finite type over `ℤ` as the case the Checks compute; the title could stay.

## N01 — A negative control would show that the direct image cannot be replaced by a model

A Check could read: "For the sheaf `𝔾_(m,B)` in place of `η_*𝔾_m` and `B` a projective curve over a finite field, `H¹(B, 𝔾_m) = Pic B ≠ 0` maps to `H¹(Spec K, 𝔾_m) = 0`, so injectivity fails."

## Verified sound

Previous review's remarks at this head:
- Sources sentence cites Milne for the general statement: **repaired**. Line 4161 now reads "Sources, for abelian varieties and abelian schemes: Milne, …"; the three locators carry exactly those cases.
- §2.27 collision: not changed; raised again as C01.
- Layer 6 lists: not changed; raised again as C02.
- Separatedness clause: not changed; raised again as C03.
- Negative control: not added; N01.

| Statement | Instances tried | Values, this README | Values, source or other text | Result |
|---|---|---|---|---|
| 6.16 injectivity of `H¹(B, η_*A) → H¹(K, A)` | `A = 𝔾_m`; `B = Spec ℤ`, `A = ℤ/2` | `𝔾_m`: `0 → 0`. `ℤ/2`: `H¹(Spec ℤ, ℤ/2) = 0 ↪ ℚ^×/ℚ^×2` | Leray: `0 → H¹(B, η_*A) → H¹(K, A) → H⁰(B, R¹η_*A)` | holds |
| 6.16 with a model for `η_*A` | `𝔾_(m,B)`, `B` projective curve over `𝔽_q` | `Pic B` (degree map nonzero) `→ 0` | — | fails, so the direct image is needed (N01) |
| 6.16 bijection, constant coefficients | `B = ℙ¹/𝔽_q`, `q` odd, `A = ℤ/2` | `H¹(B, ℤ/2) = ℤ/2`, nonzero at degree-1 points: first group `0` | a function that is a square in every `K_v` is a square: second group `0` | agree |
| 6.16 bijection, abelian scheme | Lang: `H¹(κ(v), 𝒜_v) = 0` | every class trivial at `κ(v)`; first group is `H¹(B, 𝒜)` | Milne II (5.5.1), p. 201: `0 → H¹(U, 𝒜) → H¹(K, A) → ⊕_{v∈U} H¹(K_v, A)` | agree |
| 6.16 bijection, Néron model on a curve | `i_v⁻¹𝒜` has `H¹ = H¹(κ(v), Φ_v)` | first group `= ker(H¹(X, 𝒜) → ⊕ H¹(κ(v), Φ_v))` | Milne III, Prop. 9.2, second sequence: that kernel is `Ш` | agree |
| 6.16 step `H¹(K^h_v, A) ↪ H¹(K_v, A)` | `A = ℤ/2` at `v ∣ 2`; `A = μ_p`, char `p` | `ℤ/2`: `√a ∈ K_v` is separable algebraic over `K^h_v`, so lies in it. `μ_p`: étale sheaf `0`, `0 → 0` | fppf `H¹(K, μ_p) = K^×/K^×p ≠ 0` | holds; the restriction of the fppf clause to smooth `A` is right |
| 6.16 section step | `C` smooth over `O^h_v`, `C → Ô_v → κ(v)` | lift `s : C → O^h_v`; `K^h_v → C[1/ϖ] → K^h_v` is the identity, so `c = s^*(c｜C[1/ϖ]) = 0` | §0.14 *henselian_smooth_lifting*: `A → R/I` lifts to `A → R` | holds |
| 6.16 stalks of `R¹η_*A` | `O_v = ℤ_(p)`; generic point | `ℤ_(p)^sh[1/p] = K^sh`; generic stalk `H¹(K^sep, A) = 0`; a section with zero stalks is zero | §2.15 limits | holds |
| 6.16 return step, `y` trivial on `O^h_v` | `j : Spec K^h_v → Spec O^h_v` | `(η_*A)｜O^h_v = j_*A`; `H¹(O^h_v, j_*A) ↪ H¹(K^h_v, A)`, image `x｜K^h_v = 0` | §2.2 for `j`; §2.27 to pass to `κ(v)` | holds |
| 6.16 regularity of `O^h_v → Ô_v` (C04) | `ℤ_(p)^h → ℤ_p`; `𝔽_p[t]_(t)^h → 𝔽_p[[t]]` | generic fibres `ℚ_p`, `𝔽_p((t))`: separable over the henselian fields | §0.31: holds for every G-ring, finite type over `ℤ` a corollary | holds; hypothesis wider than needed (C04) |
| 6.16 comparison with 6.4b | `B ⊆ Spec 𝒪_F` open, `A` abelian | second group `= ker(H¹(F, A) → ∏_{v∈B} H¹(F_v, A))` | 6.4b: `L_S(A)`, same kernel, `S` nonempty open | agree |
| 6.16 separatedness clause (C03) | any group scheme over `K` | clause allows non-separated `A` | Stacks 39.7.3 (047L): always separated | vacuous |
| 6.16 Check 1 | `A = 0` | all groups `0` | — | true |
| 6.16 Check 2 | `0 → 𝔾_m → η_*𝔾_m → ⊕(i_v)_*ℤ → 0` | `⊕ℤ ↠ Pic B`, `H¹(κ(v), ℤ) = 0`, so `H¹(B, η_*𝔾_m) = 0`; `H¹(K, 𝔾_m) = 0` | injectivity gives the same | true |
| 6.16 Check 3 | `deg v = 1, 2`; constant field `⊇ 𝔽_(q²)` | degree 1: nonzero at `κ(v)` and at `K_v`; degree 2: both `0`; large constant field: both `0` at every `v` | — | true |
| 6.16 sources | Milne I 3.10 (p. 47), II 5.5 and (5.5.1) (pp. 201–202), III 9.2 (pp. 295–296) | "for abelian varieties and abelian schemes" | abelian variety over excellent henselian DVR; abelian scheme over `U`; Néron model on a complete curve | agree with the scoped sentence |
| Cited number §2.27 (C01) | heads of #7685, #8268 | henselian local rings, arbitrary coefficients | Godement cochains; generation along thickenings | collision |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.16 | SchemeAndStackFoundations §0.13 | yes, on `main` | yes: *henselization_recognition* identifies the henselization at `m_v` with `O^h_v` | |
| 6.16 | SchemeAndStackFoundations §0.14 | yes, on `main` | yes: *henselian_smooth_lifting*, a map from a smooth algebra to `R/I` lifts to `R` | |
| 6.16 | SchemeAndStackFoundations §0.15 | yes, on `main` | yes: `popescu_desingularization` for a regular map of Noetherian rings | `O^h_v` Noetherian: Tau Ceti `TauCeti.Henselization.isNoetherianRing` |
| 6.16 | SchemeAndStackFoundations §0.31 | yes, on `main` | yes: *IsGRing.henselization_adicCompletion*, `R^h → R^∧` regular for `R` of finite type over `ℤ` | also the G-ring form (C04) |
| 6.16 | SchemeAndStackFoundations §2.2 | yes, on `main` | yes: `leray_spectral_sequence` with edge maps, for `η` and for `j` | |
| 6.16 | SchemeAndStackFoundations §2.15 | yes, on `main` | yes: `etale_cohomology_limits` for cofiltered limits of qcqs schemes | |
| 6.16 | SchemeAndStackFoundations §2.27 | yes, added by this pull request | yes: restriction to the closed point is an isomorphism for every abelian sheaf, no torsion hypothesis | number collides (C01) |

- Source locators checked: 3 in Milne, ADT (2nd ed., author's page; `milne-adt` line 1791, lines 7365–7379, line 10583), printed pages 47, 201–202, 295–296 read from the running heads; all three right. Of the seeded sample only 6.16 lies in a changed or affected passage.
- Library declarations opened at the pin: 1, `TauCeti.Henselization.isNoetherianRing` (`TauCeti/RingTheory/Henselization/Noetherian.lean`).
- Cross-roadmap citations resolved: 7 (table). The consumer's uses of §6.16 read in DivisorClassesOnSurfacesOverFiniteFieldsPartIII 2.1(d) and 2.3(b): its bases are regular integral curves of finite type over `ℤ`, and `A` of finite type, both within §6.16's hypotheses.
- Addition rules: §6.16 follows §6.15 in the same heading form and precedes `### Examples`; `main` mentions no 6.16; no old line changed; no gap wording, record line, hidden text or Lean declaration added; no other open pull request adds a 6.16 (#8589, #6719, #6810 read).
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 158 roadmaps, 831 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 9b8bfb474af4 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean` (unchanged since the merge base): `sorry` warnings at lines 68, 83, 112, 124 only.
- Record: 6 layers at the merge base, 6 at the head, none removed or retitled; 42 insertions, 0 deletions. No fingerprint of the folder changes.
- Pull request text: the title and description name this folder as a supplier addition "at the end of a layer" and state the shared-folder order (#8589 first; #6719 unordered, which conflicts textually); nothing the head contradicts.
- Filed text: none found.

Downstream use: DivisorClassesOnSurfacesOverFiniteFieldsPartIII 2.1(d) and 2.3(b), 5 clauses: `B` (or a window `U`) regular integral of dimension one, of finite type over `ℤ` → §6.16 hypothesis; `A` commutative of finite type over `K` → §6.16 (allows locally of finite presentation); classes trivial at every `Spec κ(v)` → §6.16 first group; `Ш` over the places of `B` → §6.16 second group; injectivity → §6.16.

Overlap check: read AbelianSchemesAndArithmeticModuli, FaltingsFinitenessAndIsogenyTheorems, ArithmeticGaloisRepresentations; nothing shared. DivisorClassesOnSurfacesOverFiniteFields §4.2 (open, later in the order) has the abelian-variety, function-field case of the henselization–completion step and can cite §6.16 once it is on `main`.

Source independence: changed passages only; 6 passages of §6.16 compared with 2 sources (Milne, ADT, at the three locators; Stacks, Lemma 39.7.3), none shared beyond formulas: Milne argues by Hochschild–Serre and Greenberg approximation, the route by henselian lifting and Popescu. Largest share Milne, ADT, 3 of 3 locators in the change; no layer added, removed or reordered, so contents not compared.

Research link: Layers 1–3 are the Néron-model and semistable-reduction theory of Bosch–Lütkebohmert–Raynaud (1990) and SGA 7 IX (1972) that Mazur (1977) uses in 6.4a–6.4c; §6.16 is the localization description of Ш (Milne, ADT, II Lemma 5.5, III Proposition 9.2) on which finiteness of Ш over global function fields builds. Rests on the README and Milne's text.

Scope: mainstream mathematics — Néron models: Bosch–Lütkebohmert–Raynaud (Springer, 1990), SGA 7 I (LNM 288, Springer, 1972), from the README's references; §6.16's abelian-variety case: Milne, Arithmetic Duality Theorems (Academic Press 1986; 2nd ed. 2006), II Lemma 5.5, III Proposition 9.2, venue read on its copyright page. No cited author is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
