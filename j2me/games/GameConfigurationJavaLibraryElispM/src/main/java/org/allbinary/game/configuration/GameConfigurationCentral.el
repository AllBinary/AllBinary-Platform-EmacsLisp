;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.configuration

(defclass GameConfigurationCentral (JObject)
  ((f_logUtil :initform nil)
   (f_SCALE :initform nil)
   (f_ORIENTATION :initform nil)
   (f_SENSOR_UPDATE_RATE :initform nil)
   (f_VIBRATION :initform nil)
   (f_CHALLENGE_LEVEL :initform nil)
   (f_COLLIDE_DAMAGE :initform nil)
   (f_DURABILITY_CHALLENGE_LEVEL :initform nil)
   (f_SPEED_CHALLENGE_LEVEL :initform nil)
   (f_ATTACK_CHALLENGE_LEVEL :initform nil)
   (f_CONTROL_LEVEL :initform nil)
   (f_PLAYER_INPUT_WAIT :initform nil)
   (f_SPEED :initform nil)
   (f_SOUND_VOLUME :initform nil)
   (f_MAX_GAME_OBJECTS :initform nil)
   (f_MAX_LAYERS :initform nil)
   (f_gameControlFidelity :initform 0)))

(defvar GameConfigurationCentral.jcell_SINGLETON :jnone)
(defun GameConfigurationCentral.jstatic_SINGLETON ()
  (when (eq GameConfigurationCentral.jcell_SINGLETON :jnone) (setq GameConfigurationCentral.jcell_SINGLETON nil) (setq GameConfigurationCentral.jcell_SINGLETON (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GameConfigurationCentral.jcell_SINGLETON)
(defun GameConfigurationCentral.jset_SINGLETON (value) (setq GameConfigurationCentral.jcell_SINGLETON value))
(gv-define-simple-setter GameConfigurationCentral.jstatic_SINGLETON GameConfigurationCentral.jset_SINGLETON)

    
(defun GameConfigurationCentral.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (GameConfigurationCentral.jstatic_SINGLETON) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GameConfigurationCentral.jstatic_SINGLETON) (GameConfigurationCentral.jnew_0))))
        (cl-return-from jreturn (GameConfigurationCentral.jstatic_SINGLETON)))))

    
