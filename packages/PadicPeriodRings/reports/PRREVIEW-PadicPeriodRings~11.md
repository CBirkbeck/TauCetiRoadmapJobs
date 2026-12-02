# Review of PadicPeriodRings (pull request #3429 at 4177703)

**Verdict:** accepted

**Summary.** An incremental re-review of the 43 lines changed since `c3e5d50`. The three small corrections, the format note and the question of the previous report are all repaired: Frobenius injectivity on `B_max` now follows Brinon's direct proof, which I read in the HAL manuscript and recomputed (including `p=2`), and the injectivity of the comparison maps is now stated and proved for every linear action. No finding; two small corrections (the description still names the Caruso route; one displayed inclusion in Brinon's Proposition 1 is off by one in the exponent, which the README's wording survives but an implementer should know) and one format note. Nothing is left for a human to decide.

## C01 — The description still says the injectivity route is Caruso's

The description says "The supplier now cites Caruso’s radius-indexed Frobenius isomorphisms as the injectivity proof route." At this head §4.1 (`TauCetiRoadmap/PadicPeriodRings/README.md`, lines 423–434) follows Brinon, *On the injectivity of Frobenius on p-adic period rings*, Lemmas 1–3 and Proposition 1, and no passage of the body cites Caruso. A text that would be right: "The supplier proves Frobenius injectivity on `A_max` and `B_max` by Brinon's direct argument (Lemmas 1–3, Proposition 1, Theorem 1)." The description also leaves unstated that §4.3 now proves the injectivity half of regularity for every linear action, with only the dimension bound and the period-line criterion restricted to finite-dimensional continuous `V`.

## C02 — The step from Lemma 3 to "every ideal `(x^(pm))`" does not go through as the manuscript displays it

In §4.1 (lines 427–429) the route says the estimates "force the reduction of any element of `ker φ` to lie in every ideal `(x^(pm))`, `m≥1`". That sentence is true, but an implementer who formalises the inclusion displayed in the proof of Brinon's Proposition 1 (manuscript p. 2) is stuck: with `π=[(p^♭)^(1/p)]` and `I=(π,p)^(p−1)A_max+xA_max`, the element `π^(p−1)x^(pm−1)` is a product of `pm` elements of `I`, and its reduction in `(O_C^♭/p^♭)[x]` is `(p^♭)^((p−1)/p)·x^(pm−1)`, nonzero of degree `pm−1`, so `I^(pm)⊄x^(pm)A_max+pA_max` (for `p=2`, `m=1`: `πx`). What holds is `I^(pm)⊆x^(pm−1)A_max+pA_max`: a generator `π^((p−1)j)x^(pm−j)` vanishes modulo `p` as soon as `j≥2`, because `π^p=[p^♭]=px`. Since `ker φ⊆I^n` for every `n`, the README's conclusion follows from `n=p(m+1)`.

Smallest change: one clause after "of this polynomial ring", for instance "(Lemma 3 with exponent `p(m+1)` gives `(x^(p(m+1)−1))`, which suffices)". I read the HAL manuscript only; the printed version may already differ.

## N01 — The Caruso entry of the References is cited by no passage

The References (line 610) keep Caruso §3.2.2, pp. 36–37, and §3.3.1, p. 39, with the gloss `A_1=A_max`, but the radius-indexed rings no longer occur in the README. Either drop the locators and the gloss from the entry or say in §4.1 what the entry is still cited for.

## Previous findings

- C01 — repaired: "the canonical maps `B⊗_{B^{G_K}}D_B(V)→B⊗_{ℚ_p}V` are injective for every linear action on `V`, with no continuity or finite-dimensionality hypothesis" (line 527), with the shortest-relation proof; line 555 refers to it.
- C02 — repaired: "ShortGRH/CrystallineRepresentationsAndKisinModules §§7.1(f), 7.2(a)" (lines 433–434) and "`K=K_Γ`, their fixed field defined in that sub-roadmap" (line 505); the pointer to the element `μ` left with the Caruso paragraph.
- C03 — repaired: the paragraph that used `A_1=A_max` is replaced by Brinon's route; the References entry now reads "§3.2.2, pp. 36–37 …, and §3.3.1, p. 39" (see N01).
- N01 — repaired: "define the predicate with proposed Lean name `IsCrystalline V`" (line 535).
- Question (uniqueness of Witt-series coefficients in the Caruso route) — answered: the route no longer uses the radius-indexed rings; Brinon's proof works modulo `p` in the polynomial ring `(O_C^♭/p^♭)[x]`.

## Verified sound

