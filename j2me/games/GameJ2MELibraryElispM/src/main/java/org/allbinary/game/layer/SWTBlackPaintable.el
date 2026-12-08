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
;;;; package org.allbinary.game.layer

(defclass SWTBlackPaintable (Paintable)
  ((f_basicSetColorUtil :initform nil)
   (f_BLACK :initform nil)))

(defun SWTBlackPaintable.jnew_0 ()
  (let ((this (make-instance 'SWTBlackPaintable)))
    (SWTBlackPaintable.jinit_0 this)
    this))

(defun SWTBlackPaintable.jinit_0 (this)
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_basicSetColorUtil) (BasicColorSetUtil.jm_getInstance_0))
    (setf (slot-value this 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this SWTBlackPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (JR.lexicalField this 'f_BLACK))))))
(JR.inheritStatics "SWTBlackPaintable" "Paintable")


(JR.classPackage "SWTBlackPaintable" "org.allbinary.game.layer")

