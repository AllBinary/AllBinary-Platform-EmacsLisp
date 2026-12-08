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
;;;; package org.allbinary.game.layer

(defclass Driver (JObject)
  ((f_turnSpeed :initform nil)
   (f_trackPathSelectionSkill :initform nil)
   (f_aggression :initform nil)))

(defvar Driver.jcell_NULL_DRIVER :jnone)
(defun Driver.jstatic_NULL_DRIVER ()
  (when (eq Driver.jcell_NULL_DRIVER :jnone) (setq Driver.jcell_NULL_DRIVER nil) (setq Driver.jcell_NULL_DRIVER (Driver.jnew_3 (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0) (Aggression.jnew_3 (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0)))))
  Driver.jcell_NULL_DRIVER)
(defun Driver.jset_NULL_DRIVER (value) (setq Driver.jcell_NULL_DRIVER value))
(gv-define-simple-setter Driver.jstatic_NULL_DRIVER Driver.jset_NULL_DRIVER)

    
(defun Driver.jnew_3 (l_turnSpeed l_trackPathSelectionSkill l_aggression)
  (let ((this (make-instance 'Driver)))
    (Driver.jinit_3 this l_turnSpeed l_trackPathSelectionSkill l_aggression)
    this))

(defun Driver.jinit_3 (this l_turnSpeed l_trackPathSelectionSkill l_aggression)
    (setf (slot-value this 'f_turnSpeed) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0))
    (setf (slot-value this 'f_trackPathSelectionSkill) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0))
    
  (let ()
    (cl-block jreturn
        (jm_setTurnSpeed_1 this l_turnSpeed)
        (jm_setTrackPathSelectionSkill_1 this l_trackPathSelectionSkill)
        (setf (JR.lexicalField this 'f_aggression) l_aggression)))
  this)

    
(unless (fboundp 'jm_getTurnSpeed_0) (cl-defgeneric jm_getTurnSpeed_0 (this)))
(cl-defmethod jm_getTurnSpeed_0 ((this Driver))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_turnSpeed)))))

    
(unless (fboundp 'jm_setTurnSpeed_1) (cl-defgeneric jm_setTurnSpeed_1 (this p1)))
(cl-defmethod jm_setTurnSpeed_1 ((this Driver) l_turnSpeed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_turnSpeed) l_turnSpeed))))

    
(unless (fboundp 'jm_getTrackPathSelectionSkill_0) (cl-defgeneric jm_getTrackPathSelectionSkill_0 (this)))
(cl-defmethod jm_getTrackPathSelectionSkill_0 ((this Driver))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_trackPathSelectionSkill)))))

    
(unless (fboundp 'jm_setTrackPathSelectionSkill_1) (cl-defgeneric jm_setTrackPathSelectionSkill_1 (this p1)))
(cl-defmethod jm_setTrackPathSelectionSkill_1 ((this Driver) l_trackPathSelectionSkill)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_trackPathSelectionSkill) l_trackPathSelectionSkill))))

    
(unless (fboundp 'jm_getAggression_0) (cl-defgeneric jm_getAggression_0 (this)))
(cl-defmethod jm_getAggression_0 ((this Driver))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_aggression)))))

    
(unless (fboundp 'jm_setAggression_1) (cl-defgeneric jm_setAggression_1 (this p1)))
(cl-defmethod jm_setAggression_1 ((this Driver) l_aggression)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_aggression) l_aggression))))


(JR.classPackage "Driver" "org.allbinary.game.layer")

