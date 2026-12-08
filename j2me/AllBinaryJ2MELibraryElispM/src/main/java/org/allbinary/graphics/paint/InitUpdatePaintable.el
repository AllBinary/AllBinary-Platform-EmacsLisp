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
;;;; package org.allbinary.graphics.paint

(defclass InitUpdatePaintable (Paintable)
  ())

(JR.registerInterfaces (quote InitUpdatePaintable) (quote (InitUpdatePaintableInterface )))

    
(defun InitUpdatePaintable.jnew_0 ()
  (let ((this (make-instance 'InitUpdatePaintable)))
    (InitUpdatePaintable.jinit_0 this)
    this))

(defun InitUpdatePaintable.jinit_0 (this)
  (JR.superInit "Paintable" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this InitUpdatePaintable))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this InitUpdatePaintable))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "InitUpdatePaintable" "Paintable")
(JR.inheritStatics "InitUpdatePaintable" "InitUpdatePaintableInterface")


(JR.classPackage "InitUpdatePaintable" "org.allbinary.graphics.paint")

