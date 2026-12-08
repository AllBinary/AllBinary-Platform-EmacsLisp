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

(defclass GameConfigurationUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_GAUGE_UPDATE :initform nil)
   (f_FROM :initform nil)
   (f_TO :initform nil)
   (f_COMPETITION_VALUE :initform 0)))

(defvar GameConfigurationUtil.jcell_instance :jnone)
(defun GameConfigurationUtil.jstatic_instance ()
  (when (eq GameConfigurationUtil.jcell_instance :jnone) (setq GameConfigurationUtil.jcell_instance nil) (setq GameConfigurationUtil.jcell_instance (GameConfigurationUtil.jnew_0)))
  GameConfigurationUtil.jcell_instance)
(defun GameConfigurationUtil.jset_instance (value) (setq GameConfigurationUtil.jcell_instance value))
(gv-define-simple-setter GameConfigurationUtil.jstatic_instance GameConfigurationUtil.jset_instance)

(defun GameConfigurationUtil.jnew_0 ()
  (let ((this (make-instance 'GameConfigurationUtil)))
    (GameConfigurationUtil.jinit_0 this)
    this))

(defun GameConfigurationUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_GAUGE_UPDATE) "Gauge Update: ")
    (setf (slot-value this 'f_FROM) " from: ")
    (setf (slot-value this 'f_TO) " to: ")
    (setf (slot-value this 'f_COMPETITION_VALUE) 1)
  this)

    
(defun GameConfigurationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameConfigurationUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_change_2) (cl-defgeneric jm_change_2 (this p1 p2)))
(cl-defmethod jm_change_2 ((this GameConfigurationUtil) l_gameOptionsForm l_gauge)
  (let (l_gameConfigurationSingleton l_gameConfiguration)
    (cl-block jreturn
        (jm_update_1 this l_gauge)
        (setf l_gameConfigurationSingleton (GameConfigurationSingleton.jm_getInstance_0))
        (setf l_gameConfiguration (jm_getInstanceByName_1 l_gameConfigurationSingleton (jm_getLabel_0 l_gauge)))
        (jm_updateChallange_2 this l_gameOptionsForm l_gameConfiguration))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this GameConfigurationUtil) l_gauge)
  (let (l_gameConfigurationSingleton l_gameConfiguration l_smallIntegerSingletonFactory l_value l_stringBuffer)
    (cl-block jreturn
        (setf l_gameConfigurationSingleton (GameConfigurationSingleton.jm_getInstance_0))
        (setf l_gameConfiguration (jm_getInstanceByName_1 l_gameConfigurationSingleton (jm_getLabel_0 l_gauge)))
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf l_value (jm_getAt_1 l_smallIntegerSingletonFactory (JR.i32 (+ (jm_getValue_0 l_gauge) (jm_intValue_0 (jm_getMinValue_0 l_gameConfiguration))))))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_GAUGE_UPDATE))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_gameConfiguration))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_FROM))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 l_gameConfiguration)))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_TO))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 l_value))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
        (jm_setValue_1 l_gameConfiguration l_value))))

    
(unless (fboundp 'jm_setDefault_1) (cl-defgeneric jm_setDefault_1 (this p1)))
(cl-defmethod jm_setDefault_1 ((this GameConfigurationUtil) l_gauge)
  (let (l_gameConfigurationSingleton l_gameConfiguration l_stringBuffer)
    (cl-block jreturn
        (setf l_gameConfigurationSingleton (GameConfigurationSingleton.jm_getInstance_0))
        (setf l_gameConfiguration (jm_getInstanceByName_1 l_gameConfigurationSingleton (jm_getLabel_0 l_gauge)))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Gauge Default: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_gameConfiguration))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_TO))
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getDefaultValue_0 l_gameConfiguration)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "setDefault")
        (jm_setValue_1 l_gauge (JR.i32 (- (jm_intValue_0 (jm_getDefaultValue_0 l_gameConfiguration)) (jm_intValue_0 (jm_getMinValue_0 l_gameConfiguration)))))
        (jm_setValue_1 l_gameConfiguration (jm_getDefaultValue_0 l_gameConfiguration)))))

    
