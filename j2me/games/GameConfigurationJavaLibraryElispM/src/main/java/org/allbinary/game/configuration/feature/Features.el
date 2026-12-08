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
;;;; package org.allbinary.game.configuration.feature

(defclass Features (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_list :initform nil)
   (f_defaultList :initform nil)))

(defvar Features.jcell_SINGLETON :jnone)
(defun Features.jstatic_SINGLETON ()
  (when (eq Features.jcell_SINGLETON :jnone) (setq Features.jcell_SINGLETON nil) (setq Features.jcell_SINGLETON (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  Features.jcell_SINGLETON)
(defun Features.jset_SINGLETON (value) (setq Features.jcell_SINGLETON value))
(gv-define-simple-setter Features.jstatic_SINGLETON Features.jset_SINGLETON)

    
(defun Features.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (Features.jstatic_SINGLETON) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (Features.jstatic_SINGLETON) (Features.jnew_0))))
        (cl-return-from jreturn (Features.jstatic_SINGLETON)))))

    
(defun Features.jnew_0 ()
  (let ((this (make-instance 'Features)))
    (Features.jinit_0 this)
    this))

(defun Features.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_list) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_defaultList) (BasicArrayListD.jnew_0))
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_addDefault_1) (cl-defgeneric jm_addDefault_1 (this p1)))
(cl-defmethod jm_addDefault_1 ((this Features) l_gameFeature)
  (let ()
    (cl-block jreturn
        (jm_add_1 this l_gameFeature)
        (if (not (jm_contains_1 (JR.lexicalField this 'f_defaultList) l_gameFeature))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_defaultList) l_gameFeature))))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this Features) l_gameFeature)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_list) l_gameFeature))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) (jm_toString_0 l_gameFeature))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD))
            (jm_add_1 (JR.lexicalField this 'f_list) l_gameFeature)
            (jm_fireEvent_1 (GameFeatureEventHandler.jm_getInstance_0) (GameFeatureEvent.jnew_2 l_gameFeature (jm_toString_0 l_gameFeature))))))))

    
(unless (fboundp 'jm_removeDefault_1) (cl-defgeneric jm_removeDefault_1 (this p1)))
(cl-defmethod jm_removeDefault_1 ((this Features) l_gameFeature)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) (jm_toString_0 l_gameFeature))) this "removeDefault")
        (jm_remove_1 this l_gameFeature)
        (jm_remove_1 (JR.lexicalField this 'f_defaultList) l_gameFeature))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this Features) l_gameFeature)
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (JR.lexicalField this 'f_list) l_gameFeature)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_REMOVE))
            (jm_remove_1 (JR.lexicalField this 'f_list) l_gameFeature)
            (jm_fireEvent_1 (GameFeatureEventHandler.jm_getInstance_0) (GameFeatureEvent.jnew_2 l_gameFeature (jm_toString_0 l_gameFeature))))))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this Features))
  (let (l_gameFeatureFactory l_inputFeatureFactory l_sensorFeatureFactory l_touchFeatureFactory l_operatingSystemInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
            (setf l_inputFeatureFactory (InputFeatureFactory.jm_getInstance_0))
            (setf l_sensorFeatureFactory (SensorFeatureFactory.jm_getInstance_0))
            (setf l_touchFeatureFactory (TouchFeatureFactory.jm_getInstance_0))
            (jm_addDefault_1 this (slot-value l_gameFeatureFactory 'f_ARTIFICIAL_INTELLEGENCE_PROCESSOR))
            (jm_addDefault_1 this (slot-value l_gameFeatureFactory 'f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR))
            (jm_addDefault_1 this (slot-value l_gameFeatureFactory 'f_GAME_INPUT_LAYER_PROCESSOR))
            (jm_addDefault_1 this (slot-value l_gameFeatureFactory 'f_TICKABLE_LAYER_PROCESSOR))
            (jm_addDefault_1 this (slot-value l_inputFeatureFactory 'f_MULTI_KEY_PRESS))
            (jm_addDefault_1 this (slot-value l_inputFeatureFactory 'f_REMOVE_DUPLICATE_KEY_PRESSES))
            (jm_addDefault_1 this (slot-value l_gameFeatureFactory 'f_SCREEN_SHAKE))
            (jm_addDefault_1 this (slot-value l_gameFeatureFactory 'f_POST_IMAGE_LOADING_MODIFICATION))
            (setf l_operatingSystemInterface (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0)))
            (if (jm_isOverScan_0 l_operatingSystemInterface)
                (progn
                (jm_addDefault_1 this (slot-value l_sensorFeatureFactory 'f_NO_ORIENTATION))
                (jm_addDefault_1 this (slot-value l_touchFeatureFactory 'f_HIDE_SCREEN_BUTTONS)))
                (progn
                (jm_addDefault_1 this (slot-value l_sensorFeatureFactory 'f_ORIENTATION_SENSORS))
                (jm_addDefault_1 this (slot-value l_touchFeatureFactory 'f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))))
            (jm_addDefault_1 this (slot-value l_touchFeatureFactory 'f_TOUCH_ENABLED))
            (jm_addDefault_1 this (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_FULL_SCREEN))
            (jm_addDefault_1 this (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_LOAD_ONDEMAND))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isDefault_1) (cl-defgeneric jm_isDefault_1 (this p1)))
(cl-defmethod jm_isDefault_1 ((this Features) l_gameFeature)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_defaultList) l_gameFeature)))))

    
(unless (fboundp 'jm_isFeature_1) (cl-defgeneric jm_isFeature_1 (this p1)))
(cl-defmethod jm_isFeature_1 ((this Features) l_gameFeature)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_list) l_gameFeature)))))

    
(unless (fboundp 'jm_toggle_1) (cl-defgeneric jm_toggle_1 (this p1)))
(cl-defmethod jm_toggle_1 ((this Features) l_gameFeature)
  (let ()
    (cl-block jreturn
        (if (jm_isFeature_1 this l_gameFeature)
            (progn
            (jm_remove_1 this l_gameFeature))
            (progn
            (jm_add_1 this l_gameFeature))))))


(JR.classPackage "Features" "org.allbinary.game.configuration.feature")

