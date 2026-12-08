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

(defclass ColorFillPaintable (ColorFillBasePaintable)
  ((f_displayInfoSingleton :initform nil)))

    
(defun ColorFillPaintable.jnew_1 (l_basicColor)
  (let ((this (make-instance 'ColorFillPaintable)))
    (ColorFillPaintable.jinit_1 this l_basicColor)
    this))

(defun ColorFillPaintable.jinit_1 (this l_basicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ColorFillBasePaintable" 1 this l_basicColor)
    (setf (slot-value this 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this ColorFillPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setColor_1 l_graphics (JR.lexicalField this 'f_colorP))
        (jm_fillRect_4 l_graphics 0 0 (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)) (jm_getLastHeight_0 (JR.lexicalField this 'f_displayInfoSingleton)))))))
(JR.inheritStatics "ColorFillPaintable" "ColorFillBasePaintable")


(JR.classPackage "ColorFillPaintable" "org.allbinary.game.paint")

