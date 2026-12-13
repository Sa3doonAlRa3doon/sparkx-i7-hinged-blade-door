# Testing phase

## CAD checks completed

- The STL contains four watertight parts on the print plane.
- The assembly was checked at 56, 66, and 70 mm plate gaps and across the tested bracket-slot positions using the reference side plates and blade tabs.
- The M3 screw paths align. The quarter-turn key can insert, turn, and lift out when unlocked. The keeper blocks key withdrawal and door opening when locked in CAD.
- The door clears the modeled side plates and fixed brackets at sampled positions from 0° to 100°. The tests cover the modeled assembly. Clearances to the printer frame, bed, and wiring require a physical check.

## Cold fit

- [ ] Confirm the actual inside gap and that the plates are secure and parallel.
- [ ] Confirm the hinge is on the left when facing the printer. Open and close the door by hand and check toolhead access.
- [ ] Check that the key seats after a quarter turn. Gently pull the blade open and upward with the key engaged to confirm the keeper holds.
- [ ] Check that the blade closes square and its bottom edge is 1–2 mm above the nozzle tip.
- [ ] Inspect the full path near the bed, frame, wiring, and toolhead cover, with the moving assembly supported and the printer powered off.

## Supervised motion and ejection

- [ ] Keep the door closed and locked. After the cold fit checks pass, watch a slow, raised dry run on an empty bed.
- [ ] Check homing, travel across the intended sweep, and clearance past the chosen drop edge.
- [ ] Start with a small, cooled part that releases with light finger pressure. Watch the first eject and check the brackets, hinge, and key afterward.
- [ ] Record repeated supervised runs, including any lock movement, wobble, scraping, or incomplete ejection. Keep unattended ejection out of service during the testing phase.

## Report results

Include the plate gap, blade width, filament and print settings, which checks passed, and the first failure or interference. A clear close-up of the part can help diagnose fit. Add results to the [testing tracker](https://github.com/Sa3doonAlRa3doon/sparkx-i7-hinged-blade-door/issues/1).
