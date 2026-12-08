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
;;;; package org.allbinary.input.event

(defclass VirtualKeyboardEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote VirtualKeyboardEventListenerInterface) (quote (EventListenerInterface )))

(defun VirtualKeyboardEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'VirtualKeyboardEventListenerInterface)))
    (VirtualKeyboardEventListenerInterface.jinit_0 this)
    this))

(defun VirtualKeyboardEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onVirtualKeyboardEvent_1) (cl-defgeneric jm_onVirtualKeyboardEvent_1 (this p1)))
(cl-defmethod jm_onVirtualKeyboardEvent_1 ((this VirtualKeyboardEventListenerInterface) l_virtualKeyboardEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onVirtualKeyboardEvent")))
(JR.inheritStatics "VirtualKeyboardEventListenerInterface" "EventListenerInterface")


(JR.classPackage "VirtualKeyboardEventListenerInterface" "org.allbinary.input.event")

