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
;;;; package org.allbinary.game.layer.drop

(defclass DropLayerInterface (JObject)
  ())

(JR.registerInterfaces (quote DropLayerInterface) (quote (LayerInterface )))

(defun DropLayerInterface.jnew_0 ()
  (let ((this (make-instance 'DropLayerInterface)))
    (DropLayerInterface.jinit_0 this)
    this))

(defun DropLayerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getDroppedLayer_0) (cl-defgeneric jm_getDroppedLayer_0 (this)))
(cl-defmethod jm_getDroppedLayer_0 ((this DropLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDroppedLayer")))
(JR.inheritStatics "DropLayerInterface" "LayerInterface")


(JR.classPackage "DropLayerInterface" "org.allbinary.game.layer.drop")

