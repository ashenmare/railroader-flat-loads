// MoW Loads on Flats (1.1.1): ties, rails, wooden bridge timbers and steel bridge beams may ride on
// the game's flatcars (FM and the FB bulkhead), the MoW yards load and unload them, rails, timbers and beams draw as
// themselves on a flat, four flats and the ACF 2-Bay Covered Hopper the game ships at basePrice 0 go on sale, and the two stock steel flats' load
// capacity is raised to their class rating.
//
// Why it takes more than one edit (0.6.3, build 26740326):
// - The Rails, Bridge Timbers and Bridge Beams loads allow only "GB"; Ties allow "GB,FM" (0.6.3 moved ties from the
//   gondola-only GS to GB gondolas and flatcars). Anything that sets no car filter of its own inherits its load's:
//   the interchanges' "to Atlantic Locomotive Works" loaders and, since 0.6.3, Scott Tie Plant's seller and loader.
//   So adding FM and FB to the four loads is all that ties, rails and bridge parts need at the interchanges and at
//   the plant (the plant's seller now lets an F50 buy ties; its loader also orders F50s as empties).
// - The two MoW yards (Bryson, Whittier) author their own "FL*,GB*,XM*,HM*,HT*,GS*" on the loader and unloader, and
//   an authored filter wins over the load's, so FM and FB have to be added there too. Their other loads keep their
//   own per-load check: flats are still not offered ballast, concrete or explosives.
// - Ties already draw as ties on a flat (the ties load model has no car filter). 0.2.2 also gives that model 8 steps
//   instead of 4 (see tieSteps below). The rails, bridge timbers and steel
//   beams models allow "G*", so on a flat they fell back to crates; adding FM*,FB* there picks the real model. The
//   timbers model also has a minimum size of 10 m long, and the F50 (9.2 m) and 35ft wooden flat (9.0 m) are shorter,
//   so a model that fits is only found with its minimum length lowered to 9.0 (the game compares each axis against the
//   car's load space, LoadModelVolumeController.FitsVolume) The minimum width is
//   lowered from 2.5 to 2.3 as well (1.1.0), so the 67ft mill gondola (2.358 m wide) draws timbers instead of crates; the
//   game squeezes the model to its width on its own (about 0.853), and no other car changes its model. Load models are drawn on each machine, so in
//   multiplayer everyone needs this pack or these look like crates to them.
//
// Filters are added to, never replaced: the car types we need are appended to whatever list is there (the game's own
// "GB,FM", another mod's additions), and left out if the list already covers them (same name, or a prefix such as "F*").
// An empty filter allows every car, so it is left alone.
//
// Concrete ties (1.1.1): Realistic Rail's load ashenmare/concrete-tie allows "GB,FM", so the F50 (FB) could not carry it. When that definition exists
// (Realistic Rail is installed and ordered before this pack: Info.json "load.after") FB is added the same way; otherwise nothing happens and nothing
// is logged. Nothing else needs a change: the Scott Concrete Ties loader and seller and every interchange sale author no filter and inherit the load's,
// the MoW yards do not handle the load, and Realistic Rail draws the load itself on any car type starting with F or G.
//
// Named types, never F*: F* would admit the 40ft Skeleton Flatcar (FL), whose one slot takes only logs, so a skeleton
// waybilled for ties would wait forever, and the FP pulpwood rack.
//
// Capacity (1.0.0): the Class F30 Flatcar (rr/fm-flatcar01) and the Steel 40ft Flatcar (rr/fm-flatcar02) ship with a slot
// maximumCapacity of 50,000 lb (25 T), less than their own empty weight (56,900 and 52,380 lb) and less than the 35ft
// wooden flat's 80,000. The F30 is the PRR F30A, a 70 ton car (140,000 lb); the Steel 40ft is the PRR class FM, a 50 ton
// car (100,000 lb). A car loads to min(maximumCapacity, density x volume) (LoadSlotExtensions.CalculateMaximumCapacity),
// and neither slot has a volume of its own, so the volume is the car's LoadModelVolume box, which these edits leave alone.
// Only the first slot's maximumCapacity is written, and only when the game still has exactly 50,000 and the car has one slot.
// The other two flats (80,000 and 100,000) are not touched.
//
// Prices: the game offers a car for sale only when it is visible in the placer AND basePrice > 0 (and not a tender).
// These five ship at 0 (the covered hopper, 1.1.0, is the car Concrete rides in: its load allows HMR,XM, and the MoW yards' HM* already covers HMR, so no filter changes). Priced at ~$19 per ton of slot capacity, the rate the game's authored prices for its gondolas and
// the pulpwood rack sit at (freight car prices are authored data, not computed: only locomotives are priced by code). Their repair speed doesn't change (the repair cost curve is flat below $1,000). The G-50-9 gondola
// (rr/gs-gondola06) also ships at 0 and stays unbuyable, as in vanilla (0.1.1).
//
// The minimum size, the capacities and the prices change only from the exact vanilla value; anything else is logged and left alone, so
// a game update or another mod's edit is never overwritten. Definitions are changed with context.modify, the public
// way (0.6.3 made getDefinition internal). modify throws for a definition that doesn't exist, which Info.json prevents:
// it requires rr/loads, rr/loads-models01 and the four flatcar packs (a Data.rl only sees definitions from packs ordered
// before it, and the car packs depend on nothing but rr/game). The cost: if an update renames or drops one of those
// packs, the game turns this whole pack off (its "not in the game" branch can't catch that case).