| Statement | Instances | Left side computed | Right side computed | Result / change |
| --- | --- | --- | --- | --- |
| `A_max` = `p`-adic completion of `A_inf[x]`, `x=[p^♭]/p` (§4.1) | `ξ=[p^♭]−p` | `ξ/p=x−1` | `A_inf[ξ/p]=A_inf[x]` | Agree; Brinon22 lines 41–45 |
| `φ(x)=p^(p−1)x^p` | `p=2`; `p=3` | `[p^♭]²/2=2x²`; `[p^♭]³/3=9x³` | `2¹x²`; `3²x³` | Agree; reduction of `φ(x)` is 0 for every `p`, also `p=2` |
| `A_max/p≅(O_C^♭/p^♭)[x]` | `[p^♭]=px` | `A_inf[X]/([p^♭]−pX, p)` | `(O_C^♭/p^♭)[X]` | Agree; Brinon22 lines 51–56 |
| Reduction of `ker φ` lies in every `(x^(pm))` | `a=π^(p−1)x^(pm−1)`; `p=2,m=1`: `πx` | `φ(a)=p^((p−1)pm)x^(…)`, so `a∈φ⁻¹(p^((p−1)pm)A_max)`; reduction has degree `pm−1` | Lemma 3 gives `I^(pm)⊆(x^(pm−1))+p`; with `n=p(m+1)`: `(x^(pm))` | README sentence true; source's displayed inclusion false; C02 |
| `ker φ=0` on `A_max` from the reduction | `a=pa′` | `0=φ(a)=pφ(a′)`, so `φ(a′)=0` | `a∈⋂pⁿA_max=0` | Holds with torsion-freeness and separatedness, as stated |
| Injectivity on `B_max` by localisation | `b=a/(pʳtˢ)` | `p^(r+s)tˢφ(b)=φ(a)` | `φ(b)=0 ⇒ φ(a)=0 ⇒ a=0 ⇒ b=0` | Holds; Brinon22 lines 185–188; residue field any perfect field (line 30) |
| `B⊗_{B^G}D_B(V)→B⊗V` injective for every linear action (§4.3) | relation of length 1; `V=0`; trivial `V=ℚ̄_p`; discontinuous `V` | `c₁=1`, `d₁=0`, contradiction; `0→0`; `K₀⊗V`, associativity iso | subtracting the `g`-transform shortens; coefficients in `Frac(B)^G=B^G` | True without continuity; uses `B` a domain, `V` free over `ℚ_p` |
| Dimension bound and period-line criterion for finite-dimensional continuous `V` | `ℚ_p(η)`, `η` finite order ramified | `D_cris=0`, `0<1` | `α` not onto, not crystalline | Consistent with the predicate; no change |
| Pointers §§7.1(f), 7.2(a) of the sub-roadmap | at this head | 7.1(f): `B_max^{G_K}=K₀` via injective `φ` (its line 1660) | 7.2(a): `ι⊗1`, `φ⊗1` injective (its lines 1709, 1738) | Both use the supplied injectivity |

Rows for the untouched statements stand as in the previous review, of `c3e5d50`.

- Source locators checked against the text: Brinon22 (HAL manuscript of 10 February 2021) Lemmas 1–3, pp. 1–2 (lines 59–173), Proposition 1 and Theorem 1, p. 2 (lines 174–188), standing hypotheses (line 30). The untouched locators were not reopened.
- Library declarations opened: none; the diff changes no Lean statement and names no library declaration.
- Cross-roadmap citations resolved at this head: ShortGRH/CrystallineRepresentationsAndKisinModules Conventions (lines 61–62, `K_Γ`), §7.1(e),(f) (lines 1685–1688, 1658–1661), §7.2(a) (line 1738); its line 1787 cites §4.3 for the general algebraic injectivity, which §4.3 now states.
- Record: the diff removes or renumbers no heading, layer or item.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The pull request changes nothing outside the roadmap folders named as its own.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else. The one-tactic probe and the `#check @name` comparison were not rerun: the Lean file is unchanged since `c3e5d50`.
- Pull-request text: one sentence contradicted by this head (C01); the rest agrees. No removed section, declaration or supplier.

Overlap check: read PadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules and RamificationOfCompleteDiscretelyValuedFields (FiniteFlatGroupsAndIntegralPadicHodgeTheory unchanged); Frobenius injectivity on `B_max` and the algebraic injectivity of the comparison maps: owner PadicPeriodRings §§4.1, 4.3 (CrystallineRepresentationsAndKisinModules §§7.1(e), 7.2 import them); nothing else shared by the changed passages.

Source independence: changed passages only: 2 passages (the Frobenius-injectivity paragraph of §4.1 and its References entry) compared with 1 source (Brinon22 lines 39–62 and 174–188), none shared beyond the formulas the mathematics forces; the regularity paragraph of §4.3 cites no source. Locator shares not recounted and contents not compared, since no layer is added, removed or reordered.

Research link: the period rings of Fontaine (Astérisque 223, 1994) and the fundamental sequence of Colmez–Fontaine (2000), as in the README's sources; `B_max` is the variant Colmez (1998, 2002) uses in place of `B_cris`, with the same crystalline periods (Colmez98 lines 1245–1259). Rests on the README's references and the two texts read.

## Not verifiable

- The printed version of Brinon's note (Proceedings of the AMS 150, pp. 75–78, and its DOI): behind a paywall and not opened; the HAL record gives the same volume and pages. Whether the printed proof of Proposition 1 has the inclusion of C02 is not known to me.
- The untouched locators of §§4.1–4.3 into Brinon–Conrad and Fontaine were not reread in this re-review; they stand as in the earlier reviews.

## Source issues

- **Error** in Brinon22 at Proposition 1 (proof), manuscript p. 2: the source says the `pm`-th power of the ideal of Lemma 3 lies in `x^(pm)A_max+pA_max`; it should be `x^(pm−1)A_max+pA_max` (witness `[(p^♭)^(1/p)]^(p−1)x^(pm−1)`), and the intersection is still zero; affects the proof.

## For the human reviewers

- none
