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
;;;; package org.allbinary.input.motion.button

(defclass TouchButtonsPaintableFactory (JObject)
  ())

(defun TouchButtonsPaintableFactory.jnew_0 ()
  (let ((this (make-instance 'TouchButtonsPaintableFactory)))
    (TouchButtonsPaintableFactory.jinit_0 this)
    this))

(defun TouchButtonsPaintableFactory.jinit_0 (this)
  this)

    
(defun TouchButtonsPaintableFactory.jm_getInstance_1 (l_basicColor)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonsPaintable.jnew_1 l_basicColor)))))


(JR.classPackage "TouchButtonsPaintableFactory" "org.allbinary.input.motion.button")

