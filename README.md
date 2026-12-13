# SPARKX i7 Hinged Blade Door

**Status — Testing phase.** The door, screw paths, and lock have passed CAD checks. Cold fit, clearance on a physical printer, and supervised ejection tests are pending.

The print-ejection blade swings out for access to the printhead. Facing the printer, the hinge is on the left and a printed quarter-turn key locks the right side. The key stays inserted while the door is locked.

![Closed blade door with the key on the right, and open blade door on the left hinge](docs/assembly-preview.png)

- [Testing prerelease](https://github.com/Sa3doonAlRa3doon/sparkx-i7-hinged-blade-door/releases/tag/v0.1.0-testing)
- [Print-ready STL](hardware/i7_hinged_blade_door.stl)
- [Editable OpenSCAD model](hardware/i7_hinged_blade_door.scad)
- [Hardware testing checklist](TESTING.md)

## Fit and hardware

The door fits a **56–70 mm inside gap** between two parallel, installed 5 mm slotted side plates. Measure at the forward mounting holes. The setup reuses two `mount_screws.stl` plates and one of the 60, 80, or 100 mm blades from Ahmed Bebars’s Klipper Auto Eject project. The preview represents those parts with simple reference shapes. [Upstream blade and side-plate files](https://github.com/ahmedbebars/klipper-auto-eject/tree/main/hardware/stl)

Print the four pieces on the STL plate in PETG with 0.2 mm layers, four walls, and 40% infill. Enable supports for the fixed brackets and key. Clean the lock openings and the key’s catch surfaces after removing supports.

| Joint | Fasteners |
| --- | --- |
| Two fixed brackets to the installed side plates | Four M3×16 screws and four M3 nuts |
| Left hinge | One M3×16 socket-head screw and two M3 nuts |
| Existing blade to the swinging crossbar | Two M3×12 screws and two M3 nuts |
| Right lock | Printed key |

## Assembly

1. With the printer cold and powered off, bolt each fixed bracket to its side plate through the forward slot and adjacent free round hole. Use the bracket slots to adjust height.
2. Secure the left hinge screw through the crossbar and into the nut in the hinge bracket. Use the second nut underneath to hold the screw in place with enough clearance for the crossbar to swing freely.
3. Bolt the blade tab under the crossbar. Set the tab against the small stop on the underside, with the blade facing forward and its lower chamfer down. When the door is closed, the blade’s bottom edge should sit 1–2 mm above the nozzle tip.
4. Swing the door shut, insert the key on the right, and turn it 90° until it seats. To open, lift the key slightly, turn it back 90°, pull it out, then swing the blade toward you.

Complete the [cold fit checks](TESTING.md#cold-fit) before any powered test.
