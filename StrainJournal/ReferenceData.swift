import Foundation

/// General, publicly-known educational info. No potency numbers, no dosing
/// guidance, no cultivation/growing instructions.
enum ReferenceLibrary {
    static let items: [ReferenceItem] = [
        // MARK: - Cannabis
        ReferenceItem(
            name: "Blue Dream",
            category: .cannabis,
            subtype: "Sativa-dominant hybrid",
            summary: "A widely known hybrid cross of Blueberry and Haze, recognized for a berry aroma and balanced effects.",
            reportedEffects: ["Relaxed", "Happy", "Creative", "Uplifted"],
            legalNote: "Cannabis laws vary widely by country and U.S. state. Check local regulations before possession, cultivation, or use.",
            safetyNote: nil
        ),
        ReferenceItem(
            name: "OG Kush",
            category: .cannabis,
            subtype: "Indica-dominant hybrid",
            summary: "A classic West Coast strain with an earthy, pine, and citrus aroma; one of the most widely used breeding strains.",
            reportedEffects: ["Relaxed", "Euphoric", "Sleepy"],
            legalNote: "Cannabis laws vary widely by country and U.S. state. Check local regulations before possession, cultivation, or use.",
            safetyNote: nil
        ),
        ReferenceItem(
            name: "Sour Diesel",
            category: .cannabis,
            subtype: "Sativa-dominant",
            summary: "Known for a pungent, diesel-like aroma and an energizing reputation among sativa varieties.",
            reportedEffects: ["Uplifted", "Focused", "Talkative"],
            legalNote: "Cannabis laws vary widely by country and U.S. state. Check local regulations before possession, cultivation, or use.",
            safetyNote: nil
        ),
        ReferenceItem(
            name: "Granddaddy Purple",
            category: .cannabis,
            subtype: "Indica",
            summary: "A cross of Purple Urkle and Big Bud, recognizable by deep purple foliage and a grape/berry scent.",
            reportedEffects: ["Relaxed", "Sleepy", "Calm"],
            legalNote: "Cannabis laws vary widely by country and U.S. state. Check local regulations before possession, cultivation, or use.",
            safetyNote: nil
        ),
        ReferenceItem(
            name: "Jack Herer",
            category: .cannabis,
            subtype: "Sativa-dominant hybrid",
            summary: "Named after the cannabis activist and author; a spicy, pine-scented strain popular since the 1990s.",
            reportedEffects: ["Focused", "Happy", "Creative"],
            legalNote: "Cannabis laws vary widely by country and U.S. state. Check local regulations before possession, cultivation, or use.",
            safetyNote: nil
        ),
        ReferenceItem(
            name: "Northern Lights",
            category: .cannabis,
            subtype: "Indica",
            summary: "One of the most famous indica strains historically, known for a sweet, earthy aroma and long breeding lineage.",
            reportedEffects: ["Relaxed", "Sleepy", "Calm"],
            legalNote: "Cannabis laws vary widely by country and U.S. state. Check local regulations before possession, cultivation, or use.",
            safetyNote: nil
        ),
        ReferenceItem(
            name: "White Widow",
            category: .cannabis,
            subtype: "Balanced hybrid",
            summary: "A Dutch coffee-shop classic from the 1990s, known for a dense, crystal-frosted appearance and earthy, woody aroma.",
            reportedEffects: ["Uplifted", "Happy", "Talkative"],
            legalNote: "Cannabis laws vary widely by country and U.S. state. Check local regulations before possession, cultivation, or use.",
            safetyNote: nil
        ),
        ReferenceItem(
            name: "Girl Scout Cookies",
            category: .cannabis,
            subtype: "Hybrid",
            summary: "A California-bred cross of OG Kush and Durban Poison, recognized for a sweet, earthy aroma with a hint of mint.",
            reportedEffects: ["Euphoric", "Relaxed", "Happy"],
            legalNote: "Cannabis laws vary widely by country and U.S. state. Check local regulations before possession, cultivation, or use.",
            safetyNote: nil
        ),

        // MARK: - Mushrooms (educational only — see safetyNote / legalNote)
        ReferenceItem(
            name: "Psilocybe cubensis",
            category: .mushroom,
            subtype: "Psilocybin-containing species",
            summary: "The most widely documented psilocybin-containing species, with a caramel-colored cap that bruises blue when handled.",
            reportedEffects: ["Introspective", "Visual effects", "Euphoric"],
            legalNote: "Psilocybin is a controlled substance in most countries and U.S. states. A small number of jurisdictions have decriminalized possession or permit regulated therapeutic use. Confirm your local laws.",
            safetyNote: "Never consume a wild mushroom without expert in-person identification. Toxic look-alikes exist and misidentification can be fatal."
        ),
        ReferenceItem(
            name: "Psilocybe semilanceata",
            category: .mushroom,
            subtype: "Psilocybin-containing species",
            summary: "Commonly called the \"Liberty Cap,\" a small, conical-capped species found in grassy fields in temperate climates.",
            reportedEffects: ["Introspective", "Visual effects", "Calm"],
            legalNote: "Psilocybin is a controlled substance in most countries and U.S. states. Confirm your local laws.",
            safetyNote: "Easily confused with several toxic small brown mushroom species; field identification alone is not considered reliable."
        ),
        ReferenceItem(
            name: "Amanita muscaria",
            category: .mushroom,
            subtype: "Non-psilocybin psychoactive species",
            summary: "The red-and-white \"fly agaric\" mushroom. Contains muscimol and ibotenic acid, chemically unrelated to psilocybin, with a distinct and less predictable effect and toxicity profile.",
            reportedEffects: ["Sedated", "Unpredictable"],
            legalNote: "Legal status varies; unlike psilocybin it is uncontrolled in many places, but sale and use regulations differ by region.",
            safetyNote: "Raw specimens are toxic. Misjudging traditional preparation methods has caused serious poisonings."
        ),
        ReferenceItem(
            name: "Galerina marginata",
            category: .mushroom,
            subtype: "Poisonous — not psychoactive",
            summary: "A deadly poisonous species that closely resembles some Psilocybe species and is a leading cause of foraging misidentification incidents.",
            reportedEffects: [],
            legalNote: "Not a controlled substance — included here purely for safety and identification awareness.",
            safetyNote: "Contains amatoxins, the same toxin family found in death cap mushrooms. Ingestion can cause fatal liver failure."
        ),
        ReferenceItem(
            name: "Psilocybe cyanescens",
            category: .mushroom,
            subtype: "Psilocybin-containing species",
            summary: "Nicknamed the \"Wavy Cap\" for its distinctive rippled cap margin, typically found growing on wood chips and mulch in temperate regions.",
            reportedEffects: ["Introspective", "Visual effects", "Uplifted"],
            legalNote: "Psilocybin is a controlled substance in most countries and U.S. states. Confirm your local laws.",
            safetyNote: "Shares habitat and a similar appearance with several other small brown mushroom species; expert in-person identification is essential."
        ),
        ReferenceItem(
            name: "Chlorophyllum molybdites",
            category: .mushroom,
            subtype: "Poisonous — not psychoactive",
            summary: "One of the most commonly consumed poisonous mushrooms in North America, often mistaken for edible parasol or meadow mushrooms.",
            reportedEffects: [],
            legalNote: "Not a controlled substance — included here purely for safety and identification awareness.",
            safetyNote: "Causes severe gastrointestinal illness. Frequently confused with edible look-alikes by inexperienced foragers."
        )
    ]
}
