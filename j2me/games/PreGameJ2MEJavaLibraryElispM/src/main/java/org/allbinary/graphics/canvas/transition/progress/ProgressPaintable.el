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
;;;; package org.allbinary.graphics.canvas.transition.progress

(defclass ProgressPaintable (Paintable)
  ((f_progressCanvas :initform nil)))

    
(defun ProgressPaintable.jnew_1 (l_progressCanvas)
  (let ((this (make-instance 'ProgressPaintable)))
    (ProgressPaintable.jinit_1 this l_progressCanvas)
    this))

(defun ProgressPaintable.jinit_1 (this l_progressCanvas)
  (JR.superInit "Paintable" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_progressCanvas) l_progressCanvas)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this ProgressPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paint2_1 (JR.lexicalField this 'f_progressCanvas) l_graphics)))))
(JR.inheritStatics "ProgressPaintable" "Paintable")


(JR.classPackage "ProgressPaintable" "org.allbinary.graphics.canvas.transition.progress")

