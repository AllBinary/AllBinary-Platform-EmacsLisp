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

(defclass Paintable (JObject)
  ())

(JR.registerInterfaces (quote Paintable) (quote (PaintableInterface )))

(defun Paintable.jnew_0 ()
  (let ((this (make-instance 'Paintable)))
    (Paintable.jinit_0 this)
    this))

(defun Paintable.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this Paintable) l_basicColor)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this Paintable) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this Paintable) l_graphics)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "Paintable" "PaintableInterface")


(JR.classPackage "Paintable" "org.allbinary.graphics.paint")

