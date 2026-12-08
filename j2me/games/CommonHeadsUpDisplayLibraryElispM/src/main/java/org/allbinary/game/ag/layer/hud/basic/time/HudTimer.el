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
;;;; package org.allbinary.game.ag.layer.hud.basic.time

(defclass HudTimer (JObject)
  ((f_startTime :initform 0)
   (f_hundredthTime :initform 0)
   (f_maxTime :initform 0)
   (f_modifier :initform 0)
   (f_hundrethsString :initform nil)
   (f_totalDigits :initform 0)
   (f_primitiveLongUtil :initform nil)
   (f_MAX :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)))

    
(defun HudTimer.jnew_1 (l_maxTime)
  (let ((this (make-instance 'HudTimer)))
    (HudTimer.jinit_1 this l_maxTime)
    this))

(defun HudTimer.jinit_1 (this l_maxTime)
    (setf (slot-value this 'f_startTime) (JR.i64 (JR.i32 (- 1))))
    
    
    
    (setf (slot-value this 'f_hundrethsString) (slot-value (PrimitiveLongSingleton.jm_getInstance_0) 'f_ZERO))
    (setf (slot-value this 'f_totalDigits) 1)
    
    (setf (slot-value this 'f_MAX) (vector ?L ?O ?L))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 l_maxTime))
        (setf (JR.lexicalField this 'f_maxTime) (JR.i64 l_maxTime))))
  this)

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this HudTimer))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hundredthTime) 0)
        (setf (JR.lexicalField this 'f_startTime) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime)))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this HudTimer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hundredthTime)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this HudTimer))
  (let (l_lastLowerTime l_currentTime)
    (cl-block jreturn
        (setf l_lastLowerTime (JR.lexicalField this 'f_hundredthTime))
        (setf l_currentTime (JR.i64 (- (JR.i64 (+ (JR.lexicalField this 'f_modifier) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))) (JR.lexicalField this 'f_startTime))))
        (if (< l_currentTime 0)
            (progn
            (setf l_currentTime 0)))
        (setf (JR.lexicalField this 'f_hundredthTime) (JR.ldiv l_currentTime 100))
        (if (>= (JR.lexicalField this 'f_hundredthTime) (JR.lexicalField this 'f_maxTime))
            (progn
            (if (> (JR.lexicalField this 'f_startTime) 0)
                (progn
                (setf (JR.lexicalField this 'f_hundrethsString) (JR.lexicalField this 'f_MAX)))))
            (if (/= l_lastLowerTime (JR.lexicalField this 'f_hundredthTime))
            (progn
            (setf (JR.lexicalField this 'f_hundrethsString) (jm_getCharArray_1 (JR.lexicalField this 'f_primitiveLongUtil) (JR.i32 (JR.lexicalField this 'f_hundredthTime))))
            (setf (JR.lexicalField this 'f_totalDigits) (jm_getCurrentTotalDigits_0 (JR.lexicalField this 'f_primitiveLongUtil)))))))))

    
(unless (fboundp 'jm_reduce_1) (cl-defgeneric jm_reduce_1 (this p1)))
(cl-defmethod jm_reduce_1 ((this HudTimer) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_modifier) (JR.i64 (- (JR.lexicalField this 'f_modifier) (JR.i64 l_value)))))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this HudTimer) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_modifier) (JR.i64 (+ (JR.lexicalField this 'f_modifier) (JR.i64 l_value)))))))

    
(unless (fboundp 'jm_getTimeChars_0) (cl-defgeneric jm_getTimeChars_0 (this)))
(cl-defmethod jm_getTimeChars_0 ((this HudTimer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hundrethsString)))))

    
(unless (fboundp 'jm_getCurrentTotalDigits_0) (cl-defgeneric jm_getCurrentTotalDigits_0 (this)))
(cl-defmethod jm_getCurrentTotalDigits_0 ((this HudTimer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalDigits)))))


(JR.classPackage "HudTimer" "org.allbinary.game.ag.layer.hud.basic.time")

