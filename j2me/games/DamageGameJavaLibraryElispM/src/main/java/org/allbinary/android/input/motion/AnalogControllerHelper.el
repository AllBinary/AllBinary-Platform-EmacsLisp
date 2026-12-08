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
;;;; package org.allbinary.android.input.motion

(defclass AnalogControllerHelper (JObject)
  ((f_reduceTimeFactor :initform 0)
   (f_SCALE_VALUE :initform 0)
   (f_rightTimeElapsedHelper :initform nil)
   (f_leftTimeElapsedHelper :initform nil)
   (f_downTimeElapsedHelper :initform nil)
   (f_upTimeElapsedHelper :initform nil)))

    
(defun AnalogControllerHelper.jnew_1 (l_reduceTimeFactor)
  (let ((this (make-instance 'AnalogControllerHelper)))
    (AnalogControllerHelper.jinit_1 this l_reduceTimeFactor)
    this))

(defun AnalogControllerHelper.jinit_1 (this l_reduceTimeFactor)
    
    (setf (slot-value this 'f_SCALE_VALUE) (slot-value (AnalogControllerConfigurationFactory.jm_getInstance_0) 'f_SCALE_VALUE))
    (setf (slot-value this 'f_rightTimeElapsedHelper) (TimeDelayHelper.jnew_1 0))
    (setf (slot-value this 'f_leftTimeElapsedHelper) (TimeDelayHelper.jnew_1 0))
    (setf (slot-value this 'f_downTimeElapsedHelper) (TimeDelayHelper.jnew_1 0))
    (setf (slot-value this 'f_upTimeElapsedHelper) (TimeDelayHelper.jnew_1 0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_reduceTimeFactor) l_reduceTimeFactor)))
  this)

    
(unless (fboundp 'jm_right_2) (cl-defgeneric jm_right_2 (this p1 p2)))
(cl-defmethod jm_right_2 ((this AnalogControllerHelper) l_collidableDestroyableDamageableLayer l_xAnalogValue)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_rightTimeElapsedHelper) 'f_delay) (ash (JR.i32 (- (JR.lexicalField this 'f_SCALE_VALUE) l_xAnalogValue)) (- (logand (JR.lexicalField this 'f_reduceTimeFactor) 31))))
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_rightTimeElapsedHelper))
            (progn
            (jm_right_0 l_collidableDestroyableDamageableLayer))))))

    
(unless (fboundp 'jm_left_2) (cl-defgeneric jm_left_2 (this p1 p2)))
(cl-defmethod jm_left_2 ((this AnalogControllerHelper) l_collidableDestroyableDamageableLayer l_xAnalogValue)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_leftTimeElapsedHelper) 'f_delay) (ash (JR.i32 (+ (JR.lexicalField this 'f_SCALE_VALUE) l_xAnalogValue)) (- (logand (JR.lexicalField this 'f_reduceTimeFactor) 31))))
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_leftTimeElapsedHelper))
            (progn
            (jm_left_0 l_collidableDestroyableDamageableLayer))))))

    
(unless (fboundp 'jm_up_2) (cl-defgeneric jm_up_2 (this p1 p2)))
(cl-defmethod jm_up_2 ((this AnalogControllerHelper) l_collidableDestroyableDamageableLayer l_xAnalogValue)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_upTimeElapsedHelper) 'f_delay) (ash (JR.i32 (- (JR.lexicalField this 'f_SCALE_VALUE) l_xAnalogValue)) (- (logand (JR.lexicalField this 'f_reduceTimeFactor) 31))))
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_upTimeElapsedHelper))
            (progn
            (jm_up_0 l_collidableDestroyableDamageableLayer))))))

    
(unless (fboundp 'jm_down_2) (cl-defgeneric jm_down_2 (this p1 p2)))
(cl-defmethod jm_down_2 ((this AnalogControllerHelper) l_collidableDestroyableDamageableLayer l_xAnalogValue)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_downTimeElapsedHelper) 'f_delay) (ash (JR.i32 (+ (JR.lexicalField this 'f_SCALE_VALUE) l_xAnalogValue)) (- (logand (JR.lexicalField this 'f_reduceTimeFactor) 31))))
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_downTimeElapsedHelper))
            (progn
            (jm_down_0 l_collidableDestroyableDamageableLayer))))))


(JR.classPackage "AnalogControllerHelper" "org.allbinary.android.input.motion")

