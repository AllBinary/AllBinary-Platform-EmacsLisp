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
;;;; package org.allbinary.graphics.form

(defclass FormPaintable (Paintable)
  ((f_form :initform nil)))

    
(defun FormPaintable.jnew_1 (l_form)
  (let ((this (make-instance 'FormPaintable)))
    (FormPaintable.jinit_1 this l_form)
    this))

(defun FormPaintable.jinit_1 (this l_form)
  (JR.superInit "Paintable" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_form) l_form)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this FormPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_form) l_graphics)))))

    
(unless (fboundp 'jm_getForm_0) (cl-defgeneric jm_getForm_0 (this)))
(cl-defmethod jm_getForm_0 ((this FormPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_form)))))
(JR.inheritStatics "FormPaintable" "Paintable")


(JR.classPackage "FormPaintable" "org.allbinary.graphics.form")

