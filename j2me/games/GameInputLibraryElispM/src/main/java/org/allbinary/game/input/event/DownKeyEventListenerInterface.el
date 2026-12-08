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

(defclass DownKeyEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote DownKeyEventListenerInterface) (quote (EventListenerInterface )))

(defun DownKeyEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'DownKeyEventListenerInterface)))
    (DownKeyEventListenerInterface.jinit_0 this)
    this))

(defun DownKeyEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onDownKeyEvent_1) (cl-defgeneric jm_onDownKeyEvent_1 (this p1)))
(cl-defmethod jm_onDownKeyEvent_1 ((this DownKeyEventListenerInterface) l_keyInteger)
  (JR.throw (JR.newException "AbstractMethodError" "onDownKeyEvent")))

    
(unless (fboundp 'jm_onDownKey_1) (cl-defgeneric jm_onDownKey_1 (this p1)))
(cl-defmethod jm_onDownKey_1 ((this DownKeyEventListenerInterface) l_keyInteger)
  (JR.throw (JR.newException "AbstractMethodError" "onDownKey")))
(JR.inheritStatics "DownKeyEventListenerInterface" "EventListenerInterface")


(JR.classPackage "DownKeyEventListenerInterface" "org.allbinary.game.input.event")