import log

let tag = "[flat-loads]"

let loadTypes = ["FM", "FB"]
let loadIds = ["rr/ties", "rr/rails", "rr/bridge-parts-wood", "rr/bridge-parts-steel"]

let modelTypes = ["FM*", "FB*"]
let modelIds = ["rr/loadmodel-rails", "rr/loadmodel-bridge-timbers01", "rr/loadmodel-steelbeams01"]

// the timbers model's minimum size (x, y, z in metres), vanilla and wanted: z 10 to 9 (F50, 35ft flat), x 2.5 to 2.3 (the 67ft mill gondola, 2.358 wide)
let timbersModel = "rr/loadmodel-bridge-timbers01"
let timbersMinFrom = [2.5, 1.2, 10.0]
let timbersMinTo = [2.3, 1.2, 9.0]

let yardTypes = ["FM*", "FB*"]

// Realistic Rail's Concrete Ties load (its Definitions.json): "GB,FM" there; FB is added when it exists
let concreteTieId = "ashenmare/concrete-tie"
let concreteTieTypes = ["FB"]

// The ties load model, rr/loadmodel-ties (a StaticLoadModel in rr/loads-models01). The game shows the first n of its instances,
// n = floor(percent full x instance count) (at least 1 once anything is loaded), and instance i draws models[i % models.count].
// Vanilla has 4 instances, all at the origin, of 4 stacked layers (ties-load-1 to -4) that are cumulative: a car with n of
// them shows layers 1 to n together, so the load grows in 4 coarse steps (36.5 of 50 T showed 2).
// 0.2.2 makes tieSteps instances. Step k is one of the same four prefabs, squashed in height (never stretched) so its
// top sits at k/tieSteps of the full stack, drawn over the steps before it. Each step takes the first layer whose top
// reaches it without squashing below tieMinSquash. Earlier steps are a hair smaller in width and length (tieShrink per step,
// the last one is exactly vanilla's size) so a step's sides never share a face with the one under it.
// tieTops: the top of each prefab in metres, read from the LOD0 mesh bounds of the four prefabs in the loads-models01
// bundle (notes/tie-load-steps in the decompile folder). There is one model, so it is changed in place: the game picks a
// load model at random among all that match (LoadModelVolumeController.TryGetLoadModelDefinition), a second definition
// would win on only some cars.
let tiesModel = "rr/loadmodel-ties"
let tieLayers = ["./ties-load-1", "./ties-load-2", "./ties-load-3", "./ties-load-4"]
let tieTops = [0.1886, 0.5481, 1.0897, 1.4499]
let tieSteps = 8
let tieMinSquash = 0.6
let tieShrink = 0.0015

let prices = {
    "rr/fb-flatcar04": 950,   // Class F50 Bulkhead Flatcar, 100,000 lb: 50 T
    "rr/fm-flatcar03": 750,   // 35ft Wooden Flatcar, 80,000 lb: 40 T
    "rr/fm-flatcar01": 1330,  // Class F30 Flatcar, 140,000 lb: 70 T (19 x 70)
    "rr/fm-flatcar02": 950,   // Steel 40ft Flatcar, 100,000 lb: 50 T (19 x 50)
    "rr/hmr-hopper03": 1450   // ACF 2-Bay Covered Hopper (HMR), 154,000 lb: 77 T (19 x 77 = 1,463, to the nearest 50 like the 35ft flat's 760 -> 750)
}

// slot capacity, pounds: the game's value and ours
let capacityFrom = 50000.0
let capacities = {
    "rr/fm-flatcar01": 140000.0,   // Class F30 Flatcar: PRR F30A, 70 T
    "rr/fm-flatcar02": 100000.0    // Steel 40ft Flatcar: PRR class FM, 50 T
}

