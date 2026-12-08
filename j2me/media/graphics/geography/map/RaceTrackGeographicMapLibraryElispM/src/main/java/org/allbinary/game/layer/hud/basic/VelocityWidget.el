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
;;;; package org.allbinary.game.layer.hud.basic

(defclass VelocityWidget (BasicHud)
  ((f_KILOMETERS_PER_HOUR_STR :initform nil)
   (f_totalChars :initform 0)
   (f_velocity :initform 0)
   (f_maxVelocity :initform 0)
   (f_string :initform nil)
   (f_totalDigits :initform 0)
   (f_powerOfTenVelocity :initform 0)
   (f_primitiveLongUtil :initform nil)
   (f_offset :initform 0)
   (f_offset2 :initform 0)))

    
(defun VelocityWidget.jnew_4 (l_powerOfTenVelocity l_location l_direction l_basicColor)
  (let ((this (make-instance 'VelocityWidget)))
    (VelocityWidget.jinit_4 this l_powerOfTenVelocity l_location l_direction l_basicColor)
    this))

(defun VelocityWidget.jinit_4 (this l_powerOfTenVelocity l_location l_direction l_basicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicHud" 4 this l_location l_direction 2 l_basicColor)
    (setf (slot-value this 'f_KILOMETERS_PER_HOUR_STR) (vector 32 ?k ?m ?\/ ?h))
    (setf (slot-value this 'f_totalChars) (length (JR.lexicalField this 'f_KILOMETERS_PER_HOUR_STR)))
    
    
    (setf (slot-value this 'f_string) (slot-value (PrimitiveLongSingleton.jm_getInstance_0) 'f_ZERO))
    (setf (slot-value this 'f_totalDigits) 1)
    
    
    (setf (slot-value this 'f_offset) 0)
    (setf (slot-value this 'f_offset2) 0) nil)
        (setf (JR.lexicalField this 'f_powerOfTenVelocity) l_powerOfTenVelocity)
        (setf (JR.lexicalField this 'f_maxVelocity) l_powerOfTenVelocity)
        (setf (JR.lexicalField this 'f_velocity) 0)
        (setf (JR.lexicalField this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 l_powerOfTenVelocity))
        (setf (JR.lexicalField this 'f_updateMaxHeight) 14)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this VelocityWidget) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_updateMaxWidth) (JR.i32 (* (jm_getSize_0 l_font) (JR.i32 (+ (JR.i32 (+ 5 (jm_getTotalDigits_1 (MathUtil.jm_getInstance_0) (JR.lexicalField this 'f_powerOfTenVelocity)))) 1)))))
        (JR.superCall (quote BasicHud) (function jm_updateMeasurement_1) this l_graphics)
        (setf (JR.lexicalField this 'f_offset) (JR.i32 (+ (MyFontProcessor.jm_defaultStringWidth_2 l_font (jm_getMaxDigits_0 (JR.lexicalField this 'f_primitiveLongUtil))) (MyFontProcessor.jm_defaultStringWidth_2 l_font 2))))
        (setf (JR.lexicalField this 'f_offset2) (JR.i32 (- (JR.i32 (- (JR.lexicalField this 'f_offset) (MyFontProcessor.jm_defaultStringWidth_2 l_font (JR.lexicalField this 'f_totalDigits)))) (MyFontProcessor.jm_defaultStringWidth_2 l_font 2))))))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this VelocityWidget))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_velocity)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this VelocityWidget) l_value)
  (let ()
    (cl-block jreturn
        (jm_set_1 this (JR.i32 (+ (JR.lexicalField this 'f_velocity) l_value))))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this VelocityWidget) l_value)
  (let (l_lastVelocity)
    (cl-block jreturn
        (setf l_lastVelocity (JR.lexicalField this 'f_velocity))
        (setf (JR.lexicalField this 'f_velocity) l_value)
        (if (> (JR.lexicalField this 'f_velocity) (JR.lexicalField this 'f_maxVelocity))
            (progn
            (setf (JR.lexicalField this 'f_velocity) 0)))
        (if (/= l_lastVelocity (JR.lexicalField this 'f_velocity))
            (progn
            (setf (JR.lexicalField this 'f_string) (jm_getCharArray_1 (JR.lexicalField this 'f_primitiveLongUtil) (JR.i32 (* (JR.lexicalField this 'f_velocity) 18))))
            (if (jm_isAnyThreed_0 (OpenGLFeatureUtil.jm_getInstance_0))
                (progn
                (setf (JR.lexicalField this 'f_totalDigits) (JR.i32 (+ (jm_getCurrentTotalDigits_0 (JR.lexicalField this 'f_primitiveLongUtil)) 1))))
                (progn
                (setf (JR.lexicalField this 'f_totalDigits) (jm_getCurrentTotalDigits_0 (JR.lexicalField this 'f_primitiveLongUtil)))))
            (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)))))))

    
(unless (fboundp 'jm_reduce_1) (cl-defgeneric jm_reduce_1 (this p1)))
(cl-defmethod jm_reduce_1 ((this VelocityWidget) l_value)
  (let ()
    (cl-block jreturn
        (jm_set_1 this (JR.i32 (- (JR.lexicalField this 'f_velocity) l_value))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this VelocityWidget) l_graphics)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicHud) (function jm_paintDXY_9) this l_graphics (JR.lexicalField this 'f_string) 0 (JR.lexicalField this 'f_totalDigits) (JR.lexicalField this 'f_KILOMETERS_PER_HOUR_STR) 0 (JR.lexicalField this 'f_totalChars) (JR.lexicalField this 'f_offset2) (JR.lexicalField this 'f_offset)))))
(JR.inheritStatics "VelocityWidget" "BasicHud")


(JR.classPackage "VelocityWidget" "org.allbinary.game.layer.hud.basic")

