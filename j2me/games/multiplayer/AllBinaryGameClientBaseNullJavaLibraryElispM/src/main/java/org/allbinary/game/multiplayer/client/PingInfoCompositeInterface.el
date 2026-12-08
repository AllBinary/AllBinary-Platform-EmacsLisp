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
;;;; package org.allbinary.game.multiplayer.client

(defclass PingInfoCompositeInterface (JObject)
  ())

(defun PingInfoCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'PingInfoCompositeInterface)))
    (PingInfoCompositeInterface.jinit_0 this)
    this))

(defun PingInfoCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setPingInfo_1) (cl-defgeneric jm_setPingInfo_1 (this p1)))
(cl-defmethod jm_setPingInfo_1 ((this PingInfoCompositeInterface) l_show)
  (JR.throw (JR.newException "AbstractMethodError" "setPingInfo")))


(JR.classPackage "PingInfoCompositeInterface" "org.allbinary.game.multiplayer.client")

