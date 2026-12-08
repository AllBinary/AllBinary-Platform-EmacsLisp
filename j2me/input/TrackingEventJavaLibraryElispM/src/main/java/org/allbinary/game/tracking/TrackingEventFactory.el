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
;;;; package org.allbinary.game.tracking

(defclass TrackingEventFactory (JObject)
  ())

(JR.registerInterfaces (quote TrackingEventFactory) (quote (AllBinaryEventObjectFactoryInterface )))

    
(defun TrackingEventFactory.jnew_0 ()
  (let ((this (make-instance 'TrackingEventFactory)))
    (TrackingEventFactory.jinit_0 this)
    this))

(defun TrackingEventFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this TrackingEventFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TrackingEvent.jnew_1 (TrackingEventHandler.jm_getInstance_0))))))
(JR.inheritStatics "TrackingEventFactory" "AllBinaryEventObjectFactoryInterface")


(JR.classPackage "TrackingEventFactory" "org.allbinary.game.tracking")

