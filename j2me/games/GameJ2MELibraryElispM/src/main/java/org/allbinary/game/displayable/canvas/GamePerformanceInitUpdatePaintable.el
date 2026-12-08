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
;;;; package org.allbinary.game.displayable.canvas

(defclass GamePerformanceInitUpdatePaintable (InitUpdatePaintable)
  ((f_halfHeight :initform 0)
   (f_yArray :initform nil)
   (f_myFontProcessor :initform nil)
   (f_baseRefreshHelperCharArray :initform nil)
   (f_defaultStringWidth :initform 0)
   (f_RED :initform 0)))

(JR.registerInterfaces (quote GamePerformanceInitUpdatePaintable) (quote (UpdateMyFontInterface )))

(defun GamePerformanceInitUpdatePaintable.jnew_0 ()
  (let ((this (make-instance 'GamePerformanceInitUpdatePaintable)))
    (GamePerformanceInitUpdatePaintable.jinit_0 this)
    this))

(defun GamePerformanceInitUpdatePaintable.jinit_0 (this)
  (JR.superInit "InitUpdatePaintable" 0 this)
    (setf (slot-value this 'f_halfHeight) (jm_getLastHalfHeight_0 (DisplayInfoSingleton.jm_getInstance_0)))
    (setf (slot-value this 'f_yArray) (vector (JR.i32 (+ (JR.lexicalField this 'f_halfHeight) 30)) (JR.i32 (+ (JR.lexicalField this 'f_halfHeight) 30)) (JR.i32 (+ (JR.i32 (+ (JR.lexicalField this 'f_halfHeight) 30)) 15)) (JR.i32 (+ (JR.i32 (+ (JR.lexicalField this 'f_halfHeight) 30)) 15)) (JR.i32 (+ (JR.i32 (+ (JR.lexicalField this 'f_halfHeight) 30)) 30)) (JR.i32 (+ (JR.i32 (+ (JR.lexicalField this 'f_halfHeight) 30)) 30)) (JR.i32 (+ (JR.i32 (+ (JR.lexicalField this 'f_halfHeight) 30)) 45)) (JR.i32 (+ (JR.i32 (+ (JR.lexicalField this 'f_halfHeight) 30)) 45))))
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_baseRefreshHelperCharArray) (JR.newArray 0 0 0))
    
    (setf (slot-value this 'f_RED) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this GamePerformanceInitUpdatePaintable) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_defaultStringWidth) (MyFontProcessor.jm_defaultStringWidth_2 l_font 2))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this GamePerformanceInitUpdatePaintable))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this GamePerformanceInitUpdatePaintable))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_baseRefreshHelperCharArray) (jm_to2DCharArray_0 (GameStatisticsFactory.jm_getInstance_0))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this GamePerformanceInitUpdatePaintable) l_graphics)
  (let (l_charArray l_charArray2 l_size2 l_size3 l_size l_index)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_setColor_1 l_graphics (JR.lexicalField this 'f_RED))
        (setf l_charArray nil)
        (setf l_charArray2 nil)
        (setf l_size2 0)
        (setf l_size3 0)
        (setf l_size (JR.i32 (- (length (JR.lexicalField this 'f_baseRefreshHelperCharArray)) 2)))
        (progn
            (setf l_index l_size)
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_charArray (aref (JR.lexicalField this 'f_baseRefreshHelperCharArray) l_index))
            (setf l_charArray2 (aref (JR.lexicalField this 'f_baseRefreshHelperCharArray) (JR.i32 (+ l_index 1))))
            (setf l_size2 (length l_charArray))
            (setf l_size3 (length l_charArray2))
            (jm_drawChars_6 l_graphics l_charArray 0 l_size2 0 (aref (JR.lexicalField this 'f_yArray) l_index) 0)
            (jm_drawChars_6 l_graphics l_charArray2 0 l_size3 (JR.i32 (* l_size2 (JR.lexicalField this 'f_defaultStringWidth))) (aref (JR.lexicalField this 'f_yArray) (JR.i32 (+ l_index 1))) 0))
                (setf l_index (JR.i32 (- l_index 2)))))))))
(JR.inheritStatics "GamePerformanceInitUpdatePaintable" "InitUpdatePaintable")
(JR.inheritStatics "GamePerformanceInitUpdatePaintable" "UpdateMyFontInterface")


(JR.classPackage "GamePerformanceInitUpdatePaintable" "org.allbinary.game.displayable.canvas")

