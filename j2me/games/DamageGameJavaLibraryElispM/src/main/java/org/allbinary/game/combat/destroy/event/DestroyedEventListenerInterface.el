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
;;;; package org.allbinary.game.combat.destroy.event

(defclass DestroyedEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote DestroyedEventListenerInterface) (quote (EventListenerInterface )))

(defun DestroyedEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'DestroyedEventListenerInterface)))
    (DestroyedEventListenerInterface.jinit_0 this)
    this))

(defun DestroyedEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onDestroyed_1) (cl-defgeneric jm_onDestroyed_1 (this p1)))
(cl-defmethod jm_onDestroyed_1 ((this DestroyedEventListenerInterface) l_destroyedEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onDestroyed")))
(JR.inheritStatics "DestroyedEventListenerInterface" "EventListenerInterface")


(JR.classPackage "DestroyedEventListenerInterface" "org.allbinary.game.combat.destroy.event")

