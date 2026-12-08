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
;;;; package org.allbinary.input.motion.button

(defclass TouchScreenTypeFactory (JObject)
  ())

(defvar TouchScreenTypeFactory.jcell_instance :jnone)
(defun TouchScreenTypeFactory.jstatic_instance ()
  (when (eq TouchScreenTypeFactory.jcell_instance :jnone) (setq TouchScreenTypeFactory.jcell_instance nil) (setq TouchScreenTypeFactory.jcell_instance (TouchScreenTypeFactory.jnew_0)))
  TouchScreenTypeFactory.jcell_instance)
(defun TouchScreenTypeFactory.jset_instance (value) (setq TouchScreenTypeFactory.jcell_instance value))
(gv-define-simple-setter TouchScreenTypeFactory.jstatic_instance TouchScreenTypeFactory.jset_instance)

(defun TouchScreenTypeFactory.jnew_0 ()
  (let ((this (make-instance 'TouchScreenTypeFactory)))
    (TouchScreenTypeFactory.jinit_0 this)
    this))

(defun TouchScreenTypeFactory.jinit_0 (this)
  this)

    
(defun TouchScreenTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchScreenTypeFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this TouchScreenTypeFactory) l_activity)
  (let (l_commonStrings l_touchScreenFactory l_touchScreenTypesFactory l_configuration l_touchScreen)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_touchScreenFactory (TouchScreenFactory.jm_getInstance_0))
        (setf l_touchScreenTypesFactory (TouchScreenTypesFactory.jm_getInstance_0))
        (setf l_configuration (jm_getConfiguration_0 (jm_getResources_0 l_activity)))
        (setf l_touchScreen (slot-value l_configuration 'f_touchscreen))
        (if (= l_touchScreen (Configuration.jstatic_TOUCHSCREEN_FINGER))
            (progn
            (jm_setTouchScreenType_1 l_touchScreenFactory (slot-value l_touchScreenTypesFactory 'f_FINGER))
            (if (not (jm_isTouch_0 l_touchScreenFactory))
                (progn
                (PreLogUtil.jm_put_3 "Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it" this (slot-value l_commonStrings 'f_PROCESS))
                (jm_setTouch_1 l_touchScreenFactory t))))
            (if (= l_touchScreen (Configuration.jstatic_TOUCHSCREEN_STYLUS))
            (progn
            (jm_setTouchScreenType_1 l_touchScreenFactory (slot-value l_touchScreenTypesFactory 'f_STYLUS))
            (if (not (jm_isTouch_0 l_touchScreenFactory))
                (progn
                (PreLogUtil.jm_put_3 "Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it" this (slot-value l_commonStrings 'f_PROCESS))
                (jm_setTouch_1 l_touchScreenFactory t))))
            (if (= l_touchScreen (Configuration.jstatic_TOUCHSCREEN_NOTOUCH))
            (progn
            (jm_setTouchScreenType_1 l_touchScreenFactory (slot-value l_touchScreenTypesFactory 'f_NOTOUCH)))
            (if (= l_touchScreen (Configuration.jstatic_TOUCHSCREEN_UNDEFINED))
            (progn
            (jm_setTouchScreenType_1 l_touchScreenFactory (slot-value l_touchScreenTypesFactory 'f_UNDEFINED))))))))))


(JR.classPackage "TouchScreenTypeFactory" "org.allbinary.input.motion.button")

