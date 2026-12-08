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

(defclass StringLocationPaintable (LocationPaintable)
  ((f_value :initform nil)))

    
(defun StringLocationPaintable.jnew_1 (l_value)
  (let ((this (make-instance 'StringLocationPaintable)))
    (StringLocationPaintable.jinit_1 this l_value)
    this))

(defun StringLocationPaintable.jinit_1 (this l_value)
  (JR.superInit "LocationPaintable" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_value) l_value)))
  this)

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this StringLocationPaintable) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_value) l_x l_y 0)))))
(JR.inheritStatics "StringLocationPaintable" "LocationPaintable")


(JR.classPackage "StringLocationPaintable" "org.allbinary.graphics.paint")

