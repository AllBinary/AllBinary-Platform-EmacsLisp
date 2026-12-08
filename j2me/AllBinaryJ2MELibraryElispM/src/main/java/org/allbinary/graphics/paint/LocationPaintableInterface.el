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

(defclass LocationPaintableInterface (JObject)
  ())

(defun LocationPaintableInterface.jnew_0 ()
  (let ((this (make-instance 'LocationPaintableInterface)))
    (LocationPaintableInterface.jinit_0 this)
    this))

(defun LocationPaintableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this LocationPaintableInterface) l_graphics l_x l_y)
  (JR.throw (JR.newException "AbstractMethodError" "paintXY")))


(JR.classPackage "LocationPaintableInterface" "org.allbinary.graphics.paint")

