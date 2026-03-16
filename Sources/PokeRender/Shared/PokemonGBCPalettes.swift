import Foundation

/// A 4-color palette for a Pokemon sprite, mapping the 4 luminance levels in a
/// 2bpp sprite to actual RGB colors (Game Boy Color style).
///
/// The levels correspond to the 4 gray values in the source PNG:
///   - `darkest` (~0):   outlines and deepest shadows
///   - `dark`    (~85):  main body dark color
///   - `light`   (~170): main body light / highlight color
///   - `lightest` (~255): brightest interior highlights
public struct PokemonColorPalette: Hashable, Sendable {
    public let darkest: (r: UInt8, g: UInt8, b: UInt8)
    public let dark:    (r: UInt8, g: UInt8, b: UInt8)
    public let light:   (r: UInt8, g: UInt8, b: UInt8)
    public let lightest:(r: UInt8, g: UInt8, b: UInt8)

    public init(
        darkest:  (UInt8, UInt8, UInt8),
        dark:     (UInt8, UInt8, UInt8),
        light:    (UInt8, UInt8, UInt8),
        lightest: (UInt8, UInt8, UInt8)
    ) {
        self.darkest  = darkest
        self.dark     = dark
        self.light    = light
        self.lightest = lightest
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(darkest.r);  hasher.combine(darkest.g);  hasher.combine(darkest.b)
        hasher.combine(dark.r);     hasher.combine(dark.g);     hasher.combine(dark.b)
        hasher.combine(light.r);    hasher.combine(light.g);    hasher.combine(light.b)
        hasher.combine(lightest.r); hasher.combine(lightest.g); hasher.combine(lightest.b)
    }

    public static func == (lhs: PokemonColorPalette, rhs: PokemonColorPalette) -> Bool {
        lhs.darkest  == rhs.darkest  &&
        lhs.dark     == rhs.dark     &&
        lhs.light    == rhs.light    &&
        lhs.lightest == rhs.lightest
    }
}

// MARK: - GBC Palette Lookup

/// GBC-style sprite palettes for all 151 original Pokemon.
/// Colors are derived from Pokemon Gold/Silver and official GBC appearance.
public enum PokemonGBCPalettes {
    /// Returns the GBC color palette for the given species ID, or `nil` if unknown.
    public static func palette(for speciesID: String) -> PokemonColorPalette? {
        palettes[speciesID.lowercased()]
    }