(defun GameConfigurationCentral.jnew_0 ()
  (let ((this (make-instance 'GameConfigurationCentral)))
    (GameConfigurationCentral.jinit_0 this)
    this))

(defun GameConfigurationCentral.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_gameControlFidelity) 36)
  (let (l_smallIntegerSingletonFactory)
    (cl-block jreturn
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_SCALE) (GameConfiguration.jnew_4 "Scale" (jm_getAt_1 l_smallIntegerSingletonFactory 2) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (jm_getAt_1 l_smallIntegerSingletonFactory 3)))
        (setf (JR.lexicalField this 'f_ORIENTATION) (GameConfiguration.jnew_4 "Orientation" (jm_getAt_1 l_smallIntegerSingletonFactory 0) (jm_getAt_1 l_smallIntegerSingletonFactory 0) (jm_getAt_1 l_smallIntegerSingletonFactory 8)))
        (setf (JR.lexicalField this 'f_SENSOR_UPDATE_RATE) (GameConfiguration.jnew_4 "Sensor Update Rate" (jm_getAt_1 l_smallIntegerSingletonFactory 0) (jm_getAt_1 l_smallIntegerSingletonFactory 0) (jm_getAt_1 l_smallIntegerSingletonFactory 3)))
        (setf (JR.lexicalField this 'f_VIBRATION) (GameConfiguration.jnew_4 "Vibration" (jm_getAt_1 l_smallIntegerSingletonFactory 0) (jm_getAt_1 l_smallIntegerSingletonFactory 0) (jm_getAt_1 l_smallIntegerSingletonFactory 3)))
        (setf (JR.lexicalField this 'f_CHALLENGE_LEVEL) (GameConfiguration.jnew_4 "Global Challenge Level" (jm_getAt_1 l_smallIntegerSingletonFactory 3) (jm_getAt_1 l_smallIntegerSingletonFactory 1) (jm_getAt_1 l_smallIntegerSingletonFactory 10)))
        (setf (JR.lexicalField this 'f_COLLIDE_DAMAGE) (GameConfiguration.jnew_4 "Collide Damage Challenge Level" (jm_getAt_1 l_smallIntegerSingletonFactory 3) (jm_getAt_1 l_smallIntegerSingletonFactory 1) (jm_getAt_1 l_smallIntegerSingletonFactory 10)))
        (setf (JR.lexicalField this 'f_DURABILITY_CHALLENGE_LEVEL) (GameConfiguration.jnew_4 "Enemy Durability Challenge Level" (jm_getAt_1 l_smallIntegerSingletonFactory 3) (jm_getAt_1 l_smallIntegerSingletonFactory 1) (jm_getAt_1 l_smallIntegerSingletonFactory 10)))
        (setf (JR.lexicalField this 'f_SPEED_CHALLENGE_LEVEL) (GameConfiguration.jnew_4 "Enemy Speed Challenge Level" (jm_getAt_1 l_smallIntegerSingletonFactory 3) (jm_getAt_1 l_smallIntegerSingletonFactory 1) (jm_getAt_1 l_smallIntegerSingletonFactory 10)))
        (setf (JR.lexicalField this 'f_ATTACK_CHALLENGE_LEVEL) (GameConfiguration.jnew_4 "Enemy Attack Challenge Level" (jm_getAt_1 l_smallIntegerSingletonFactory 3) (jm_getAt_1 l_smallIntegerSingletonFactory 1) (jm_getAt_1 l_smallIntegerSingletonFactory 10)))
        (setf (JR.lexicalField this 'f_CONTROL_LEVEL) (GameConfiguration.jnew_4 "Control Fidelity" (jm_getAt_1 l_smallIntegerSingletonFactory 5) (jm_getAt_1 l_smallIntegerSingletonFactory 1) (jm_getAt_1 l_smallIntegerSingletonFactory 10)))
        (setf (JR.lexicalField this 'f_PLAYER_INPUT_WAIT) (GameConfiguration.jnew_4 "Input Wait" (jm_getAt_1 l_smallIntegerSingletonFactory 5) (jm_getAt_1 l_smallIntegerSingletonFactory 1) (jm_getAt_1 l_smallIntegerSingletonFactory 10)))
        (setf (JR.lexicalField this 'f_SPEED) (GameConfiguration.jnew_4 "Game Speed (Device Specific)" (jm_getAt_1 l_smallIntegerSingletonFactory 5) (jm_getAt_1 l_smallIntegerSingletonFactory 1) (jm_getAt_1 l_smallIntegerSingletonFactory 10)))
        (setf (JR.lexicalField this 'f_SOUND_VOLUME) (GameConfiguration.jnew_4 "Sound Volume" (jm_getAt_1 l_smallIntegerSingletonFactory 6) (jm_getAt_1 l_smallIntegerSingletonFactory 0) (jm_getAt_1 l_smallIntegerSingletonFactory 10)))
        (setf (JR.lexicalField this 'f_MAX_GAME_OBJECTS) (GameConfiguration.jnew_4 "Max Game Objects" (jm_getAt_1 l_smallIntegerSingletonFactory 20) (jm_getAt_1 l_smallIntegerSingletonFactory 1) (jm_getAt_1 l_smallIntegerSingletonFactory 50)))
        (setf (JR.lexicalField this 'f_MAX_LAYERS) (GameConfiguration.jnew_4 "Max Layers" (jm_getAt_1 l_smallIntegerSingletonFactory 20) (jm_getAt_1 l_smallIntegerSingletonFactory 1) (jm_getAt_1 l_smallIntegerSingletonFactory 50)))))
  this)

    
(unless (fboundp 'jm_load_1) (cl-defgeneric jm_load_1 (this p1)))
(cl-defmethod jm_load_1 ((this GameConfigurationCentral) l_abeClientInformation)
  (let (l_commonStrings l_smallIntegerSingletonFactory l_keyValuePersistance l_list l_hashtable l_anyType l_value)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
            (setf l_keyValuePersistance (GameConfigurationPersistanceSingleton.jm_getInstance_0))
            (jm_clear_0 l_keyValuePersistance)
            (jm_loadAll_1 l_keyValuePersistance l_abeClientInformation)
            (setf l_list (jm_getIds_0 l_keyValuePersistance))
            (if (> (jm_size_0 l_list) 0)
                (progn
                (setf l_hashtable (jm_get_1 l_keyValuePersistance 0))
                (setf l_anyType (jm_getName_0 (JR.lexicalField this 'f_SCALE)))
                (setf l_value (jm_get_1 l_hashtable l_anyType))
                (jm_setValue_1 (JR.lexicalField this 'f_SCALE) (jm_getAt_1 l_smallIntegerSingletonFactory (jm_intValue_0 l_value))))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "No Game Configuration To Load" this (slot-value l_commonStrings 'f_LOAD))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_LOAD) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setGameControlFidelity_1) (cl-defgeneric jm_setGameControlFidelity_1 (this p1)))
(cl-defmethod jm_setGameControlFidelity_1 ((this GameConfigurationCentral) l_gameControlFidelity)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameControlFidelity) l_gameControlFidelity))))

    
(unless (fboundp 'jm_getGameControlFidelity_0) (cl-defgeneric jm_getGameControlFidelity_0 (this)))
(cl-defmethod jm_getGameControlFidelity_0 ((this GameConfigurationCentral))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameControlFidelity)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GameConfigurationCentral))
  (let (l_stringBuffer l_commonStrings)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_commonStrings (CommonSeps.jm_getInstance_0))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_SCALE)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_SCALE))))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_ORIENTATION)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_ORIENTATION))))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_SENSOR_UPDATE_RATE)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_SENSOR_UPDATE_RATE))))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_VIBRATION)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_VIBRATION))))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_CHALLENGE_LEVEL)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_CHALLENGE_LEVEL))))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_COLLIDE_DAMAGE)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_COLLIDE_DAMAGE))))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_DURABILITY_CHALLENGE_LEVEL)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_DURABILITY_CHALLENGE_LEVEL))))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_SPEED_CHALLENGE_LEVEL)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_SPEED_CHALLENGE_LEVEL))))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_ATTACK_CHALLENGE_LEVEL)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_ATTACK_CHALLENGE_LEVEL))))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_CONTROL_LEVEL)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_CONTROL_LEVEL))))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_SPEED)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_SPEED))))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_MAX_GAME_OBJECTS)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_MAX_GAME_OBJECTS))))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_MAX_LAYERS)))
        (jm_append_1 l_stringBuffer (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 (JR.lexicalField this 'f_MAX_LAYERS))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "GameConfigurationCentral" "org.allbinary.game.configuration")

