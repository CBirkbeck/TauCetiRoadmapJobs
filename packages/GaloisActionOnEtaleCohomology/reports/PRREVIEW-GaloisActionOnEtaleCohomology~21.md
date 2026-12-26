# Review of GaloisActionOnEtaleCohomology (pull request #8864 at f01f9a3)
**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines changed since `7eb372a`: the route and the *Needs:* line of §2.7, the sentence added to Layer 2's Dependencies, the sentences added to two supplier contracts and the new entry under the contracts from Tau Ceti. The five small corrections of the previous review are all repaired, and the repairs are mathematically correct: every newly cited section and library declaration exists and states what the route takes from it. Accepted with no findings; two small corrections (the fingerprint record does not classify the seven units of Layer 2 whose fingerprints the new Dependencies sentence moves, and the description does not mention that record) and three format notes, none blocking; nothing is left for a human to decide.

## C01 — The fingerprint record classifies none of the seven units of this roadmap whose fingerprints the change moves

The sentence appended to Layer 2's Dependencies ("§2.7 also needs …", line 347) changes the fingerprints of Layer 2 and of §§2.1–2.6, and `goals/fingerprint-changes/GaloisActionOnEtaleCohomology-587d8633.toml` has 22 entries, all for NeronModelsAndSemistableAbelianVarieties, and none for this roadmap; the fingerprint check therefore reads these seven units as unclassified. I compared each unit at the merge base and at this head: the text of §§2.1–2.6 and of the layer's introduction is unchanged, and the added sentence names only suppliers of the new §2.7, so what the seven units require is the same and the kind is `editorial`. Add the seven entries to the record (`tauceti-roadmap fingerprints --pr 8864 --kinds FILE` lists them), as was done for Layer 6 of NeronModelsAndSemistableAbelianVarieties.

## C02 — The description does not state the fingerprint record or the fingerprint changes in this roadmap, and its file count omits the record

The description says of NeronModelsAndSemistableAbelianVarieties that the Dependencies sentence "changes the fingerprints of Layer 6 and of §§6.0–6.15, and what they require is unchanged", but says nothing of the same effect here, and its validation sentence reads "outside the roadmap's folder the diff changes only the supplier additions named above (five files)", whereas the diff also adds `goals/fingerprint-changes/GaloisActionOnEtaleCohomology-587d8633.toml`, a sixth file. Text that would be right: after "one entry added under its contracts from Tau Ceti", add "(the Dependencies sentence changes the fingerprints of Layer 2 and of §§2.1–2.6, and what they require is unchanged)"; and in the validation sentence, "only the supplier additions named above (five files) and the fingerprint-change record `goals/fingerprint-changes/GaloisActionOnEtaleCohomology-587d8633.toml`".

## N01 — The new entry under the contracts from Tau Ceti gives line numbers after the declarations' names

The entry (line 600) gives "line 98" and "line 458". Both are right at the pin, and the list's older entries have the same form, but a line number drifts with the next commit of the library; the declaration's name and file suffice.

## N02 — §2.7 could carry the locator the References already give for (a)

Carried from the previous review: milneLEC §14 (printed pages 98–99), already in the References, gives the cohomology of `Ẑ` with torsion coefficients and the resulting exact sequences over a finite field, and would serve as a source line for (a).

## N03 — Untouched text: README, §§2.2–2.5, locators written as line numbers of a text extraction

Carried from the previous review: several locators outside the change give "line N" or "lines N–M" beside the page (for example in §2.3, "page 38, lines 1571–1587", and in §2.4, "Tag 03Q9, line 3733"). A reader holding the source cannot use them; the theorem number and printed page suffice. For a separate pull request.

## Previous findings

The previous review, of `7eb372a`, had no findings. Its small corrections and format notes at this head:

- C01 — repaired: the *Needs:* line of §2.7 no longer lists SchemeAndStackFoundations §3.6; the statement now says "for a smooth projective geometrically connected curve SchemeAndStackFoundations §3.6 states more".
- C02 — repaired: the composite `RΓ(X, −) = RΓ(Spec k, −) ∘ Rf_*` is attributed to SchemeAndStackFoundations §2.1 (`derivedPushforward_comp`) and §2.15, with the stalk identification by §§2.2 and 2.4, all on the *Needs:* line.
- C03 — repaired: the route names `TauCeti.FiniteField.galoisGroupEquivZHat`, `TauCeti.zHat.h1AddEquivCoinvariants` and ProfiniteCohomology §§10.7 and 11.6, and the *Needs:* line lists them.
- C04 — repaired: Layer 2's Dependencies and the SchemeAndStackFoundations and ProfiniteCohomology contracts each end with a sentence naming what §2.7 uses. The Dependencies sentence moves seven fingerprints (C01 of this report).
- C05 — repaired: the route of (b) opens with "The inverse image of `𝔾_{m,X}` on `X^s` is `𝔾_{m,X^s}`", with the reason (limit of finite étale `X_L`, equal strict henselisations).
- N01 — not taken up (optional): N02 of this report.
- N02 — not repaired, untouched text: N03 of this report.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.7(a) route, `RΓ(Ẑ, M)` against `M → M` | `M = ℤ/3`, `φ` = mult. by 2; `M = ℤ/m` trivial | `1 − φ = −1`: `H⁰ = H¹ = 0`; trivial: `H⁰ = H¹ = ℤ/m`; `H² = 0` both (pin: `subsingleton_continuousCohomology_two_of_isAddTorsion`) | agrees with `h1AddEquivCoinvariants` and §11.6 | none |
| §2.7(a) route, torsion needed | `M = ℤ`, trivial action | `H¹(Ẑ, ℤ) = Hom_cont(Ẑ, ℤ) = 0`; cokernel of `1 − φ = 0` is `ℤ` | not a quasi-isomorphism; route says "discrete torsion `M`" | none |
| §2.7(a) route, composite `RΓ(Spec k, −) ∘ Rf_*` | `X = Spec 𝔽_{q²}`, `A = ℤ/m` | `f_*A ↔ (ℤ/m)²`, `φ` swaps; invariants diagonal `ℤ/m = H⁰(X)`; cokernel of `(a,b) ↦ (a−b, b−a)` is `ℤ/m = H¹(𝔽_{q²}, ℤ/m)` | composite gives the fibre sequence | none |
| §2.7(a) route, `Ω = k^sep` | `k = 𝔽_q` | every algebraic extension of a perfect field is separable; `𝔽̄_q = 𝔽_q^sep` | stalk of §2.4 at `Spec Ω` applies | none |
| §2.7(b) route, inverse image of `𝔾_m` | `X = Spec ℝ`, `X^s = Spec ℂ`; control: closed point `Spec k → 𝔸¹_k` | stalk `(ℝ^sh)^× = ℂ^× = 𝔾_m(Spec ℂ)`; control: stalk `(k[t]^sh_{(t)})^× ≠ (k^sep)^×` | true for the limit of finite étale maps; the reason given is needed | none |
| §2.7(b), comparison with §3.6 | conic `x²+y²+z²=0` over `ℝ`; affine circle over `ℝ` | conic: kernel `H¹(ℤ/2, ℂ^×) = 0`, cokernel `ℤ/2 = Br(ℝ)`; circle: kernel `H¹(ℤ/2, ℤ_−) = ℤ/2 ≠ 0` | "states more" true for curves, false in general | none |
| §2.7(b) route, torsion by §10.7 | `G = ℤ/2`, `M = ℂ^×` | `H² = ℝ^×/N(ℂ^×) = ℤ/2`, killed by `|G| = 2` | as §10.7 states | none |
| Tau Ceti contract entry (line 600) | both declarations opened at the pin | `Gal(L/k) ≃ₜ* zHat`, docstring: Frobenius `x ↦ x^q ↦ zHat.gen`; `H1 zHat M ≃+ M ⧸ range(gen − 1)` under `IsAddTorsion M`, `DiscreteTopology M` | README description matches | N01 |

