# MoW Loads on Flats

**Nexus Mods** https://www.nexusmods.com/railroader/mods/2382

This is the source of MoW Loads on Flats 1.1.1. The ready-made zip is on the Nexus page.

Ties, rails, wooden bridge timbers and steel bridge beams may ride on flatcars, the flats you'd want for them go on
sale, the two steel flats carry what they were built for, and the ACF covered hopper can be bought. A data-only mod, no DLL.

## What it changes
In the base game, your own rails, bridge timbers and bridge beams ride only in GB gondolas (ties: GB gondolas and FM
flats), and none of the four flats below can be bought at all.
- Ties, rails, wooden bridge timbers and steel bridge beams may ride on the FM flats and the F50 bulkhead flat: bought
  at the Sylva or East Whittier interchange, and loaded and unloaded at the Bryson and Whittier MoW yards. The yards still won't put
  ballast, concrete or explosives on a flat. A work train at a bridge job draws timbers and beams from any of your
  coupled cars, flat or not. Bridge sections and bridge seats are not changed.
- Scott Tie Plant sells ties to an F50 too (FM flats could already buy ties there). Its own shipments can now also
  arrive on F50s.
- With Realistic Rail installed, Concrete Ties may ride on the F50 too (the load listed GB and FM only).
- Rails, timbers and beams draw as themselves on a flat instead of generic crates. The timbers model needs a
  load space 10 m long and the F50 (9.2 m) and the 35ft wooden flat (9.0 m) are shorter, so the mod lowers that one
  minimum to 9 m. It also lowers its minimum width from 2.5 m to 2.3 m so the 67ft mill gondola (2.358 m wide) draws timbers
  as timbers instead of crates; the game squeezes them to fit, about 15 percent narrower there. No other car changes its model.
