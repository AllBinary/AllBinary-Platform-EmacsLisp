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
;;;; package org.allbinary.animation

(defclass SequentialAnimationInterfaceCompositeInterface (JObject)
  ())

(JR.registerInterfaces (quote SequentialAnimationInterfaceCompositeInterface) (quote (IndexedAnimationInterfaceCompositeInterface )))

(defun SequentialAnimationInterfaceCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'SequentialAnimationInterfaceCompositeInterface)))
    (SequentialAnimationInterfaceCompositeInterface.jinit_0 this)
    this))

(defun SequentialAnimationInterfaceCompositeInterface.jinit_0 (this)
  this)
(JR.inheritStatics "SequentialAnimationInterfaceCompositeInterface" "IndexedAnimationInterfaceCompositeInterface")


(JR.classPackage "SequentialAnimationInterfaceCompositeInterface" "org.allbinary.animation")