func filterOf(d) {
    if !d.has("carTypeFilter") { return "" }
    var f = d["carTypeFilter"]
    if f == null { return "" }
    return f
}

// Does one entry of a filter (the game: "NAME" exact, or "PREFIX*") already admit the wanted entry?
func entryCovers(entry, wanted) {
    if entry.toLowerCase() == wanted.toLowerCase() { return true }
    if entry.endsWith("*") {
        var prefix = entry.substring(0, entry.count - 1)
        if wanted.startsWith(prefix) { return true }
    }
    return false
}

func isCovered(filter, wanted) {
    for entry in filter.split(",") {
        if entryCovers(entry, wanted) { return true }
    }
    return false
}

// filter with each wanted entry appended unless already covered; the same string back when nothing is missing
func withTypes(filter, wanted) {
    var result = filter
    for w in wanted {
        if !isCovered(result, w) { result = "\(result),\(w)" }
    }
    return result
}

func addTypes(context, id, wanted, why) {
    context.modify(id, (obj) => {
        var d = obj["definition"]
        var f = filterOf(d)
        if f.trim().isEmpty {
            return
        }
        var n = withTypes(f, wanted)
        if n == f {
            return
        }
        d["carTypeFilter"] = n
    })
}

// Is there a definition with this id yet (a pack ordered before this one)? DefineContext._getDefinition answers null for an unknown id without a log line;
// modify would throw, and Relay logs a warning for a throw its script catches. If a game update renames it, the answer is "no" and nothing is changed.
func hasDefinition(context, id) {
    var found = false
    try {
        found = context._getDefinition(id) != null
    } catch err {
        found = false
    }
    return found
}

func addTypesIfPresent(context, id, wanted) {
    if !hasDefinition(context, id) { return }
    context.modify(id, (obj) => {
        var d = obj["definition"]
        var f = filterOf(d)
        if f.trim().isEmpty {
            return
        }
        d["carTypeFilter"] = withTypes(f, wanted)
    })
}

func setPrice(context, id, price) {
    context.modify(id, (obj) => {
        var d = obj["definition"]
        var p = d.has("basePrice") ? d["basePrice"] : 0
        if p > 0 {
            log.warning("\(tag) \(id) basePrice is \(p), not the expected 0; left alone")
            return
        }
        d["basePrice"] = price
        if d.has("visibleInPlacer") {
            if !d["visibleInPlacer"] { log.warning("\(tag) \(id) is not visible in the placer, so it still won't be offered for sale") }
        }
    })
}

// Raises the first load slot's maximumCapacity from the game's 50,000 to `to`. Returns what happened, for the one log line.
func setCapacity(context, id, to) {
    var result = "left alone"
    context.modify(id, (obj) => {
        var d = obj["definition"]
        var slots = d.has("loadSlots") ? d["loadSlots"] : null
        if slots == null || slots.count != 1 {
            log.warning("\(tag) \(id) does not have exactly one load slot; capacity left alone")
            return
        }
        var slot = slots[0]
        var cap = slot.has("maximumCapacity") ? slot["maximumCapacity"] : 0.0
        if cap == to {
            result = "already \(to)"
            return
        }
        if cap != capacityFrom {
            log.warning("\(tag) \(id) capacity is \(cap), not the expected \(capacityFrom); left alone")
            return
        }
        slot["maximumCapacity"] = to
        result = "set to \(to)"
    })
    return result
}

func sameSize(a, b) {
    if a == null { return false }
    if a.count != b.count { return false }
    var i = 0
    while i < b.count {
        if a[i] != b[i] { return false }
        i = i + 1
    }
    return true
}

func setTimbersMinimum(context) {
    var id = timbersModel
    context.modify(id, (obj) => {
        var d = obj["definition"]
        var m = d.has("minimumSize") ? d["minimumSize"] : null
        if sameSize(m, timbersMinTo) {
            return
        }
        if !sameSize(m, timbersMinFrom) {
            log.warning("\(tag) \(id) minimum size is \(m), not the expected \(timbersMinFrom); left alone")
            return
        }
        d["minimumSize"] = timbersMinTo
    })
}

func sameStrings(a, b) {
    if a == null { return false }
    if a.count != b.count { return false }
    var i = 0
    while i < b.count {
        if a[i] != b[i] { return false }
        i = i + 1
    }
    return true
}