- A tie load fills in eight steps instead of four, on every car that carries ties, so a half-full car no longer looks nearly empty.
- The Class F30 Flatcar carries 70 T instead of 25 T (the PRR F30A was a 70 ton car) and the Steel 40ft Flatcar 50 T
  instead of 25 T (the PRR class FM's 50 ton rating). The game had both below their own empty weight. The 35ft Wooden
  Flatcar (40 T) and the F50 Bulkhead (50 T) are unchanged. The F30 figure is from a modeler's page and the
  manufacturer's model text; no railroad diagram was read for either. The Steel 40ft's 100,000 lb is also what the
  game gives every other 50 ton car.
  Loads still fill to the smaller of the weight limit and what the car's load box holds, so ties on the F30 come to
  66.5 T and light loads are limited by the box as before.
- Four flats the game ships at $0, which keeps them off the buy list, go on sale at about $19 per ton, the rate the
  game's own prices for gondolas sit at:
    Class F50 Bulkhead Flatcar  50 T  $950
    35ft Wooden Flatcar         40 T  $750
    Class F30 Flatcar           70 T  $1,330
    Steel 40ft Flatcar          50 T  $950
  The Used Equipment lot (Used Equipment mod) lists these flats too, as anything priced above $0 is.
  The F30's price puts its repair speed about 0.7 percent slower (the game slows repairs above $1,000; from the
  game's default curve).
- The ACF 2-Bay Covered Hopper (HMR, 77 T) goes on sale at $1,450, the same rate (19 x 77 = 1,463, rounded to the
  nearest 50). It is the car the base game's Concrete rides in, along with boxcars, and the game ships it at $0.
  Nothing else about concrete changes: the Bryson and Whittier MoW yards already take HM* cars, which covers HMR, and
  the concrete load allows HMR and XM, so covered hoppers already work there once you own one (from the game's data
  and CarTypeFilter code; not yet seen in game).

WHICH FLAT (ties and rails)
The F30 is the best tie car in the game per foot: 66.5 T in 50 ft (1.32 T/ft), limited by its load box, not its 70 T
weight rating. The F50 bulkhead and the Steel 40ft carry 50 T in 41 ft (1.22 T/ft, against 1.20 for the 40ft wooden
gondola), and the 35ft wooden flat 40 T. For rails the F30 takes 70 T like the 48ft gondola, which is still the best
per foot (1.44 against 1.39).

WHICH FLAT (bridge timbers and beams)
A car fills to its weight limit or its volume, whichever comes first. Timbers weigh 47.2 lb per cubic foot, beams 60.
  Car                 Timbers            Beams
  F30 Flat            58.3 T (1.16 T/ft) 70.0 T (1.39 T/ft)
  F50 Bulkhead        49.2 T (1.20 T/ft) 50.0 T (1.22 T/ft)
  Steel 40ft Flat     50.0 T (1.22 T/ft) 50.0 T (1.22 T/ft)
  35ft Wooden Flat    37.5 T (1.09 T/ft) 40.0 T (1.17 T/ft)
  40ft Wooden Gondola 50.0 T (1.20 T/ft) 50.0 T (1.20 T/ft)
The Steel 40ft is the best timber car per foot, and the F30 the best for beams per foot. The 67ft mill gondola still
takes the most beams in one car (73.9 T).

WHAT YOU SHOULD SEE (from the game's code, to be confirmed in game)
Ties should draw as ties on a flat, as they already do on FM flats at Scott. On the F50 and the 35ft wooden flat
the tie stack should be squeezed lengthwise by about a quarter, and rails should be about 30 ft long, still reading
as ties and rails. Timbers and beams should be squeezed the same way (timbers about a quarter shorter on the F50 and
the 35ft flat, beams about a sixth to a fifth). The flats aren't expected to raise their stakes for any of these.
In vanilla the 67ft mill gondola draws timbers as crates (its load space is narrower than the model's minimum); this
mod lowers that minimum, so it draws them as timbers, squeezed about 15 percent narrower (from the game's code, to be confirmed in game).

## Ties in eight steps
The game draws a tie load as up to four stacked layers and shows as many as the car's fill allows, rounded down, so 36.5 of 50 T
showed two layers. This mod gives the ties model eight steps, one tie layer each, so the same car shows five. The new steps are
the game's own four tie layers, drawn a little shorter where a step falls between two of them (no layer is squashed below 60 percent
of its height or stretched). Each step shows when the car passes its eighth of the way full, and the last one shows only on a
completely full car. Cars still scale the model to their own load space as before. In multiplayer a player without the mod sees the four steps, the load itself is the same.

## Good to know
Car types are added to the game's own list, never replacing it, and skipped if already there. The load model size, the capacities and the
prices change only from the game's own value; if a game update or another mod already changed one, that change is
skipped and logged as a warning. If another mod changes the ties load model first, the eight steps are skipped with a warning. A normal start puts the "[flat-loads] capacity" line in Player.log twice, because the game runs the definition pass twice (once more after it reloads packs), and the yard summary line ("[flat-loads] map") once.
Concrete Ties are only changed when Realistic Rail is installed; without it the mod does nothing for them. Its loader and sales
need no edit (they follow the load's list), the F50 carries 50 T of them (the weight limit; its load box would hold 150 T), and
Realistic Rail draws them on any flat or gondola itself.
One exception: the mod requires the four flatcar packs, so it loads after them. If a game update renames or drops one of
them, the whole mod turns off, and Manage Mods says it couldn't be loaded.

## Install
1. Unzip so you have a FlatLoads folder in  Documents\Railroader\Mods\
   (Linux/Proton: the same folder inside the game's Proton prefix).
   Inside should be Info.json, Scripts\Data.rl, README.txt and LICENSE.txt.
2. Main menu > Mods > Manage Mods > tick MoW Loads on Flats > Apply.

## Multiplayer
Everyone should install it. The host runs the loading, but each player builds their car menus, draws the load models
and lists the cars for sale from their own copy of the game data. Without it, a player sees the old 25 T capacity on the F30 and Steel 40ft in their own windows; isn't offered "Buy" ties or
rails, timbers or beams at an interchange, the MoW yards, or Scott for an F50, for these flats; rails, timbers and
beams on a flat look like crates; and
the four flats don't show for sale.

## Removing it
Nothing it changes is kept in your save. Loaded flats keep their ties, rails, timbers or beams, and a work train
still draws from them. The F30 and Steel 40ft go back to 25 T: one loaded above that keeps its load, and unloading
part of it trims the rest to 25 T (from the game's code, not tested). The interchanges and yards stop loading and unloading flats, rails, timbers and beams on flats go back to crates (timbers in the 67ft mill gondola too), and the four
flats go back to $0: ones you own stay yours, but they trade in for $0.

## Using this source

The mod is the `FlatLoads` folder. It is a data pack with no DLL, so there is nothing to build. Copy the folder into
`Documents/Railroader/Mods` and tick it in Manage Mods.

## License

MIT, see LICENSE.

Made with AI assistance (Claude), every release reviewed and audited in game by a human.
