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

(defclass BasicPaintablesCanvas (GameCommandCanvas)
  ((f_paintableArray :initform nil)
   (f_colorFillPaintable :initform nil)))

    
(defun BasicPaintablesCanvas.jnew_4 (l_cmdListener l_name l_allBinaryGameLayerManager l_paintableArray)
  (let ((this (make-instance 'BasicPaintablesCanvas)))
    (BasicPaintablesCanvas.jinit_4 this l_cmdListener l_name l_allBinaryGameLayerManager l_paintableArray)
    this))

(defun BasicPaintablesCanvas.jinit_4 (this l_cmdListener l_name l_allBinaryGameLayerManager l_paintableArray)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameCommandCanvas" 4 this l_cmdListener l_name (jm_getBackgroundBasicColor_0 l_allBinaryGameLayerManager) (jm_getForegroundBasicColor_0 l_allBinaryGameLayerManager))
    
     nil)
        (setf (JR.lexicalField this 'f_paintableArray) l_paintableArray)
        (setf (JR.lexicalField this 'f_colorFillPaintable) (jm_getInstance_2 (ColorFillPaintableFactory.jm_getInstance_0) (jm_getBackgroundBasicColor_0 l_allBinaryGameLayerManager) nil))))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this BasicPaintablesCanvas) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_index)
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_colorFillPaintable) l_graphics)
        (jm_setColor_1 l_graphics (JR.lexicalField this 'f_foregroundColor))
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_paintableArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_paint_1 (aref (JR.lexicalField this 'f_paintableArray) l_index) l_graphics))
                (setf l_index (JR.i32 (- l_index 1))))))
        (JR.superCall (quote GameCommandCanvas) (function jm_paint_1) this l_graphics)))))
(JR.inheritStatics "BasicPaintablesCanvas" "GameCommandCanvas")


(JR.classPackage "BasicPaintablesCanvas" "org.allbinary.game.displayable.canvas")

