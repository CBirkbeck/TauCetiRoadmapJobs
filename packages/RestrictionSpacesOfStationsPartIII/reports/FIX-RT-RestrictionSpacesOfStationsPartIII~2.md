# FIX-RT-RestrictionSpacesOfStationsPartIII~2

Both red-team passes of round 2 (RT-RestrictionSpacesOfStationsPartIII~2a and ~2b) return the verdict *accepted*. Neither raises a finding (no R or F ids) or a small correction. Each raises two format notes, four in all. I verified all four against the README and the family's accepted designs and applied each; each has its section below, and the evidence for the fourth follows them. Their `## For the human reviewers` sections (port order, licence) list no finding and changed nothing.

## RT-RestrictionSpacesOfStationsPartIII~2a/N01 (format note) — applied

Layer 2 Dependencies: "Two Checks compare … the first Check of 2.7 with 1.3(c), and the second Check of 2.11 …" → "Three Checks compare … the first Check of 2.7 with 1.3(c), the second Check of 2.8 with RestrictionSpacesOfStationsPartII §3.13, and the second Check of 2.11 …". A script comparison of every section's citations with the Dependencies found no other Check-only citation missing.

## RT-RestrictionSpacesOfStationsPartIII~2a/N02 (format note) — applied

Check "A clearing scalar" of 1.1: "the elements of 2·ℤ[i], whose houses are at least log 2" → "the elements of 2·ℤ[i], and the nonzero ones have houses at least log 2". 0 ∈ 2·ℤ[i] has house 0, and only the condition b ≠ 0 of 1.1(b) excludes it. No other statement about all clearers or about 2·ℤ[i] occurs.

## RT-RestrictionSpacesOfStationsPartIII~2b/N01 (format note) — applied

"How to read the build": "and 2.11–2.13 use the sections before them" → "2.11 and 2.12 use 2.7, 2.9 and 2.10, and 2.13 uses 2.7 and 2.9–2.12", as the needs lines give. The note proposed "2.13 all of 2.7–2.12"; 2.8 is left out because 2.13's needs line does not name it (2.13 uses 2.8 only through 2.9).

## RT-RestrictionSpacesOfStationsPartIII~2b/N02 (format note) — applied

Of the note's two directions, the contracts and Dependencies follow the Scope's §§4.9–4.11 (the filed "legal families (§§9–11)"). 2.8 adds "(the carts of 2.9 are internal maps, hence legal by HyperfiniteLengthCategories §4.10(b))"; 2.9(c) cites §4.11(a) for the components of a quote; the Layer 2 Dependencies add §4.10 to 2.8 and §4.11 to 2.9; the contract names both.

## Evidence for the fourth note

I kept the Scope's range because it carries the filed citation "legal families (§§9–11)" of HyperfiniteLengthCategories (filed "Owned elsewhere and not restated"; §§9–11 there are §§4.9–4.11 of that design). The note's premise that §4.9 is enough fails at two places that already used the later sections without citing them:

- 2.8 says carts are "internal, hence legal". That internal maps are legal is §4.10(b) of the design.
- 2.9(c) calls costCart legal. That needs c ↦ c.s, c.x, c.y to be legal, and the components of an element of (stamp × real × real)ˢ are plots by the classwise-map bullet of §4.11(a).

The changes in full:

- 2.8 now reads "(the carts of 2.9 are internal maps, hence legal by HyperfiniteLengthCategories §4.10(b))".
- 2.9(c) adds "the components c.s, c.x and c.y of a quote being legal in c (HyperfiniteLengthCategories §4.11(a))".
- The Layer 2 Dependencies add HyperfiniteLengthCategories §4.10 to 2.8 and §4.11 to 2.9.
- The contract adds "§4.10(b) internal maps are legal; §4.11(a) …".

The Scope, the contracts and the Dependencies now name the same sections of HyperfiniteLengthCategories: §§2.4, 2.5, 3.6, 3.7 and 4.9–4.11.

## Checks

Elaboration, `lake env lean packages/RestrictionSpacesOfStationsPartIII/Suggested.lean` from the content checkout (the file is unchanged in this round):

    Suggested.lean:66:8: warning: declaration uses `sorry`
    Suggested.lean:76:8: warning: declaration uses `sorry`

These are the two headline theorems of 0.14. No error. `Suggested.lean` did not change, so its declarations and their elaborated types are those recorded in `signatures.md`, and no `#check` comparison was needed. No README name of this roadmap's own was added or removed.

