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
;;;; package org.allbinary.media

(defclass AllBinaryVisualDebugVibration (AllBinaryVibrationME)
  ((f_displayInfoSingleton :initform nil)
   (f_timeDelayHelper :initform nil)
   (f_VIBRATING :initform nil)
   (f_myFontProcessor :initform nil)
   (f_anchor :initform 0)
   (f_width :initform 0)))

(JR.registerInterfaces (quote AllBinaryVisualDebugVibration) (quote (UpdateMyFontInterface )))

(defun AllBinaryVisualDebugVibration.jnew_0 ()
  (let ((this (make-instance 'AllBinaryVisualDebugVibration)))
    (AllBinaryVisualDebugVibration.jinit_0 this)
    this))

(defun AllBinaryVisualDebugVibration.jinit_0 (this)
  (JR.superInit "AllBinaryVibrationME" 0 this)
    (setf (slot-value this 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 (Integer.jstatic_MAX_VALUE)))
    (setf (slot-value this 'f_VIBRATING) "Vibrating")
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
    
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this AllBinaryVisualDebugVibration) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_width) (jm_stringWidth_1 l_font (JR.lexicalField this 'f_VIBRATING)))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_vibrate_3) (cl-defgeneric jm_vibrate_3 (this p1 p2 p3)))
(cl-defmethod jm_vibrate_3 ((this AllBinaryVisualDebugVibration) l_duration l_type l_volume)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_timeDelayHelper) 'f_delay) l_duration))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this AllBinaryVisualDebugVibration) l_graphics)
  (let ()
    (cl-block jreturn
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_timeDelayHelper))
            (progn
            (setf (slot-value (JR.lexicalField this 'f_timeDelayHelper) 'f_delay) (Integer.jstatic_MAX_VALUE))
            (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
            (jm_drawString_4 l_graphics (JR.lexicalField this 'f_VIBRATING) (JR.i32 (- (jm_getLastHalfWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)) (ash (JR.lexicalField this 'f_width) (- (logand 1 31))))) 0 (JR.lexicalField this 'f_anchor)))))))
(JR.inheritStatics "AllBinaryVisualDebugVibration" "AllBinaryVibrationME")
(JR.inheritStatics "AllBinaryVisualDebugVibration" "UpdateMyFontInterface")


(JR.classPackage "AllBinaryVisualDebugVibration" "org.allbinary.media")

