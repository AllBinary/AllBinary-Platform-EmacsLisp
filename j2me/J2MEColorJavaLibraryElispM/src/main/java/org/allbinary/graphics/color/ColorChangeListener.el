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
;;;; package org.allbinary.graphics.color

(defclass ColorChangeListener (JObject)
  ())

(JR.registerInterfaces (quote ColorChangeListener) (quote (EventListenerInterface )))

(defun ColorChangeListener.jnew_0 ()
  (let ((this (make-instance 'ColorChangeListener)))
    (ColorChangeListener.jinit_0 this)
    this))

(defun ColorChangeListener.jinit_0 (this)
  this)
(JR.inheritStatics "ColorChangeListener" "EventListenerInterface")


(JR.classPackage "ColorChangeListener" "org.allbinary.graphics.color")