// index of the first layer whose top reaches height t without squashing it below tieMinSquash; -1 when none does
func tieLayerFor(t) {
    var i = 0
    while i < tieTops.count {
        if tieTops[i] >= t - 0.0001 && t / tieTops[i] >= tieMinSquash { return i }
        i = i + 1
    }
    return -1
}

// the models list and the instance list of the stepped model, or null when a step has no layer
func tieSteppedModel() {
    var models = []
    var instances = []
    var full = tieTops[tieTops.count - 1]
    var k = 1
    while k <= tieSteps {
        var t = full * k / tieSteps
        var layer = tieLayerFor(t)
        if layer < 0 { return null }
        var grow = 1.0 - tieShrink * (tieSteps - k)
        models.add(tieLayers[layer])
        instances.add({
            "position": [0.0, 0.0, 0.0],
            "rotation": [0.0, 0.0, 0.0, 1.0],
            "scale": [grow, t / tieTops[layer], grow]
        })
        k = k + 1
    }
    return { "models": models, "instances": instances }
}

func setTieSteps(context) {
    var id = tiesModel
    var stepped = tieSteppedModel()
    if stepped == null {
        log.warning("\(tag) no tie layer reaches every step; \(id) left alone")
        return
    }
    context.modify(id, (obj) => {
        var d = obj["definition"]
        var models = d.has("models") ? d["models"] : null
        var instances = d.has("instances") ? d["instances"] : null
        if sameStrings(models, stepped["models"]) && instances != null && instances.count == tieSteps {
            return
        }
        if !sameStrings(models, tieLayers) || instances == null || instances.count != tieLayers.count {
            log.warning("\(tag) \(id) is not the expected 4-layer model; left alone")
            return
        }
        d["models"] = stepped["models"]
        d["instances"] = stepped["instances"]
    })
}

func modifyDefinitions(context) {
    for id in loadIds {
        addTypes(context, id, loadTypes, "flats may carry it")
    }
    for id in modelIds {
        addTypes(context, id, modelTypes, "it draws as itself on flats")
    }
    addTypesIfPresent(context, concreteTieId, concreteTieTypes)
    setTimbersMinimum(context)
    setTieSteps(context)
    // the one Info line modifyDefinitions writes (a left-alone value also warns, above)
    var said = []
    for id in capacities {
        said.add(id + " " + setCapacity(context, id, capacities[id]))
    }
    log.info("\(tag) capacity (lb): \(said.join(", "))")
    for id in prices {
        setPrice(context, id, prices[id])
    }
}

// A MoW yard: a StorageLoader or StorageUnloader that handles ties, rails, bridge timbers or bridge beams. Found by
// rule, not by name, so it keeps working after map edits; today that is bryson-mow and ewh-mow, loader and unloader
// each (the same four, whichever of the loads is named).
func carriesFlatLoads(c) {
    if !c.has("loads") { return false }
    for l in c["loads"] {
        if !l.has("loadId") { continue }
        for id in loadIds {
            if l["loadId"] == id { return true }
        }
    }
    return false
}

func isYard(c) {
    if !c.has("kind") { return false }
    if c["kind"] != "StorageLoader" && c["kind"] != "StorageUnloader" { return false }
    return carriesFlatLoads(c)
}

func modifyMap(map) {
    map.modify((data) => {
        if !data.has("ops") {
            log.warning("\(tag) this map has no ops; no yard changed")
            return
        }
        if !data["ops"].has("areas") {
            log.warning("\(tag) this map has no ops areas; no yard changed")
            return
        }
        var yards = []
        var areas = data["ops"]["areas"]
        for aid in areas {
            if !areas[aid].has("industries") { continue }
            var industries = areas[aid]["industries"]
            for iid in industries {
                if !industries[iid].has("components") { continue }
                var comps = industries[iid]["components"]
                for cid in comps {
                    var c = comps[cid]
                    if !isYard(c) { continue }
                    var f = filterOf(c)
                    if f.trim().isEmpty {
                        // no authored filter: the yard inherits its loads', which this pack widens
                        continue
                    }
                    var n = withTypes(f, yardTypes)
                    if n == f { continue }
                    // write through the full path (the docs' form) so it lands in the map either way
                    data["ops"]["areas"][aid]["industries"][iid]["components"][cid]["carTypeFilter"] = n
                    yards.add(iid + "." + cid)
                }
            }
        }
        // The one line this script writes at startup (HOUSE 1.9): the count and, for a bug report, the yard component ids (industry.component,
        // the game's own component ids), since a Data.rl can't write to the debug log.
        log.info("\(tag) map: FM and FB flats at \(yards.count) MoW yard loaders and unloaders (\(yards.join(", ")))")
    })
}