The rows of the previous review for untouched statements stand as in the previous review, of `7eb372a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | SchemeAndStackFoundations §2.1 | yes, at this head | yes: `derivedPushforward_comp`, `R(g∘f)_* ≅ Rg_* Rf_*`, pushforward preserves injectives | |
| 2.7 | SchemeAndStackFoundations §2.5 | yes | yes: `cohomology_filtered_colimits`, giving torsion of `H^q(Y, A)` | |
| 2.7 | SchemeAndStackFoundations §2.11 | yes | yes: `hilbert90`, `H¹(X_ét, 𝔾_m) ≅ Pic X` for every scheme | |
| 2.7 | SchemeAndStackFoundations §2.15 | yes | yes: `etale_galois_comparison`, sheaves on `(Spec K)_ét` as discrete `G_K`-modules, `H^q ≅ H^q_cont` | |
| 2.7 | ProfiniteCohomology §10.7 | yes, on `main` | yes: every element of `Hⁱ(G, M)`, `i ≥ 1`, is torsion for profinite `G` | |
| 2.7 | ProfiniteCohomology §11.6 | yes, on `main` | yes: `cd_p Ẑ = 1` for every `p`; `H²(Ẑ, M) = 0` for discrete torsion `M` (by the declaration it names) | |

- Library declarations opened at the pin: `TauCeti.FiniteField.galoisGroupEquivZHat` (`TauCeti/FieldTheory/Finite/GaloisZHat.lean`, line 98), `TauCeti.zHat.h1AddEquivCoinvariants` and `TauCeti.zHat.Coinvariants` (`TauCeti/Topology/Algebra/Group/Profinite/ZHat/Coinvariants/Basic.lean`, lines 458 and 351).
- Cross-roadmap citations resolved: 6 (table above), plus SchemeAndStackFoundations §3.6 for the comparison sentence (injective, cokernel into `Br(k)`, as the README now says) and the consumer's four citations of §2.7 in DivisorClassesOnSurfacesOverFiniteFieldsPartIII.
- Source locators: the change adds none; the seeded sample falls in §2.7 only through its title, which has no locator.
- Dependency check: `depcheck: 164 roadmaps, 889 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9b8bfb474af4`. All automatic checks passed; the supplier-gap check reports nothing.
- Elaboration of `Suggested.lean` (unchanged): one warning, `sorry` at line 120.
- Record: against the merge base the folder removes three lines, each replaced by itself with a sentence appended (Layer 2's Dependencies and two contract entries); no layer, item or heading is removed or retitled. Fingerprints: 7 units unclassified (C01); none recorded `editorial` for this folder, so no kind to dispute.
- Pull request text: title and description read against this head; one omission and one count (C02); the sentences on this folder's lists agree with the head. No change outside the pull request's five roadmap folders and its record file.
- Filed text: none found.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, DiamondEtaleCohomology; nothing shared with §2.7. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 4 passages compared (the routes of (a) and (b), the Tau Ceti contract entry, the comparison sentence) with 1 source (milneLEC §14), none shared beyond formulas; the change adds no locator and no layer, so shares and contents were not compared.

Research link: Layers 3–4 give `ℓ`-adic cohomology of qcqs rigid spaces its continuous Galois action and finiteness (Hansen–Zavyalov 2023; Huber 2007). §2.7 is the finite-field Hochschild–Serre sequence used for Brauer groups of surfaces over finite fields. Rests on the README (§§2.7, 3.1, 4.4) and milneLEC §14.

Scope: mainstream mathematics — de Jong–van der Put, Doc. Math. 1 (1996); Berkovich, Publ. Math. IHÉS 78 (1993); Huber, Ann. Inst. Fourier 57 (2007), venues read on first pages. §2.7 is the finite-field case of the roadmap's Hochschild–Serre sequence, stated for curves in milneLEC §14 (course notes).

## Filed text

Filed text: none found.

## Not verifiable

- huber1996, huber1994, sga4half and serreGC1997 are recorded as uncertified and were not read; the change cites none of them.
- The other four folders of the pull request were read only where §2.7 relies on them or is used by them; each has a review of its own.

## Source issues

- none

## For the human reviewers

- none