    // swiftlint:disable line_length
    private static let palettes: [String: PokemonColorPalette] = [
        // #001 Bulbasaur line — teal/green
        "bulbasaur":  .init(darkest: (16, 56, 32),   dark: (0, 112, 64),    light: (88, 176, 104),  lightest: (176, 224, 168)),
        "ivysaur":    .init(darkest: (16, 56, 32),   dark: (0, 112, 64),    light: (88, 176, 104),  lightest: (176, 224, 168)),
        "venusaur":   .init(darkest: (16, 56, 32),   dark: (0, 112, 64),    light: (88, 176, 104),  lightest: (176, 224, 168)),

        // #004 Charmander line — orange/red
        "charmander": .init(darkest: (96, 16, 0),    dark: (200, 72, 8),    light: (240, 144, 48),  lightest: (255, 208, 128)),
        "charmeleon": .init(darkest: (96, 16, 0),    dark: (200, 72, 8),    light: (240, 144, 48),  lightest: (255, 208, 128)),
        "charizard":  .init(darkest: (96, 16, 0),    dark: (200, 72, 8),    light: (240, 144, 48),  lightest: (255, 208, 128)),

        // #007 Squirtle line — blue
        "squirtle":   .init(darkest: (0, 32, 96),    dark: (24, 88, 184),   light: (88, 160, 232),  lightest: (192, 224, 255)),
        "wartortle":  .init(darkest: (0, 32, 96),    dark: (24, 88, 184),   light: (88, 160, 232),  lightest: (192, 224, 255)),
        "blastoise":  .init(darkest: (0, 32, 96),    dark: (24, 88, 184),   light: (88, 160, 232),  lightest: (192, 224, 255)),

        // #010 Caterpie line — green
        "caterpie":   .init(darkest: (0, 48, 0),     dark: (24, 120, 24),   light: (96, 184, 48),   lightest: (192, 232, 136)),
        "metapod":    .init(darkest: (48, 56, 8),    dark: (104, 120, 24),  light: (168, 184, 56),  lightest: (224, 232, 160)),
        "butterfree": .init(darkest: (32, 0, 64),    dark: (104, 80, 152),  light: (200, 176, 232), lightest: (240, 232, 255)),

        // #013 Beedrill line — yellow/black
        "weedle":     .init(darkest: (64, 24, 0),    dark: (168, 80, 24),   light: (240, 176, 72),  lightest: (255, 232, 168)),
        "kakuna":     .init(darkest: (64, 48, 0),    dark: (160, 128, 0),   light: (232, 200, 56),  lightest: (255, 240, 160)),
        "beedrill":   .init(darkest: (48, 40, 0),    dark: (136, 120, 0),   light: (240, 216, 0),   lightest: (255, 248, 144)),

        // #016 Pidgey line — brown/cream
        "pidgey":     .init(darkest: (56, 24, 0),    dark: (128, 72, 24),   light: (200, 152, 96),  lightest: (240, 216, 176)),
        "pidgeotto":  .init(darkest: (56, 24, 0),    dark: (128, 72, 24),   light: (200, 152, 96),  lightest: (240, 216, 176)),
        "pidgeot":    .init(darkest: (56, 24, 0),    dark: (128, 72, 24),   light: (200, 152, 96),  lightest: (240, 216, 176)),

        // #019 Rattata line — purple/gray
        "rattata":    .init(darkest: (48, 0, 48),    dark: (128, 56, 128),  light: (200, 136, 200), lightest: (240, 208, 240)),
        "raticate":   .init(darkest: (64, 32, 0),    dark: (152, 96, 24),   light: (216, 168, 96),  lightest: (248, 232, 184)),

        // #021 Spearow line — brown/red
        "spearow":    .init(darkest: (64, 16, 0),    dark: (160, 56, 24),   light: (216, 144, 80),  lightest: (248, 216, 168)),
        "fearow":     .init(darkest: (64, 16, 0),    dark: (160, 56, 24),   light: (216, 144, 80),  lightest: (248, 216, 168)),

        // #023 Ekans line — purple
        "ekans":      .init(darkest: (40, 0, 56),    dark: (120, 32, 144),  light: (200, 112, 216), lightest: (240, 200, 248)),
        "arbok":      .init(darkest: (40, 0, 56),    dark: (120, 32, 144),  light: (200, 112, 216), lightest: (240, 200, 248)),

        // #025 Pikachu line — yellow
        "pikachu":    .init(darkest: (88, 48, 0),    dark: (200, 128, 0),   light: (248, 208, 48),  lightest: (255, 248, 160)),
        "raichu":     .init(darkest: (96, 40, 0),    dark: (208, 104, 16),  light: (248, 184, 72),  lightest: (255, 232, 168)),

        // #027 Sandshrew line — yellow/tan
        "sandshrew":  .init(darkest: (72, 48, 0),    dark: (176, 128, 24),  light: (240, 200, 96),  lightest: (255, 240, 192)),
        "sandslash":  .init(darkest: (72, 48, 0),    dark: (176, 128, 24),  light: (240, 200, 96),  lightest: (255, 240, 192)),

        // #029 Nidoran♀ line — blue/purple
        "nidoran_f":  .init(darkest: (0, 24, 80),    dark: (48, 80, 168),   light: (128, 152, 224), lightest: (208, 216, 255)),
        "nidorina":   .init(darkest: (0, 24, 80),    dark: (48, 80, 168),   light: (128, 152, 224), lightest: (208, 216, 255)),
        "nidoqueen":  .init(darkest: (0, 24, 80),    dark: (48, 80, 168),   light: (128, 152, 224), lightest: (208, 216, 255)),

        // #032 Nidoran♂ line — purple
        "nidoran_m":  .init(darkest: (40, 0, 72),    dark: (112, 40, 160),  light: (192, 120, 224), lightest: (232, 200, 248)),
        "nidorino":   .init(darkest: (40, 0, 72),    dark: (112, 40, 160),  light: (192, 120, 224), lightest: (232, 200, 248)),
        "nidoking":   .init(darkest: (40, 0, 72),    dark: (112, 40, 160),  light: (192, 120, 224), lightest: (232, 200, 248)),

        // #035 Clefairy line — pink
        "clefairy":   .init(darkest: (96, 16, 40),   dark: (216, 88, 128),  light: (248, 176, 200), lightest: (255, 232, 240)),
        "clefable":   .init(darkest: (96, 16, 40),   dark: (216, 88, 128),  light: (248, 176, 200), lightest: (255, 232, 240)),

        // #037 Vulpix line — orange/cream
        "vulpix":     .init(darkest: (96, 24, 0),    dark: (208, 80, 16),   light: (240, 168, 80),  lightest: (255, 224, 176)),
        "ninetales":  .init(darkest: (88, 48, 0),    dark: (200, 136, 32),  light: (248, 208, 120), lightest: (255, 248, 208)),

        // #039 Jigglypuff line — pink
        "jigglypuff": .init(darkest: (104, 0, 48),   dark: (224, 80, 136),  light: (248, 168, 200), lightest: (255, 224, 240)),
        "wigglytuff": .init(darkest: (104, 0, 48),   dark: (224, 80, 136),  light: (248, 168, 200), lightest: (255, 224, 240)),

        // #041 Zubat line — purple/blue
        "zubat":      .init(darkest: (24, 0, 72),    dark: (72, 40, 168),   light: (152, 128, 224), lightest: (216, 208, 248)),
        "golbat":     .init(darkest: (24, 0, 72),    dark: (72, 40, 168),   light: (152, 128, 224), lightest: (216, 208, 248)),

        // #043 Oddish line — blue/green
        "oddish":     .init(darkest: (0, 16, 72),    dark: (16, 72, 168),   light: (80, 152, 224),  lightest: (184, 216, 255)),
        "gloom":      .init(darkest: (0, 16, 72),    dark: (16, 72, 168),   light: (80, 152, 224),  lightest: (184, 216, 255)),
        "vileplume":  .init(darkest: (88, 0, 8),     dark: (192, 24, 48),   light: (240, 96, 104),  lightest: (255, 192, 192)),

        // #046 Paras line — orange/brown
        "paras":      .init(darkest: (64, 24, 0),    dark: (176, 80, 16),   light: (240, 160, 64),  lightest: (255, 224, 152)),
        "parasect":   .init(darkest: (64, 24, 0),    dark: (176, 80, 16),   light: (240, 160, 64),  lightest: (255, 224, 152)),

        // #048 Venonat line — purple
        "venonat":    .init(darkest: (40, 8, 56),    dark: (128, 56, 152),  light: (200, 136, 216), lightest: (240, 208, 248)),
        "venomoth":   .init(darkest: (40, 8, 56),    dark: (128, 56, 152),  light: (200, 136, 216), lightest: (240, 208, 248)),

        // #050 Diglett line — brown/pink
        "diglett":    .init(darkest: (64, 16, 0),    dark: (168, 64, 32),   light: (232, 152, 96),  lightest: (255, 224, 192)),
        "dugtrio":    .init(darkest: (64, 16, 0),    dark: (168, 64, 32),   light: (232, 152, 96),  lightest: (255, 224, 192)),

        // #052 Meowth line — cream/yellow
        "meowth":     .init(darkest: (72, 48, 0),    dark: (176, 136, 32),  light: (240, 208, 104), lightest: (255, 248, 200)),
        "persian":    .init(darkest: (72, 48, 0),    dark: (176, 136, 32),  light: (240, 208, 104), lightest: (255, 248, 200)),

        // #054 Psyduck line — yellow/blue
        "psyduck":    .init(darkest: (64, 48, 0),    dark: (160, 128, 8),   light: (232, 200, 64),  lightest: (255, 240, 168)),
        "golduck":    .init(darkest: (0, 32, 96),    dark: (32, 96, 192),   light: (96, 168, 240),  lightest: (192, 224, 255)),

        // #056 Mankey line — cream/brown
        "mankey":     .init(darkest: (56, 32, 0),    dark: (152, 104, 40),  light: (216, 176, 112), lightest: (248, 232, 192)),
        "primeape":   .init(darkest: (56, 32, 0),    dark: (152, 104, 40),  light: (216, 176, 112), lightest: (248, 232, 192)),

        // #058 Growlithe line — orange/brown
        "growlithe":  .init(darkest: (80, 24, 0),    dark: (200, 80, 8),    light: (240, 152, 48),  lightest: (255, 216, 136)),
        "arcanine":   .init(darkest: (80, 24, 0),    dark: (200, 80, 8),    light: (240, 152, 48),  lightest: (255, 216, 136)),

        // #060 Poliwag line — blue
        "poliwag":    .init(darkest: (0, 24, 80),    dark: (24, 80, 176),   light: (80, 152, 232),  lightest: (184, 216, 255)),
        "poliwhirl":  .init(darkest: (0, 24, 80),    dark: (24, 80, 176),   light: (80, 152, 232),  lightest: (184, 216, 255)),
        "poliwrath":  .init(darkest: (0, 24, 80),    dark: (24, 80, 176),   light: (80, 152, 232),  lightest: (184, 216, 255)),

        // #063 Abra line — tan/brown
        "abra":       .init(darkest: (64, 40, 0),    dark: (160, 112, 32),  light: (224, 184, 104), lightest: (255, 240, 192)),
        "kadabra":    .init(darkest: (64, 40, 0),    dark: (160, 112, 32),  light: (224, 184, 104), lightest: (255, 240, 192)),
        "alakazam":   .init(darkest: (64, 40, 0),    dark: (160, 112, 32),  light: (224, 184, 104), lightest: (255, 240, 192)),

        // #066 Machop line — blue/gray
        "machop":     .init(darkest: (0, 16, 64),    dark: (40, 80, 152),   light: (112, 144, 208), lightest: (200, 216, 248)),
        "machoke":    .init(darkest: (0, 16, 64),    dark: (40, 80, 152),   light: (112, 144, 208), lightest: (200, 216, 248)),
        "machamp":    .init(darkest: (0, 16, 64),    dark: (40, 80, 152),   light: (112, 144, 208), lightest: (200, 216, 248)),

        // #069 Bellsprout line — yellow/green
        "bellsprout": .init(darkest: (32, 48, 0),    dark: (104, 144, 8),   light: (192, 216, 48),  lightest: (240, 248, 160)),
        "weepinbell": .init(darkest: (32, 48, 0),    dark: (104, 144, 8),   light: (192, 216, 48),  lightest: (240, 248, 160)),
        "victreebel": .init(darkest: (32, 48, 0),    dark: (104, 144, 8),   light: (192, 216, 48),  lightest: (240, 248, 160)),

        // #072 Tentacool line — blue/red
        "tentacool":  .init(darkest: (0, 32, 72),    dark: (24, 96, 176),   light: (80, 168, 232),  lightest: (184, 224, 255)),
        "tentacruel": .init(darkest: (0, 32, 72),    dark: (24, 96, 176),   light: (80, 168, 232),  lightest: (184, 224, 255)),

        // #074 Geodude line — gray/brown
        "geodude":    .init(darkest: (40, 24, 8),    dark: (112, 88, 56),   light: (184, 160, 120), lightest: (232, 224, 200)),
        "graveler":   .init(darkest: (40, 24, 8),    dark: (112, 88, 56),   light: (184, 160, 120), lightest: (232, 224, 200)),
        "golem":      .init(darkest: (40, 24, 8),    dark: (112, 88, 56),   light: (184, 160, 120), lightest: (232, 224, 200)),

        // #077 Ponyta line — white/yellow/orange
        "ponyta":     .init(darkest: (80, 32, 0),    dark: (200, 96, 8),    light: (248, 184, 56),  lightest: (255, 240, 168)),
        "rapidash":   .init(darkest: (80, 32, 0),    dark: (200, 96, 8),    light: (248, 184, 56),  lightest: (255, 240, 168)),

        // #079 Slowpoke line — pink
        "slowpoke":   .init(darkest: (96, 8, 48),    dark: (208, 72, 136),  light: (248, 168, 200), lightest: (255, 224, 240)),
        "slowbro":    .init(darkest: (96, 8, 48),    dark: (208, 72, 136),  light: (248, 168, 200), lightest: (255, 224, 240)),

        // #081 Magnemite line — gray/yellow
        "magnemite":  .init(darkest: (24, 24, 32),   dark: (88, 96, 120),   light: (176, 184, 208), lightest: (232, 232, 248)),
        "magneton":   .init(darkest: (24, 24, 32),   dark: (88, 96, 120),   light: (176, 184, 208), lightest: (232, 232, 248)),

        // #083 Farfetch'd — brown/cream
        "farfetchd":  .init(darkest: (48, 32, 0),    dark: (136, 104, 32),  light: (208, 176, 96),  lightest: (248, 240, 192)),

        // #084 Doduo line — brown
        "doduo":      .init(darkest: (48, 24, 0),    dark: (136, 80, 16),   light: (208, 160, 72),  lightest: (248, 224, 168)),
        "dodrio":     .init(darkest: (48, 24, 0),    dark: (136, 80, 16),   light: (208, 160, 72),  lightest: (248, 224, 168)),

        // #086 Seel line — light blue/white
        "seel":       .init(darkest: (0, 40, 72),    dark: (32, 112, 168),  light: (104, 184, 224), lightest: (200, 232, 248)),
        "dewgong":    .init(darkest: (0, 40, 72),    dark: (32, 112, 168),  light: (104, 184, 224), lightest: (200, 232, 248)),

        // #088 Grimer line — purple/gray
        "grimer":     .init(darkest: (48, 0, 48),    dark: (128, 48, 128),  light: (200, 128, 200), lightest: (240, 208, 240)),
        "muk":        .init(darkest: (48, 0, 48),    dark: (128, 48, 128),  light: (200, 128, 200), lightest: (240, 208, 240)),

        // #090 Shellder line — purple/gray
        "shellder":   .init(darkest: (32, 0, 56),    dark: (104, 48, 136),  light: (184, 136, 200), lightest: (232, 208, 240)),
        "cloyster":   .init(darkest: (32, 0, 56),    dark: (104, 48, 136),  light: (184, 136, 200), lightest: (232, 208, 240)),

        // #092 Gastly line — purple/black
        "gastly":     .init(darkest: (16, 0, 32),    dark: (72, 24, 112),   light: (160, 96, 200),  lightest: (224, 192, 240)),
        "haunter":    .init(darkest: (16, 0, 32),    dark: (72, 24, 112),   light: (160, 96, 200),  lightest: (224, 192, 240)),
        "gengar":     .init(darkest: (16, 0, 32),    dark: (72, 24, 112),   light: (160, 96, 200),  lightest: (224, 192, 240)),

        // #095 Onix — gray
        "onix":       .init(darkest: (24, 24, 24),   dark: (88, 88, 88),    light: (168, 168, 168), lightest: (224, 224, 224)),

        // #096 Drowzee line — yellow/tan
        "drowzee":    .init(darkest: (64, 48, 0),    dark: (168, 128, 16),  light: (240, 208, 80),  lightest: (255, 248, 192)),
        "hypno":      .init(darkest: (64, 48, 0),    dark: (168, 128, 16),  light: (240, 208, 80),  lightest: (255, 248, 192)),

        // #098 Krabby line — red/orange
        "krabby":     .init(darkest: (88, 8, 0),     dark: (200, 48, 16),   light: (240, 128, 64),  lightest: (255, 208, 160)),
        "kingler":    .init(darkest: (88, 8, 0),     dark: (200, 48, 16),   light: (240, 128, 64),  lightest: (255, 208, 160)),

        // #100 Voltorb line — red/white
        "voltorb":    .init(darkest: (80, 0, 0),     dark: (200, 32, 24),   light: (240, 104, 80),  lightest: (255, 200, 192)),
        "electrode":  .init(darkest: (80, 0, 0),     dark: (200, 32, 24),   light: (240, 104, 80),  lightest: (255, 200, 192)),

        // #102 Exeggcute line — pink/yellow/green
        "exeggcute":  .init(darkest: (96, 24, 24),   dark: (216, 80, 72),   light: (248, 168, 152), lightest: (255, 224, 216)),
        "exeggutor":  .init(darkest: (48, 56, 0),    dark: (128, 152, 16),  light: (208, 224, 56),  lightest: (248, 248, 168)),

        // #104 Cubone line — brown/cream
        "cubone":     .init(darkest: (56, 32, 0),    dark: (152, 104, 32),  light: (216, 176, 104), lightest: (248, 232, 192)),
        "marowak":    .init(darkest: (56, 32, 0),    dark: (152, 104, 32),  light: (216, 176, 104), lightest: (248, 232, 192)),

        // #106 Hitmon line — tan/brown
        "hitmonlee":  .init(darkest: (56, 32, 0),    dark: (152, 104, 32),  light: (224, 184, 104), lightest: (255, 240, 192)),
        "hitmonchan": .init(darkest: (56, 32, 0),    dark: (152, 104, 32),  light: (224, 184, 104), lightest: (255, 240, 192)),

        // #108 Lickitung — pink
        "lickitung":  .init(darkest: (96, 8, 48),    dark: (216, 72, 128),  light: (248, 168, 200), lightest: (255, 224, 240)),

        // #109 Koffing line — purple
        "koffing":    .init(darkest: (40, 0, 64),    dark: (112, 40, 160),  light: (192, 120, 224), lightest: (232, 200, 248)),
        "weezing":    .init(darkest: (40, 0, 64),    dark: (112, 40, 160),  light: (192, 120, 224), lightest: (232, 200, 248)),

        // #111 Rhyhorn line — gray/brown
        "rhyhorn":    .init(darkest: (40, 24, 16),   dark: (112, 88, 64),   light: (184, 160, 128), lightest: (232, 224, 200)),
        "rhydon":     .init(darkest: (40, 24, 16),   dark: (112, 88, 64),   light: (184, 160, 128), lightest: (232, 224, 200)),

        // #113 Chansey — pink/white
        "chansey":    .init(darkest: (96, 8, 48),    dark: (216, 80, 136),  light: (248, 176, 208), lightest: (255, 232, 240)),

        // #114 Tangela — blue/green
        "tangela":    .init(darkest: (0, 24, 64),    dark: (24, 80, 160),   light: (80, 152, 224),  lightest: (184, 216, 255)),

        // #115 Kangaskhan — beige/brown
        "kangaskhan": .init(darkest: (56, 32, 0),    dark: (152, 112, 40),  light: (216, 184, 104), lightest: (248, 240, 192)),

        // #116 Horsea line — blue
        "horsea":     .init(darkest: (0, 24, 80),    dark: (24, 80, 176),   light: (80, 152, 224),  lightest: (184, 216, 255)),
        "seadra":     .init(darkest: (0, 24, 80),    dark: (24, 80, 176),   light: (80, 152, 224),  lightest: (184, 216, 255)),

        // #118 Goldeen line — orange/white
        "goldeen":    .init(darkest: (88, 24, 0),    dark: (208, 80, 8),    light: (248, 168, 64),  lightest: (255, 232, 168)),
        "seaking":    .init(darkest: (88, 24, 0),    dark: (208, 80, 8),    light: (248, 168, 64),  lightest: (255, 232, 168)),

        // #120 Staryu line — brown/purple
        "staryu":     .init(darkest: (48, 16, 0),    dark: (136, 72, 24),   light: (208, 152, 80),  lightest: (248, 224, 168)),
        "starmie":    .init(darkest: (32, 0, 64),    dark: (104, 40, 152),  light: (184, 120, 216), lightest: (232, 200, 248)),

        // #122 Mr. Mime — white/pink
        "mr_mime":    .init(darkest: (80, 0, 40),    dark: (192, 64, 120),  light: (240, 160, 192), lightest: (255, 224, 240)),

        // #123 Scyther — green
        "scyther":    .init(darkest: (0, 48, 8),     dark: (16, 128, 32),   light: (80, 192, 64),   lightest: (176, 232, 152)),

        // #124 Jynx — purple/red
        "jynx":       .init(darkest: (40, 0, 48),    dark: (120, 24, 128),  light: (208, 96, 200),  lightest: (248, 192, 248)),

        // #125 Electabuzz — yellow
        "electabuzz": .init(darkest: (72, 56, 0),    dark: (184, 152, 0),   light: (248, 224, 32),  lightest: (255, 248, 144)),

        // #126 Magmar — red/orange
        "magmar":     .init(darkest: (88, 8, 0),     dark: (208, 48, 8),    light: (248, 128, 48),  lightest: (255, 208, 128)),

        // #127 Pinsir — brown
        "pinsir":     .init(darkest: (48, 24, 0),    dark: (128, 80, 16),   light: (200, 160, 72),  lightest: (240, 224, 168)),

        // #128 Tauros — brown/tan
        "tauros":     .init(darkest: (48, 24, 0),    dark: (136, 88, 24),   light: (208, 168, 88),  lightest: (248, 232, 184)),

        // #129 Magikarp — red/orange
        "magikarp":   .init(darkest: (88, 8, 0),     dark: (200, 48, 16),   light: (240, 128, 64),  lightest: (255, 208, 160)),

        // #130 Gyarados — blue/teal
        "gyarados":   .init(darkest: (0, 24, 72),    dark: (16, 80, 160),   light: (56, 152, 216),  lightest: (160, 216, 248)),

        // #131 Lapras — blue/gray
        "lapras":     .init(darkest: (0, 32, 72),    dark: (32, 96, 168),   light: (96, 168, 224),  lightest: (192, 224, 248)),

        // #132 Ditto — purple
        "ditto":      .init(darkest: (40, 0, 64),    dark: (120, 48, 160),  light: (200, 128, 224), lightest: (240, 208, 248)),

        // #133 Eevee — brown/cream
        "eevee":      .init(darkest: (56, 32, 0),    dark: (152, 104, 32),  light: (216, 176, 96),  lightest: (248, 232, 184)),

        // #134 Vaporeon — blue/cyan
        "vaporeon":   .init(darkest: (0, 32, 80),    dark: (24, 104, 192),  light: (80, 184, 240),  lightest: (192, 232, 255)),

        // #135 Jolteon — yellow
        "jolteon":    .init(darkest: (64, 56, 0),    dark: (168, 152, 8),   light: (240, 224, 40),  lightest: (255, 248, 168)),

        // #136 Flareon — orange/red
        "flareon":    .init(darkest: (88, 16, 0),    dark: (200, 64, 8),    light: (240, 144, 48),  lightest: (255, 216, 128)),

        // #137 Porygon — pink/white
        "porygon":    .init(darkest: (72, 8, 32),    dark: (184, 56, 96),   light: (240, 144, 168), lightest: (255, 216, 232)),

        // #138 Omanyte line — blue/cream
        "omanyte":    .init(darkest: (0, 24, 72),    dark: (32, 88, 168),   light: (96, 160, 224),  lightest: (192, 224, 255)),
        "omastar":    .init(darkest: (0, 24, 72),    dark: (32, 88, 168),   light: (96, 160, 224),  lightest: (192, 224, 255)),

        // #140 Kabuto line — gray/brown
        "kabuto":     .init(darkest: (32, 24, 8),    dark: (96, 80, 40),    light: (168, 152, 104), lightest: (224, 216, 176)),
        "kabutops":   .init(darkest: (32, 24, 8),    dark: (96, 80, 40),    light: (168, 152, 104), lightest: (224, 216, 176)),

        // #142 Aerodactyl — purple/gray
        "aerodactyl": .init(darkest: (32, 8, 40),    dark: (104, 64, 120),  light: (184, 152, 200), lightest: (232, 216, 240)),

        // #143 Snorlax — blue/green
        "snorlax":    .init(darkest: (0, 32, 32),    dark: (32, 104, 96),   light: (96, 176, 160),  lightest: (184, 224, 216)),

        // #144 Articuno — blue/white
        "articuno":   .init(darkest: (0, 24, 80),    dark: (24, 88, 192),   light: (88, 168, 240),  lightest: (200, 232, 255)),

        // #145 Zapdos — yellow
        "zapdos":     .init(darkest: (72, 56, 0),    dark: (184, 152, 0),   light: (248, 224, 32),  lightest: (255, 248, 144)),

        // #146 Moltres — orange/red/yellow
        "moltres":    .init(darkest: (88, 16, 0),    dark: (208, 64, 8),    light: (248, 168, 32),  lightest: (255, 232, 128)),

        // #147 Dratini line — blue/purple
        "dratini":    .init(darkest: (0, 24, 80),    dark: (48, 96, 184),   light: (128, 168, 232), lightest: (208, 224, 255)),
        "dragonair":  .init(darkest: (0, 24, 80),    dark: (48, 96, 184),   light: (128, 168, 232), lightest: (208, 224, 255)),

        // #149 Dragonite — orange/yellow
        "dragonite":  .init(darkest: (72, 40, 0),    dark: (192, 112, 16),  light: (248, 192, 72),  lightest: (255, 240, 176)),

        // #150 Mewtwo — purple/white
        "mewtwo":     .init(darkest: (40, 8, 48),    dark: (120, 64, 152),  light: (200, 160, 224), lightest: (240, 224, 248)),

        // #151 Mew — pink
        "mew":        .init(darkest: (96, 8, 48),    dark: (216, 72, 144),  light: (248, 168, 208), lightest: (255, 224, 240)),
    ]
    // swiftlint:enable line_length
}