Dependency check (`gate --depcheck … --movable`):

    depcheck: 138 roadmaps, 679 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check (`gate --sections`), with the pull-request number in its first line left out:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (at 2c122f3)
    sections: 0 finding(s) against dde383d0208e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No gate failures were listed for this round.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1, Check "A clearing scalar" | b = 0, 2, 2i, 2(1 + i), 4 in 2·ℤ[i] | houses 0, log 2 = 0.693147, 0.693147, log(2√2) = 1.039721, log 4 = 1.386294; minimum over b ≠ 0 is log 2, attained at b = 2; home(2·½)/n = home(1)/n = 0 ≤ (log 2)/n + 1/n and home(2)/n = (log 2)/n ≤ (log 2)/n + 1/n | true as now worded; false before only at b = 0 | 2a/N02 |
| Guide, Layer 2 internal uses | needs lines of 2.11, 2.12, 2.13 | 2.11: {2.7, 2.9, 2.10}; 2.12: {2.7, 2.9, 2.10}; 2.13: {2.7, 2.9, 2.10, 2.11, 2.12}. The new sentence gives the same three sets | agrees with the needs lines and the Layer 2 Dependencies | 2b/N01 |
| Layer 2 Dependencies, Check-only citations | every family citation of each section's body and Checks against the Dependencies (script) | 14 sections. Checks citing a section missing from the Dependencies: 2.8 → RestrictionSpacesOfStationsPartII §3.13 only. Statement or route citations missing: none | the sentence now names all three Check-only comparisons | 2a/N01 |
| 2.8, carts are legal | the constant cart f ≡ 0 on Quota = [2^(Ejbits_14)]; an arbitrary internal map Quota →ᵢ branch families | constants of internal maps are internal (design §4.10(a)), and internal maps are legal (§4.10(b)). For an empty index type the claim holds trivially (§4.10, first Check), but Quota is not empty | holds | 2b/N02 |
| 2.9(c), legality of costCart in c | standard quote c = (s, 1, 2), s with band (1, 2); exotic quote the class of (s_j, x_j, y_j) | the projections applied classwise (design §2.4(b), `Filter.Germ.map`) give s and the class of s_j. A plot of quotes goes to a plot (§4.11(a), fourth bullet), so c ↦ c.s is legal by §4.9(d). bill is legal in all arguments (2.8) and the hull is legal (HyperfiniteLengthCategoriesPartIII §3.9(d)) | holds | 2b/N02 |
| Sections of HyperfiniteLengthCategories in Scope, contracts and Dependencies | the three lists | Scope {2.4, 2.5, 3.6, 3.7, 4.9, 4.10, 4.11}. Contracts {2.4, 2.5, 3.6, 3.7, 4.9, 4.10(b), 4.11(a)}. Dependencies: 1.1 {2.5}, 1.2 {2.5}, 1.5 {4.9}, 2.7 {2.4, 2.5, 3.7, 4.9}, 2.8 {4.10}, 2.9 {2.4, 3.6, 4.11}, 2.12 {3.6, 3.7}; the union is the Scope's set | equal | 2b/N02 |

Citations added in this round, read in the accepted designs on the board's main branch:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.8 | HyperfiniteLengthCategories §4.10(b) | yes, accepted design | yes: "internal maps are legal" | the carts of 2.9 are internal maps |
| 2.9 | HyperfiniteLengthCategories §4.11(a) | yes, accepted design | yes: ordinary maps applied classwise to plots in αˢ give plots | the components of a quote |
| 2.8 (Check, in the Layer 2 Dependencies) | RestrictionSpacesOfStationsPartII §3.13 | yes, accepted design | yes: MM(s, x, y, A) is the zone of the pairs (u, v) with ev(s, y)v = br(s, A)(ev(s, x)u) | already a supplier section of 2.9, 2.11 and 2.13 |

## Notes for the maintainers

- No name that other roadmaps cite changed. No section, id or Lean declaration was added, removed or renumbered. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.
- The new citations of HyperfiniteLengthCategories §§4.10(b) and 4.11(a) are ids of an accepted design. Like every family id here, they should be checked again when that roadmap is packaged.
- Ownership against open pull requests: this round states nothing new, so there was nothing to check.

## Beyond the filed text

Nothing new beyond the filed text. The citations added to 2.8 and 2.9(c) justify legality claims the filed text already makes.

## Filed text

| filed section | here | carried |
| --- | --- | --- |
| §8 | 2.8 | same. The filed remark "the carts of §9 are internal, hence legal" now also cites where internality gives legality (HyperfiniteLengthCategories §4.10(b)) |
| §9 | 2.9 | same. To the filed "legal" of (c) is added the reason the components of a quote are legal (HyperfiniteLengthCategories §4.11(a)) |

The Scope keeps the filed citation of the legal families of HyperfiniteLengthCategories (filed §§9–11, design §§4.9–4.11). No other filed section was touched. The Check of 1.1 and the Dependencies are beyond the filed text.
