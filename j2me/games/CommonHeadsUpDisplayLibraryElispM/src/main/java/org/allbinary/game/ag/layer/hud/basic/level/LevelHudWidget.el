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
;;;; package org.allbinary.game.ag.layer.hud.basic.level

(defclass LevelHudWidget (BasicHud)
  ((f_level :initform 0)
   (f_maxlevel :initform 0)
   (f_levelString :initform nil)
   (f_levelNumberCharArray :initform nil)
   (f_levelNumberTotalDigits :initform 0)
   (f_offset :initform 0)
   (f_primitiveLongUtil :initform nil)))

(JR.registerInterfaces (quote LevelHudWidget) (quote (PaintableInterface )))

    
(defun LevelHudWidget.jm_createHud_3 (l_maxlevel l_location l_direction)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LevelHudWidget.jnew_3 l_maxlevel l_location l_direction)))))

    
(defun LevelHudWidget.jnew_3 (l_maxlevel l_location l_direction)
  (let ((this (make-instance 'LevelHudWidget)))
    (LevelHudWidget.jinit_3 this l_maxlevel l_location l_direction)
    this))

(defun LevelHudWidget.jinit_3 (this l_maxlevel l_location l_direction)
  (let (l_LEVEL)
    (cl-block jreturn
        (progn (JR.superInit "BasicHud" 4 this l_location l_direction 2 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREY))
    
    
    
    (setf (slot-value this 'f_levelNumberCharArray) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_CHAR_ARRAY))
    
    
     nil)
        (setf (JR.lexicalField this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 1000))
        (setf l_LEVEL "Lv ")
        (setf (JR.lexicalField this 'f_levelString) (JR.toCharArray l_LEVEL))
        (setf (JR.lexicalField this 'f_maxlevel) l_maxlevel)
        (setf (JR.lexicalField this 'f_level) l_maxlevel)
        (jm_update_0 this)
        (setf (JR.lexicalField this 'f_updateMaxHeight) 14)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this LevelHudWidget) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_updateMaxWidth) (JR.i32 (* (jm_getSize_0 l_font) 4)))
        (setf (JR.lexicalField this 'f_offset) (JR.i32 (+ (jm_charsWidth_3 l_font (JR.lexicalField this 'f_levelString) 0 (length (JR.lexicalField this 'f_levelString))) (jm_getSize_0 l_font))))
        (JR.superCall (quote BasicHud) (function jm_updateMeasurement_1) this l_graphics)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this LevelHudWidget))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_levelNumberCharArray) (jm_getCharArray_1 (JR.lexicalField this 'f_primitiveLongUtil) (JR.lexicalField this 'f_level)))
        (setf (JR.lexicalField this 'f_levelNumberTotalDigits) (jm_getCurrentTotalDigits_0 (JR.lexicalField this 'f_primitiveLongUtil))))))

    
(unless (fboundp 'jm_setLevel_1) (cl-defgeneric jm_setLevel_1 (this p1)))
(cl-defmethod jm_setLevel_1 ((this LevelHudWidget) l_level)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_level) l_level)
        (jm_update_0 this))))

    
(unless (fboundp 'jm_nextLevel_0) (cl-defgeneric jm_nextLevel_0 (this)))
(cl-defmethod jm_nextLevel_0 ((this LevelHudWidget))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_level) (JR.i32 (+ (JR.lexicalField this 'f_level) 1)))
        (jm_update_0 this))))

    
(unless (fboundp 'jm_previousLevel_0) (cl-defgeneric jm_previousLevel_0 (this)))
(cl-defmethod jm_previousLevel_0 ((this LevelHudWidget))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_level) (JR.i32 (- (JR.lexicalField this 'f_level) 1)))
        (if (< (JR.lexicalField this 'f_level) 0)
            (progn
            (setf (JR.lexicalField this 'f_level) 0)))
        (jm_update_0 this))))

    
(unless (fboundp 'jm_isComplete_0) (cl-defgeneric jm_isComplete_0 (this)))
(cl-defmethod jm_isComplete_0 ((this LevelHudWidget))
  (let ()
    (cl-block jreturn
        (if (<= (JR.lexicalField this 'f_level) (JR.lexicalField this 'f_maxlevel))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this LevelHudWidget) l_graphics)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicHud) (function jm_paintDX_8) this l_graphics (JR.lexicalField this 'f_levelString) 0 (length (JR.lexicalField this 'f_levelString)) (JR.lexicalField this 'f_levelNumberCharArray) 0 (JR.lexicalField this 'f_levelNumberTotalDigits) (JR.lexicalField this 'f_offset)))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this LevelHudWidget) l_graphics)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "LevelHudWidget" "BasicHud")
(JR.inheritStatics "LevelHudWidget" "PaintableInterface")


(JR.classPackage "LevelHudWidget" "org.allbinary.game.ag.layer.hud.basic.level")

