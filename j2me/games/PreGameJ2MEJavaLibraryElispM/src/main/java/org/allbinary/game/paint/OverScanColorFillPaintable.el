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
;;;; package org.allbinary.game.paint

(defclass OverScanColorFillPaintable (ColorFillPaintable)
  ())

    
(defun OverScanColorFillPaintable.jnew_1 (l_basicColor)
  (let ((this (make-instance 'OverScanColorFillPaintable)))
    (OverScanColorFillPaintable.jinit_1 this l_basicColor)
    this))

(defun OverScanColorFillPaintable.jinit_1 (this l_basicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ColorFillPaintable" 1 this l_basicColor) nil)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this OverScanColorFillPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setColor_1 l_graphics (JR.lexicalField this 'f_colorP))
        (jm_fillRect_4 l_graphics (JR.i32 (- (jm_getClipX_0 l_graphics))) (JR.i32 (- (jm_getClipY_0 l_graphics))) (JR.i32 (+ (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)) (JR.i32 (* (jm_getClipX_0 l_graphics) 2)))) (JR.i32 (+ (jm_getLastHeight_0 (JR.lexicalField this 'f_displayInfoSingleton)) (JR.i32 (* (jm_getClipY_0 l_graphics) 2)))))))))
(JR.inheritStatics "OverScanColorFillPaintable" "ColorFillPaintable")


(JR.classPackage "OverScanColorFillPaintable" "org.allbinary.game.paint")

