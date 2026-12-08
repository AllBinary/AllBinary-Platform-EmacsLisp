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
;;;; package org.allbinary.game.ag.layer.pickup

(defclass FallingPickupLayerFactory (JObject)
  ())

(JR.registerInterfaces (quote FallingPickupLayerFactory) (quote (AllBinaryLayerFactoryInterface )))

(defun FallingPickupLayerFactory.jnew_0 ()
  (let ((this (make-instance 'FallingPickupLayerFactory)))
    (FallingPickupLayerFactory.jinit_0 this)
    this))

(defun FallingPickupLayerFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this FallingPickupLayerFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FallingPickupLayer.jnew_1 (RemoteInfo.jstatic_REMOTE_INFO))))))
(JR.inheritStatics "FallingPickupLayerFactory" "AllBinaryLayerFactoryInterface")


(JR.classPackage "FallingPickupLayerFactory" "org.allbinary.game.ag.layer.pickup")