(unless (fboundp 'jm_updateChallange_2) (cl-defgeneric jm_updateChallange_2 (this p1 p2)))
(cl-defmethod jm_updateChallange_2 ((this GameConfigurationUtil) l_gameOptionsForm l_gameConfiguration)
  (let (l_gameConfigurationSingleton l_gameConfigurationCentral l_size l_item l_gauge l_name l_nextGameConfiguration l_index)
    (cl-block jreturn
        (setf l_gameConfigurationSingleton (GameConfigurationSingleton.jm_getInstance_0))
        (setf l_gameConfigurationCentral (GameConfigurationCentral.jm_getInstance_0))
        (if (eq l_gameConfiguration (slot-value l_gameConfigurationCentral 'f_CHALLENGE_LEVEL))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "updateChallange")
            (jm_setValue_1 (slot-value l_gameConfigurationCentral 'f_COLLIDE_DAMAGE) (jm_getValue_0 l_gameConfiguration))
            (jm_setValue_1 (slot-value l_gameConfigurationCentral 'f_ATTACK_CHALLENGE_LEVEL) (jm_getValue_0 l_gameConfiguration))
            (jm_setValue_1 (slot-value l_gameConfigurationCentral 'f_DURABILITY_CHALLENGE_LEVEL) (jm_getValue_0 l_gameConfiguration))
            (jm_setValue_1 (slot-value l_gameConfigurationCentral 'f_SPEED_CHALLENGE_LEVEL) (jm_getValue_0 l_gameConfiguration))
            (setf l_size (jm_size_0 l_gameOptionsForm))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_item (jm_get_1 l_gameOptionsForm l_index))
                (if (JR.instanceOf l_item 'GameConfigurationGauge)
                    (progn
                    (setf l_gauge l_item)
                    (setf l_name (jm_getLabel_0 l_item))
                    (setf l_nextGameConfiguration (jm_getInstanceByName_1 l_gameConfigurationSingleton l_name))
                    (if (eq l_nextGameConfiguration (slot-value l_gameConfigurationCentral 'f_COLLIDE_DAMAGE))
                        (progn
                        (jm_setValue_1 l_gauge (JR.i32 (- (jm_intValue_0 (jm_getValue_0 (slot-value l_gameConfigurationCentral 'f_COLLIDE_DAMAGE))) (jm_intValue_0 (jm_getMinValue_0 l_gameConfiguration))))))
                        (if (eq l_nextGameConfiguration (slot-value l_gameConfigurationCentral 'f_DURABILITY_CHALLENGE_LEVEL))
                        (progn
                        (jm_setValue_1 l_gauge (JR.i32 (- (jm_intValue_0 (jm_getValue_0 (slot-value l_gameConfigurationCentral 'f_DURABILITY_CHALLENGE_LEVEL))) (jm_intValue_0 (jm_getMinValue_0 l_gameConfiguration))))))
                        (if (eq l_nextGameConfiguration (slot-value l_gameConfigurationCentral 'f_ATTACK_CHALLENGE_LEVEL))
                        (progn
                        (jm_setValue_1 l_gauge (JR.i32 (- (jm_intValue_0 (jm_getValue_0 (slot-value l_gameConfigurationCentral 'f_ATTACK_CHALLENGE_LEVEL))) (jm_intValue_0 (jm_getMinValue_0 l_gameConfiguration))))))
                        (if (eq l_nextGameConfiguration (slot-value l_gameConfigurationCentral 'f_SPEED_CHALLENGE_LEVEL))
                        (progn
                        (jm_setValue_1 l_gauge (JR.i32 (- (jm_intValue_0 (jm_getValue_0 (slot-value l_gameConfigurationCentral 'f_SPEED_CHALLENGE_LEVEL))) (jm_intValue_0 (jm_getMinValue_0 l_gameConfiguration)))))))))))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))))))

    
(unless (fboundp 'jm_updateCompetitionValue_0) (cl-defgeneric jm_updateCompetitionValue_0 (this)))
(cl-defmethod jm_updateCompetitionValue_0 ((this GameConfigurationUtil))
  (let (l_gameConfigurationCentral)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "updateCompetitionValue")
        (setf l_gameConfigurationCentral (GameConfigurationCentral.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_COMPETITION_VALUE) (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (jm_intValue_0 (jm_getValue_0 (slot-value l_gameConfigurationCentral 'f_COLLIDE_DAMAGE))) (jm_intValue_0 (jm_getValue_0 (slot-value l_gameConfigurationCentral 'f_ATTACK_CHALLENGE_LEVEL))))) (jm_intValue_0 (jm_getValue_0 (slot-value l_gameConfigurationCentral 'f_DURABILITY_CHALLENGE_LEVEL))))) (jm_intValue_0 (jm_getValue_0 (slot-value l_gameConfigurationCentral 'f_SPEED_CHALLENGE_LEVEL))))))
        (setf (JR.lexicalField this 'f_COMPETITION_VALUE) (ash (JR.lexicalField this 'f_COMPETITION_VALUE) (- (logand 2 31)))))))

    
(unless (fboundp 'jm_getCompetitionValue_0) (cl-defgeneric jm_getCompetitionValue_0 (this)))
(cl-defmethod jm_getCompetitionValue_0 ((this GameConfigurationUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_COMPETITION_VALUE)))))


(JR.classPackage "GameConfigurationUtil" "org.allbinary.game.configuration")

