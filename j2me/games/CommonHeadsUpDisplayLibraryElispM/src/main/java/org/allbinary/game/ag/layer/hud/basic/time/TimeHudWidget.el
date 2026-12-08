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

(defclass TimeHudWidget (BasicHud)
  ((f_TIME_STRING :initform nil)
   (f_TIME_CHAR_ARRAY :initform nil)
   (f_offset :initform 0)
   (f_string :initform nil)
   (f_totalDigits :initform 0)
   (f_timer :initform nil)))

    
(defun TimeHudWidget.jm_getInstance_4 (l_location l_direction l_basicColor l_timer)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TimeHudWidget.jnew_5 l_location l_direction 2 l_basicColor l_timer)))))

    
(defun TimeHudWidget.jnew_5 (l_location l_direction l_bufferZone l_basicColor l_timer)
  (let ((this (make-instance 'TimeHudWidget)))
    (TimeHudWidget.jinit_5 this l_location l_direction l_bufferZone l_basicColor l_timer)
    this))

(defun TimeHudWidget.jinit_5 (this l_location l_direction l_bufferZone l_basicColor l_timer)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicHud" 4 this l_location l_direction l_bufferZone l_basicColor)
    (setf (slot-value this 'f_TIME_STRING) "Time ")
    (setf (slot-value this 'f_TIME_CHAR_ARRAY) (vector ?T ?i ?m ?e 32))
    
    (setf (slot-value this 'f_string) (slot-value (PrimitiveLongSingleton.jm_getInstance_0) 'f_ZERO))
    (setf (slot-value this 'f_totalDigits) 1)
     nil)
        (setf (JR.lexicalField this 'f_timer) l_timer)
        (jm_set_0 this)
        (setf (JR.lexicalField this 'f_updateMaxHeight) 14)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this TimeHudWidget) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_updateMaxWidth) (JR.i32 (* (jm_getSize_0 l_font) 5)))
        (setf (JR.lexicalField this 'f_offset) (JR.i32 (+ (jm_stringWidth_1 l_font (JR.lexicalField this 'f_TIME_STRING)) (MyFontProcessor.jm_defaultStringWidth_2 l_font 3))))
        (JR.superCall (quote BasicHud) (function jm_updateMeasurement_1) this l_graphics)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this TimeHudWidget))
  (let ()
    (cl-block jreturn
        (jm_update_0 (JR.lexicalField this 'f_timer))
        (jm_set_0 this))))

    
(unless (fboundp 'jm_set_0) (cl-defgeneric jm_set_0 (this)))
(cl-defmethod jm_set_0 ((this TimeHudWidget))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_string) (jm_getTimeChars_0 (JR.lexicalField this 'f_timer)))
        (setf (JR.lexicalField this 'f_totalDigits) (jm_getCurrentTotalDigits_0 (JR.lexicalField this 'f_timer))))))

    
(unless (fboundp 'jm_getTimer_0) (cl-defgeneric jm_getTimer_0 (this)))
(cl-defmethod jm_getTimer_0 ((this TimeHudWidget))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timer)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this TimeHudWidget) l_graphics)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicHud) (function jm_paintDX_8) this l_graphics (JR.lexicalField this 'f_TIME_CHAR_ARRAY) 0 (length (JR.lexicalField this 'f_TIME_CHAR_ARRAY)) (JR.lexicalField this 'f_string) 0 (JR.lexicalField this 'f_totalDigits) (JR.lexicalField this 'f_offset)))))
(JR.inheritStatics "TimeHudWidget" "BasicHud")


(JR.classPackage "TimeHudWidget" "org.allbinary.game.ag.layer.hud.basic.time")

