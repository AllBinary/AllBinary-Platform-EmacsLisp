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
;;;; package org.allbinary.game.input.event

(defclass UpKeyEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote UpKeyEventListenerInterface) (quote (EventListenerInterface )))

(defun UpKeyEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'UpKeyEventListenerInterface)))
    (UpKeyEventListenerInterface.jinit_0 this)
    this))

(defun UpKeyEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onUpKeyEvent_1) (cl-defgeneric jm_onUpKeyEvent_1 (this p1)))
(cl-defmethod jm_onUpKeyEvent_1 ((this UpKeyEventListenerInterface) l_keyAsInteger)
  (JR.throw (JR.newException "AbstractMethodError" "onUpKeyEvent")))
(JR.inheritStatics "UpKeyEventListenerInterface" "EventListenerInterface")


(JR.classPackage "UpKeyEventListenerInterface" "org.allbinary.game.input.event")

