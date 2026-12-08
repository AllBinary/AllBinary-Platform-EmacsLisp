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
;;;; package org.allbinary.game.ag.layer.hud.basic

(defclass NumberStringHud (BasicHud)
  ((f_primitiveLongUtil :initform nil)
   (f_prependString :initform nil)
   (f_PREPEND_STRING :initform nil)
   (f_value :initform 0)
   (f_max :initform 0)
   (f_offset :initform 0)
   (f_valueString :initform nil)
   (f_valueTotalDigits :initform 0)))

(JR.registerInterfaces (quote NumberStringHud) (quote (PaintableInterface )))

    
(defun NumberStringHud.jnew_6 (l_prependString l_max l_location l_direction l_bufferZone l_basicColor)
  (let ((this (make-instance 'NumberStringHud)))
    (NumberStringHud.jinit_6 this l_prependString l_max l_location l_direction l_bufferZone l_basicColor)
    this))

(defun NumberStringHud.jinit_6 (this l_prependString l_max l_location l_direction l_bufferZone l_basicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicHud" 4 this l_location l_direction l_bufferZone l_basicColor)
    
    
    
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_prependString) l_prependString)
        (setf (JR.lexicalField this 'f_PREPEND_STRING) (JR.toCharArray l_prependString))
        (setf (JR.lexicalField this 'f_valueString) (aref (slot-value (PrimitiveLongSingleton.jm_getInstance_0) 'f_NUMBER_CHAR_ARRAYS) 0))
        (setf (JR.lexicalField this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 (JR.i32 (+ l_max 1))))
        (setf (JR.lexicalField this 'f_max) l_max)
        (setf (JR.lexicalField this 'f_value) 0)
        (if (= l_direction 0)
            (progn
            (JR.throw (JR.newException "RuntimeException" (slot-value (BasicHudFactory.jm_getInstance_0) 'f_DIRECTION_EXCEPTION)))))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this NumberStringHud) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_offset) (JR.i32 (+ (jm_stringWidth_1 l_font (JR.lexicalField this 'f_prependString)) (MyFontProcessor.jm_defaultCharWidth_1 l_font))))
        (JR.superCall (quote BasicHud) (function jm_updateMeasurement_1) this l_graphics)))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this NumberStringHud))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this NumberStringHud) l_value)
  (let ()
    (cl-block jreturn
        (jm_set_1 this (JR.i32 (+ (JR.lexicalField this 'f_value) l_value))))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this NumberStringHud) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_value) l_value)
        (if (> (JR.lexicalField this 'f_value) (JR.lexicalField this 'f_max))
            (progn
            (setf (JR.lexicalField this 'f_value) 0)))
        (setf (JR.lexicalField this 'f_valueString) (jm_getCharArray_1 (JR.lexicalField this 'f_primitiveLongUtil) (JR.lexicalField this 'f_value)))
        (setf (JR.lexicalField this 'f_valueTotalDigits) (jm_getCurrentTotalDigits_0 (JR.lexicalField this 'f_primitiveLongUtil))))))

    
(unless (fboundp 'jm_reduce_1) (cl-defgeneric jm_reduce_1 (this p1)))
(cl-defmethod jm_reduce_1 ((this NumberStringHud) l_value)
  (let ()
    (cl-block jreturn
        (jm_set_1 this (JR.i32 (- (JR.lexicalField this 'f_value) l_value))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this NumberStringHud) l_graphics)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicHud) (function jm_paintDX_8) this l_graphics (JR.lexicalField this 'f_PREPEND_STRING) 0 (length (JR.lexicalField this 'f_PREPEND_STRING)) (JR.lexicalField this 'f_valueString) 0 (JR.lexicalField this 'f_valueTotalDigits) (JR.lexicalField this 'f_offset)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this NumberStringHud) l_graphics l_x l_y)
  (let (l_charArray l_len l_charArray2 l_len2)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_charArray (JR.lexicalField this 'f_PREPEND_STRING))
        (setf l_len (length (JR.lexicalField this 'f_PREPEND_STRING)))
        (setf l_charArray2 (JR.lexicalField this 'f_valueString))
        (setf l_len2 (JR.lexicalField this 'f_valueTotalDigits))
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this))
        (jm_drawChars_6 l_graphics l_charArray 0 l_len l_x l_y 0)
        (jm_drawChars_6 l_graphics l_charArray2 0 l_len2 (JR.i32 (- l_x (JR.lexicalField this 'f_offset))) l_y 0))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this NumberStringHud) l_graphics)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NumberStringHud" "BasicHud")
(JR.inheritStatics "NumberStringHud" "PaintableInterface")


(JR.classPackage "NumberStringHud" "org.allbinary.game.ag.layer.hud.basic")

