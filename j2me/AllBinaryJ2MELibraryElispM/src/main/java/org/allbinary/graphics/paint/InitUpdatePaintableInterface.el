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

(defclass InitUpdatePaintableInterface (JObject)
  ())

(JR.registerInterfaces (quote InitUpdatePaintableInterface) (quote (InitInterface UpdateInterface PaintableInterface )))

(defun InitUpdatePaintableInterface.jnew_0 ()
  (let ((this (make-instance 'InitUpdatePaintableInterface)))
    (InitUpdatePaintableInterface.jinit_0 this)
    this))

(defun InitUpdatePaintableInterface.jinit_0 (this)
  this)
(JR.inheritStatics "InitUpdatePaintableInterface" "InitInterface")
(JR.inheritStatics "InitUpdatePaintableInterface" "UpdateInterface")
(JR.inheritStatics "InitUpdatePaintableInterface" "PaintableInterface")


(JR.classPackage "InitUpdatePaintableInterface" "org.allbinary.graphics.paint")

