## warrior.l - a text-based melee simulator
## Copyright (C) 2017  Christopher Howard

## This program is free software: you can redistribute it and/or modify
## it under the terms of the GNU General Public License as published by
## the Free Software Foundation, either version 3 of the License, or
## (at your option) any later version.

## This program is distributed in the hope that it will be useful,
## but WITHOUT ANY WARRANTY; without even the implied warranty of
## MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
## GNU General Public License for more details.

## You should have received a copy of the GNU General Public License
## along with this program.  If not, see <http://www.gnu.org/licenses/>.

(de select-opponent ()
   (setq opponent 'maceman) )

(de select-weapons ()
   (setq Weapon1 'shortsword)
   (setq Weapon2 'crossbow) )

(de still-alive? () Alive)

(de opponent-alive? () Opponent-alive)

(de spawn-player ()
   (setq Alive T)
   (setq Damage-level 'none) )
   
(de spawn-opponent ()
   (setq Opponent-alive T)
   (setq Opponent-damage-level 'none) )

(de choose-attack ()
   (setq Attack NIL)
   (while (not Attack)
      (prinll "Choose an attack (by number):")
      (prinll "1. Shortsword swing.")
      (prinll "2. Shortsword stab.")
      (when 'crossbow-loaded
         (prinll "3. crossbow chest shot.")
         (prinll "4. crossbow head shot.") )
      (let (Choice (read-to-lst))
         (setq Attack
            (cadr (assoc (car Choice)
                    '(("1" shortsword-swing)
                      ("2" shortsword-stab)
                      ("3" crossbow-chest-shot)
                      ("4" crossbow-head-shot) ) ) ) ) ) ) )

(de player-initiative? () T)

(de opponent-attacks ()
   (prinl "opponent attacks!"))

(de increase-opponent-damage ()
   (cond
      ((= Opponent-damage-level 'none)
       (setq Opponent-damage-level 'light) )
      ((= Opponent-damage-level 'light)
       (setq Opponent-damage-level 'moderate) )
      ((= Opponent-damage-level 'moderate)
       (setq Opponent-damage-level 'heavy) )
      ((= Opponent-damage-level 'heavy)
       (prog
          (setq Opponent-damage-level 'dead)
          (setq Opponent-alive NIL) ) ) ) )

(de damage-opponent (Level)
   (cond
      ((= Level 'light)
       (increase-opponent-damage) )
      ((= Level 'moderate)
       (prog
          (increase-opponent-damage)
          (increase-opponent-damage) ) )
      ((= Level 'heavy)
       (prog
          (increase-opponent-damage)
          (increase-opponent-damage)
          (increase-opponent-damage) ) ) ) )

(def 'ATTACKS
   '((shortsword-swing
        (prinll "You swing your sword in a slicing attack.")
        (if (< AttackRand 50)
           (prog
              (prinll "You connect. You see your opponent cringe with pain.")
              (damage-opponent 'light) )
           (prog
              (prinll "Your slice misses by a few inches.") ) ) ) ) )

(de attack ()
   (view Attack)
   (let (AttackRand (rand 0 99))
      (run
         (cdr (assoc Attack ATTACKS)) ) ) )

(de desc-opponents-health ()
   (run
      (cdr
         (assoc Opponent-damage-level
            '((light (prinll "Your opponent is scratched up."))
              (moderate (prinll "Your opponent appears to be wounded."))
              (heavy (prinll "Your opponent is gravely injured.")) ) ) ) ) )

(de start-warrior ()
   (select-opponent)
   (select-weapons)
   (spawn-opponent)
   (spawn-player)
   (while (and (still-alive?) (opponent-alive?))
      (choose-attack)
      (if (player-initiative?)
         (prog
            (attack)
            (if (opponent-alive?)
               (opponent-attacks) NIL ) )
         (prog
            (opponent-attacks)
            (if (still-alive?)
               (attack) NIL ) ) )
      (desc-opponents-health) ) )
