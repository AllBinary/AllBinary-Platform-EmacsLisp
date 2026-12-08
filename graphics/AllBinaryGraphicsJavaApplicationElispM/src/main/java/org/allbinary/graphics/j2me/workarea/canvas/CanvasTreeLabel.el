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
;;;; package org.allbinary.graphics.j2me.workarea.canvas

(defclass CanvasTreeLabel (JObject)
  ((f_label :initform nil)))

    
(defun CanvasTreeLabel.jnew_1 (l_str)
  (let ((this (make-instance 'CanvasTreeLabel)))
    (CanvasTreeLabel.jinit_1 this l_str)
    this))

(defun CanvasTreeLabel.jinit_1 (this l_str)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_label) l_str)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this CanvasTreeLabel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_label)))))


(JR.classPackage "CanvasTreeLabel" "org.allbinary.graphics.j2me.workarea.canvas")

