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

(defclass MultipleScrollSelectionFormRectPaintable (Paintable)
  ((f_multipleScrollSelectionForm :initform nil)))

    
(defun MultipleScrollSelectionFormRectPaintable.jnew_1 (l_multipleScrollSelectionForm)
  (let ((this (make-instance 'MultipleScrollSelectionFormRectPaintable)))
    (MultipleScrollSelectionFormRectPaintable.jinit_1 this l_multipleScrollSelectionForm)
    this))

(defun MultipleScrollSelectionFormRectPaintable.jinit_1 (this l_multipleScrollSelectionForm)
  (JR.superInit "Paintable" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_multipleScrollSelectionForm) l_multipleScrollSelectionForm)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this MultipleScrollSelectionFormRectPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_fillRect_1 (JR.lexicalField this 'f_multipleScrollSelectionForm) l_graphics)))))
(JR.inheritStatics "MultipleScrollSelectionFormRectPaintable" "Paintable")


(JR.classPackage "MultipleScrollSelectionFormRectPaintable" "org.allbinary.graphics.form")

