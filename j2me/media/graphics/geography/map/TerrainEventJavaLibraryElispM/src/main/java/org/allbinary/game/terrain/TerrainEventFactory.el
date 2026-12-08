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
;;;; package org.allbinary.game.terrain

(defclass TerrainEventFactory (JObject)
  ())

(JR.registerInterfaces (quote TerrainEventFactory) (quote (AllBinaryEventObjectFactoryInterface )))

    
(defun TerrainEventFactory.jnew_0 ()
  (let ((this (make-instance 'TerrainEventFactory)))
    (TerrainEventFactory.jinit_0 this)
    this))

(defun TerrainEventFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this TerrainEventFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TerrainEvent.jnew_1 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))))
(JR.inheritStatics "TerrainEventFactory" "AllBinaryEventObjectFactoryInterface")


(JR.classPackage "TerrainEventFactory" "org.allbinary.game.terrain")

