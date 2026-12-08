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
;;;; package org.allbinary.graphics.displayable.event

(defclass DisplayChangeEventListener (JObject)
  ())

(JR.registerInterfaces (quote DisplayChangeEventListener) (quote (EventListenerInterface )))

(defun DisplayChangeEventListener.jnew_0 ()
  (let ((this (make-instance 'DisplayChangeEventListener)))
    (DisplayChangeEventListener.jinit_0 this)
    this))

(defun DisplayChangeEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onDisplayChangeEvent_1) (cl-defgeneric jm_onDisplayChangeEvent_1 (this p1)))
(cl-defmethod jm_onDisplayChangeEvent_1 ((this DisplayChangeEventListener) l_displayChangeEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onDisplayChangeEvent")))
(JR.inheritStatics "DisplayChangeEventListener" "EventListenerInterface")


(JR.classPackage "DisplayChangeEventListener" "org.allbinary.graphics.displayable.event")

