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
;;;; package org.allbinary.game.ag.layer.pickup.life

(defclass LifeLayerFactory (JObject)
  ())

(JR.registerInterfaces (quote LifeLayerFactory) (quote (AllBinaryLayerFactoryInterface )))

(defun LifeLayerFactory.jnew_0 ()
  (let ((this (make-instance 'LifeLayerFactory)))
    (LifeLayerFactory.jinit_0 this)
    this))

(defun LifeLayerFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this LifeLayerFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LifeLayer.jnew_0)))))
(JR.inheritStatics "LifeLayerFactory" "AllBinaryLayerFactoryInterface")


(JR.classPackage "LifeLayerFactory" "org.allbinary.game.ag.layer.pickup.life")

